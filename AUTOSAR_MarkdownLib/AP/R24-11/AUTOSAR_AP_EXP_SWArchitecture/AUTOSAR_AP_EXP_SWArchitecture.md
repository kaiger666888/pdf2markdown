<span id="page-0-0"></span>**Document Title** Explanation of Adaptive Platform

**Document Change History**

5

1 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 982

Software Architecture

• Added the Functional Cluster Automotive API Gateway.

scenarios.

types and protocols.

Health Management.

Access Management.

and Raw Data Stream.

• Extended the Use Case View and Runtime View with use cases and

• Described design principles and

• Extended the Use Case View and Runtime View with use cases and scenarios for the Functional Clusters Time Synchronization and Platform

• Added information about supported bus

patterns used in the Adaptive Platform.

• Removed Functional Cluster Identity and

Update and Configuration Management

• Added Functional Clusters Vehicle

Architecture

• Added an initial version of the Use Case View that shows the main use cases for the Functional Clusters of the AUTOSAR

• Reworked the Runtime View to show a proposed internal realization of the use cases in the Use Case View by means of

• Applied a more fine-grained description schema for functional clusters and interfaces in the Building Block View.

• Removed functional cluster RESTful

• Added functional cluster Adaptive Intrusion Detection System Manager

• Added section for clarification of diagnostic deployment options

• Added functional cluster Firewall

Adaptive Platform.

interaction diagrams.

Communication

• Initial release

2 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

Architecture

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Architecture

[1 Introduction](#page-7-0) 8

[2 Definition of Terms and Acronyms](#page-9-0) 10

[3 Related Documentation](#page-10-0) 11

[4 Overview and Goals](#page-12-0) 13

[5 Architecture Constraints](#page-15-0) 16

[6 Quality Requirements](#page-17-0) 18

[7 System Scope and Context](#page-22-0) 23

[8 Solution Strategy](#page-26-0) 27

4 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[8.1 Architectural Approach](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 Adaptive Application](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Dependencies](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Crypto Provider](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.2 Operating System](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3 Watchdog](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3 External Systems](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.1 Diagnostic Tester](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2 Backend](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.3 AdHoc Endpoint](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.4 AUTOSAR Adaptive Platform](#page-24-3) . . . . . . . . . . . . . . . . . . 25 [7.3.5 AUTOSAR Classic Platform](#page-24-4) . . . . . . . . . . . . . . . . . . . 25 [7.3.6 Third-party Platform](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.7 Data Repository](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26

[5.1 Internal Interfaces](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Distributed Work](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[6.1 Quality Attributes](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [6.1.1 AUTOSAR Adaptive Platform Standard](#page-17-2) . . . . . . . . . . . . 18 [6.1.2 AUTOSAR Adaptive Platform Stack](#page-19-0) . . . . . . . . . . . . . . 20 [6.1.3 AUTOSAR Adaptive Application](#page-20-0) . . . . . . . . . . . . . . . . 21 [6.2 Quality Scenarios](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[2.1 Acronyms and Abbreviations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Definition of Terms](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 References](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Requirements Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Quality Goals](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Stakeholders](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Objectives](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Scope](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Document Structure](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

Architecture

[8.2 Decomposition Strategy](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3 UML Profile](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4 Technology](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.1 Implementation Language](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [8.4.2 Parallel Processing](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5 Design Principles](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5.1 Leveraging existing standards](#page-29-2) . . . . . . . . . . . . . . . . . 30 [8.5.2 SOLID principles](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5.3 Acyclic Dependencies Principle](#page-30-0) . . . . . . . . . . . . . . . . 31 [8.5.4 Versioning of the Service Interface API](#page-31-0) . . . . . . . . . . . . 32 [8.5.5 Platform Extensions](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.6 Offer/StopOffer Pattern](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [8.6 Deployment](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.7 Verification and Validation](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45

[9 Building Block View](#page-45-0) 46

[10 Use-Case View](#page-160-0) 161

5 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[10.1 Runtime](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [10.1.1 Execution Management](#page-161-1) . . . . . . . . . . . . . . . . . . . . . 162

[9.1 Overview](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2 Runtime](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.2.1 Execution Management](#page-46-1) . . . . . . . . . . . . . . . . . . . . . 47 [9.2.2 State Management](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [9.2.3 Log and Trace](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.2.4 Core](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.2.5 Operating System Interface](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [9.3 Communication](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.3.1 Communication Management](#page-68-1) . . . . . . . . . . . . . . . . . . 69 [9.3.2 Raw Data Stream](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.3.3 Network Management](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [9.3.4 Time Synchronization](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [9.3.5 Automotive API Gateway](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84 [9.4 Storage](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.4.1 Persistency](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.5 Security](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.5.1 Cryptography](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [9.5.2 Intrusion Detection System Manager](#page-117-0) . . . . . . . . . . . . . . 118 [9.5.3 Firewall](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [9.6 Safety](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [9.6.1 Platform Health Management](#page-123-1) . . . . . . . . . . . . . . . . . . 124 [9.7 Configuration](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [9.7.1 Update and Configuration Management](#page-128-1) . . . . . . . . . . . . 129 [9.7.2 Vehicle Update and Configuration Management](#page-133-0) . . . . . . . 134 [9.7.3 Registry](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [9.8 Diagnostics](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [9.8.1 Diagnostic Management](#page-141-1) . . . . . . . . . . . . . . . . . . . . 142

Architecture

[10.1.2 State Management](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2 Communication](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [10.2.1 Raw Data Stream](#page-165-1) . . . . . . . . . . . . . . . . . . . . . . . . 166 [10.2.2 Time Synchronization](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . 168 [10.2.3 Automotive API Gateway](#page-169-0) . . . . . . . . . . . . . . . . . . . . 170 [10.3 Storage](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.3.1 Persistency](#page-170-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.4 Security](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [10.4.1 Firewall](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [10.5 Safety](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [10.5.1 Platform Health Management](#page-179-1) . . . . . . . . . . . . . . . . . . 180 [10.6 Configuration](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [10.6.1 Update and Configuration Management](#page-182-1) . . . . . . . . . . . . 183 [10.6.2 Vehicle Update and Configuration Management](#page-186-0) . . . . . . . 187

[11 Runtime View](#page-193-0) 194

[12 Deployment View](#page-216-0) 217

[13 Cross-cutting Concepts](#page-219-0) 220

6 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[12.1 Vehicle Software Deployment](#page-216-1) . . . . . . . . . . . . . . . . . . . . . . . 217 [12.2 Deployment of Software Packages on a Machine](#page-217-0) . . . . . . . . . . . . 218

[13.1 Overview of Platform Entities](#page-219-1) . . . . . . . . . . . . . . . . . . . . . . . 220 [13.2 Function Group](#page-220-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 221 [13.3 Function Group State](#page-220-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 221 [13.4 Software Cluster](#page-220-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 221 [13.5 Machine](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 224 [13.6 Manifest](#page-223-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 224 [13.7 Application Design](#page-224-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 225 [13.8 Execution Manifest](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226 [13.9 Service Instance Manifest](#page-225-1) . . . . . . . . . . . . . . . . . . . . . . . . . 226 [13.10 Machine Manifest](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 227 [13.11 Diagnostics deployment](#page-226-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 227 [13.12 Error Handling](#page-228-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 229 [13.13 Trusted Platform](#page-228-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 229

[11.1 Runtime](#page-193-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [11.1.1 Execution Management](#page-193-2) . . . . . . . . . . . . . . . . . . . . . 194 [11.1.2 State Management](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . 199 [11.2 Communication](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [11.2.1 Raw Data Stream](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . . 201 [11.2.2 Time Synchronization](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . 204 [11.3 Storage](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 207 [11.3.1 Persistency](#page-206-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 207 [11.4 Security](#page-210-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [11.4.1 Firewall](#page-210-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [11.5 Safety](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [11.5.1 Platform Health Management](#page-212-1) . . . . . . . . . . . . . . . . . . 213

Architecture

[13.14 Communication Mechanisms](#page-229-0) . . . . . . . . . . . . . . . . . . . . . . . 230 [13.14.1 Lower Layer Protocols](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . 231 [13.14.2 Network and Transport Layer Protocols](#page-231-0) . . . . . . . . . . . . 232 [13.14.3 Application Layer Protocols](#page-233-0) . . . . . . . . . . . . . . . . . . . 234 [13.14.4 Communication APIs](#page-238-0) . . . . . . . . . . . . . . . . . . . . . . 239 [13.15 Service-Oriented Communication](#page-239-0) . . . . . . . . . . . . . . . . . . . . . 240

[A Mentioned Class Tables](#page-241-0) 242

7 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

8 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

guidelines how to apply the standard to concrete development projects.

accordance to [\[1,](#page-10-2) ISO/IEC 42010] and has the following main objectives:

**stakeholder concerns to those viewpoints**.

viewpoint used in this architecture description.

provided in [\[2,](#page-10-3) EXP\_SWArchitecturalDecisions].

freedom for stack vendors in their solution design.

AUTOSAR Adaptive Platform standard.

<span id="page-7-0"></span>**1 Introduction**

architecture model.

<span id="page-7-1"></span>**1.1 Objectives**

**cerns**.

Adaptive Platform.

description.

this architecture description.

Architecture

This explanatory document applies to the AUTOSAR Adaptive Platform. It is recommended to get an overview of the AUTOSAR Adaptive Platform for all members of the

This document is organized as follows. Section [4](#page-12-0) provides an overview of the main requirements for the AUTOSAR Adaptive Platform, the top quality goals of its architecture, and a list of stakeholders that are affected by it. Section [5](#page-15-0) lists requirements that constrain design and implementation decisions or decisions about the development

Section [6](#page-17-0) is the base for discovering trade-offs and sensitivity points in the architecture of the AUTOSAR Adaptive Platform by introducing a quality attribute tree followed by the most important quality scenarios. The system context in which the AUTOSAR Adaptive Platform is intended to be used is outlined in section [7.](#page-22-0) Section [8](#page-26-0) summarizes the fundamental decisions and solution strategies, that shape the architecture of the AUTOSAR Adaptive Platform such as technology decisions or architectural patterns to

Sections [9](#page-45-0) to [12](#page-216-0) explain the software architecture from different view points. First, section [9](#page-45-0) explains the decomposition of the AUTOSAR Adaptive Platform into Functional Clusters and their interdependencies. Then, section [11](#page-193-0) demonstrates how the main use cases are realized using the Functional Clusters in the AUTOSAR Adaptive Platform. Section [12](#page-216-0) shows different scenarios how applications based on the AUTOSAR

Section [13](#page-219-0) provides an overview of concepts and patterns used by the AUTOSAR

9 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

working groups, stack vendors, and application developers.

<span id="page-8-0"></span>**1.2 Scope**

process.

be used.

Adaptive Platform.

<span id="page-8-1"></span>**1.3 Document Structure**

Adaptive Platform may be deployed.

Architecture

<span id="page-9-0"></span>**2 Definition of Terms and Acronyms**

DoIP Diagnostics over Internet Protocol POSIX Portable Operating System Interface

TLS Transport Layer Security UML Unified Modeling Language

SecOC AUTOSAR Secure Onboard Communication

<span id="page-9-3"></span>VISS Vehicle Information Service Specification

This section lists terms that are specific to this document. A list of general terms for

Functional Cluster A logical group of functionality within the AUTOSAR Adaptive

Function Group A set of modeled Processes. See Section [13.2](#page-220-0) for details. Thread The smallest sequence of instructions the can be managed in-

Watchdog An external component that supervises execution of the AU-

10 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

as memory.

the AUTOSAR Adaptive Platform standard.

Platform. Functional Clusters are the second level of abstraction in the building block view (cf. Chapter [9\)](#page-45-0). They are also subject of the individual specification documents that make up

dependently by a scheduler. Multiple Threads can be executed concurrently within one Process sharing resources such

TOSAR Adaptive Platform. See Section [7.2.3](#page-23-1) for details.

<span id="page-9-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

AUTOSAR is provided in the [\[3,](#page-10-4) glossary].

**Term Description**

<span id="page-9-2"></span>**2.2 Definition of Terms**

Architecture

<span id="page-10-0"></span>**3 Related Documentation**

<span id="page-10-1"></span>**3.1 References**

<span id="page-10-4"></span>[3] Glossary

<https://www.iso.org>

<span id="page-10-5"></span>[4] Main Requirements

[13706.pdf](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000_005_001_13706.pdf)

guidelines

<www.swebok.org>

<span id="page-10-10"></span>[9] Specification of Manifest

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_AP\_RS\_General

documented in [\[2,](#page-10-3) EXP\_SWArchitecturalDecisions].

AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

<span id="page-10-6"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-10-9"></span><span id="page-10-8"></span>[7] Agile Software Development: Principles, Patterns, and Practices

[8] Guide to the Software Engineering Body of Knowledge, Version 3.0

<span id="page-10-7"></span>[6] ATAMSM: Method for Architecture Evaluation

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-10-11"></span>[10] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<span id="page-10-13"></span>[12] Time Synchronization Protocol Specification

AUTOSAR\_AP\_EXP\_MACsec

This document provides a high-level overview of the AUTOSAR Adaptive Platform architecture. It is closely related to general requirements for AUTOSAR Adaptive Platform specified in [\[4,](#page-10-5) RS\_Main] and [\[5,](#page-10-6) RS\_General], and the architectural decisions

The individual building blocks of the architecture (Functional Clusters) are specified in separate documents. Each Functional Cluster defines one or more requirements specification(s) (RS document), one or more software specification(s) (SWS document) and one or more explanatory document(s) (EXP document). Please refer to these documents for any details on the AUTOSAR Adaptive Platform standard.

<span id="page-10-2"></span>[1] ISO 42010:2011 – Systems and software engineering – Architecture description

<span id="page-10-3"></span>[2] Explanation of Adaptive and Classic Platform Software Architectural Decisions

[https://resources.sei.cmu.edu/asset\\\_files/TechnicalReport/2000\\\_005\\\_001\\\_-](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000_005_001_13706.pdf)

<span id="page-10-12"></span>[11] Explanation of MACsec and MKA Protocols implementation and configuration

11 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-11-0"></span>[13] Specification of Communication Management

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

<span id="page-11-2"></span>[15] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-11-6"></span>[19] Specification of Intrusion Detection System Protocol AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

<span id="page-11-8"></span>[21] Explanation of Service-Oriented Vehicle Diagnostics

AUTOSAR\_FO\_RS\_DataDistributionService

AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

12 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_FO\_PRS\_SecOcProtocol

AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-11-9"></span>[22] Requirements on Data Distribution Service

AUTOSAR\_AP\_SWS\_Diagnostics

<span id="page-11-11"></span>[24] Specification of Automotive API Gateway

AUTOSAR\_AP\_SWS\_RawDataStream

AUTOSAR\_AP\_SWS\_SensorInterfaces

<span id="page-11-12"></span>[25] Specification of Raw Data Stream

<span id="page-11-13"></span>[26] Specification of Sensor Interfaces

AUTOSAR\_AP\_EXP\_SOVD

<span id="page-11-1"></span>[14] SOME/IP Protocol Specification

<span id="page-11-4"></span>[17] Log and Trace Protocol Specification

<span id="page-11-7"></span>[20] E2E Protocol Specification

<span id="page-11-10"></span>[23] Specification of Diagnostics

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-11-3"></span>[16] Specification of the AUTOSAR Network Management Protocol AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-11-5"></span>[18] Specification of Secure Onboard Communication Protocol

Architecture

In conventional automotive systems ECUs are used to replace or augment electromechanical systems. Those resource constrained, deeply-embedded ECUs typically perform basic control functions by creating electrical output signals (e.g. for actors) based on input signals (e.g. from sensors) and information from other ECUs connected to the vehicle network. Much of the control software is specifically designed and implemented for the target vehicle and does not change significantly during vehicle lifetime. The AUTOSAR Classic Platform standard addresses the needs of these

Recent and future vehicle functions, such as highly automated driving, will introduce complex and computing resource demanding software that shall fulfill strict safety, integrity and security requirements. Such software performs for example, environment perception and behavior planning, and interacts with external backend and infrastructure systems. The software in the vehicle regularly needs to be updated during the life-cycle of the vehicle, due to evolving external systems, improved or added functionality, or security problems. The AUTOSAR Classic Platform standard cannot fulfill the needs of such systems. Therefore, AUTOSAR specifies a second software platform, the AUTOSAR Adaptive Platform. It provides high-performance computing and communication mechanisms as well as a flexible software configuration, for example, to support software update over-the-air. Features that are specifically defined for the AU-TOSAR Classic Platform, such as access to electrical signals and automotive specific bus systems, can be integrated into the AUTOSAR Adaptive Platform but is not in the

This section provides an overview of the basic requirements for the AUTOSAR Adaptive Platform that impact its architecture. The corresponding requirement identifiers are provided in square brackets. Please refer to [\[4,](#page-10-5) RS\_Main] and [\[5,](#page-10-6) RS\_General] for any

The AUTOSAR Adaptive Platform aims to support resource-intensive (memory, cpu) applications on state-of-the-art hardware. Therefore, the AUTOSAR Adaptive Platform shall support high performance computing platforms [RS\_Main\_00002] as well as virtualized environments [RS\_Main\_00511]. The AUTOSAR Adaptive Platform shall be able to run multiple applications in parallel [RS\_Main\_00049], each with concurrent

13 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

details, rationale or intended use-cases of these requirements.

<span id="page-12-0"></span>**4 Overview and Goals**

deeply-embedded systems.

focus of standardization.

<span id="page-12-1"></span>**4.1 Requirements Overview**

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

14 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

15 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

of the AUTOSAR Adaptive Platform.

forces of the AUTOSAR Adaptive Platform. Documentation of the original architectural design of the AUTOSAR Adaptive Platform standard. Documentation of identified technical risks and

chitecture. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the AUTOSAR Adaptive Platform. Guidelines and patterns for Functional

AUTOSAR Adaptive Platform. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the

form and their purpose and provided functionality. Explanation of

the AUTOSAR Adaptive Platform. Overview of extension points

the concepts used in the AUTOSAR Adaptive Platform.

technical debt in the AUTOSAR Adaptive Platform.

Adaptive Platform.

Please refer to the currently un-prioritized list of Quality Attributes in Section [6.1.](#page-17-1)

production and services purposes [RS\_Main\_00260].

**Diagnostics**

<span id="page-14-0"></span>**4.2 Quality Goals**

<span id="page-14-1"></span>**4.3 Stakeholders**

their main expectations.

**Role Expectation**

Architecture

<span id="page-15-0"></span>**5 Architecture Constraints**

fine the desired level of strictness.

<span id="page-15-1"></span>**5.1 Internal Interfaces**

AUTOSAR Adaptive Platform stack vendors.

make use of such internal interfaces.

Platform stack is implemented.

below.

AUTOSAR is a worldwide development partnership of vehicle manufacturers, suppliers, service providers and companies from the automotive electronics, semiconductor and software industry. AUTOSAR standardizes the AUTOSAR Adaptive Platform automotive middleware. The AUTOSAR Adaptive Platform is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to implementers of the standard, as most standards do. On the one hand, more freedom enables competition among the different implementations and a broader choice of properties for users of the AUTOSAR Adaptive Platform. On the other hand, a more strict standardization makes the different implementations compatible and exchangeable (within the standardized scope). Naturally, those attributes are in conflict. It is usually a choice of the standardization organization to evaluate the attributes and de-

The AUTOSAR Classic Platform is rather strict in that sense by specifying a detailed layered software architecture imposing many constraints on its implementations. The AUTOSAR Adaptive Platform launched with a less strict approach. That less strict approach puts constraints on the AUTOSAR Adaptive Platform architecture as outlined

An important architectural constraint is that only interfaces that are intended to be used by applications or interfaces that are used to extend the functionality of the AUTOSAR Adaptive Platform shall be standardized. Internal interfaces between the building blocks of the AUTOSAR Adaptive Platform shall not be standardized. This approach leaves a lot of freedom to design and optimize the internals of an AUTOSAR Adaptive Platform stack. However, it also imposes constraints on how the AUTOSAR Adaptive Platform architecture can be defined and described in this document. Also, this means that it might not be possible to use different functional clusters from different

First, the existence of internal interfaces and their usage by other building blocks is in most cases a recommendation and reflects the original design approach of the authors of the standard. The same applies to any interactions described in this document that

Second, some quality attributes may be hard to ensure in general by the architecture of the standard. Additional measures like security or safety considerations lack well-defined inputs such as data flows or specifications of interdependencies. Consequently, a more thorough design phase is required when an AUTOSAR Adaptive

16 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

Standardization of the AUTOSAR Adaptive Platform is a worldwide distributed effort. The individual building blocks are specified by dedicated working groups in separate documents to be able to scale in that distributed setup. This impacts the way the

First, this document shows interfaces on an architectural level only. This document does not specify details of interfaces such as individual operations. This keeps redundancies and thus dependencies between this document and the documents actually specifying the individual building blocks manageable. Another consequence is that the interactions shown in this document are not based on actual operations specified in the

Second, this document aims to provide guidance for the working groups in specifying the individual building blocks by defining patterns and concepts to solve common problems. This guidance should help to build a uniform and consistent standard from

17 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR Adaptive Platform architecture is described in this document.

interfaces but rather on an architectural level as well.

<span id="page-16-0"></span>**5.2 Distributed Work**

ground up.

Architecture

<span id="page-17-0"></span>**6 Quality Requirements**

stimulus in a certain situation.

<span id="page-17-1"></span>**6.1 Quality Attributes**

their impact on the architecture more comprehensible:

of the AUTOSAR Adaptive Platform.

ture of the AUTOSAR Adaptive Platform.

of those trees are the individual quality attributes.

<span id="page-17-2"></span>**6.1.1 AUTOSAR Adaptive Platform Standard**

to the PO; see also usability below).

change requests (CRs), or concepts.

• Functional suitability

Quality requirements define the expectations of AUTOSAR Adaptive Platform stakeholders for the quality and the attributes of the AUTOSAR Adaptive Platform standard that indicate whether the quality factors are satisfied or not. Section [6.1](#page-17-1) starts by listing the quality attributes that, in the end, are used to assess whether the AUTOSAR Adaptive Platform and its software architecture satisfies the expected quality factors or not. Section [6.2](#page-21-0) then provides quality scenarios that operationalize quality attributes and turn them into measurable quantities by describing the reaction of the system to a

The AUTOSAR Adaptive Platform has many stakeholders with different concerns. Thus, this document uses the following three quality attribute categories that correspond to the three main stakeholder groups in order to make the requirements and

• **AUTOSAR Adaptive Platform Standard:** Quality requirements for the AU-TOSAR standard itself. These requirements may directly affect the architecture

• **AUTOSAR Adaptive Platform Stack:** Quality requirements for an implementation of the AUTOSAR standard as an AUTOSAR stack. These requirements may

• **AUTOSAR Adaptive Application:** Quality requirements for an application based on an AUTOSAR stack. These requirements may transitively affect the architec-

The quality attributes are organized according to the Architecture Tradeoff Analysis Method (ATAM) [\[6\]](#page-10-7) as a tree, one for each of the quality attribute categories. The leafs

**–** The software architecture shall reflect the project objectives (POs) and be the consistent source for all specifications (here: completeness with respect

**–** The standard shall not contain elements that are not traceable to POs,

18 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

19 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

20 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**–** It shall be possible to drop/deprecate elements of the standard.

with low effort, local changes only and no heavy side effects.

implementers in getting a certification, if they follow the standard.)

terms of effort on the modification of the standard).

**–** The maturity of parts of the standard shall be visible.

stage of the change process.

functionality multiple times.

different machines.

<span id="page-19-0"></span>**6.1.2 AUTOSAR Adaptive Platform Stack**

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

21 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

<span id="page-20-0"></span>**6.1.3 AUTOSAR Adaptive Application**

tation for pre-defined platform functionality.

source code itself (source code compatibility).

parts.

same vehicle.

the contents of the standard.

versions of the same service.

Architecture

There are currently no quality scenarios defined for the AUTOSAR Adaptive Platform.

22 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-21-0"></span>**6.2 Quality Scenarios**

Architecture

Watchdog

«aapNativeInterf... Platform Health Management:: WatchdogInterface

«aapInternal» TCP/IP Stack

<span id="page-22-0"></span>**7 System Scope and Context**

«aapInternal» Multi-Process System Interface

<span id="page-22-5"></span><span id="page-22-1"></span>**7.1 Adaptive Application**

<span id="page-22-2"></span>**7.2 Dependencies**

<span id="page-22-3"></span>**7.2.1 Crypto Provider**

AUTOSAR Adaptive Platform

This chapter provides an overview of the AUTOSAR Adaptive Platform system context by separating the AUTOSAR Adaptive Platform and its communication partners (e.g., external systems). Considering Figure [7.1,](#page-22-4) there are three categories of communication partners for the AUTOSAR Adaptive Platform.

Adaptive Application

«aapInternal» Non-volatile Storage

<span id="page-22-4"></span>**Figure 7.1: Overview of AUTOSAR Adaptive Platform and its context**

The AUTOSAR Adaptive Platform is conceptually a middleware. AUTOSAR Adaptive Platform provides services to [Adaptive Application](#page-22-5)s beyond those available from the underlying operating system, drivers, and extensions (cf. Section [7.2\)](#page-22-2). Section [7.3](#page-23-2) describes the third category that are external systems communicating with (an

[Adaptive Application](#page-22-5)s are built on the functionality provided by the AUTOSAR Adaptive Platform. They directly use the various interfaces provided by the individual building blocks of AUTOSAR Adaptive Platform described in more detail in chapter [9.](#page-45-0)

Crypto Provider is a component that provides implementations of cryptographic

23 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use»

«use» «use» «use» «use»

«use»

Operating System

«aapInternal» Single-Process POSIX API

[Adaptive Application](#page-22-5) via) AUTOSAR Adaptive Platform.

routines and hash functions to the AUTOSAR Adaptive Platform.

Architecture

The [Operating System](#page-23-3) is the main component that AUTOSAR Adaptive Platform uses to provide its services. The [Operating System](#page-23-3) controls processes and threads, and provides inter-process communication facilities. The [Operating Sys](#page-23-3)[tem](#page-23-3) also provides access to network interfaces, protocols like TCP/IP, and access to

The [Watchdog](#page-23-4) is a component to control the hardware watchdog of the machine an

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

24 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«device» ECU

0..\*

«device» Data Repository

«executionEnvironm... Log Sink

«executionEnvironm... Security Event Sink

«executionEnviron... Third-Party Platform

«executionEnviron... Adaptive Platform

<span id="page-23-3"></span><span id="page-23-0"></span>**7.2.2 Operating System**

non-volatile storage.

<span id="page-23-4"></span><span id="page-23-1"></span>**7.2.3 Watchdog**

AUTOSAR Adaptive Platform runs on.

<span id="page-23-2"></span>**7.3 External Systems**

«device» Diagnostic Tester

«device» Backend

«device» Ad-Hoc Endpoint

Platform is intended to interface.

Architecture

A tester is considered a physical or virtual device, which is located external to the Vehicle Network. It may request diagnostic services to be handled by the AUTOSAR Adaptive Platform, for instance a UDS request that is processed by [Diagnostic Manage-](#page-141-2)

Network node or network gateway that exchanges data with the AUTOSAR Adaptive Platform usually via TCP/IP protocol suite and is reachable via a public or a private IP address. Examples include an OEM cloud service node, a node in a private, e.g. home

A node which communicates via wireless links (single hop or multi-hop connection) with an AUTOSAR Adaptive Platform instance. Therefore, availability of services is constrained to regional proximity (distance usually from few meters up to a few hundred meters). Examples include a stationary roadside infrastructure or a road side user (e.g.

<span id="page-24-5"></span>An AUTOSAR Adaptive Platform instance may need to exchange information with another [AUTOSAR Adaptive Platform](#page-24-5) instance. Examples include the communication between [Vehicle Update and Configuration Management](#page-133-1) and one or more [Update and Configuration Management](#page-128-2) instances to distribute and install

<span id="page-24-6"></span>An AUTOSAR Adaptive Platform instance may also need to exchange information with an [AUTOSAR Classic Platform](#page-24-6) instance. Examples include sending/receiving controller signals (e.g. transmitted via CAN bus) that are translated to ara::com services connected via Ethernet network by an [AUTOSAR Classic Platform](#page-24-6) in-

25 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

network, or a node connected to the public internet.

<span id="page-24-0"></span>**7.3.1 Diagnostic Tester**

[ment](#page-141-2).

<span id="page-24-1"></span>**7.3.2 Backend**

<span id="page-24-2"></span>**7.3.3 AdHoc Endpoint**

device attached to pedestrian).

<span id="page-24-3"></span>**7.3.4 AUTOSAR Adaptive Platform**

Software Packages in the vehicle.

<span id="page-24-4"></span>**7.3.5 AUTOSAR Classic Platform**

stance.

Architecture

An objective of AUTOSAR is to enable service oriented communication between an AUTOSAR Adaptive Platform instance and a 3rd-party Platform instance. Even though a gateway function to map protocol data on both endpoints has not yet been specified,

A data repository may host/store data associated with events generated within the AU-TOSAR Adaptive Platform, such as log events by [Log and Trace](#page-58-1) or security events by [Intrusion Detection System Manager](#page-117-1) functional clusters. Such a reposi-

26 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

this possibility is considered for the modelling of external actors.

tory is located external to the AUTOSAR Adaptive Platform.

<span id="page-25-0"></span>**7.3.6 Third-party Platform**

<span id="page-25-1"></span>**7.3.7 Data Repository**

Architecture

The AUTOSAR Adaptive Platform is a standard for an automotive middleware. It is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to its implementers by defining requirements and software

To support the complex applications, while allowing maximum flexibility and scalability in processing distribution and compute resource allocations, AUTOSAR Adaptive Platform follows the concept of a service-oriented architecture (SOA). In a serviceoriented architecture a system consists of a set of services, in which one may use another in turn, and applications that use one or more of the services depending on its needs. Often service-oriented architectures exhibit system-of-system characteristics, which AUTOSAR Adaptive Platform also has. A service, for instance, may reside on a local ECU that an application also runs, or it can be on a remote ECU, which is also running another instance of AP. The application code is the same in both cases the communication infrastructure will take care of the difference providing transparent communication. Another way to look at this architecture is that of distributed computing, communicating over some form of message passing. At large, all these represent the same concept. This message passing, communication-based architecture can also benefit from the rise of fast and high-bandwidth communication such as Ethernet.

The building blocks of the AUTOSAR Adaptive Platform architecture are refined stepby-step in this document according to the model depicted in figure [8.1.](#page-27-1) The top-level categories are chosen to give an overview from a users perspective what kind of functionality the AUTOSAR Adaptive Platform provides. A category contains one or more Functional Clusters. The Functional Clusters of the AUTOSAR Adaptive Platform are defined to group a specific coherent technical functionality. Functional Clusters themselves specify a set of interfaces and components to provide and realize that technical functionality. The building block view also contains information of the Functional Clusters interdependencies based on interfaces from other Functional Clusters they use. However, note that these interdependencies are recommendations rather than strict specifications because they would constrain implementa-

27 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

specifications that need to be fulfilled without specifying how.

<span id="page-26-0"></span>**8 Solution Strategy**

<span id="page-26-1"></span>**8.1 Architectural Approach**

<span id="page-26-2"></span>**8.2 Decomposition Strategy**

tions.

Architecture

Functional Clusters within the platform. Internal interfaces shall be realized by components that are part of the respective stack implementation (i.e., another Functional Cluster, additional middleware, drivers, or the operating

used only by Functional Clusters within the platform. Platform extension interfaces shall be realized either by third-party components (including application-level components) or components are part of the respective stack implementation (i.e., another Functional Cluster, additional

middleware, drivers, or the operating

platform. Such interfaces may be used by Adaptive Applications and other Functional Clusters within the platform.

**Category**

**Functional Cluster**

1..\*

<span id="page-27-1"></span>**Interface Component** 1..\* 1..\*

**Figure 8.1: Type model of building blocks**

The UML diagrams presented in this document use a UML profile to provide a more precise semantics of the elements and relationships. Table [8.1](#page-0-0) provides an overview of the stereotypes in that profile and their semantics. The names of all stereotypes that are specific to the AUTOSAR architecture are prefixed with *aap* (short for AUTOSAR Architecture Profile) to make them easily distinguishable from standard UML stereo-

aapInternal Interface Internal interfaces shall be used only by

aapPlatformExtension Interface Platform extension interfaces shall be

aapAPI Interface An interface of the public API of the

5

28 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

system).

system).

*Stereotype UML Meta-Class Semantics*

<span id="page-27-0"></span>**8.3 UML Profile**

types and keywords.

Architecture

programming language of the stack

element in the Manifest using the InstanceSpecifier pattern. Such interfaces are either defined in the respective programming language of the

stack implementation or they are generated in that language by the stack tooling. The property Generated specifies if they are generated.

and configured in the Manifest. The tooling of the stack implementation will

implementations of these interfaces in the respective programming language.

Denotes that the underlying relationship is configured in the Manifest using a provided port ([PPortPrototype](#page-243-0)).

Denotes that the underlying relationship is configured in the Manifest using a required port ([RPortPrototype](#page-245-0)).

informative character. A concrete stack implementation may use a different design (name, type of message, order of

generate stub and skeleton

ara::com service interface.

ara::com service interface.

Adaptive Platform.

service interface.

messages).

implementation.

4

aapNativeInterface Interface An interface defined in the respective

<span id="page-28-2"></span>aapPortInterface Interface An [aapPortInterface](#page-28-2) relates to an

aapAraComServiceInterface Interface An ara::com service interface defined

aapFunctionalCluster Component A functional cluster of the AUTOSAR

aapServiceField Property A field specified as part of an ara::com

<span id="page-28-3"></span>aapInformative Message Denotes that the message only has an

**Table 8.1: Overview of Stereotypes**

C++ is the programming language of choice for the AUTOSAR Adaptive Platform and [Adaptive Application](#page-22-5)s. C++ was chosen due to its safer programming model

29 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

aapServiceMethod Operation A method specified as part of an

aapServiceEvent Property An event specified as part of an

aapCallbackMethod Operation A method that acts as a callback.

Realization

Realization

aapProvidedPort Usage,

aapRequiredPort Usage,

<span id="page-28-0"></span>**8.4 Technology**

<span id="page-28-1"></span>**8.4.1 Implementation Language**

*Stereotype UML Meta-Class Semantics*

Architecture

(compared to C) and availability of certified compilers that produce highly optimized machine code. Such properties are especially important for safety- and performancecritical, real-time applications (such as typical [Adaptive Application](#page-22-5)s) where C++

Although the design for AUTOSAR Adaptive Platform as a service-oriented architecture inherently leverages parallel processing, the advancement of (heterogeneous) manycore processors offers additional opportunities. The AUTOSAR Adaptive Platform is designed to scale its functionality and performance as (heterogeneous) many-core technologies advance. Hardware and platform interface specifications are one part of that equation. However, advancements in operating system and hypervisor technologies as well as development tools (for example automatic parallelization) are also crucial and are to be fulfilled by AUTOSAR Adaptive Platform providers, the software

The architecture of the AUTOSAR Adaptive Platform is based on several design prin-

AUTOSAR Adaptive Platform aims to leverage existing standards and specifications wherever possible. For example, AUTOSAR Adaptive Platform ist built on the existing and open C++ standard (cf. Section [8.4.1\)](#page-28-1) to facilitate a faster development of the AUTOSAR Adaptive Platform itself and benefiting from the eco-systems of such standards. It is, therefore, a critical focus in developing the AUTOSAR Adaptive Platform specification not to casually introduce a new replacement functionality that an existing standard already offers. For instance, no new interfaces are casually introduced just because an existing standard provides the functionality required but the interface is

The SOLID principles [\[7\]](#page-10-8) are a central part of the design principles of AUTOSAR. While these five principles are all valid, only the Single-responsibility Principle, the Interface Segregation Principle and the Dependency Inversion Principle are relevant on the ab-

30 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

straction level of this document. Therefore, they are elaborated in the following.

has become more and more popular in the software industry and academics.

<span id="page-29-0"></span>**8.4.2 Parallel Processing**

industry, and academics.

<span id="page-29-1"></span>**8.5 Design Principles**

ciples that are outlined below.

superficially hard to understand.

<span id="page-29-3"></span>**8.5.2 SOLID principles**

<span id="page-29-2"></span>**8.5.1 Leveraging existing standards**

Architecture

**8.5.2.1 Single-responsibility Principle**

**8.5.2.2 Interface Segregation Principle**

**8.5.2.3 Dependency Inversion Principle**

mentation) should depend on abstractions.

<span id="page-30-0"></span>**8.5.3 Acyclic Dependencies Principle**

building blocks should form a directed acyclic graph.

to perform proper integration tests.

aligned with its responsibility.

face.

deployment.

The single-responsibility principle (SRP,SWEBOK3) [\[7\]](#page-10-8) states that a component or class should be responsible for a single part of the overall functionality provided by the software. That responsibility should be encapsulated by the component or class. The services provided by the component or class (via its interface(s)) should be closely

The single-responsibility principle minimizes the reasons (i.e. a change to the single responsibility) that require a change to its interface. Thus, it minimizes impact on clients

The interface segregation principle (ISP) [\[7\]](#page-10-8), [\[8\]](#page-10-9) states that clients should not be forced to depend on methods that they don't use. As a consequence of the interface segre-

Similar to the single-responsibility principle, the segregation of interfaces reduce the impact of a change to an interface to the clients and suppliers of an segregated inter-

The dependency inversion principle (DIP) [\[7\]](#page-10-8), [\[8\]](#page-10-9) states that high-level building blocks should not depend on low-level building blocks. Both should depend on abstractions (e.g. interfaces). Furthermore, the dependency inversion principle states that abstractions (e.g. interfaces) should not depend on details. Details (e.g. a concrete imple-

The dependency inversion principle results in a decoupling of the implementations of building blocks. This is important to scale implementation efforts (cf. Section [5.2\)](#page-16-0) and

The acyclic dependencies principle (ADP) [\[7\]](#page-10-8), [\[8\]](#page-10-9) states that dependencies between

The acyclic dependencies principle helps to identify participating building blocks and reason about error propagation and freedom from interference. In general, it also reduces the extend of building blocks to consider during activities such as test, build and

31 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

of such an interface and leads to a more maintainable architecture (or code).

gation principle, interfaces should be split up to reflect different roles of clients.

Architecture

<span id="page-31-0"></span>**8.5.4 Versioning of the Service Interface API**

changes.

<span id="page-31-1"></span>**8.5.5 Platform Extensions**

subsequent sections.

**8.5.5.1 Callout**

**8.5.5.1.1 Purpose**

OEM needs.

Communication API of the AUTOSAR Adaptive Platform is split into several abstraction layers, each of which can use its own versioning schema to define compatibility rules on that layer. Versioning of the Service Interface API should not be mixed with versioning of the transport layer mechanism (e.g. SOME/IP), as the transport layer may define its own compatibility rules based on the features used, and its version is separated from that one defined for the Service Interface API, which belongs to the application layer. But when the major version of the Service Interface is increased, the transport layer version needs to be updated as well to indicate the influence of Service Interface level

The AUTOSAR Adaptive Platform supports extensions of its behavior by an OEM using standardized extension interfaces, so called Platform Extension Interfaces. The use of Platform Extension Interfaces is limited to cases in which it is easier to provide an implementation of a behavior rather than configuring a generic behavior via the Manifest. The implementation of a Platform Extension Interface is always provided by an OEM. Similar interfaces (e.g., [Callback](#page-32-0)s) that extend the behavior of the AUTOSAR Adaptive Platform but are implemented by an Adaptive Application are not considered to be Platform Extension Interfaces.

The Adaptive Platform differentiates between three types of platform extension interfaces, [Callout](#page-31-2), [Callback](#page-32-0), and [Plugin](#page-34-0). These interface types are described in the

<span id="page-31-2"></span>The Callout pattern relies on the extension providing an implementation of one or more functions or classes with a standardized name and signature. No implementation is provided for Callouts by the stack vendor but they may be used by the Adaptive Platform. The Callout becomes a part of the stack (e.g., an executable of a daemon process). If the functions or classes are not implemented, the application or Adaptive

A Callout is intended for adapting a specific mechanism in the Adaptive Platform to

32 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Platform will not compile or fail to start due to missing dependencies.

Architecture

The Callout pattern is applicable if exactly one such extension needs to be provided

There is no special behavior necessary to define a Callout. The registration of the

It is mandatory to provide an implementation of a Callout. This pattern adds no

<span id="page-32-0"></span>The Callback pattern relies on a dynamic registration of functionality to be invoked

The main purpose of Callbacks is to signal events e.g., asynchronous results. If the Callback is registered from higher level functionality (i.e., an Adaptive Application), the Callback is however not considered to be a Platform Extension Inter-

33 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Platform Extension Interface is performed statically by the linker.

• [Freshness Value Manager](#page-70-0) in [Communication Management](#page-68-2)

for a given project and no runtime variability is required.

There is no special structure necessary to define a Callout.

runtime overhead and no registration at runtime is necessary.

asynchronously by the Adaptive Platform at a later point in time.

**8.5.5.1.2 Applicability**

**8.5.5.1.3 Class Structure**

**8.5.5.1.5 Consequences**

**8.5.5.1.6 Examples**

**8.5.5.2 Callback**

**8.5.5.2.1 Purpose**

face.

**8.5.5.1.4 Behavior**

Architecture

This pattern is applicable if the behavior extension can be realized in a single function. The pattern is also applicable if the extension should be changed during runtime and/or there should be more than one Callback registered. Parameters in a Callback may be used to transfer data from the AUTOSAR Adaptive Platform to the Callback only. Return values may be used to transfer data from the Callback back to the AUTOSAR

There are two supported patterns to realize callbacks in the Adaptive Platform:

1. By implementing a std::function in the Adaptive Application and registering (and unregistering) it at runtime with the Adaptive Platform. Registration may be optional (e.g., by a setter method) or mandatory (e.g., as parameter in the construc-

2. By implementing a skeleton and providing an implementation for a pure virtual function. The implementation is then mandatory. Additional functionality can be provided by the base class of the skeleton. In AUTOSAR, the derived class is typically addressed with an InstanceSpecifier (please refer to ara::com Skeleton

Callbacks need to be registered and unregistered at runtime by the Adaptive Applica-

Results or notifications that occurred prior to the registration or after the unregistration will get lost. The Callback pattern introduces overhead for registering and unregistering. In case of the skeleton approach, additional runtime overhead may result from

1. There are currently no such Callbacks in the Adaptive Platform that are Plat-

34 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**8.5.5.2.2 Applicability**

Adaptive Platform.

tor).

**8.5.5.2.3 Class Structure**

as an example).

**8.5.5.2.5 Consequences**

using a virtual function.

**8.5.5.2.6 Examples**

form Extension Interfaces.

2. [DownloadService](#page-151-0) in [Diagnostic Management](#page-141-2).

**8.5.5.2.4 Behavior**

tion.

Architecture

<span id="page-34-0"></span>The Plugin pattern relies on a dynamic registration of a class together with meta-

The Plugin pattern is intended to extend or adapt an existing framework with a larger

This pattern is applicable if any number of extensions shall provide their behavior to the Adaptive Platform an a concrete behavior needs to be chosen at runtime based on

A Plugin is an implementation of an abstract base class. It is registered with metainformation (e.g., an identifier obtained by calling GetID() in figure [8.2\)](#page-34-1) to be able to choose the right implementation at runtime. Alternatively, a plugin may decide itself if

Adaptive Platform

Plugin Interface

+ Matches(String): boolean + Operation1(): int + Operation2(): void

<span id="page-34-1"></span>**Figure 8.2: Class Structure of a Plugin**

The Plugin needs to be registered with the Adaptive Platform. The methods of the

35 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Plugin2 + Matches(String): boolean + Operation1(): int + Operation2(): void

Platform Extension 2

it can handle a certain request (e.g., by calling Matches() in figure [8.2\)](#page-34-1).

+ GetID()

Platform Extension 1

Plugin1 + Matches(String): boolean + Operation1(): int + Operation2(): void

Plugin are then called by the Adaptive Platform.

**8.5.5.3 Plugin**

**8.5.5.3.1 Purpose**

number of functions.

e.g., input data.

**8.5.5.3.2 Applicability**

**8.5.5.3.3 Class Structure**

**8.5.5.3.4 Behavior**

information for selecting a Plugin at runtime.

Architecture

This pattern requires a registration of the Plugin(s) at runtime. It is recommended to register the plugins via the Manifest. This way, the AUTOSAR Adaptive Platform can ensure that the extension is initialized/deinitialized correctly. Having a fixed list of plugins defined in the Manifest also makes safety considerations easier because all possible implementations and the conditions under which they are used are known.

This pattern adds some runtime overhead to differentiate between the Plugin, usually by means of virtual functions. Using this pattern may complicate safety- and security

There are three supported variants to configure Plugins in the Manifest. A variant

In this variant, the meta-class for configuring the Plugin type (XYPluginConfiguration in figure [8.3\)](#page-35-0) specifies an additional attribute (implementation in figure [8.3\)](#page-35-0) that is used to define the full qualified name of the class that implements the plugin.

> <span id="page-35-0"></span>XYPluginConfiguration + implementation: ClassNameString

**Figure 8.3: Excerpt of Meta-Model**

In the Manifest, one may then create any number of such Plugin configurations

36 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Referrable

+ shortName: Identifier

audits since the concrete implementation is chosen at runtime.

• [CryptoProvider](#page-96-0) in [Cryptography](#page-93-1)

**8.5.5.3.7 Configuration Patterns**

**8.5.5.3.7.1 Reference to Class**

• [UDS transport protocols](#page-154-0) in [Diagnostic Management](#page-141-2)

may be chosen based on the pros and cons listed for each variant.

and refer to the concrete classes that implement the Plugins.

**8.5.5.3.5 Consequences**

**8.5.5.3.6 Examples**

Architecture

PluginA: XYPluginConfiguration + implementation = a::b::PluginA + shortName = pluginA

PluginB: XYPluginConfiguration + implementation = c::d::PluginB + shortName = pluginB

**Figure 8.4: Example of Configuration in the Manifest**

The tooling needs to generate additional code based on the Manifest that registers an instance of the class specified in the Plugin configuration with the Adaptive Plat-

> Adaptive Platform XYPlugin + GetID(): String + Operation1(): void + Operation2(): int

Provided by OEM

**Figure 8.5: Example of Plugin Class Structure**

• High flexibility in the naming and namespace of the class that implements a Plu-

• Immediate feedback by the compiler/linker if a Plugin implementation is missing

This patterns defines Plugins in the Manifest without specifying an implementation. A header file needs to be generated that defines a class with a unique name that implements the respective Plugin (e.g., the class name and namespace of the generated class is derived from the plugin's short name path in the Manifest). An implementation needs to be provided according to the generated header file. Additional code needs to be generated that registers an instance of the generated classes with

37 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

c::d::PluginB + GetID(): String + Operation1(): void + Operation2(): int

a::b::PluginA + GetID(): String + Operation1(): void + Operation2(): int

• References to implementation classes in the Manifest.

the stack using the identifier (e.g., the shortName) of the Plugin.

form using the identifier (e.g., the shortName) of the Plugin.

Pros:

Cons:

gin.

or malformed.

**8.5.5.3.7.2 Generated Plugin Definition**

Architecture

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

The tooling needs to generate a class definition (i.e. a header file) for each Plugin configuration. The name of that class is derived from the full qualified name of the Plugin configuration. The tooling also needs to generate additional code based on the Manifest that registers an instance of that generated class with the Adaptive Platform using the identifier (e.g., the shortName) of the Plugin. The OEM then needs to provide an implementation of the generated class definitions similar to the

Provided by OEM

**Figure 8.8: Example of Plugin Class Structure**

38 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Generated

«interface» PluginB + GetID(): String

PluginB + Operation1(): void

«interface» PluginA + GetID(): String

PluginA + Operation1(): void

Adaptive Platform XYPlugin + GetID(): String + Operation1(): void

the Plugin.

[Callout](#page-31-2) pattern.

Architecture

Pros:

Cons:

Pros:

Cons:

gin.

actually executed.

or malformed.

**8.5.5.3.7.3 Dynamic Library**

• No references to implementation classes in the Manifest.

Referrable + shortName: Identifier

ing system needs to support dynamic libraries.

• No code generation / tooling required.

• Immediate feedback by the compiler/linker if a Plugin implementation is missing

• No flexibility in the naming and namespace of the class that implements a Plu-

This patterns defines plugins in the Manifest by means of dynamic libraries that are part of a [SoftwareCluster](#page-246-0). In this variant, the meta-class for configuring the plugin type (XYPluginConfiguration) refers to exactly one DynamicLibrary. The DynamicLibrary is packaged as a separate file in the resulting Software Package.

ARElement

XYPluginConfiguration DynamicLibrary

**Figure 8.9: Excerpt of Meta-Model**

In the Manifest, one may then create any number of such plugin configurations. The DynamicLibrary must contain an implementation of the plugin class which is a concrete class in this variant (i.e., the method names must be known). The registering/unregistering requires no generated code and can be done completely inside the AUTOSAR Adaptive Platform by loading the library dynamically. However, the operat-

• High flexibility in the naming and namespace of the class that implements a Plu-

• Missing or malformed Plugin implementation can only be detected at runtime.

• May complicate safety considerations because it is harder to prove which code is

39 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+library 1

gin. Implementations might not be directly reusable across projects.

Architecture

• Cannot be used with statically linked binaries.

The [Offer/StopOffer pattern](#page-39-1) was originally invented to control the invocations of callbacks for ara::com service interfaces. The pattern is called 'Offer/StopOffer' due to the names of the two functions that enable and disable invocations. The [Offer/-](#page-39-1) [StopOffer pattern](#page-39-1) generalized that approach and is now applied in several differ-

The [Offer/StopOffer pattern](#page-39-1) controls when asynchronous callbacks may be invoked on an object. It decouples the lifecycle of an object from the ability to handle asynchronous callbacks. The [Offer/StopOffer pattern](#page-39-1) guards against raceconditions that could arise if callbacks were already enabled during construction and

The [Offer/StopOffer pattern](#page-39-1) is applicable if the handling of asynchronous callbacks shall be decoupled from the registration of the callback or the lifetime of the

• **Variant 1 - Skeleton Approach**: The first variant is called 'skeleton approach' because it was first used in the skeleton class generated for an ara::com service interface. This variant makes use of inheritance. The Offer and StopOffer functions are defined and implemented in an abstract base class (ServiceSkeleton). One or more pure virtual function(s) in the abstract base class define the signature(s) of the callback(s) (ServiceOperation). An application needs to provide a concrete class that implements the pure virtual function(s). The functions Offer and StopOffer should be final. The application-provided destructor needs to call StopOffer to prevent invocations of the callback on a

40 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

the callback would be invoked while the object is not yet fully initialized.

The [Offer/StopOffer pattern](#page-39-1) has two variants (see [Figure](#page-40-0) [8.10\)](#page-40-0).

<span id="page-39-1"></span><span id="page-39-0"></span>**8.5.6 Offer/StopOffer Pattern**

ent functional clusters.

**8.5.6.2 Applicability**

**8.5.6.3 Class Structure**

destructed object.

object that defines a callback function.

**8.5.6.1 Purpose**

Architecture

• **Variant 2 - std::function**: The second variant does not require inheritance. The Offer and StopOffer functions are defined in a concrete class (Service) together with a function to register a std::function (provided by the application) as a callback (RegisterCallback). The class Service should be final.

Variant 1: Skeleton Variant 2: Callback

**Figure 8.10: Variants of the Offer/StopOffer Pattern**

Offer should ignore repeated calls (without calling StopOffer in between). Other kinds of errors can be reported with the [Result](#page-66-1), for example if a daemon process is not available. The application is responsible for retrying the operation or e.g., terminating. An application is free to add logical supervisions to detect repeated / unintended calls

StopOffer should ignore repeated calls (without calling Offer in between). StopOffer is not expected to fail in a recoverable way (that is why no [Result](#page-66-1) is returned). Once the call to StopOffer has completed, the callback is not invoked afterwards. If a callback is executed when StopOffer is called, StopOffer needs to block until the callback has finished. That way, the application can be sure that once StopOffer has completed it is safe to free any resources required by the callback. An application is free to add logical supervisions to detect repeated / unintended calls

Please note that the [Offer/StopOffer pattern](#page-39-1) can be extended in several ways to fit specific use cases, for example to have control over the order and execution context (thread) of callbacks by means of an Executor. Also the names of the Offer,

41 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ara::core::Result<void> Offer() final noexcept;

Service - executeCallback(): T + Offer(): Result

+ RegisterCallback(function): void

+ StopOffer(): void

ServiceSkeleton + Offer(): Result + ServiceOperation(): void + StopOffer(): void

<span id="page-40-0"></span>ServiceImpl + ServiceOperation(): void

**8.5.6.3.1 Offer()**

to Offer.

**8.5.6.3.2 StopOffer()**

to StopOffer.

StopOffer should be defined as:

void StopOffer() final noexcept;

Offer should be defined as:

Architecture

StopOffer, and all other functions are not fixed and more meaningful names could

**– ServiceSkeleton**: An abstract class providing the functionality to enable/disable the invocation of the callback(s) (Offer and StopOffer). It also defines at least one pure virtual function at defines the signature for the callback (ServiceOperation). The ServiceSkeleton is defined as

**– ServiceImpl**: Inherits from the ServiceSkeleton and implements the

**– Service**: Provides functionality to register one or more callbacks (RegisterCallback, but could also be done in a constructor if the callback is mandatory) and functionality to enable/disable the invocation of the call-

callbacks. The ServiceImpl class is part of the application.

[Figure](#page-42-0) [8.11](#page-42-0) shows the registration, the usage, and the de-registration of a callback for

42 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

be chosen.

**8.5.6.3.3 Participants**

• **Variant 1 - Skeleton Approach**:

• **Variant 2 - std::function**:

**Variant 1 - Skeleton Approach**.

**8.5.6.4 Behavior**

part of the Adaptive Platform API.

back(s) (Offer and StopOffer).

Architecture

Application

Offer(): Result

StopOffer()

Application

Offer(): Result

RegisterCallback(function)

StopOffer()

operator()

loop

loop

**Variant 2 - std::function**.

ServiceImpl

Application Service: Functional Cluster

«aapInformative» enableServiceRequests()

request service() «aapInformative»

<span id="page-42-0"></span>notify about stopoffer() «aapInformative»

notify about offer() «aapInformative»

«aapInformative» disableServiceRequests()

**Figure 8.11: Variant 1 - Skeleton Approach**

[Figure](#page-42-1) [8.12](#page-42-1) shows the registration, the usage, and the de-registration of a callback for

notify about offer() «aapInformative»

«aapInformative» enableServiceRequests()

> request service() «aapInformative»

<span id="page-42-1"></span>notify about stopoffer() «aapInformative»

**Figure 8.12: Variant 2 - std::function**

43 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

executeCallback(): T

«aapInformative» disableServiceRequests()

Application :Service Functional Cluster

ServiceOperation()

Architecture

The [Offer/StopOffer pattern](#page-39-1) requires more setup due to two separate calls to create/register the callback and to enable invocations. **Variant 1 - Skeleton Approach**

may also introduce a small runtime overhead due to the use of virtual functions.

• [SecurityAccess](#page-149-0) and many other APIs in [Diagnostic Management](#page-141-2).

The AUTOSAR Adaptive Platform supports the incremental deployment of applications, where resources and communications are managed dynamically to reduce the effort for software development and integration, enabling short iteration cycles. Incremental deployment also supports explorative software development phases. For product delivery, the AUTOSAR Adaptive Platform allows the system integrator to carefully limit dynamic behavior to reduce the risk of unwanted or adverse effects allowing safety qualification. Dynamic behavior of an application will be limited by constraints stated in the Execution Manifest (cf. Section [13.8\)](#page-225-0), for example, dynamic allocation of resources and communication paths are only possible in defined ways, within configured ranges. Implementations of an AUTOSAR Adaptive Platform may further remove dynamic capabilities from the software configuration for production use. Examples of

• Generated skeleton for ara::com service interfaces.

• [RecoveryAction](#page-125-0) in [Platform Health Management](#page-123-2)

**8.5.6.5 Consequences**

**8.5.6.6 Examples**

<span id="page-43-0"></span>**8.6 Deployment**

reduced behavioral dynamics might be:

• Pre-determination of the service discovery process

• Fixed allocation of processes to CPU cores

• Execution of authenticated code only

• Access to pre-existing files in the file-system only

• Restriction of dynamic memory allocation to the startup phase only

• Constraints for AUTOSAR Adaptive Platform API usage by applications

44 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

• Fair scheduling policy in addition to priority-based scheduling

Architecture

<span id="page-44-0"></span>**8.7 Verification and Validation**

specifications.

The AUTOSAR Adaptive Platform standard uses a dedicated implementation of the standard (AUTOSAR Adaptive Platform Demonstrator) to validate the requirements and to verify the (still abstract) software design imposed by the individual software

45 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

This chapter provides an overview of the static structure of the AUTOSAR Adaptive Platform by describing the high-level building blocks and their inter-dependencies. Please note that the use of interfaces between Functional Clusters in the AU-TOSAR Adaptive Platform is currently not standardized. An implementation of the AU-TOSAR Adaptive Platform is free to define its own internal interfaces between Functional Clusters or use different standardized interfaces than presented in this doc-

The description of all building blocks (FunctionalClusters) in this chapter uses the same pattern. Each FunctionalCluster is described in a separate section of the document that starts with an overview of the FunctionalCluster as outlined in [Ta](#page-0-0)[ble](#page-0-0) [9.1.](#page-0-0) The overview is followed by a sub-section called "Defined interfaces" that lists all architectural interfaces specified in the namespace(s) of the FunctionalCluster. Each interface is detailed in a separate table. Please be aware that those interfaces do not correspond to classes in the ARA API in all cases, for example, there are additional interfaces defined to group C++ non-member functions because there is no such

<span id="page-45-0"></span>**9 Building Block View**

*Name:* The long name of the functional cluster. *Short Name:* The short name of the functional cluster.

*Category:* The category of the functional cluster (see [Section](#page-45-1) [9.1](#page-45-1) for an overview).

*Responsibilities:* A description of the responsibilities of the FunctionalCluster.

*Daemon-based:* Denotes if the FunctionalCluster is intended to be implemented with a separate daemon

**Table 9.1: Example of a Functional Cluster overview table**

The second to last subsection "Provided interfaces" lists all interfaces provided by the FunctionalCluster to other FunctionalClusters. The last subsection "Required interfaces" lists all interfaces required by the FunctionalCluster from other FunctionalClusters and external components like the operating system. However, an implementation of the AUTOSAR Adaptive Platform is free to define its own internal interfaces between Functional Clusters or use different standardized interfaces

Figure [9.1](#page-46-2) provides an overview of the different categories of building blocks available in the AUTOSAR Adaptive Platform. The categories are explained in more detail in the

46 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

than presented in the sections "Provided interfaces" and "Required interfaces".

process or not. An implementation of the AUTOSAR Adaptive Platform is free to deviate from that.

ument.

concept in UML.

<span id="page-45-1"></span>**9.1 Overview**

subsequent sections.

Architecture

AUTOSAR Adaptive Platform

<span id="page-46-2"></span>Diagnostics

**gories**

<span id="page-46-0"></span>**9.2 Runtime**

daemon-based

«aapFunctionalCluster» Execution Management

«aapFunctionalCluster» Operating System Interface

*Short Name:* exec *Category:* Runtime *Daemon-based:* Yes

<span id="page-46-1"></span>**9.2.1 Execution Management**

*Name:* Execution Management

Runtime Communication Storage

Security Safety Configuration

«aapFunctionalCluster» State Management

daemon-based

**Figure 9.1: Overview of the AUTOSAR Adaptive Platform and its building block cate-**

**Figure 9.2: Functional Clusters in category Runtime**

<span id="page-46-3"></span>5

47 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalCluster» Log and Trace

Architecture

AUTOSAR AP R24-11

«aapFunctionalCluster» Core

4

Platform and [Adaptive Application](#page-22-5)s. That is, it starts, configures, and stops Processes as configured in Function Group States using interfaces of the [Operating System](#page-23-3). The [Operating System](#page-23-3) is responsible for runtime scheduling of those Processes. The configuration

[Execution Management](#page-46-3) is the entry point of AUTOSAR Adaptive Platform and is started by the [Operating System](#page-23-3) during system boot. [Execution Management](#page-46-3) then controls the startup and shutdown of the AUTOSAR Adaptive Platform (see use cases [Start Adaptive Platform](#page-161-2) and [Shutdown Adaptive Platform](#page-162-0) for details). [Execution Management](#page-46-3) optionally supports authenticated startup where it maintains the chain of trust when starting from a Trust Anchor. During authenticated startup [Execution Management](#page-46-3) validates the authenticity and integrity of

of Processes that [Execution Management](#page-46-3) performs includes limiting their resource consumption (CPU time, memory) using Resource Groups provided by the [Operating](#page-23-3)

Processes and shall prevent their execution if violations are detected. Through these

The interfaces of [Execution Management](#page-46-3) are categorized into interfaces for state reporting (see Section [9.2.1.1.1\)](#page-47-0) and interfaces for [State Management](#page-51-1) (see Section

All processes started by [Execution Management](#page-46-3) (i.e. all processes of the AU-TOSAR Adaptive Platform and all processes of Adaptive Applications) shall report their execution state back to [Execution Management](#page-46-3) via the [ExecutionClient](#page-47-1)

> «aapFunctionalCluster» Execution Management

<span id="page-47-1"></span>**Figure 9.3: Interfaces for state reporting**

5

48 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» ExecutionClient

«use»

Adaptive Application

+ ReportExecutionState(ExecutionState): Result

<span id="page-47-2"></span>daemon-based

+ Create()

*Responsibilities:* [Execution Management](#page-46-3) is responsible to control Processes of the AUTOSAR Adaptive

mechanisms, a trusted platform can be established.

[System](#page-23-3).

<span id="page-47-0"></span>**9.2.1.1.1 Interfaces for state reporting**

**9.2.1.1 Defined interfaces**

interface (cf. Figure [9.3\)](#page-47-2).

*Name:* ExecutionClient *Technology:* Native interface *Usage:* Public API

[9.2.1.1.2\)](#page-48-0).

Architecture

«aapAPI,aapNativeInterface» FunctionGroupState

callback to be invoked if a [FunctionGroup](#page-49-1) changes its

[FunctionGroupState](#page-49-0), i.e. without previous request by [SetState\(\)](#page-48-3). The affected [FunctionGroup](#page-49-1) is

state unexpectedly to an undefined

[FunctionGroup](#page-49-1) to an undefined [FunctionGroupState](#page-49-0).

single [FunctionGroup](#page-49-1).

provided as an argument to the callback.

«use»

+ Create()

4 *Description:* This interface provides functionality for a Process to report its execution state to [Execution](#page-46-3)

The [StateClient](#page-48-1) API (cf. Figure [9.4\)](#page-48-2) provides operations to control [Function-](#page-49-0)

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

«aapRequiredPort»

<span id="page-48-2"></span>«aapFunctionalCluster» Execution Management

<span id="page-48-1"></span>**Figure 9.4: Interfaces for State Management**

*Description:* This interface provides the functionality to request [FunctionGroupState](#page-49-0) transitions and to

Create Named constructor of this interface. It requires a

GetExecutionError Returns the execution error which changed the given

GetInitialMachineStateTransitionResult Retrieve the result of Machine State initial transition to Startup state.

<span id="page-48-3"></span>SetState Request a [FunctionGroupState](#page-49-0) transition for a

49 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

perform error detection and error handling.

+ Create()

ReportExecutionState Report the internal state of a Process to [Execution](#page-46-3) [Management](#page-46-3).

*Operations:* Create Named constructor for this interface.

«use» «use»

[Management](#page-46-3).

<span id="page-48-0"></span>**9.2.1.1.2 Interfaces for State Management**

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

daemon-based

*Name:* StateClient *Technology:* Native interface *Usage:* Public API

*Operations:*

daemon-based

+ Create(function) + GetExecutionError()

[GroupState](#page-49-0)s.

Architecture

*Name:* FunctionGroup *Technology:* Port interface

<span id="page-49-1"></span><span id="page-49-0"></span>StateClientInterface

«aapFunctionalClust... Platform Health Management daemon-based

*Description:* Represents a Function Group defined in the Manifest.

*Operations:* Create Creates a FunctionGroup.

*Description:* Represents a Function Group State defined in the Manifest.

*Operations:* Create Creates a FunctionGroupState.

«aapFunctionalCluster» Execution Management

**Figure 9.5: Users of the ExecutionClient interface**

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

«aapRequiredPort»

«aapFunctionalCluster» Execution Management

**Figure 9.6: Users of the State Management interfaces**

50 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+ Create()

«aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use» «use» «use»

«aapFunctionalClust... Diagnostic Management

«aapFunctionalClust... Update and Configuration Management daemon-based

daemon-based

*Generated:* No

*Usage:* Public API

*Name:* FunctionGroupState *Technology:* Native interface *Usage:* Public API

**9.2.1.2 Provided interfaces**

«aapFunctionalClust... State Management

+ ReportExecutionState(ExecutionState): Result

daemon-based

daemon-based

+ Create(function) + GetExecutionError()

«aapAPI,aapNativeInterface» StateClient

«use»

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

daemon-based

+ Create()

daemon-based

*Meta-model interface type:* Architecture

AUTOSAR AP R24-11

«aapFunctionalClust... Time Synchronization

daemon-based

«aapAPI,aapNativeInterface» FunctionGroupState

+ Create()

«use» «use»

*Interface Requiring functional clusters*

[FunctionGroup](#page-49-1) [State Management](#page-51-1) [FunctionGroupState](#page-49-0) [State Management](#page-51-1) [StateClient](#page-48-1) [State Management](#page-51-1)

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

*Interface Purpose*

«aapAPI,aapNativeInterf... Logger

**9.2.1.3 Required interfaces**

[ExecutionClient](#page-47-1)

[Diagnostic Management](#page-141-2) [Platform Health Management](#page-123-2)

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

«aapInternal» Multi-Process System Interface + SetProcessConfiguration() + StartProcess() + TerminateProcess()

Operating System

configuration of Function Groups and Processes from the

of its process(es) by [Platform Health Management](#page-123-2).

[State Management](#page-51-1) [Time Synchronization](#page-78-1)

**Table 9.2: Interfaces provided by Execution Management to other Functional Clusters**

«aapFunctionalCluster» Execution Management

«aapAPI,aapPortInterface» SupervisedEntity + ReportCheckpoint()

«use» «use» «use» «aapRequiredPort»

> «aapFunctionalClust... Platform Health Management daemon-based

**Figure 9.7: Interfaces required by Execution Management**

Multi-Process System Interface [Execution Management](#page-46-3) shall use this interface to start, configure and control os-level processes. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Execution Management](#page-46-3) shall use this interface to log standardized messages.

[Platform Health Management:](#page-123-2)[:SupervisedEntity](#page-125-1) [Execution Management](#page-46-3) shall use this interface to enable supervision

**Table 9.3: Interfaces required by Execution Management**

51 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ManifestAccessor [Execution Management](#page-46-3) shall use this interface to read the

Manifest.

Architecture

«aapAraComServiceInterface,aapAPI» TriggerInOut\_{StateGroup} «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapProvidedPort»

+ Notifier + Trigger

<span id="page-51-0"></span>**9.2.2 State Management**

*Short Name:* sm *Category:* Runtime *Daemon-based:* Yes

*Name:* State Management

**9.2.2.1 Defined interfaces**

state (cf. Figure [9.8\)](#page-51-3).

daemon-based

+ Trigger

[Management](#page-128-2) (see Section [9.2.2.1.5\)](#page-55-0).

«aapAraComServiceInterface,aapAPI» TriggerIn\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort»

States.

Adaptive Platform stack.

<span id="page-51-2"></span>**9.2.2.1.1 Interfaces for triggering state changes**

*Responsibilities:* [State Management](#page-51-1) determines the desired target state of the AUTOSAR Runtime for Adaptive

The interfaces of [State Management](#page-51-1) are categorized into interfaces for triggering state changes (see Section [9.2.2.1.1\)](#page-51-2), interfaces for a SMControlApplication (see Section [9.2.2.1.2\)](#page-52-0), interfaces for notification of StateMachine transitions to any Adaptive Application (see Section [9.2.2.1.3\)](#page-53-0), interfaces for requesting a Power Mode (see Section [9.2.2.1.4\)](#page-54-0), and interfaces for interaction with [Update and Configuration](#page-128-2)

[State Management](#page-51-1) provides several interface blueprints to get and set its internal

<span id="page-51-3"></span>«aapFunctionalCluster» State Management

**Figure 9.8: Interfaces for triggering state changes**

52 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+ Notifier

«aapProvidedPort» «aapProvidedPort»

«aapAraComServiceInterface,aapAPI» TriggerOut\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort»

Adaptive Application

<span id="page-51-1"></span>Applications based on various application-specific inputs. That target state is the set of active Function Group States running on the AUTOSAR Runtime for Adaptive Applications. [State](#page-51-1) [Management](#page-51-1) delegates to [Execution Management](#page-46-3) to switch the individual Function Group

[State Management](#page-51-1) is a unique component in the AUTOSAR Adaptive Platform because it is not entirely part of an AUTOSAR Adaptive Platform stack. The logic of [State Management](#page-51-1) may be implemented as application-specific code and then configured and integrated with an AUTOSAR

Architecture

way to inform [Adaptive Application](#page-22-5)s about

way to inform [Adaptive Application](#page-22-5)s about

changes within [State Management](#page-51-1).

changes within [State Management](#page-51-1).

*Name:* TriggerIn\_{StateGroup} *Technology:* ara::com service interface

*Name:* TriggerOut\_{StateGroup} *Technology:* ara::com service interface

*Name:* TriggerInOut\_{StateGroup} *Technology:* ara::com service interface

<span id="page-52-2"></span><span id="page-52-1"></span>change its internal state.

<span id="page-52-0"></span>**9.2.2.1.2 Interfaces for a SMControlApplication**

act with [State Management](#page-51-1)'s StateMachine.

*Description:* This interface is to be used by [Adaptive Application](#page-22-5)s to trigger [State Management](#page-51-1) to

*Description:* This interface is to be used by [Adaptive Application](#page-22-5)s to be informed when [State](#page-51-1)

*Fields:* Notifier To be set by [State Management](#page-51-1) in a project-specific

*Description:* This interface is to be used by [Adaptive Application](#page-22-5)s to trigger [State Management](#page-51-1) to change its internal state and to get information when it is carried out.

The [StateMachineService](#page-53-1) and [UpdateAllowedService](#page-53-2) interfaces provide a means for an [Adaptive Application](#page-22-5) (called SMControlApplication) to inter-

53 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Notifier To be set by [State Management](#page-51-1) in a project-specific

Trigger A value to be evaluated by [State Management](#page-51-1) in a

project-specific way.

<span id="page-52-4"></span><span id="page-52-3"></span>[Management](#page-51-1) has changed its internal state.

*Fields:* Trigger A value to be evaluated by [State Management](#page-51-1) in a

project-specific way.

*Usage:* Public API

*Usage:* Public API

*Usage:* Public API

*Fields:*

Architecture

«aapFunctionalCluster» State Management

«aapProvidedPort» «aapProvidedPort»

<span id="page-53-1"></span>**Figure 9.9: Interfaces for a SMControlApplication**

*Description:* This interface is intended to be used by a SMControlApplication to interact with [State](#page-51-1)

*Operations:* RequestTransition Request a transition in the referenced StateMachine.

*Description:* This interface is intended to be used by a SMControlApplication to grant an update session or

The [StateMachineNotification](#page-54-1) interface provides means for any Adaptive Application to retrieve or get notifications about the current state of a particular StateMachine. If a StateMachine is currently in transition between two different states, then the

54 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Fields:* UpdateAllowed Controls if an update is allowed or not.

Adaptive Application

SMControlApplication

«aapAraComServiceInterface,aapAPI» UpdateAllowedService «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

+ UpdateAllowed

daemon-based

*Name:* StateMachineService *Technology:* ara::com service interface

*Name:* UpdateAllowedService *Technology:* ara::com service interface

not.

*Usage:* Public API

*Usage:* Public API

value is InTransition.

+ RequestTransition()

<span id="page-53-2"></span>[Management](#page-51-1)'s StateMachine.

<span id="page-53-0"></span>**9.2.2.1.3 Interfaces for StateMachine Notifications**

«aapAraComServiceInterface,aapAPI» StateMachineService «aapAccessControlled, aapServiceMethod»

«use» «aapRequiredPort» Architecture

«aapFunctionalCluster» State Management

<span id="page-54-1"></span>**Figure 9.10: Notification interface for an Adaptive Application**

*Description:* This interface provides means to retrieve or get notifications about the current state of a particular

The [PowerMode](#page-54-2) interface propagates a diagnostic Power Mode request ([Power-](#page-55-1)[Mode::message\(\)](#page-55-1)) to all running Processes. These Processes then shall answer

> «aapFunctionalCluster» State Management

«aapProvidedPort»

<span id="page-54-2"></span>**Figure 9.11: Interface for handling a Power Mode request**

5

55 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapAraComServiceInterfa... PowerMode «aapAccessControlled, aapService... + event(PowerModeRespMsg\*) + message(PowerModeMsg\*)

«use» «aapRequiredPort»

Adaptive Application

daemon-based

«aapAraComServiceInterface,aapAPI» StateMachineNotification «aapAccessControlled, aapServiceFie...

«use»

Adaptive Application

daemon-based

*Fields:* CurrentState The current state of the StateMachine.

*Name:* StateMachineNotification *Technology:* ara::com service interface

StateMachine.

<span id="page-54-0"></span>**9.2.2.1.4 Interfaces for requesting a Power Mode**

the Power Mode request by calling [PowerMode::event\(\)](#page-55-2).

*Usage:* Public API

*Name:* PowerMode

*Usage:* Public API

*Technology:* ara::com service interface

+ CurrentState

Architecture

request shall call this method to provide an answer to

4

<span id="page-55-0"></span>**9.2.2.1.5 Interfaces for interaction with Update and Configuration Management**

«aapFunctionalCluster» Update and Configuration Management

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMe...

+ ResetMachineNotifier

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

«aapFunctionalCluster» State Management

«aapProvidedPort»

<span id="page-55-4"></span>**Figure 9.12: Interface for software update handling**

*Description:* This interface is intended to be used by [Update and Configuration Management](#page-128-2) to interact

StopUpdateSession Ends an update session.

5

56 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

with [State Management](#page-51-1) to perform updates (including installation and removal) of Software

PrepareRollback Prepares the affected Function Groups for a rollback. PrepareUpdate Prepares the affected Function Groups for an update. RequestUpdateSession Requests an update session. [State Management](#page-51-1)

<span id="page-55-3"></span>ResetMachine Requests an orderly reset of the Machine. Before the

VerifyUpdate Verifies the affected Function Groups after an update.

state to be updated.

shall be persisted.

might decline this request when the Machine is not in a

reset is performed all information within the Machine

daemon-based

*Name:* UpdateRequest

*Usage:* Internal

*Operations:*

*Technology:* ara::com service interface

Clusters.

<span id="page-55-2"></span>event All Processes which have received a Power Mode

Processes.

<span id="page-55-1"></span>message Sends a Power Mode request to all running

[State Management](#page-51-1).

*Description:* This interface provides functionality to handle Power Mode requests.

*Operations:*

Architecture

[and Configuration Management](#page-128-2) about changes

during and after processing the method

[ResetMachine](#page-55-3).

«aapPortInterface,aapAPI» RecoveryAction

«aapFunctionalCluster» Platform Health Management

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

4 *Fields:* ResetMachineNotifier To be set by [State Management](#page-51-1) to inform [Update](#page-128-2)

> «aapFunctionalCluster» State Management

**Figure 9.13: Users of the State Management interfaces**

**Table 9.4: Interfaces provided by State Management to other Functional Clusters**

57 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapRequiredPort» «use»

«aapProvidedPort» «aapProvidedPort»

daemon-based

*Interface Requiring functional clusters* [RecoveryAction](#page-125-0) [Platform Health Management](#page-123-2)

[UpdateRequest](#page-55-4) [Update and Configuration Management](#page-128-2)

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceFie...

«use»

«aapFunctionalCluster» Update and Configuration Management

«aapAccessControlled, aapServiceMe...

+ ResetMachineNotifier

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

**9.2.2.2 Provided interfaces**

Architecture

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Persistency

«aapAPI,aapNativeInterface» FunctionGroupState

+ Create()

«aapFunctionalCluster» State Management

+ GetNetworkRequestedState() + GetNetworkState()

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 9.14: Interfaces required by State Management**

«aapAPI,aapPortInterface» FunctionGroup

«use» «use» «use» «aapRequiredPort»

«aapFunctionalCluster» State Management

«aapFunctionalCluster» Execution Management

**Figure 9.15: Interfaces of Execution Management required by State Management**

[Management](#page-51-1) process(es).

status of a NetworkHandle.

process(es) by [Platform Health Management](#page-123-2).

[Platform Health Management:](#page-123-2)[:SupervisedEntity](#page-125-1) [State Management](#page-51-1) shall use this interface to enable supervision of its

**Table 9.5: Interfaces required by State Management**

58 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Execution Management:](#page-46-3)[:ExecutionClient](#page-47-1) This interface shall be used to report the state of the [State](#page-51-1)

[Persistency:](#page-85-2)[:KeyValueStorage](#page-88-0) Used to store the internal state of [State Management](#page-51-1).

[Execution Management:](#page-46-3)[:FunctionGroup](#page-49-1) This interface shall be used to construct [FunctionGroupState](#page-49-0)s. [Execution Management:](#page-46-3)[:FunctionGroupState](#page-49-0) This interface shall be used to request [FunctionGroupState](#page-49-0) transitions. [Execution Management:](#page-46-3)[:StateClient](#page-48-1) This interface shall be used to request [FunctionGroupState](#page-49-0) transitions. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [State Management](#page-51-1) shall use this interface to log standardized messages. [Network Management:](#page-75-1)[:NetworkHandle](#page-76-0) This interface shall be used to retrieve information about the network

+ Create()

**9.2.2.3 Required interfaces**

daemon-based

«aapFunctionalCluster» Platform Health Management

daemon-based

+ Create(function) + GetExecutionError()

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

daemon-based

*Interface Purpose*

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

+ ReportCheckpoint()

daemon-based

Architecture

<span id="page-58-0"></span>**9.2.3 Log and Trace**

*Short Name:* log *Category:* Runtime *Daemon-based:* No

*Name:* Log and Trace

**9.2.3.1 Defined interfaces**

«aapAPI,aapNativeInterf... Log and Trace::Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

ple [LogInfo\(\)](#page-59-2).

*Name:* Logger

*Operations:*

*Technology:* Native interface *Usage:* Public API

*Responsibilities:* [Log and Trace](#page-58-1) provides functionality to build and log messages of different severity. An

example to a network, a serial bus, the console, and to non-volatile storage.

The entry point to the Log and Trace framework is the [CreateLogger\(\)](#page-59-0) operation that constructs a new [Logger](#page-58-2) context. Afterwards, new messages can be constructed using the [LogStream](#page-59-1) that is returned by the operations in [Logger](#page-58-2), for exam-

Adaptive Application

«aapAPI,aapNativeInt... Log and Trace

«use» «use» «use»

«aapAPI,aapNativeInterface» Log and Trace::LogStream

+ Flush(): void + operator<<(): void + WithLocation(): void

+ Arg() + BinFormat() + CreateLogger(): Logger + HexFormat() + remoteClientState()

«aapFunctionalCluster» Log and Trace

<span id="page-58-2"></span>**Figure 9.16: Interfaces of Log and Trace**

*Description:* This interface represents a logger context. The logging framework defines contexts which can be

5

59 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

automatically de-registered during process shutdown phase.

seen as logger instances within one application process or process scope. A context will be automatically registered against the Logging back-end during creation phase, as well as

Log Logs a message modeled in the Manifest. LogDebug Creates a [LogStream](#page-59-1) object with Debug severity.

LogError Creates a [LogStream](#page-59-1) object with Error severity.

IsEnabled Check if the provided log level is enabled in the current configured log level.

<span id="page-58-1"></span>[Adaptive Application](#page-22-5) can be configured to forward log messages to various sinks, for

Architecture

value and an optional name and unit of the value.

are represented in 2's complement. The number of represented digits depends on the overloaded

Negatives are represented in 2's complement. The number of represented digits depends on the

message stream. Calling this operation is only necessary if the [LogStream](#page-59-1) is intended to be reused

4

*Description:* This interface provides access to the logging framework and utility operations to control the format

*Description:* This interface provides functionality to construct a single log message by appending data using

of value printed to the log output.

*Name:* LogOperations *Technology:* Native interface *Usage:* Public API

*Name:* LogStream *Technology:* Native interface *Usage:* Public API

stream operators.

*Operations:*

*Operations:*

<span id="page-59-2"></span>LogFatal Creates a [LogStream](#page-59-1) object with Fatal severity. LogInfo Creates a [LogStream](#page-59-1) object with Info severity. LogVerbose Creates a [LogStream](#page-59-1) object with Verbose severity. LogWarn Creates a [LogStream](#page-59-1) object with Warn severity. WithLevel Creates a [LogStream](#page-59-1) object with the provided log level.

Arg Create a wrapper object. The wrapper object holds a

BinFormat Conversion of an integer into a binary value. Negatives

<span id="page-59-0"></span>CreateLogger Creates a [Logger](#page-58-2) object, holding the context which is

<span id="page-59-1"></span>remoteClientState Fetches the connection state from the DLT back-end of

Flush Sends out the current log buffer and initiates a new

operator<< Writes a value into the log message. Several overloads

WithLocation Add source file location into the message.

60 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

within the same scope.

exist to control the output format.

HexFormat Conversion of an integer into a hexadecimal value.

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

[Intrusion Detection System Manager](#page-117-1)

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

**Figure 9.17: Users of the Log and Trace interfaces**

[Automotive API Gateway](#page-83-1) [Communication Management](#page-68-2) [Diagnostic Management](#page-141-2) [Execution Management](#page-46-3)

[Network Management](#page-75-1)

[Raw Data Stream](#page-71-1) [State Management](#page-51-1) [Time Synchronization](#page-78-1)

**Table 9.6: Interfaces provided by Log and Trace to other Functional Clusters**

61 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Platform Health Management](#page-123-2)

[Persistency](#page-85-2)

«aapFunctionalClust... Network Management

«use» «use» «use»

**9.2.3.2 Provided interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... State Management daemon-based

«use» «use» «use»

*Interface Requiring functional clusters*

«aapFunctionalClust... Execution Management daemon-based

«aapFunctionalClust... Log and Trace

[Logger](#page-58-2)

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Architecture

AUTOSAR AP R24-11

«aapFunctionalClust... Persistency

«aapFunctionalCluster» Communication Management daemon-based

> «aapFunctionalCluster» Update and Configuration Management

«use»

daemon-based

«aapInternal» Non-volatile Storage

«use»

«aapFunctionalCluster» Log and Trace

«use» «use»

**Figure 9.18: Interfaces required by LogAndTrace**

modeled messages from the Manifests.

that are associated with log messages.

non-volatile storage, e.g., a file in a filesystem.

ManifestAccessor [Log and Trace](#page-58-1) shall use this interface to read information about

Non-volatile Storage [Log and Trace](#page-58-1) should use this interface to write log messages to a

TCP/IP Stack [Log and Trace](#page-58-1) shall use this interface to write log messages to an IP-based network stream.

<span id="page-61-1"></span>**Table 9.7: Interfaces required by Log and Trace**

*Responsibilities:* [Core](#page-61-1) provides functionality for initialization and de-initialization of the AUTOSAR Runtime for Adaptive Applications as well as termination of Processes.

62 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapInternal» TCP/IP Stack

Operating System

[Log and Trace](#page-58-1) shall use this interface to determine the timestamps

«aapFunctionalCluster»

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseConsumer

«aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

Time Synchronization daemon-based

*Interface Purpose*

[Time Synchronization:](#page-78-1)[:SynchronizedTimeBase](#page-80-0)

[Consumer](#page-80-0)

<span id="page-61-0"></span>**9.2.4 Core**

*Name:* Core *Short Name:* core *Category:* Runtime *Daemon-based:* No

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

**9.2.3.3 Required interfaces**

Architecture

Adaptive Runtime for Applications. After this call, no interaction with the AUTOSAR Adaptive Runtime for

Adaptive Runtime for Applications. Prior to this call, no interaction with the AUTOSAR Adaptive Runtime for

«aapFunctionalCluster» Core

**Figure 9.19: Interfaces of Core**

The AUTOSAR Adaptive Platform for Applications needs to be initialized by an application before it is used (using [Initialize\(\)](#page-62-0)) and de-initialized after it is no longer

*Description:* This interface provides global initialization and shutdown functions that initialize respectively

The AUTOSAR Adaptive Platform for Applications provides an explicit abnormal termi-

63 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Description:* This interface provides operation for abnormal termination of processes.

<span id="page-62-1"></span>de-initialize data structures and threads of the AUTOSAR Runtime for Adaptive Applications. Deinitialize Destroy all data structures and threads of the AUTOSAR

<span id="page-62-0"></span>Initialize Initializes data structures and threads of the AUTOSAR

<span id="page-62-2"></span>Abort Abort the current process. This function will never return to its caller.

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

used (using [Deinitialize\(\)](#page-62-1)).

**9.2.4.1.2 Interfaces for process termination**

*Name:* InitAndShutdown *Technology:* Native interface *Usage:* Public API

nation facility using [Abort\(\)](#page-62-2).

*Name:* ProcessTermination *Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

Architecture

«aapAPI,aapNativeInterface» MonotonicBufferResource

# do\_allocate() # do\_deallocate() # do\_is\_equal() + release() + upstream\_resource()

**9.2.4.1.3 Interfaces for memory resources**

«aapAPI,aapNativeInterface» SynchronizedPoolResource

+ allocate() + deallocate() - do\_allocate() - do\_deallocate() - do\_is\_equal() + is\_equal()

# do\_allocate() # do\_deallocate() # do\_is\_equal() + options() + release() + upstream\_resource()

*Name:* MemoryResource *Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Description:* Interface for memory resources.

*Name:* MonotonicBufferResource

*Technology:* Native interface *Usage:* Public API

«aapFunctionalCluster» Core

<span id="page-63-0"></span>**Figure 9.20: Interfaces for memory resources**

*Description:* [MonotonicBufferResource](#page-63-1) is a special-purpose [MemoryResource](#page-63-0) that releases the allocated

release Release all allocated memory.

64 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

upstream\_resource Get the upstream [MemoryResource](#page-63-0).

allocate Allocates the specified amount of memory from this

deallocate Deallocates memory from this [MemoryResource](#page-63-0). *do\_allocate* Allocates the specified amount of memory from this

*do\_deallocate* Deallocates memory from this [MemoryResource](#page-63-0). *do\_is\_equal* Compare for equality with another [MemoryResource](#page-63-0).

<span id="page-63-1"></span>is\_equal Compare for equality with another [MemoryResource](#page-63-0).

memory only when the resource is destroyed. It is intended for very fast memory allocations in situations where memory is used to build up a few objects and then is released all at once. do\_allocate Allocates the specified amount of memory from this

do\_deallocate Deallocates memory from this [MemoryResource](#page-63-0). do\_is\_equal Compare for equality with another [MemoryResource](#page-63-0).

[MemoryResource](#page-63-0).

[MemoryResource](#page-63-0).

[MemoryResource](#page-63-0).

«aapAPI,aapNativeInterface» MemoryResource

«aapAPI,aapNativeInterface» UnsynchronizedPoolResource

# do\_allocate() # do\_deallocate() # do\_is\_equal() + options() + release() + upstream\_resource() Architecture

*Name:* SynchronizedPoolResource

*Name:* UnsynchronizedPoolResource

**9.2.4.1.4 Interfaces for memory handling**

«aapAPI,aapNativeInterface» + NewDeleteResource() + NullMemoryResource()

*Technology:* Native interface *Usage:* Public API

*Description:* [SynchronizedPoolResource](#page-64-0) is a special-purpose [MemoryResource](#page-63-0) that may be accessed

release Release all allocated memory.

*Description:* [UnsynchronizedPoolResource](#page-64-1) is a special-purpose [MemoryResource](#page-63-0) that is not thread-safe.

release Release all allocated memory.

«aapAPI,aapNativeInterface» + GetDefaultResource() + SetDefaultResource()

> «aapFunctionalCluster» Core

**Figure 9.21: Interfaces for memory handling**

65 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

upstream\_resource Get the upstream [MemoryResource](#page-63-0).

Allocation requests are served from a collection of pools that serve different block sizes. do\_allocate Allocates the specified amount of memory from this

do\_deallocate Deallocates memory from this [MemoryResource](#page-63-0). do\_is\_equal Compare for equality with another [MemoryResource](#page-63-0). options Returns the options that control the pooling behavior of this resource.

[MemoryResource](#page-63-0).

+ allocate() + allocate\_bytes() + allocate\_object() + construct() + deallocate() + deallocate\_bytes() + deallocate\_object() + delete\_object() + destroy() + new\_object() + resource()

«aapAPI,aapNativeInterface» PolymorphicAllocator

+ select\_on\_container\_copy\_construction()

<span id="page-64-1"></span>upstream\_resource Get the upstream [MemoryResource](#page-63-0).

collection of pools that serve different block sizes.

<span id="page-64-0"></span>from multiple threads without external synchronization. Allocation requests are served from a

do\_allocate Allocates the specified amount of memory from this

do\_deallocate Deallocates memory from this [MemoryResource](#page-63-0). do\_is\_equal Compare for equality with another [MemoryResource](#page-63-0). options Returns the options that control the pooling behavior of this resource.

[MemoryResource](#page-63-0).

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

Architecture

new and operator delete to allocate memory.

NewDeleteResource Get a [MemoryResource](#page-63-0) that uses the global operator

NullMemoryResource Get a [MemoryResource](#page-63-0) that doesn't perform any allocation.

<span id="page-65-0"></span>SetDefaultResource Set the default [MemoryResource](#page-63-0) to be used.

allocate\_bytes Allocate raw aligned memory from the underlying resource. allocate\_object Allocates raw memory suitable for an object or an array.

select\_on\_container\_copy\_construction Create a new [PolymorphicAllocator](#page-65-0) for use by a

container's copy constructor.

construct Constructs an object in allocated storage.

delete\_object Destroys and deallocates an object. destroy Destroys an object in allocated storage. new\_object Allocates and constructs an object. resource The underlying [MemoryResource](#page-63-0).

The AUTOSAR Adaptive Platform for Applications defines several datatypes to be used by applications and the platform APIs (e.g., as parameter or return types). Some of them are derived from corresponding datatypes defined in the C++ standard library.

66 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Name:* StandardMemoryResourceOperations

*Name:* DefaultMemoryResourceOperations

*Description:* Interface to get standard [MemoryResource](#page-63-0)s.

*Description:* Interface to manage the default [MemoryResource](#page-63-0).

from which it is constructed.

*Operations:* GetDefaultResource Get the default [MemoryResource](#page-63-0).

*Description:* An Allocator which exhibits different allocation behavior depending upon the [MemoryResource](#page-63-0)

allocate Allocate memory.

deallocate Deallocate memory. deallocate\_bytes Free raw memory. deallocate\_object Frees raw memory

*Technology:* Native interface *Usage:* Public API

*Technology:* Native interface *Usage:* Public API

*Name:* PolymorphicAllocator *Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

**9.2.4.1.5 Datatypes**

Architecture

*Name:* Result

*Operations:*

*Technology:* Native interface *Usage:* Public API

**9.2.4.2 Provided interfaces**

**9.2.4.3 Required interfaces**

[Core](#page-61-1) currently requires no interfaces.

<span id="page-66-0"></span>**9.2.5 Operating System Interface**

*Name:* Operating System Interface

*Short Name:* n/a *Category:* Runtime *Daemon-based:* No

*Description:* This datatype wraps either a value or an error. It is used as the standard mechanism to return

Error Access the contained error. Value Access the contained value. operator\* Access the contained value.

operator-> Access the contained value.

[Core](#page-61-1) currently provides no interfaces to other Functional Clusters.

*Responsibilities:* The [Operating System Interface](#page-66-2) provides services for implementing multi-threaded

<span id="page-66-2"></span>real-time embedded applications (Adaptive Applications) which make use of the POSIX PSE51 profile. That profile provides support to create Threads that may be executed in parallel on modern multi-core processors and to control their properties such as stack memory or their scheduling. In addition, primitives for shared resource access are provided such as Semaphores or memory locking. Asynchronous (real-time) signals and message passing enable inter-process communication. High resolution timers and clocks are provided to control real-time behavior precisely. Some input/output functions are provided as well but no file system APIs.

POSIX PSE51 and the [Operating System Interface](#page-66-2) do not provide any means to execute and control Processes. Processes (of the AUTOSAR Adaptive Platform) are entirely controlled

Note that a typical AUTOSAR Adaptive Platform stack will not provide an actual implementation of the [Operating System Interface](#page-66-2) because all functionality is already provided by standard

by [Execution Management](#page-46-3) via interfaces that are implementation specific.

67 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

libraries of the programming language (e.g. Standard C++ Library).

<span id="page-66-1"></span>values from APIs that may fail.

Architecture

«aapFunctionalCluster» Operating System Interface

<span id="page-67-0"></span>**Figure 9.22: Interfaces defined by Operating System Interface**

«aapFunctionalCluster» Operating System Interface

**Figure 9.23: Users of the OperatingSystemInterface interfaces**

**Table 9.8: Interfaces provided by Operating System Interface to other Functional Clus-**

68 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

«aapFunctionalCluster» Communication Management

*Description:* This interface represents the POSIX PSE51 profile, which is the API for Adaptive Applications. This interface is not detailed in this document.

daemon-based

*Interface Requiring functional clusters* [OperatingSystemInterface](#page-67-0) [Communication Management](#page-68-2)

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

Adaptive Application

**9.2.5.1 Defined interfaces**

*Name:* OperatingSystemInterface

*Technology:* Native interface *Usage:* Public API

**9.2.5.2 Provided interfaces**

**ters**

Architecture

«aapFunctionalCluster» Operating System Interface

«aapInternal» Single-Process POSIX API

«use»

Operating System

**Figure 9.24: Interfaces required by Operating System Interface**

Single-Process POSIX API The [Operating System Interface](#page-66-2) uses services of the POSIX

«aapFunctionalCluster» Raw Data Stream

PSE51 profile, e.g. Threads.

«aapFunctionalCluster» Network Management

«aapFunctionalCluster» Time Synchronization

daemon-based

**Table 9.9: Interfaces required by Operating System Interface**

**Figure 9.25: Functional Clusters in category Communication**

*Responsibilities:* [Communication Management](#page-68-2) is responsible for all levels of service-oriented communication

69 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

providers and respective proxies for service consumers.

<span id="page-68-2"></span>between applications in a distributed real-time embedded environment. That is, intra-process communication, inter-process communication and inter-machine communication. The latter is also possible with AUTOSAR Classic Platforms and third-party platforms. Communication paths can be established at design-, start-up-, and run-time. [Communication Management](#page-68-2) consists of a generic part that handles brokering and configuration as well as generated skeletons for service

**9.2.5.3 Required interfaces**

*Interface Purpose*

<span id="page-68-0"></span>**9.3 Communication**

daemon-based

daemon-based

*Short Name:* com

*Daemon-based:* Yes

*Category:* Communication

«aapFunctionalCluster» Communication Management

«aapFunctionalCluster» Automotive API Gateway

<span id="page-68-1"></span>**9.3.1 Communication Management**

*Name:* Communication Management

Architecture

«aapAraComServiceInterface,aapA... VerificationStatus «aapAccessControlled, aapServiceE...

«aapProvidedPort»

accept or to drop a message with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result allowing additional fault handling in the

«use» «aapRequiredPort»

+ VerificationStatus

The interfaces of [Communication Management](#page-68-2) are categorized into interfaces for SecOC (see Section [9.3.1.1.1\)](#page-69-0), and interfaces freshness value management (see Section [9.3.1.1.2\)](#page-70-1). Please note that a implementation of [Communication Management](#page-68-2) will generate additional interfaces for each modeled Service Interface, e.g. a Proxy and a Skeleton interface. However, these generated interfaces are currently not cov-

> «aapFunctionalCluster» Communication Management

**Figure 9.26: Interfaces for SecOC**

+ VerifyStatusOverride()

*Description:* This interface provides an event to informed about the verification status of messages.

*Description:* This interface provides functionality to control the verification status of messages.

*Events:* VerificationStatus This event is fired for each verification and holds the

*Operations:* VerifyStatusOverride This service method provides the ability to force to

70 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

verification status.

application.

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByFreshnessId «aapAccessControlled, aapServiceMethod»

«use» «aapRequiredPort»

«aapProvidedPort»

Adaptive Application

**9.3.1.1 Defined interfaces**

ered in this document.

<span id="page-69-0"></span>**9.3.1.1.1 Interfaces for SecOC**

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByDataId «aapAccessControlled, aapServiceMeth...

«aapProvidedPort»

*Name:* VerificationStatusConfigurationByDataId

*Technology:* ara::com service interface

«use» «aapRequiredPort»

daemon-based

*Name:* VerificationStatus *Technology:* ara::com service interface

*Usage:* Public API

*Usage:* Public API

+ VerifyStatusOverride()

Architecture

accept or to drop a message with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result allowing additional fault handling in the

*Name:* VerificationStatusConfigurationByFreshnessId

<span id="page-70-1"></span>**9.3.1.1.2 Interfaces for freshness value management**

*Description:* This interface provides functionality to control the verification status of messages.

*Operations:* VerifyStatusOverride This service method provides the ability to force to

«aapFunctionalCluster» Communication Management

«use»

<span id="page-70-0"></span>**Figure 9.27: Interfaces for freshness value management**

GetRxFreshness Obtain the current freshness value for received messages. GetTxFreshness Obtain the current freshness value for transmitted messages.

Initialize Initializes freshness value manager plugin

[Communication Management](#page-68-2) currently provides no interfaces to other Func-

71 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

implementation.

«aapNativeInterface,aapPlatformExtension» FVM

daemon-based

*Description:* This interface provides functionality for freshness value management.

+ GetRxFreshness() + GetTxFreshness() + Initialize()

application.

*Technology:* ara::com service interface

*Usage:* Public API

*Name:* FVM

*Operations:*

*Technology:* Native interface *Usage:* Platform extension

**9.3.1.2 Provided interfaces**

tional Clusters.

Architecture

«aapInternal» TCP/IP Stack

Operating System

«aapFunctionalCluster» Communication Management

«use» «use» «use» «use»

Registry «aapFunctionalClust...

**Figure 9.28: Interfaces required by Communication Management**

ManifestAccessor [Communication Management](#page-68-2) shall use this interface to read service

TCP/IP Stack [Communication Management](#page-68-2) shall use this interface to establish and

[Communication Management:](#page-68-2)[:FVM](#page-70-0) [Communication Management](#page-68-2) shall use this interface to get freshness

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) This interface may be used e.g., to establish encrypted connections and

standardized messages.

**Table 9.10: Interfaces required by Communication Management**

*Responsibilities:* [Raw Data Stream](#page-71-1) is responsible for raw communication between applications in a distributed

72 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-71-1"></span>real-time embedded environment.

values.

events. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Communication Management](#page-68-2) shall use this interface to log

information from the Manifests.

generate / verify checksums (MAC).

control TCP/IP-based network connections.

control Threads used by the implementation.

[Communication Management](#page-68-2) may use this interface to report security

[Communication Management](#page-68-2) should use this interface to create and

Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«aapInternal,aapNativeInte... ManifestAccessor

**9.3.1.3 Required interfaces**

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

*Interface Purpose*

[Intrusion Detection System Manager:](#page-117-1)[:Event](#page-118-0)

[Operating System Interface:](#page-66-2)[:OperatingSystem](#page-67-0)

<span id="page-71-0"></span>**9.3.2 Raw Data Stream**

*Short Name:* rds

*Daemon-based:* No

*Name:* Raw Data Stream

*Category:* Communication

[Reporter](#page-118-0)

[Interface](#page-67-0)

«aapAPI,aapNativeInterf... Logger

Architecture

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

**9.3.2.1.1 Raw Data Streaming using IP based protocols (network layer)**

Adaptive Application

«aapFunctionalCluster» Raw Data Stream

**Figure 9.29: Interfaces for raw data streams using IP based protocols**

*Description:* This interface provides functionality for a client reading and writing binary data streams over a IP

*Description:* This interface provides functionality for a server reading and writing binary data streams over a IP

5

73 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-72-2"></span>Connect Sets up a socket connection for the raw data stream

<span id="page-72-5"></span>Create Constructs a new [RawDataStreamClient](#page-72-0). ReadData Requests to read a number of bytes of data from the

the TCP server.

<span id="page-72-4"></span>the instance. Shutdown Closes the socket connection for the raw data stream

down.

<span id="page-72-3"></span>WriteData Requests to write of a number of bytes to the socket

instance.

defined by the instance, and establish a connection to

socket connection for the raw data stream defined by

defined by the instance. Both, the receiving and the sending part of the socket connection shall be shut

connection for the raw data stream defined by the

«aapAPI,aapPortInterface» RawDataStreamServer

«use» «aapRequiredPort»

+ Create() + ReadData() + Shutdown() + WaitForConnection() + WriteData()

«aapAPI,aapPortInterface» RawDataStreamClient

«use» «aapRequiredPort»

+ Connect() + Create() + ReadData() + Shutdown() + WriteData()

<span id="page-72-0"></span>RawDataStreamClientInterface

<span id="page-72-1"></span>RawDataStreamServerInterface

network connection.

network connection.

Architecture

socket connection for the raw data stream defined by

defined by the instance. Both the receiving and the sending part of the socket connection shall be shut

RawDataStreamServer instance for incoming

connection for the raw data stream defined by the

4

*Operations:*

<span id="page-73-1"></span>Create Constructs a new [RawDataStreamServer](#page-72-1). ReadData Requests to read a number of bytes of data from the

the instance. Shutdown Closes the socket connection for the raw data stream

connections.

«aapAPI,aapPortInterface» IEEE1722RawDataStreamProducer

«use» «aapRequiredPort»

+ Connect() + Create() + Shutdown() + WriteData()

<span id="page-73-5"></span>WriteData Requests to write of a number of bytes to the socket

instance.

down.

WaitForConnection Initializes the socket and prepare the

**9.3.2.1.2 Raw Data Streaming using IEEE1722 protocol (data link layer)**

Adaptive Application

«aapAPI,aapPortInterface» IEEE1722RawDataStreamConsumer

<span id="page-73-0"></span>IEEE1722RawDataStreamConsumerInterface

«use» «aapRequiredPort»

+ Connect() + Create() + ReadData() + Shutdown()

*Name:* IEEE1722RawDataStreamConsumer

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

«aapFunctionalCluster» Raw Data Stream

**Figure 9.30: Interfaces for raw data streams using the IEEE1722 protocol**

*Description:* Provides functionality to consume (read) data via an IEEE1722 stream from a network connection.

74 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Create Constructs a new

<span id="page-73-2"></span>Connect Sets up a data link socket connection and establishes internal connection.

<span id="page-73-3"></span>ReadData Requests to read IEEE1722 datagrams from the stream.

<span id="page-73-4"></span>Shutdown Shuts down the data link socket connection.

[IEEE1722RawDataStreamConsumer](#page-73-0).

Architecture

*Name:* IEEE1722RawDataStreamProducer

<span id="page-74-0"></span>IEEE1722RawDataStreamProducerInterface

*Description:* Provides functionality to produce (write) data via an IEEE1722 stream to a network connection.

Create Constructs a new

<span id="page-74-1"></span>Connect Sets up a data link socket connection and establishes internal connection.

<span id="page-74-2"></span>WriteData Requests to write IEEE1722 datagrams to the stream.

<span id="page-74-3"></span>Shutdown Shuts down the data link socket connection.

[Raw Data Stream](#page-71-1) currently provides no interfaces to other Functional Clus-

«aapFunctionalCluster» Raw Data Stream

[IEEE1722RawDataStreamProducer](#page-74-0).

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

daemon-based

**Figure 9.31: Interfaces required by Raw Data Stream**

75 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Technology:* Port interface

*Usage:* Public API

**9.3.2.2 Provided interfaces**

**9.3.2.3 Required interfaces**

«aapFunctionalClust... Log and Trace

«aapFunctionalClust... Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«use» «use» «use»

«aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

*Generated:* No

*Meta-model interface type:*

*Operations:*

ters.

Architecture

«aapInternal» TCP/IP Stack

«aapInternal,aapNativeInte... ManifestAccessor

«aapFunctionalCluster» Raw Data Stream

«use» «use»

**Figure 9.32: Internal interfaces required by Raw Data Stream**

ManifestAccessor [Raw Data Stream](#page-71-1) uses this interface to read information from the Manifest. TCP/IP Stack [Raw Data Stream](#page-71-1) uses this interface to establish and control TCP/

connections. [Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) This interface may be used to establish encrypted connections. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Raw Data Stream](#page-71-1) uses this interface to log standardized messages.

Registry

*Interface Purpose*

[Time Synchronization:](#page-78-1)[:SynchronizedTimeBase](#page-80-0)

<span id="page-75-0"></span>**9.3.3 Network Management**

*Category:* Communication

*Short Name:* nm

*Daemon-based:* No

*Name:* Network Management

[Consumer](#page-80-0)

Operating System

for IEEE1722-based communication.

**Table 9.11: Interfaces required by Raw Data Stream**

*Responsibilities:* [Network Management](#page-75-1) provides functionality to request and query the network states for logical

76 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-75-1"></span>network handles, Such network handles can be mapped to physical or partial networks.

IP-based network connections and to establish data link layer socket

This interface is used to determine the current synchronized global time

Architecture

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

<span id="page-76-0"></span>**Figure 9.33: Interfaces for time base providers**

*Description:* This interface provides information about network status of a NetworkHandle. This interface is

GetNetworkRequestedState Obtain the current network requested state, i.e. if the

or released. GetNetworkState Obtain the current network state, i.e. if the PNC / VLAN /

current registration.

/ VLAN / Physical Network.

network state is changed.

network requested state is changed.

RegisterNetworkStateChangeNotifier Register a notifier function which is called if the current

into NoCom). SetNetworkRequestedState Set a new network requested state. Setting a new

UnregisterNetworkStateChangeNotifier Unregister a notifier function which is called if a current

77 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

PNC / VLAN / Physical Network is currently requested

Register a notifier function which is called if the current network requested state is changed (i.e. changed into FullCom or into NoCom). A maximum of one notifier can be registered. Every further registration overwrites the

network state is changed (i.e. changed into FullCom or

network requested state will request or release the PNC

Unregister a notifier function which is called if a current

Physical Network is currently active or not.

daemon-based

NetworkManagementPortInterface

RegisterNetworkRequestedState

UnregisterNetworkRequestedState

ChangeNotifier

ChangeNotifier

intended to be used by [State Management](#page-51-1) only.

+ GetNetworkRequestedState() + GetNetworkState()

**9.3.3.1 Defined interfaces**

*Name:* NetworkHandle *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

Architecture

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 9.34: Users of Network Management interfaces**

**Table 9.12: Interfaces provided by Network Management to other Functional Clusters**

«aapFunctionalCluster» Network Management

«use» «use»

**Figure 9.35: Interfaces required by Network Management**

78 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» Log and Trace::Logger

«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapInternal» TCP/IP Stack

Operating System

daemon-based

*Interface Requiring functional clusters*

[NetworkHandle](#page-76-0) [State Management](#page-51-1)

**9.3.3.3 Required interfaces**

+ GetNetworkRequestedState() + GetNetworkState()

**9.3.3.2 Provided interfaces**

Architecture

*Interface Purpose*

<span id="page-78-0"></span>**9.3.4 Time Synchronization**

*Category:* Communication

**9.3.4.1 Defined interfaces**

<span id="page-78-2"></span>**9.3.4.1.1 Interfaces for time base providers**

face to provide time information for a synchronized time base.

[9.3.4.1.3\)](#page-81-0).

*Short Name:* tsync

*Daemon-based:* Yes

*Name:* Time Synchronization

ManifestAccessor [Network Management](#page-75-1) shall use this interface to read information about

TCP/IP Stack [Network Management](#page-75-1) should use this interface to set and to determine

**Table 9.13: Interfaces required by Network Management**

[Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Network Management](#page-75-1) shall use this interface to log standardized messages.

*Responsibilities:* [Time Synchronization](#page-78-1) provides synchronized time information in distributed applications.

the status of IP-based networks.

NmNetworkHandles from the Manifests.

<span id="page-78-1"></span>Synchronized time information between different applications and/or Machines is of paramount importance when the correlation of different events across a distributed system is needed, either to

be able to track such events in time or to trigger them at an accurate point in time.

The interfaces of [Time Synchronization](#page-78-1) are categorized into interfaces for providing time information (see Section [9.3.4.1.1\)](#page-78-2), interfaces for consuming time information (see Section [9.3.4.1.2\)](#page-79-0), and interfaces for freshness value management (see Section

[Time Synchronization](#page-78-1) defines the [SynchronizedTimeBaseProvider](#page-79-1) inter-

79 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

«aapFunctionalCluster» Time Synchronization

<span id="page-79-1"></span>**Figure 9.36: Interface for time base providers**

«aapAPI,aapPortInterface» SynchronizedTimeBaseProvider

«use» «aapProvidedPort»

Adaptive Application

+ RegisterTimeValidationNotification()

+ UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateCorrection() + GetUserData()

+ SetRateCorrection() + SetTime() + SetUserData()

+ UpdateTime()

daemon-based

SynchronizedTimeBaseProviderInterface

deviation, the current status and the received user data.

*Description:* Provides access to a synchronized time base. It allows to get the current time point, the rate

SetUserData Set the user data of the time base.

[Time Synchronization](#page-78-1) defines the [SynchronizedTimeBaseConsumer](#page-80-0) interface to retrieve time information for a synchronized time base. [SynchronizedTime-](#page-81-1)

80 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[BaseStatus](#page-81-1) is used to determine the status of a synchronized time base.

GetCurrentTime Obtain the current time (regardless of the current sync status). GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

RegisterTimeValidationNotification Used by time provider applications to receive time sync

UnregisterTimeValidationNotification Used by time provider applications to receive time sync parameters.

UpdateTime Set a new time value for the clock. The clock value is

happen in the next cycle.

<span id="page-79-2"></span>current registration. SetRateCorrection Set the rate correction that will be applied to time values. SetTime Set a new time value for the clock. Setting a new time

parameters. A maximum of one notifier can be registered. Every further registration overwrites the

only updated locally, transmission on the bus will

also triggers transmission on the bus.

*Name:* SynchronizedTimeBaseProvider

<span id="page-79-0"></span>**9.3.4.1.2 Interfaces for time base consumers**

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

«aapAPI,aapNativeInterface» SynchronizedTimeBaseStatus + GetCreationLocalTime() + GetCreationTime() + GetLeapJump() + GetSynchronizationStatus() + GetUserData()

«aapFunctionalCluster»

<span id="page-80-0"></span>**Figure 9.37: Interfaces for time base consumers**

*Description:* Provides access to the synchronized time base. It allows to get the current time point, the rate

GetRateDeviation Obtain the current rate deviation of the clock.

<span id="page-80-1"></span>GetTimeWithStatus Obtain a snapshot of the current state of the clock. This

registration.

RegisterTimeLeapNotifier Register a notifier function which is called if a time leap

registration.

5

81 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-80-2"></span>object. RegisterStatusChangeNotifier Register a notifier function which is called if a status flag

includes status flags, clock configuration and the actual time value (local and synchronized) of the created status

happened. A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a new time precision snapshot is available. A maximum of one notifier can be registered. Every further registration

[Synchronization](#page-78-1) will not do any queuing. If needed

is changed (i.e. synchronization state, time leap or userdata). A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a synchronization state is changed. A maximum of one notifier can be registered. Every further registration

overwrites the current registration.

overwrites the current registration. [Time](#page-78-1)

it has to be done within the notifier.

Adaptive Application

«aapRequiredPort» «use»

Time Synchronization daemon-based

SynchronizedTimeBaseConsumerInterface

RegisterSynchronizationStateChange

RegisterTimePrecisionMeasurement

deviation, the current status and the received user data.

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

*Name:* SynchronizedTimeBaseConsumer

Notifier

Notifier

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

sync parameters. A maximum of one notifier can be registered. Every further registration overwrites the

flag is changed (i.e. synchronization state, time leap or

Un-register a notifier function which is called if a new

Un-register a notifier function which is called if a

synchronization state is changed.

time precision snapshot is available.

until the previous object creation is included.

4

*Description:* Represents a snapshot of the current state of the clock (status flags, clock configuration, and the

«aapFunctionalCluster» Time Synchronization

«use»

<span id="page-81-2"></span>**Figure 9.38: Interfaces for freshness value management**

5

82 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapNativeInterface,aapPlatformExtension» FVM

daemon-based

+ GetRxFreshness() + GetTxFreshness() + Initialize()

<span id="page-81-3"></span>GetCreationTime Get the creation time of this object.

UnregisterSynchronizationStateChange

UnregisterTimePrecisionMeasurement

actual time value (local and synchronized)).

<span id="page-81-0"></span>**9.3.4.1.3 Interfaces for freshness value management**

Notifier

Notifier

*Name:* SynchronizedTimeBaseStatus

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Name:* FVM

*Technology:* Native interface *Usage:* Platform extension

RegisterTimeValidationNotification Used by time consumer applications to receive time

<span id="page-81-5"></span>UnregisterStatusChangeNotifier Un-register a notifier function which is called if a status

userdata).

UnregisterTimeLeapNotifier Un-register a notifier function which is called if a time leap happened.

<span id="page-81-1"></span>UnregisterTimeValidationNotification Un-register a notifier function for receiving time sync parameters.

GetCreationLocalTime Get the local time when this object was created.

GetUserData Returns the user defined data of the time base.

GetLeapJump Determine the direction of a leap jump. Only the jump

<span id="page-81-4"></span>GetSynchronizationStatus Returns the synchronization state when the object was created.

current registration.

Architecture

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

4

«aapFunctionalCluster» Persistency

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

daemon-based

«aapFunctionalCluster» Time Synchronization

**Figure 9.39: Users of Time Synchronization interfaces**

**Table 9.14: Interfaces provided by Time Synchronization to other Functional Clusters**

83 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Log and Trace](#page-58-1) [Raw Data Stream](#page-71-1)

[Intrusion Detection System Manager](#page-117-1)

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

GetRxFreshness Obtain the current freshness value for received messages. GetTxFreshness Obtain the current freshness value for transmitted messages.

Initialize Initializes the freshness value plugin manager.

«aapFunctionalCluster» Update and Configuration Management

> «use» «aapRequiredPort»

*Description:* This interface provides functionality for freshness value management.

*Operations:*

**9.3.4.2 Provided interfaces**

+ GetRateDeviation()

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

[SynchronizedTimeBaseConsumer](#page-80-0)

Architecture

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalClust... Cryptography daemon-based

about TimeBaseResources as well as their providers and consumers

raw ethernet packets as required by the time synchronization protocol.

supervision of its daemon process by [Platform Health Management](#page-123-2)

**9.3.4.3 Required interfaces**

Operating System

<span id="page-83-0"></span>**9.3.5 Automotive API Gateway**

*Name:* Automotive API Gateway

*Category:* Communication

*Short Name:* aag

*Daemon-based:* Yes

*Interface Purpose*

«aapInternal» Raw Socket API «aapFunctionalCluster»

«aapRequiredPort» «use» «use»

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use»

«aapFunctionalClust... Persistency

**Figure 9.40: Interfaces required by Time Synchronization**

ManifestAccessor [Time Synchronization](#page-78-1) shall use this interface to read information

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) [Time Synchronization](#page-78-1) shall use this interface to generate / verify checksums (MAC). [Execution Management:](#page-46-3)[:ExecutionClient](#page-47-1) [Time Synchronization](#page-78-1) shall use this interface to report the state of its daemon process. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Time Synchronization](#page-78-1) shall use this interface to log standardized messages. [Persistency:](#page-85-2)[:KeyValueStorage](#page-88-0) Used to store the last received timestamp to enable a faster startup. [Platform Health Management:](#page-123-2)[:SupervisedEntity](#page-125-1) [Time Synchronization](#page-78-1) should use this interface to enable

[Time Synchronization:](#page-78-1)[:FVM](#page-81-2) [Time Synchronization](#page-78-1) shall use this interface for freshness value management.

**Table 9.15: Interfaces required by Time Synchronization**

<span id="page-83-1"></span>5

84 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

from the Manifests. Raw Socket API [Time Synchronization](#page-78-1) should use this interface to send and receive

Time Synchronization daemon-based

«aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use»

«aapFunctionalClust... Log and Trace

Architecture

4

[Automotive API Gateway](#page-83-1) currently provides no interfaces to other Functional

«aapFunctionalCluster» Automotive API Gateway

«use» «use»

«aapInternal» TCP/IP Stack

Operating System

and control TCP/IP-based network connections.

providing capabilities to get/set/subscribe to in-vehicle data using Vehicle Signal

*Responsibilities:* The [Automotive API Gateway](#page-83-1) is responsible for communication with the external world

Specification and [VISS](#page-9-3) as a communication protocol.

The [Automotive API Gateway](#page-83-1) currently defines no interfaces.

daemon-based

+ IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterface» Logger

«aapFunctionalCluster» Log and Trace

**Figure 9.41: Interfaces required by the Automotive API Gateway**

TCP/IP Stack The [Automotive API Gateway](#page-83-1) shall use this interface to establish

**Table 9.16: Interfaces required by Automotive API Gateway**

85 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Log and Trace:](#page-58-1)[:Logger](#page-58-2) The [Automotive API Gateway](#page-83-1) shall use this interface to log messages.

**9.3.5.1 Defined interfaces**

**9.3.5.2 Provided interfaces**

**9.3.5.3 Required interfaces**

*Interface Purpose*

Clusters.

Architecture

«aapFunctionalCluster» Persistency

**Figure 9.42: Functional Clusters in category Storage**

*Responsibilities:* [Persistency](#page-85-2) provides functionality to store and retrieve information to/from non-volatile storage

[Persistency](#page-85-2) provides statistics, for example, the used storage space.

The interfaces of [Persistency](#page-85-2) are categorized into interfaces for file access (see Section [9.4.1.1.1\)](#page-85-3), interfaces for a key-value-based data access (see Section [9.4.1.1.2\)](#page-87-0) and interfaces for general management of persistent data (see Section [9.4.1.1.3\)](#page-89-0).

[Persistency](#page-85-2) provides read and write access to plain files by means of a [FileStor](#page-86-0)[age](#page-86-0) (cf. Figure [9.43\)](#page-86-1). A [FileStorage](#page-86-0) has to be opened using [OpenFileStorage](#page-86-2)

86 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[\(\)](#page-86-2). A [FileStorage](#page-86-0) then provides access to several files using their name.

Persistent data is always private to one Process and is persisted across boot and ignition cycles. There is no mechanism available to share data between different Processes using [Persistency](#page-85-2) to prevent a second path of data exchange besides [Communication Management](#page-68-2). However, [Persistency](#page-85-2) supports concurrent access from multiple threads of the same application running in

[Persistency](#page-85-2) offers integrity of the stored data and provides error detection and correction schemes. [Persistency](#page-85-2) also offers confidentiality of the stored data using encryption.

[Persistency](#page-85-2) supports updating of its storages using pre-defined values, or deleting files or keys

<span id="page-85-0"></span>**9.4 Storage**

<span id="page-85-1"></span>**9.4.1 Persistency**

*Short Name:* per *Category:* Storage *Daemon-based:* No

*Name:* Persistency

**9.4.1.1 Defined interfaces**

<span id="page-85-3"></span>**9.4.1.1.1 Interfaces for file storage**

<span id="page-85-2"></span>of a Machine.

during an update.

the context of the same Process.

Architecture

«aapAPI,aapNativeInterface» ReadAccessor

+ GetByte() + GetChar() + GetPosition() + GetSize() + IsEof() + MovePosition() + PeekByte() + PeekChar() + ReadBinary() + ReadLine() + ReadText() + SetPosition()

<span id="page-86-6"></span>GetCurrentFileStorageSize Returns the space in bytes currently occupied by a [FileStorage](#page-86-0).

RecoverAllFiles Recovers a [FileStorage](#page-86-0) including all files.

<span id="page-86-0"></span>ResetAllFiles Resets a [FileStorage](#page-86-0) including all files.

DeleteFile Deletes a file from this [FileStorage](#page-86-0). FileExists Checks if a file exists in this [FileStorage](#page-86-0). GetAllFileNames Returns a list of all currently available files of this

GetFileInfo Returns additional information on a file of this

<span id="page-86-4"></span><span id="page-86-3"></span>OpenFileReadOnly Opens a file of this [FileStorage](#page-86-0) for reading. OpenFileReadWrite Opens a file of this [FileStorage](#page-86-0) for reading and writing.

<span id="page-86-5"></span>OpenFileWriteOnly Opens a file of this [FileStorage](#page-86-0) for writing.

5

87 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[FileStorage](#page-86-0). GetCurrentFileSize Returns the space in bytes currently occupied by the

[FileStorage](#page-86-0).

content of a file of this [FileStorage](#page-86-0).

<span id="page-86-1"></span>«aapFunctionalCluster» Persistency

**Figure 9.43: Interfaces for file storage**

<span id="page-86-2"></span>OpenFileStorage Opens a [FileStorage](#page-86-0).

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapPortInterface» FileStorage

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

*Description:* This interface provides functions to open and manage [FileStorage](#page-86-0)s.

PersistencyFileStorageInterface

*Description:* This interface provides functions to open and manage files.

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

«aapAPI,aapNativeInterface» + GetCurrentFileStorageSize() + OpenFileStorage(): FileStorage + RecoverAllFiles() + ResetAllFiles()

*Name:* FileStorageOperations *Technology:* Native interface *Usage:* Public API

*Name:* FileStorage *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Operations:*

*Meta-model interface type:*

*Operations:*

+ RecoverFile() + ResetFile()

Architecture

AUTOSAR AP R24-11

«aapAPI,aapNativeInterface» ReadWriteAccessor

+ operator<<() + SetFileSize() + SyncToFile() + WriteBinary() + WriteText()

4 RecoverFile Recovers a file of this [FileStorage](#page-86-0).

*Description:* This interface provides functions to read text and binary data from a file.

*Name:* ReadAccessor *Technology:* Native interface *Usage:* Public API

*Name:* ReadWriteAccessor *Technology:* Native interface *Usage:* Public API

<span id="page-87-0"></span>**9.4.1.1.2 Interfaces for key-value storage**

*Operations:*

*Operations:*

<span id="page-87-1"></span>ResetFile Resets a file of this [FileStorage](#page-86-0) to its initial content.

GetByte Returns the byte at the current position of the file,

ReadLine Reads a complete line of characters into a String,

*Description:* This interface provides functions to read and write text and binary data from / to a file.

WriteBinary Writes binary data to the file. WriteText Writes a string to the file.

[Persistency](#page-85-2) provides read and write access to data structured as key-value pairs by means of the [KeyValueStorage](#page-88-0) API (cf. Figure [9.44\)](#page-88-1). A [KeyValueStorage](#page-88-0) has

88 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

operator<< Writes a String to the file.

ReadText Reads all remaining characters into a String, starting

<span id="page-87-2"></span>SetPosition Sets the current position relative to the beginning of the file.

SetFileSize Reduces the size of the file to 'size', effectively removing

physical storage.

SyncToFile Triggers flushing of the current file content to the

GetSize Returns the current size of a file in bytes. IsEof Checks if the current position is at end of file. MovePosition Moves the current position in the file relative to the origin. PeekByte Returns the byte at the current position of the file. PeekChar Returns the character at the current position of the file. ReadBinary Reads all remaining bytes into a Vector of Byte, starting

GetChar Returns the character at the current position of the file,

GetPosition Returns the current position relative to the beginning of the file.

advancing the current position.

advancing the current position.

from the current position.

from the current position.

advancing the current position accordingly.

the current content of the file beyond this size.

Architecture

to be created by calling [OpenKeyValueStorage\(\)](#page-88-2). A [KeyValueStorage](#page-88-0) then provides access to data stored for individual keys using the [GetValue\(\)](#page-89-1) and [SetValue](#page-89-2)

Adaptive Application

«use» «use»

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

<span id="page-88-1"></span>«aapFunctionalCluster» Persistency

**Figure 9.44: Interfaces for key-value-based data storage**

<span id="page-88-2"></span>OpenKeyValueStorage Opens a [KeyValueStorage](#page-88-0). RecoverKeyValueStorage Recovers a [KeyValueStorage](#page-88-0).

<span id="page-88-3"></span>GetCurrentKeyValueStorageSize Returns the space in bytes currently occupied by a

<span id="page-88-0"></span>ResetKeyValueStorage Resets a [KeyValueStorage](#page-88-0) to the initial state.

DiscardPendingChanges Discards changed key-value pairs of the

5

89 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

storage. GetAllKeys Returns a list of all currently available keys of this

GetCurrentValueSize Returns the size (in bytes) of the value assigned to a

[KeyValueStorage](#page-88-0).

key of this [KeyValueStorage](#page-88-0).

[KeyValueStorage](#page-88-0).

[KeyValueStorage](#page-88-0) an re-reads them from the physical

«aapAPI,aapNativeInterface» + GetCurrentKeyValueStorageSize() + OpenKeyValueStorage(): KeyValueStorage

*Description:* This interface provides functions to open and manage [KeyValueStorage](#page-88-0)s.

PersistencyKeyValueStorageInterface

*Description:* This interface provides functions to access values associated with keys.

+ RecoverKeyValueStorage() + ResetKeyValueStorage()

*Name:* KeyValueStorageOperations

*Technology:* Native interface *Usage:* Public API

*Name:* KeyValueStorage *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Operations:*

*Meta-model interface type:*

*Operations:*

[\(\)](#page-89-2) operations.

Architecture

4

<span id="page-89-1"></span>GetValue Returns the value assigned to a key of this

KeyExists Checks if a key exists in this [KeyValueStorage](#page-88-0). RecoverKey Recovers a single key of this [KeyValueStorage](#page-88-0). RemoveAllKeys Removes all keys and associated values from this

RemoveKey Removes a key and the associated value from this

ResetKey Resets a key of this [KeyValueStorage](#page-88-0) to its initial value.

<span id="page-89-4"></span>SyncToStorage Triggers flushing of changed key-value pairs of the

<span id="page-89-2"></span>SetValue Stores a key in this [KeyValueStorage](#page-88-0).

[Persistency](#page-85-2) provides operations for handling and recovery of persistent data of a

Adaptive Application

<span id="page-89-3"></span>«aapFunctionalCluster» Persistency

**Figure 9.45: Interfaces for general persistency handling**

90 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Persistency](#page-85-2).

*Operations:* RegisterRecoveryReportCallback Register a recovery reporting callback with

«aapAPI,aapNativeInterface» + RegisterRecoveryReportCallback()

«use»

<span id="page-89-0"></span>**9.4.1.1.3 Interfaces for general persistency handling**

Process (cf. Figure [9.45\)](#page-89-3).

*Name:* PersistencyHandlingOperations

*Description:* This interface provides operations to manage persistent data.

*Technology:* Native interface *Usage:* Public API

[KeyValueStorage](#page-88-0).

[KeyValueStorage](#page-88-0).

[KeyValueStorage](#page-88-0).

[KeyValueStorage](#page-88-0) to the physical storage.

Architecture

**9.4.1.1.4 Installation and Update of Persistent Data**

*Name:* InstallationAndUpdateOperations

Callback

*Technology:* Native interface *Usage:* Public API

*Operations:*

[9.46\)](#page-90-0).

[Persistency](#page-85-2) provides functionality to manage (install/update or reset to the initial state) [KeyValueStorage](#page-88-0)s and [FileStorage](#page-86-0)s during the installation/update process of applications and to cleanup any unused backup data afterwards (cf. Figure

Adaptive Application

«aapAPI,aapNativeInterface»

«use»

+ RegisterApplicationDataUpdateCallback()

+ CleanUpPersistency()

+ ResetPersistency() + UpdatePersistency()

> «aapFunctionalCluster» Persistency

<span id="page-90-0"></span>**Figure 9.46: Interfaces for installation and update of persistent data**

*Description:* This interface provides functions to manage [KeyValueStorage](#page-88-0)s and [FileStorage](#page-86-0)s during the

91 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

CleanUpPersistency Removes backup data and other unused data of all

[Persistency](#page-85-2). ResetPersistency Resets all [FileStorage](#page-86-0)s and [KeyValueStorage](#page-88-0)s by

UpdatePersistency Updates all [FileStorage](#page-86-0)s and [KeyValueStorage](#page-88-0)s

[KeyValueStorage](#page-88-0)s and [FileStorage](#page-86-0)s.

entirely removing their content.

after a new manifest was installed.

Registers an application data update callback with

installation/update process of applications.

RegisterApplicationDataUpdate

Architecture

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

daemon-based

«aapFunctionalCluster» Persistency

**Figure 9.47: Users of the FileStorage interface**

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» KeyValueStorage

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

daemon-based

«aapFunctionalCluster» Persistency

**Figure 9.48: Users of the KeyValueStorage interface**

[Diagnostic Management](#page-141-2)

5

92 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

«aapAPI,aapPortInterface» FileStorage

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

**9.4.1.2 Provided interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

«aapFunctionalCluster» Diagnostic Management

+ DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

[FileStorage](#page-86-0)

«use» «aapRequiredPort»

daemon-based

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Time Synchronization

> > «use» «aapRequiredPort»

daemon-based

*Interface Requiring functional clusters*

[KeyValueStorage](#page-88-0) [Diagnostic Management](#page-141-2)

Architecture

«aapInternal» Non-volatile Storage

Operating System

«aapFunctionalCluster» Firewall

daemon-based

4

[State Management](#page-51-1) [Time Synchronization](#page-78-1)

**Table 9.17: Interfaces provided by Persistency to other Functional Clusters**

«aapFunctionalCluster» Persistency

«use» «use» «use» «use»

**Figure 9.49: Interfaces required by Persistency**

Non-volatile Storage Used to access non-volatile storage provided by the underlying operating

«aapFunctionalCluster» Intrusion Detection System Manager

**Figure 9.50: Functional Clusters in category Security**

93 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

system, for example, a file system.

«aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

ManifestAccessor Used to read configuration information from the Manifests.

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) Used to ensure confidentiality and integrity of the persisted data. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) Used to provide information about errors and internal states and actions of [Persistency](#page-85-2). **Table 9.18: Interfaces required by Persistency**

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

«aapInternal,aapNativ... ManifestAccessor

Registry

*Interface Requiring functional clusters*

**9.4.1.3 Required interfaces**

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalClust... Cryptography daemon-based

*Interface Purpose*

«aapFunctionalCluster» Cryptography

daemon-based

<span id="page-92-0"></span>**9.5 Security**

Architecture

*Responsibilities:* [Cryptography](#page-93-1) provides various cryptographic routines to ensure confidentiality of data, to ensure

The main entry point for using the [Cryptography](#page-93-1) API are the factory functions [Load-](#page-94-0)[CryptoProvider\(\)](#page-94-0) for using cryptographic routines, [LoadKeyStorageProvider](#page-94-1) [\(\)](#page-94-1) for access to the key store, and [LoadX509Provider\(\)](#page-94-2) for X.509 certificate han-

Adaptive Application

«use» «use» «use» «use»

«aapFunctionalCluster» Cryptography

**Figure 9.51: Common Interfaces of Cryptography**

94 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInt... IOInterface + GetAllowedUsage() + GetCapacity() + GetCryptoObjectType() + GetObjectId() + GetPayloadSize() + GetPrimitiveId() + GetTypeRestriction() + IsObjectExportable() + IsObjectSession() + IsValid() + IsVolatile() + IsWritable()

<span id="page-93-1"></span>integrity of data (e.g., using hashes), and auxiliary functions for example key management and random number generation. [Cryptography](#page-93-1) is designed to support encapsulation of

security-sensitive operations and decisions in a separate component, such as a Hardware Security Module (HSM). Additional protection of keys and key usage can be provided by constraining keys to particular usages (e.g., decrypt-only), or limiting the availability of keys to individual applications. Depending on application support, [Cryptography](#page-93-1) can also be used to protect session keys and intermediate secrets when processing cryptographic protocols such as TLS and SecOC.

> «aapAPI,aapNativeInt... Serializable + ExportPublicly()

«aapAPI,aapNativeInt... VolatileTrustedContainer + GetIOInterface()

<span id="page-93-0"></span>**9.5.1 Cryptography**

*Name:* Cryptography *Short Name:* crypto *Category:* Security *Daemon-based:* Yes

<span id="page-93-2"></span>**9.5.1.1 Defined interfaces**

**9.5.1.1.1 Common interfaces**

«aapAPI,aapNativeInterface» + GenerateRandomData() + GetSecureCounter() + LoadCryptoProvider() + LoadKeyStorageProvider() + LoadX509Provider()

daemon-based

dling.

Architecture

*Name:* EntryPoint *Technology:* Native interface *Usage:* Public API

*Name:* IOInterface *Technology:* Native interface *Usage:* Public API

*Name:* Serializable *Technology:* Native interface *Usage:* Public API

*Description:* Serializable object interface.

<span id="page-94-4"></span>*Name:* VolatileTrustedContainer *Technology:* Native interface *Usage:* Public API

*Operations:* ExportPublicly Serialize itself publicly.

*Description:* Interface for saving and loading of security objects.

*Operations:*

*Operations:*

*Description:* This interface provides the main entry points for using the [Cryptography](#page-93-1) API.

GenerateRandomData Generate random data of the requested size.

GetSecureCounter Get current value of 128 bit SecureCounter supported by the Crypto Stack.

<span id="page-94-0"></span>LoadCryptoProvider Factory that creates or returns existing single instance

GetAllowedUsage Return actual allowed key/seed usage flags defined by

GetCapacity Return capacity of the underlying resource. GetCryptoObjectType Return the type of the object referenced by this

GetPrimitiveId Get vendor specific ID of the primitive. GetTypeRestriction Return content type restriction.

of the container.

[IOInterface](#page-94-3). GetObjectId Return an ID of an object stored to this [IOInterface](#page-94-3). GetPayloadSize Return size of an object payload stored in the underlying buffer.

IsObjectExportable Return the exportable attribute of an object stored to the container. IsObjectSession Return the session (or temporary) attribute of an object as set.

IsValid Get whether the underlying [KeySlot](#page-110-1) is valid. IsVolatile Return volatility of the underlying buffer.

IsWritable Get whether the underlying [KeySlot](#page-110-1) is writable.

5

95 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-94-1"></span>LoadKeyStorageProvider Factory that creates or returns an existing single

<span id="page-94-3"></span><span id="page-94-2"></span>LoadX509Provider Factory that creates or returns an existing single

of a specific [CryptoProvider](#page-96-0).

instance of the [X509Provider](#page-112-0).

instance of the [KeyStorageProvider](#page-110-0).

the key slot prototype for this "Actor" and current content

Architecture

exporting objects into this container.

«aapAPI,aapNativeInterface» CryptoContext + GetCryptoPrimitiveId() + IsInitialized() + MyProvider()

4

The [CryptoProvider](#page-96-0) interface provides access to various cryptographic routines. Each of those routines is managed by specializations of the [CryptoContext](#page-97-0) inter-

Adaptive Application

«use» «use»

«aapFunctionalCluster» Cryptography

**Figure 9.52: General Cryptography Interfaces**

96 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

*Operations:* GetIOInterface Retrieve the [IOInterface](#page-94-3) used for importing/

*Description:* This interface is used for buffering [Cryptography](#page-93-1) API objects in RAM.

«aapAPI,aapNativeInterface» CryptoProvider + AllocVolatileContainer() + ConvertToAlgId() + ConvertToAlgName() + CreateAuthCipherCtx() + CreateDecryptorPrivateCtx() + CreateEncryptorPublicCtx() + CreateHashDigest() + CreateHashFunctionCtx() + CreateKeyAgreementPrivateCtx() + CreateKeyDecapsulatorPrivateCtx() + CreateKeyDerivationFunctionCtx() + CreateKeyEncapsulatorPublicCtx() + CreateMessageAuthCodeCtx() + CreateMsgRecoveryPublicCtx() + CreateRandomGeneratorCtx() + CreateSigEncodePrivateCtx() + CreateSignature() + CreateSignerPrivateCtx() + CreateStreamCipherCtx() + CreateSymmetricBlockCipherCtx() + CreateSymmetricKeyWrapperCtx() + CreateVerifierPublicCtx() + ExportPublicObject() + ExportSecuredObject() + GeneratePrivateKey() + GenerateSeed() + GenerateSymmetricKey() + GetPayloadStorageSize() + GetSerializedSize() + ImportPublicObject() + ImportSecuredObject() + LoadObject() + LoadPrivateKey() + LoadPublicKey() + LoadSecretSeed() + LoadSymmetricKey()

**9.5.1.1.2 General cryptography interfaces**

face.

Architecture

correspondent vendor specific binary algorithm ID.

correspondent common name of the crypto algorithm.

components of a digital signature/MAC or authenticated

*Description:* This is a "factory" interface of all supported crypto primitives and a "trusted environment" for internal

AllocVolatileContainer Allocate a [VolatileTrustedContainer](#page-94-4) according to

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

ImportPublicObject Import publicly serialized object to a storage location.

5

97 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

and generates the key value randomly.

randomly generated value.

saving of the object's payload.

ExportPublicObject Export publicly an object.

CreateDecryptorPrivateCtx Create a decryption private key context. CreateEncryptorPublicCtx Create an encryption public key context.

CreateHashFunctionCtx Create a hash function context.

directly specified capacity.

components of a hash digest.

encapsulation mechanism.

encapsulation mechanism.

encryption (AE/AEAD).

<span id="page-96-0"></span>communications between them.

*Name:* CryptoProvider *Technology:* Native interface *Usage:* Public API

*Operations:*

Architecture

4

*Description:* A common interface of a mutable cryptographic context, i.e. that is not bound to a single crypto

«aapFunctionalCluster» Cryptography

**Figure 9.53: BlockService and CryptoContext Interfaces**

98 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

CryptoContext

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» StreamCipherCtx + CountBytesInCache() + EstimateMaxInputSize() + EstimateRequiredCapacity()

daemon-based

+ FinishBytes() + GetBlockService() + GetTransformation() + IsBytewiseMode() + IsSeekableMode() + ProcessBlocks() + ProcessBytes() + Reset() + Seek() + SetKey() + Start()

*Name:* CryptoContext *Technology:* Native interface *Usage:* Public API

*Operations:*

<span id="page-97-0"></span>object.

**9.5.1.1.3 Cryptography context interfaces**

ImportSecuredObject Import securely serialized object to the persistent or volatile storage.

GetCryptoPrimitiveId Returns a [CryptoPrimitiveId](#page-108-1) instance containing

IsInitialized Check if the crypto context is already initialized and ready to use.

MyProvider Get a reference to the [CryptoProvider](#page-96-0) of this context.

instance identification.

ExtensionService

«aapAPI,aapNativeInterface» BlockService + GetActualIvBitLength() + GetBlockSize() + GetIvSize() + IsValidIvSize()

LoadObject Load any crypto object from the [IOInterface](#page-94-3) provided. LoadPrivateKey Load a [PrivateKey](#page-109-0) from the [IOInterface](#page-94-3) provided. LoadPublicKey Load a [PublicKey](#page-109-1) from the [IOInterface](#page-94-3) provided. LoadSecretSeed Load a [SecretSeed](#page-108-0) from the [IOInterface](#page-94-3) provided. LoadSymmetricKey Load a [SymmetricKey](#page-109-2) from the [IOInterface](#page-94-3) provided.

Architecture

processed for filling of an output buffer without overflow.

which is enough for saving a result of input data

aligned to the block-size boundary).

context: Encrypt or Decrypt.

block-size boundary.

to the block-size boundary).

encryption/decryption gamma.

generation (depending from the primitive).

<span id="page-98-0"></span>GetActualIvBitLength Get the actual bit-length of an initialization vector loaded to the context.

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

GetBlockService Get the [BlockService](#page-98-0) instance.

Reset Clear the crypto context.

99 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Name:* BlockService *Technology:* Native interface *Usage:* Public API

*Name:* StreamCipherCtx *Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Description:* Extension meta-information service for block cipher contexts.

*Description:* Generalized stream cipher context interface covering all modes of operation.

Architecture

CryptoContext

«aapAPI,aapNativeInterface» SymmetricBlockCipherCtx + GetCryptoService() + GetTransformation() + ProcessBlock() + ProcessBlocks() + Reset() + SetKey()

GetBlockSize Get block (or internal buffer) size of the base algorithm. GetMaxInputSize Get maximum expected size of the input data block.

GetMaxOutputSize Get maximum possible size of the output data block.

GetCryptoService Get the [CryptoService](#page-99-0) instance.

GetCryptoService Get the [CryptoService](#page-99-0) instance.

Reset Clear the crypto context.

100 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ProcessBlock Decrypt an input block according to the decryptor configuration.

SetKey Set (deploy) a key to the decryptor private algorithm context.

Reset Clear the crypto context.

ProcessBlock Encrypt an input block according to the encryptor configuration.

SetKey Set (deploy) a key to the decryptor private algorithm context.

«aapFunctionalCluster» Cryptography

<span id="page-99-0"></span>**Figure 9.54: CryptoService and CryptoContext Interfaces**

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

AUTOSAR AP R24-11

ExtensionService

«aapAPI,aapNativeInterface» CryptoService

+ GetBlockSize() + GetMaxInputSize() + GetMaxOutputSize()

*Name:* SymmetricBlockCipherCtx

CryptoContext

«aapAPI,aapNativeInterface» AuthCipherCtx

+ UpdateAssociatedData()

*Description:* Interface of a symmetric block cipher context with padding.

GetCryptoService Get the [CryptoService](#page-99-0) instance.

Reset Clear the crypto context.

Adaptive Application

«use» «use» «use» «use»

CryptoContext

«aapAPI,aapNativeInterface» HashFunctionCtx

+ Finish() + GetDigest() + GetDigestService() + Start() + Update()

*Description:* Extension meta-information service for digest producing contexts.

«aapFunctionalCluster» Cryptography

<span id="page-100-0"></span>**Figure 9.55: DigestService and CryptoContext Interfaces**

GetDigestSize Get the output digest size.

101 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

AUTOSAR AP R24-11

BlockService

«aapAPI,aapNativeInterface» DigestService

+ Compare() + GetDigestSize() + IsFinished() + IsStarted()

Check Check the calculated digest against an expected

GetDigest Retrieve the calculated digest. GetDigestService Get the [DigestService](#page-100-0) instance.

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

GetDigestService Get the [DigestService](#page-100-0) instance.

5

102 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Reset Clear the crypto context.

"signature" object. Finish Finish the digest calculation and optionally produce the "signature" object.

GetDigest Get requested part of calculated digest. GetDigestService Get the [DigestService](#page-100-0) instance.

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

<span id="page-102-0"></span>**Figure 9.56: ExtensionService and CryptoContext Interfaces (1 of 2)**

GetActualKeyBitLength Get actual bit-length of a key loaded to the context. GetActualKeyCOUID Get the CryptoObjectUid of the key deployed to the

GetMaxKeyBitLength Get maximum supported key length in bits. GetMinKeyBitLength Get minimal supported key length in bits. IsKeyAvailable Check if a key has been set to this context.

IsKeyBitLengthSupported Verify if the specific key length is supported by the context.

AddKeyingData Add the content to be encapsulated (payload) according

Encapsulate Encapsulate the last set keying-data. 5

103 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

AUTOSAR AP R24-11

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

4

Reset Clear the crypto context.

DecapsulateSeed Decapsulate key material.

Reset Clear the crypto context.

*Description:* Context of a symmetric key wrap algorithm (for AES it should be compatible with RFC3394 or

Reset Clear the crypto context.

104 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Description:* Asymmetric key encapsulation mechanism private key context interface.

*Name:* KeyDecapsulatorPrivateCtx

*Name:* SymmetricKeyWrapperCtx

RFC5649).

*Technology:* Native interface *Usage:* Public API

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

GetEncapsulatedSize Get fixed size of the encapsulated data block. GetExtensionService Get the [ExtensionService](#page-102-0) instance.

SetKey Set (deploy) a key to the key encapsulator public

GetKekEntropy Get entropy (bit-length) of the key encryption key (KEK) material.

DecapsulateKey Decapsulate the keying data to be used for subsequent

GetKekEntropy Get entropy (bit-length) of the key encryption key (KEK) material.

CalculateWrappedKeySize Calculate size of the wrapped key in bytes from original key length in bits.

GetMaxTargetKeyLength Get maximum length of the target key supported by the implementation. GetTargetKeyGranularity Get expected granularity of the target key (block size).

algorithm context.

BLOB and produce a key object.

BLOB and produce a [SecretSeed](#page-108-0) object.

BLOB and produce a key object of the expected type.

SetKey Set (deploy) a key to the symmetric key wrapper

UnwrapConcreteKey Execute the "key unwrap" operation for the provided

UnwrapKey Execute the "key unwrap" operation for the provided

UnwrapSeed Execute the "key unwrap" operation for the provided

WrapKeyMaterial Execute the "key wrap" operation for the provided key material.

GetExtensionService Get the [ExtensionService](#page-102-0) instance.

algorithm context.

SetKey Set (deploy) a key to the key decapsulator private

GetEncapsulatedSize Get fixed size of the encapsulated data block. GetExtensionService Get the [ExtensionService](#page-102-0) instance.

processing (e.g. secure communication).

algorithm context.

Architecture

AddEntropy Update the internal state of the RNG by mixing it with

Generate Return an allocated buffer with a generated random

Seed Set the internal state of the RNG using the provided seed.

SetKey Set the internal state of the RNG using the provided seed.

GetExtensionService Get the [ExtensionService](#page-102-0) instance.

CryptoContext

«aapAPI,aapNativeInt... MsgRecoveryPublicCtx + DecodeAndVerify() + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey()

Adaptive Application

«use» «use» «use» «use» «use»

«aapFunctionalCluster» Cryptography

**Figure 9.57: ExtensionService and CryptoContext Interfaces (2 of 2)**

AddSalt Add a salt value stored in a non-secret memory region. AddSecretSalt Add a secret salt value stored in a [SecretSeed](#page-108-0) object. ConfigIterations Configure the number of iterations that will be applied by default. DeriveKey Derive a symmetric key from the provided key material

DeriveSeed Derive key material (secret seed) from the provided

GetExtensionService Get the [ExtensionService](#page-102-0) instance. 5

105 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

AUTOSAR AP R24-11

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

GetExtensionService Get the [ExtensionService](#page-102-0) instance.

the cryptor configuration.

GetExtensionService Get the [ExtensionService](#page-102-0) instance.

Reset Clear the crypto context.

*Description:* A public key context for asymmetric recovery of a short message and its signature verification

Reset Clear the crypto context.

*Description:* A private key context for asymmetric signature calculation and short message encoding (RSA-like).

Reset Clear the crypto context. 5

106 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetExtensionService Get the [ExtensionService](#page-102-0) instance.

GetMaxInputSize Get maximum expected size of the input data block. GetMaxOutputSize Get maximum possible size of the output data block.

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

<span id="page-106-0"></span>**Figure 9.58: SignatureService and CryptoContext Interfaces**

GetRequiredHashAlgId Get an ID of hash algorithm required by current

GetRequiredHashSize Get the hash size required by current signature algorithm.

GetSignatureService Get the [SignatureService](#page-106-0) instance.

SetKey Set (deploy) a key to the signer private algorithm context. Sign Sign a directly provided hash or message value.

SignPreHashed Sign a provided digest value stored in the hash-function context.

Reset Clear the crypto context.

107 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

GetSignatureService Get the [SignatureService](#page-106-0) instance.

«aapFunctionalCluster» Cryptography

**Figure 9.59: Cryptographic Object Interfaces**

«aapAPI,aapNativeInterf... PrivateKey

**Figure 9.60: Taxonomy of Cryptographic Object Interfaces**

5

108 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Description:* A common interface for all cryptographic objects recognizable by the [CryptoProvider](#page-96-0).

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

GetCryptoPrimitiveId Return the [CryptoPrimitiveId](#page-108-1) of this object. GetObjectId Return the object's COIdentifier, which includes the object's type and UID.

HasDependence Return the COIdentifier of the object that this object depends on. IsExportable Get the exportability attribute of the crypto object. IsSession Return the session (or temporary) attribute of the object.

GetPayloadSize Return actual size of the object's payload.

Save Save itself to provided [IOInterface](#page-94-3)

*Description:* A common interface for all objects supporting the usage restriction.

*Operations:* GetAllowedUsage Get allowed usages of this object.

*Description:* Common interface for identification of all CryptoPrimitives and their keys and parameters.

*Description:* Secret seed object contains a raw bit sequence of specific length (without any filtering of allowed/

Clone Clone this object to new session object.

Jump Set value of this seed object as a "jump" from it's current

JumpFrom Set value of this seed object as a "jump" from an initial

Next Set next value of the secret seed according to

109 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

<span id="page-108-1"></span><span id="page-108-0"></span>GetPrimitiveName Get a unified name of the primitive.

*Operations:* GetPrimitiveId Get vendor specific ID of the primitive.

Architecture

<span id="page-109-2"></span>*Name:* SymmetricKey *Technology:* Native interface *Usage:* Public API

*Name:* PublicKey *Technology:* Native interface *Usage:* Public API

*Name:* PrivateKey *Technology:* Native interface *Usage:* Public API

*Name:* Signature *Technology:* Native interface *Usage:* Public API

*Operations:*

*Description:* Symmetric Key interface.

*Description:* General asymmetric public key interface.

*Description:* Generalized asymmetric private key interface.

Authentication Code (MAC/HMAC).

*Operations:* CheckKey Check the key for its correctness.

<span id="page-109-1"></span><span id="page-109-0"></span>HashPublicKey Calculate hash of the public key value.

*Operations:* GetPublicKey Get the public key correspondent to this private key.

*Description:* This interface is applicable for keeping the Digital Signature, Hash Digest, (Hash-based) Message

110 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

<span id="page-110-0"></span>**Figure 9.61: Cryptographic Key Handling Interfaces**

BeginTransaction Begin new transaction for key slots update. CommitTransaction Commit changes of the transaction to storage.

RegisterObserver Register an [UpdatesObserver](#page-111-0) for key slots.

GetRegisteredObserver Get the currently registered [UpdatesObserver](#page-111-0) for key slots.

RollbackTransaction Rollback all changes executed during the transaction in storage.

<span id="page-110-1"></span>UnsubscribeObserver Unregister an [UpdatesObserver](#page-111-0) from key slots.

GetContentProps Get an actual properties of a content in the key slot. GetPrototypedProps Get the prototyped properties of the key slot.

MyProvider Retrieve the instance of the [CryptoProvider](#page-96-0) that

owns this [KeySlot](#page-110-1).

Clear Clear the content of this key slot.

IsEmpty Check the slot for emptiness.

5

111 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

**Figure 9.62: X.509 Certificate Handling Interfaces**

112 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

*Name:* UpdatesObserver *Technology:* Native interface *Usage:* Public API

*Description:* Interface for observing updates on key slots.

**9.5.1.1.6 X.509 certificate handling interfaces**

«aapAPI,aapNativeInterface» X509Provider

«use»

+ BuildDn() + CheckCertStatus() + CheckCertStatusOnline() + CleanupVolatileStorage() + CountCertsInChain() + CreateCertSignRequest() + CreateEmptyDn() + CreateEmptyExtensions() + CreateOcspRequest() + DecodeDn() + FindCertByDn() + FindCertByKeyIds() + FindCertBySn() + Import() + ImportCrl() + LoadCertificate() + ParseCert() + ParseCertChain() + ParseCertSignRequest() + ParseCustomCertExtensions() + ParseOcspResponse() + Remove() + SendRequest() + SetAsRootOfTrust() + SetPendingStatus() + UpdateCrlOnline() + VerifyCert() + VerifyCertChain()

<span id="page-111-0"></span>Open Open this key slot and return an [IOInterface](#page-94-3) to its content. SaveCopy Save the content of a provided source [IOInterface](#page-94-3) to this key slot.

was changed.

«aapAPI,aapNativeInterface» X509CustomExtensionsParser

«use»

+ OnBitString() + OnBool() + OnGeneralizedTime() + OnIa5String() + OnInteger() + OnNull() + OnOctetString() + OnOid() + OnParsingEnd() + OnPrintableString() + OnSequenceEnd() + OnSequenceStart() + OnSetEnd() + OnSetStart() + OnUtcTime() + OnUtf8String()

Architecture

*Description:* X.509 Provider interface supporting two internal storage types: volatile (or session) and persistent.

<span id="page-112-0"></span>BuildDn Create completed X.500 Distinguished Name structure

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

113 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

<span id="page-113-0"></span>OnBitString Called when a bit string is encountered. OnBool Called when a boolean is encountered. OnGeneralizedTime Called when a generalized time is encountered. OnIa5String Called when an IA5 string is encountered. OnInteger Called when an integer is encountered. OnNull Called when a NULL is encountered. OnOctetString Called when an octet string is encountered.

OnOid Called when an oid is encountered. OnParsingEnd Called when the parsing is completed. OnPrintableString Called when a printable string is encountered.

OnSequenceEnd Called when a sequence ends. OnSequenceStart Called when a sequence starts. OnSetEnd Called when a set ends. OnSetStart Called when a set starts.

> «aapFunctionalCluster» Cryptography

**Figure 9.63: X.509 Certificate Object Interfaces**

114 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

AUTOSAR AP R24-11

Serializable

«aapAPI,aapNativeInterface» X509PublicKeyInfo + GetAlgorithmId() + GetPublicKey() + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize() + IsSameKey()

«aapAPI,aapNativeInt... X509Object

«aapAPI,aapNativeInt... X509DN

**Figure 9.64: Taxonomy of X.509 Certificate Object Interfaces**

*Operations:* Version Get version of the OCSP request format.

*Operations:* Version Get version of the OCSP response format.

AuthorityKeyId Get the DER encoded AuthorityKeyIdentifier of this certificate.

GetFingerprint Calculate a fingerprint from the whole certificate. GetStatus Return last verification status of the certificate. IsRoot Check whether this certificate belongs to a root CA.

SubjectKeyId Get the DER encoded SubjectKeyIdentifier of this certificate.

EndTime Get the NotAfter of the certificate.

SerialNumber Get the serial number of this certificate. StartTime Get the NotBefore of the certificate.

IssuerDn Get the issuer certificate DN.

5

115 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

AUTOSAR AP R24-11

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

116 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

**Figure 9.65: Users of the Cryptography interfaces**

**Table 9.19: Interfaces provided by Cryptography to other Functional Clusters**

117 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Persistency](#page-85-2) [Raw Data Stream](#page-71-1) [Time Synchronization](#page-78-1)

[Communication Management](#page-68-2) [Diagnostic Management](#page-141-2)

[Intrusion Detection System Manager](#page-117-1)

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

**9.5.1.2 Provided interfaces**

«aapFunctionalClust... Persistency

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «aapFunctionalClust... Diagnostic Management daemon-based

*Interface Requiring functional clusters*

daemon-based

[CryptoStack](#page-93-2)

Architecture

«aapAPI,aapNativeInterface» X509CustomExtensionsParser

+ OnBitString() + OnBool() + OnGeneralizedTime() + OnIa5String() + OnInteger() + OnNull() + OnOctetString() + OnOid() + OnParsingEnd() + OnPrintableString() + OnSequenceEnd() + OnSequenceStart() + OnSetEnd() + OnSetStart() + OnUtcTime() + OnUtf8String()

«aapFunctionalCluster» Cryptography

«aapAPI,aapNativeInterface» UpdatesObserver «aapCallbackMethod» + OnUpdate()

**Figure 9.66: Interfaces required by Cryptography**

<span id="page-117-1"></span>information from the Manifests.

ManifestAccessor [Cryptography](#page-93-1) shall use this interface to read its configuration

[Cryptography:](#page-93-1)[:UpdatesObserver](#page-111-0) [Cryptography](#page-93-1) uses this interface to notify when a key has been updated. [Cryptography:](#page-93-1)[:X509CustomExtensionsParser](#page-113-0) [Cryptography](#page-93-1) uses this interface for propagating parser events.

**Table 9.20: Interfaces required by Cryptography**

*Responsibilities:* [Intrusion Detection System Manager](#page-117-1) provides functionality to report security events.

118 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use» «use» «use»

**9.5.1.3 Required interfaces**

daemon-based

«aapInternal,aapNativeInterf... ManifestAccessor

Registry

*Interface Purpose*

<span id="page-117-0"></span>**9.5.2 Intrusion Detection System Manager**

*Name:* Intrusion Detection System Manager

*Short Name:* idsm *Category:* Security *Daemon-based:* Yes

Architecture

The interfaces of [Intrusion Detection System Manager](#page-117-1) are categorized into interfaces for reporting security events (see Section [9.5.2.1.1\)](#page-118-1), interfaces for providing additional data for security events (see Section [9.5.2.1.2\)](#page-119-0), and and interface for

> «aapFunctionalCluster» Intrusion Detection System Manager

<span id="page-118-0"></span>**Figure 9.67: Interfaces for reporting security events**

*Description:* This interface is used to report security events to the [Intrusion Detection System Manager](#page-117-1).

*Operations:* ReportEvent Create a new security event at the Adaptive

*Description:* Interface for providing reporting modes to the [Intrusion Detection System Manager](#page-117-1). *Operations:* GetReportingMode Get the ReportingMode for an event type.

SetReportingMode Set the ReportingMode for an event type.

119 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

IdsmReportingModeProviderInterface

Adaptive Application

«use» «use»

«aapAPI,aapPortInterface» ReportingModeProvider + GetReportingMode() + SetReportingMode()

Intrusion Detection System Manager.

receiving notifications about qualified security events (see Section [9.5.2.1.3\)](#page-119-1).

<span id="page-118-1"></span>**9.5.2.1.1 Interfaces for Reporting Security Events**

This section lists interfaces for reporting security events.

«aapPortInterface,aapAPI» EventReporter

daemon-based

<span id="page-118-2"></span>SecurityEventDefinition

+ ReportEvent()

**9.5.2.1 Defined interfaces**

*Name:* EventReporter *Technology:* Port interface

*Usage:* Public API

*Name:* ReportingModeProvider

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Generated:* No

*Meta-model interface type:*

*Meta-model interface type:* Architecture

<span id="page-119-0"></span>**9.5.2.1.2 Interfaces for Providing Data for Security Events**

«aapAPI,aapPortInterface» TimestampProvider

daemon-based

<span id="page-119-4"></span>IdsmContextProviderInterface

*Description:* Interface for an Adaptive Application to modify the original context data.

IdsmTimestampProviderInterface

*Description:* Interface for an Adaptive Application to provide a timestamp.

+ Offer() + StopOffer() «aapCallbackMethod» + GetTimestamp()

ple, timestamps or context data.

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

This section lists interfaces for providing additional data for security events, for exam-

Adaptive Application

«aapProvidedPort» «aapProvidedPort»

«aapAPI,aapPortInterface» ContextDataProvider

«aapFunctionalCluster» Intrusion Detection System Manager

«use» «use»

**Figure 9.68: Interfaces for providing additional data for security events**

<span id="page-119-2"></span>*ModifyContextData* Callback to modify the original context data.

<span id="page-119-3"></span>*GetTimestamp* Callback function to retrieve the timestamp.

StopOffer Disables invocations of [GetTimestamp\(\)](#page-119-3).

<span id="page-119-1"></span>**9.5.2.1.3 Interface for Receiving Notifications about Qualified Security Events**

This section lists an interface for receiving notifications about qualified security events.

120 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Offer Enables possible invocations of [GetTimestamp\(\)](#page-119-3) by

Offer Enables possible invocations of [ModifyContextData](#page-119-2)

<span id="page-119-5"></span>StopOffer Disables invocations of [ModifyContextData\(\)](#page-119-2).

[\(\)](#page-119-2) by [Intrusion Detection System Manager](#page-117-1).

[Intrusion Detection System Manager](#page-117-1).

+ Offer() + StopOffer() «aapCallbackMethod» + ModifyContextData()

Architecture

«aapFunctionalCluster» Intrusion Detection System Manager

«use»

**Figure 9.69: Interface for receiving notifications about qualified security events**

*Description:* Interface for receiving qualified events from the [Intrusion Detection System Manager](#page-117-1).

«aapFunctionalCluster» Intrusion Detection System Manager

**Figure 9.70: Users of the Intrusion Detection System Manager interfaces**

121 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapPortInterface,aapAPI» EventReporter

«use» «use» «use»

«aapFunctionalClust... Communication Management daemon-based

<span id="page-120-0"></span>Offer Enables invocations of [OnEventQualification](#page-120-0). *OnEventQualification* This function is implemented by the application and

StopOffer Disables invocations of [OnEventQualification](#page-120-0).

versioned context data.

«aapFunctionalClust... Diagnostic Management daemon-based

invoked by [Intrusion Detection System](#page-117-1) [Manager](#page-117-1) on qualification of a security event with

«aapAPI,aapPortInterface» QualifiedEventsReceiver

Adaptive Application

daemon-based

<span id="page-120-1"></span>IdsmQualifiedEventsReceiverInterface

*Name:* QualifiedEventsReceiver

*Technology:* Port interface

*Usage:* Public API

**9.5.2.2 Provided interfaces**

daemon-based

+ ReportEvent()

«aapFunctionalClust... Firewall daemon-based

*Generated:* No

*Meta-model interface type:*

*Operations:*

+ Offer() + StopOffer() «aapCallbackMethod» + OnEventQualification() Architecture

*Interface Requiring functional clusters*

[EventReporter](#page-118-0)

**tional Clusters**

**9.5.2.3 Required interfaces**

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

*Interface Purpose*

[Intrusion Detection System Manager:](#page-117-1)[:Context](#page-119-4)

[Intrusion Detection System Manager:](#page-117-1)[:Qualified](#page-120-1)

[Time Synchronization:](#page-78-1)[:SynchronizedTimeBase](#page-80-0)

[Intrusion Detection System Manager:](#page-117-1)[:](#page-119-5)

daemon-based

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

daemon-based

[DataProvider](#page-119-4)

[EventsReceiver](#page-120-1)

[Consumer](#page-80-0)

[TimestampProvider](#page-119-5)

[Communication Management](#page-68-2) [Diagnostic Management](#page-141-2)

**Table 9.21: Interfaces provided by Intrusion Detection System Manager to other Func-**

«aapFunctionalCluster» Intrusion Detection System Manager

> «aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use» «use» «use»

«aapFunctionalClust... Log and Trace

**Figure 9.71: Interfaces required by Intrusion Detection System Manager**

TCP/IP Stack Adaptive Intrusion Detection System Manager shall use this

interface to sign security events.

Used to notify about qualified events.

interface to log standardized messages.

interface to determine timestamps of security events.

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) Adaptive Intrusion Detection System Manager uses this

security events.

security events. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) Adaptive Intrusion Detection System Manager shall use this

**Table 9.22: Interfaces required by Intrusion Detection System Manager**

122 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Firewall](#page-122-1)

Architecture

AUTOSAR AP R24-11

«aapInternal» TCP/IP Stack

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalClust... Cryptography daemon-based

interface to propagate qualified security events via the IDS protocol.

This interface is used to let an application modify the context data for

This interface is used to let an application provide a timestamp for

Adaptive Intrusion Detection System Manager shall use this

Operating System

*Responsibilities:* The [Firewall](#page-122-1) is responsible for filtering network traffic based on firewall rules to protect the

«aapFunctionalCluster» Firewall

**Figure 9.72: Interfaces of Firewall**

*Operations:* SwitchFirewallState This method triggers a switch of the firewall state.

The [Firewall](#page-122-1) does not provide interfaces to other Functional Clusters.

123 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» FirewallStateSwitchInterface

Adaptive Application

«use» «aapRequiredPort»

daemon-based

<span id="page-122-2"></span>FirewallStateSwitchInterface

*Description:* Provides functionality to switch the firewall state.

+ SwitchFirewallState()

which is considered to be an implementation detail.

support the AUTOSAR intrusion detection system.

<span id="page-122-1"></span>system from malicious messages. To this end, the [Firewall](#page-122-1) parses the firewall rules from the Manifest and configures the underlying firewall engine accordingly. The firewall engine can be realized in different ways (e.g. on the level of the TCP/IP stack or even closer to the hardware),

Additionally, the [Firewall](#page-122-1) supports handling of different modes (e.g. driving, parking, diagnostic session) by enabling/disabling firewall rules based on the active mode. For blocked messages security events to the Adaptive Intrusion Detection System Manager will be reported to

<span id="page-122-0"></span>**9.5.3 Firewall**

*Name:* Firewall *Short Name:* fw *Category:* Security *Daemon-based:* Yes

**9.5.3.1 Defined interfaces**

*Name:* FirewallStateSwitchInterface

*Technology:* Port interface

*Usage:* Public API

**9.5.3.2 Provided interfaces**

*Generated:* No

*Meta-model interface type:* Architecture

«aapInternal» TCP/IP Stack

Operating System

The [Firewall](#page-122-1) uses this interface to report standardized security events.

«aapFunctionalCluster» Firewall

**Figure 9.73: Interfaces required by Firewall**

**Table 9.23: Interfaces required by Firewall**

«aapFunctionalCluster» Platform Health Management

**Figure 9.74: Functional Clusters in category Safety**

<span id="page-123-2"></span>5

124 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

TCP/IP Stack The [Firewall](#page-122-1) uses this interface to enable/disable firewall rules.

«use» «use»

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Intrusion Detection System Manager

**9.5.3.3 Required interfaces**

daemon-based

+ ReportEvent()

daemon-based

*Interface Purpose*

<span id="page-123-1"></span>**9.6.1 Platform Health Management**

*Name:* Platform Health Management

*Short Name:* phm *Category:* Safety *Daemon-based:* Yes

[Intrusion Detection System Manager:](#page-117-1)[:Event](#page-118-0)

[Reporter](#page-118-0)

<span id="page-123-0"></span>**9.6 Safety**

Architecture

4 *Responsibilities:* [Platform Health Management](#page-123-2) performs (aliveness, logical, and deadline) supervision of

The interfaces of [Platform Health Management](#page-123-2) are categorized into interfaces for supervision (see Section [9.6.1.1.1\)](#page-124-0), interfaces for performing recovery actions (see Section [9.6.1.1.2\)](#page-125-2), and interfaces for hardware watchdog handling (see Section

Processes that are supervised by [Platform Health Management](#page-123-2) shall report via the [SupervisedEntity](#page-125-1) interface when they have reached a certain checkpoint in their control flow (see Figure [9.75\)](#page-124-1). [Platform Health Management](#page-123-2) independently monitors that all checkpoints configured in the Manifest have been reached in time

> <span id="page-124-1"></span>«aapFunctionalCluster» Platform Health Management

**Figure 9.75: Interfaces for supervision**

125 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapProvidedPort»

Adaptive Application

and in the expected order (depending on the type of supervision).

daemon-based

+ ReportCheckpoint()

[Management](#page-123-2).

**9.6.1.1 Defined interfaces**

<span id="page-124-0"></span>**9.6.1.1.1 Interfaces for supervision**

[9.6.1.1.3\)](#page-126-0).

Processes in safety-critical setups and reports failures to [State Management](#page-51-1). [Platform](#page-123-2) [Health Management](#page-123-2) also controls the Watchdog that in turn supervises the [Platform Health](#page-123-2)

An Alive Supervision checks that a supervised entity is not running too frequently and not too rarely. A Deadline Supervision checks that steps in a supervised entity are executed within the configured minimum and maximum time. A Logical Supervision checks that the control flow during execution matches the designed control flow. All types of supervision can be used independently and are performed based on reporting of Checkpoints by the supervised entity. [State Management](#page-51-1) and [Execution Management](#page-46-3) are the fundamental Functional Clusters of the AUTOSAR Adaptive Platform and need to run and work properly in any case. Therefore, [Platform Health Management](#page-123-2) shall always supervise the corresponding

Processes for [State Management](#page-51-1) and [Execution Management](#page-46-3). Supervision failures in these Processes shall be recovered by a reset of the Machine because the normal way of error recovery (via [State Management](#page-51-1) and [Execution Management](#page-46-3)) is no longer reliable.

Architecture

*Name:* SupervisedEntity *Technology:* Port interface

<span id="page-125-7"></span><span id="page-125-1"></span>PhmSupervisedEntityInterface

covery action in case a supervision failed (see Figure [9.76\)](#page-125-3).

<span id="page-125-0"></span>PhmRecoveryActionInterface

the supervision and a callback to perform recovery.

*Description:* This interface provides functions to report checkpoints to [Platform Health Management](#page-123-2).

[Platform Health Management](#page-123-2) defines the [RecoveryAction](#page-125-0) API to trigger a re-

«aapFunctionalCluster» State Management

«aapPortInterface,aapAPI» Platform Health Management:: RecoveryAction

«aapProvidedPort»

daemon-based

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

«aapFunctionalCluster» Platform Health Management

«use»

**Figure 9.76: Interfaces for recovery**

*Description:* This interface provides functions to control triggering of recovery actions, to determine the status of

126 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-125-5"></span>Offer Enables potential invocations of the callback

<span id="page-125-4"></span>*RecoveryHandler* Callback to be invoked by [Platform Health](#page-123-2)

<span id="page-125-6"></span>StopOffer Disables potential invocations of the callback

[RecoveryHandler\(\)](#page-125-4).

[RecoveryHandler\(\)](#page-125-4).

[Management](#page-123-2) upon a supervision failure. The handler invocation needs to be enabled before using [Offer\(\)](#page-125-5).

<span id="page-125-3"></span>daemon-based

*Operations:* ReportCheckpoint Reports an occurrence of a checkpoint.

*Generated:* No

*Usage:* Public API

<span id="page-125-2"></span>**9.6.1.1.2 Interfaces for recovery**

*Name:* RecoveryAction *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:* Architecture

in configurable cycle time. Note: This time might differ from the cycle time of triggering the "real" hardware watchdog. If [Platform Health Management](#page-123-2) does

[WatchdogInterface](#page-126-1) shall initiate watchdog reaction.

not report aliveness in configured time,

«aapFunctionalClust... Time Synchronization daemon-based

> «use» «aapRequiredPort»

<span id="page-126-0"></span>**9.6.1.1.3 Interfaces for watchdog handling**

*Name:* WatchdogInterface *Technology:* Native interface *Usage:* Platform extension

**9.6.1.2 Provided interfaces**

daemon-based

«aapFunctionalClust... State Management daemon-based

> «use» «aapRequiredPort»

+ ReportCheckpoint()

*Operations:*

to interact with the hardware watchdog (see Figure [9.77\)](#page-126-2).

[Platform Health Management](#page-123-2) defines the [WatchdogInterface](#page-126-1) extension API

Watchdog

«aapFunctionalCluster» Platform Health Management

«use»

<span id="page-126-1"></span>**Figure 9.77: Interfaces for watchdog handling**

«aapFunctionalCluster» Platform Health Management

**Figure 9.78: Users of the SupervisedEntity interface**

127 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management daemon-based

<span id="page-126-3"></span>AliveNotification Called cyclically by [Platform Health Management](#page-123-2)

<span id="page-126-4"></span>FireWatchdogReaction Initiates an error reaction of the hardware watchdog.

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

«aapNativeInterface,aapPlatformExtension» Platform Health Management::WatchdogInterface

<span id="page-126-2"></span>daemon-based

*Description:* This interface provides functions to control the hardware watchdog.

«aapFunctionalClust... Execution Management daemon-based

> «use» «aapRequiredPort»

+ AliveNotification() + FireWatchdogReaction() Architecture

«aapPortInterface,aapAPI» RecoveryAction

«use»

«aapFunctionalCluster» State Management

«aapProvidedPort»

daemon-based

information about [SupervisedEntities](#page-125-1) from the Manifests.

[Platform Health Management](#page-123-2) uses this interface to control the

of its daemon process to [Execution Management](#page-46-3).

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

*Interface Requiring functional clusters*

[SupervisedEntity](#page-125-1)

**9.6.1.3 Required interfaces**

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterface» Logger

«aapFunctionalCluster» Log and Trace

*Interface Purpose*

[Platform Health Management:](#page-123-2)[:Watchdog](#page-126-1)

[Interface](#page-126-1)

**ters**

[Diagnostic Management](#page-141-2) [Execution Management](#page-46-3) [State Management](#page-51-1) [Time Synchronization](#page-78-1)

**Table 9.24: Interfaces provided by Platform Health Management to other Functional Clus-**

«aapFunctionalCluster» Platform Health Management

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

ManifestAccessor [Platform Health Management](#page-123-2) shall use this interface to read

[Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Platform Health Management](#page-123-2) shall use this interface to log

recovery.

[Execution Management:](#page-46-3)[:ExecutionClient](#page-47-1) [Platform Health Management](#page-123-2) uses this interface to report the state

standardized messages. [Platform Health Management:](#page-123-2)[:RecoveryAction](#page-125-0) [Platform Health Management](#page-123-2) uses this interface to trigger failure

> hardware watchdog. **Table 9.25: Interfaces required by Platform Health Management**

128 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**Figure 9.79: Interfaces required by Platform Health Management**

+ Create()

«use» «use»

daemon-based

[Update and Configuration Management](#page-128-2)

Architecture

Registry «aapFunctionalCluster»

<span id="page-128-2"></span>daemon-based

«aapFunctionalCluster» Vehicle Update and Configuration Management

**Figure 9.80: Functional Clusters in category Configuration**

*Responsibilities:* [Update and Configuration Management](#page-128-2) is responsible for updating, installing, removing and

The interfaces of [Update and Configuration Management](#page-128-2) are categorized into general interfaces (see Section [9.7.1.1.1\)](#page-129-0) and interfaces for the D-PDU API (see Sec-

129 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

keeping a record of the software on an AUTOSAR Adaptive Platform in a safe and secure way.

<span id="page-128-0"></span>**9.7 Configuration**

*Short Name:* ucm

*Daemon-based:* Yes

tion [9.7.1.1.2\)](#page-130-0).

*Category:* Configuration

**9.7.1.1 Defined interfaces**

Update and Configuration Management

<span id="page-128-1"></span>**9.7.1 Update and Configuration Management**

*Name:* Update and Configuration Management

daemon-based

Architecture

Adaptive Application

Diagnostic Application

«aapAPI,aapAraComServiceInterface» PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

**Figure 9.81: General Interfaces of Update and Configuration Management**

*Description:* This interface provides functionality for managing and transferring Software Packages to

Activate Activates the processed components.

5

130 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Cancel Aborts an ongoing processing of a Software Package.

Finish Finishes the processing for the current set of processed

Packages. GetHistory Retrieve all actions that have been performed by

<span id="page-129-2"></span>GetId Get the [Update and Configuration Management](#page-128-2) Instance Identifier.

Software Packages. It does a cleanup of all data of the processing including the sources of the Software

[Update and Configuration Management](#page-128-2).

DeleteTransfer Delete a transferred Software Package.

daemon-based

<span id="page-129-1"></span>[Update and Configuration Management](#page-128-2).

*Name:* PackageManagement *Technology:* ara::com service interface

*Usage:* Public API

*Operations:*

+ CurrentStatus

«use» «aapRequiredPort»

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId() + GetProgress() + GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + ProcessSwPackage() + RegisterSoftwarePackage() + RevertProcessedSwPackages()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

<span id="page-129-0"></span>**9.7.1.1.1 General**

Architecture

in the Package Management state machine.

Clusters on the Adaptive Platform. The returned list includes all Software Clusters that are to be added, updated or removed. The list of changes is extended in the course of processing Software Packages.

[ProcessSwPackage\(\)](#page-130-1)) of one or several Software

[Update and Configuration Management](#page-128-2).

[and Configuration Management](#page-128-2).

4

GetProgress Get the progress information of the currently active state

GetSwClusterChangeInfo Get a list of pending changes to the set of Software

GetSwClusterInfo Get a list of Software Clusters that are in state k Present. GetSwClusterManifestInfo Get general information of the Software Clusters

GetSwPackages Get the Software Packages that available in [Update](#page-128-2)

<span id="page-130-1"></span>ProcessSwPackage Process a previously transferred Software Package. RegisterSoftwarePackage Registers a package that could already be in Machine's

RevertProcessedSwPackages Revert the changes done by processing (by calling

TransferData Block-wise transfer of a Software Package to

TransferStart Start the transfer of a Software Package.

*Fields:* CurrentStatus The current status of [Update and Configuration](#page-128-2)

«aapFunctionalCluster» Update and Configuration Management

«aapAPI,aapNativeInterface» D-PDU API

«use»

Adaptive Application

Flashing Adapter

D-PDU API

**Figure 9.82: D-PDU-API Interfaces**

131 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

<span id="page-130-0"></span>**9.7.1.1.2 D-PDU API**

Packages. Rollback Rollback the system to the state before the packages were processed.

TransferExit Finish the transfer of a Software Package to [Update](#page-128-2)

[Management](#page-128-2).

present in the platform.

[and Configuration Management](#page-128-2).

file system or to be downloaded.

Architecture

*Description:* This interface represents the Diagnostic Protocol Data Unit Application Programming Interface as specified in ISO 22900-2 . This interface is not detailed in this document.

> «aapFunctionalCluster» Vehicle Update and Configuration Management

«aapAPI,aapAraComServiceInterface» Update and Configuration Management:: PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

daemon-based

+ CurrentStatus

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId() + GetProgress() + GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + ProcessSwPackage() + RegisterSoftwarePackage() + RevertProcessedSwPackages()

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

**Figure 9.83: Users of the Update and Configuration Management interfaces**

**Table 9.26: Interfaces provided by Update and Configuration Management to other Func-**

Figures [9.84,](#page-132-0) [9.85,](#page-132-1) and [9.86](#page-133-2) show the interfaces that are required by [Update and](#page-128-2)

132 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

[PackageManagement](#page-129-1) [Vehicle Update and Configuration Management](#page-133-1)

*Interface Requiring functional clusters*

**tional Clusters**

**9.7.1.3 Required interfaces**

[Configuration Management](#page-128-2).

+ Rollback() + TransferData() + TransferExit() + TransferStart()

*Name:* D-PDU API *Technology:* Native interface *Usage:* Public API

**9.7.1.2 Provided interfaces**

Architecture

«aapFunctionalCluster» Update and Configuration Management

> + DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

**Figure 9.84: Interfaces required by Update and Configuration Management (part 1)**

«aapFunctionalCluster» Update and Configuration Management

«use» «use»

+ Create()

daemon-based

**Figure 9.85: Interfaces required by Update and Configuration Management (part 2)**

133 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

daemon-based

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

daemon-based

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> <span id="page-132-0"></span>«aapFunctionalCluster» Time Synchronization

> > «aapAPI,aapNativeInterface» Logger

<span id="page-132-1"></span>«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

daemon-based

Architecture

AUTOSAR AP R24-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Cryptography daemon-based

read information about its configuration from the Manifests.

[Update and Configuration Management](#page-128-2).

Adaptive Platform during an update.

[and Configuration Management](#page-128-2) to report their execution state to

[Update and Configuration Management](#page-128-2) shall use this interface to

«aapFunctionalCluster» State Management

«aapProvidedPort»

[Persistency:](#page-85-2)[:FileStorage](#page-86-0) Used to store files of received software packages.

<span id="page-133-0"></span>**9.7.2 Vehicle Update and Configuration Management**

*Name:* Vehicle Update and Configuration Management

«aapAraComServiceInterface,aapIn... UpdateRequest «aapAccessControlled, aapServiceF...

«use»

«aapFunctionalCluster» Update and Configuration Management

«aapRequiredPort» «use»

**Figure 9.86: Interfaces required by Update and Configuration Management (part 3)**

ManifestAccessor [Update and Configuration Management](#page-128-2) shall use this interface to

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) This interface may be used e.g., to verify the integrity and authenticity of Software Packages. [Execution Management:](#page-46-3)[:ExecutionClient](#page-47-1) This interface shall be used by the daemon process(es) inside [Update](#page-128-2)

[Persistency:](#page-85-2)[:KeyValueStorage](#page-88-0) Used to store the internal state of [Update and Configuration](#page-128-2) [Management](#page-128-2). [Platform Health Management:](#page-123-2)[:SupervisedEntity](#page-125-1) This interface should be used to supervise the daemon process(es) of

[State Management:](#page-51-1)[:UpdateRequest](#page-55-4) This interface is used to interact with [State Management](#page-51-1) of the

get latest timestamp. **Table 9.27: Interfaces required by Update and Configuration Management**

<span id="page-133-1"></span>5

134 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Execution Management](#page-46-3). [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Update and Configuration Management](#page-128-2) shall use this interface to log standardized messages.

«aapAccessControlled, aapService...

+ ResetMachineNotifier

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

<span id="page-133-2"></span>daemon-based

*Interface Purpose*

[Time Synchronization:](#page-78-1)[:SynchronizedTimeBase](#page-80-0)

*Short Name:* vucm *Category:* Configuration

*Daemon-based:* Yes

[Consumer](#page-80-0)

«aapAPI,aapNativeInterf... CryptoStack

Architecture

«aapAPI,aapAraComServiceInterface» VehicleStateManager «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMet...

«aapProvidedPort»

+ CampaignState + VehicleConditionCollection

+ PublishSafetyState() + VehicleCheck()

[Vehicle Update and Configuration](#page-133-1)

4 *Responsibilities:* [Vehicle Update and Configuration Management](#page-133-1) is responsible for updating, installing,

software and its configuration flexibly through over-the-air updates (OTA).

«aapAPI,aapAraComServiceInterface» VehicleDriverApplicationInterface «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

Adaptive Application

OTA Client Vehicle Driver Interface Vehicle State Manager

«aapAccessControlled, aapServiceMeth...

«aapFunctionalCluster»

**Figure 9.87: Interfaces of Vehicle Update and Configuration Management**

*Description:* This interface provides functionality for managing and transferring Vehicle Packages and

AllowCampaign Allows a new campaign to start.

5

135 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Software Packages to [Vehicle Update and Configuration Management](#page-133-1).

CancelCampaign Aborts an ongoing campaign processing of a Vehicle Package. DeleteTransfer Delete a transferred Software Package or Vehicle Package.

[Management](#page-133-1).

GetCampaignHistory Retrieve all actions that have been performed by

+ ApprovalRequired + CampaignState + VehicleConditionCollection

+ AllowCampaign() + Approve() + CancelCampaign() + GetCampaignHistory() + GetSwClusterInfo() + GetSwPackageDescription() + GetVehiclePackageDescription() + ReportUnsupportedSafetyConditions()

Vehicle Update and Configuration Management daemon-based

«aapProvidedPort» «aapProvidedPort»

**9.7.2.1 Defined interfaces**

+ RequestedPackage + TransferState + VehicleConditionCollection

+ AllowCampaign() + CancelCampaign() + DeleteTransfer() + GetCampaignHistory() + GetSwClusterInfo() + GetSwPackages() + GetVehicleUCMInfo() + SwPackageInventory() + TransferData() + TransferExit() + TransferStart() + TransferVehiclePackage()

«aapAPI,aapAraComServiceInterface» VehiclePackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

*Name:* VehiclePackageManagement *Technology:* ara::com service interface

*Usage:* Public API

*Operations:*

removing and keeping a record of the software installed in an entire vehicle in a safe and secure way. Hereby, [Vehicle Update and Configuration Management](#page-133-1) enables to update the

Architecture

campaign handled by [Vehicle Update and](#page-133-1)

[Management](#page-133-1) version and a list of [Update and](#page-128-2) [Configuration Management](#page-128-2) identifiers and

Vehicle Package to [Vehicle Update and](#page-133-1)

Vehicle Package to [Vehicle Update and](#page-133-1)

[Update and Configuration Management](#page-133-1).

[Update and Configuration Management](#page-133-1).

[Update and Configuration Management](#page-133-1).

[Management](#page-133-1) of the driver's notification resolution.

Packages that are part of current campaign handled by

communication with driver according to UN ECE 156.

[Management](#page-133-1) on all unsupported safety conditions.

[Vehicle Update and Configuration](#page-133-1)

[Vehicle Update and Configuration](#page-133-1)

present in the Adaptive Platform.

[Configuration Management](#page-133-1).

[Configuration Management](#page-133-1).

[Configuration Management](#page-133-1).

4

GetSwClusterInfo Get a list of SoftwareClusters that are in state k Present. GetSwPackages Get the Software Packages that are part of current

GetVehicleUCMInfo Get [Vehicle Update and Configuration](#page-133-1)

TransferExit Finish the transfer of a Software Package or

TransferStart Start the transfer of a Software Package to [Vehicle](#page-133-1)

TransferVehiclePackage Start the transfer of a Vehicle Package to [Vehicle](#page-133-1)

TransferState The current status of a campaign from an OTA Client perspective.

VehicleConditionCollection A set of safety conditions along with their corresponding states.

Approve Inform [Vehicle Update and Configuration](#page-133-1)

CancelCampaign Aborts an ongoing campaign processing of a Vehicle Package. GetCampaignHistory Retrieve all actions that have been performed by

[Management](#page-133-1). GetSwClusterInfo Get general information of the Software Clusters

[Management](#page-133-1).

GetSwPackageDescription Get the general information of the Software

GetVehiclePackageDescription Get the Vehicle Package metadata relevant for

5

136 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ReportUnsupportedSafetyConditions Inform [Vehicle Update and Configuration](#page-133-1)

*Description:* This interface provides functionality to interact with the vehicle driver, for example to approve

AllowCampaign Allow a new campaign to start.

RequestedPackage Software Package to be transferred to [Vehicle](#page-133-1)

*Fields:*

*Operations:*

*Name:* VehicleDriverApplicationInterface *Technology:* ara::com service interface

updates.

*Usage:* Public API

versions. SwPackageInventory Performs an inventory of all Software Packages. TransferData Block-wise transfer of a Software Package or

Architecture

driver is required at current state based on the Vehicle

Application when safety state is changed.

Application to inform [Vehicle Update and](#page-133-1) [Configuration Management](#page-133-1) of the vehicle check

4

*Fields:*

*Operations:*

chine.

*Name:* VehicleStateManager *Technology:* ara::com service interface

vehicle.

*Usage:* Public API

**9.7.2.2 Provided interfaces**

**9.7.2.3 Required interfaces**

faces to other Functional Clusters.

CampaignState The status of the current campaign.

*Description:* This interface provides functionality for a Vehicle State Manager Adaptive Application to inform

[Vehicle Update and Configuration Management](#page-133-1) does not provide any inter-

Figures [9.88](#page-137-0) and [9.89](#page-137-1) show the interfaces that are required by [Vehicle Update](#page-133-1) [and Configuration Management](#page-133-1) from Functional Clusters on the local Ma-

137 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Fields:* CampaignState The status of the current campaign.

ApprovalRequired Flag to inform an Adaptive Application if approval from a

VehicleConditionCollection A set of safety conditions along with their corresponding states.

[Vehicle Update and Configuration Management](#page-133-1) about the safety state and policy of the

PublishSafetyState Called by the Vehicle State Manager Adaptive

VehicleCheck Called by the Vehicle State Manager Adaptive

resolution.

VehicleConditionCollection A set of safety conditions along with their corresponding computed states.

Package Manifest.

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

<span id="page-137-1"></span>«aapFunctionalCluster» Log and Trace

the same service for third-party systems.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

daemon-based

+ GetRateDeviation()

daemon-based

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

<span id="page-137-0"></span>daemon-based

**1)**

**2)**

+ RecoverFile() + ResetFile()

**Figure 9.88: Interfaces required by Vehicle Update and Configuration Management (part**

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use»

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

**Figure 9.89: Interfaces required by Vehicle Update and Configuration Management (part**

Figure [9.90](#page-138-0) shows the interfaces that are required by [Vehicle Update and Con](#page-133-1)[figuration Management](#page-133-1) from [Update and Configuration Management](#page-128-2) instances on the local and remote Machine(s) or Flashing Adapters that provide

138 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+ Create()

daemon-based

Architecture

AUTOSAR AP R24-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapAPI,aapNativeInterface» CryptoStack

«aapFunctionalCluster» Cryptography

daemon-based

«use» «aapRequiredPort»

«aapFunctionalCluster»

«use» «aapRequiredPort»

«aapAPI,aapAraComServiceInterface» PackageManagement

Adaptive Application «aapFunctionalCluster»

<span id="page-138-0"></span>**Figure 9.90: Interfaces required by Vehicle Update and Configuration Management (part**

ManifestAccessor [Vehicle Update and Configuration Management](#page-133-1) shall use this

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) This interface may be used e.g., to verify the integrity and authenticity of Vehicle Packages. [Execution Management:](#page-46-3)[:ExecutionClient](#page-47-1) This interface shall be used by the daemon process(es) inside [Vehicle](#page-133-1)

[Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Vehicle Update and Configuration Management](#page-133-1) shall use this

[Persistency:](#page-85-2)[:FileStorage](#page-86-0) Used to store files of received vehicle packages.

[Persistency:](#page-85-2)[:KeyValueStorage](#page-88-0) Used to store the internal state of [Vehicle Update and](#page-133-1)

state to [Execution Management](#page-46-3).

[Configuration Management](#page-133-1).

interface to get latest timestamp.

a Software Package. **Table 9.28: Interfaces required by Vehicle Update and Configuration Management**

139 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

interface to log standardized messages.

«aapProvidedPort» «aapProvidedPort»

Update and Configuration Management

interface to read information about its configuration from the Manifests.

[Update and Configuration Management](#page-133-1) to report their execution

[Vehicle Update and Configuration Management](#page-133-1) shall use this

This interface is used to control different [Update and Configuration](#page-128-2) [Management](#page-128-2) instances and e.g., applications implementing the same interface located within the vehicle that act as an adapter to install software packages on third-party systems. [Vehicle Update and](#page-133-1) [Configuration Management](#page-133-1) is able to differentiate between the service instances by matching the result of [GetId](#page-129-2) with an ID provided in

daemon-based

Vehicle Update and Configuration Management daemon-based

«aapAccessControlled, aapServiceField»

«aapAccessControlled, aapServiceMethod»

+ CurrentStatus

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId() + GetProgress() + GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + ProcessSwPackage() + RegisterSoftwarePackage() + RevertProcessedSwPackages()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

*Interface Purpose*

[Time Synchronization:](#page-78-1)[:SynchronizedTimeBase](#page-80-0)

[Update and Configuration Management:](#page-128-2)[:](#page-129-1)

**3)**

[Consumer](#page-80-0)

[PackageManagement](#page-129-1)

Flashing Adapter

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «aapFunctionalClust... Log and Trace

«use»

«aapFunctionalClust... Platform Health Management daemon-based

«use» «use»

<span id="page-139-0"></span>**9.7.3 Registry**

*Name:* Registry *Short Name:* n/a

*Daemon-based:* No

*Category:* Configuration

**9.7.3.1 Defined interfaces**

«aapFunctionalClust... Cryptography daemon-based

«aapFunctionalClust... Communication Management daemon-based

«use»

Registry

*Name:* ManifestAccessor *Technology:* Native interface *Usage:* Internal

*Responsibilities:* Registry is an internal component of the AUTOSAR Adaptive Platform that provides access

«aapInternal,aapNativeInterface» ManifestAccessor

**Figure 9.91: Interfaces of Registry**

*Description:* This interface provides functionality to read information that was modeled in the Manifest(s). This

140 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use» «use» «use»

«aapFunctionalClust... Persistency

«use»

«aapFunctionalClust... Diagnostic Management daemon-based

«use» «use»

<span id="page-139-1"></span>interface is not detailed in this document.

«aapFunctionalClust... Time Synchronization daemon-based

be used by [Adaptive Application](#page-22-5)s.

«aapFunctionalClust... Network Management

information stored in the Manifest. It is not a standardized Functional Cluster intended to

«aapFunctionalClust... Execution Management daemon-based

«aapFunctionalClust... Vehicle Update and Configuration Management daemon-based

«use»

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalClust... Execution Management daemon-based

«use»

«aapFunctionalCluster» Vehicle Update and Configuration Management daemon-based

**9.7.3.2 Provided interfaces**

«aapFunctionalClust... Network Management

«use» «use»

*Interface Requiring functional clusters*

«aapFunctionalClust... Communication Management daemon-based

Registry

[ManifestAccessor](#page-139-1)

«aapFunctionalClust... Cryptography daemon-based

> «aapInternal,aapNativeInterface» ManifestAccessor

**Figure 9.92: Users of the Registry interfaces**

[Communication Management](#page-68-2)

[Platform Health Management](#page-123-2)

[Update and Configuration Management](#page-128-2)

[Vehicle Update and Configuration Management](#page-133-1)

[Diagnostic Management](#page-141-2) [Execution Management](#page-46-3)

«aapFunctionalClust... Persistency

[Cryptography](#page-93-1)

[Log and Trace](#page-58-1) [Network Management](#page-75-1)

[Persistency](#page-85-2)

[Raw Data Stream](#page-71-1) [Time Synchronization](#page-78-1)

**Table 9.29: Interfaces provided by Registry to other Functional Clusters**

141 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use»

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... Time Synchronization daemon-based

«use» «use»

«use» «use» «use» «use»

Architecture

AUTOSAR AP R24-11

«aapFunctionalClust... Log and Trace

«use»

«aapFunctionalClust... Platform Health Management daemon-based

Registry

«aapInternal» Non-volatile Storage

«use»

Operating System

**Figure 9.93: Interfaces required by Registry**

**Table 9.30: Interfaces required by Registry**

«aapFunctionalCluster» Diagnostic Management

**Figure 9.94: Functional Clusters in category Diagnostics**

*Responsibilities:* [Diagnostic Management](#page-141-2) is responsible for handling diagnostic events produced by the

based on the ISO 14229-1 (UDS) and ISO 13400-2 (DoIP)).

142 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

individual Processes running in an AUTOSAR Runtime for Adaptive Applications. [Diagnostic](#page-141-2) [Management](#page-141-2) stores such events and the associated data persistently according to rendition policies. [Diagnostic Management](#page-141-2) also provides access to diagnostic data for external Diagnostic Clients via standardized network protocols (ISO 14229-5 (UDSonIP) which is

<span id="page-141-2"></span>daemon-based

Non-volatile Storage Registry uses this interface to read the information from the Manifest(s).

**9.7.3.3 Required interfaces**

*Interface Purpose*

<span id="page-141-0"></span>**9.8 Diagnostics**

*Short Name:* diag *Category:* Diagnostics *Daemon-based:* Yes

<span id="page-141-1"></span>**9.8.1 Diagnostic Management**

*Name:* Diagnostic Management

Architecture

**9.8.1.1 Defined interfaces**

*Name:* Conversation *Technology:* Native interface *Usage:* Public API

*Operations:*

**9.8.1.1.1 Common interfaces**

«aapFunctionalCluster» Diagnostic Management

**Figure 9.95: Common interfaces of Diagnostic Management (1 of 2)**

GetAllConversations Get all possible conversations.

GetCurrentActiveConversations Get all currently active conversations.

GetActivityStatus Represents the status of an active conversation.

GetConversation Get one conversation based on given meta information. GetConversationIdentifier Getter for the current identification properties of the

GetDiagnosticSecurityLevel Represents the current active diagnostic Security

GetDiagnosticSecurityLevelShortName Converts the given diagnostic SecurityLevel into the ShortName. GetDiagnosticSession Represents the current active diagnostic session of an active conversation.

GetDiagnosticSessionShortName Converts the given diagnostic session into the Short Name. ResetToDefaultSession Method to reset the current session to the default session. SetActivityNotifier Register a notifier function which is called if the activity is changed. SetDiagnosticSessionNotifier Register a notifier function which is called if the Session is changed.

SetSecurityLevelNotifier Register a notifier function which is called if the

143 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

**Figure 9.96: Common interfaces of Diagnostic Management (2 of 2)**

*Operations:* IsCanceled Returns true in if the diagnostic service execution is

5

144 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

**Figure 9.97: Interfaces for request handling**

SetCondition Set the current condition.

5

145 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

«aapFunctionalCluster»

**Figure 9.98: Interfaces for generic request handling**

*Description:* This interface provides functionality to report qualified and unqualified test results and to control

5

146 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Operations:* Offer Enable forwarding of request messages from

«use» «aapRequiredPort»

«aapPortInterface,aap... GenericDataIdentifier

+ Offer() + Read() + StopOffer() + Write()

Adaptive Application

SetNotifier Registers a notifier function which is called if the

SetNotifier Register a notifier function which is called if the indicator is updated.

OperationCycle is changed.

«aapPortInterface,aap... GenericUDSService + HandleMessage() + Offer() + StopOffer()

> «use» «aapRequiredPort»

[Diagnostic Management](#page-141-2).

DiagnosticOperationCycleInterface

*Description:* This interface provides functionality for handling of operation cycles.

DiagnosticIndicatorInterface

*Description:* This interface provides functionality for handling indicators. *Operations:* GetIndicator Get current Indicator.

Diagnostic Management daemon-based

DiagnosticMonitorInterface

debouncing options.

«aapPortInterface,aapAPI» Event + GetDebouncingStatus() + GetDTCNumber() + GetEventStatus() + GetFaultDetectionCounter() + GetLatchedWIRStatus() + GetTestComplete() + SetEventStatusChangedNotifier() + SetLatchedWIRStatus()

«use» «aapRequiredPort»

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Usage:* Public API

*Name:* Indicator *Technology:* Port interface

*Usage:* Public API

*Generated:* No

«aapPortInterface,a... Monitor

«use» «aapRequiredPort»

+ ReportMonitorAction() + StopOffer()

*Name:* Monitor *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

+ Offer()

Architecture

AUTOSAR AP R24-11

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

[Diagnostic Management](#page-141-2).

StopOffer Disable forwarding of request messages from

GetDTCNumber Returns the DTC-ID related to this event instance.

GetFaultDetectionCounter Returns the current value of Fault Detection Counter of this event.

SetEventStatusChangedNotifier Register a notifier function which is called if a diagnostic event is changed.

GetEventStatus Returns the current diagnostic event status.

GetLatchedWIRStatus Returns the current warning indicator status. GetTestComplete Get the status if the event has matured to test

GetDebouncingStatus Get the current debouncing status.

<span id="page-146-0"></span>SetLatchedWIRStatus Set the warning indicator status.

*Description:* Generic interface to handle ReadDataByIdentifier and WriteDataByIdentifier requests.

5

147 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Read Called for a ReadDataByIdentifier request for this

<span id="page-146-1"></span>Write Called for a WriteDataByIdentifier request for this

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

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

<span id="page-147-1"></span>StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with SubFunction

Start Called for RoutineControl with SubFunction

StopOffer Disable forwarding of request messages from

«aapFunctionalCluster»

<span id="page-147-0"></span>**Figure 9.99: Generated interfaces for request handling**

*Description:* Generated interface to handle ReadDataByIdentifier and WriteDataByIdentifier

5

148 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

+ Offer() + Read() + StopOffer()

RoutineIdentifier.

RequestResults request for this Diagnostic

Start request for this DiagnosticRoutine

«aapPortInterface,aapAPI» DataElement

> «use» «aapRequiredPort»

request for this DiagnosticRoutineIdentifier.

Architecture

4

<span id="page-148-0"></span>DiagnosticDataElementInterface

*Description:* Generated interface to handle read requests for DataElements.

<span id="page-148-1"></span>DiagnosticRoutineInterface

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

149 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Identifier. Stop Called for RoutineControl with SubFunction Stop

Read Called for reading a DataElement.

Read Called for a ReadDataByIdentifier request for this

Write Called for a WriteDataByIdentifier request for this

[Diagnostic Management](#page-141-2).

Diagnostic Management.

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

RoutineIdentifier.

RequestResults request for this Diagnostic

Start request for this DiagnosticRoutine

request for this DiagnosticRoutineIdentifier.

DiagnosticDataIdentifier.

DiagnosticDataIdentifier.

Architecture

«aapAPI,aapPortInterface» TransmitCertificate

> «use» «aapProvidedPort»

+ Offer() + Process() + StopOffer()

**9.8.1.1.3 Interfaces for security**

«aapPortInterface,aapAPI» SecurityAccess + CompareKey() + GetSeed() + Offer() + StopOffer()

> «use» «aapRequiredPort»

daemon-based

*Name:* SecurityAccess *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Name:* ServiceValidation *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

«aapFunctionalCluster» Diagnostic Management

**Figure 9.100: Interfaces for security**

GetSeed Called for any request message.

+ Offer() + StopOffer()

Adaptive Application

«aapAPI,aapPortInterface» Authentication

+ VerifyCertificateBidirectional() + VerifyCertificateUnidirectional() + VerifyOwnership()

> «use» «aapProvidedPort»

CompareKey This method is called, when a diagnostic request has

Confirmation This method is called, when a diagnostic request has

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Validate Called for any request message.

150 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Offer Enable forwarding of request messages from

<span id="page-149-1"></span>StopOffer Disable forwarding of request messages from

been finished, to notify about the outcome.

been finished, to notify about the outcome.

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

«aapPortInterface,aapAPI» ServiceValidation + Confirmation() + Offer() + StopOffer() + Validate()

> «use» «aapRequiredPort»

<span id="page-149-0"></span>DiagnosticSecurityLevelInterface

*Description:* This interface provides functionality for handling SecurityAccess requests.

DiagnosticServiceValidationInterface

*Description:* This interface provides functionality for handling ServiceValidation requests.

Architecture

*Name:* Authentication *Technology:* Port interface

*Usage:* Public API

*Name:* TransmitCertificate *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

<span id="page-150-2"></span>DiagnosticAuthenticationInterface

<span id="page-150-3"></span>DiagnosticTransmitCertificateInterface

*Description:* Interface to handle subfunction TransmitCertificate of UDS service Authentication.

151 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Offer Enable forwarding of request messages from

Process Process a certificate sent by a diagnostic tester.

StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

<span id="page-150-1"></span>VerifyCertificateBidirectional This function accepts the certificate and challenge

<span id="page-150-0"></span>VerifyCertificateUnidirectional This function accepts the certificate received from the

VerifyOwnership This function accepts the Proof Of Ownership received

certificate received in the

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

received from the tester, verifies the certificate, and creates a challenge, ephemeral Public Key and Proof Of Ownership that must be returned to the tester. The function also returns the server certificate that will be used by the tester to verify the Proof Of Ownership.

tester, verifies it, and creates a challenge and

[VerifyCertificateUnidirectional](#page-150-0) / [VerifyCertificateBidirectional](#page-150-1) against the

server challenge created in the last call to [VerifyCertificateUnidirectional](#page-150-0) / [VerifyCertificateBidirectional](#page-150-1).

ephemeral public key that must be returned to the tester.

from the tester and verifies it with the Public Key of the

*Description:* Interface to handle Authentication requests.

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

**9.8.1.1.4 Interfaces for Upload and Download**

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

<span id="page-151-1"></span>**Figure 9.101: Interfaces for Upload and Download**

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

UploadData Called for TransferData following a previous

DownloadData Called for TransferData following a previous

Offer Enable forwarding of request messages from

RequestDownload Called for RequestDownload. 5

152 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

RequestUpload Called for RequestUpload.

RequestUploadExit Called for RequestTransferExit.

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

RequestUpload.

RequestDownload.

[Diagnostic Management](#page-141-2).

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

<span id="page-151-0"></span>DiagnosticDownloadInterface

«aapProvidedPort»

Architecture

4 RequestDownloadExit Called for RequestTransferExit.

**9.8.1.1.5 Interfaces for Managing Multiple Conditions, Events, and Monitors**

Adaptive Application

«use» «aapRequiredPort»

«aapFunctionalCluster» Diagnostic Management

**Figure 9.102: Interfaces for Managing Multiple Conditions, Events, and Monitors**

DiagnosticMultipleConditionInterface

DiagnosticMultipleEventInterface

*Operations:* GetCondition Get condition state of the requested condition.

*Description:* Interface to implement operations on diagnostic Events with the multiple event interfaces.

5

153 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

[Diagnostic Management](#page-141-2).

«aapAPI,aapPortInterface» MultipleMonitor

«use» «aapRequiredPort»

+ ConfigureMonitor() + Offer()

+ ReportMonitorAction() + StopOffer()

Architecture

event is changed. A consecutive call of this method will

Any overloaded ConfigureMonitor shall be only called once per monitor. The monitor can only be used after

for error monitoring paths. Calls with invalid monitor

[Diagnostic Management](#page-141-2) to this handler.

[Diagnostic Management](#page-141-2) to this handler.

overwrite the previous registered notifier.

4

DiagnosticMultipleMonitorInterface

**9.8.1.1.6 Interfaces for UDS Transportlayer API**

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolHandler

daemon-based

+ GetHandlerID() + GetPeriodicHandler() + Initialize() + NotifyReestablishment()

+ Start() + Stop() + Transmit()

*Description:* Interface to implement monitor operations on the multiple monitor interfaces.

*Name:* MultipleMonitor *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

GetFaultDetectionCounter Returns the current value of Fault Detection Counter of the selected event. SetEventStatusChangedNotifier Register a notifier function which is called if a diagnostic

ConfigureMonitor Configures a monitor with counter-based debouncing.

ReportMonitorAction Function to report the status information being relevant

Offer Enable forwarding request messages from

StopOffer Disable forwarding request messages from

«aapFunctionalCluster» Diagnostic Management

«use» «use»

**Figure 9.103: Interfaces for the UDS Transportlayer API (1 of 2)**

154 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

UDS Transportlayer Extension

this initialization step.

Handle are ignored.

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolMgr

+ ChannelReestablished() + HandleMessage() + HandlerStopped() + IndicateMessage() + NotifyMessageFailure() + PeriodicTransmitConfirmation() + TransmitConfirmation()

Architecture

which was given to the implementation during

has been reestablished since the last (Re)Start from the [UdsTransportProtocolHandler](#page-154-0) to which this

this is only a request type) from transport layer to

closed down network connections, freed resources,

[IndicateMessage\(\)](#page-154-1) has failure and will not lead to a

called by core [Diagnostic Management](#page-141-2) at the

*Name:* UdsTransportProtocolHandler

*Name:* UdsTransportProtocolMgr

*Technology:* Native interface *Usage:* Platform extension

*Description:* This interface provides functionality for general Transport Protocol handling.

*Description:* This interface provides functionality to manage messages and their handling.

Initialize Initializes the handler.

<span id="page-154-0"></span>GetHandlerID Return the UdsTransportProtocolHandlerID,

GetPeriodicHandler Returns the corresponding periodic Transport Protocol handler.

NotifyReestablishment Notify the [Diagnostic Management](#page-141-2) core if the given

Start Start processing the implemented UDS Transport Protocol.

<span id="page-154-4"></span><span id="page-154-3"></span>Transmit Transmit a UDS message via the underlying UDS

ChannelReestablished Notification call from the given transport channel, that it

<span id="page-154-2"></span>channel belongs. HandleMessage Hands over a valid received UDS message (currently

session layer. HandlerStopped Notification from handler, that it has stopped now (e.g.

final [HandleMessage\(\)](#page-154-2) call.

handler via [Transmit\(\)](#page-154-3)

etc...)

NotifyMessageFailure Indicates, that the message indicated via

PeriodicTransmitConfirmation Confirmation of sent messages and number.

TransmitConfirmation Notification about the outcome of a transmit request

<span id="page-154-1"></span>IndicateMessage Indicates a message start.

155 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Stop Indicate that this instance should terminate.

construction (ctor call).

channel has been re-established.

Transport Protocol channel.

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

*Operations:*

Architecture

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolPeriodicHandler

+ GetMaxPayloadLength() + GetNumberOfPeriodicMessages() + PeriodicTransmit()

«aapFunctionalCluster» Diagnostic Management

«use» «use»

<span id="page-155-0"></span>**Figure 9.104: Interfaces for the UDS Transportlayer API (2 of 2)**

*Description:* Represents an UDS message exchanged between [Diagnostic Management](#page-141-2)'s generic core (Uds

*Description:* This interface provides functionality for Transport Protocol handling of periodic messages.

156 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

on diagnostic request reception path or diagnostic response transmission path.

TransportProtocolMgr) and a specific implementation of UdsTransportProtocolHandler

AddMetaInfo Called by the transport plugin to add channel specific meta-info. GetPayload Get the UDS message data starting with the SID (A\_ Data as per ISO).

GetSa Get the source address of the UDS message. GetTa Get the target address of the UDS message.

<span id="page-155-1"></span>GetTaType Get the target address type (phys/func) of the UDS message.

GetMaxPayloadLength Reports the maximum payload length supported for a

GetNumberOfPeriodicMessages Reports the Transport Protocol implementation and

PeriodicTransmit Sends all the messages in the list in the given order.

single periodic transmission on the channel.

connection specific number of periodic messages.

UDS Transportlayer Extension

daemon-based

*Name:* UdsTransportProtocolPeriodicHandler

*Technology:* Native interface *Usage:* Platform extension

*Name:* UdsMessage *Technology:* Native interface *Usage:* Platform extension

*Operations:*

*Operations:*

+ AddMetaInfo() + GetPayload() + GetSa() + GetTa() + GetTaType()

«aapNativeInterface,aapPlatformExtensi... UdsMessage

Architecture

«aapPortInterface,aapPlatformExtension» DoIPActivationLine

> «use» «aapRequiredPort»

+ GetActivationLineState() + GetNetworkInterfaceId()

+ UpdateActivationLineState()

GetGidStatus Called to get the current GID state for the DoIP protocol.

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

Offer Enable forwarding of request messages from

StopOffer Disables forwarding of request messages from

GetActivationLineState Get the current activation line state.

UpdateActivationLineState Update current activation line state.

157 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetNetworkInterfaceId Get the network interface Id for which this instance is responsible.

Offer Enable provision of the activation line state to

StopOffer Disable provision of the activation line state to

+ Offer() + StopOffer()

**9.8.1.1.7 Interfaces for DoIP API**

daemon-based

*Name:* DoIPGroupIdentification

*Technology:* Port interface

*Usage:* Platform extension

*Name:* DoIPActivationLine *Technology:* Port interface

*Usage:* Platform extension

*Generated:* No

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

+ GetGidStatus() + Offer() + StopOffer()

«aapPortInterface,aapPlatformExtension» DoIPGroupIdentification

> «use» «aapRequiredPort»

> > «aapFunctionalCluster» Diagnostic Management

<span id="page-156-1"></span>**Figure 9.105: Interfaces for the DoIP API (1 of 2)**

DiagnosticDoIPGroupIdentificationInterface

*Description:* This interface provides functionality to get the GID state of the DoIP protocol.

<span id="page-156-0"></span>DiagnosticDoIPActivationLineInterface

*Description:* This interface provides functionality to control the DoIP activation line.

DoIP Extension

Architecture

«aapPortInterface,aapPlatformExtension» DoIPTriggerVehicleAnnouncement + GetDoIPTriggerVehicleAnnouncement() + TriggerVehicleAnnouncement()

> «use» «aapProvidedPort»

«aapFunctionalCluster» Diagnostic Management

<span id="page-157-1"></span>**Figure 9.106: Interfaces for the DoIP API (2 of 2)**

GetDoIPPowerMode Called to get the current Power Mode for the DoIP protocol. Offer Enable forwarding of request messages from

<span id="page-157-0"></span>StopOffer Disable forwarding of request messages from

GetDoIPTriggerVehicleAnnouncement Get the [DoIPTriggerVehicleAnnouncement](#page-157-0) interface.

TriggerVehicleAnnouncement Send out vehicle announcements on the given network interface Id.

DiagnosticDoIPTriggerVehicleAnnouncementInterface

[Diagnostic Management](#page-141-2) does not provide any interfaces to other Functional Clus-

158 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Description:* This interface provides functionality to trigger a vehicle announcement via DoIP.

[Diagnostic Management](#page-141-2).

[Diagnostic Management](#page-141-2).

DoIP Extension

daemon-based

*Name:* DoIPPowerMode *Technology:* Port interface

*Usage:* Platform extension

*Technology:* Port interface

*Usage:* Platform extension

**9.8.1.2 Provided interfaces**

*Generated:* No

*Name:* DoIPTriggerVehicleAnnouncement

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

ters.

+ Offer() + StopOffer()

«aapPortInterface,aapPlatformExtension» DoIPPowerMode

> «use» «aapRequiredPort»

DiagnosticDoIPPowerModeInterface

*Description:* This interface provides functionality to control the power mode via DoIP.

+ GetDoIPPowerMode()

Architecture

«aapAPI,aapNativeInterface» Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalCluster» Log and Trace

«aapAPI,aapNativeInterface» CryptoStack

«aapFunctionalCluster» Cryptography

daemon-based

«aapFunctionalCluster»

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

**Figure 9.107: Interfaces required by Diagnostic Management**

«aapFunctionalCluster» Diagnostic Management

«use» «use»

**Figure 9.108: Security-related Interfaces required by Diagnostic Management**

«aapFunctionalClust... Diagnostic Management daemon-based

> «aapInternal» TCP/IP Stack

«use»

Operating System

**Figure 9.109: Interfaces required by Diagnostic Management from external components**

159 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use» «aapRequiredPort» «use» «use»

Diagnostic Management daemon-based

«aapFunctionalCluster» Persistency

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Intrusion Detection System Manager

«aapAPI,aapPortInterface» FileStorage

«aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

daemon-based

+ ReportEvent()

daemon-based

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

**9.8.1.3 Required interfaces**

Architecture

*Interface Purpose*

[Diagnostic Management:](#page-141-2)[:Authentication](#page-150-2) [Diagnostic Management:](#page-141-2):Communication

[Diagnostic Management:](#page-141-2)[:DoIPGroup](#page-156-1)

[Diagnostic Management:](#page-141-2)[:DoIPTriggerVehicle](#page-157-0)

[Diagnostic Management:](#page-141-2)[:TransmitCertificate](#page-150-3)

[Diagnostic Management:](#page-141-2)[:UdsTransportProtocol](#page-154-0)

[Diagnostic Management:](#page-141-2)[:UdsTransportProtocol](#page-154-4)

[Diagnostic Management:](#page-141-2)[:UdsTransportProtocol](#page-155-1)

[Intrusion Detection System Manager:](#page-117-1)[:Event](#page-118-0)

Control

[Identification](#page-156-1)

[Announcement](#page-157-0)

[Handler](#page-154-0)

[Reporter](#page-118-0)

[PeriodicHandler](#page-155-1)

[Mgr](#page-154-4)

ManifestAccessor [Diagnostic Management](#page-141-2) shall use this interface to read its

[Diagnostic Management:](#page-141-2)[:DataElement](#page-148-0) This interface is used to handle read DataElement requests.

[Cryptography:](#page-93-1)[:CryptoStack](#page-93-2) This interface may be used e.g., to access keys for secure diagnostics.

CommunicationControl.

DataByIdentifier requests.

DataByIdentifier requests.

[Diagnostic Management:](#page-141-2)[:DataIdentifier](#page-147-0) This interface is used to handle ReadDataByIdentifier and Write

[Diagnostic Management:](#page-141-2)[:DoIPActivationLine](#page-156-0) This interface is used to control a DoIP Transport Layer implementation.

[Diagnostic Management:](#page-141-2)[:DoIPPowerMode](#page-157-1) This interface is used to control a DoIP Transport Layer implementation.

[Diagnostic Management:](#page-141-2)[:GenericDataIdentifier](#page-146-0) This interface is used to handle ReadDataByIdentifier and Write

[Diagnostic Management:](#page-141-2)[:UdsMessage](#page-155-0) This interface is used to access an UDS Transport Layer implementation.

[Management](#page-141-2) daemon process(es).

[Diagnostic Management:](#page-141-2)[:GenericRoutine](#page-147-1) This interface is used to handle RoutineControl requests.

[Diagnostic Management:](#page-141-2)[:Routine](#page-148-1) This interface is used to handle RoutineControl requests. [Diagnostic Management:](#page-141-2)[:SecurityAccess](#page-149-0) This interface is used to handle SecurityAccess requests. [Diagnostic Management:](#page-141-2)[:ServiceValidation](#page-149-1) This interface is used to handle ServiceValidation requests.

TCP/IP Stack This interface is used for DoIP Transport Protocols.

[Diagnostic Management:](#page-141-2)[:DownloadService](#page-151-0) This interface is used to handle download requests.

[Diagnostic Management:](#page-141-2)[:GenericUDSService](#page-146-1) This interface is used to handle UDS requests.

[Diagnostic Management:](#page-141-2)[:UploadService](#page-151-1) This interface is used to handle upload requests.

[Execution Management:](#page-46-3)[:ExecutionClient](#page-47-1) This interface is used to report the status of the [Diagnostic](#page-141-2)

frames). [Persistency:](#page-85-2)[:KeyValueStorage](#page-88-0) Used to store properties of diagnostic trouble codes and diagnostic sessions. [Platform Health Management:](#page-123-2)[:SupervisedEntity](#page-125-1) [Diagnostic Management](#page-141-2) should use this interface to enable

[Management](#page-123-2).

**Table 9.31: Interfaces required by Diagnostic Management**

160 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

security events. [Log and Trace:](#page-58-1)[:Logger](#page-58-2) [Diagnostic Management](#page-141-2) shall use this interface to log standardized messages. [Persistency:](#page-85-2)[:FileStorage](#page-86-0) Used to store associated data of diagnostic trouble codes (e.g., freeze

configuration information from the Manifests.

This interface should be used to realize UDS Service 0x28 -

This interface is used to control a DoIP Transport Layer implementation.

This interface is used to control a DoIP Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

[Diagnostic Management](#page-141-2) uses this interface to report standardized

supervision of its daemon process(es) by [Platform Health](#page-123-2)

Architecture

A brief description how the actor triggers

A brief description how the actor participates the use case.

A brief description of the reason for

A brief description of the condition for

A brief description of the scenario.

including the use case.

extending this use case.

This chapter provides an overview of the use cases of the AUTOSAR Adaptive Platform. The use cases are defined on the level of the Functional Clusters in the AUTOSAR Adaptive Platform. The chapter structure corresponds to the Building Block

The use cases in this chapter are specified in a solution-neutral way. As a consequence, include and extend relationships are used sparingly to avoid "programming" with use cases. Please refer to the individual scenarios in chapter [11](#page-193-0) that provide a detailed insight how the use cases could be implemented and how they refer to each

The use cases are described using tables that are based on the template shown in Table [10.1.](#page-0-0) Some rows are optional and will be left out if empty. Each use case has one or more scenarios. The default scenarios show a successful execution of the use

*Supporting:* If yes, this use case is defined just for factoring out common behavior by

*Base use case:* The name of the use case that this use cases specializes. This row is optional.

*Preconditions:* A list of preconditions that need to be fulfilled before the use case can be

*Postconditions:* A list of postconditions that need to be fulfilled after the use case has been

**Table 10.1: Template for Use Cases**

161 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

*Name:* The name of this use case

<span id="page-160-0"></span>**10 Use-Case View**

View in Section [9.](#page-45-0)

other.

*Triggering Actors:*

*Participating Actors:*

*Included use cases:*

*Extending use*

*cases:*

Architecture

Adaptive Platform

«aapParticipates» daemon-based

Operating System The [Operating System](#page-23-3) triggers this

use case by starting [Execution](#page-46-3) [Management](#page-46-3) as the first process of the AUTOSAR Adaptive Platform. The [Operating System](#page-23-3) also participates in this use case by starting processes.

This use case is included to perform the transition to the Machine Function Group State named Startup.

«aapTriggers»

**Figure 10.1: Use cases for Execution Management**

*Description:* This use case describes the start of the AUTOSAR Adaptive Platform.

*Preconditions:* • The base software, for example a operating system or a hypervisor, is

*Invariants:* • The configuration of the base software remains unchanged, in particular the

*Postconditions:* • The standardized Machine Function Group State named Startup

5

162 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Change Function Group](#page-162-1)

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

<span id="page-161-0"></span>**10.1 Runtime**

<span id="page-161-1"></span>**10.1.1 Execution Management**

Operating System (from Actors)

<span id="page-161-2"></span>**10.1.1.1 Start Adaptive Platform**

*Triggering Actors:*

*Included use cases:*

*Name:* Start Adaptive Platform

[State](#page-162-1)

Adaptive Application (from Actors)

«aapTriggers»

«aapTriggers»

«aapParticipates»

«aapParticipates»

Architecture

This is the default scenario showing the startup of the Adaptive Platform with an supervision of Adaptive Applications. It therefore includes the startup of

[Platform Health Management](#page-123-2) that performs supervision and the startup of an Adaptive Application that is supervised as part of the Startup Machine Function Group State. Additional Functional Clusters and Application processes may need to be started in addition depending on the Adaptive Platform implementation

and project-specific needs.

case by requesting the standardized Machine Function Group State

this use case by starting and stopping

This use case is included to perform the transition to the Machine Function Group State named Shutdown.

This is the default scenario showing the regular shutdown of the Adaptive Platform. It includes the shutdown of [Platform Health Management](#page-123-2) that performs supervision of applications.

named Shutdown.

4

**Table 10.2: Use-Case Start Adaptive Platform**

*Description:* This use case describes the shutdown of the AUTOSAR Adaptive Platform.

**Table 10.3: Use-Case Shutdown Adaptive Platform**

163 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

State Management [State Management](#page-51-1) triggers this use

Operating System The [Operating System](#page-23-3) participates in

processes.

*Scenarios:* [Start Adaptive Platform](#page-193-3)

<span id="page-162-0"></span>**10.1.1.2 Shutdown Adaptive Platform**

*Name:* Shutdown Adaptive Platform

[State](#page-162-1)

*Scenarios:* [Shutdown Adaptive](#page-195-0)

<span id="page-162-1"></span>**10.1.1.3 Change Function Group State**

[Platform with](#page-195-0)

[Applications](#page-195-0)

[Change Function Group](#page-162-1)

*Postconditions:* • The AUTOSAR Adaptive Platform has been shutdown.

[Supervision of Adaptive](#page-195-0)

*Triggering Actors:*

*Participating Actors:*

*Included use cases:*

*Preconditions:* None *Invariants:* None

[with Supervision of](#page-193-3) [Adaptive Applications](#page-193-3) Architecture

case by requesting a Function Group State from [Execution Management](#page-46-3).

participates in this use case by reporting its execution state to [Execution](#page-46-3)

participates in this use case by using

coordination with supervision checkpoints.

This is the default scenario showing the regular change of a Function Group

information from [Execution](#page-46-3) [Management](#page-46-3) about processes to be newly started or terminated for

this use case by starting / stopping processes as requested by [Execution](#page-46-3)

*Name:* Change Function Group State

*Triggering Actors:*

*Participating Actors:*

*Preconditions:* None

<span id="page-163-0"></span>**10.1.2 State Management**

*Scenarios:* [Change Function Group](#page-196-0) [State](#page-196-0)

Adaptive Application

«aapTriggers»

*Description:* This use case describes the change of a Function Group State. The use

See Sections [13.2](#page-220-0) and [13.3](#page-220-1) for details.

case is applicable to both, Function Group States defined by an application as well as predefined Function Group States of the AUTOSAR Adaptive Platform (i.e., Machine Function Group State).

State Management [State Management](#page-51-1) triggers this use

Operating System The [Operating System](#page-23-3) participates in

Adaptive Application The [Adaptive Application](#page-22-5)

Platform Health Management [Platform Health Management](#page-123-2)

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

164 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«extend»

processes of base software.

[Management](#page-46-3).

[Management](#page-46-3).

Architecture

this use case by changing the value of the

field [Trigger](#page-52-1) in a [TriggerIn](#page-52-2) or [TriggerInOut](#page-52-3) service interface.

this use case by requesting a start or termination of processes from the

state change reaction by [State](#page-51-1) [Management](#page-51-1) after a change to a [TriggerIn](#page-52-2) or [TriggerInOut](#page-52-3) service

demonstrating how a change to a [TriggerIn](#page-52-2) or [TriggerInOut](#page-52-3) service interface does not lead to a state change reaction by [State Management](#page-51-1).

Operating System.

<span id="page-164-0"></span>**10.1.2.1 Change System State**

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

*Triggering Actors:*

*cases:*

*Extending use*

*Invariants:* None

*Name:* Change System State

*Description:* This use case describes the change the state of the system (i.e., the configuration and extent of the running Processes).

*Postconditions:* • The system state (i.e. the configuration and extent of running Processes)

*Preconditions:* • The system is not in Machine State Shutdown.

has changed.

<span id="page-164-1"></span>**10.1.2.2 Recover from Supervision Failure**

*Name:* Recover from Supervision Failure

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Execution Management [Execution Management](#page-46-3) participates in

[Change System State](#page-198-1) This is the default scenario showing a

[Reject Trigger Input](#page-198-2) This is an alternate scenario

**Table 10.5: Use-Case Change System State**

*Description:* This use case describes the recovery from a supervision failure reported by

5

165 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Platform Health Management [Platform Health Management](#page-123-2)

[Change System State](#page-164-0) [Change System State](#page-164-0) extends this

triggers this use case.

a supervision failure.

use case if [State Management](#page-51-1) decides to switch the system state to recover from

[Platform Health Management](#page-123-2).

interface.

Architecture

This is the default scenario showing a recovery from a supervision failure by

This alternate scenario shows a recovery from a supervision failure by triggering a

switching the system state.

Operating System (from Actors)

«aapParticipates»

«aapParticipates»

Watchdog reset.

4 *Preconditions:* • [State Management](#page-51-1) needs to be registered with the [RecoveryAction](#page-125-0) interface of [Platform Health Management](#page-123-2).

**Table 10.6: Use-Case Recover from Supervision Failure**

Raw Data Stream Adaptive Platform

Send Raw Data Stream

Receive Raw Data Stream

**Figure 10.3: Use cases for Raw Data Stream**

[Raw Data Stream](#page-71-1) supports IP based protocols (network layer) and the IEEE1722 protocol (data link layer) to send and receive data. However, from a use case perspec-

166 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Invariants:* None

<span id="page-165-0"></span>**10.2 Communication**

<span id="page-165-1"></span>**10.2.1 Raw Data Stream**

*Scenarios:*

*Postconditions:* No postconditions defined at the moment.

[Change](#page-199-0)

[Reset](#page-200-2)

Adaptive Application (from Actors)

tive, the protocols are not differentiated.

<span id="page-165-2"></span>**10.2.1.1 Send Raw Data Stream**

«aapTriggers»

«aapTriggers»

[Recover by System State](#page-199-0)

[Recover by Watchdog](#page-200-2)

Architecture

this use case by requesting a the transmission of data from [Raw Data](#page-71-1)

this use case by handling the lower level protocol(s) used to transmit data packets

IEEE1722 protocol (data link layer).

IP-based protocol (network layer).

this use case by requesting to read data

this use case by handling the lower level protocol(s) used to receive data packets

IEEE1722 protocol (data link layer).

IP-based protocol (network layer).

from [Raw Data Stream](#page-71-1).

Adaptive Application The [Adaptive Application](#page-22-5) triggers

[Stream](#page-71-1).

on the network.

Operating System The [Operating System](#page-23-3) participates in

• In case the TCP protocol is used for data transmission, a connection

[Send IEEE1722 Stream](#page-200-3) This scenario shows sending data via the

[Send IP Stream](#page-201-0) This scenario shows sending data via an

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The [Operating System](#page-23-3) participates in

• In case the TCP protocol is used for data transmission, a connection

[Receive IEEE1722 Stream](#page-202-0) This scenario shows receiving data via the

[Receive IP Stream](#page-202-1) This scenario shows receiving data via an

on the network.

*Preconditions:* • Internal connection to a network layer or data link layer socket is established

**Table 10.7: Use-Case Send Raw Data Stream**

*Preconditions:* • Internal connection to a network layer or data link layer socket is established

**Table 10.8: Use-Case Receive Raw Data Stream**

167 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

between client and server is established

between client and server is established

*Postconditions:* • The requested provided data has been transmitted.

*Description:* This use case demonstrates receiving of raw data.

*Name:* Send Raw Data Stream

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

*Invariants:* None *Postconditions:* None

*Invariants:* None

<span id="page-166-0"></span>**10.2.1.2 Receive Raw Data Stream**

*Name:* Receive Raw Data Stream

*Description:* This use case demonstrates sending of raw data.

Architecture

The use cases for [Time Synchronization](#page-78-1) are separated into use cases for Time Synchronization Master (see Section [10.2.2.1\)](#page-167-1) and Time Synchronization Slave (see

> Time Synchronization Adaptive Platform

> > «aapUseCase» Set Value of Time Base

«aapUseCase» Provide Measurement Data

Adaptive Application The [Adaptive Application](#page-22-5) triggers

time base.

this use case by providing a value for the

update of the time base value.

<span id="page-167-0"></span>**10.2.2 Time Synchronization**

Section [10.2.2.2\)](#page-168-0) are described below.

<span id="page-167-1"></span>**10.2.2.1 Time Synchronization Master**

<span id="page-167-2"></span>**10.2.2.1.1 Set Value Of Time Base**

*Name:* Set Value Of Time Base

**10.2.2.1.2 Provide Measurement Data**

*Triggering Actors:*

*Preconditions:* None *Invariants:* None *Postconditions:* None Adaptive Application (from Actors)

*Description:* This use case describes setting the value of a time base.

«aapTriggers»

**Figure 10.4: Use cases for Time Synchronization Master**

*Scenarios:* [Set Value Of Time Base](#page-204-0) This is a default scenario showing the

**Table 10.9: Use-Case Set Value Of Time Base**

168 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

Architecture

this use case by providing detailed timing

document due to its simplicity.

*Name:* Provide Measurement Data

<span id="page-168-0"></span>**10.2.2.2 Time Synchronization Slave**

<span id="page-168-1"></span>**10.2.2.2.1 Get Value Of Time Base**

*Name:* Get Value Of Time Base

*Triggering Actors:*

*Preconditions:* None *Invariants:* None *Postconditions:* None Adaptive Application (from Actors)

*Description:* This use case describes getting the value of a time base.

*Triggering Actors:*

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Description:* This use case describes providing measurement data such as timing details.

*Scenarios:* Provide Measurement Data This scenario is not detailed in this

«aapTriggers»

**Figure 10.5: Use cases for Time Synchronization Slave**

*Scenarios:* [Get Value Of Time Base](#page-204-1) This is a default scenario showing the

**Table 10.11: Use-Case Get Value Of Time Base**

169 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

**Table 10.10: Use-Case Provide Measurement Data**

Time Synchronization Adaptive Platform

«aapUseCase» Get Value of Time Base

«aapUseCase» Receive Notification

Adaptive Application The [Adaptive Application](#page-22-5) triggers

this use case by asking for a time value.

retrieval of the time base value by an

[Adaptive Application](#page-22-5).

Adaptive Application The [Adaptive Application](#page-22-5) triggers

data.

Architecture

this use case by registering status change

Adaptive Application (from Actors)

«aapParticipates»

«aapParticipates»

Classic Application (from Actors)

reception of a notification by the [Adaptive Application](#page-22-5) in case of either a change of the synchronization status or user data, or a leap jump.

Adaptive Application The [Adaptive Application](#page-22-5) triggers

notifier.

<span id="page-169-1"></span>**10.2.2.2.2 Receive Notification**

*Name:* Receive Notification

<span id="page-169-0"></span>**10.2.3 Automotive API Gateway**

(from Actors) «aapTriggers»

«aapTriggers»

Offboard Client (from Actors)

*Name:* Access Data

**10.2.3.1 Access Data**

*Triggering Actors:*

*Invariants:* None *Postconditions:* None

*Description:* This use case describes receiving of a notification.

Synchronization Slave.

*Preconditions:* The [Adaptive Application](#page-22-5) needs to be registered with the Time

*Scenarios:* [Receive Notification](#page-205-0) This is a default scenario showing the

**Table 10.12: Use-Case Receive Notification**

Automotive API Gateway Adaptive Platform

**Figure 10.6: Use cases for the Automotive API Gateway**

*Description:* This use case describes accessing data inside the vehicle in a uniform way. This means being able to read, write, and subscribe to data. 5

170 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapUseCase» Access Data inside Classic Application

«aapUseCase» Access Data inside

«aapUseCase» Access Data

Adaptive Application Onboard Client

Architecture

case by using one of the access functions that the [Automotive API Gateway](#page-83-1)

case by using one of the access functions that the [Automotive API Gateway](#page-83-1)

access to certain data to make it accessible via the [Automotive API](#page-83-1)

access to certain data to make it accessible via the [Automotive API](#page-83-1)

This is a specialization where the data that is accessed is managed by an [Adaptive Application](#page-22-5).

This is a specialization where the data that is accessed is managed by a Classic Application.

4

**Table 10.13: Use-Case Access Data**

The use cases for [Persistency](#page-85-2) are organized into three categories. Section [10.3.1.1](#page-171-0) lists the use cases for reading persistent data. Section [10.3.1.2](#page-174-0) lists the use cases for storing persistent data. Section [10.3.1.3](#page-176-0) lists the use cases related to monitoring of

171 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

<span id="page-170-0"></span>**10.3 Storage**

<span id="page-170-1"></span>**10.3.1 Persistency**

persistent storage.

*Preconditions:* None *Invariants:* None *Postconditions:* None

Access Data inside Adaptive

Access Data inside Classic

Application

Application

Offboard Client An Offboard Client triggers this use

Onboard Client An Offboard Client triggers this use

provides.

provides. Adaptive Application An [Adaptive Application](#page-22-5) provides

[Gateway](#page-83-1).

[Gateway](#page-83-1).

Classic Application A Classic Application provides

Architecture

Adaptive Platform

«aapUseCase» Read Persistent Data with Unique ID

«aapUseCase» Read Persistent Data from File

«aapUseCase» Decrypt Persistent Data

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The [Operating System](#page-23-3) participates in

[Decrypt Persistent Data](#page-172-0) [Decrypt Persistent Data](#page-172-0) extends

**Table 10.14: Use-Case Read Persistent Data from File**

172 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

this use case.

underlying storage.

Persistency

«extend»

**Figure 10.7: Use Cases for Reading Persistent Data**

«aapUseCase» Read Persistent Data

«aapUseCase» Detect and Correct Data Errors

*Description:* This use case describes reading persistent data from a file.

[Detect and Correct Data](#page-173-0)

«extend»

<span id="page-171-0"></span>**10.3.1.1 Read Persistent Data**

«aapParticipates»

<span id="page-171-1"></span>**10.3.1.1.1 Read Persistent Data from File**

*Name:* Read Persistent Data from File

*Base use case:* Read Persistent Data

[Errors](#page-173-0)

*Preconditions:* • The requested file exists.

*Scenarios:* [Read Persistent Data](#page-206-2) [from File](#page-206-2)

*Invariants:* None *Postconditions:* None

«aapTriggers»

Adaptive Application (from Actors)

Operating System (from Actors)

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*cases:*

Architecture

AUTOSAR AP R24-11

«aapFunctionalCluster» Cryptography

daemon-based

this use case by providing access to the

[Detect and Correct Data Errors](#page-173-0) extends this use case if redundancy is configured in the Manifest (see

[PersistencyRedundancyHandling](#page-244-0)).

this use case if encryption is configured in the Manifest (see [PersistencyDe](#page-244-1)[ploymentToCryptoKeySlotMapping](#page-244-1) or [PersistencyDeploymentElement-](#page-244-2)

This is the default scenario showing how persistent data is read from a file.

[ToCryptoKeySlotMapping](#page-244-2)).

«aapParticipates»

this use case by providing access to the

[Detect and Correct Data Errors](#page-173-0) extends this use case if redundancy is configured in the Manifest (see

[PersistencyRedundancyHandling](#page-244-0)).

this use case if encryption is configured in the Manifest (see [PersistencyDe](#page-244-1)[ploymentToCryptoKeySlotMapping](#page-244-1) or [PersistencyDeploymentElement-](#page-244-2)

This is the default scenario showing how data is read with a unique ID (key).

[ToCryptoKeySlotMapping](#page-244-2)).

<span id="page-172-1"></span>**10.3.1.1.2 Read Persistent Data with Unique ID**

*Name:* Read Persistent Data With Unique ID

[Detect and Correct Data](#page-173-0)

(key).

*Base use case:* Read Persistent Data

[Errors](#page-173-0)

*Preconditions:* • The requested unique ID (key) exists.

[with Unique ID](#page-207-0)

*Scenarios:* [Read Persistent Data](#page-207-0)

<span id="page-172-0"></span>**10.3.1.1.3 Decrypt Persistent Data**

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*cases:*

*Description:* This use case describes reading persistent data associated with a unique ID

**Table 10.15: Use-Case Read Persistent Data With Unique ID**

173 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The Operating System participates in

[Decrypt Persistent Data](#page-172-0) [Decrypt Persistent Data](#page-172-0) extends

this use case.

underlying storage.

Architecture

*Name:* Decrypt Persistent Data

<span id="page-173-0"></span>**10.3.1.1.4 Detect and Correct Data Errors**

*Name:* Detect and Correct Data Errors

*Participating Actors:*

*Invariants:* None *Postconditions:* None

*Invariants:* None

*Description:* This use case describes the decryption of persistent data. It is part of the

*Scenarios:* None, see use cases [Read Persistent Data with Unique ID](#page-172-1) and

*Description:* An Adaptive Application attempts to read data that is stored safely, using

redundant copy, an error is returned.

[PersistencyRedundancyHandling](#page-244-0)).

[Read Persistent Data from File](#page-171-1).

*Scenarios:* None, see use cases [Read Persistent Data with Unique ID](#page-172-1) and

**Table 10.17: Use-Case Detect and Correct Data Errors**

174 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Preconditions:* • Redundancy is configured in the Manifest (see

*Postconditions:* • Valid data is returned or an error is returned.

**Table 10.16: Use-Case Decrypt Persistent Data**

*Preconditions:* • Encryption/decryption is configured in the Manifest (see

[Read Persistent Data from File](#page-171-1).

[Unique ID](#page-172-1) and [Read Persistent Data from File](#page-171-1)

scenarios of the concrete use cases [Read Persistent Data with](#page-172-1)

[PersistencyDeploymentToCryptoKeySlotMapping](#page-244-1) or

Cryptography [Cryptography](#page-93-1) participates in this use

[PersistencyDeploymentElementToCryptoKeySlotMapping](#page-244-2)).

CRCs/hash values and redundant copies. The read access performs a check of data and redundancy information. In case the data is valid, it is returned. Otherwise, if it is corrupted and cannot be restored from an undamaged

case by decrypting data.

Architecture

Adaptive Platform

«aapUseCase» Encrypt Persistent Data

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The [Operating System](#page-23-3) participates in

[Encrypt Persistent Data](#page-175-0) [Encrypt Persistent Data](#page-175-0) extends

[Add Redundancy](#page-176-1) [Add Redundancy](#page-176-1) extends this use case

**Table 10.18: Use-Case Store Persistent Data in File**

175 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Manifest (see

this use case.

underlying storage.

«aapUseCase» Store Persistent Data in File

«aapUseCase» Store Persistent Data with Unique ID

Persistency

«extend»

**Figure 10.8: Use Cases for Storing Persistent Data**

«aapUseCase» Store Persistent Data

«aapUseCase» Add Redundancy

*Description:* This use case describes storing persistent data in a file.

«extend»

<span id="page-174-0"></span>**10.3.1.2 Store Persistent Data**

«aapTriggers»

«aapParticipates»

<span id="page-174-1"></span>**10.3.1.2.1 Store Persistent Data in File**

*Name:* Store Persistent Data in File

*Base use case:* Store Persistent Data

*Preconditions:* • The requested file exists.

*Scenarios:* [Store Persistent Data in](#page-208-0) [File](#page-208-0)

*Invariants:* None *Postconditions:* None

Adaptive Application (from Actors)

Operating System (from Actors)

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*cases:*

Architecture

AUTOSAR AP R24-11

«aapFunctionalCluster» Cryptography

daemon-based

this use case by providing access to the

this use case if encryption is configured in the Manifest (see [PersistencyDe](#page-244-1)[ploymentToCryptoKeySlotMapping](#page-244-1) or [PersistencyDeploymentElement-](#page-244-2)

[PersistencyRedundancyHandling](#page-244-0)).

This is the default scenario showing how

[ToCryptoKeySlotMapping](#page-244-2)).

if encryption is configured in the

persistent data is stored in a file.

«aapParticipates»

this use case by providing access to the

this use case if encryption is configured in the Manifest (see [PersistencyDe](#page-244-1)[ploymentToCryptoKeySlotMapping](#page-244-1) or [PersistencyDeploymentElement-](#page-244-2)

[PersistencyRedundancyHandling](#page-244-0)).

This is the default scenario showing how persistent data is stored with a unique ID

scenario by encrypting persistent data.

[ToCryptoKeySlotMapping](#page-244-2)).

if encryption is configured in the

<span id="page-175-1"></span>**10.3.1.2.2 Store Persistent Data with Unique ID**

*Name:* Store Persistent Data with Unique ID

*Preconditions:* • The requested unique ID (key) exists.

[with Unique ID](#page-209-0)

*Scenarios:* [Store Persistent Data](#page-209-0)

<span id="page-175-0"></span>**10.3.1.2.3 Encrypt Persistent Data**

*Name:* Encrypt Persistent Data

(key).

*Base use case:* Store Persistent Data

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*Participating Actors:*

*Invariants:* None

*cases:*

*Description:* This use case describes storing persistent data associated with an unique ID

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The [Operating System](#page-23-3) participates in

[Encrypt Persistent Data](#page-175-0) [Encrypt Persistent Data](#page-175-0) extends

[Add Redundancy](#page-176-1) [Add Redundancy](#page-176-1) extends this use case

(key).

scenarios of the concrete use cases [Store Persistent Data with](#page-175-1)

[PersistencyDeploymentToCryptoKeySlotMapping](#page-244-1) or

Cryptography The [Cryptography](#page-93-1) participates in this

[PersistencyDeploymentElementToCryptoKeySlotMapping](#page-244-2)).

**Table 10.19: Use-Case Store Persistent Data with Unique ID**

*Description:* This use case describes the encryption of persistent data. It is part of the

*Preconditions:* • Encryption/decryption is configured in the Manifest (see

[Unique ID](#page-175-1) and [Store Persistent Data in File](#page-174-1)

5

176 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Manifest (see

this use case.

underlying storage.

Architecture

4

**Table 10.20: Use-Case Encrypt Persistent Data**

*Description:* An adaptive application attempts to store data safely by storing it together with CRCs/hash values and/or additional copies of that data.

*Scenarios:* None, see use cases [Store Persistent Data with Unique ID](#page-175-1) and

«aapParticipates»

**Figure 10.9: Use Cases for Monitoring**

177 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

**Table 10.21: Use-Case Add Redundancy**

Adaptive Platform Persistency

«aapUseCase» Get Storage Size

[PersistencyRedundancyHandling](#page-244-0)).

[Store Persistent Data in File](#page-174-1).

*Scenarios:* None, see use cases [Store Persistent Data with Unique ID](#page-175-1) and

[Store Persistent Data in File](#page-174-1).

*Preconditions:* • Redundancy is configured in the Manifest (see

*Postconditions:* • Data is stored together with redundant data.

Adaptive Application (from Actors)

Operating System (from Actors)

*Postconditions:* None

<span id="page-176-1"></span>**10.3.1.2.4 Add Redundancy**

*Invariants:* None

<span id="page-176-0"></span>**10.3.1.3 Monitoring**

<span id="page-176-2"></span>**10.3.1.3.1 Get Storage Size**

*Name:* Add Redundancy

Architecture

this use case by providing information

information about occupied storage space

information about occupied storage space

*Name:* Get Storage Size

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

<span id="page-177-0"></span>**10.4 Security**

<span id="page-177-1"></span>**10.4.1 Firewall**

Adaptive Application (from Actors)

«aapTriggers»

«aapParticipates»

Operating System (from Actors)

<span id="page-177-2"></span>**10.4.1.1 Switch Firewall State**

*Preconditions:* None *Invariants:* None *Postconditions:* None

by persistent data.

*Description:* This use case describes determining the size of the storage space occupied

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The [Operating System](#page-23-3) participates in

[Get FileStorage Size](#page-209-1) This scenario shows how to obtain

[Get KeyValueStorage Size](#page-210-2) This scenario shows how to obtain

Adaptive Platform

**Table 10.22: Use-Case Get Storage Size**

Firewall

«aapUseCase» Switch Firewall State

«aapUseCase» Report Security Event

«aapTriggers» «aapParticipates»

**Figure 10.10: Use cases for Firewall**

178 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

this use case.

from underlying storage.

of a [FileStorage](#page-86-0).

of a [KeyValueStorage](#page-88-0).

«aapFunctionalCluster» Intrusion Detection System Manager

daemon-based

Architecture

this use case by applying the firewall rules associated with the target firewall state to its TCP/IP stack or, for example, a

use case by informing the [Firewall](#page-122-1) that a message was received that matches a configured rule for blocked messages.

[Intrusion Detection System](#page-117-1) [Manager](#page-117-1) participates in this use case by handling the generated Security

reporting of a security event.

Adaptive Application The [Adaptive Application](#page-22-5) triggers

Operating System The [Operating System](#page-23-3) participates in

• The configured firewall rules have been applied to the underlying firewall

[Detection System Manager](#page-117-1) if a message is received that matches a

Operating System The [Operating System](#page-23-3) triggers this

Event.

this use case.

hardware firewall.

switch of the firewall state.

*Name:* Switch Firewall State

*Triggering Actors:*

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None

*Participating Actors:*

*Preconditions:* None *Invariants:* None

<span id="page-178-0"></span>**10.4.1.2 Report Security Event**

*Name:* Report Security Event

*Description:* This use case describes switching the firewall state.

implementation.

*Postconditions:* • The active firewall state has changed to the requested target state.

*Description:* This use case describes reporting a Security Event to [Intrusion](#page-117-1)

*Preconditions:* • A rule for blocked messages and a corresponding Security Event have

[Intrusion Detection System Manager](#page-117-1). *Scenarios:* [Report Security Event](#page-211-0) This is the default scenario showing the

**Table 10.24: Use-Case Report Security Event**

179 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

configured rule for blocked messages.

been configured in the Manifest.

*Postconditions:* • A Security Event has been generated and forwarded to the

Intrusion Detection System

Manager

*Scenarios:* [Switch Firewall State](#page-210-3) This is the default scenario showing the

**Table 10.23: Use-Case Switch Firewall State**

Architecture

«aapFunctionalClust... State Management daemon-based

case by receiving "alive" notification from the [Platform Health Management](#page-123-2)

<span id="page-179-0"></span>**10.5 Safety**

*Participating Actors:*

*Preconditions:* None

*Postconditions:* None

<span id="page-179-1"></span>**10.5.1 Platform Health Management**

Platform Health Management

«aapUseCase» Manage Watchdog

**Figure 10.11: Use case Manage Watchdog**

*Triggering Event:* The use case is triggered by an internal event (successfull supervision cycle).

*Scenarios:* [Manage Watchdog](#page-212-2) This scenario shows managing the

Platform Health Management

«aapUseCase» Report Supervision Failure

«aapParticipates» «aapParticipates»

**Table 10.25: Use-Case Manage Watchdog**

**Figure 10.12: Use case Report Supervision Failure**

<span id="page-179-3"></span>180 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Platform

«aapParticipates» «aapParticipates»

*Description:* This use case describes managing the watchdog.

*Invariants:* Maximum time to reset the watchdog has not expired.

Adaptive Platform

Watchdog The [Watchdog](#page-23-4) participates in this use

periodically.

watchdog.

«aapFunctionalCluster» State Management daemon-based

**10.5.1.1 Manage Watchdog**

Watchdog (from Actors)

<span id="page-179-2"></span>*Name:* Manage Watchdog

**10.5.1.2 Report Supervision Failure**

Watchdog (from Actors)

Architecture

use case by handling recovery.

of a supervision failure.

case if the supervision failure can not be

This default scenario shows the reporting

*Name:* Report Supervision Failure

*Scenarios:* [Report Supervision](#page-212-3) [Failure](#page-212-3)

*Participating Actors:*

*Invariants:* None *Postconditions:* None

*Description:* This use case describes reporting a supervision failure.

*Preconditions:* • [State Management](#page-51-1) has enabled potential invocation of

[Health Management](#page-123-2).

**10.5.1.3 Recover from Critical Supervision Failure**

Watchdog (from Actors)

*Name:* Recover from Critical Supervision Failure

«aapParticipates»

*Triggering Event:* The use case is triggered by a supervision failure detected by [Platform](#page-123-2)

[State Management](#page-51-1) [State Management](#page-51-1) participates in this

Watchdog The [Watchdog](#page-23-4) participates in this use

[RecoveryHandler\(\)](#page-125-4) by calling the method [Offer\(\)](#page-125-5).

**Table 10.26: Use-Case Report Supervision Failure**

Platform Health Management Adaptive Platform

> «aapUseCase» Recover from Critical Supervision Failure

> > «aapUseCase» Watchdog Reset

[Execution Management](#page-46-3) or [State Management](#page-51-1) processes failed.

**Figure 10.13: Use case Recover from Critical Supervision Failure**

*Description:* This use case describes the recovery from a critical supervision failure, i.e.,

5

181 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Triggering Event:* The use case is triggered by a critical supervision failure detected by

[Platform Health Management](#page-123-2).

«include»

handled.

Architecture

recovery by requesting a watchdog reset upon failure of [Execution Management](#page-46-3)

This scenario shows a recovery from a supervision failure in [Execution](#page-46-3)

This scenario shows a recovery from a

«aapFunctionalCluster» Intrusion Detection System Manager

«aapFunctionalCluster» Time Synchronization

«aapFunctionalCluster» Cryptography daemon-based

«aapFunctionalCluster» Communication Management daemon-based

daemon-based

«aapParticipates,aapTriggers»

«aapTriggers»

«aapTriggers»

«aapTriggers»

daemon-based

supervision failure in [State](#page-51-1)

or [State Management](#page-51-1).

4

**Table 10.27: Use-Case Recover from Critical Supervision Failure**

Platform Health Management Adaptive Platform

> «aapUseCase» Report Checkpoint

«aapTriggers»

«aapTriggers»

«aapTriggers»

**Figure 10.14: Use case Report Checkpoint**

<span id="page-181-0"></span>182 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

*Preconditions:* • [Execution Management](#page-46-3) and [State Management](#page-51-1) processes are supervised by [Platform Health Management](#page-123-2).

*Postconditions:* • [Platform Health Management](#page-123-2) establishes a supervision on

Adaptive Platform has restarted.

[Recover from Critical](#page-213-0) [Supervision Failure in](#page-213-0) [Execution Management](#page-213-0)

[Recover from Critical](#page-214-0) [Supervision Failure in](#page-214-0)

[State Management](#page-214-0)

Watchdog Reset This use case is included to perform

[Execution Management](#page-46-3) and [State Management](#page-51-1) processes after the

[Management](#page-46-3).

[Management](#page-51-1).

*Included use cases:*

*Scenarios:*

*Invariants:* None

**10.5.1.4 Report Checkpoint**

Adaptive Application (from Actors)

> «aapFunctionalCluster» State Management daemon-based

«aapFunctionalCluster» Execution Management

«aapTriggers»

daemon-based

«aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalCluster» Diagnostic Management

daemon-based

Architecture

this use case by reporting a checkpoint.

A daemon-based functional cluster triggers this use case by reporting a

[Intrusion Detection System](#page-117-1) [Manager](#page-117-1) participates in this use case if access is denied by generating a security

> «aapFunctionalClust... Log and Trace

«aapFunctionalClust... Cryptography daemon-based

«aapFunctionalClust... Persistency

Adaptive Application The [Adaptive Application](#page-22-5) triggers

checkpoint.

checkpoint.

«aapParticipates»

«aapParticipates»

«aapParticipates»

«aapParticipates»

event.

*Name:* Report Checkpoint

Cluster

Manager

<span id="page-182-1"></span>**10.6.1 Update and Configuration Management**

«aapTriggers»

«aapTriggers»

block wise or in streaming fashion.

*Triggering Actors:*

*Participating Actors:*

*Preconditions:* None *Invariants:* None *Postconditions:* None

<span id="page-182-0"></span>**10.6 Configuration**

daemon-based

«aapFunctionalCluster» Vehicle Update and Configuration Management

*Name:* Transfer SW Package

*Description:* This use case describes reporting a checkpoint.

Daemon-based Functional

Intrusion Detection System

*Scenarios:* [Report Checkpoint](#page-214-1) This scenario shows how to report a

**Table 10.28: Use-Case Report Checkpoint**

Update and Configuration Management Adaptive Platform

> «aapUseCase» Transfer SW Package

«aapUseCase» Process SW Package

**Figure 10.15: Use cases for transferring and processing SW packages**

*Description:* Transfer package data and meta data needed for processing and activation in

5

183 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

Starting from a vehicle package transfer request, transfer to an individual [Update](#page-128-2) [and Configuration Management](#page-128-2)

Starting from a vehicle package activation request, processing of an individual Software Package is triggered.

services like verification of Software Package authenticity, integrity, and decryption of confidential data.

instance is triggered.

Software Package transfer.

Persistency Enables persistent storage for data that is in transfer.

Log and Trace Logs of status information related to the

• Service API has been successfully subscribed to by triggering applications

4

*Preconditions:* • Sufficient memory is available to transfer the Software Package.

*Invariants:* • Transfer of data has no impact on running processes and existing

*Postconditions:* • Transfer of data has been completed or state has been stored for a suspended transfer to enable continuation.

installations associated with the software modifications.

**Table 10.29: Use-Case Transfer SW Package**

*Description:* Modifies individual Software Package. Use case name is a synonym for any

kinds of modification of the software installation, i.e., updating a Software Package, adding a new Software Package, and removing a Software Package.

Cryptography May provide specific cryptographic

Log and Trace Logs processing related status

*Preconditions:* • Software Package data is stored completely and consistently in memory or

*Invariants:* • Running processes associated with the Software Packages to be processed

**Table 10.30: Use-Case Process SW Package**

184 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Postconditions:* • Package processing of all Software Packages in consideration has been

information.

• Triggering actors have subscribed successfully to call service method for

• [Update and Configuration Management](#page-128-2) is currently not involved in execution of any task with an ongoing processing, activation, or rollback.

for initiating the data transfer.

Vehicle Update and

*Name:* Process SW Package

Vehicle Update and

Configuration Management

persistent storage.

are not impacted.

completed.

processing Software Packages.

Configuration Management

*Triggering Actors:*

*Participating Actors:*

*Triggering Actors:*

*Participating Actors:*

Architecture

«aapFunctionalClust... Log and Trace

«aapFunctionalClust... State Management daemon-based

«aapFunctionalClust... Cryptography daemon-based

Starting from a vehicle package activation request, update to individual [Update and](#page-128-2)

specific state for the Adaptive Platform

services like verification of Software Package authenticity, and integrity.

[Configuration Management](#page-128-2)

instances is triggered.

instance is required.

Update and Configuration Management Adaptive Platform

> «aapUseCase» Activate SW Package

«aapTriggers»

«aapTriggers»

«aapUseCase» Perform Rollback

**Figure 10.16: Use cases for activating and rolling-back SW packages**

*Description:* Software Package processed for the local Machine shall become active in a

*Preconditions:* • Triggering actors have subscribed successfully to call service method for

*Postconditions:* • Activation of all Software Packages in consideration has been completed. **Table 10.31: Use-Case Activate SW Package**

185 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

activation of Software Packages.

previous version(s) of the Software Package.

«aapParticipates»

next step. This includes shutting down running processes associated with the previous version of the Software Package and potentially removing installed

State Management For the activation of software, setting of a

Log and Trace Logs activation related status information.

• All Software Packages for activation have been successfully processed. • [Update and Configuration Management](#page-128-2) is currently not involved in execution of any task with an ongoing processing, activation, or rollback.

Cryptography May provide specific cryptographic

«aapParticipates» «aapParticipates»

«aapParticipates»

«aapParticipates»

«aapParticipates»

«aapFunctionalCluster» Vehicle Update and Configuration Management

*Name:* Activate SW Package

Vehicle Update and

Configuration Management

daemon-based

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None

Architecture

Receiving one of various triggers to initiate Software Package rollback request for an [Update and Configuration](#page-128-2)

specific state for the Adaptive Platform

services like verification of Software Package authenticity, and integrity.

> «aapFunctionalClust... Cryptography

daemon-based

[Vehicle Update and](#page-133-1)

[Configuration Management](#page-133-1) is requested to provide specific information about Software Package update related information on Adaptive Platform.

[Management](#page-128-2) instance.

instance is required.

State Management For the rollback of software, setting of a

Log and Trace Logs rollback related status information.

• [Update and Configuration Management](#page-128-2) is currently not involved in execution of any task with an ongoing processing, activation, or rollback.

Software Packages in consideration (all relevant processes have been terminated and all data required for operation have been removed).

Cryptography May provide specific cryptographic

*Name:* Perform Rollback

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None

«aapFunctionalCluster» Vehicle Update and Configuration Management

*Name:* Provide SW Package Update Information

Vehicle Update and

Configuration Management

daemon-based

*Triggering Actors:*

related data.

Vehicle Update and

Configuration Management

*Description:* Request to revert the Software Package processing task and clean up all

*Preconditions:* • Triggering actors have subscribed successfully to call service method for

*Postconditions:* • The system has reached the state as before of the processing tasks for the

**Table 10.32: Use-Case Perform Rollback**

Update and Configuration Management Adaptive Platform

«aapUseCase» Provide SW Package Update Information «aapTriggers» «aapParticipates»

**Figure 10.17: Use case for providing update related information**

*Description:* Provide various types of information for various purposes related to software

5

186 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

information, available software for update, etc.

update, for example, about ongoing campaign, history, Software Cluster

activation of Software Packages.

Architecture

services like verification of authenticity of

«aapFunctionalCluster» Persistency

«aapFunctionalCluster» Log and Trace

behalf of a back-end application (external to the vehicle). [Vehicle Update and](#page-133-1) [Configuration Management](#page-133-1) might be the original trigger and query what is available in remote repository/backend and compare with internal state of Software Clusters and versions.

«aapFunctionalCluster» Update and Configuration Management daemon-based

an information request.

4

*Preconditions:* • Triggering actors have subscribed successfully to call service method for

*Postconditions:* • Data obtained may have a limited (even very short) validity, e.g., those

Vehicle Update and Configuration Management «aapUseCase» Transfer Vehicle Data

**Figure 10.18: Use case Transfer Vehicle Data**

5

187 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**Table 10.33: Use-Case Provide SW Package Update Information**

information request.

<span id="page-186-0"></span>**10.6.2 Vehicle Update and Configuration Management**

«aapParticipates»

*Description:* Transfer the data for updating SW for the whole vehicle.

«aapTriggers»

«aapTriggers»

OTA Client (from Actors)

Diagnostic Application (from Actors)

> Flashing Adapter (from Actors)

*Name:* Transfer Vehicle Data

*Triggering Actors:*

*Invariants:* • This use case is supposed to change no data at all.

related to an ongoing campaign.

Cryptography May provide specific cryptographic

• [Update and Configuration Management](#page-128-2) is currently not involved in execution of any task with an ongoing processing, activation, or rollback.

Adaptive Platform

«aapParticipates»

«aapParticipates»

«aapParticipates»

OTA Client A client that controls package transfer on

*Participating Actors:*

Architecture

transfer as part of a diagnostic routine on behalf of an external diagnostic client.

[Management](#page-128-2) optionally transfers software packages to Adaptive Platform target machines (if not done at a later stage).

non-Adaptive Platform target machines (Classic Platform or 3rd-party platform).

> «aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalCluster» Log and Trace

«aapFunctionalCluster» Cryptography

[Update and Configuration](#page-128-2)

4

Update and Configuration

the data transfer.

«aapTriggers»

«aapTriggers»

«aapTriggers»

«aapParticipates»

OTA Client (from Actors)

Diagnostic Application (from Actors)

> Flashing Adapter (from Actors)

Vehicle Driver Interface (from Actors)

Management

*Participating Actors:*

Diagnostic Application An application that triggers the package

Flashing Adapter Transfers or streams software packages to

Persistency Enables persistent storage for data that is in transfer.

• Service APIs for [Vehicle Update and Configuration Management](#page-133-1) have been successfully subscribed to by triggering applications for initiating

Adaptive Platform

«aapUseCase» daemon-based

Activate Safe Campaign

«aapParticipates»

«aapParticipates»

«aapParticipates»

Vehicle State Manager (from Actors)

**Figure 10.19: Use case Activate Campaign and derived use cases**

<span id="page-187-0"></span>188 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

information.

Log and Trace Logs data transfer related status

*Preconditions:* • Sufficient memory or persistent storage available to cover transfer of data.

*Invariants:* • Runtime system (processes, data stored, ...) is not impacted by the transfer.

**Table 10.34: Use-Case Transfer Vehicle Data**

Vehicle Update and Configuration Management

*Postconditions:* • Transfer of data has been completed or state has been stored for a suspended transfer to enable continuation.

> «aapUseCase» Activate Campaign

«aapUseCase» Activate Campaign with User Interaction

«aapParticipates» «aapParticipates»

Architecture

a trigger from back-end application

as part of a diagnostic routine in behalf of

in behalf of a user initiated activation.

done at an earlier stage) and installs and activates it / them to non-Adaptive

[Update and Configuration](#page-128-2) [Management](#page-128-2) optionally transfers or streams Software Package(s) (if not done at an earlier stage) and installs and activates it / them on Adaptive Platform

(external to the vehicle).

a diagnostic client.

target machines.

Platform target machines.

services like verification of vehicle package authenticity, integrity and decryption of confidential data.

*Name:* Activate Campaign

case for others.

Update and Configuration

persistent storage.

campaign activation.

activation campaign.

Management

*Description:* Triggers the modification of Software (new installations, updates and removal)

on individual machines. This use case is abstract and serves as a base use

OTA Client A client that controls activation in behalf of

Diagnostic Application An application that triggers the activation

Vehicle Driver Interface An application that triggers the activation

Flashing Adapter Optionally transfers SW Package(s) (if not

Log and Trace Logs activation related status information.

• Triggering actors have subscribed successfully to call service method for

• Currently no other campaign activation or campaign cancellation is executed, which might cause conflicts on any of the local instances

activation have successfully completed the tasks associated with the

(Adaptive Platform, Classic Platform or 3rd-party platform).

<span id="page-188-0"></span>*Postconditions:* • All [Update and Configuration Management](#page-128-2) instances involved in the

**Table 10.35: Use-Case Activate Campaign**

189 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Cryptography May provide specific cryptographic

*Preconditions:* • Vehicle package data is stored completely and consistently in memory or

*Abstract:* Yes

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None

Architecture

which are related to safety conditions to be met for a specific modification

action(s) in order to enable continuation or start of a software modification campaign.

*Name:* Activate Safe Campaign

*Base use case:* [Activate Campaign](#page-187-0)

*Name:* Activate Campaign with User Interaction

in a safe context.

*Base use case:* [Activate Safe Campaign](#page-188-0)

*Invariants:* None *Postconditions:* None

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None *Postconditions:* None

*Description:* Extends the [Activate Campaign](#page-187-0) use case to indicate changes to the safety

modification can start or continue in a safe context.

*Preconditions:* • Safety conditions for software modification are currently not satisfied.

**Table 10.36: Use-Case Activate Safe Campaign**

*Description:* Extends the [Activate Safe Campaign](#page-188-0) use case to indicate changes to

*Preconditions:* • Safety conditions for software modification, which requires action(s) by the

**Table 10.37: Use-Case Activate Campaign with User Interaction**

190 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

user are currently not satisfied.

condition. Some actions need to be taken to ensure that a software

Vehicle State Manager Indicates state changes of the vehicle,

campaign.

the safety condition, which require user interaction. Some actions need to be taken by the user to ensure that a software modification can start or continue

Vehicle Driver Interface A user gets informed to take some

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalCluster» Log and Trace

«aapFunctionalCluster» Cryptography

behalf of back-end application (external to

cancellation as part of a diagnostic routine

cancellation in behalf of a user initiated

in behalf of a diagnostic client.

[Update and Configuration](#page-128-2) [Management](#page-128-2) is requested to stop any activity associated with the software modification and take actions to reach the state for software package management before the modification of the software

package has been triggered.

the cancellation request.

information.

routines to revert to the state before software modification has been triggered.

services like verification of authenticity of

daemon-based

Adaptive Platform

«aapParticipates» «aapParticipates»

«aapParticipates»

Vehicle Update and Configuration Management

«aapUseCase» Cancel Campaign

**Figure 10.20: Use case Cancel Campaign**

OTA Client A client that triggers the cancellation in

Diagnostic Application An application that triggers the

Vehicle Driver Interface An application that triggers the

Flashing Adapter Is requested by means of diagnostic

Cryptography May provide specific cryptographic

Log and Trace Logs data transfer related status

5

191 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

the vehicle).

request.

*Description:* Request to cancel an ongoing campaign, which has been requested for

OTA Client (from Actors)

Diagnostic Application (from Actors)

Vehicle Driver Interface (from Actors)

*Name:* Cancel Campaign

*Triggering Actors:*

*Participating Actors:*

Flashing Adapter (from Actors)

activation before.

Update and Configuration

Management

«aapTriggers»

«aapTriggers»

«aapTriggers»

«aapParticipates»

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalCluster» Cryptography

package update operations may obtain certain type of operational data and may forward this to a back-end application

package update operations as part of a diagnostic routine in behalf of a diagnostic

(external to the vehicle).

daemon-based

4 *Preconditions:* • Triggering actors have subscribed successfully to call service method for

*Postconditions:* • All instances involved in the activation have reached the same state as before the software modification has been initiated. **Table 10.38: Use-Case Cancel Campaign**

Vehicle Update and Configuration Management

«aapUseCase» Provide Vehicle Update Information

**Figure 10.21: Provide Vehicle Update Information**

5

192 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

update, for example, about ongoing campaign, history, Software Cluster

OTA Client A client that triggers certain vehicle

Diagnostic Application An application that triggers certain vehicle

client.

*Description:* Provide various types of information for various purposes around vehicle

information, available software for update, etc.

«aapTriggers» «aapParticipates»

«aapParticipates»

«aapTriggers»

«aapTriggers»

• Currently no other campaign activation or campaign cancellation is executed, which might cause conflicts on any of the local instances

Adaptive Platform

«aapParticipates»

(Adaptive Platform, Classic Platform or 3rd-party platform).

campaign cancellation.

*Invariants:* None

OTA Client (from Actors)

Diagnostic Application (from Actors)

Vehicle Driver Interface (from Actors)

*Triggering Actors:*

Flashing Adapter (from Actors)

*Name:* Provide Vehicle Update Information

Architecture

unsolicited information related to vehicle package update, that may be displayed to

a human user (driver, ...).

Adaptive Platform.

an information request.

[Update and Configuration](#page-128-2) [Management](#page-128-2) is requested to provide specific information about software package update related information on

information about software package update related information on Classic Platform and / or 3rd-party platform.

services like verification of authenticity of

4

Update and Configuration

information request.

*Invariants:* • This use case is supposed to change no data at all.

related to an ongoing campaign.

Management

*Participating Actors:*

Vehicle Driver Interface An application that receives solicited or

Flashing Adapter Is requested to provide specific

Cryptography May provide specific cryptographic

*Preconditions:* • Triggering actors have subscribed successfully to call service method for

*Postconditions:* • Data obtained may have a limited (even very short) validity, e.g., those

**Table 10.39: Use-Case Provide Vehicle Update Information**

193 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

This chapter shows the original design approach of the AUTOSAR Adaptive Platform for implementing selected use cases. The presented use cases currently cover just a small part of the functionality of the AUTOSAR Adaptive Platform. More use cases will be added in future versions of this document. Please note that individual implementations of the AUTOSAR Adaptive Platform may always choose a different design internally. Thus, interaction partners, the type of messages, and their order may differ. Implementation-specific messages are denoted with the stereotype [aapInfor](#page-28-3)[mative](#page-28-3). All default scenarios show a successful execution of the respective use case.

<span id="page-193-3"></span>**11.1.1.1.1 Scenario: Start Adaptive Platform with Supervision of Adaptive Ap-**

194 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-193-0"></span>**11 Runtime View**

<span id="page-193-1"></span>**11.1 Runtime**

<span id="page-193-2"></span>**11.1.1 Execution Management**

**11.1.1.1 Start Adaptive Platform**

**plications**

Other scenarios show error cases or alternate cases.

Architecture

:Adaptive Application

Initialize()

:WatchdogInterface

«aapInformative» performSupervision()

AliveNotification()

AliveNotification()

ReportCheckpoint()

:Operating System

opt

**tions**

opt

exec() «aapInformative»

exec() «aapInformative»

exec() «aapInformative»

main() «aapInformative»

«aapFunctionalCluster» :Execution Management

SetState(Startup)

main() «aapInformative»

ReportExecutionState(kRunning): Result

main() «aapInformative» «aapFunctionalCluster» :State Management

enable()

ReportExecutionState(kRunning): Result

<span id="page-194-0"></span>ref Change Function Group State (Running)

GetInitialMachineStateTransitionResult()

«aapFunctionalCluster» :Platform Health Management

loop Supervision Loop

Offer()

ReportExecutionState(kRunning): Result

**Figure 11.1: Scenario: Start Adaptive Platform with Supervision of Adaptive Applica-**

Figure [11.1](#page-194-0) shows the default scenario for [Start Adaptive Platform](#page-161-2) with an supervision of Adaptive Applications. It therefore includes the startup of [Platform](#page-123-2) [Health Management](#page-123-2) that performs supervision and the startup of an Adaptive Appli-

During the preceding startup of the Machine the [Operating System](#page-23-3) performs initialization steps in an implementation-specific way. These steps include starting any middleware related to the [Operating System](#page-23-3), including device-drivers and services

195 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

cation that is supervised as part of the Startup Machine Function Group State.

main() «aapInformative» Architecture

AUTOSAR AP R24-11

«aapFunctionalCluster» :Core

handling low-level middleware. The AUTOSAR Adaptive Platform demands that the [Watchdog](#page-23-4) is enabled prior to the startup of the AUTOSAR Adaptive Platform, for example, the [Watchdog](#page-23-4) could already be enabled by the Bootloader or the [Operat-](#page-23-3)

[Execution Management](#page-46-3) is started by the [Operating System](#page-23-3) as the first process of the AUTOSAR Adaptive Platform. [Execution Management](#page-46-3) then controls the startup of the AUTOSAR Adaptive Platform by activating the standardized Function Group State called Startup of the Machine Function Group State. This triggers the start of additional processes that are configured to run in the Startup state. It is mandatory that [State Management](#page-51-1) is part of the Startup state. Other processes of the AUTOSAR Adaptive Platform, for example [Platform Health Management](#page-123-2) and application processes may also be part of the Startup state (see Figure [11.1\)](#page-194-0).

[Platform Health Management](#page-123-2) is responsible to service the [Watchdog](#page-23-4). Thus, the time between enabling the [Watchdog](#page-23-4) during the start of the Machine and the start of [Platform Health Management](#page-123-2) needs to be less than the [Watchdog](#page-23-4) timeout. The

After the Startup state has been reached, [State Management](#page-51-1) takes over control

<span id="page-195-0"></span>**11.1.1.2.1 Scenario: Shutdown Adaptive Platform with Supervision of Adaptive**

Change Function Group State (Shutdown)

SIGTERM()

SIGTERM()

SIGTERM()

<span id="page-195-1"></span>**Figure 11.2: Scenario: Shutdown Adaptive Platform with Supervision of Adaptive Appli-**

196 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalCluster» :Platform Health Management

exec() «aapInformative»

:Operating System

shutdownApp

main() «aapInformative»

shutdown() «aapInformative»

SIGTERM()

[ing System](#page-23-3).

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

Figure [11.2](#page-195-1) shows the default scenario for [Shutdown Adaptive Platform](#page-162-0) with a supervision of Adaptive Applications. It therefore includes the shutdown of [Platform](#page-123-2)

The shutdown is triggered by [State Management](#page-51-1) by requesting the standardized Machine Function Group State called Shutdown. In general, it is assumed that the only processes configured to run in the Shutdown state are [Execution Man](#page-46-3)[agement](#page-46-3), [State Management](#page-51-1), and an application that issues a shutdown request towards the [Operating System](#page-23-3) (shutdownApp in Figure [11.2\)](#page-195-1). That application is usually specific for the [Operating System](#page-23-3) and/or project and therefore not an Adaptive Application. The use of an external application that performs the shutdown keeps [Execution Management](#page-46-3) free from project-specific functionality. [Execution](#page-46-3) [Management](#page-46-3) will perform an orderly shutdown of the other running application and platform processes (including [Platform Health Management](#page-123-2)) before starting the application process that issues a shutdown request towards the [Operating Sys](#page-23-3)[tem](#page-23-3). The [Operating System](#page-23-3) terminates the remaining processes of the AUTOSAR Adaptive Platform (i.e. [State Management](#page-51-1), [Execution Management](#page-46-3)) and shuts

197 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Health Management](#page-123-2) that performs supervision.

down the Machine in an implementation-specific way.

<span id="page-196-0"></span>**11.1.1.3.1 Scenario: Change Function Group State**

**11.1.1.3 Change Function Group State**

Architecture

«aapFunction... :Core

ReportCheckpoint()

«aapFunctionalClust... :State Management

Manifest.

SetState(FunctionGroupState)

«aapFunctionalClust... :Execution Management

loop Terminate obsolete Processes

loop Start Processes

:Operating System

SIGTERM()

«aapInformative» determineProcessesToStart()

exec() «aapInformative»

or that have a different [StateDependentStartupConfig](#page-249-0).

«aapInformative» determineObsoleteProcesses()

old: Adaptive Application 0..\*

startStateTransition(old, new) «aapInformative»

Deinitialize()

Initialize()

processTerminating(process) «aapInformative»

new: Adaptive Application 0..\*

processStarted(process, timestamp) «aapInformative»

main() «aapInformative»

<span id="page-197-0"></span>**Figure 11.3: Scenario: Change Function Group State**

Figure [11.3](#page-197-0) shows the default scenario for [Change Function Group State](#page-162-1). The scenario is triggered by [State Management](#page-51-1). [Execution Management](#page-46-3) will terminate all processes that are not part of the requested target Function Group State

Just before terminating a process (with a SIGTERM signal), [Execution Manage](#page-46-3)[ment](#page-46-3) notifies [Platform Health Management](#page-123-2) that will stop all supervisions of the process. Consequently, [State Management](#page-51-1) will not receive any information about failed supervisions during the shutdown of the process. The shutdown is monitored by [Execution Management](#page-46-3) by means of [StartupConfig](#page-248-0).[timeout](#page-248-1) configured in the

Afterwards, [Execution Management](#page-46-3) starts the processes of the target Function Group State in the order imposed by their [StateDependentStartupConfig](#page-249-0). When a processes reports its execution state as kRunning, [Execution Manage](#page-46-3)[ment](#page-46-3) notifies [Platform Health Management](#page-123-2) to start Alive Supervision for

198 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ReportExecutionState(kRunning)

Architecture

«aapInformative» stopSupervision()

«aapInformative» startAliveSupervision()

AUTOSAR AP R24-11

«aapFunctionalClust... :Platform Health Management

«aapFunctionalCluster» :Execution Management

«aapInformative» determineDesiredFGSate(): desiredState

SetState(desiredState)

«aapInformative» handleNewFGState()

that process. Other kinds of supervisions (Deadline Supervision, and Logical

«aapFunctionalCluster» :State Management

**Figure 11.4: Scenario: Change System State**

Figure [11.4](#page-198-3) shows the default scenario for [Change System State](#page-164-0). An [Adaptive](#page-22-5) [Application](#page-22-5) changes a field in the [TriggerIn](#page-52-2) service interface. Alternatively, the [TriggerInOut](#page-52-3) interface may be used (not shown). Based on the new input data, [State Management](#page-51-1) determines a new desired system state, that is a set of desired Function Group States, and requests these Function Group States from

After the new system state has been reached, [State Management](#page-51-1) updates the fields

199 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

in the [TriggerOut](#page-52-4) (and [TriggerInOut](#page-52-3), not shown) interfaces accordingly.

Supervision) are started when the first checkpoint is reported for them.

<span id="page-198-3"></span>TriggerOut\_{StateGroup}::notify(value)

TriggerIn\_{StateGroup}::Set(value)

<span id="page-198-0"></span>**11.1.2 State Management**

**11.1.2.1 Change System State**

<span id="page-198-1"></span>**11.1.2.1.1 Scenario: Change System State**

app: Adaptive Application

[Execution Management](#page-46-3) by calling [SetState\(\)](#page-48-3).

<span id="page-198-2"></span>**11.1.2.1.2 Scenario: Reject Trigger Input**

Architecture

{desiredState = currentState}

«aapFunctionalCluster» :Execution Management

Change System State

determineDesiredFGState(): desiredState

«aapInformative» determineDesiredFGState(): desiredState

app: Adaptive Application

is taken by [State Management](#page-51-1).

**11.1.2.2 Recover from Supervision Failure**

<span id="page-199-0"></span>**11.1.2.2.1 Scenario: Recover by System State Change**

supervisionFailed()«aapInformative»

«aapFunctionalCluster» :Platform Health Management

TriggerIn\_{StateGroup}::Set(value)

«aapFunctionalCluster» :State Management

<span id="page-199-1"></span>**Figure 11.5: Scenario: Reject Trigger Input**

Figure [11.5](#page-199-1) shows an alternate scenario of [Change System State](#page-164-0). An [Adaptive](#page-22-5) [Application](#page-22-5) changes a field in the or [TriggerIn](#page-52-2) (alternatively [TriggerInOut](#page-52-3)) service interface. Despite the new input data, [State Management](#page-51-1) determines that the current system state is still the desired system state. Therefore, no further action

> «aapFunctionalCluster» :State Management

RecoveryHandler() «aapInformative»

**Figure 11.6: Scenario: Recover by System State Change**

Figure [11.6](#page-199-2) shows the default scenario for [Recover from Supervision Failure](#page-164-1). After a supervision failure has been detected by [Platform Health Management](#page-123-2), [Platform Health Management](#page-123-2) notifies [State Management](#page-51-1) by invoking the callback method [RecoveryHandler\(\)](#page-125-4). [State Management](#page-51-1) then determines a new desired state (which may be the same as the current state) and requests corresponding

200 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-199-2"></span>ref

Function Group State transitions from [Execution Management](#page-46-3).

«aapInformative» handleFailedSupervision()

Offer()

Architecture

:WatchdogInterface

<span id="page-200-2"></span>**11.1.2.2.2 Scenario: Recover by Watchdog Reset**

gering a Watchdog reset.

<span id="page-200-0"></span>**11.2 Communication**

<span id="page-200-1"></span>**11.2.1 Raw Data Stream**

**11.2.1.1 Send Raw Data Stream**

<span id="page-200-3"></span>**11.2.1.1.1 Scenario: Send IEEE1722 Stream**

«aapFunctionalCluster» :Platform Health Management

supervisionFailed()«aapInformative»

<span id="page-200-4"></span>:kSMCanNotHandleRecovery

RecoveryHandler()

«aapInformative» handleFailedSupervision()

Offer()

«aapFunctionalCluster» :State Management

FireWatchdogReaction()

**Figure 11.7: Scenario: Recover by Watchdog Reset**

Figure [11.7](#page-200-4) shows an alternate scenario for [Recover from Supervision Fail](#page-164-1)[ure](#page-164-1). After a supervision failure has been detected by [Platform Health Manage](#page-123-2)[ment](#page-123-2), [Platform Health Management](#page-123-2) notifies [State Management](#page-51-1) by invoking the call-back method [RecoveryHandler\(\)](#page-125-4). In this scenario, [State Management](#page-51-1) cannot handle the failure and returns the error code kSMCanNotHandleRecovery from the call-back. [Platform Health Management](#page-123-2) then handles this failure by trig-

201 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

:IEEE1722RawDataStreamProducer

:Adaptive Application

loop Write Data

<span id="page-201-0"></span>**11.2.1.1.2 Scenario: Send IP Stream**

:RawDataStreamClient

Client: Adaptive Application

Create()

loop Write Data

WriteData()

Shutdown()

Connect()

Create()

<span id="page-201-1"></span>Shutdown()

**Figure 11.8: Scenario: Send IEEE1722 Stream**

Figure [11.8](#page-201-1) shows the scenario for [Send Raw Data Stream](#page-165-2) that makes use of the IEEE1722 protocol. The [Adaptive Application](#page-22-5) needs to connect to an IEEE1722 stream using [Connect\(\)](#page-74-1). Afterwards, the [Adaptive Application](#page-22-5) may transmit any number of datagrams by calling [WriteData\(\)](#page-74-2). If the stream is no longer needed, the [Adaptive Application](#page-22-5) may shutdown the connection using [Shutdown\(\)](#page-74-3).

Client Server

 - - 

> -

Connect() WaitForConnection()

SYN-ACK() «aapInformative»

SYN() «aapInformative»

ACK() «aapInformative»

<span id="page-201-2"></span>ACK() «aapInformative»

**Figure 11.9: Scenario: Send IP Stream**

202 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

FIN() «aapInformative»

ACK() «aapInformative»

FIN() «aapInformative»

data() «aapInformative»

 -

 -- --

 

 

 
-

--

 

 -

- -- -

-- 

 - - -

:RawDataStreamServer

--

-- -

 
-

 -- 

 -

 - - 

ReadData()

 - -- -

 -

 -

 

 --

WriteData()

Architecture

AUTOSAR AP R24-11

Server: Adaptive Application

Create()

Figure [11.9](#page-201-2) shows the scenario for [Send Raw Data Stream](#page-165-2) that makes use of an IP-based protocol (i.e., TCP or UDP). The Client [Adaptive Application](#page-22-5) needs to connect to a Server using [Connect\(\)](#page-72-2). If TCP is configured as a protocol, the underlying TCP connection will be established with the Server. Afterwards, the Client [Adaptive Application](#page-22-5) may transmit data to the Server by calling [WriteData\(\)](#page-72-3). The Server [Adaptive Application](#page-22-5) may receive the data transmitted by the Client by calling [ReadData\(\)](#page-73-1). The segmentation of data is handled internally. Please note that Client and Server are both able to receive and transmit via the same stream for some types of protocol configurations (e.g., TCP). If the stream is no longer needed, the Client [Adaptive Application](#page-22-5) may shutdown the connection using [Shutdown](#page-72-4)

:IEEE1722RawDataStreamConsumer

[\(\)](#page-72-4).

[down\(\)](#page-73-4).

**11.2.1.2 Receive Raw Data Stream**

<span id="page-202-0"></span>**11.2.1.2.1 Scenario: Receive IEEE1722 Stream**

:Adaptive Application

Create()

loop Read Data

<span id="page-202-1"></span>**11.2.1.2.2 Scenario: Receive IP Stream**

<span id="page-202-2"></span>Shutdown()

**Figure 11.10: Scenario: Receive IEEE1722 Stream**

Figure [11.10](#page-202-2) shows the scenario for [Receive Raw Data Stream](#page-166-0) that makes use of the IEEE1722 protocol. The [Adaptive Application](#page-22-5) needs to connect to an IEEE1722 stream using [Connect\(\)](#page-73-2). Afterwards, the [Adaptive Application](#page-22-5) may receive any number of datagrams by calling [ReadData\(\)](#page-73-3). If the stream is no longer needed, the [Adaptive Application](#page-22-5) may shutdown the connection using [Shut-](#page-73-4)

203 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ReadData()

Connect()

Architecture

:RawDataStreamServer

--

-- -

 
-

 -- 

 -

 - - 

WriteData()

 - -- -

 -

 -

 

 --

Client Server

 - - 

> -

Connect() WaitForConnection()

SYN-ACK() «aapInformative»

ACK() «aapInformative»

SYN() «aapInformative»

ACK() «aapInformative»

FIN() «aapInformative»

data() «aapInformative»

FIN() «aapInformative»

<span id="page-203-1"></span>ACK() «aapInformative»

**Figure 11.11: Scenario: Receive IP Stream**

Figure [11.11](#page-203-1) shows the scenario for [Receive Raw Data Stream](#page-166-0) that makes use of an IP-based protocol (i.e., TCP or UDP). The Client [Adaptive Application](#page-22-5) needs to connect to a Server using [Connect\(\)](#page-72-2). If TCP is configured as a protocol, the underlying TCP connection will be established with the Server. Afterwards, the Server [Adap](#page-22-5)[tive Application](#page-22-5) transmits data by calling [WriteData\(\)](#page-73-5). The Client [Adaptive](#page-22-5) [Application](#page-22-5) may receive the data transmitted by the Server by calling [ReadData\(\)](#page-72-5) [.](#page-72-5) The segmentation of data is handled internally. Please note that Client and Server are both able to receive and transmit via the same stream for some types of protocol configurations (e.g., TCP). If the stream is no longer needed, the Client [Adaptive](#page-22-5)

This section shows interactions for Time Synchronization Master (see Section [11.2.2.1\)](#page-204-2)

204 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Application](#page-22-5) may shutdown the connection using [Shutdown\(\)](#page-72-4).

and Time Synchronization Slave (see Section [11.2.2.2\)](#page-204-3).

 -

 -- --

 

 

 
-

--

 

 -

- -- -

-- 

 - - -

Client: Adaptive Application

Create()

loop Read Data

Shutdown()

<span id="page-203-0"></span>**11.2.2 Time Synchronization**

ReadData()

:RawDataStreamClient

Architecture

AUTOSAR AP R24-11

Server: Adaptive Application

Create()

«aapFunctionalCluster» Slave 2: Time Synchronization

<span id="page-204-2"></span>**11.2.2.1 Time Synchronization Master**

<span id="page-204-0"></span>**11.2.2.1.1.1 Scenario: Set Value Of Time Base**

:Adaptive Application «aapFunctionalCluster»

SetTime()

Master: Time Synchronization

time value with all other connected Time Synchronization Slaves.

:Adaptive Application «aapFunctionalCluster»

GetTimeWithStatus(): SynchronizedTimeBaseStatus

<span id="page-204-5"></span>GetCreationTime()

Slave: Time Synchronization

**Figure 11.13: Scenario: Get Value of Time Base**

Figure [11.13](#page-204-5) shows the default scenario for [Get Value of Time Base](#page-168-1). The Time Synchronization Slave already knows the current time due to a prior synchronization message from Time Synchronization Master. Once the [Adaptive Application](#page-22-5) calls the method [GetTimeWithStatus\(\)](#page-80-1), the Time Synchronization Slave provides

205 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

sync()

<span id="page-204-4"></span>sync()

**Figure 11.12: Scenario: Set Value Of Time Base**

Figure [11.12](#page-204-4) shows the default scenario for [Set Value Of Time Base](#page-167-2). The [Adap](#page-22-5)[tive Application](#page-22-5) sets a value for the Time Base in Time Synchronization Master by calling [SetTime\(\)](#page-79-2). Then, Time Synchronization Master distributes the updated

«aapFunctionalCluster» Slave 1: Time Synchronization

sync()

«aapFunctionalCluster» Master: Time Synchronization

**11.2.2.1.1 Set Value of Time base**

<span id="page-204-3"></span>**11.2.2.2 Time Synchronization Slave**

<span id="page-204-1"></span>**11.2.2.2.1.1 Scenario: Get Value Of Time Base**

**11.2.2.2.1 Get Value of Time base**

Architecture

«aapFunctionalCluster» Master: Time Synchronization

«aapInformative» handleUserDataChanged()

«aapInformative» handleLeapJump()

sync()

«aapInformative» handleSynchronizationStatus()

an [SynchronizedTimeBaseStatus](#page-81-1) object that reflects the time ([GetCreation-](#page-81-3)[Time\(\)](#page-81-3)) and the synchronization status ([GetSynchronizationStatus\(\)](#page-81-4)) when

> «aapFunctionalCluster» Slave: Time Synchronization

that object was created.

cases can occur:

2. A leap jump was detected.

**11.2.2.2.2 Receive Notification**

<span id="page-205-0"></span>**11.2.2.2.2.1 Scenario: Receive Notification**

Consumer: Adaptive Application

alt

[Leap Jump]

[User Data Changed]

InvokeStatusFlagNotifier()

<span id="page-205-1"></span>UnregisterStatusChangeNotifier()

**Figure 11.14: Scenario: Receive Notification**

Figure [11.14](#page-205-1) shows the default scenario for [Receive Notification](#page-169-1). A notifier must be registered with the Time Synchronization Slave by calling [RegisterSta](#page-80-2)[tusChangeNotifier\(\)](#page-80-2) as a precondition for [Adaptive Application](#page-22-5) to be able to receive a notification. The Time Synchronization Slave has the current time available thanks to the synchronization from the Time Synchronization Master. Then, one of 3

After the occurrence one of these 3 cases, the Time Synchronization Slave informs the [Adaptive Application](#page-22-5) about the change by invoking the call-back function. If the

206 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

1. The synchronization status changed in Time Synchronization Slave.

3. The user data associated with the time base changed.

[Synchronization status changed]

RegisterStatusChangeNotifier()

Architecture

[Adaptive Application](#page-22-5) no longer wants to receive notifications it may unregister

«aapFunctionalCluster» :Persistency

[Redundancy enabled in Manifest]

alt

ref

alt

ref

loop

line= ReadLine()

alt

<span id="page-206-3"></span>**Figure 11.15: Scenario: Read Persistent Data from File**

Figure [11.15](#page-206-3) shows the default scenario for [Read Persistent Data from File](#page-171-1). The [Adaptive Application](#page-22-5) needs to open a [FileStorage](#page-86-0) by calling [Open-](#page-86-2)[FileStorage\(\)](#page-86-2). Afterwards, the [Adaptive Application](#page-22-5) needs to open an individual file by calling [OpenFileReadOnly\(\)](#page-86-3) or [OpenFileReadWrite\(\)](#page-86-4) depending [i](#page-22-5)f the [Adaptive Application](#page-22-5) needs to write data to the file as well. Then, the

207 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

:Operating System

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Detect and Correct Data Errors

open() «aapInformative»

Initialize Cipher

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

ProcessBlock()

read() «aapInformative» «aapFunctionalCluster» :Cryptography

by calling the method [UnregisterStatusChangeNotifier\(\)](#page-81-5).

<span id="page-206-0"></span>**11.3 Storage**

<span id="page-206-1"></span>**11.3.1 Persistency**

:Adaptive Application

loop

[not readAccessor.IsEof()]

**11.3.1.1 Read Persistent Data from File**

<span id="page-206-2"></span>**11.3.1.1.1 Scenario: Read Persistent Data from File**

readAccessor= OpenFileReadOnly(): ReadAccessor

OpenFileStorage(): FileStorage

Architecture

«aapFunctionalCluster» :Cryptography

[Adaptive Application](#page-22-5) can read data via the methods provided by [ReadAcces-](#page-87-1)

If enabled in the Manifest, [Persistency](#page-85-2) will detect and try to correct data errors when reading from a file. If the file or [FileStorage](#page-86-0) is configured to use encryption,

:Operating System

Detect and Correct Data Errors

<span id="page-207-1"></span>**Figure 11.16: Scenario: Read Persistent Data with Unique ID**

Figure [11.16](#page-207-1) shows the default scenario for [Read Persistent Data with](#page-172-1) [Unique ID](#page-172-1). The [Adaptive Application](#page-22-5) needs to open a [KeyValueStorage](#page-88-0) by calling [OpenKeyValueStorage\(\)](#page-88-2). Then, the [Adaptive Application](#page-22-5) can read

If enabled in the Manifest, [Persistency](#page-85-2) will detect and try to correct data errors when reading data. If the individual key or [KeyValueStorage](#page-88-0) is configured to use

208 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

open() «aapInformative» read() «aapInformative»

[Redundancy enabled in the Manifest]

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Initialize Cipher

ProcessBlock()

the contents of the file will be transparently decrypted during read.

<span id="page-207-0"></span>**11.3.1.2.1 Scenario: Read Persistent Data with Unique ID**

ref

alt

GetValue(key)

data associated to a key by calling [GetValue\(\)](#page-89-1).

encryption, data will be transparently decrypted during read.

OpenKeyValueStorage(): KeyValueStorage

alt

ref

«aapFunctionalCluster» :Persistency

[sor](#page-87-1) either as binary data or text data.

:Adaptive Application

**11.3.1.2 Read Persistent Data with Unique ID**

Architecture

«aapFunctionalCluster» :Cryptography

**11.3.1.3 Store Persistent Data in File**

:Adaptive Application

<span id="page-208-0"></span>**11.3.1.3.1 Scenario: Store Persistent Data in File**

alt

OpenFileWriteOnly(): ReadWriteAccessor

OpenFileStorage(): FileStorage

ref

alt

WriteText()

alt

<span id="page-208-1"></span>ref

[ReadWriteAccessor](#page-87-2) either as binary data or text data.

[Redundancy enabled in Manifest]

«aapFunctionalCluster» :Persistency

:Operating System

Initialize Cipher

ProcessBlock()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

open() «aapInformative»

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Store Redundant Data

**Figure 11.17: Scenario: Store Persistent Data in File**

Figure [11.17](#page-208-1) shows the default scenario for [Store Persistent Data in File](#page-174-1). The [Adaptive Application](#page-22-5) needs to open a [FileStorage](#page-86-0) by calling [Open-](#page-86-2)[FileStorage\(\)](#page-86-2). Afterwards, the [Adaptive Application](#page-22-5) needs to open an individual file for writing by calling [OpenFileWriteOnly\(\)](#page-86-5) or [OpenFileReadWrite](#page-86-4) [\(\)](#page-86-4) depending if the [Adaptive Application](#page-22-5) needs to read data from the file as well. Then, the [Adaptive Application](#page-22-5) can store data via the methods provided by

If enabled in the Manifest, [Persistency](#page-85-2) stores redundant data to detect and correct errors when reading from a file later. If the file or [FileStorage](#page-86-0) is configured to use encryption, data will be encrypted before it is written to the underlying storage.

209 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

write() «aapInformative» Architecture

«aapFunctionalCluster» :Cryptography

**11.3.1.4 Store Persistent Data with Unique ID**

:Adaptive Application

persistent storage.

to the underlying storage.

**11.3.1.5 Get Storage Size**

<span id="page-209-1"></span>**11.3.1.5.1 Scenario: Get FileStorage Size**

<span id="page-209-0"></span>**11.3.1.4.1 Scenario: Store Persistent Data with Unique ID**

alt

SyncToStorage() SetValue()

OpenKeyValueStorage(): KeyValueStorage

ref

alt

<span id="page-209-2"></span>ref

[Redundancy enabled in Manifest]

«aapFunctionalCluster» :Persistency

:Operating System

Initialize Cipher

ProcessBlock()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

open() «aapInformative»

Store Redundant Data

**Figure 11.18: Scenario: Store Persistent Data with Unique ID**

Figure [11.18](#page-209-2) shows the default scenario for [Store Persistent Data with](#page-175-1) [Unique ID](#page-175-1). The [Adaptive Application](#page-22-5) needs to open a [KeyValueStorage](#page-88-0) by calling [OpenKeyValueStorage\(\)](#page-88-2). Then, the [Adaptive Application](#page-22-5) can store data associated to a key by calling [SetValue\(\)](#page-89-2). The data is updated in memory by calling [SetValue\(\)](#page-89-2) but not written to persistent storage. The [Adaptive Ap](#page-22-5)[plication](#page-22-5) needs to call [SyncToStorage\(\)](#page-89-4) to write one or more such changes to

If enabled in the Manifest, [Persistency](#page-85-2) stores redundant data to detect and correct errors when reading from a [KeyValueStorage](#page-88-0) later. If the key or [KeyVal](#page-88-0)[ueStorage](#page-88-0) is configured to use encryption, data will be encrypted before it is written

210 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

write() «aapInformative» Architecture

«aapFunctionalCluster» :Persistency

«aapFunctionalCluster» :Persistency

:Adaptive Application

[FileStorageSize\(\)](#page-86-6) to determine the current size.

<span id="page-210-2"></span>**11.3.1.5.2 Scenario: Get KeyValueStorage Size**

:Adaptive Application

[ValueStorageSize\(\)](#page-88-3) to determine the current size.

<span id="page-210-0"></span>**11.4 Security**

<span id="page-210-1"></span>**11.4.1 Firewall**

**11.4.1.1 Switch Firewall State**

<span id="page-210-3"></span>**11.4.1.1.1 Scenario: Switch Firewall State**

<span id="page-210-4"></span>:Operating System GetCurrentFileStorageSize()

**Figure 11.19: Scenario: Get FileStorage Size**

Figure [11.19](#page-210-4) shows the scenario of the use case [Get Storage Size](#page-176-2) in case of a [FileStorage](#page-86-0). The [Adaptive Application](#page-22-5) needs to call [GetCurrent-](#page-86-6)

> <span id="page-210-5"></span>:Operating System GetCurrentKeyValueStorageSize()

**Figure 11.20: Scenario: Get KeyValueStorage Size**

Figure [11.20](#page-210-5) shows the scenario of the use case [Get Storage Size](#page-176-2) in case of a [KeyValueStorage](#page-88-0). The [Adaptive Application](#page-22-5) needs to call [GetCurrentKey-](#page-88-3)

211 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

getSize() «aapInformative»

getSize() «aapInformative» Architecture

:Operating System

«aapFunctionalCluster» :Intrusion Detection System Manager

<span id="page-211-2"></span>ReportEvent()

«aapInformative» raiseSecurityEvent()

**Figure 11.22: Scenario: Report Security Event**

Figure [11.22](#page-211-2) shows the default scenario for [Report Security Event](#page-178-0). The [Op](#page-23-3)[erating System](#page-23-3) (or another component that implements the actual firewall) reports that a packet has been blocked by a specific rule to the [Firewall](#page-122-1). If a Security Event has been configured for that rule in the Manifest, the [Firewall](#page-122-1) will create a corresponding Security Event and report it to [Intrusion Detection System](#page-117-1) [Manager](#page-117-1) by calling [ReportEvent\(\)](#page-118-2). [Intrusion Detection System Manager](#page-117-1)

212 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

:Adaptive Application

the [Operating System](#page-23-3)).

**11.4.1.2 Report Security Event**

<span id="page-211-0"></span>**11.4.1.2.1 Scenario: Report Security Event**

:Operating System

will then handle the Security Event accordingly.

«aapInformative» packetBlocked()

handlePacketBlocked() «aapInformative»

«aapFunctionalCluster» :Firewall

<span id="page-211-1"></span>[foreach FirewallRule]

**Figure 11.21: Scenario: Switch Firewall State**

Figure [11.21](#page-211-1) shows the default scenario for [Switch Firewall State](#page-177-2). The [Adap](#page-22-5)[tive Application](#page-22-5) triggers the state switch by calling [SwitchFirewallState\(\)](#page-122-2) [.](#page-122-2) The [Firewall](#page-122-1) will then apply the [FirewallRule](#page-242-0)s configured for the request state in an implementation-specific way (e.g., using tools provided with the TCP/IP stack of

> «aapFunctionalCluster» :Firewall

applyRule() «aapInformative»

loop

SwitchFirewallState()

Architecture

«aapFunctionalCluster» :Platform Health Management

checkSupervisions()

loop «aapInformative»

**Figure 11.23: Scenario: Manage Watchdog**

Figure [11.23](#page-212-4) shows the default scenario for [Manage Watchdog](#page-179-2). [Platform Health](#page-123-2) [Management](#page-123-2) regularly checks its supervisions. [Platform Health Management](#page-123-2) also calls the method [AliveNotification\(\)](#page-126-3) cyclically in order to report aliveness

213 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-212-4"></span>AliveNotification()

:Watchdog

<span id="page-212-0"></span>**11.5 Safety**

to the [Watchdog](#page-23-4).

**11.5.1.2 Report Supervision Failure**

<span id="page-212-3"></span>**11.5.1.2.1 Scenario: Report Supervision Failure**

<span id="page-212-1"></span>**11.5.1 Platform Health Management**

<span id="page-212-2"></span>**11.5.1.1.1 Scenario: Manage Watchdog**

**11.5.1.1 Manage Watchdog**

Architecture

-

:Watchdog

 

 

 

 

 

> 

 

«aapFunctionalCluster» :Platform Health Management

[watchdog reaction requested]

alt [action handled]

ReportCheckpoint(wrongCheckpointId)

[timeout]

[gReaction\(\)](#page-126-4) to perform a restart of the Machine.

disable further invocations of [RecoveryHandler\(\)](#page-125-4).

**11.5.1.3 Recover from Critical Supervision Failure**

**Management**

:Adaptive Application

register for notifications.

«aapFunctionalCluster» :State Management

Offer()

StopOffer()

FireWatchdogReaction()

FireWatchdogReaction()

<span id="page-213-1"></span>**Figure 11.24: Scenario: Report Supervision Failure**

Figure [11.24](#page-213-1) illustrates the default scenario for [Report Supervision Failure](#page-179-3). As a precondition, [State Management](#page-51-1) needs to call the method [Offer\(\)](#page-125-5) in order to

Whenever [Platform Health Management](#page-123-2) detects a supervision failure it notifies [State Management](#page-51-1) by invoking the callback method [RecoveryHandler\(\)](#page-125-4). If the call to [State Management](#page-51-1) does not return within the timeout configured in the Manifest, [Platform Health Management](#page-123-2) needs to call the method [FireWatchdo-](#page-126-4)

During its shutdown [State Management](#page-51-1) needs to call the method [StopOffer\(\)](#page-125-6) to

<span id="page-213-0"></span>**11.5.1.3.1 Scenario: Recover from Critical Supervision Failure in Execution**

214 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

:kFireWatchdogReaction

RecoveryHandler()

«aapInformative» handleSupervisionFailure()

:kActionHandled

Architecture

-

 

 

 

 

 

> 

 

«aapFunctionalCluster» :Platform Health Management

FireWatchdogReaction()

<span id="page-214-2"></span>**Figure 11.25: Scenario: Recover from Critical Supervision Failure in Execution Manage-**

The figure [11.25](#page-214-2) shows a scenario for [Report Supervision Failure](#page-179-3) that handles recovery from a critical supervision failure in [Execution Management](#page-46-3). Such failures are considered as critical failures because [Execution Management](#page-46-3) is required to recover from supervision failures. Thus, a supervision failure in [Execution](#page-46-3) [Management](#page-46-3) results in [Platform Health Management](#page-123-2) calling the method [Fire-](#page-126-4)

<span id="page-214-0"></span>**11.5.1.3.2 Scenario: Recover from Critical Supervision Failure in State Manage-**

FireWatchdogReaction()

<span id="page-214-3"></span>**Figure 11.26: Scenario: Recover from Critical Supervision Failure in State Management**

The figure [11.26](#page-214-3) shows a scenario for [Report Supervision Failure](#page-179-3) that handles recovery from a critical supervision failure in [State Management](#page-51-1). Such failures are considered as critical failures because [State Management](#page-51-1) is required to recover from supervision failures. Thus, a supervision failure in [State Management](#page-51-1) results in [Platform Health Management](#page-123-2) calling the method [FireWatchdogReaction](#page-126-4)

215 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapInformative» handleSupervisionFailure()

:Watchdog

-

 

 

 

 

 

> 

 

«aapFunctionalCluster» :Platform Health Management

«aapInformative» handleSupervisionFailure()

«aapFunctionalCluster» :Watchdog

ReportCheckpoint(wrongCheckpointId)

[WatchdogReaction\(\)](#page-126-4) to perform a restart of the Machine.

ReportCheckpoint(wrongCheckpointId)

«aapFunctionalCluster» :State Management

[\(\)](#page-126-4) to perform a restart of the Machine.

<span id="page-214-1"></span>**11.5.1.4.1 Scenario: Report Checkpoint**

**11.5.1.4 Report Checkpoint**

**ment**

:Execution Management

**ment**

Architecture

«aapFunctionalCluster» :Intrusion Detection System Manager

:Adaptive Application «aapFunctionalCluster»

ReportCheckpoint()

alt [access granted]

depending on the type of the supervision mode.

[access denied]

:Platform Health Management

**Figure 11.27: Scenario: Report Checkpoint**

Figure [11.27](#page-215-0) shows the default scenario for [Report Checkpoint](#page-181-0). The [Adaptive](#page-22-5) [Application](#page-22-5) reports a checkpoint to [Platform Health Management](#page-123-2) by calling the method [ReportCheckpoint\(\)](#page-125-7). After that, [Platform Health Manage](#page-123-2)[ment](#page-123-2) checks if the [Adaptive Application](#page-22-5) is allowed to report the checkpoint. Then, [Platform Health Management](#page-123-2) handles the reported checkpoint internally

If access is denied, [Platform Health Management](#page-123-2) reports this event to [Intru-](#page-117-1)

216 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[sion Detection System Manager](#page-117-1) by calling the method [ReportEvent\(\)](#page-118-2).

«aapInformative» handleReportedCheckpoint()

«aapInformative» checkAccess()

<span id="page-215-0"></span>ReportEvent()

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

[Vehicle Update and Configuration Management](#page-133-1) allows to install and update software within an entire vehicle. The vehicle packages are transferred (over-the-air) by an application OTA Client to [Vehicle Update and Configuration Manage](#page-133-1)[ment](#page-133-1). [Vehicle Update and Configuration Management](#page-133-1) then controls the update process in the vehicle and distributes individual software packages to the Ma-

217 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«manifest»

«manifest»

<span id="page-216-0"></span>**12 Deployment View**

OTA Client

ments and a selection of relevant deployment scenarios.

«execut... OTA Client Application

«manifest»

chines and ECUs within a vehicle.

«device» ecu1: ECU

«executionEnviron... :Classic Platform

<span id="page-216-1"></span>**12.1 Vehicle Software Deployment**

Architecture

AUTOSAR AP R24-11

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

<span id="page-217-0"></span>**12.2 Deployment of Software Packages on a Machine**

-

 

«manifest»

Operating System

**Figure 12.2: Exemplary deployment of Software Packages on a Machine**

[Update and Configuration Management](#page-128-2) manages the software installed on a Machine using one or more Software Packages. The configuration of the contents of a Software Package is done in the Manifest by means of a Software Cluster. Software Cluster defines the enumeration attribute category with the values APPLICATION, PLATFORM, and PLATFORM\_CORE. Some rules apply on the use of the Software Cluster category and corresponding Software Packages which

For a Machine there shall exist exactly one Software Cluster with category PLATFORM\_CORE. The corresponding Platform Core Package needs to include all required core components provided by the Platform Vendor and Machine Vendor, for example the operating system, device drivers, and the required Functional Clusters of the Adaptive Platform (see Figure [12.2\)](#page-217-1). It is assumed that at least the Functional Clusters [Execution Management](#page-46-3), [State Management](#page-51-1), and [Update and Configuration Management](#page-128-2) are part of the Platform Core Package since they are required to install any additional Software Packages. However, the concrete extend of a Platform Core Package is vendor and/or project specific. A Platform Core Package cannot be removed. The Software Cluster with category PLATFORM\_CORE needs to be self-contained and therefore shall

Optional Functional Clusters of the Adaptive Platform may be distributed as part of any number of additional Software Clusters with category PLATFORM within Platform Packages. Such Software Clusters may depend on the the

218 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

<span id="page-217-1"></span>Bootloader / Hypervisor

are outlined in the following.

not have dependencies to other Software Clusters.

Multiplicity = 1

Multiplicity = \*

Architecture

AUTOSAR AP R24-11

user platformVendor machineVendor

**Legend**

«aapFunctionalCl... State Management daemon-based

«manifest» «manifest»

«aapFunctionalCl... Execution Management daemon-based

Software Cluster with category PLATFORM\_CORE (see Figure [12.2\)](#page-217-1). Platform

Application components should be distributed as part of additional Software Clusters with category APPLICATION within Application Packages. Such Software Clusters may depend on the on Software Clusters with any kind of category (see Figure [12.2\)](#page-217-1). Application Packages may be installed and removed

The Platform Core Package and Platform Packages shall include all required Functional Cluster daemons and their respective configuration (e.g., startup configuration). This frees applications (distributed as Application Packages) from tak-

219 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Packages may be installed and removed as needed.

ing care of the configuration of the platform.

as needed.

Architecture

<span id="page-219-0"></span>**13 Cross-cutting Concepts**

<span id="page-219-1"></span>**13.1 Overview of Platform Entities**

tions in the [\[9,](#page-10-10) manifest specification].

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

The AUTOSAR Adaptive Platform defines design entities that several Functional Clusters depend on. Figure [13.1](#page-219-2) provides an overview of these entities, their logical relationships, and the Functional Clusters that depend on them. For the sake of brevity, this overview uses simplifications and abstractions over the actual specifica-

> «aapFunctionalCluster» State Management

> > 2..\*

1 +executable

«aapFunctionalCluster» Platform Health Management

<span id="page-219-2"></span>**Figure 13.1: Overview of platform entities and their logical relationships**

A Software Package is a digitally signed package that can be installed/uninstalled via [Update and Configuration Management](#page-128-2). A Software Package contains exactly one Software Cluster (see Section [13.4](#page-220-2) for details). A Software Cluster refers to a set of Executables (and other files). The corresponding executable file then holds the executable code for the Machine that the AUTOSAR Adaptive Plat-

Additionally, a Software Cluster configuration collects a set of Processes (cf. Section [13.4\)](#page-220-2) and related entities. A Process refers to an Executable and provides different Startup Configuration values, for example parameters, a scheduling

220 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

Function Group

daemon-based

Executable Process

PhmSupervision Supervision Checkpoint

Function Group State

Architecture

AUTOSAR AP R24-11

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

During runtime, [State Management](#page-51-1) requests to enter a Function Group State from [Execution Management](#page-46-3). [Execution Management](#page-46-3) then terminates and

For safety-critical systems, [Platform Health Management](#page-123-2) performs supervision of Processes according to rules (logical sequence, deadlines) defined in PhmSupervisions. A PhmSupervision refers to a number of Supervision Checkpoints. During runtime, a process reports whenever it has reached such a checkpoint in its

A Function Group (meta-class [ModeDeclarationGroup](#page-243-1)) is (logically) made up a set of modeled Processes that provide a certain functionality. For example, a Function Group could be an application, or a service. A special Function Group is the Machine State that groups the Process of the AUTOSAR Adaptive Platform itself.

A Function Group State (meta-class [ModeDeclaration](#page-243-2)) defines which Processes of a Function Group with what configuration parameters shall be running or not. The Machine State (that refers to the Processes of the AUTOSAR Adaptive Platform itself) defines at least the following Function Group States: Off,

A Software Cluster configuration refers to a set of modeled Processes. Those Processes are (transitively) used by one or more Function Group(s). Hereby, a Function Group and its associated entities shall be part of only one Software Cluster. In other words, Function Groups that span several Software Clusters are invalid. A Software Cluster is packaged into one Software Package - the atomic installable/updateable unit managed by Update and Configuration Management. A Software Cluster may depend on other Software Clusters. Such dependencies are expressed by version constraints. Please note that a Software Cluster is only used to configure deployment aspects. A Software Clus-

221 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

A Function Group contains a set of Function Group States.

starts the Processes accordingly using the underlying [Operating System](#page-23-3).

to a Function Group.

<span id="page-220-0"></span>**13.2 Function Group**

<span id="page-220-1"></span>**13.3 Function Group State**

Startup, Shutdown, and Restart.

<span id="page-220-2"></span>**13.4 Software Cluster**

ter is not a runtime entity.

control flow.

Architecture

A Software Cluster may specify a diagnostic configuration ([DiagnosticCon](#page-241-1)[tributionSet](#page-241-1)). A [DiagnosticContributionSet](#page-241-1) specifies a single physical diagnostic address (and any number of functional addresses). All Software Clusters referencing the same [DiagnosticContributionSet](#page-241-1) belong to the same physical diagnostic address. The diagnostic configuration applies to Processes that are contained in a Software Cluster. That means, at runtime, any diagnostic event produced by those Processes will be associated with the diagnostic address. Please

An exemplary Software Cluster during application design is shown in Figure [13.2.](#page-221-0) The application Software Cluster(s) are modeled/configured in the same way as the platform Software Cluster by defining Function Groups with Function Group States and associating StartupConfigurations of Processes to them.

A Software Cluster serves as a grouping entity during application design. As a result, entities within a Software Cluster, in particular the Function Groups, do not need to have a unique (simple) name within the overall model because their path is still unique. This allows to design Software Clusters independently, for example,

refer to Section [13.11](#page-226-1) for further details on the diagnostic deployment.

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

<span id="page-221-0"></span>**Figure 13.2: Exemplary Software Cluster during application design**

222 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

From such a standardized model, an equivalent implementation-specific configuration for [Execution Management](#page-46-3) is derived that is used during runtime (see Figure [13.3\)](#page-222-0). That configuration advises [Execution Management](#page-46-3) to start and configure processes accordingly when a Function Group State is requested. Hereby, [Ex](#page-46-3)[ecution Management](#page-46-3) (logically) merges configurations contributed by all installed Software Packages. Other Functional Clusters that depend on configuration provided in the Manifests merge the configurations contributed by all installed Software Packages in the same way. Please also note that there is no corresponding

runtime entity for a Software Cluster (see Figure [13.3\)](#page-222-0).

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

An AUTOSAR Adaptive Platform vendor may deviate from this design guide but should provide additional countermeasures to keep [Adaptive Application](#page-22-5)s portable.

223 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-222-0"></span>Configuration

- -

 -

process.

 - Architecture

The AUTOSAR Adaptive Platform regards hardware it runs on as a Machine. The rationale behind that is to achieve a consistent platform view regardless of any virtualization technology which might be used. The Machine might be a real physical machine, a fully-virtualized machine, a para-virtualized OS, an OS-level-virtualized container or

On hardware, there can be one or more Machine, and only a single instance of AU-TOSAR Adaptive Platform runs on a machine. It is generally assumed that this hardware includes a single chip, hosting a single or multiple Machines. However, it is also possible that multiple chips form a single Machine if the AUTOSAR Adaptive Platform

A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an AUTOSAR Adaptive Platform product and which is uploaded to the AUTOSAR Adaptive Platform product, potentially in combination with other artifacts (like binary files) that contain executable code to which the Manifest applies. Please note that a typical [Adaptive Application](#page-22-5) will make use of several distinct but interrelated Manifests. Hereby, the individual Manifests contribute information to the complete application model. For example, each Software Cluster

may contribute a self-contained set of Manifests to configure its functionality.

Machines created on top of the AUTOSAR Adaptive Platform.

The usage of a Manifest is limited to the AUTOSAR Adaptive Platform. This does not mean, however, that all ARXML produced in a development project that targets the AUTOSAR Adaptive Platform is automatically considered a Manifest. In fact, the AUTOSAR Adaptive Platform is usually not exclusively used in a vehicle project. A typical vehicle will most likely be also equipped with a number of ECUs developed on the AUTOSAR Classic Platform and the system design for the entire vehicle will, therefore, have to cover both, ECUs built on top of the AUTOSAR Classic Platform and

In principle, the term Manifest could be defined such that there is conceptually just one "Manifest" and every deployment aspect would be handled in this context. This does not seem appropriate because it became apparent that Manifest-related modelelements exist that are relevant in entirely different phases of a typical development

This aspect is taken as the main motivation that next to the application design it is necessary to subdivide the definition of the term Manifest in three different partitions:

**Application Design** This kind of description specifies all design-related aspects that apply to the creation of application software for the AUTOSAR Adaptive Platform. It is not necessarily required to be deployed to the adaptive platform machine, but the application design aids the definition of the deployment of application software in the

224 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-223-0"></span>**13.5 Machine**

any other virtualized environment.

implementation allows it.

<span id="page-223-1"></span>**13.6 Manifest**

project.

Architecture

Execution Manifest and Service Instance Manifest. See Section [13.7](#page-224-0) for

**Execution Manifest** This kind of Manifest is used to specify the deployment-related information of applications running on the AUTOSAR Adaptive Platform. An Execution Manifest is bundled with the actual executable code to support the integration

**Service Instance Manifest** This kind of Manifest is used to specify how serviceoriented communication is configured in terms of the requirements of the underlying transport protocols. A Service Instance Manifest is bundled with the actual executable code that implements the respective usage of service-oriented communi-

**Machine Manifest** This kind of Manifest is supposed to describe deployment-related content that applies to the configuration of just the underlying machine (i.e. without any applications running on the machine) that runs an AUTOSAR Adaptive Platform. A Machine Manifest is bundled with the software taken to establish an instance of

The temporal division between the definition (and usage) of different kinds of Manifest leads to the conclusion that in most cases different physical files will be used to store the content of the three kinds of Manifest. In addition to the Application Design and the different kinds of Manifest, the AUTOSAR Methodology supports a System Design with the possibility to describe Software Components of both AUTOSAR Platforms that will be used in a system in one single model. The Software Components of the different AUTOSAR platforms may communicate in a service-oriented way with each other. But it is also possible to describe a mapping of signals to services to create a bridge between the service-oriented communication and the signal-based communi-

The application design describes all design-related modeling that applies to the creation of application software for the AUTOSAR AP. Application Design focuses on the

• Data types used to classify information for the software design and implementa-

• Service interfaces as the pivotal element for service-oriented communication

• Definition how service-oriented communication is accessible by the application

• Persistency Interfaces as the pivotal element to access persistent data and files

225 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

• Definition how persistent storage is accessible by the application

• Definition how files are accessible by the application

of the executable code onto the machine. See Section [13.8](#page-225-0) for details.

the AUTOSAR Adaptive Platform. See Section [13.10](#page-226-0) for details.

details.

cation.

cation. See Section [13.9](#page-225-1) for details.

<span id="page-224-0"></span>**13.7 Application Design**

following aspects:

tion

Architecture

• Definition how crypto software is accessible by the application

• Definition how Time Bases are accessible by the application

• Grouping of applications in order to ease the deployment of software.

the transport on the network

different deployment scenarios.

<span id="page-225-0"></span>**13.8 Execution Manifest**

controlled, thus it is possible to

tion software per machine.

<span id="page-225-1"></span>**13.9 Service Instance Manifest**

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

226 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

Each Software Cluster may reference a diagnostic configuration ([Diagnostic-](#page-241-1)[ContributionSet](#page-241-1)). Nevertheless, multiple [DiagnosticContributionSet](#page-241-1)s can be utilized in a Machine. Each [DiagnosticContributionSet](#page-241-1) may be used in several Software Clusters. This concept provides a lot of flexibility in the assignment of diagnostic addresses to Software Clusters. For example, in one extreme this allows to use a single diagnostic address for the whole Machine (see Figure [13.4\)](#page-227-0), in

227 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

the definition of the IP port and IP multi-cast address to be used).

the operating system provides a list of OS users with specific rights).

instances the required credentials for the communication technology.

specific communication technology.

• The configuration of E2E protection

• The configuration of Log and Trace

<span id="page-226-0"></span>**13.10 Machine Manifest**

on specific hardware (machine).

or the definition of DHCP).

• Definition of the used machine states.

• Definition of the used function groups.

• The configuration of the Crypto platform Module.

• The configuration of Time Synchronization.

<span id="page-226-1"></span>**13.11 Diagnostics deployment**

• The configuration of Platform Health Management.

able; how many processor cores are available).

• The configuration of Security protection

The Machine Manifest focuses on the following aspects:

Architecture

another extreme a single diagnostic address per Software Cluster could be used (see Figure [13.5\)](#page-227-1). Deployment scenarios in between those extremes are also possible.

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

In the case of a distributed [DiagnosticContributionSet](#page-241-1), each Software Cluster shall include its related diagnostic configuration objects (for example, the Data Identifier configuration). The merge of such a split [DiagnosticContribution-](#page-241-1)[Set](#page-241-1) is done internally by the AUTOSAR Adaptive Platform (e.g. during installation or

228 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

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

<span id="page-227-1"></span>  -

during start up the Diagnostic Management daemon).

app1: Software Cluster - category = APPLICATION\_LAYER

:DiagnosticContributionSet - diagnosticAddress = 0x01 - DID 0x2314

shared: DiagnosticContributionSet - diagnosticAddress = 0x1234

app1: Software Cluster - category = APPLICATION\_LAYER

-

<span id="page-227-0"></span> -
-

- DID 0x2314 - DID 0x4321 Architecture

Proper handling of errors during runtime is an important aspect to build safe and secure systems. The AUTOSAR Adaptive Platform does provide means for raising and

[Platform Health Management](#page-123-2) detects errors (errors in the logical control flow, missed deadlines, and missed liveness reporting) at the level of Processes and performs recovery actions (for example, degradation) according to rules defined in the Manifest. [Execution Management](#page-46-3) detects unexpected termination of Pro-

During execution of a Process of an [Adaptive Application](#page-22-5), different abnormal conditions might be detected and need to be handled and/or reported. The following types of unsuccessful operations are distinguished within the AUTOSAR Adaptive

• An Error is the inability of an AUTOSAR Runtime for Adaptive Applications API function to fulfill its specified purpose. An Error it is often a consequence of invalid and/or unexpected input data. An Error is considered to be recoverable

• A Violation is the consequence of failed pre- or post-conditions of internal state of the AUTOSAR Runtime for Adaptive Applications. A Violation is con-

• A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (for example, a detected bit

• A failed default allocation is the inability of the AUTOSAR Runtime for Adaptive Applications's default memory allocation mechanism to satisfy an allo-

cation request (for example, there is not enough free memory available).

Violations and Corruptions are non-recoverable (by the application itself) and will lead to an immediate termination of the application process. It is expected that a Violation or Corruption will very rarely be experienced by an application in a production environment. A Corruption is usually caused by faulty hardware. A Violation is usually caused by misuse of the ARA APIs or inconsistencies between the code and the Manifest (e.g., InstanceSpecifier referring to an element in the Manifest that does not exist) which should have been detected by quality assurance

To guarantee the correct function of the system, it is crucial to ensure that the code executed on the AUTOSAR Adaptive Platform is unaltered (integrity) and has legitimate origin (authenticity). Keeping this property allows the integrator to build a Trusted

229 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

cesses and reports to [State Management](#page-51-1) for handling of such errors.

handling of such errors on different levels in the platform.

and therefore shall be handled by applications.

flip). A Corruption is considered to be non-recoverable.

sidered to be non-recoverable.

mechanisms upfront.

<span id="page-228-1"></span>**13.13 Trusted Platform**

<span id="page-228-0"></span>**13.12 Error Handling**

Platform:

Architecture

Platform. A key property of a system that implements a Trusted Platform is a Trust Anchor (also called Root of Trust). A Trust Anchor is often realized as a public key that is stored in a secure environment, e.g. in non-modifiable persistent memory or in an Hardware Security Module. A system designer is responsible to ensure that the system starts beginning with a Trust Anchor and that the chain of trust is kept until the [Execution Management](#page-46-3) is launched. Depending on the mechanism that is chosen by the system designer to establish the chain of trust, the integrity and authenticity of the entire system (including all executables) may be checked during system start-up. Alternatively, the system designer might only ensure that the already executed software has been checked regarding integrity and authenticity and [Execu](#page-46-3)[tion Management](#page-46-3) takes over responsibility on continuing the chain of trust when it takes over control of the system. In the latter case, the system integrator is responsible

Passing trust requires that a trusted entity checks (using trusted functionality) that the entity down the chain is authentic. The Trust Anchor (the first entity in the chain) is authentic by definition. An example of such a chain of trust could look like this: The Trust Anchor authenticates the bootloader before the bootloader is being started. In each subsequent step in the boot process, the to-be-started executable shall be authenticated first, for example by the executable started previously or by some external entity like an Hardware Security Module. After the relevant parts of the [Operat](#page-23-3)[ing System](#page-23-3) have been authentically started, it shall launch [Execution Manage](#page-46-3)[ment](#page-46-3) as one of its first processes in the same manner passing trust to the AUTOSAR Adaptive Platform. Then, [Execution Management](#page-46-3) takes over the responsibility of

As stated above, if authenticity is not checked by the functionality of the Trust Anchor itself, which is authentic by definition, the functionality that shall be applied to verify authenticity of an executable has to be authenticated as well before it is applied. For instance, if the Crypto Functional Cluster shall be used to verify authenticity of executables, the Crypto Functional Cluster itself shall be authenticated by

As communication is a fundamental principle of AP, this subsection provides an overview of the communication protocols and APIs in use and the intended purpose. Structuring of the protocol overview has been organized according to ISO OSI model into lower layer protocols (up to data link layer), network and transport layer protocols and application layer protocols (session, presentation and application layer). The communication APIs include the communication interfaces offered to the Adaptive Applications, i.e. communication related interfaces of the ara framework (see [\[10,](#page-10-11) platform design]). There is no implication that protocol deployment is mandatory for a proper setup of an Adaptive Machine. For some protocols this may depend on the project

230 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

to ensure that the [Execution Management](#page-46-3) is configured accordingly.

authenticating [Adaptive Application](#page-22-5)s before launching them.

some trusted entity before it is used.

specific requirements.

<span id="page-229-0"></span>**13.14 Communication Mechanisms**

Architecture

For a better understanding of the AUTOSAR context following categories of protocol

• native: Protocol (fields) has / have been specified especially for AUTOSAR us-

• adapted: AP includes features of a protocol (suite) defined by 3rd party and may modify some of them and / or extend them with AUTOSAR specific extensions as

• supported: AP includes features of a protocol (suite) defined by 3rd party in native form in the standard. The protocol is referred to within requirement specification items and optionally SW specification item(s) and / or the Manifest to define pro-

• external standard: In contrast to 3rd party protocol (suite) mentioned in category 'supported', protocols within this category are not part of any AUTOSAR specification items (but may be mentioned in technical reports, explanatory documents or added as notes and alike). Their usage is not binding from AUTOSAR perspective, but some potential opportunities may be recognized in combination with functionality covered by the AUTOSAR standard. Specific usage examples are provided where suitable. Potentially listing external standard protocols could be a non-exhaustive task. Therefore, inclusion in the overview should be justified due to high potential in Automotive context and consequently for the ecosystem

part of the standard. The extension is part of a protocol specification.

of Adaptive Platform. A rationale should provide further explanation.

dard based on 3GPP Rel. 14 and beyond or IEEE 802.11p)

• Connectivity via plug-in user devices (e.g. USB, AUX, AV, SD" ..)

connectivity (e.g. IEEE 802.11 a/b/g, Bluetooth LE, ..)

Ethernet supported Ethernet MAC layer is a prerequisite

The protocols listed in this subsection in general don't consider support for external vehicle connectivity (lower layers up to ISO OSI transport layer) due to completely

• Wireless connectivity for long and mid-range communication (e.g. C-V2X stan-

• Wireless nearfield connectivity e.g. for the purpose of sensor and user device

for service-oriented communication. Configuration parameters are defined for access of Ethernet type media in Automotive context.

5

231 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Rationale AUTOSAR Reference*

EthernetCommunicationConnector in [\[9,](#page-10-10) Specification of Manifest]

usage are introduced and included in the overview:

tocol specific properties.

<span id="page-230-0"></span>**13.14.1 Lower Layer Protocols**

*Context*

*Protocol AUTOSAR*

age. There is a protocol specification available.

different ecosystems, such as the following examples:

Architecture

*Rationale AUTOSAR Reference*

*Rationale AUTOSAR Reference*

4

protection for MAC frames according to IEEE 802.1AE. AUTOSAR standard defines

adopted The time synchronization protocol

802.1Q.

<span id="page-231-0"></span>**13.14.2 Network and Transport Layer Protocols**

*Context*

*Protocol AUTOSAR*

creation and maintenance of secure channel and association (such as the MACsec key agreement).

(derived from IEEE 802.1 AS) is used to synchronize time bases and

measurement of time differences between Ethernet frames. It is supposed to be applicable for time-critical and safety-related automotive applications. Support for VLAN tagging is based on IEEE

the corresponding Ethernet messages and supports

**Table 13.1: Lower layer protocols relevant to AP**

supported Network protocol to exchange IP

datagrams if IPv4 endpoint option (addressing scheme) is configured. Even though not mentioned by AUTOSAR specification ARP (address resolution protocol) is implicitly included for an IPv4 endpoint. The protocol is used to provide the association between the IPv4 network address and the MAC address. This mechanism is needed to determine the correct MAC address for IP datagram delivery. 5

5

232 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

included in the standard to offer tunneling of Ethernet frames. For this case configuration parameters are defined to access CAN XL

supported Support of CAN XL media is

controller.

MACsec supported MACsec provides cryptographic

*Protocol AUTOSAR*

Ethernet over CAN XL

TimeSync Protocol

IPv4 & Companion Protocols (ARP, ICMPv4)

*Context*

Architecture

AUTOSAR AP R24-11

"CanXlProps" in [\[9,](#page-10-10) Specification of Manifest]

[\[11,](#page-10-12) Explanation of MACsec and MKA

implementation and configuration guidelines]

"Ipv4Props" in [\[9,](#page-10-10) Specification of Manifest]

Protocols

[\[12,](#page-10-13) Time Synchronization Protocol Specification]

*Rationale AUTOSAR Reference*

4

between these endpoints.

datagrams if IPv6 endpoint option (addressing scheme) is configured. Even though not mentioned by AUTOSAR specification NDP (Network Discovery Protocol) is implicitly included for IPv6

endpoints. NDP replaces ARP in an IPv6 network. It is responsible for discovery and IPv6 address configuration tasks. In addition, ICMPv6 (Internet Control Message Protocol v6) should be considered in a network with IPv6 endpoints. This protocol is used to exchange IPv6 network related status and error messages between these endpoints.

used as a reliable transport protocol to exchange service-oriented communication messages between two endpoints. For this purpose, a

a time sensitive transport protocol to

communication messages between two endpoints. For this purpose, a

TCP port mapping can be

exchange service-oriented

UDP port mapping can be

5

233 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

configured.

configured.

supported Network protocol to exchange IP

TCP supported Transmission Control Protocol is

UDP supported User Datagram Protocol is used as

4 Due to the different format of the addressing schemes static mapping without resolution is usually not feasible. In addition, ICMPv4 should be considered in a network with IPv4 endpoints. This protocol is used to exchange IPv4 network related status and error messages

*Protocol AUTOSAR*

IPv6 & Companion Protocols (NDP, ICMPv6)

*Context*

Architecture

AUTOSAR AP R24-11

"Ipv6Props" in [\[9,](#page-10-10) Specification of Manifest]

"TcpProps" in [\[9,](#page-10-10) Specification of Manifest]

"UdpProps" in [\[9,](#page-10-10) Specification of Manifest]

*Rationale AUTOSAR Reference*

*Rationale AUTOSAR Reference*

4

protection for IP datagrams in IPv4 and IPv6 networks. IP related information specified for IPsec configuration can be used for authenticating the remote endpoint. Implicitly IKEv2 (Internet Key

Exchange) protocol v2 is used to set up the security association between the IP endpoints by means of key generation and exchange.

**Table 13.2: Network and transport layer protocols relevant to AP**

middleware over IP provides a transport for service-oriented communication over an IP network. It is based on service definitions that list the functionality that the service provides. A service can consist of a combinations of zero up to multiple

events, methods and fields.

5

234 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

discovery part for service-oriented communication over an IP network. The main task is communicating the availability of functional entities called services and controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe).

*Protocol AUTOSAR*

*Context*

<span id="page-233-0"></span>**13.14.3 Application Layer Protocols**

*Context*

SOME/IP native Scalable service-oriented

SOME/IP SD native This protocol is the service

*Protocol AUTOSAR*

IPSec supported IPsec provides cryptographic

Architecture

AUTOSAR AP R24-11

[\[13,](#page-11-0) Specification of Communication Management]

[\[9,](#page-10-10) Specification of Manifest]AP-TPS-ManifestSpecification

[\[14,](#page-11-1) SOME/IP Protocol

[\[15,](#page-11-2) SOME/IP Service Discovery Protocol Specification]

Specification]

*Rationale AUTOSAR Reference*

4

CP instances. If information

can be exchanged between AP and

contained in signal-based messages needs to be shared as service or vice versa, a signal-to-service conversion is needed. The

signal-based payload for such type of communication needs to be carried in a SOME/IP message.

management protocol (based on UDP) is to coordinate one or more groups of machines to wake up and shutdown their communication stack synchronously. The NM algorithm is based on periodic NM messages, which are received by all nodes in an NM cluster. Reception of NM messages indicates that sending nodes want to keep NM cluster awake. If any node does not need communication anymore, it stops

sending NM messages.

5

235 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

diagnostic, log and trace information onto the communications network. The purpose is to collect debug information from applications or other SW components, add metadata to the debug information before transmitting it to the receiver. In addition, the DLT protocol allows filtering of debug information depending on the severity level.

*Protocol AUTOSAR*

*Context*

S2S native The service-oriented communication

UDP NM native Main purpose of the network

DLT native The protocol allows sending

Architecture

AUTOSAR AP R24-11

[\[13,](#page-11-0) Specification of Communication Management subsection

"Signal-Based Network

[\[16,](#page-11-3) Specification of Network Management

[\[17,](#page-11-4) Log and Trace Protocol Specification]

binding"]

Protocol ]

*Rationale AUTOSAR Reference*

4

protection of sensitive data is necessary to protect correct and safe functionality of the vehicle systems - this ensures that received data comes from an authentic machine and has the correct value. The SecOC protocol described in

this document verifies the authenticity and freshness of PDU-based communication

SecOC module.

IDS native The main use case for the Intrusion

E2E native For safe communication integrity of

between machines within the vehicle architecture. The approach requires both the sending machine and the receiving machine to implement a

Detection System Protocol is the propagation of qualified security events in a way that is independent from the machine or the used communication mechanism. IDS monitoring instances can be allocated to all nodes of the vehicle architecture that are security relevant. This decision is typically based on a security analysis of the

vehicle E/E architecture.

handling such faults.

**Table 13.3: Application layer protocols native to AP**

236 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

messages can be ensured by the end-to-end protection offered by E2E protocol. End-to-end protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link. End-to-end protection detects faults and reports a status in addition to the data to the application. The application is responsible for

*Protocol AUTOSAR*

*Context*

SecOC native Authentication and integrity

Architecture

AUTOSAR AP R24-11

[\[18,](#page-11-5) Specification of Secure Onboard Communication Protocol]

[\[19,](#page-11-6) Specification of Intrusion Detection System Protocol]

[\[20,](#page-11-7) E2E Protocol Specification]

*Rationale AUTOSAR Reference*

The protocol is used to enable an IPv4 endpoint to obtain IPv4 network configuration (like IP address, subnet mask, etc.)

dynamically from a serving instance

dynamically from a serving instance

Interprocess communication may be beneficial for the exchange of data between two processes, which are located in the same machine. A significant advantage of IPC is the lightweight type of communication, i.e. less resources are requested. There are different mechanisms, such as shared memory, message

used by an Adaptive Application, for example to resolve the host name of

configured, which can be requested

Multicast DNS protocol is used for the same purpose like DNS, i.e. name resolving between

communication peers. mDNS is a special variant where no server instance is needed for the

resolution. This works especially in small networks with a limited number of peers. The name resolution request is sent as a multicast message addressed to all peers to provide the requested information. Within AUTOSAR relevance is considered in context of SOVD, as discovery of the SOVD gateway by the backend connectivity could be accomplished by using

in the vehicle network.

in the vehicle network.

queues, pipes or sockets.

a communication peer to the corresponding IP address. If supported by an Adaptive Machine,

a DNS server needs to be

for the name resolving.

mDNS.

5

237 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

IPv6 endpoint to obtain IPv6 network configuration (like IP address, subnet mask, etc.)

*Protocol AUTOSAR*

DHCPv4 external

IPC external

mDNS external

*Context*

standard

standard

standard

DHCPv6 supported The protocol is used to enable an

DNS supported The domain name service can be

Architecture

AUTOSAR AP R24-11

no reference

"Dhcpv6Props" in [\[9,](#page-10-10) Specification of Manifest]

[\[10,](#page-10-11) Explanation of Adaptive Platform

"dnsServerAddress" in [\[9,](#page-10-10) Specification of

[\[21,](#page-11-8) Explanation of Service-Oriented Vehicle Diagnostics]

Design]

Manifest]

*Rationale AUTOSAR Reference*

4

API standard for data-centric connectivity standardized by the Object Management Group. It can be considered as an alternative to

service-oriented communication.

channel works on top of TCP protocol and may provide authenticity, integrity and confidentiality. It may be used in combination with SOME/IP or DDS network binding to provide the mentioned security services for these protocols. In contrast datagram transport layer security channel provides equivalent security services like TLS for applications

based on UDP transport.

Hypertext transport protocol (secured) is an IETF standard to exchange information between a web server and client. For

5

238 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

SOVD-based communication, the diagnostic manager requires one or more socket connections including port and IP address to be able to establish an HTTP resp. HTTPS connection with an external entity.

This stands for Open Authorization and is an IETF based standard to authorize access to web resources. In AUTOSAR it may be used for authorization access to SOVD (service-oriented vehicle diagnostics) resources.

Protocol (Communication protocol of automotive electronics according to ISO-13400-2[5]) is an option to transport diagnostic messages (UDS) over the network.

SOME/IP to implement

*Protocol AUTOSAR*

OAuth 2.0 external

HTTP / HTTPS external

standard

standard

*Context*

DDS supported DDS is a middleware protocol and

DoIP supported The Diagnostics over Internet

TLS / DTLS supported A transport layer security (TLS)

Architecture

AUTOSAR AP R24-11

[\[22,](#page-11-9) Requirements on Data Distribution

[\[23,](#page-11-10) Specification of Diagnostic Manager subsection "DoIP"]

[\[13,](#page-11-0) Specification of Communication Management]

[\[9,](#page-10-10) Specification of Manifest]AP-TPS-ManifestSpecification

[\[21,](#page-11-8) Explanation of Service-Oriented Vehicle Diagnostics]

[\[23,](#page-11-10) Specification of Diagnostic Manager subsection "SOVD Transport Layer"]

Service]

*Rationale AUTOSAR Reference*

4

**Table 13.4: Application layer protocols not native to AP**

In addition to communication protocols which may be executed on an Adaptive Machine, this subsection provides an overview about communication APIs which might be

*API Rationale AUTOSAR Reference*

communication according to the publish / subscribe pattern. Network bindings are provided for SOME/IP protocol, DDS protocol and signal-to service mapping for communication with endpoints, which use exchange

between e.g. certain sensor devices and applications,

unit e.g. for automated driving functions, which might be on an AP instance. This is part of ISO 23150 standard.

The service-oriented vehicle diagnostic API extends the possibilities for diagnostics communication according to the related ASAM standard. A client of this API may be triggered by a diagnostic request, which is external to the vehicle and could be re-directed to different AP and

5

239 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

The protocol may be used by an external entity to request and receive specific vehicle signal information from a vehicle network via Automotive API. At the gateway connecting the external and the vehicle internal network, this protocol needs to be mapped to an internal communication protocol supported by the Adaptive Machine(s) being responsible to satisfy the service request.

*Protocol AUTOSAR*

<span id="page-238-0"></span>**13.14.4 Communication APIs**

used by an Adaptive Application.

SOVD as part of ara::diag

of signals.

ara::com This API provides calls for service-oriented

ara::rds This API is considered for the exchange of raw data,

which need to process such data.

ara::adi::sensoritf Data communication between sensors and data fusion

CP instances for satisfying the request.

VISS external

*Context*

standard

Architecture

AUTOSAR AP R24-11

[\[24,](#page-11-11) Specification of Automotive API Gateway]

[\[13,](#page-11-0) Specification of Communication Management]

[\[25,](#page-11-12) Specification of Raw Data Stream]

[\[26,](#page-11-13) Specification of Sensor Interfaces]

[\[23,](#page-11-10) Specification of Diagnostic Manager subsection "SOVD Transport Layer"]

4 *API Rationale AUTOSAR Reference*

**Table 13.5: Communication APIs relevant to AP**

The interaction in Service Oriented Architecture is between service providers and service consumers in which one provides some data and functionality and the other consumes it. Before the service consumer can use the data the service provider offers, the two parties need to come to a contract agreement. The contract agreement in AUTOSAR is specified in the form of a Service Interface (meta-class [ServiceInter](#page-246-1)[face](#page-246-1)). The Service Interface defines in detail which methods, fields, and events the service provider offers. The service consumer can rely that these methods, fields, and events that are defined in the Service Interface will be supplied by the service provider. Service Interfaces are modeled in AUTOSAR using ARXML during application design

In the application design the services are provided to other components by application software components (meta-class [AdaptiveApplicationSwComponentType](#page-241-2)). Ports (meta-class [PortPrototype](#page-245-1)) are used to describe the interconnection between Software Components. Each Port of a Software Component is typed by an interface (e.g., a Service Interface). In other words each Port definition is of a specific type and can only connect Software Components defining Ports of the same type. Each Software Component is able to define multiple Ports. A Port that is typed by a Service Interface defines a Service Instance. A PPort (Provided Port, meta-class [PPort-](#page-243-0)[Prototype](#page-243-0)) provides a Service Instance and an RPort (Required Port, meta-class [RPortPrototype](#page-245-0)) consumes a Service Instance. This means that the same Service Interface may be provided by different PPorts (of the same or of different Software Components) as a different Service Instance. An RPort indicates that a Software Component needs to use a Service Interface and that it searches for a provided Service Instance (using Service Discovery or static configuration). Please note that there may

be many consumers for the same provided Service Instance in a system.

modeled component can be freely chosen by the implementer.

The modeling of Software Components on application design level in the AUTOSAR model (ARXML) is standardized by AUTOSAR. On the other hand a C++ Software Component Framework is not standardized by AUTOSAR and the implementation of a

During the life cycle of a Service Interface, the content of the service may change (because consumers have change requests or errors need to be fixed). AUTOSAR

240 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ara::aag Automotive API that is realized by the Automotive API

<span id="page-239-0"></span>**13.15 Service-Oriented Communication**

(see [\[9\]](#page-10-10) for details).

Gateway provides access for external endpoints to request services from Adaptive Applications. A mapping

is requested at the border of the vehicle to map communication mechanisms between the external network and the AP communication means (ara::com) Architecture

AUTOSAR AP R24-11

[\[24,](#page-11-11) Specification of Automotive API Gateway]

supports the versioning of a Service Interface to indicate whether the service was changed in a backward compatible way or in an incompatible way. If the minor version number of a Service Interface is increased it means that the Service Interface was changed in a compatible way (e.g. by adding new functionality to the service), so that existing consumers are able to use the Service Interface without any changes. If the major version of a Service Interface increases it means that the service was changed in a non backward compatible way so that existing consumers may need to be adapted

241 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

to the updated Service Interface.

Architecture

<span id="page-241-0"></span>**A Mentioned Class Tables**

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticContribution

**Tags:** atp.recommendedPackage=DiagnosticContributionSets

additional details.

*Aggregated by* ARPackage.element

internalBehavior AdaptiveSwcInternal Behavior

*Class* **DiagnosticContributionSet**

Set.

*Aggregated by* ARPackage.element

element DiagnosticCommon Element

Props

common Properties *Element*, *Referrable*

DiagnosticCommon

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document. Please refer to [\[9\]](#page-10-10) for

*Note* This meta-class represents the ability to support the formal modeling of application software on the

**Tags:** atp.recommendedPackage=AdaptiveApplicationSwComponentTypes *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

**Tags:**

elements. The granularity of the DiagonsticContributionSet is arbitrary in order to support the aspect of decentralized configuration, i.e. different contributors can come up with an own DiagnosticContribution

<span id="page-241-1"></span>**Table A.1: AdaptiveApplicationSwComponentType**

*Note* This meta-class represents a root node of a diagnostic extract. It bundles a given set of diagnostic model

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-241-2"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

0..1 aggr This attribute represents a collection of diagnostic

**Tags:** atp.Splitkey=commonProperties

element.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* ref This represents a DiagnosticCommonElement considered in the context of the DiagnosticContributionSet **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=element.diagnosticCommonElement,

**Stereotypes:** atpSplitable

ContributionSet.

**Tags:**

5

242 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

properties that are shared among the entire Diagnostic

atp.Splitkey=internalBehavior.shortName, internal

AdaptiveApplicationSwComponentType for the AUTOSAR

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *SwComponentType*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

Architecture

to be considered in the scope of this Diagnostic

atp.Splitkey=serviceTable.diagnosticServiceTable, service

**Stereotypes:** atpSplitable; atpVariation

Table.variationPoint.shortLabel vh.latestBindingTime=postBuild

limitation (leaky-bucket Algorithm). **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

Discovery messages **Tags:** atp.Status=candidate

many packets leave the queue per second (leaky-bucket

\* aggr Configuration of generic firewall rules **Tags:** atp.Status=candidate

Algorithm).

4

serviceTable DiagnosticServiceTable \* ref This represents the collection of DiagnosticServiceTables

<span id="page-242-0"></span>**Table A.2: DiagnosticContributionSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Firewall

ddsRule DdsRule 0..1 aggr Configuration of firewall rules for DDS.

doIpRule DoIpRule 0..1 aggr Configuration of firewall rules for DoIP messages

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

bucketSize PositiveInteger 0..1 attr This attribute defines the capacity of the queue for rate

DataLinkLayerRule 0..1 aggr Configuration of rules on the Data Link Layer

NetworkLayerRule 0..1 aggr Configuration of rules on the Network Layer

refillAmount PositiveInteger 0..1 attr This attribute defines the output rate that describes how

someipRule SomeipProtocolRule 0..1 aggr Configuration of firewall rules for SOME/IP messages

someipSdRule SomeipSdRule 0..1 aggr Configuration of firewall rules for SOME/IP Service

TransportLayerRule 0..1 aggr Configuration of rules on the Transport Layer

**Table A.3: FirewallRule**

243 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Note* Firewall Rule that defines the control information in individual packets.

atp.recommendedPackage=FirewallRules

*Attribute Type Mult. Kind Note*

ContributionSet.

**Tags:**

*Class* **DiagnosticContributionSet**

*Class* **FirewallRule**

**Tags:**

*Aggregated by* ARPackage.element

dataLinkLayer Rule

networkLayer Rule

payloadByte PatternRule

transportLayer Rule

atp.Status=candidate

PayloadBytePattern

Rule

Architecture

generating the source code representation of this Mode

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

**Stereotypes:** isOfType

*Class* **ModeDeclaration**

<span id="page-243-2"></span>*Referrable*

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

*Class* **PPortPrototype**

mode Declaration

provided Interface

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-243-1)[modeDeclaration](#page-243-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-245-1)*, *Referrable*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-243-1"></span>**Table A.4: ModeDeclaration**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

initialMode [ModeDeclaration](#page-243-2) 0..1 ref The initial mode of the ModeDeclarationGroup. This

<span id="page-243-0"></span>**Table A.5: ModeDeclarationGroup**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

**Table A.6: PPortPrototype**

244 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Declaration.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*,

<span id="page-243-3"></span>[ModeDeclaration](#page-243-2) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

Architecture

hashing, encryption, decryption, signature/MAC

hashing, encryption, decryption, signature/MAC

verification, or MAC generation.

0..1 attr This attribute defines the role of the keySlot assignment.

verification, or MAC generation.

0..1 ref This reference represents the mapped Persistency

0..1 attr This attribute defines the role of the keySlot assignment.

*Class* **PersistencyDeploymentElementToCryptoKeySlotMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

PersistencyDeployment

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class PersistencyRedundancyHandling* (abstract)

**Tags:** atp.recommendedPackage=FCInteractions

**Tags:** atp.recommendedPackage=FCInteractions

and a CryptoKeySlot.

*Aggregated by* ARPackage.element

keySlotUsage CryptoKeySlotUsage Enum

Element

CryptoKeySlot.

*Aggregated by* ARPackage.element

keySlotUsage CryptoKeySlotUsage Enum

*Base ARObject*

cryptoAlgorithm String

persistency Deployment

cryptoAlgorithm String

persistency Deployment Element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeploymentElement

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeployment and a

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses PersistencyRedundancyChecksum*, PersistencyRedundancyMOutOfN

**Table A.8: PersistencyDeploymentToCryptoKeySlotMapping**

5

245 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

String 0..1 attr This attribute defines the cryptographic algorithm used for

PersistencyDeployment 0..1 ref This reference represents the mapped Persistency Deployment.

<span id="page-244-0"></span>case of verification.

**Table A.7: PersistencyDeploymentElementToCryptoKeySlotMapping**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

String 0..1 attr This attribute defines the cryptographic algorithm used for

Deployment.

<span id="page-244-1"></span>case of verification.

<span id="page-244-2"></span>Architecture

0..1 attr This attribute controls the scope in which the redundancy

handling is applied.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

**Stereotypes:** isOfType

4

<span id="page-245-1"></span>**Table A.9: PersistencyRedundancyHandling**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

**Table A.11: RPortPrototype**

246 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-245-0"></span>**Table A.10: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

*Aggregated by PersistencyDeployment*.redundancyHandling, *PersistencyInterface*.redundancyHandling

*Class PersistencyRedundancyHandling* (abstract)

HandlingScopeEnum

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Class* **RPortPrototype**

Annotation

IoHwAbstractionServer

scope PersistencyRedundancy

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

required Interface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-245-1)*, *Referrable*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note* Architecture

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Class* **SoftwareCluster**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

<span id="page-246-1"></span>methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-246-0"></span>**Table A.12: ServiceInterface**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

5

247 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:** atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

Architecture

contained in the enclosing SoftwareCluster. Please note that the value of these checksums is only applicable at

**Tags:** atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

> **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=conflictsTo

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=containedARElement

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

0..1 ref This reference identifies the applicable SoftwareCluster

0..1 attr This attribute controls the behavior of the SoftwareCluster

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

DiagnosticDeploymentProps that are applicable for the

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

4

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

ArtifactChecksum \* aggr This aggregation carries the checksums for artifacts

the time of configuration. **Stereotypes:** atpSplitable

Checksum.uri

allowed to use it

ARElement \* ref This reference represents the collection of model

FibexElement \* ref This allows for referencing FibexElements that need to be

Process \* ref This reference represent the processes contained in the

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

5

248 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

enclosing SoftwareCluster.

**Stereotypes:** atpUriDef

in terms of installation.

respective license.

referencing SoftwareCluster.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Deployment Props

installation Behavior

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

DependencyFormula

UploadablePackage

DependencyFormula

SoftwareCluster DiagnosticDeployment

SoftwareCluster InstallationBehavior

Props

Enum

Element

dependsOn SoftwareCluster

Prototype

conflictsTo SoftwareCluster

Architecture

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

the creation of multiple paragraphs of test.

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

variables that shall be added to the respective Process's

child Processes. When setting this parameter to true two things should be kept in mind: 1) safety and security implication of this configuration, 2) the fact that Process will assume management responsibilities for child Processes (i.e. it will be responsible for terminating

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

launching and terminating the process depending on the

the SoftwareCluster. **Stereotypes:** atpSplitable

AUTOSAR vendor list.

0..1 attr This attribute can be used to describe a version

vendor's signature.

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

error

ProcessArgument \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

<span id="page-248-1"></span>timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

**Table A.14: StartupConfig**

249 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Boolean 0..1 attr This attribute defines if Process is permitted to create

environment prior to launch.

Processes that it creates).

0..1 attr This attribute defines the termination behavior of the

StartupConfig.

application itself.

StartupConfig.

Process.

4

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-248-0"></span>**Table A.13: SoftwareCluster**

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

executionError ProcessExecutionError 0..1 ref this reference is used to identify the applicable execution

*Class* **SoftwareCluster**

AdaptiveModule Instantiation

CryptoService Certificate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

TerminationBehavior

Enum

*Note* This meta-class represents a reusable startup configuration for processes.. **Tags:** atp.recommendedPackage=StartupConfigs

version StrongRevisionLabel String

*Class* **StartupConfig**

*Aggregated by* ARPackage.element

module Instantiation

vendor Signature

environment Variable

permissionTo CreateChild Process

process Argument (ordered)

scheduling Policy

scheduling Priority

termination Behavior

Architecture

<span id="page-249-0"></span>referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

**InstanceRef implemented by:** FunctionGroupStateIn

consumption boundaries on a per-process-startup-config

the referencing process is started.

FunctionGroupSetInstanceRef

*Class* **StateDependentStartupConfig**

*Aggregated by* Process.stateDependentStartupConfig

*Attribute Type Mult. Kind Note*

states.

*Base ARObject*

execution Dependency

functionGroup State

resource Consumption

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

ExecutionDependency \* aggr This attribute defines that all processes that are

[ModeDeclaration](#page-243-2) \* iref This represent the applicable functionGroupMode.

ResourceConsumption 0..1 aggr This aggregation provides the ability to define resource

basis.

parameters.

resourceGroup ResourceGroup 0..1 ref Reference to an applicable resource group.

startupConfig [StartupConfig](#page-248-0) 0..1 ref Reference to a reusable startup configuration with startup

**Table A.15: StateDependentStartupConfig**

250 of 250 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture