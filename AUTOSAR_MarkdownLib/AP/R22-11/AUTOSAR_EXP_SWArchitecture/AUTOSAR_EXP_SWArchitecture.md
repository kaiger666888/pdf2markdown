• Added an initial version of the Use Case View that shows the main use cases for the Functional Clusters of the AUTOSAR Adaptive Platform. • Reworked the Runtime View to show a proposed internal realization of the use cases in the Use Case View by means of interaction diagrams. • Added functional cluster Firewall

• Applied a more fine-grained

Building Block View.

Communication

• Initial release

1 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

description schema for functional clusters and interfaces in the

• Removed functional cluster RESTful

Intrusion Detection System Manager

• Added functional cluster Adaptive

• Added section for clarification of diagnostic deployment options

**Document Title** Explanation of Adaptive Platform

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 982

Software Architecture

Architecture

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Architecture

[1 Introduction](#page-5-0) 6

[2 Definition of Terms and Acronyms](#page-7-0) 8

[3 Related Documentation](#page-8-0) 9

[4 Overview and Goals](#page-9-0) 10

[5 Architecture Constraints](#page-12-0) 13

[6 Quality Requirements](#page-14-0) 15

[7 System Scope and Context](#page-19-0) 20

[8 Solution Strategy](#page-22-0) 23

3 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[8.1 Architectural Approach](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Decomposition Strategy](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 UML Profile](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4 Technology](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Adaptive Application](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Dependencies](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Crypto Provider](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Operating System](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Watchdog](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 External Systems](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 AUTOSAR Adaptive Application](#page-20-3) . . . . . . . . . . . . . . . . 21 [7.3.2 AUTOSAR Classic Platform](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.3.3 Third-party Platform](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.4 Diagnostic Client](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.5 Backend](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 Internal Interfaces](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Distributed Work](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[6.1 Quality Attributes](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.1 AUTOSAR Adaptive Platform Standard](#page-14-2) . . . . . . . . . . . . 15 [6.1.2 AUTOSAR Adaptive Platform Stack](#page-16-0) . . . . . . . . . . . . . . 17 [6.1.3 AUTOSAR Adaptive Application](#page-17-0) . . . . . . . . . . . . . . . . 18 [6.2 Quality Scenarios](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[4.1 Requirements Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Quality Goals](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Stakeholders](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definition of Terms](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Scope](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Document Structure](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

Architecture

[8.4.1 Implementation Language](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [8.4.2 Parallel Processing](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.5 Design Principles](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.5.1 Leveraging existing standards](#page-25-1) . . . . . . . . . . . . . . . . . 26 [8.5.2 SOLID principles](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.5.3 Acyclic Dependencies Principle](#page-26-0) . . . . . . . . . . . . . . . . 27 [8.6 Deployment](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.7 Verification and Validation](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[9 Building Block View](#page-28-0) 29

[10 Use-Case View](#page-133-0) 134

[11 Runtime View](#page-146-0) 147

4 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[10.1 Runtime](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.1 Execution Management](#page-134-1) . . . . . . . . . . . . . . . . . . . . . 135 [10.1.2 State Management](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . 137 [10.2 Storage](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.1 Persistency](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [10.3 Security](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [10.3.1 Firewall](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145

[9.1 Overview](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [9.1.1 Description pattern](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [9.2 Runtime](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.2.1 Execution Management](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [9.2.2 State Management](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2.3 Log and Trace](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.2.4 Core](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2.5 Operating System Interface](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [9.3 Communication](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.3.1 Communication Management](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [9.3.2 Network Management](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . 54 [9.3.3 Time Synchronization](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . 56 [9.4 Storage](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.4.1 Persistency](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.5 Security](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.5.1 Cryptography](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.5.2 Identity and Access Management](#page-93-0) . . . . . . . . . . . . . . . 94 [9.5.3 Adaptive Intrusion Detection System Manager](#page-95-0) . . . . . . . . 96 [9.5.4 Firewall](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [9.6 Safety](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.6.1 Platform Health Management](#page-100-1) . . . . . . . . . . . . . . . . . . 101 [9.7 Configuration](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.7.1 Update and Configuration Management](#page-105-1) . . . . . . . . . . . . 106 [9.7.2 Registry](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [9.8 Diagnostics](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [9.8.1 Diagnostic Management](#page-116-0) . . . . . . . . . . . . . . . . . . . . 117

Architecture

[11.1 Runtime](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [11.1.1 Execution Management](#page-146-2) . . . . . . . . . . . . . . . . . . . . . 147 [11.1.2 State Management](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . 152 [11.2 Storage](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [11.2.1 Persistency](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [11.3 Security](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [11.3.1 Firewall](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158

[12 Deployment View](#page-159-0) 160

[13 Cross-cutting Concepts](#page-162-0) 163

[14 Risks and Technical Debt](#page-173-0) 174

5 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[14.1 Risks](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [14.1.1 Risk Assessment](#page-173-2) . . . . . . . . . . . . . . . . . . . . . . . . 174 [14.1.2 Risk List](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [14.2 Technical Debt](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175

[12.1 Vehicle Software Deployment](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . 160 [12.2 Deployment of Software Packages on a Machine](#page-160-0) . . . . . . . . . . . . 161

[13.1 Overview of Platform Entities](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . . 163 [13.2 Function Group](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [13.3 Function Group State](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [13.4 Software Cluster](#page-163-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [13.5 Machine](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [13.6 Manifest](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [13.7 Application Design](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [13.8 Execution Manifest](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [13.9 Service Instance Manifest](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . . . . 169 [13.10 Machine Manifest](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [13.11 Diagnostics deployment](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [13.12 Error Handling](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [13.13 Trusted Platform](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [13.14 Secure Communication](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 173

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

6 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

guidelines how to apply the standard to concrete development projects.

accordance to [\[1,](#page-175-0) ISO/IEC 42010] and has the following main objectives:

**stakeholder concerns to those viewpoints**.

viewpoint used in this architecture description.

provided in [\[2,](#page-175-1) EXP\_SWArchitecturalDecisions].

freedom for stack vendors in their solution design.

AUTOSAR Adaptive Platform standard.

<span id="page-5-0"></span>**1 Introduction**

architecture model.

<span id="page-5-1"></span>**1.1 Objectives**

**cerns**.

Adaptive Platform.

description.

this architecture description.

Architecture

This explanatory document applies to the AUTOSAR Adaptive Platform. It is recommended to get an overview of the AUTOSAR Adaptive Platform for all members of the

This document is organized as follows. Section [4](#page-9-0) provides an overview of the main requirements for the AUTOSAR Adaptive Platform, the top quality goals of its architecture, and a list of stakeholders that are affected by it. Section [5](#page-12-0) lists requirements that constrain design and implementation decisions or decisions about the development

Section [6](#page-14-0) is the base for discovering trade-offs and sensitivity points in the architecture of the AUTOSAR Adaptive Platform by introducing a quality attribute tree followed by the most important quality scenarios. The system context in which the AUTOSAR Adaptive Platform is intended to be used is outlined in section [7.](#page-19-0) Section [8](#page-22-0) summarizes the fundamental decisions and solution strategies, that shape the architecture of the AUTOSAR Adaptive Platform such as technology decisions or architectural patterns to

Sections [9](#page-28-0) to [12](#page-159-0) explain the software architecture from different view points. First, section [9](#page-28-0) explains the decomposition of the AUTOSAR Adaptive Platform into Functional Clusters and their interdependencies. Then, section [11](#page-146-0) demonstrates how the main use cases are realized using the Functional Clusters in the AUTOSAR Adaptive Platform. Section [12](#page-159-0) shows different scenarios how applications based on the AUTOSAR

Section [13](#page-162-0) provides an overview of concepts and patterns used by the AUTOSAR Adaptive Platform. Section [14](#page-173-0) lists and rates risks associated with the architecture of

7 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

working groups, stack vendors, and application developers.

<span id="page-6-0"></span>**1.2 Scope**

process.

be used.

<span id="page-6-1"></span>**1.3 Document Structure**

Adaptive Platform may be deployed.

the AUTOSAR Adaptive Platform and technical debt.

Architecture

<span id="page-7-0"></span>**2 Definition of Terms and Acronyms**

DoIP Diagnostics over Internet Protocol POSIX Portable Operating System Interface

TLS Transport Layer Security UML Unified Modeling Language

SecOC AUTOSAR Secure Onboard Communication

This section lists terms that are specific to this document. A list of general terms for

Functional Cluster A logical group of functionality within the AUTOSAR Adaptive

Function Group A set of modeled Processes. See Section [13.2](#page-163-0) for details. Thread The smallest sequence of instructions the can be managed in-

Watchdog An external component that supervises execution of the AU-

8 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

as memory.

the AUTOSAR Adaptive Platform standard.

Platform. Functional Clusters are the second level of abstraction in the building block view (cf. Chapter [9\)](#page-28-0). They are also subject of the individual specification documents that make up

dependently by a scheduler. Multiple Threads can be executed concurrently within one Process sharing resources such

TOSAR Adaptive Platform. See Section [7.2.3](#page-20-1) for details.

<span id="page-7-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

AUTOSAR is provided in the [\[3,](#page-175-2) glossary].

**Term Description**

<span id="page-7-2"></span>**2.2 Definition of Terms**

Architecture

<span id="page-8-0"></span>**3 Related Documentation**

documented in [\[2,](#page-175-1) EXP\_SWArchitecturalDecisions].

This document provides a high-level overview of the AUTOSAR Adaptive Platform architecture. It is closely related to general requirements for AUTOSAR Adaptive Platform specified in [\[4,](#page-175-3) RS\_Main] and [\[5,](#page-175-4) RS\_General], and the architectural decisions

The individual building blocks of the architecture (Functional Clusters) are specified in separate documents. Each Functional Cluster defines one or more requirements specification(s) (RS document), one or more software specification(s) (SWS document) and one or more explanatory document(s) (EXP document). Please refer to these documents for any details on the AUTOSAR Adaptive Platform standard.

9 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

In conventional automotive systems ECUs are used to replace or augment electromechanical systems. Those resource constrained, deeply-embedded ECUs typically perform basic control functions by creating electrical output signals (e.g. for actors) based on input signals (e.g. from sensors) and information from other ECUs connected to the vehicle network. Much of the control software is specifically designed and implemented for the target vehicle and does not change significantly during vehicle lifetime. The AUTOSAR Classic Platform standard addresses the needs of these

Recent and future vehicle functions, such as highly automated driving, will introduce complex and computing resource demanding software that shall fulfill strict safety, integrity and security requirements. Such software performs for example, environment perception and behavior planning, and interacts with external backend and infrastructure systems. The software in the vehicle regularly needs to be updated during the life-cycle of the vehicle, due to evolving external systems, improved or added functionality, or security problems. The AUTOSAR Classic Platform standard cannot fulfill the needs of such systems. Therefore, AUTOSAR specifies a second software platform, the AUTOSAR Adaptive Platform. It provides high-performance computing and communication mechanisms as well as a flexible software configuration, for example, to support software update over-the-air. Features that are specifically defined for the AU-TOSAR Classic Platform, such as access to electrical signals and automotive specific bus systems, can be integrated into the AUTOSAR Adaptive Platform but is not in the

This section provides an overview of the basic requirements for the AUTOSAR Adaptive Platform that impact its architecture. The corresponding requirement identifiers are provided in square brackets. Please refer to [\[4,](#page-175-3) RS\_Main] and [\[5,](#page-175-4) RS\_General] for any

The AUTOSAR Adaptive Platform aims to support resource-intensive (memory, cpu) applications on state-of-the-art hardware. Therefore, the AUTOSAR Adaptive Platform shall support high performance computing platforms [RS\_Main\_00002] as well as virtualized environments [RS\_Main\_00511]. The AUTOSAR Adaptive Platform shall be able to run multiple applications in parallel [RS\_Main\_00049], each with concurrent

10 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

details, rationale or intended use-cases of these requirements.

<span id="page-9-0"></span>**4 Overview and Goals**

deeply-embedded systems.

focus of standardization.

<span id="page-9-1"></span>**4.1 Requirements Overview**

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

11 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

12 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of the AUTOSAR Adaptive Platform.

forces of the AUTOSAR Adaptive Platform. Documentation of the original architectural design of the AUTOSAR Adaptive Platform standard. Documentation of identified technical risks and

chitecture. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the AUTOSAR Adaptive Platform. Guidelines and patterns for Functional

AUTOSAR Adaptive Platform. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the

form and their purpose and provided functionality. Explanation of

the AUTOSAR Adaptive Platform. Overview of extension points

the concepts used in the AUTOSAR Adaptive Platform.

technical debt in the AUTOSAR Adaptive Platform.

Adaptive Platform.

Please refer to the currently un-prioritized list of Quality Attributes in Section [6.1.](#page-14-1)

production and services purposes [RS\_Main\_00260].

**Diagnostics**

<span id="page-11-0"></span>**4.2 Quality Goals**

<span id="page-11-1"></span>**4.3 Stakeholders**

their main expectations.

**Role Expectation**

Architecture

<span id="page-12-0"></span>**5 Architecture Constraints**

fine the desired level of strictness.

<span id="page-12-1"></span>**5.1 Internal Interfaces**

AUTOSAR Adaptive Platform stack vendors.

make use of such internal interfaces.

Platform stack is implemented.

below.

AUTOSAR is a worldwide development partnership of vehicle manufacturers, suppliers, service providers and companies from the automotive electronics, semiconductor and software industry. AUTOSAR standardizes the AUTOSAR Adaptive Platform automotive middleware. The AUTOSAR Adaptive Platform is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to implementers of the standard, as most standards do. On the one hand, more freedom enables competition among the different implementations and a broader choice of properties for users of the AUTOSAR Adaptive Platform. On the other hand, a more strict standardization makes the different implementations compatible and exchangeable (within the standardized scope). Naturally, those attributes are in conflict. It is usually a choice of the standardization organization to evaluate the attributes and de-

The AUTOSAR Classic Platform is rather strict in that sense by specifying a detailed layered software architecture imposing many constraints on its implementations. The AUTOSAR Adaptive Platform launched with a less strict approach. That less strict approach puts constraints on the AUTOSAR Adaptive Platform architecture as outlined

An important architectural constraint is that only interfaces that are intended to be used by applications or interfaces that are used to extend the functionality of the AUTOSAR Adaptive Platform shall be standardized. Internal interfaces between the building blocks of the AUTOSAR Adaptive Platform shall not be standardized. This approach leaves a lot of freedom to design and optimize the internals of an AUTOSAR Adaptive Platform stack. However, it also imposes constraints on how the AUTOSAR Adaptive Platform architecture can be defined and described in this document. Also, this means that it might not be possible to use different functional clusters from different

First, the existence of internal interfaces and their usage by other building blocks is in most cases a recommendation and reflects the original design approach of the authors of the standard. The same applies to any interactions described in this document that

Second, some quality attributes may be hard to ensure in general by the architecture of the standard. Additional measures like security or safety considerations lack well-defined inputs such as data flows or specifications of interdependencies. Consequently, a more thorough design phase is required when an AUTOSAR Adaptive

13 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

Standardization of the AUTOSAR Adaptive Platform is a worldwide distributed effort. The individual building blocks are specified by dedicated working groups in separate documents to be able to scale in that distributed setup. This impacts the way the

First, this document shows interfaces on an architectural level only. This document does not specify details of interfaces such as individual operations. This keeps redundancies and thus dependencies between this document and the documents actually specifying the individual building blocks manageable. Another consequence is that the interactions shown in this document are not based on actual operations specified in the

Second, this document aims to provide guidance for the working groups in specifying the individual building blocks by defining patterns and concepts to solve common problems. This guidance should help to build a uniform and consistent standard from

14 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

AUTOSAR Adaptive Platform architecture is described in this document.

interfaces but rather on an architectural level as well.

<span id="page-13-0"></span>**5.2 Distributed Work**

ground up.

Architecture

<span id="page-14-0"></span>**6 Quality Requirements**

stimulus in a certain situation.

<span id="page-14-1"></span>**6.1 Quality Attributes**

their impact on the architecture more comprehensible:

of the AUTOSAR Adaptive Platform.

ture of the AUTOSAR Adaptive Platform.

of those trees are the individual quality attributes.

<span id="page-14-2"></span>**6.1.1 AUTOSAR Adaptive Platform Standard**

to the PO; see also usability below).

change requests (CRs), or concepts.

• Functional suitability

Quality requirements define the expectations of AUTOSAR Adaptive Platform stakeholders for the quality and the attributes of the AUTOSAR Adaptive Platform standard that indicate whether the quality factors are satisfied or not. Section [6.1](#page-14-1) starts by listing the quality attributes that, in the end, are used to assess whether the AUTOSAR Adaptive Platform and its software architecture satisfies the expected quality factors or not. Section [6.2](#page-18-0) then provides quality scenarios that operationalize quality attributes and turn them into measurable quantities by describing the reaction of the system to a

The AUTOSAR Adaptive Platform has many stakeholders with different concerns. Thus, this document uses the following three quality attribute categories that correspond to the three main stakeholder groups in order to make the requirements and

• **AUTOSAR Adaptive Platform Standard:** Quality requirements for the AU-TOSAR standard itself. These requirements may directly affect the architecture

• **AUTOSAR Adaptive Platform Stack:** Quality requirements for an implementation of the AUTOSAR standard as an AUTOSAR stack. These requirements may

• **AUTOSAR Adaptive Application:** Quality requirements for an application based on an AUTOSAR stack. These requirements may transitively affect the architec-

The quality attributes are organized according to the Architecture Tradeoff Analysis Method (ATAM) [\[6\]](#page-175-5) as a tree, one for each of the quality attribute categories. The leafs

**–** The software architecture shall reflect the project objectives (POs) and be the consistent source for all specifications (here: completeness with respect

**–** The standard shall not contain elements that are not traceable to POs,

15 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

16 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

17 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**–** It shall be possible to drop/deprecate elements of the standard.

with low effort, local changes only and no heavy side effects.

implementers in getting a certification, if they follow the standard.)

terms of effort on the modification of the standard).

**–** The maturity of parts of the standard shall be visible.

stage of the change process.

functionality multiple times.

different machines.

<span id="page-16-0"></span>**6.1.2 AUTOSAR Adaptive Platform Stack**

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

18 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

<span id="page-17-0"></span>**6.1.3 AUTOSAR Adaptive Application**

tation for pre-defined platform functionality.

source code itself (source code compatibility).

parts.

same vehicle.

the contents of the standard.

versions of the same service.

Architecture

There are currently no quality scenarios defined for the AUTOSAR Adaptive Platform.

19 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-18-0"></span>**6.2 Quality Scenarios**

Architecture

Watchdog

«aapNativeInterf... Platform Health Management:: WatchdogInterface

«aapInternal» TCP/IP Stack

<span id="page-19-0"></span>**7 System Scope and Context**

tion partners for the AUTOSAR Adaptive Platform.

«aapInternal» Multi-Process System Interface

<span id="page-19-5"></span><span id="page-19-1"></span>**7.1 Adaptive Application**

<span id="page-19-2"></span>**7.2 Dependencies**

<span id="page-19-3"></span>**7.2.1 Crypto Provider**

AUTOSAR Adaptive Platform

This chapter provides an overview of the AUTOSAR Adaptive Platform system context by separating the AUTOSAR Adaptive Platform and its communication partners (e.g., external systems). Considering Figure [7.1,](#page-19-4) there are three categories of communica-

Adaptive Application

«aapInternal» Non-volatile Storage

<span id="page-19-4"></span>**Figure 7.1: Overview of AUTOSAR Adaptive Platform and its context**

The AUTOSAR Adaptive Platform is conceptually a middleware. AUTOSAR Adaptive Platform provides services to [Adaptive Application](#page-19-5)s beyond those available from the underlying operating system, drivers, and extensions (cf. Section [7.2\)](#page-19-2). Section [7.3](#page-20-2) describes the third category that are external systems communicating with (an

[Adaptive Application](#page-19-5)s are built on the functionality provided by the AUTOSAR Adaptive Platform. They directly use the various interfaces provided by the individual building blocks of AUTOSAR Adaptive Platform described in more detail in chapter [9.](#page-28-0)

Crypto Provider is a component that provides implementations of cryptographic

20 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use»

«use» «use» «use» «use»

«use»

Operating System

«aapInternal» Single-Process POSIX API

[Adaptive Application](#page-19-5) via) AUTOSAR Adaptive Platform.

routines and hash functions to the AUTOSAR Adaptive Platform.

Architecture

The [Operating System](#page-20-4) is the main component that AUTOSAR Adaptive Platform uses to provide its services. The [Operating System](#page-20-4) controls processes and threads, and provides inter-process communication facilities. The [Operating Sys](#page-20-4)[tem](#page-20-4) also provides access to network interfaces, protocols like TCP/IP, and access to

The [Watchdog](#page-20-5) is a component to control the hardware watchdog of the machine an

AUTOSAR Adaptive Platform

**Figure 7.2: Overview of the AUTOSAR Adaptive Platform and external systems**

The AUTOSAR Adaptive Platform supports applications that are operated in heterogeneous environments. This section lists the external systems that AUTOSAR Adaptive

There may be many [Adaptive Application](#page-19-5)s deployed in a vehicle on different Machines. An [Adaptive Application](#page-19-5) that does not run on the current instance of the AUTOSAR Adaptive Platform is therefore an external system to the AUTOSAR Adaptive Platform. Such [Adaptive Application](#page-19-5)s may exchange data such as sensor

21 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-20-4"></span><span id="page-20-0"></span>**7.2.2 Operating System**

non-volatile storage.

<span id="page-20-5"></span><span id="page-20-1"></span>**7.2.3 Watchdog**

AUTOSAR Adaptive Platform runs on.

«flow»

«flow»

or status information by means of ara::com service interfaces.

<span id="page-20-2"></span>**7.3 External Systems**

Diagnostic Client

Backend

Platform is intended to interface.

<span id="page-20-3"></span>**7.3.1 AUTOSAR Adaptive Application**

Architecture

AUTOSAR AP R22-11

AUTOSAR Classic Platform

Third-party Platform

Adaptive Application

«flow»

«flow»

«flow»

The [AUTOSAR Classic Platform](#page-21-4) is the main platform for deeply-embedded applications such as sensor/actor systems. [Adaptive Application](#page-19-5)s may require access for example to sensor data provided by an [AUTOSAR Classic Platform](#page-21-4) ECU

Besides the both platforms (AUTOSAR Adaptive Platform and [AUTOSAR Classic](#page-21-4) [Platform](#page-21-4)) provided by AUTOSAR, there may be ECUs in a vehicle and other systems that are built on different platforms that need to communicate with an [Adaptive](#page-19-5)

A [Diagnostic Client](#page-21-5) uses the diagnostic services provided by the AUTOSAR

A [Backend](#page-21-6) system provides Software Packages for download and controls the

22 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

update process via [Update and Configuration Management](#page-105-2).

<span id="page-21-4"></span><span id="page-21-0"></span>**7.3.2 AUTOSAR Classic Platform**

and vice versa.

<span id="page-21-1"></span>**7.3.3 Third-party Platform**

<span id="page-21-5"></span><span id="page-21-2"></span>**7.3.4 Diagnostic Client**

Adaptive Platform.

<span id="page-21-6"></span><span id="page-21-3"></span>**7.3.5 Backend**

[Application](#page-19-5) via AUTOSAR Adaptive Platform.

Architecture

The AUTOSAR Adaptive Platform is a standard for an automotive middleware. It is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to its implementers by defining requirements and software

To support the complex applications, while allowing maximum flexibility and scalability in processing distribution and compute resource allocations, AUTOSAR Adaptive Platform follows the concept of a service-oriented architecture (SOA). In a serviceoriented architecture a system consists of a set of services, in which one may use another in turn, and applications that use one or more of the services depending on its needs. Often service-oriented architectures exhibit system-of-system characteristics, which AUTOSAR Adaptive Platform also has. A service, for instance, may reside on a local ECU that an application also runs, or it can be on a remote ECU, which is also running another instance of AP. The application code is the same in both cases the communication infrastructure will take care of the difference providing transparent communication. Another way to look at this architecture is that of distributed computing, communicating over some form of message passing. At large, all these represent the same concept. This message passing, communication-based architecture can also benefit from the rise of fast and high-bandwidth communication such as Ethernet.

The building blocks of the AUTOSAR Adaptive Platform architecture are refined stepby-step in this document according to the model depicted in figure [8.1.](#page-23-1) The top-level categories are chosen to give an overview from a users perspective what kind of functionality the AUTOSAR Adaptive Platform provides. A category contains one or more Functional Clusters. The Functional Clusters of the AUTOSAR Adaptive Platform are defined to group a specific coherent technical functionality. Functional Clusters themselves specify a set of interfaces and components to provide and realize that technical functionality. The building block view also contains information of the Functional Clusters interdependencies based on interfaces from other Functional Clusters they use. However, note that these interdependencies are recommendations rather than strict specifications because they would constrain implementa-

23 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

specifications that need to be fulfilled without specifying how.

<span id="page-22-0"></span>**8 Solution Strategy**

<span id="page-22-1"></span>**8.1 Architectural Approach**

<span id="page-22-2"></span>**8.2 Decomposition Strategy**

tions.

Architecture

Functional Clusters within the platform. Internal interfaces shall be realized by components that are part of the respective stack implementation (i.e., another Functional Cluster, additional middleware, drivers, or the operat-

only by Functional Clusters within the platform. Platform extension interfaces shall be realized either by third-party components (including application-level components) or components are part of the respective stack implementation (i.e., another Functional Cluster, additional middleware, drivers, or the op-

form. Such interfaces may be used by Adaptive Applications and other Functional Clus-

gramming language of the stack implemen-

**Category**

**Functional Cluster**

1..\*

<span id="page-23-1"></span>**Interface Component** 1..\* 1..\*

**Figure 8.1: Type model of building blocks**

The UML diagrams presented in this document use a UML profile to provide a more precise semantics of the elements and relationships. Table [8.1](#page-23-2) provides an overview of the stereotypes in that profile and their semantics. The names of all stereotypes that are specific to the AUTOSAR architecture are prefixed with *aap* (short for AUTOSAR Architecture Profile) to make them easily distinguishable from standard UML stereo-

aapInternal Interface Internal interfaces shall be used only by

aapPlatformExtension Interface Platform extension interfaces shall be used

aapAPI Interface An interface of the public API of the plat-

aapNativeInterface Interface An interface defined in the respective pro-

24 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

tation.

ing system).

erating system).

ters within the platform.

<span id="page-23-2"></span>**Stereotype Metaclass Semantics**

<span id="page-23-0"></span>**8.3 UML Profile**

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

**Stereotype Metaclass Semantics**

aapProvidedPort Usage, Realiza-

aapRequiredPort Usage, Realiza-

<span id="page-24-0"></span>**8.4 Technology**

<span id="page-24-1"></span>**8.4.1 Implementation Language**

<span id="page-24-2"></span>**8.4.2 Parallel Processing**

aapPortInterface Interface An aapPortInterface relates to an ele-

aapAraComServiceInterface Interface An ara::com service interface defined and

aapFunctionalCluster Component A functional cluster of the AUTOSAR Adap-

aapServiceMethod Operation A method specified as part of an ara::com

aapServiceField Attribute A field specified as part of an ara::com ser-

aapServiceEvent Attribute An event specified as part of an ara::com ser-

**Table 8.1: Overview of Stereotypes**

C++ is the programming language of choice for the AUTOSAR Adaptive Platform and [Adaptive Application](#page-19-5)s. C++ was chosen due to its safer programming model (compared to C) and availability of certified compilers that produce highly optimized machine code. Such properties are especially important for safety- and performancecritical, real-time applications (such as typical [Adaptive Application](#page-19-5)s) where C++

Although the design for AUTOSAR Adaptive Platform as a service-oriented architecture inherently leverages parallel processing, the advancement of (heterogeneous) many-

25 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

has become more and more popular in the software industry and academics.

aapCallbackMethod Operation A method that acts as a callback.

tion

tion

Architecture

core processors offers additional opportunities. The AUTOSAR Adaptive Platform is designed to scale its functionality and performance as (heterogeneous) many-core technologies advance. Hardware and platform interface specifications are one part of that equation. However, advancements in operating system and hypervisor technologies as well as development tools (for example automatic parallelization) are also crucial and are to be fulfilled by AUTOSAR Adaptive Platform providers, the software

The architecture of the AUTOSAR Adaptive Platform is based on several design prin-

AUTOSAR Adaptive Platform aims to leverage existing standards and specifications wherever possible. For example, AUTOSAR Adaptive Platform ist built on the existing and open C++ standard (cf. Section [8.4.1\)](#page-24-1) to facilitate a faster development of the AUTOSAR Adaptive Platform itself and benefiting from the eco-systems of such standards. It is, therefore, a critical focus in developing the AUTOSAR Adaptive Platform specification not to casually introduce a new replacement functionality that an existing standard already offers. For instance, no new interfaces are casually introduced just because an existing standard provides the functionality required but the interface is

The SOLID principles [\[7\]](#page-175-6) are a central part of the design principles of AUTOSAR. While these five principles are all valid, only the Single-responsibility Principle, the Interface Segregation Principle and the Dependency Inversion Principle are relevant on the ab-

The single-responsibility principle (SRP,SWEBOK3) [\[7\]](#page-175-6) states that a component or class should be responsible for a single part of the overall functionality provided by the software. That responsibility should be encapsulated by the component or class. The services provided by the component or class (via its interface(s)) should be closely

26 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

straction level of this document. Therefore, they are elaborated in the following.

industry, and academics.

<span id="page-25-0"></span>**8.5 Design Principles**

ciples that are outlined below.

superficially hard to understand.

**8.5.2.1 Single-responsibility Principle**

<span id="page-25-2"></span>**8.5.2 SOLID principles**

aligned with its responsibility.

<span id="page-25-1"></span>**8.5.1 Leveraging existing standards**

Architecture

The single-responsibility principle minimizes the reasons (i.e. a change to the single responsibility) that require a change to its interface. Thus, it minimizes impact on clients

The interface segregation principle (ISP) [\[7\]](#page-175-6), [\[8\]](#page-175-7) states that clients should not be forced to depend on methods that they don't use. As a consequence of the interface segre-

Similar to the single-responsibility principle, the segregation of interfaces reduce the impact of a change to an interface to the clients and suppliers of an segregated inter-

The dependency inversion principle (DIP) [\[7\]](#page-175-6), [\[8\]](#page-175-7) states that high-level building blocks should not depend on low-level building blocks. Both should depend on abstractions (e.g. interfaces). Furthermore, the dependency inversion principle states that abstractions (e.g. interfaces) should not depend on details. Details (e.g. a concrete imple-

The dependency inversion principle results in a decoupling of the implementations of building blocks. This is important to scale implementation efforts (cf. Section [5.2\)](#page-13-0) and

The acyclic dependencies principle (ADP) [\[7\]](#page-175-6), [\[8\]](#page-175-7) states that dependencies between

The acyclic dependencies principle helps to identify participating building blocks and reason about error propagation and freedom from interference. In general, it also reduces the extend of building blocks to consider during activities such as test, build and

The AUTOSAR Adaptive Platform supports the incremental deployment of applications, where resources and communications are managed dynamically to reduce the effort for software development and integration, enabling short iteration cycles. Incremental deployment also supports explorative software development phases. For product delivery, the AUTOSAR Adaptive Platform allows the system integrator to carefully

27 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of such an interface and leads to a more maintainable architecture (or code).

gation principle, interfaces should be split up to reflect different roles of clients.

**8.5.2.2 Interface Segregation Principle**

**8.5.2.3 Dependency Inversion Principle**

mentation) should depend on abstractions.

<span id="page-26-0"></span>**8.5.3 Acyclic Dependencies Principle**

building blocks should form a directed acyclic graph.

to perform proper integration tests.

face.

deployment.

<span id="page-26-1"></span>**8.6 Deployment**

Architecture

limit dynamic behavior to reduce the risk of unwanted or adverse effects allowing safety qualification. Dynamic behavior of an application will be limited by constraints stated in the Execution Manifest (cf. Section [13.8\)](#page-168-0), for example, dynamic allocation of resources and communication paths are only possible in defined ways, within configured ranges. Implementations of an AUTOSAR Adaptive Platform may further remove dynamic capabilities from the software configuration for production use. Examples of

reduced behavioral dynamics might be:

• Pre-determination of the service discovery process

• Fixed allocation of processes to CPU cores

• Execution of authenticated code only

<span id="page-27-0"></span>**8.7 Verification and Validation**

specifications.

• Access to pre-existing files in the file-system only

• Restriction of dynamic memory allocation to the startup phase only

• Constraints for AUTOSAR Adaptive Platform API usage by applications

The AUTOSAR Adaptive Platform standard uses a dedicated implementation of the standard (AUTOSAR Adaptive Platform Demonstrator) to validate the requirements and to verify the (still abstract) software design imposed by the individual software

28 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Fair scheduling policy in addition to priority-based scheduling

Architecture

This chapter provides an overview of the static structure of the AUTOSAR Adaptive Platform by describing the high-level building blocks and their inter-dependencies. Please note that the use of interfaces between Functional Clusters in the AU-TOSAR Adaptive Platform is currently not standardized. Some aspects, for example, access management, are also not yet fully incorporated and standardized in all Func-

Figure [9.1](#page-28-3) provides an overview of the different categories of building blocks available in the AUTOSAR Adaptive Platform. The categories are explained in more detail in the

**Figure 9.1: Overview of the AUTOSAR Adaptive Platform and its building block cate-**

The description of all building blocks (FunctionalClusters) in this section uses the same pattern. Each FunctionalCluster is described in a separate section of the document. Such a section starts with an overview of the responsibilities of the FunctionalCluster followed by a sub-section called "Defined interfaces". The subsection "Defined interfaces" lists all architectural interfaces specified in the namespace

29 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of the FunctionalCluster. Each interface is detailed in a separate table.

Runtime Communication Storage

Security Safety Configuration

<span id="page-28-0"></span>**9 Building Block View**

tional Clusters.

<span id="page-28-1"></span>**9.1 Overview**

subsequent sections.

AUTOSAR Adaptive Platform

<span id="page-28-3"></span>Diagnostics

<span id="page-28-2"></span>**9.1.1 Description pattern**

**gories**

Architecture

The subsection "Provided interfaces" then lists all interfaces provided by the FunctionalCluster (i.e. it is fully implemented by the FunctionalCluster) to other

The last subsection "Required interfaces" lists all interfaces required by the FunctionalCluster from other FunctionalClusters and external components like

**Figure 9.2: Functional Clusters in category Runtime**

*Responsibilities:* [Execution Management](#page-29-2) is responsible to control Processes of the AUTOSAR Adaptive

mechanisms, a trusted platform can be established.

Platform and [Adaptive Application](#page-19-5)s. That is, it starts, configures, and stops Processes as configured in Function Group States using interfaces of the [Operating System](#page-20-4). The [Operating System](#page-20-4) is responsible for runtime scheduling of those Processes. The configuration

[Execution Management](#page-29-2) is the entry point of AUTOSAR Adaptive Platform and is started by the [Operating System](#page-20-4) during system boot. [Execution Management](#page-29-2) then controls the startup and shutdown of the AUTOSAR Adaptive Platform (see use cases [Start Adaptive Platform](#page-134-2) and [Shutdown Adaptive Platform](#page-135-0) for details). [Execution Management](#page-29-2) optionally supports authenticated startup where it maintains the chain of trust when starting from a Trust Anchor. During authenticated startup [Execution Management](#page-29-2) validates the authenticity and integrity of

of Processes that [Execution Management](#page-29-2) performs includes limiting their resource consumption (CPU time, memory) using Resource Groups provided by the [Operating](#page-20-4)

Processes and shall prevent their execution if violations are detected. Through these

30 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapFunctionalCluster» State Management

daemon-based

«aapFunctionalCluster» Log and Trace

FunctionalClusters.

the operating system.

«aapFunctionalCluster» Execution Management

«aapFunctionalCluster» Operating System Interface

<span id="page-29-2"></span><span id="page-29-1"></span>**9.2.1 Execution Management**

*Name:* Execution Management

[System](#page-20-4).

*Short Name:* exec *Category:* Runtime *Daemon-based:* Yes

<span id="page-29-0"></span>**9.2 Runtime**

daemon-based

Architecture

AUTOSAR AP R22-11

«aapFunctionalCluster» Core

The interfaces of [Execution Management](#page-29-2) are categorized into interfaces for state reporting (see Section [9.2.1.1.1\)](#page-30-0), interfaces for the deterministic execution (see Section

All processes started by [Execution Management](#page-29-2) (i.e. all processes of the AU-TOSAR Adaptive Platform and all processes of Adaptive Applications) shall report their execution state back to [Execution Management](#page-29-2) via the [ExecutionClient](#page-30-2) interface

> «aapFunctionalCluster» Execution Management

<span id="page-30-2"></span>**Figure 9.3: Interfaces for state reporting**

*Description:* This interface provides functionality for a Process to report its execution state to [Execution](#page-29-2)

*Operations:* ReportExecutionState Report the internal state of a Process to [Execution](#page-29-2)

The [DeterministicClient](#page-31-0) API (cf. Figure [9.4\)](#page-31-1) provides operations to perform determin-

31 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Management](#page-29-2).

«aapAPI,aapNativeInterface» ExecutionClient + ReportExecutionState(ExecutionState): Result

«use»

Adaptive Application

<span id="page-30-3"></span>daemon-based

[9.2.1.1.2\)](#page-30-1), and interfaces for [State Management](#page-35-1) (see Section [9.2.1.1.3\)](#page-32-0).

**9.2.1.1 Defined interfaces**

*Name:* ExecutionClient *Technology:* Native interface *Usage:* Public API

istic execution of tasks.

[Management](#page-29-2).

<span id="page-30-1"></span>**9.2.1.1.2 Interfaces for deterministic execution**

(cf. Figure [9.3\)](#page-30-3).

<span id="page-30-0"></span>**9.2.1.1.1 Interfaces for state reporting**

Architecture

«aapAPI,aapNativeInterface» WorkerRunnable + Run(ValueType, WorkerThread)

«use»

redundantly executed deterministic clients.

the next activation is triggered by the runtime.

is unique for each container element in the worker pool.

<span id="page-31-1"></span>«aapFunctionalCluster»

<span id="page-31-0"></span>**Figure 9.4: Interfaces for deterministic execution**

*Description:* This interface provides the functionality for an application to run a cyclic deterministic execution.

*Description:* This interface is used to implement worker runnables for the [DeterministicClient.](#page-31-0)

*Description:* This interface is used to implement worker threads for the [DeterministicClient.](#page-31-0)

*Operations:* Run Runs the deterministic client worker runnable.

*Operations:* GetRandom Returns a deterministic pseudo-random number which

32 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Each modelled Process which needs support for cyclic deterministic execution has to instantiate

GetRandom Returns a deterministic sequence of random numbers.

<span id="page-31-2"></span>WaitForActivation Blocks and returns with a process control value when

GetActivationTime Get the timestamp of the activation point. GetNextActivationTime Get the timestamp of the next activation point.

RunWorkerPool Runs tasks in a deterministic worker pool. SetRandomSeed Seed the random number generator used for

+ GetRandom()

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» WorkerThread

Execution Management daemon-based

«aapAPI,aapNativeInterface» DeterministicClient

+ GetActivationTime() + GetNextActivationTime() + GetRandom() + RunWorkerPool() + SetRandomSeed() + WaitForActivation()

*Name:* DeterministicClient *Technology:* Native interface *Usage:* Public API

*Name:* WorkerRunnable *Technology:* Native interface *Usage:* Public API

*Name:* WorkerThread *Technology:* Native interface *Usage:* Public API

*Operations:*

this interface.

Architecture

«aapAPI,aapPortInterface» FunctionGroupState

[FunctionGroup](#page-33-0) to an undefined [FunctionGroupState.](#page-32-3)

unexpectedly to an undefined [FunctionGroupState,](#page-32-3) i.e. without previous request by [SetState\(\).](#page-32-4) The affected [FunctionGroup](#page-33-0) is provided as an argument to the

invoked if a [FunctionGroup](#page-33-0) changes its state

«aapProvidedPort»

<span id="page-32-0"></span>**9.2.1.1.3 Interfaces for State Management**

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

error detection and error handling.

their [FunctionGroupStates](#page-32-3).

daemon-based

+ GetExecutionError()

+ StateClient(function)

daemon-based

*Name:* FunctionGroupState *Technology:* Port interface

<span id="page-32-3"></span>ModeDeclaration

*Description:* Represents a Function Group State defined in the Manifest.

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Name:* StateClient *Technology:* Native interface *Usage:* Public API

*Operations:*

The [StateClient](#page-32-1) API (cf. Figure [9.5\)](#page-32-2) provides operations to control [FunctionGroups](#page-33-0) and

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

> > «aapRequiredPort» «aapRequiredPort»

«use» «use»

«use» «aapProvidedPort»

<span id="page-32-2"></span>«aapFunctionalCluster» Execution Management

<span id="page-32-1"></span>**Figure 9.5: Interfaces for State Management**

*Description:* This interface provides the functionality to request [FunctionGroupState](#page-32-3) transitions and to perform

33 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetExecutionError Returns the execution error which changed the given

GetInitialMachineStateTransitionResult Retrieve the result of Machine State initial transition to Startup state.

<span id="page-32-4"></span>SetState Request a [FunctionGroupState](#page-32-3) transition for a single [FunctionGroup.](#page-33-0)

callback.

StateClient Constructor of this interface. It requires a callback to be

Architecture

*Name:* FunctionGroup *Technology:* Port interface

<span id="page-33-0"></span>ModeDeclarationGroup

«aapFunctionalClust... Platform Health Management daemon-based

*Description:* Represents a Function Group defined in the Manifest.

«aapFunctionalCluster» Execution Management

**Figure 9.6: Users of the ExecutionClient interface**

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

> > «aapRequiredPort» «aapRequiredPort»

«use» «use»

«use» «aapProvidedPort»

«aapFunctionalCluster» Execution Management

**Figure 9.7: Users of the State Management interfaces**

[Diagnostic Management](#page-116-1) [Platform Health Management](#page-100-2)

[State Management](#page-35-1)

[Time Synchronization](#page-55-1) 5

34 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use» «use» «use»

«aapFunctionalClust... Diagnostic Management

«aapFunctionalClust... Update and Configuration Management daemon-based

> «aapAPI,aapPortInterface» FunctionGroupState

«aapProvidedPort»

daemon-based

*Generated:* No

«aapFunctionalClust... State Management

daemon-based

*Usage:* Public API

**9.2.1.2 Provided interfaces**

+ ReportExecutionState(ExecutionState): Result

daemon-based

+ GetExecutionError()

+ StateClient(function)

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

*Interface Requiring functional clusters*

daemon-based

[Execution Management:](#page-29-2)[:ExecutionClient](#page-30-2)

*Meta-model interface type:*

daemon-based

Architecture

AUTOSAR AP R22-11

«aapFunctionalClust... Time Synchronization

daemon-based

4

**Table 9.1: Interfaces provided by Execution Management to other Functional Clusters**

«aapFunctionalCluster» Execution Management

«aapRequiredPort» «use» «use»

**Figure 9.8: Interfaces required by Execution Management**

Multi-Process System Interface [Execution Management](#page-29-2) shall use this interface to start, configure and control os-level processes.

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Execution Management](#page-29-2) shall use this interface to log standardized messages. [Persistency:](#page-62-1)[:KeyValueStorage](#page-65-0) [Execution Management](#page-29-2) should use this interface to read/write persistent data. [Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0) [Execution Management](#page-29-2) shall use this interface to enable supervision

5

35 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Execution Management:](#page-29-2)[:WorkerRunnable](#page-31-2) [Execution Management](#page-29-2) shall use this interface to execute

«aapFunctionalCluster» Time Synchronization

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

daemon-based

*Interface Purpose*

[Adaptive Intrusion Detection System Manager:](#page-95-1)[:](#page-96-0)

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

[Update and Configuration Management](#page-105-2)

*Interface Requiring functional clusters*

[Execution Management:](#page-29-2)[:FunctionGroup](#page-33-0) [State Management](#page-35-1) [Execution Management:](#page-29-2)[:FunctionGroupState](#page-32-3) [State Management](#page-35-1) [Execution Management:](#page-29-2)[:StateClient](#page-32-1) [State Management](#page-35-1)

**9.2.1.3 Required interfaces**

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

[EventReporter](#page-96-0)

Architecture

AUTOSAR AP R22-11

«aapInternal» Multi-Process System Interface + SetProcessConfiguration() + StartProcess() + TerminateProcess()

«aapAPI,aapPortInterface» SupervisedEntity + ReportCheckpoint()

«use»

«aapFunctionalClust... Platform Health Management daemon-based

[Execution Management](#page-29-2) shall use this interface to report security

[WorkerRunnables](#page-31-2) using its [DeterministicClient](#page-31-0) implementation.

of its process(es) by [Platform Health Management](#page-100-2).

events (e.g., verification failure of an executable).

Operating System

configuration of its [DeterministcClient](#page-31-0) and information about Function

The [DeterministicClient](#page-31-0) implementation in [Execution Management](#page-29-2) should use this interface to synchronize execution of [DeterministicClients](#page-31-0).

Groups and Processes from the Manifests.

4

**Table 9.2: Interfaces required by Execution Management**

*Responsibilities:* [State Management](#page-35-1) determines the desired target state of the AUTOSAR Runtime for Adaptive

individual Function Groups to the respective Function Group States.

The interfaces of [State Management](#page-35-1) are categorized into interfaces for triggering state changes (see Section [9.2.2.1.1\)](#page-35-2), interfaces for diagnostic reset (see Section [9.2.2.1.2\)](#page-36-0), interfaces for requesting a Power Mode (see Section [9.2.2.1.3\)](#page-37-0), and interfaces for interaction with [Update and Configuration Management](#page-105-2) (see Section

[State Management](#page-35-1) provides several interface blueprints to get and set its internal

36 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Applications based on various application-specific inputs. That target state is the set of active Function Group States of all Function Groups running on the AUTOSAR Runtime for Adaptive Applications. [State Management](#page-35-1) delegates to [Execution Management](#page-29-2) to switch the

[State Management](#page-35-1) is a unique component in the AUTOSAR Adaptive Platform because it is not part of an AUTOSAR Adaptive Platform stack. The logic of [State Management](#page-35-1) currently needs to be implemented as application-specific code and then configured and integrated with an AUTOSAR

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Execution Management](#page-29-2) shall use this interface to read the

*Interface Purpose*

[Time Synchronization:](#page-55-1)[:SynchronizedTimeBase](#page-58-0)

<span id="page-35-1"></span><span id="page-35-0"></span>**9.2.2 State Management**

*Short Name:* sm *Category:* Runtime *Daemon-based:* Yes

*Name:* State Management

**9.2.2.1 Defined interfaces**

[9.2.2.1.4\)](#page-38-0).

state (cf. Figure [9.9\)](#page-36-1).

Adaptive Platform stack.

<span id="page-35-2"></span>**9.2.2.1.1 Interfaces for triggering state changes**

[Consumer](#page-58-0)

Architecture

«aapAraComServiceInterface,aapAPI» TriggerInOut\_{StateGroup} «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapProvidedPort»

way to inform [Adaptive Application](#page-19-5)s about

way to inform [Adaptive Application](#page-19-5)s about

changes within [State Management](#page-35-1).

changes within [State Management](#page-35-1).

+ Notifier + Trigger

project-specific way.

<span id="page-36-1"></span>«aapFunctionalCluster» State Management

**Figure 9.9: Interfaces for triggering state changes**

*Description:* This interface is to be used by [Adaptive Application](#page-19-5)s to trigger [State Management](#page-35-1) to

*Description:* This interface is to be used by [Adaptive Application](#page-19-5)s to be informed when [State](#page-35-1)

*Fields:* Notifier To be set by [State Management](#page-35-1) in a project-specific

*Description:* This interface is to be used by [Adaptive Application](#page-19-5)s to trigger [State Management](#page-35-1) to change its internal state and to get information when it is carried out.

The [DiagnosticReset](#page-37-1) interface propagates a diagnostic reset request [\(DiagnosticRe](#page-37-2)[set::message\(\)\)](#page-37-2) to all affected Processes. These Processes then shall answer the

37 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Notifier To be set by [State Management](#page-35-1) in a project-specific

Trigger A value to be evaluated by [State Management](#page-35-1) in a

project-specific way.

[Management](#page-35-1) has changed its internal state.

<span id="page-36-0"></span>**9.2.2.1.2 Interfaces for requesting a diagnostic reset**

diagnostic reset request by calling [DiagnosticReset::event\(\).](#page-37-3)

*Fields:* Trigger A value to be evaluated by [State Management](#page-35-1) in a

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

change its internal state.

+ Trigger

«aapAraComServiceInterface,aapAPI» TriggerIn\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort» Architecture

shall call this method to provide an answer to [State](#page-35-1)

«aapFunctionalCluster» State Management

«aapProvidedPort»

<span id="page-37-1"></span>**Figure 9.10: Interface for handling a diagnostic reset**

The [PowerMode](#page-38-1) interface propagates a diagnostic Power Mode request [\(Power-](#page-38-2)[Mode::message\(\)\)](#page-38-2) to all running Processes. These Processes then shall answer

> «aapFunctionalCluster» State Management

«aapProvidedPort»

**Figure 9.11: Interface for handling a Power Mode request**

38 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapAraComServiceInterfa... PowerMode «aapAccessControlled, aapService... + event(PowerModeRespMsg\*) + message(PowerModeMsg\*)

«use» «aapRequiredPort»

Adaptive Application

daemon-based

<span id="page-37-3"></span>event All Processes which got a diagnostic reset request

<span id="page-37-2"></span>message Sends a diagnostic reset message to all affected Processes.

[Management](#page-35-1).

«aapAPI,aapAraComServiceInterface» DiagnosticReset

Adaptive Application «aapFunctionalCluster»

daemon-based

Diagnostic Management

«use» «aapRequiredPort»

daemon-based

<span id="page-37-0"></span>**9.2.2.1.3 Interfaces for requesting a Power Mode**

the Power Mode request by calling [PowerMode::event\(\).](#page-38-3)

*Name:* DiagnosticReset

*Usage:* Public API

*Operations:*

*Technology:* ara::com service interface

«aapAccessControlled, aapServiceMethod» + event(DiagnosticResetRespMsg\*) + message(DiagnosticResetMsg\*)

*Description:* This interface provides functionality to handle diagnostic reset requests.

«use» «aapRequiredPort» Architecture

request shall call this method to provide an answer to

*Name:* PowerMode

*Usage:* Public API

*Name:* UpdateRequest

*Usage:* Internal

*Operations:*

*Technology:* ara::com service interface

Clusters.

*Operations:*

*Technology:* ara::com service interface

*Description:* This interface provides functionality to handle Power Mode requests.

<span id="page-38-3"></span><span id="page-38-1"></span>event All Processes which have received a Power Mode

Processes.

<span id="page-38-2"></span>message Sends a Power Mode request to all running

<span id="page-38-0"></span>**9.2.2.1.4 Interfaces for interaction with Update and Configuration Management**

UCM Subordinate

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«use» «aapRequiredPort»

«aapFunctionalCluster» State Management

«aapProvidedPort»

<span id="page-38-4"></span>**Figure 9.12: Interface for software update handling**

*Description:* This interface is intended to be used by [Update and Configuration Management](#page-105-2) to interact

StopUpdateSession Ends an update session. 5

39 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

with [State Management](#page-35-1) to perform updates (including installation and removal) of Software

PrepareRollback Prepares the affected Function Groups for a rollback. PrepareUpdate Prepares the affected Function Groups for an update. RequestUpdateSession Requests an update session. [State Management](#page-35-1)

ResetMachine Requests an orderly reset of the Machine. Before the

state to be updated.

shall be persisted.

might decline this request when the Machine is not in a

reset is performed all information within the Machine

daemon-based

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

[State Management](#page-35-1).

Architecture

4

«aapFunctionalCluster» State Management

**Figure 9.13: Users of the State Management interfaces**

[Diagnostic Management](#page-116-1)

**Table 9.3: Interfaces provided by State Management to other Functional Clusters**

40 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**9.2.2.2 Provided interfaces**

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

«use» «aapRequiredPort»

«aapFunctionalCluster» Diagnostic Management

> «aapAPI,aapAraComServiceInter... DiagnosticReset «aapAccessControlled, aapServic... + event(DiagnosticResetRespMsg\*) + message(DiagnosticResetMsg\*)

*Interface Requiring functional clusters*

[State Management:](#page-35-1)[:UpdateRequest](#page-38-4) [Update and Configuration Management](#page-105-2)

[Diagnostic Management:](#page-116-1)[:EcuResetRequest](#page-125-1) [Diagnostic Management](#page-116-1) [Platform Health Management:](#page-100-2)[:RecoveryAction](#page-102-0) [Platform Health Management](#page-100-2) [State Management:](#page-35-1)[:DiagnosticReset](#page-37-1) [Diagnostic Management](#page-116-1)

«use» «aapRequiredPort»

daemon-based

[Control](#page-125-0)

[Diagnostic Management:](#page-116-1)[:Communication](#page-125-0)

daemon-based

VerifyUpdate Verifies the affected Function Groups after an update.

UCM Subordinate

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«aapProvidedPort» «aapProvidedPort» «aapProvidedPort»

«use» «aapRequiredPort»

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

Architecture

AUTOSAR AP R22-11

«aapPortInterface,aapAPI» RecoveryAction + GetGlobalSupervisionStatus()

«use»

«aapFunctionalCluster» Platform Health Management

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

«aapFunctionalCluster» State Management

> «aapFunctionalClust... Diagnostic Management daemon-based

«aapRequiredPort» «aapRequiredPort»

«use» «aapRequiredPort»

«aapPortInterface,aapAPI» CommunicationControl + CommCtrlRequest() + Offer() + StopOffer()

«aapAraComServiceInterface,aapAPI» NetworkState\_{NetworkHandle} «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapFunctionalCluster» Network Management

«aapProvidedPort»

**Figure 9.14: Interfaces required by State Management**

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» Execution Management:: FunctionGroup

«use» «use»

«use» «aapProvidedPort»

«aapFunctionalCluster» Execution Management

**Figure 9.15: Interfaces of Execution Management required by State Management**

41 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ NetworkCurrentState + NetworkRequestedState

**9.2.2.3 Required interfaces**

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

+ ReportCheckpoint()

«aapFunctionalCluster» Platform Health Management

daemon-based

daemon-based

+ GetExecutionError()

+ StateClient(function)

«aapAPI,aapNativeInterface» Execution Management::StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

daemon-based

daemon-based

Architecture

AUTOSAR AP R22-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use»

«aapFunctionalClust... Persistency

«aapAPI,aapPortInterface» Execution Management:: FunctionGroupState

«aapProvidedPort»

This interface shall be used to retrieve information about the network

process(es) by [Platform Health Management](#page-100-2).

*Interface Purpose*

[Network Management:](#page-53-1)[:NetworkState\\_{Network](#page-53-2)

<span id="page-41-1"></span><span id="page-41-0"></span>**9.2.3 Log and Trace**

*Short Name:* log *Category:* Runtime *Daemon-based:* No

*Name:* Log and Trace

**9.2.3.1 Defined interfaces**

[\(\).](#page-42-2)

[Handle}](#page-53-2)

[Execution Management:](#page-29-2)[:ExecutionClient](#page-30-2) This interface shall be used to report the state of the [State](#page-35-1)

[Management](#page-35-1) process(es). [Execution Management:](#page-29-2)[:FunctionGroup](#page-33-0) This interface shall be used to request [FunctionGroupState](#page-32-3) transitions and to check their status. [Execution Management:](#page-29-2)[:FunctionGroupState](#page-32-3) This interface shall be used to request [FunctionGroupState](#page-32-3) transitions and to check their status. [Execution Management:](#page-29-2)[:StateClient](#page-32-1) This interface shall be used to request [FunctionGroupState](#page-32-3) transitions. [Log and Trace:](#page-41-1)[:Logger](#page-42-0) [State Management](#page-35-1) shall use this interface to log standardized messages.

status of a NetworkHandle. [Persistency:](#page-62-1)[:KeyValueStorageOperations](#page-65-1) This interface should be used to persist information (e.g. update session). [Persistency:](#page-62-1)[:KeyValueStorage](#page-65-0) This interface should be used to persist information (e.g. update session). [Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0) [State Management](#page-35-1) shall use this interface to enable supervision of its

**Table 9.4: Interfaces required by State Management**

*Responsibilities:* [Log and Trace](#page-41-1) provides functionality to build and log messages of different severity. An

example to a network, a serial bus, the console, and to non-volatile storage.

The entry point to the Log and Trace framework is the [CreateLogger\(\)](#page-42-1) operation that constructs a new [Logger](#page-42-0) context. Afterwards, new messages can be constructed using the [LogStream](#page-43-0) that is returned by the operations in [Logger,](#page-42-0) for example [LogInfo](#page-42-2)

42 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Adaptive Application](#page-19-5) can be configured to forward log messages to various sinks, for

Architecture

«aapAPI,aapNativeInterface» Log and Trace::LogStream

+ Flush(): void + operator<<(): void + WithLocation(): void

«aapFunctionalCluster» Log and Trace

<span id="page-42-0"></span>**Figure 9.16: Interfaces of Log and Trace**

*Description:* This interface represents a logger context. The logging framework defines contexts which can be

*Description:* This interface provides access to the logging framework and utility operations to control the format

5

43 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of value printed to the log output.

automatically de-registered during process shutdown phase.

seen as logger instances within one application process or process scope. A context will be automatically registered against the Logging back-end during creation phase, as well as

Log Logs a message modeled in the Manifest. LogDebug Creates a [LogStream](#page-43-0) object with Debug severity. LogError Creates a [LogStream](#page-43-0) object with Error severity. LogFatal Creates a [LogStream](#page-43-0) object with Fatal severity. LogInfo Creates a [LogStream](#page-43-0) object with Info severity. LogVerbose Creates a [LogStream](#page-43-0) object with Verbose severity. LogWarn Creates a [LogStream](#page-43-0) object with Warn severity.

IsEnabled Check if the provided log level is enabled in the current configured log level.

<span id="page-42-2"></span>WithLevel Creates a [LogStream](#page-43-0) object with the provided log level.

Arg Create a wrapper object. The wrapper object holds a

BinFormat Conversion of an integer into a binary value. Negatives

<span id="page-42-1"></span>CreateLogger Creates a [Logger](#page-42-0) object, holding the context which is

parameter type length.

registered in the logging framework.

value and an optional name and unit of the value.

are represented in 2's complement. The number of represented digits depends on the overloaded

Adaptive Application

«aapAPI,aapNativeInt... Log and Trace

«use» «use» «use»

+ Arg() + BinFormat() + CreateLogger(): Logger + HexFormat() + remoteClientState()

«aapAPI,aapNativeInterf... Log and Trace::Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

*Name:* Logger

*Operations:*

*Operations:*

*Technology:* Native interface *Usage:* Public API

*Name:* LogOperations *Technology:* Native interface *Usage:* Public API

Architecture

Negatives are represented in 2's complement. The number of represented digits depends on the

message stream. Calling this operation is only necessary if the [LogStream](#page-43-0) is intended to be reused

> «aapFunctionalCluster» Communication Management

«aapFunctionalClus... Persistency

«aapFunctionalCluster» Update and Configuration Management

daemon-based

overloaded parameter type length.

a possibly available remote client.

4

*Description:* This interface provides functionality to construct a single log message by appending data using

*Name:* LogStream *Technology:* Native interface *Usage:* Public API

**9.2.3.2 Provided interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

«use» «use»

«aapFunctionalClu... Execution Management daemon-based

«aapFunctionalClust... Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

*Operations:*

stream operators.

«aapFunctionalClu... State Management daemon-based

> «aapFunctionalClust... Cryptography daemon-based

«aapFunctionalCluster» Platform Health Management

daemon-based

HexFormat Conversion of an integer into a hexadecimal value.

<span id="page-43-0"></span>remoteClientState Fetches the connection state from the DLT back-end of

Flush Sends out the current log buffer and initiates a new

operator<< Writes a value into the log message. Several overloads

«aapFunctionalClust... Identity and Access Management

«use» «use» «use» «use» «use» «use» «use»

WithLocation Add source file location into the message.

«aapAPI,aapNativeInterface» Logger

«aapFunctionalClust... Time Synchronization daemon-based

daemon-based

**Figure 9.17: Users of the Log and Trace interfaces**

44 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

«use»

«use» «use»

within the same scope.

exist to control the output format.

«aapFunctionalClu... Network Management Architecture

[Adaptive Intrusion Detection System Manager](#page-95-1)

[Communication Management](#page-48-2)

[Identity and Access Management](#page-93-1)

[Platform Health Management](#page-100-2)

[Update and Configuration Management](#page-105-2)

«aapInternal» TCP/IP Stack

«use» «use» «use»

Operating System

[Log and Trace](#page-41-1) shall use this interface to determine the timestamps

non-volatile storage, e.g., a file in a filesystem.

modeled messages from the Manifests.

that are associated with log messages.

«aapInternal» Non-volatile Storage

[Diagnostic Management](#page-116-1) [Execution Management](#page-29-2)

[Network Management](#page-53-1)

[State Management](#page-35-1) [Time Synchronization](#page-55-1)

**Table 9.5: Interfaces provided by Log and Trace to other Functional Clusters**

«aapFunctionalCluster» Log and Trace

**Figure 9.18: Interfaces required by LogAndTrace**

Non-volatile Storage [Log and Trace](#page-41-1) should use this interface to write log messages to a

TCP/IP Stack [Log and Trace](#page-41-1) shall use this interface to write log messages to an IP-based network stream.

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Log and Trace](#page-41-1) shall use this interface to read information about

**Table 9.6: Interfaces required by Log and Trace**

45 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

[Time Synchronization:](#page-55-1)[:SynchronizedTimeBase](#page-58-0)

[Consumer](#page-58-0)

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

[Cryptography](#page-69-2)

[Persistency](#page-62-1)

*Interface Requiring functional clusters*

[Log and Trace:](#page-41-1)[:Logger](#page-42-0)

**9.2.3.3 Required interfaces**

Architecture

*Responsibilities:* [Core](#page-45-1) provides functionality for initialization and de-initialization of the AUTOSAR Runtime for Adaptive Applications as well as termination of Processes.

> «aapFunctionalCluster» Core

**Figure 9.19: Interfaces of Core**

The AUTOSAR Adaptive Platform for Applications needs to be initialized by an application before it is used (using [Initialize\(\)\)](#page-45-2) and de-initialized after it is no longer used

*Description:* This interface provides global initialization and shutdown functions that initialize respectively

46 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-45-3"></span>de-initialize data structures and threads of the AUTOSAR Runtime for Adaptive Applications. Deinitialize Destroy all data structures and threads of the AUTOSAR

<span id="page-45-2"></span>Initialize Initializes data structures and threads of the AUTOSAR

Applications is possible.

Applications is possible.

Adaptive Runtime for Applications. After this call, no interaction with the AUTOSAR Adaptive Runtime for

Adaptive Runtime for Applications. Prior to this call, no interaction with the AUTOSAR Adaptive Runtime for

+ Abort() + SetAbortHandler()

«aapAPI,aapNativeInterface» Core

«aapAPI,aapNativeInterf... Core

+ Deinitialize() + Initialize()

**9.2.4.1.1 Interfaces for initialization and de-initialization**

<span id="page-45-1"></span><span id="page-45-0"></span>**9.2.4 Core**

*Name:* Core *Short Name:* core *Category:* Runtime *Daemon-based:* No

**9.2.4.1 Defined interfaces**

(using [Deinitialize\(\)\)](#page-45-3).

*Operations:*

*Name:* InitAndShutdown *Technology:* Native interface *Usage:* Public API

Architecture

**9.2.4.1.2 Interfaces for process termination**

nation facility using [Abort\(\).](#page-46-1)

*Operations:*

*Name:* ProcessTermination *Technology:* Native interface *Usage:* Public API

**9.2.4.2 Provided interfaces**

**9.2.4.3 Required interfaces**

[Core](#page-45-1) currently requires no interfaces.

<span id="page-46-2"></span><span id="page-46-0"></span>**9.2.5 Operating System Interface**

*Name:* Operating System Interface

*Short Name:* n/a *Category:* Runtime *Daemon-based:* No

The AUTOSAR Adaptive Platform for Applications provides an explicit abnormal termi-

<span id="page-46-1"></span>Abort Abort the current process. This function will never return to its caller.

the previously installed one.

SetAbortHandler Set a custom global abort handler function and return

*Description:* This interface provides operation for abnormal termination of processes.

[Core](#page-45-1) currently provides no interfaces to other Functional Clusters.

*Responsibilities:* The [Operating System Interface](#page-46-2) provides functionality for implementing multi-threaded

by [Execution Management](#page-29-2) via interfaces that are implementation specific.

47 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

libraries of the programming language (e.g. Standard C++ Library).

functions are provided as well but no file system APIs.

real-time embedded applications and corresponds to the POSIX PSE51 profile. That profile provides support to create Threads that may be executed in parallel on modern multi-core processors and to control their properties such as stack memory or their scheduling. In addition, primitives for shared resource access are provided such as Semaphores or memory locking. Asynchronous (real-time) signals and message passing enable inter-process communication. High resolution timers and clocks are provided to control real-time behavior precisely. Some input/output

POSIX PSE51 and the [Operating System Interface](#page-46-2) do not provide any means to execute and control Processes. Processes (of the AUTOSAR Adaptive Platform) are entirely controlled

Note that a typical AUTOSAR Adaptive Platform stack will not provide an actual implementation of the [Operating System Interface](#page-46-2) because all functionality is already provided by standard

Architecture

«aapFunctionalCluster» Operating System Interface

<span id="page-47-0"></span>**Figure 9.20: Interfaces defined by Operating System Interface**

*Description:* This interface represents the POSIX PSE51 profile API. The API is not detailed in this document.

«aapFunctionalCluster» Communication Management

«aapFunctionalCluster» Operating System Interface

**Figure 9.21: Users of the OperatingSystemInterface interfaces**

**Table 9.7: Interfaces provided by Operating System Interface to other Functional Clus-**

48 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Communication Management](#page-48-2)

*Interface Requiring functional clusters*

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

Adaptive Application

**9.2.5.1 Defined interfaces**

*Name:* OperatingSystemInterface

*Technology:* Native interface *Usage:* Public API

**9.2.5.2 Provided interfaces**

[Operating System Interface:](#page-46-2)[:OperatingSystem](#page-47-0)

[Interface](#page-47-0)

**ters**

Architecture

«aapFunctionalCluster» Operating System Interface

«aapInternal» Single-Process POSIX API

«use»

Operating System

**Figure 9.22: Interfaces required by Operating System Interface**

Single-Process POSIX API [Operating System Interface](#page-46-2) uses this interface to provide the

**Table 9.8: Interfaces required by Operating System Interface**

«aapFunctionalCluster» Network Management

**Figure 9.23: Functional Clusters in category Communication**

5

49 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

stack.

functionality of the POSIX PSE51 profile, e.g. Threads. Usually the whole POSIX PSE51 profile API will already be provided by the underlying operating system. In this case, the [Operating System](#page-46-2) [Interface](#page-46-2) will not have an implementation in the Adaptive Platform

> «aapFunctionalCluster» Time Synchronization

daemon-based

**9.2.5.3 Required interfaces**

*Interface Purpose*

«aapFunctionalCluster» Communication Management

<span id="page-48-2"></span><span id="page-48-1"></span>**9.3.1 Communication Management**

*Name:* Communication Management

*Short Name:* com

*Daemon-based:* No

*Category:* Communication

<span id="page-48-0"></span>**9.3 Communication**

Architecture

4

communication between applications in a distributed real-time embedded environment. That is, intra-process communication, inter-process communication and inter-machine communication. The latter is also possible with AUTOSAR Classic Platforms and third-party platforms. Communication paths can be established at design-, start-up-, and run-time. [Communication Management](#page-48-2) consists of a generic part that handles brokering and configuration as well as generated skeletons

*Responsibilities:* [Communication Management](#page-48-2) is responsible for all levels of service-oriented and raw

for service providers and respective proxies for service consumers.

The interfaces of [Communication Management](#page-48-2) are categorized into interfaces for raw data streams (see Section [9.3.1.1.1\)](#page-49-0), interfaces for SecOC (see Section [9.3.1.1.2\)](#page-50-0), and interfaces freshness value management (see Section [9.3.1.1.3\)](#page-51-0). Please note that a implementation of [Communication Management](#page-48-2) will generate additional interfaces for each modeled Service, e.g. a Proxy and a Skeleton interface. However,

> «aapFunctionalCluster» Communication Management

**Figure 9.24: Interfaces for raw data streams**

*Description:* This interface provides functionality for a client reading and writing binary data streams over a

5

50 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application

«use» «use»

«aapAPI,aapPortInterface» RawDataStreamServer

«aapProvidedPort»

+ ReadData() + Shutdown() + WaitForConnection() + WriteData()

these generated interfaces are not covered in this document.

«aapAPI,aapPortInterface» RawDataStreamClient

«aapProvidedPort»

RawDataStreamClientInterface

network connection.

+ Connect() + ReadData() + Shutdown() + WriteData()

<span id="page-49-0"></span>**9.3.1.1.1 Interfaces for raw data streams**

*Name:* RawDataStreamClient

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

**9.3.1.1 Defined interfaces**

Architecture

defined by the instance, and establish a connection to

socket connection for the raw data stream defined by

defined by the instance. Both, the receiving and the sending part of the socket connection shall be shut

connection for the raw data stream defined by the

socket connection for the raw data stream defined by

defined by the instance. Both the receiving and the sending part of the socket connection shall be shut

[RawDataStreamServer](#page-50-1) instance for incoming

connection for the raw data stream defined by the

«aapAraComServiceInterface,aapA... VerificationStatus «aapAccessControlled, aapServiceE...

«use» «aapRequiredPort»

«aapProvidedPort»

+ VerificationStatus

4

*Description:* This interface provides functionality for a server reading and writing binary data streams over a

*Operations:*

*Name:* RawDataStreamServer

<span id="page-50-0"></span>**9.3.1.1.2 Interfaces for SecOC**

+ VerifyStatusOverride()

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByDataId «aapAccessControlled, aapServiceMeth...

«use» «aapRequiredPort»

«aapProvidedPort»

<span id="page-50-1"></span>RawDataStreamServerInterface

network connection.

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Connect Sets up a socket connection for the raw data stream

the TCP server. ReadData Requests to read a number of bytes of data from the

the instance. Shutdown Closes the socket connection for the raw data stream

down.

WriteData Requests to write of a number of bytes to the socket

instance.

ReadData Requests to read a number of bytes of data from the

down.

WaitForConnection Initializes the socket and prepare the

«aapFunctionalCluster» Communication Management

**Figure 9.25: Interfaces for SecOC**

51 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ VerifyStatusOverride()

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByFreshnessId «aapAccessControlled, aapServiceMethod»

«aapProvidedPort»

«use» «aapRequiredPort»

Adaptive Application

the instance. Shutdown Closes the socket connection for the raw data stream

connections.

WriteData Requests to write of a number of bytes to the socket

instance.

Architecture

accept or to drop a message with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result allowing additional fault handling in the

accept or to drop a message with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result allowing additional fault handling in the

*Name:* VerificationStatus *Technology:* ara::com service interface

*Name:* VerificationStatusConfigurationByDataId

*Name:* VerificationStatusConfigurationByFreshnessId

<span id="page-51-0"></span>**9.3.1.1.3 Interfaces for freshness value management**

*Technology:* ara::com service interface

*Technology:* ara::com service interface

*Description:* This interface provides an event to informed about the verification status of messages.

*Description:* This interface provides functionality to control the verification status of messages.

*Description:* This interface provides functionality to control the verification status of messages.

+ GetRxFreshness() + GetTxFreshness() + Initialize()

*Operations:* VerifyStatusOverride This service method provides the ability to force to

«aapFunctionalCluster» Communication Management

«use»

<span id="page-51-1"></span>**Figure 9.26: Interfaces for freshness value management**

5

52 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapNativeInterface,aapPlatformExtension» FVM

*Events:* VerificationStatus This event is fired for each verification and holds the

*Operations:* VerifyStatusOverride This service method provides the ability to force to

verification status.

application.

application.

*Usage:* Public API

*Usage:* Public API

*Usage:* Public API

*Name:* FVM

*Technology:* Native interface *Usage:* Platform extension Architecture

4

[Communication Management](#page-48-2) currently provides no interfaces to other Func-

«aapFunctionalCluster» Communication Management

> «aapInternal,aapNativeInt... PolicyDecisionPoint

+ CheckAccess()

«use» «use»

Identity and Access Management

**Figure 9.27: Interfaces required by Communication Management**

TCP/IP Stack [Communication Management](#page-48-2) shall use this interface to establish and

[Communication Management:](#page-48-2)[:FVM](#page-51-1) [Communication Management](#page-48-2) shall use this interface to get freshness

5

53 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Cryptography:](#page-69-2)[:CryptoStack](#page-69-3) [Communication Management](#page-48-2) shall use this interface to establish

events.

values.

control TCP/IP-based network connections.

to ara::com service methods, fields, and events.

GetRxFreshness Obtain the current freshness value for received messages. GetTxFreshness Obtain the current freshness value for transmitted messages.

Initialize Initializes freshness value manager plugin

implementation.

«aapFunctionalCluster» Operating System

«aapFunctionalCluster» Registry

[Communication Management](#page-48-2) shall use this interface to report security

[Communication Management](#page-48-2) shall use this interface to check access

encrypted connections and generate / verify checksums (MAC).

«aapInternal,aapNativeInte... ManifestAccessor

«use» «use»

*Description:* This interface provides functionality for freshness value management.

*Operations:*

**9.3.1.2 Provided interfaces**

**9.3.1.3 Required interfaces**

tional Clusters.

«aapFunctionalClust... Log and Trace

[EventReporter](#page-96-0)

[DecisionPoint](#page-94-0)

«aapFunctionalClust... Cryptography daemon-based

*Interface Purpose*

[Adaptive Intrusion Detection System Manager:](#page-95-1)[:](#page-96-0)

[Identity and Access Management:](#page-93-1)[:Policy](#page-94-0)

«aapAPI,aapNativeInterf... CryptoStack

«aapAPI,aapNativeInterf... Logger

«use»

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Architecture

AUTOSAR AP R22-11

«aapInternal» TCP/IP Stack

[Communication Management](#page-48-2) should use this interface to create and

4

standardized messages.

information from the Manifests.

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Communication Management](#page-48-2) shall use this interface to read service

**Table 9.9: Interfaces required by Communication Management**

*Responsibilities:* [Network Management](#page-53-1) provides functionality to request and query the network states for logical

«aapFunctionalCluster» State Management

«aapAraComServiceInterface,aapAPI» NetworkState\_{NetworkHandle}

«use» «aapRequiredPort»

«aapFunctionalCluster» Network Management

«aapProvidedPort»

<span id="page-53-2"></span>**Figure 9.28: Interfaces for time base providers**

*Description:* This interface provides information about network status per NetworkHandle. This interface is

5

54 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAccessControlled, aapServiceField»

daemon-based

+ NetworkCurrentState + NetworkRequestedState

intended to be used by [State Management](#page-35-1) only.

network handles, Such network handles can be mapped to physical or partial networks.

control Threads used by the implementation.

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Communication Management](#page-48-2) shall use this interface to log

*Interface Purpose*

[Operating System Interface:](#page-46-2)[:OperatingSystem](#page-47-0)

<span id="page-53-1"></span><span id="page-53-0"></span>**9.3.2 Network Management**

*Name:* Network Management

*Category:* Communication

**9.3.2.1 Defined interfaces**

*Name:* NetworkState\_{NetworkHandle} *Technology:* ara::com service interface

*Usage:* Public API

*Short Name:* nm

*Daemon-based:* No

[Interface](#page-47-0)

Architecture

4

«aapFunctionalCluster» State Management

«aapAraComServiceInterface,aapAPI» NetworkState\_{NetworkHandle}

«use» «aapRequiredPort»

«aapFunctionalCluster» Network Management

«aapProvidedPort»

**Figure 9.29: Users of Network Management interfaces**

[State Management](#page-35-1)

**Table 9.10: Interfaces provided by Network Management to other Functional Clusters**

55 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAccessControlled, aapServiceField»

daemon-based

+ NetworkCurrentState + NetworkRequestedState

*Interface Requiring functional clusters*

*Fields:*

[Handle}](#page-53-2)

**9.3.2.2 Provided interfaces**

[Network Management:](#page-53-1)[:NetworkState\\_{Network](#page-53-2)

NetworkCurrentState Indicates if a PNC / VLAN / Physical Network is

NetworkRequestedState Request a PNC / VLAN / Physical Network to get active or to release it.

currently active or not.

Architecture

«aapFunctionalCluster» Network Management

«use» «use»

**Figure 9.30: Interfaces required by Network Management**

TCP/IP Stack [Network Management](#page-53-1) should use this interface to set and to determine

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Network Management](#page-53-1) shall use this interface to read information about

**Table 9.11: Interfaces required by Network Management**

*Responsibilities:* [Time Synchronization](#page-55-1) provides synchronized time information in distributed applications.

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Network Management](#page-53-1) shall use this interface to log standardized messages.

the status of IP-based networks.

NmNetworkHandles from the Manifests.

Synchronized time information between different applications and/or Machines is of paramount importance when the correlation of different events across a distributed system is needed, either to

be able to track such events in time or to trigger them at an accurate point in time.

56 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» Log and Trace::Logger

«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapInternal» TCP/IP Stack

Operating System

**9.3.2.3 Required interfaces**

*Interface Purpose*

<span id="page-55-1"></span><span id="page-55-0"></span>**9.3.3 Time Synchronization**

*Name:* Time Synchronization

*Category:* Communication

*Short Name:* tsync

*Daemon-based:* Yes

Architecture

The interfaces of [Time Synchronization](#page-55-1) are categorized into interfaces for providing time information (see Section [9.3.3.1.1\)](#page-56-0) and interfaces for consuming time informa-

[Time Synchronization](#page-55-1) defines the [SynchronizedTimeBaseProvider](#page-56-1) and [Offset-](#page-57-1)[TimeBaseProvider](#page-57-1) interfaces to provide time information for a synchronized time base.

Adaptive Application

«aapPortInterface,aapAPI» Time Synchronization:: OffsetTimeBaseProvider

«use» «aapProvidedPort»

+ RegisterTimeValidationNotification()

+ UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateCorrection() + GetUserData()

+ SetOffsetTime() + SetRateCorrection() + SetUserData()

GetCurrentTime Obtain the current time (regardless of the current sync status). GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

RegisterTimeValidationNotification Used by time provider applications to receive time sync

SetTime Set a new time value for the clock. Setting a new time

5

57 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

current registration. SetRateCorrection Set the rate correction that will be applied to time values.

parameters. A maximum of one notifier can be registered. Every further registration overwrites the

also triggers transmission on the bus.

«aapFunctionalCluster»

<span id="page-56-1"></span>**Figure 9.31: Interfaces for time base providers**

Time Synchronization daemon-based

SynchronizedTimeBaseProviderInterface

deviation, the current status and the received user data.

*Description:* Provides access to a synchronized time base. It allows to get the current time point, the rate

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

**9.3.3.1 Defined interfaces**

tion (see Section [9.3.3.1.2\)](#page-57-0).

<span id="page-56-0"></span>**9.3.3.1.1 Interfaces for time base providers**

Architecture

only updated locally, transmission on the bus will

parameters. A maximum of one notifier can be registered. Every further registration overwrites the

time also triggers transmission on the bus.

4 SetUserData Set the user data of the time base.

*Description:* Provides access to the offset time base. It allows to get the current time point, the rate deviation, the

SetUserData Set the user data of the time base.

[Time Synchronization](#page-55-1) defines the [SynchronizedTimeBaseConsumer](#page-58-0) interface to retrieve time information for a synchronized time base. [SynchronizedTimeBaseStatus](#page-59-0)

58 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetCurrentTime Get the current time (regardless of the current sync status). GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

RegisterTimeValidationNotification Used by time provider applications to receive time sync

SetOffsetTime Set a new offset time value for the clock. Setting a new

SetRateCorrection Set the rate correction that will be applied to time values.

UnregisterTimeValidationNotification Un-register the notifier to receive time sync parameters.

current registration.

<span id="page-57-1"></span>SynchronizedTimeBaseProviderInterface

current status and the received user data.

<span id="page-57-0"></span>**9.3.3.1.2 Interfaces for time base consumers**

is used to determine the status of a synchronized time base.

*Name:* OffsetTimeBaseProvider

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

UnregisterTimeValidationNotification Used by time provider applications to receive time sync parameters. UpdateTime Set a new time value for the clock. The clock value is

happen in the next cycle.

Architecture

«aapAPI,aapNativeInterface» Time Synchronization:: SynchronizedTimeBaseStatus + GetCreationTime() + GetLeapJump() + GetSynchronizationStatus() + GetUserData()

«aapFunctionalCluster»

<span id="page-58-0"></span>**Figure 9.32: Interfaces for time base consumers**

*Description:* Provides access to the synchronized time base. It allows to get the current time point, the rate

GetCurrentTime Obtain the current time (regardless of the current sync status). GetRateDeviation Obtain the current rate deviation of the clock.

GetTimeWithStatus Obtain a snapshot of the current state of the clock. This

RegisterStatusChangeNotifier Register a notifier function which is called if a status flag

registration.

RegisterTimeLeapNotifier Register a notifier function which is called if a time leap

registration.

5

59 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

includes status flags, clock configuration and the actual

happened. A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a new time precision snapshot is available. A maximum of one notifier can be registered. Every further registration

[Synchronization](#page-55-1) will not do any queuing. If needed

is changed (i.e. synchronization state, time leap or userdata). A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a synchronization state is changed. A maximum of one notifier can be registered. Every further registration

overwrites the current registration.

overwrites the current registration. [Time](#page-55-1)

it has to be done within the notifier.

time value of the created status object.

Adaptive Application

«aapRequiredPort» «use»

Time Synchronization daemon-based

SynchronizedTimeBaseConsumerInterface

RegisterSynchronizationStateChange

RegisterTimePrecisionMeasurement

deviation, the current status and the received user data.

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseConsumer

«use»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateDeviation()

*Name:* SynchronizedTimeBaseConsumer

Notifier

Notifier

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

Architecture

sync parameters. A maximum of one notifier can be registered. Every further registration overwrites the

flag is changed (i.e. synchronization state, time leap or

Un-register a notifier function which is called if a

Un-register a notifier function which is called if a new

synchronization state is changed.

time precision snapshot is available.

until the previous object creation is included.

4

UnregisterSynchronizationStateChange

UnregisterTimePrecisionMeasurement

*Description:* Represents a snapshot of a time point including its states.

Notifier

Notifier

*Name:* SynchronizedTimeBaseStatus

*Technology:* Native interface *Usage:* Public API

*Operations:*

RegisterTimeValidationNotification Used by time consumer applications to receive time

UnregisterStatusChangeNotifier Un-register a notifier function which is called if a status

userdata).

UnregisterTimeLeapNotifier Un-register a notifier function which is called if a time leap happened.

<span id="page-59-0"></span>UnregisterTimeValidationNotification Un-register a notifier function for receiving time sync parameters.

GetLeapJump Determine the direction of a leap jump. Only the jump

GetSynchronizationStatus Returns the synchronization state when the object was created.

GetUserData Returns the user defined data of the time base.

GetCreationTime Obtain the creation time of this object.

60 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

current registration.

Architecture

«aapFunctionalCluster» Persistency

> «use» «aapRequiredPort»

«aapFunctionalCluster» Time Synchronization

**Figure 9.33: Users of Time Synchronization interfaces**

[Execution Management](#page-29-2)

**Table 9.12: Interfaces provided by Time Synchronization to other Functional Clusters**

61 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Log and Trace](#page-41-1) [Persistency](#page-62-1)

[Adaptive Intrusion Detection System Manager](#page-95-1)

[Update and Configuration Management](#page-105-2)

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

«aapFunctionalCluster» Execution Management

> «aapFunctionalCluster» Update and Configuration Management

> > «use» «aapRequiredPort»

daemon-based

daemon-based

**9.3.3.2 Provided interfaces**

«aapFunctionalCluster» Log and Trace

«use» «aapRequiredPort»

daemon-based

[Consumer](#page-58-0)

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

[Time Synchronization:](#page-55-1)[:SynchronizedTimeBase](#page-58-0)

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

daemon-based

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

> «use» «aapRequiredPort»

*Interface Requiring functional clusters*

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

Architecture

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapFunctionalClust... Persistency

raw ethernet packets as required by the time synchronization protocol.

supervision of its daemon process by [Platform Health Management](#page-100-2)

about TimeBaseResources as well as their providers and consumers

received timestamp to enable a faster startup.

received timestamp to enable a faster startup.

**9.3.3.3 Required interfaces**

Operating System

*Interface Purpose*

<span id="page-61-0"></span>**9.4 Storage**

«aapInternal» Raw Socket API «aapFunctionalCluster»

«use» «use» «use»

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 9.34: Interfaces required by Time Synchronization**

Raw Socket API [Time Synchronization](#page-55-1) should use this interface to send and receive

[Execution Management:](#page-29-2)[:ExecutionClient](#page-30-2) [Time Synchronization](#page-55-1) shall use this interface to report the state of its daemon process. [Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Time Synchronization](#page-55-1) shall use this interface to log standardized messages. [Persistency:](#page-62-1)[:KeyValueStorageOperations](#page-65-1) [Time Synchronization](#page-55-1) should use this interface to persist the last

[Persistency:](#page-62-1)[:KeyValueStorage](#page-65-0) [Time Synchronization](#page-55-1) should use this interface to persist the last

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Time Synchronization](#page-55-1) shall use this interface to read information

from the Manifests. **Table 9.13: Interfaces required by Time Synchronization**

> «aapFunctionalCluster» Persistency

**Figure 9.35: Functional Clusters in category Storage**

62 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0) [Time Synchronization](#page-55-1) should use this interface to enable

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Time Synchronization daemon-based

Architecture

*Responsibilities:* [Persistency](#page-62-1) provides functionality to store and retrieve information to/from non-volatile storage

[Persistency](#page-62-1) provides statistics, for example, the used storage space.

The interfaces of [Persistency](#page-62-1) are categorized into interfaces for file access (see Section [9.4.1.1.1\)](#page-62-2), interfaces for a key-value-based data access (see Section [9.4.1.1.2\)](#page-64-0) and interfaces for general management of persistent data (see Section [9.4.1.1.3\)](#page-66-0).

[Persistency](#page-62-1) provides read and write access to plain files by means of a [FileStor](#page-63-0)[age](#page-63-0) (cf. Figure [9.36\)](#page-63-1). A [FileStorage](#page-63-0) has to be opened using [OpenFileStorage\(\).](#page-63-2) A

63 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[FileStorage](#page-63-0) then provides access to several files using their name.

Persistent data is always private to one Process and is persisted across boot and ignition cycles. There is no mechanism available to share data between different Processes using [Persistency](#page-62-1) to prevent a second path of data exchange besides [Communication Management](#page-48-2). However, [Persistency](#page-62-1) supports concurrent access from multiple threads of the same application running in

[Persistency](#page-62-1) offers integrity of the stored data and provides error detection and correction schemes. [Persistency](#page-62-1) also offers confidentiality of the stored data using encryption.

<span id="page-62-1"></span><span id="page-62-0"></span>**9.4.1 Persistency**

*Short Name:* per *Category:* Storage *Daemon-based:* No

*Name:* Persistency

**9.4.1.1 Defined interfaces**

<span id="page-62-2"></span>**9.4.1.1.1 Interfaces for file storage**

of a Machine.

the context of the same Process.

Architecture

«aapAPI,aapNativeInterface» Persistency::ReadAccessor

+ GetByte() + GetChar() + GetPosition() + GetSize() + IsEof() + MovePosition() + PeekByte() + PeekChar() + ReadBinary() + ReadLine() + ReadText() + SetPosition()

<span id="page-63-7"></span>GetCurrentFileStorageSize Returns the space in bytes currently occupied by a [FileStorage.](#page-63-0)

RecoverAllFiles Recovers a [FileStorage](#page-63-0) including all files.

<span id="page-63-0"></span>ResetAllFiles Resets a [FileStorage](#page-63-0) including all files.

DeleteFile Deletes a file from this [FileStorage.](#page-63-0) FileExists Checks if a file exists in this [FileStorage.](#page-63-0)

GetAllFileNames Returns a list of all currently available files of this [FileStorage.](#page-63-0) GetCurrentFileSize Returns the space in bytes currently occupied by the

GetFileInfo Returns additional information on a file of this

<span id="page-63-4"></span>OpenFileReadOnly Opens a file of this [FileStorage](#page-63-0) for reading.

<span id="page-63-6"></span>OpenFileWriteOnly Opens a file of this [FileStorage](#page-63-0) for writing.

5

64 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[FileStorage.](#page-63-0)

<span id="page-63-5"></span>OpenFileReadWrite Opens a file of this [FileStorage](#page-63-0) for reading and writing.

content of a file of this [FileStorage.](#page-63-0)

<span id="page-63-1"></span>«aapFunctionalCluster» Persistency

<span id="page-63-3"></span>**Figure 9.36: Interfaces for file storage**

<span id="page-63-2"></span>OpenFileStorage Opens a [FileStorage.](#page-63-0)

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapPortInterface» Persistency::FileStorage

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

*Description:* This interface provides functions to open and manage [FileStorages](#page-63-0).

PersistencyFileStorageInterface

*Description:* This interface provides functions to open and manage files.

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

«aapAPI,aapNativeInterface» Persistency + GetCurrentFileStorageSize() + OpenFileStorage(): FileStorage + RecoverAllFiles() + ResetAllFiles()

*Name:* FileStorageOperations *Technology:* Native interface *Usage:* Public API

*Name:* FileStorage *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Operations:*

*Meta-model interface type:*

*Operations:*

+ RecoverFile() + ResetFile()

Architecture

AUTOSAR AP R22-11

«aapAPI,aapNativeInterface» Persistency::ReadWriteAccessor

+ operator<<() + SetFileSize() + SyncToFile() + WriteBinary() + WriteText()

4 RecoverFile Recovers a file of this [FileStorage.](#page-63-0)

*Description:* This interface provides functions to read text and binary data from a file.

*Name:* ReadAccessor *Technology:* Native interface *Usage:* Public API

*Name:* ReadWriteAccessor *Technology:* Native interface *Usage:* Public API

<span id="page-64-0"></span>**9.4.1.1.2 Interfaces for key-value storage**

*Operations:*

*Operations:*

<span id="page-64-1"></span>ResetFile Resets a file of this [FileStorage](#page-63-0) to its initial content.

GetByte Returns the byte at the current position of the file,

ReadLine Reads a complete line of characters into a String,

*Description:* This interface provides functions to read and write text and binary data from / to a file.

WriteBinary Writes binary data to the file. WriteText Writes a string to the file.

[Persistency](#page-62-1) provides read and write access to data structured as key-value pairs by means of the [KeyValueStorage](#page-65-0) API (cf. Figure [9.37\)](#page-65-2). A [KeyValueStorage](#page-65-0) has to be created by calling [OpenKeyValueStorage\(\).](#page-65-3) A [KeyValueStorage](#page-65-0) then provides access to data stored for individual keys using the [GetValue\(\)](#page-65-4) and [SetValue\(\)](#page-66-1) operations.

65 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

operator<< Writes a String to the file.

ReadText Reads all remaining characters into a String, starting

<span id="page-64-2"></span>SetPosition Sets the current position relative to the beginning of the file.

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

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

<span id="page-65-2"></span>«aapFunctionalCluster» Persistency

<span id="page-65-1"></span>**Figure 9.37: Interfaces for key-value-based data storage**

<span id="page-65-3"></span>OpenKeyValueStorage Opens a [KeyValueStorage.](#page-65-0) RecoverKeyValueStorage Recovers a [KeyValueStorage.](#page-65-0)

<span id="page-65-5"></span>GetCurrentKeyValueStorageSize Returns the space in bytes currently occupied by a

<span id="page-65-0"></span>ResetKeyValueStorage Resets a [KeyValueStorage](#page-65-0) to the initial state.

DiscardPendingChanges Discards changed key-value pairs of the

<span id="page-65-4"></span>GetValue Returns the value assigned to a key of this

5

66 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

KeyExists Checks if a key exists in this [KeyValueStorage.](#page-65-0) RecoverKey Recovers a single key of this [KeyValueStorage.](#page-65-0)

RemoveAllKeys Removes all keys and associated values from this

storage. GetAllKeys Returns a list of all currently available keys of this

[KeyValueStorage.](#page-65-0)

[KeyValueStorage.](#page-65-0)

[KeyValueStorage.](#page-65-0)

[KeyValueStorage.](#page-65-0)

[KeyValueStorage](#page-65-0) an re-reads them from the physical

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» Persistency + GetCurrentKeyValueStorageSize() + OpenKeyValueStorage(): KeyValueStorage

*Description:* This interface provides functions to open and manage [KeyValueStorages](#page-65-0).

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

Architecture

[KeyValueStorage](#page-65-0) to the physical storage.

Registers an application data update callback with

[Persistency](#page-62-1).

[Persistency](#page-62-1).

entirely removing their content.

new manifest was installed.

RegisterRecoveryReportCallback Register a recovery reporting callback with

67 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

ResetPersistency Resets all [FileStorages](#page-63-0) and [KeyValueStorages](#page-65-0) by

UpdatePersistency Updates all [FileStorages](#page-63-0) and [KeyValueStorages](#page-65-0) after a

4

<span id="page-66-1"></span>SetValue Stores a key in this [KeyValueStorage.](#page-65-0)

[Persistency](#page-62-1) provides operations for handling and recovery of persistent data of a

Adaptive Application

«aapAPI,aapNativeInterface» Persistency + RegisterApplicationDataUpdateCallback() + RegisterRecoveryReportCallback()

«use»

<span id="page-66-2"></span>«aapFunctionalCluster» Persistency

<span id="page-66-3"></span>**Figure 9.38: Interfaces for general persistency handling**

+ ResetPersistency() + UpdatePersistency()

<span id="page-66-0"></span>**9.4.1.1.3 Interfaces for general persistency handling**

Process (cf. Figure [9.38\)](#page-66-2).

*Name:* PersistencyHandlingOperations

Callback

*Description:* This interface provides operations manage persistent data. RegisterApplicationDataUpdate

*Technology:* Native interface *Usage:* Public API

*Operations:*

RemoveKey Removes a key and the associated value from this

<span id="page-66-4"></span>SyncToStorage Triggers flushing of changed key-value pairs of the

[KeyValueStorage.](#page-65-0) ResetKey Resets a key of this [KeyValueStorage](#page-65-0) to its initial value.

Architecture

«aapFunctionalCluster» Persistency

**Figure 9.39: Users of the FileStorage interfaces**

«aapAPI,aapPortInterface» Persistency::KeyValueStorage

«aapFunctionalCluster» Persistency

**Figure 9.40: Users of the KeyValueStorage interfaces**

[Diagnostic Management](#page-116-1) [State Management](#page-35-1) [Time Synchronization](#page-55-1)

5

68 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Update and Configuration Management](#page-105-2)

[Update and Configuration Management](#page-105-2)

[Update and Configuration Management](#page-105-2)

«aapAPI,aapPortInterface» Persistency::FileStorage

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

«aapFunctionalCluster» State Management

daemon-based

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

«aapFunctionalCluster» Time Synchronization

«use»

daemon-based

*Interface Requiring functional clusters* [Persistency:](#page-62-1)[:PersistencyHandlingOperations](#page-66-3) [Diagnostic Management](#page-116-1)

[Persistency:](#page-62-1)[:FileStorageOperations](#page-63-3) [Diagnostic Management](#page-116-1)

[Persistency:](#page-62-1)[:KeyValueStorageOperations](#page-65-1)

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

**9.4.1.2 Provided interfaces**

«aapFunctionalCluster» Diagnostic Management

> «use» «aapRequiredPort»

+ DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

daemon-based

Architecture

AUTOSAR AP R22-11

«aapFunctionalCluster» Update and Configuration Management

«aapRequiredPort»

daemon-based

«use» «use»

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

4

[Diagnostic Management](#page-116-1) [Execution Management](#page-29-2) [State Management](#page-35-1) [Time Synchronization](#page-55-1)

**Table 9.14: Interfaces provided by Persistency to other Functional Clusters**

«aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 9.41: Interfaces required by Persistency**

Non-volatile Storage [Persistency](#page-62-1) uses this interface to access the non-volatile storage

[Cryptography:](#page-69-2)[:CryptoStack](#page-69-3) [Persistency](#page-62-1) uses this interface to ensure confidentiality and integrity of the persisted data. [Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Persistency](#page-62-1) shall use this interface to log standardized messages. 5

69 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use»

[Update and Configuration Management](#page-105-2)

[Update and Configuration Management](#page-105-2)

[Update and Configuration Management](#page-105-2)

[Update and Configuration Management](#page-105-2)

*Interface Requiring functional clusters* [Persistency:](#page-62-1)[:FileStorage](#page-63-0) [Diagnostic Management](#page-116-1)

[Persistency:](#page-62-1)[:ReadAccessor](#page-64-1) [Diagnostic Management](#page-116-1)

[Persistency:](#page-62-1)[:ReadWriteAccessor](#page-64-2) [Diagnostic Management](#page-116-1)

«aapAPI,aapNativeInterf... Cryptography::CryptoStack

«aapFunctionalClust... Cryptography daemon-based

*Interface Purpose*

[Persistency:](#page-62-1)[:KeyValueStorage](#page-65-0)

**9.4.1.3 Required interfaces**

«aapInternal» Non-volatile Storage

«use»

Operating System

Architecture

4

**Table 9.15: Interfaces required by Persistency**

**Figure 9.42: Functional Clusters in category Security**

*Responsibilities:* [Cryptography](#page-69-2) provides various cryptographic routines to ensure confidentiality of data, to ensure

The main entry point for using the [Cryptography](#page-69-2) API are the factory functions [Load-](#page-70-0)[CryptoProvider\(\)](#page-70-0) for using cryptographic routines, [LoadKeyStorageProvider\(\)](#page-70-1) for ac-

70 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

cess to the key store, and [LoadX509Provider\(\)](#page-70-2) for X.509 certificate handling.

reported by [Identity and Access Management](#page-93-1).

integrity of data (e.g., using hashes), and auxiliary functions for example key management and random number generation. [Cryptography](#page-69-2) is designed to support encapsulation of

security-sensitive operations and decisions in a separate component, such as a Hardware Security Module (HSM). Additional protection of keys and key usage can be provided by constraining keys to particular usages (e.g., decrypt-only), or limiting the availability of keys to individual applications as

Depending on application support, [Cryptography](#page-69-2) can also be used to protect session keys and intermediate secrets when processing cryptographic protocols such as TLS and SecOC.

information from the Manifests.

[Persistency](#page-62-1) should use this interface to determine timestamps included in the meta-information of files, e.g., modification timestamp.

> «aapFunctionalCluster» Adaptive Intrusion Detection System Manager

daemon-based

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Persistency](#page-62-1) shall use this interface to read its configuration

«aapFunctionalCluster» Identity and Access Management

*Interface Purpose*

[Time Synchronization:](#page-55-1)[:SynchronizedTimeBase](#page-58-0)

[Consumer](#page-58-0)

<span id="page-69-0"></span>**9.5 Security**

daemon-based

<span id="page-69-2"></span><span id="page-69-1"></span>**9.5.1 Cryptography**

*Name:* Cryptography *Short Name:* crypto *Category:* Security *Daemon-based:* Yes

<span id="page-69-3"></span>**9.5.1.1 Defined interfaces**

**9.5.1.1.1 Common interfaces**

«aapFunctionalCluster» Cryptography

Architecture

AUTOSAR AP R22-11

«aapFunctionalCl... Firewall

daemon-based

«aapAPI,aapNativeInt... VolatileTrustedContainer + GetIOInterface()

«aapAPI,aapNativeInterface» + GenerateRandomData() + GetSecureCounter() + LoadCryptoProvider() + LoadKeyStorageProvider() + LoadX509Provider()

daemon-based

*Name:* EntryPoint *Technology:* Native interface *Usage:* Public API

*Name:* IOInterface *Technology:* Native interface *Usage:* Public API

*Description:* Interface for saving and loading of security objects.

*Operations:*

*Operations:*

«aapFunctionalCluster» Cryptography

**Figure 9.43: Common Interfaces of Cryptography**

GenerateRandomData Generate random data of the requested size.

GetSecureCounter Get current value of 128 bit SecureCounter supported by the Crypto Stack.

<span id="page-70-0"></span>LoadCryptoProvider Factory that creates or returns existing single instance

GetAllowedUsage Return actual allowed key/seed usage flags defined by

GetCapacity Return capacity of the underlying resource. GetCryptoObjectType Return the type of the object referenced by this [IOInterface.](#page-70-3) GetObjectId Return an ID of an object stored to this [IOInterface.](#page-70-3) GetPayloadSize Return size of an object payload stored in the underlying buffer.

GetPrimitiveId Get vendor specific ID of the primitive.

GetTypeRestriction Return content type restriction. 5

71 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of the container.

<span id="page-70-1"></span>LoadKeyStorageProvider Factory that creates or returns an existing single

<span id="page-70-3"></span><span id="page-70-2"></span>LoadX509Provider Factory that creates or returns an existing single

of a specific [CryptoProvider.](#page-72-0)

instance of the [X509Provider.](#page-88-0)

instance of the [KeyStorageProvider.](#page-87-0)

the key slot prototype for this "Actor" and current content

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInt... Serializable + ExportPublicly()

«aapAPI,aapNativeInt... IOInterface + GetAllowedUsage() + GetCapacity() + GetCryptoObjectType() + GetObjectId() + GetPayloadSize() + GetPrimitiveId() + GetTypeRestriction() + IsObjectExportable() + IsObjectSession() + IsValid() + IsVolatile() + IsWritable()

*Description:* This interface provides the main entry points for using the [Cryptography](#page-69-2) API.

Architecture

4

*Name:* Serializable *Technology:* Native interface *Usage:* Public API

*Description:* Serializable object interface.

<span id="page-71-0"></span>*Name:* VolatileTrustedContainer *Technology:* Native interface *Usage:* Public API

**9.5.1.1.2 General cryptography interfaces**

*Operations:* ExportPublicly Serialize itself publicly.

*Description:* This interface is used for buffering [Cryptography](#page-69-2) API objects in RAM.

*Operations:* GetIOInterface Retrieve the [IOInterface](#page-70-3) used for importing/exporting

The [CryptoProvider](#page-72-0) interface provides access to various cryptographic routines. Each

72 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of those routines is managed by specializations of the [CryptoContext](#page-73-0) interface.

objects into this container.

IsObjectExportable Return the exportable attribute of an object stored to the container. IsObjectSession Return the session (or temporary) attribute of an object as set.

IsValid Get whether the underlying [KeySlot](#page-87-1) is valid. IsVolatile Return volatility of the underlying buffer. IsWritable Get whether the underlying [KeySlot](#page-87-1) is writable.

Architecture

«aapAPI,aapNativeInterface» CryptoContext + GetCryptoPrimitiveId() + IsInitialized() + MyProvider()

«aapFunctionalCluster» Cryptography

<span id="page-72-0"></span>**Figure 9.44: General Cryptography Interfaces**

*Description:* This is a "factory" interface of all supported crypto primitives and a "trusted environment" for internal

AllocVolatileContainer Allocate a [VolatileTrustedContainer](#page-71-0) according to directly specified capacity.

correspondent vendor specific binary algorithm ID.

correspondent common name of the crypto algorithm.

ConvertToAlgId Convert a common name of crypto algorithm to a

ConvertToAlgName Convert a vendor specific binary algorithm ID to a

CreateAuthCipherCtx Create a symmetric authenticated cipher context.

CreateHashDigest Construct signature object from directly provided

components of a hash digest.

CreateDecryptorPrivateCtx Create a decryption private key context. CreateEncryptorPublicCtx Create an encryption public key context.

CreateHashFunctionCtx Create a hash function context. 5

73 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

communications between them.

*Name:* CryptoProvider *Technology:* Native interface *Usage:* Public API

*Operations:*

«aapAPI,aapNativeInterface» CryptoProvider + AllocVolatileContainer() + ConvertToAlgId() + ConvertToAlgName() + CreateAuthCipherCtx() + CreateDecryptorPrivateCtx() + CreateEncryptorPublicCtx() + CreateHashDigest() + CreateHashFunctionCtx() + CreateKeyAgreementPrivateCtx() + CreateKeyDecapsulatorPrivateCtx() + CreateKeyDerivationFunctionCtx() + CreateKeyEncapsulatorPublicCtx() + CreateMessageAuthCodeCtx() + CreateMsgRecoveryPublicCtx() + CreateRandomGeneratorCtx() + CreateSigEncodePrivateCtx() + CreateSignature() + CreateSignerPrivateCtx() + CreateStreamCipherCtx() + CreateSymmetricBlockCipherCtx() + CreateSymmetricKeyWrapperCtx() + CreateVerifierPublicCtx() + ExportPublicObject() + ExportSecuredObject() + GeneratePrivateKey() + GenerateSeed() + GenerateSymmetricKey() + GetPayloadStorageSize() + GetSerializedSize() + ImportPublicObject() + ImportSecuredObject() + LoadObject() + LoadPrivateKey() + LoadPublicKey() + LoadSecretSeed() + LoadSymmetricKey()

Adaptive Application

«use» «use»

Architecture

components of a digital signature/MAC or authenticated

4

CreateKeyAgreementPrivateCtx Create a key-agreement private key context.

CreateKeyDerivationFunctionCtx Create a key derivation function context.

CreateSignerPrivateCtx Create a signature private key context. CreateStreamCipherCtx Create a symmetric stream cipher context. CreateSymmetricBlockCipherCtx Create a symmetric block cipher context. CreateSymmetricKeyWrapperCtx Create a symmetric key-wrap algorithm context. CreateVerifierPublicCtx Create a signature verification public key context.

ExportSecuredObject Export a crypto object in a secure manner.

GeneratePrivateKey Allocate a new private key context of correspondent type

GenerateSeed Generate a random Secret Seed object of requested algorithm. GenerateSymmetricKey Allocate a new symmetric key object and fill it by a new

GetPayloadStorageSize Return minimally required capacity of a key slot for

GetSerializedSize Return required buffer size for serialization of an object in specific format.

ImportPublicObject Import publicly serialized object to a storage location. ImportSecuredObject Import securely serialized object to the persistent or volatile storage. LoadObject Load any crypto object from the [IOInterface](#page-70-3) provided. LoadPrivateKey Load a [PrivateKey](#page-86-0) from the [IOInterface](#page-70-3) provided. LoadPublicKey Load a [PublicKey](#page-86-1) from the [IOInterface](#page-70-3) provided. LoadSecretSeed Load a [SecretSeed](#page-85-0) from the [IOInterface](#page-70-3) provided. LoadSymmetricKey Load a [SymmetricKey](#page-85-1) from the [IOInterface](#page-70-3) provided.

and generates the key value randomly.

randomly generated value.

instance identification.

saving of the object's payload.

ExportPublicObject Export publicly an object.

*Description:* A common interface of a mutable cryptographic context, i.e. that is not bound to a single crypto

5

74 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Operations:* GetCryptoPrimitiveId Returns a [CryptoPrimitiveId](#page-85-2) instance containing

*Name:* CryptoContext *Technology:* Native interface *Usage:* Public API

<span id="page-73-0"></span>object.

CreateKeyDecapsulatorPrivateCtx Create a key-decapsulator private key context of a key

CreateKeyEncapsulatorPublicCtx Create a key-encapsulator public key context of a key

CreateMessageAuthCodeCtx Create a symmetric message authentication code context. CreateMsgRecoveryPublicCtx Create a message recovery public key context. CreateRandomGeneratorCtx Create a random number generator context. CreateSigEncodePrivateCtx Create a signature encoding private key context. CreateSignature Construct a signature object from directly provided

encapsulation mechanism.

encapsulation mechanism.

encryption (AE/AEAD).

Architecture

4

«aapFunctionalCluster» Cryptography

<span id="page-74-0"></span>**Figure 9.45: BlockService and CryptoContext Interfaces**

GetActualIvBitLength Get the actual bit-length of an initialization vector loaded to the context.

GetBlockSize Get the block (or internal buffer) size of the base algorithm. GetIvSize Get default expected size of the initialization vector or nonce.

IsValidIvSize Verify validity of specific initialization vector length.

CryptoContext

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» StreamCipherCtx + CountBytesInCache() + EstimateMaxInputSize() + EstimateRequiredCapacity()

daemon-based

*Description:* Extension meta-information service for block cipher contexts.

*Description:* Generalized stream cipher context interface covering all modes of operation.

5

75 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Name:* BlockService *Technology:* Native interface *Usage:* Public API

*Name:* StreamCipherCtx *Technology:* Native interface *Usage:* Public API

*Operations:*

+ FinishBytes() + GetBlockService() + GetTransformation() + IsBytewiseMode() + IsSeekableMode() + ProcessBlocks() + ProcessBytes() + Reset() + Seek() + SetKey() + Start()

**9.5.1.1.3 Cryptography context interfaces**

IsInitialized Check if the crypto context is already initialized and ready to use. MyProvider Get a reference to the [CryptoProvider](#page-72-0) of this context.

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

CryptoContext

«aapAPI,aapNativeInterface» SymmetricBlockCipherCtx + GetCryptoService() + GetTransformation() + ProcessBlock() + ProcessBlocks() + Reset() + SetKey()

generation (depending from the primitive).

ExtensionService

«aapAPI,aapNativeInterface» CryptoService

+ GetBlockSize() + GetMaxInputSize() + GetMaxOutputSize()

4

*Operations:*

daemon-based

*Name:* CryptoService *Technology:* Native interface *Usage:* Public API

GetBlockService Get the [BlockService](#page-74-0) instance.

Reset Clear the crypto context.

«aapFunctionalCluster» Cryptography

<span id="page-75-0"></span>**Figure 9.46: CryptoService and CryptoContext Interfaces**

*Operations:* GetBlockSize Get block (or internal buffer) size of the base algorithm. 5

76 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CryptoContext

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» DecryptorPrivateCtx + GetCryptoService() + ProcessBlock() + Reset() + SetKey()

*Description:* Extension meta-information service for cryptographic contexts.

CryptoContext

«aapAPI,aapNativeInterface» EncryptorPrivateCtx + GetCryptoService() + ProcessBlock() + Reset() + SetKey()

CountBytesInCache Count number of bytes now kept in the context cache. EstimateMaxInputSize Estimate maximal number of input bytes that may be

EstimateRequiredCapacity Estimate minimal required capacity of the output buffer,

processing. FinishBytes Process the final part of message (that may be not

GetTransformation Get the kind of transformation configured for this

IsBytewiseMode Check the operation mode for the byte-wise property. IsSeekableMode Check if the seek operation is supported in the current mode. ProcessBlocks Process initial parts of message aligned to the

ProcessBytes Process a non-final part of message (that is not aligned

Seek Set the position of the next byte within the stream of the

Start Initialize the context for a new data stream processing or

SetKey Set (deploy) a key to the stream cihper algorithm context.

Architecture

4

GetCryptoService Get the [CryptoService](#page-75-0) instance.

GetCryptoService Get the [CryptoService](#page-75-0) instance.

GetCryptoService Get the [CryptoService](#page-75-0) instance.

Reset Clear the crypto context.

77 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Reset Clear the crypto context.

Reset Clear the crypto context.

*Name:* EncryptorPrivateCtx *Technology:* Native interface *Usage:* Public API

*Name:* DecryptorPrivateCtx *Technology:* Native interface *Usage:* Public API

*Name:* SymmetricBlockCipherCtx

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Operations:*

*Description:* Asymmetric decryption private key context interface.

*Description:* Asymmetric decryption private key context interface.

*Description:* Interface of a symmetric block cipher context with padding.

GetMaxInputSize Get maximum expected size of the input data block. GetMaxOutputSize Get maximum possible size of the output data block.

ProcessBlock Encrypt an input block according to the encryptor configuration.

SetKey Set (deploy) a key to the decryptor private algorithm context.

ProcessBlock Decrypt an input block according to the decryptor configuration.

SetKey Set (deploy) a key to the decryptor private algorithm context.

GetTransformation Get the kind of transformation configured for this

ProcessBlock Process (encrypt / decrypt) an input block according to the configuration. ProcessBlocks Process (encrypt / decrypt) input blocks according to the configuration.

SetKey Set (deploy) a key to the symmetric algorithm context.

context: Encrypt or Decrypt.

Architecture

CryptoContext

«aapAPI,aapNativeInterface» MessageAuthnCodeCtx

+ Check() + Finish() + GetDigest() + GetDigestService() + Reset() + SetKey() + Start() + Update()

«aapFunctionalCluster» Cryptography

<span id="page-77-0"></span>**Figure 9.47: DigestService and CryptoContext Interfaces**

GetDigestSize Get the output digest size.

Compare Compare the calculated digest against an expected value.

IsFinished Check current status of the stream processing: finished or not.

IsStarted Check current status of the stream processing: started or not.

Check Check the calculated digest against an expected

GetDigest Retrieve the calculated digest. GetDigestService Get the [DigestService](#page-77-0) instance.

Reset Clear the crypto context.

5

78 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

signature object.

context: Encrypt or Decrypt.

generation (depending from the primitive).

GetMaxAssociatedDataSize Get maximal supported size of associated public data. GetTransformation Get the kind of transformation configured for this

SetKey Set (deploy) a key to the authenticated cipher symmetric algorithm context.

ProcessConfidentialData Process confidential data and return the result.

Start Initialize the context for a new data processing or

CryptoContext

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» HashFunctionCtx

+ Finish() + GetDigest() + GetDigestService() + Start() + Update()

*Description:* Extension meta-information service for digest producing contexts.

*Description:* Generalized authenticated cipher context interface.

daemon-based

*Operations:*

*Operations:*

*Name:* DigestService *Technology:* Native interface *Usage:* Public API

*Name:* AuthCipherCtx *Technology:* Native interface *Usage:* Public API

+ Check() + GetDigest() + GetDigestService() + GetMaxAssociatedDataSize() + GetTransformation() + ProcessConfidentialData()

+ Reset() + SetKey() + Start()

CryptoContext

«aapAPI,aapNativeInterface» AuthCipherCtx

+ UpdateAssociatedData()

Architecture

AUTOSAR AP R22-11

BlockService

«aapAPI,aapNativeInterface» DigestService

+ Compare() + GetDigestSize() + IsFinished() + IsStarted()

4

*Name:* HashFunctionCtx *Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Description:* Hash function interface.

*Name:* MessageAuthnCodeCtx

*Technology:* Native interface *Usage:* Public API

UpdateAssociatedData Update the digest calculation by the specified data.

Finish Finish the digest calculation and optionally produce the "signature" object.

Start Initialize the context for a new data stream processing or

Update Update the digest calculation context by a new part of the message.

Check Check the calculated digest against an expected

GetDigest Get requested part of calculated digest to existing memory buffer.

SetKey Set (deploy) a key to the message authn code algorithm context. Start Initialize the context for a new data stream processing or

Update Update the digest calculation context by a new part of the message.

GetDigestService Get the [DigestService](#page-77-0) instance. Reset Clear the crypto context.

79 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

"signature" object. Finish Finish the digest calculation and optionally produce the "signature" object.

generation (depending on the primitive).

generation (depending from the primitive).

GetDigest Get requested part of calculated digest.

GetDigestService Get the [DigestService](#page-77-0) instance.

*Description:* Keyed message authentication code context interface definition (MAC/HMAC).

Architecture

CryptoContext

context this extension service is attached to.

object attributes loaded to this context).

«aapAPI,aapNativeInt... RandomGeneratorCtx + AddEntropy() + Generate() + GetExtensionService()

+ Seed() + SetKey()

CryptoContext

«aapAPI,aapNativeInterface» SymmetricKeyWrapperCtx + CalculateWrappedKeySize() + GetExtensionService() + GetMaxTargetKeyLength() + GetTargetKeyGranularity()

«use» «use» «use» «use» «use»

Adaptive Application

«aapFunctionalCluster» Cryptography

<span id="page-79-0"></span>**Figure 9.48: ExtensionService and CryptoContext Interfaces (1 of 2)**

GetActualKeyBitLength Get actual bit-length of a key loaded to the context. GetActualKeyCOUID Get the CryptoObjectUid of the key deployed to the

GetMaxKeyBitLength Get maximum supported key length in bits. GetMinKeyBitLength Get minimal supported key length in bits. IsKeyAvailable Check if a key has been set to this context.

IsKeyBitLengthSupported Verify if the specific key length is supported by the context.

AddKeyingData Add the content to be encapsulated (payload) according

GetKekEntropy Get entropy (bit-length) of the key encryption key (KEK) material.

Encapsulate Encapsulate the last set keying-data.

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

Reset Clear the crypto context. 5

80 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetEncapsulatedSize Get fixed size of the encapsulated data block.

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

Architecture

AUTOSAR AP R22-11

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

4

DecapsulateSeed Decapsulate key material.

Reset Clear the crypto context.

*Description:* Context of a symmetric key wrap algorithm (for AES it should be compatible with RFC3394 or

Reset Clear the crypto context.

5

81 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

*Description:* Asymmetric key encapsulation mechanism private key context interface.

*Name:* KeyDecapsulatorPrivateCtx

*Name:* SymmetricKeyWrapperCtx

*Name:* RandomGeneratorCtx *Technology:* Native interface *Usage:* Public API

*Description:* Interface of a random number generator context.

RFC5649).

*Technology:* Native interface *Usage:* Public API

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

SetKey Set (deploy) a key to the key encapsulator public

algorithm context.

DecapsulateKey Decapsulate the keying data to be used for subsequent

GetKekEntropy Get entropy (bit-length) of the key encryption key (KEK) material.

CalculateWrappedKeySize Calculate size of the wrapped key in bytes from original key length in bits.

GetMaxTargetKeyLength Get maximum length of the target key supported by the implementation. GetTargetKeyGranularity Get expected granularity of the target key (block size).

algorithm context.

BLOB and produce a key object.

BLOB and produce a [SecretSeed](#page-85-0) object.

BLOB and produce a key object of the expected type.

SetKey Set (deploy) a key to the symmetric key wrapper

UnwrapConcreteKey Execute the "key unwrap" operation for the provided

UnwrapKey Execute the "key unwrap" operation for the provided

UnwrapSeed Execute the "key unwrap" operation for the provided

WrapKeyMaterial Execute the "key wrap" operation for the provided key material.

algorithm context.

SetKey Set (deploy) a key to the key decapsulator private

GetEncapsulatedSize Get fixed size of the encapsulated data block.

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

processing (e.g. secure communication).

Architecture

4

*Operations:*

daemon-based

*Operations:*

+ Init() + Reset()

+ AddSalt() + AddSecretSalt() + ConfigIterations() + DeriveKey() + DeriveSeed() + GetExtensionService() + GetKeyIdSize() + GetTargetAlgId() + GetTargetAllowedUsage() + GetTargetKeyBitLength()

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

«aapFunctionalCluster» Cryptography

**Figure 9.49: ExtensionService and CryptoContext Interfaces (2 of 2)**

AddSalt Add a salt value stored in a non-secret memory region. AddSecretSalt Add a secret salt value stored in a [SecretSeed](#page-85-0) object. ConfigIterations Configure the number of iterations that will be applied by default. DeriveKey Derive a symmetric key from the provided key material

DeriveSeed Derive key material (secret seed) from the provided

GetKeyIdSize Get the fixed size of the target key ID required by

GetTargetAlgId Get the symmetric algorithm ID of target key.

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

GetTargetAllowedUsage Get allowed key usage of target key. 5

82 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

configuration.

diversification algorithm.

and provided context configuration.

"master" key material and the provided context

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

AddEntropy Update the internal state of the RNG by mixing it with

Generate Return an allocated buffer with a generated random

Seed Set the internal state of the RNG using the provided seed.

SetKey Set the internal state of the RNG using the provided seed.

CryptoContext

«aapAPI,aapNativeInt... MsgRecoveryPublicCtx + DecodeAndVerify() + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey()

Adaptive Application

«use» «use» «use» «use» «use»

the provided additional entropy.

sequence of the requested size.

CryptoContext

«aapAPI,aapNativeInt... SigEncodePrivateCtx + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey() + SignAndEncode()

Architecture

AUTOSAR AP R22-11

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

key-agreement algorithm between this private key.

key-agreement algorithm between this private key.

4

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

SetKey Set (deploy) a key to the sig encode private algorithm context.

SignAndEncode Process (encrypt / decrypt) an input block according to

the cryptor configuration.

the cryptor configuration.

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

Reset Clear the crypto context.

*Description:* A public key context for asymmetric recovery of a short message and its signature verification

Reset Clear the crypto context.

*Description:* A private key context for asymmetric signature calculation and short message encoding (RSA-like). GetExtensionService Get the [ExtensionService](#page-79-0) instance.

Reset Clear the crypto context.

83 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetExtensionService Get the [ExtensionService](#page-79-0) instance.

Architecture

ExtensionService

«aapAPI,aapNativeInterface» SignatureService + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize()

«aapFunctionalCluster» Cryptography

<span id="page-83-0"></span>**Figure 9.50: SignatureService and CryptoContext Interfaces**

GetRequiredHashAlgId Get an ID of hash algorithm required by current

GetRequiredHashSize Get the hash size required by current signature algorithm.

GetSignatureService Get the [SignatureService](#page-83-0) instance.

SetKey Set (deploy) a key to the signer private algorithm context. Sign Sign a directly provided hash or message value.

SignPreHashed Sign a provided digest value stored in the hash-function context.

Verify Verify signature BLOB by a directly provided hash or message value.

5

84 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Reset Clear the crypto context.

GetSignatureSize Get size of the signature value produced and required

signature algorithm.

by the current algorithm.

«aapAPI,aapNativeInterface» VerifierPublicCtx + GetSignatureService() + Verify() + VerifyPrehashed()

«use» «use» «use»

Adaptive Application

CryptoContext

daemon-based

*Name:* SignatureService *Technology:* Native interface *Usage:* Public API

*Name:* SignerPrivateCtx *Technology:* Native interface *Usage:* Public API

*Name:* VerifierPublicCtx *Technology:* Native interface *Usage:* Public API

*Description:* Signature private key context interface.

*Description:* Signature verification public key context interface.

*Operations:* GetSignatureService Get the [SignatureService](#page-83-0) instance.

*Operations:*

*Operations:*

+ Reset() + SetKey() + Sign() + SignPreHashed()

CryptoContext

*Description:* Extension meta-information service for signature contexts.

«aapAPI,aapNativeInterface» SignerPrivateCtx + GetSignatureService()

Architecture

RestrictedUseObject «aapAPI,aapNativeInterf... PrivateKey + GetPublicKey()

«aapAPI,aapNativeInterf... PublicKey

«aapAPI,aapNativeInterf... Signature

«aapAPI,aapNativeInterface» Serializable

4

«aapFunctionalCluster» Cryptography

**Figure 9.51: Cryptographic Object Interfaces**

«aapAPI,aapNativeInterf... PrivateKey

**Figure 9.52: Taxonomy of Cryptographic Object Interfaces**

GetCryptoPrimitiveId Return the [CryptoPrimitiveId](#page-85-2) of this object.

GetPayloadSize Return actual size of the object's payload.

5

85 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetObjectId Return the object's COIdentifier, which includes the object's type and UID.

HasDependence Return the COIdentifier of the object that this object depends on.

IsExportable Get the exportability attribute of the crypto object.

*Description:* A common interface for all cryptographic objects recognizable by the [CryptoProvider.](#page-72-0)

Adaptive Application

«use» «use» «use»

RestrictedUseObject «aapAPI,aapNativeInte... SymmetricKey

**9.5.1.1.4 Cryptographic object interfaces**

«aapAPI,aapNativeInter... CryptoPrimitiveId + GetPrimitiveId() + GetPrimitiveName()

> «aapAPI,aapNativeInterf... SecretSeed

daemon-based

«aapAPI,aapNativeInterf... CryptoObject

«aapAPI,aapNativeInterf... RestrictedUseObject

«aapAPI,aapNativeInterf... SymmetricKey

*Operations:*

*Name:* CryptoObject *Technology:* Native interface *Usage:* Public API

VerifyPrehashed Verify a signature by a digest value stored in the

hash-function context.

Architecture

4

Save Save itself to provided [IOInterface](#page-70-3)

*Description:* A common interface for all objects supporting the usage restriction.

*Operations:* GetAllowedUsage Get allowed usages of this object.

*Description:* Common interface for identification of all CryptoPrimitives and their keys and parameters.

*Description:* Secret seed object contains a raw bit sequence of specific length (without any filtering of allowed/

Clone Clone this object to new session object.

Jump Set value of this seed object as a "jump" from it's current

JumpFrom Set value of this seed object as a "jump" from an initial

Next Set next value of the secret seed according to

86 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-85-1"></span>operator ˆ= XOR value of this seed object with another one and

state to specified number of steps, according to "counting" expression defined by a cryptographic

state to specified number of steps, according to "counting" expression defined by a cryptographic

"counting" expression defined by a cryptographic

in the source argument are different then only correspondent number of leading bytes in this seed

save result to this object. If seed sizes in this object and

algorithm associated with this object.

algorithm associated with this object.

algorithm associated with this object.

object shall be updated.

<span id="page-85-2"></span><span id="page-85-0"></span>GetPrimitiveName Get a unified name of the primitive.

*Operations:* GetPrimitiveId Get vendor specific ID of the primitive.

*Name:* RestrictedUseObject *Technology:* Native interface *Usage:* Public API

*Name:* CryptoPrimitiveId *Technology:* Native interface *Usage:* Public API

*Name:* SecretSeed *Technology:* Native interface *Usage:* Public API

*Name:* SymmetricKey *Technology:* Native interface *Usage:* Public API

*Description:* Symmetric Key interface.

*Operations:*

disallowed values).

IsSession Return the session (or temporary) attribute of the object.

Architecture

*Name:* PublicKey *Technology:* Native interface *Usage:* Public API

*Name:* PrivateKey *Technology:* Native interface *Usage:* Public API

*Name:* Signature *Technology:* Native interface *Usage:* Public API

*Operations:*

*Description:* General asymmetric public key interface.

*Description:* Generalized asymmetric private key interface.

Authentication Code (MAC/HMAC).

**9.5.1.1.5 Cryptographic key handling interfaces**

«aapAPI,aapNativeInterface» KeyStorageProvider + BeginTransaction() + CommitTransaction() + GetRegisteredObserver() + LoadKeySlot() + RegisterObserver() + RollbackTransaction() + UnsubscribeObserver()

«use»

daemon-based

*Operations:* CheckKey Check the key for its correctness.

<span id="page-86-1"></span><span id="page-86-0"></span>HashPublicKey Calculate hash of the public key value.

*Operations:* GetPublicKey Get the public key correspondent to this private key.

*Description:* This interface is applicable for keeping the Digital Signature, Hash Digest, (Hash-based) Message

«aapFunctionalCluster» Cryptography

**Figure 9.53: Cryptographic Key Handling Interfaces**

87 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» KeySlot

«use» «aapRequiredPort»

Adaptive Application

+ Clear() + GetContentProps() + GetPrototypedProps() + IsEmpty() + MyProvider() + Open() + SaveCopy()

GetHashAlgId Get an ID of hash algorithm used for this signature

GetRequiredHashSize Get the hash size required by current signature algorithm.

object production.

«aapAPI,aapNativeInterface» UpdatesObserver «aapCallbackMethod» + OnUpdate()

«use»

Architecture

<span id="page-87-0"></span>BeginTransaction Begin new transaction for key slots update. CommitTransaction Commit changes of the transaction to storage. GetRegisteredObserver Get the currently registered [UpdatesObserver](#page-87-2) for key slots.

RegisterObserver Register an [UpdatesObserver](#page-87-2) for key slots.

<span id="page-87-1"></span>UnsubscribeObserver Unregister an [UpdatesObserver](#page-87-2) from key slots.

Clear Clear the content of this key slot.

IsEmpty Check the slot for emptiness.

*Operations:* OnUpdate This method is called if the content of the specified slots

88 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetContentProps Get an actual properties of a content in the key slot. GetPrototypedProps Get the prototyped properties of the key slot.

MyProvider Retrieve the instance of the [CryptoProvider](#page-72-0) that owns this [KeySlot.](#page-87-1) Open Open this key slot and return an [IOInterface](#page-70-3) to its content.

<span id="page-87-2"></span>SaveCopy Save the content of a provided source [IOInterface](#page-70-3) to this key slot.

was changed.

RollbackTransaction Rollback all changes executed during the transaction in storage.

LoadKeySlot Load a key slot.

*Name:* KeyStorageProvider *Technology:* Native interface *Usage:* Public API

*Name:* KeySlot *Technology:* Port interface

*Usage:* Public API

*Name:* UpdatesObserver *Technology:* Native interface *Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Operations:*

*Description:* Key Storage Provider interface.

CryptoKeySlot

*Description:* Interface for observing updates on key slots.

*Description:* Key slot interface enables access to a physical key-slot.

Architecture

«aapAPI,aapNativeInterface» X509CustomExtensionsParser

«use»

BuildDn Create completed X.500 Distinguished Name structure

CheckCertStatus Check certificate status by directly provided OCSP response. CheckCertStatusOnline Check certificate status via On-line Certificate Status Protocol (OCSP).

CountCertsInChain Count number of certificates in a serialized certificate

CreateCertSignRequest Create certification request for a private key loaded to the context. CreateEmptyDn Create an empty X.500 Distinguished Name (DN) structure. CreateEmptyExtensions Create an empty X.509 Extensions structure.

CreateOcspRequest Create OCSP request for specified certificate(s).

5

89 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CleanupVolatileStorage Cleanup the volatile certificates storage.

from the provided string representation.

chain represented by a single BLOB.

+ OnBitString() + OnBool() + OnGeneralizedTime() + OnIa5String() + OnInteger() + OnNull() + OnOctetString() + OnOid() + OnParsingEnd() + OnPrintableString() + OnSequenceEnd() + OnSequenceStart() + OnSetEnd() + OnSetStart() + OnUtcTime() + OnUtf8String()

Adaptive Application

**9.5.1.1.6 X.509 certificate handling interfaces**

«aapAPI,aapNativeInterface» X509Provider

«use»

+ BuildDn() + CheckCertStatus() + CheckCertStatusOnline() + CleanupVolatileStorage() + CountCertsInChain() + CreateCertSignRequest() + CreateEmptyDn() + CreateEmptyExtensions() + CreateOcspRequest() + DecodeDn() + FindCertByDn() + FindCertByKeyIds() + FindCertBySn() + Import() + ImportCrl() + LoadCertificate() + ParseCert() + ParseCertChain() + ParseCertSignRequest() + ParseCustomCertExtensions() + ParseOcspResponse() + Remove() + SendRequest() + SetAsRootOfTrust() + SetPendingStatus() + UpdateCrlOnline() + VerifyCert() + VerifyCertChain()

> «aapFunctionalCluster» Cryptography

<span id="page-88-0"></span>**Figure 9.54: X.509 Certificate Handling Interfaces**

*Description:* X.509 Provider interface supporting two internal storage types: volatile (or session) and persistent.

daemon-based

*Name:* X509Provider *Technology:* Native interface *Usage:* Public API

*Operations:*

Architecture

4

FindCertByKeyIds Find a certificate by its SKID & AKID.

ParseCustomCertExtensions Parse the custom X.509 extensions. ParseOcspResponse Parse serialized OCSP response and create

*Description:* X.509 custom extensions parser. This callback interface is to be implemented by an application.

OnBitString Called when a bit string is encountered. OnBool Called when a boolean is encountered. OnGeneralizedTime Called when a generalized time is encountered. OnIa5String Called when an IA5 string is encountered. OnInteger Called when an integer is encountered. OnNull Called when a NULL is encountered. OnOctetString Called when an octet string is encountered.

OnOid Called when an oid is encountered. OnParsingEnd Called when the parsing is completed. OnPrintableString Called when a printable string is encountered.

OnSequenceEnd Called when a sequence ends. 5

90 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Name:* X509CustomExtensionsParser

*Technology:* Native interface *Usage:* Public API

*Operations:*

DecodeDn Decode X.500 Distinguished Name structure from the

FindCertByDn Find a certificate by the subject and issuer Distinguished Names (DN).

FindCertBySn Find a certificate by its serial number and issue DN. Import Import the certificate to volatile or persistent storage. ImportCrl Import Certificate Revocation List (CRL) or Delta CRL

LoadCertificate Load a certificate from the persistent certificate storage. ParseCert Parse a serialized representation of the certificate and create its instance. ParseCertChain Parse a serialized representation of the certificate chain

ParseCertSignRequest Parse a certificate signing request (CSR) provided by the user.

Remove Remove specified certificate from the storage (volatile or

SendRequest Send prepared certificate request to CA and save it to

UpdateCrlOnline Get Certificate Revocation List (CRL) or Delta CRL via on-line connection. VerifyCert Verify status of the provided certificate by locally stored

<span id="page-89-0"></span>VerifyCertChain Verify status of the provided certification chain by locally

SetAsRootOfTrust Set specified CA certificate as a "root of trust". SetPendingStatus Set the "pending" status associated to the CSR that

provided serialized format.

from a memory BLOB.

and create their instances.

persistent) and destroy it.

volatile or persistent storage.

CA certificates and CRLs only.

stored CA certificates and CRLs only.

means that the CSR already sent to CA.

correspondent interface instance.

Architecture

4 OnSequenceStart Called when a sequence starts. OnSetEnd Called when a set ends. OnSetStart Called when a set starts.

> «aapFunctionalCluster» Cryptography

**Figure 9.55: X.509 Certificate Object Interfaces**

«aapAPI,aapNativeInt... X509Object

«aapAPI,aapNativeInt... X509DN

**Figure 9.56: Taxonomy of X.509 Certificate Object Interfaces**

91 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

BasicCertInfo

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» CertSignRequest + ExportASN1CertSignRequest()

+ GetSignature() + Verify() + Version()

«aapAPI,aapNativeInt... OcspResponse

BasicCertInfo

«aapAPI,aapPortInterface» Certificate + AuthorityKeyId() + EndTime() + GetFingerprint() + GetStatus() + IsRoot() + IssuerDn() + SerialNumber() + StartTime() + SubjectKeyId() + VerifyMe() + X509Version()

daemon-based

«aapAPI,aapNativeInt... OcspRequest

OnUtcTime Called when a UTC time is encountered. OnUtf8String Called when an UTF8 string is encountered.

X509Object

«aapAPI,aapNativeInterface» X509DN

+ GetAttribute() + GetDnString() + SetAttribute() + SetDn()

Architecture

AUTOSAR AP R22-11

Serializable

«aapAPI,aapNativeInt... BasicCertInfo

«aapAPI,aapNativeInt... X509PublicKeyInfo

«aapAPI,aapNativeInt... CertSignRequest

«aapAPI,aapPortInterf... Certificate

«aapAPI,aapNativeInt... X509Extensions

«aapAPI,aapNativeInt... Serializable

«aapAPI,aapNativeInterface» X509PublicKeyInfo + GetAlgorithmId() + GetPublicKey() + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize() + IsSameKey()

*Name:* OcspRequest *Technology:* Native interface *Usage:* Public API

*Name:* OcspResponse *Technology:* Native interface *Usage:* Public API

*Name:* Certificate *Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Description:* X.509 Certificate interface.

*Name:* CertSignRequest *Technology:* Native interface *Usage:* Public API

*Name:* X509Extensions *Technology:* Native interface *Usage:* Public API

*Description:* Certificate Signing Request (CSR) object interface.

*Description:* On-line Certificate Status Protocol Request.

*Description:* On-line Certificate Status Protocol Response.

*Operations:* Version Get version of the OCSP request format.

*Operations:* Version Get version of the OCSP response format.

AuthorityKeyId Get the DER encoded AuthorityKeyIdentifier of this certificate.

GetFingerprint Calculate a fingerprint from the whole certificate. GetStatus Return last verification status of the certificate. IsRoot Check whether this certificate belongs to a root CA.

SubjectKeyId Get the DER encoded SubjectKeyIdentifier of this certificate.

ExportASN1CertSignRequest Export this certificate signing request in DER encoded ASN1 format.

Verify Verifies self-signed signature of the certificate request.

Version Return format version of the certificate request.

GetSignature Return signature object of the request.

5

92 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

X509Version Get the X.509 version of this certificate object.

EndTime Get the NotAfter of the certificate.

SerialNumber Get the serial number of this certificate. StartTime Get the NotBefore of the certificate.

IssuerDn Get the issuer certificate DN.

VerifyMe Verify signature of the certificate.

Architecture

4

*Operations:* Count Count number of elements in the sequence.

GetAttribute Get a DN attribute.

SetAttribute Set a DN attribute.

GetDnString Get the whole Distinguished Name (DN) as a single string.

GetAlgorithmId Get the CryptoPrimitiveId instance of this class.

GetRequiredHashAlgId Get an ID of hash algorithm required by current

GetRequiredHashSize Get the hash size required by current signature algorithm. GetSignatureSize Get size of the signature value produced and required

IsSameKey Verify the sameness of the provided and kept public keys.

signature algorithm.

by the current algorithm.

«aapFunctionalClust... Communication Management

GetPublicKey Get public key object of the subject.

«aapAPI,aapNativeInterface» CryptoStack

«use» «use» «use»

UCM Subordinate

«aapFunctionalCluster» Cryptography

**Figure 9.57: Users of the Cryptography interfaces**

93 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

SetDn Set whole Distinguished Name (DN) from a single string.

*Description:* Interface of X.509 Extensions.

*Description:* Interface of X.509 Distinguished Name (DN).

*Description:* X.509 Public Key Information interface.

daemon-based

«aapFunctionalCluster» Persistency

*Name:* X509DN *Technology:* Native interface *Usage:* Public API

*Name:* X509PublicKeyInfo *Technology:* Native interface *Usage:* Public API

**9.5.1.2 Provided interfaces**

*Operations:*

*Operations:*

Architecture

«aapAPI,aapPortInterf... SupervisedEntity + ReportCheckpoint()

«use» «use»

«aapFunctionalCl... Platform Health Management daemon-based

This interface should be used to e.g., report attempts to change root

[Cryptography](#page-69-2) shall use this interface to check access to certificates.

*Interface Requiring functional clusters*

[Cryptography:](#page-69-2)[:CryptoStack](#page-69-3)

**9.5.1.3 Required interfaces**

daemon-based

+ CheckAccess()

«aapFunctionalCluster» Identity and Access Management

*Interface Purpose*

<span id="page-93-1"></span><span id="page-93-0"></span>**9.5.2 Identity and Access Management**

[Adaptive Intrusion Detection System Manager:](#page-95-1)[:](#page-96-0)

[Identity and Access Management:](#page-93-1)[:Policy](#page-94-0)

[EventReporter](#page-96-0)

[DecisionPoint](#page-94-0)

«aapInternal,aapNativeInterf... PolicyDecisionPoint

[Communication Management](#page-48-2)

**Table 9.16: Interfaces provided by Cryptography to other Functional Clusters**

«aapFunctionalCluster» Cryptography

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterf... Logger

«aapRequiredPort» «use»

«aapFunctionalClust... Log and Trace

**Figure 9.58: Interfaces required by Cryptography**

certificates. [Cryptography:](#page-69-2)[:UpdatesObserver](#page-87-2) [Cryptography](#page-69-2) uses this interface to notify when a key has been updated. [Cryptography:](#page-69-2)[:X509CustomExtensionsParser](#page-89-0) [Cryptography](#page-69-2) uses this interface for propagating parser events.

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Cryptography](#page-69-2) shall use this interface to log standardized messages. [Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0) [Cryptography](#page-69-2) should use this interface for supervision of its daemon process(es). [Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Cryptography](#page-69-2) shall use this interface to read its configuration

**Table 9.17: Interfaces required by Cryptography**

94 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

information from the Manifests.

[Update and Configuration Management](#page-105-2)

[Persistency](#page-62-1)

Architecture

policies (Grant) before issuing an access decision.

«aapFunctionalClust... Diagnostic Management daemon-based

*Name:* Identity and Access Management

*Responsibilities:* [Identity and Access Management](#page-93-1) checks access to resources of the AUTOSAR Adaptive

«aapFunctionalCluster» Identity and Access Management

<span id="page-94-0"></span>**Figure 9.59: Interfaces of Identity and Access Management**

*Operations:* CheckAccess Evaluates an access request against the authorization

«aapFunctionalCluster» Identity and Access Management

**Figure 9.60: Users of the Identity and Access Management interfaces**

95 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapInternal,aapNativeInterface» PolicyDecisionPoint

«use» «use» «use»

«aapFunctionalClust... Cryptography daemon-based

+ CheckAccess()

*Description:* This interface serves Policy Enforcement Points with authorization decisions.

«aapInternal,aapNativeInterface» PolicyDecisionPoint

[Application](#page-19-5)s in advance during deployment.

Platform, for example, on Service Interfaces and Functional Clusters. [Identity and](#page-93-1) [Access Management](#page-93-1) hereby introduces access control for [Adaptive Application](#page-19-5)s and protection against privilege escalation in case of attacks. In addition, [Identity and Access](#page-93-1) [Management](#page-93-1) enables integrators to verify access on resources requested by [Adaptive](#page-19-5)

*Short Name:* iam *Category:* Security *Daemon-based:* No

**9.5.2.1 Defined interfaces**

*Name:* PolicyDecisionPoint *Technology:* Native interface *Usage:* Internal

**9.5.2.2 Provided interfaces**

+ CheckAccess()

«aapFunctionalClust... Communication Management

Architecture

*Interface Requiring functional clusters*

[Identity and Access Management:](#page-93-1)[:Policy](#page-94-0)

**9.5.2.3 Required interfaces**

[DecisionPoint](#page-94-0)

**Clusters**

[Communication Management](#page-48-2)

[Diagnostic Management](#page-116-1) **Table 9.18: Interfaces provided by Identity and Access Management to other Functional**

[Cryptography](#page-69-2)

«aapFunctionalCluster» Identity and Access Management

«use» «use»

**Figure 9.61: Interfaces required by Identity and Access Management**

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Identity and Access Management](#page-93-1) shall use this interface to log standardized messages. [Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Identity and Access Management](#page-93-1) should use this interface to

**Table 9.19: Interfaces required by Identity and Access Management**

5

96 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterfa... Logger

«aapFunctionalCluster» Log and Trace

*Interface Purpose*

<span id="page-95-1"></span><span id="page-95-0"></span>**9.5.3 Adaptive Intrusion Detection System Manager**

*Name:* Adaptive Intrusion Detection System Manager

[Adaptive Intrusion Detection System Manager:](#page-95-1)[:](#page-96-0)

[EventReporter](#page-96-0)

*Short Name:* idsm *Category:* Security + IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapInternal,aapNativeInt... ManifestAccessor

«aapFunctionalCluster» Registry

This interface should be used to e.g., report denied access.

access Grant information modeled in the Manifests.

Architecture

4

*Responsibilities:* [Adaptive Intrusion Detection System Manager](#page-95-1) provides functionality to report security

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

**Figure 9.62: Interfaces of Adaptive Intrusion Detection System Manager**

*Description:* This interface is used to report security events to the [Adaptive Intrusion Detection](#page-95-1)

*Operations:* ReportEvent Create a new security event at the [Adaptive](#page-95-1)

*Description:* Provides functionality to register a timestamp provider with the [Adaptive Intrusion](#page-95-1)

*Operations:* RegisterTimestampProvider Register a callback for providing timestamps to the

97 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Manager](#page-95-1).

Adaptive Application

«use» «use»

«aapNativeInterface,aapAPI» + RegisterTimestampProvider()

[Intrusion Detection System Manager](#page-95-1).

[Adaptive Intrusion Detection System](#page-95-1)

daemon-based

<span id="page-96-0"></span>SecurityEventDefinition

[Detection System Manager](#page-95-1).

<span id="page-96-1"></span>[System Manager](#page-95-1).

+ ReportEvent()

«aapPortInterface,aapAPI» EventReporter

*Daemon-based:* Yes

**9.5.3.1 Defined interfaces**

*Name:* EventReporter *Technology:* Port interface

*Usage:* Public API

*Name:* TimestampProvider *Technology:* Native interface *Usage:* Public API

*Generated:* No

*Meta-model interface type:* events.

Architecture

«aapFunctionalClust... Communication Management

«aapFunctionalClust... Execution Management daemon-based

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

**Figure 9.63: Users of the Adaptive Intrusion Detection System Manager interfaces**

[Cryptography](#page-69-2)

[Firewall](#page-98-1)

[Communication Management](#page-48-2)

[Identity and Access Management](#page-93-1)

[Execution Management](#page-29-2)

**Table 9.20: Interfaces provided by Adaptive Intrusion Detection System Manager to other**

98 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapPortInterface,aapAPI» EventReporter

«use» «use» «use» «use» «use»

«aapFunctionalClust... Firewall daemon-based

**9.5.3.2 Provided interfaces**

daemon-based

[Adaptive Intrusion Detection System Manager:](#page-95-1)[:](#page-96-0)

[EventReporter](#page-96-0)

**Functional Clusters**

*Interface Requiring functional clusters*

+ ReportEvent()

«aapFunctionalClust... Cryptography daemon-based

«aapFunctionalClust... Identity and Access Management

Architecture

«aapInternal» TCP/IP Stack

Operating System

interface to propagate qualified security events via the IDS protocol.

[Adaptive Intrusion Detection System Manager](#page-95-1) shall use this

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

> «aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

interface to log standardized messages.

system from malicious messages. To this end, the [Firewall](#page-98-1) parses the firewall rules from the Manifest and configures the underlying firewall engine accordingly. The firewall engine can be realized in different ways (e.g. on the level of the TCP/IP stack or even closer to the hardware),

Additionally, the [Firewall](#page-98-1) supports handling of different modes (e.g. driving, parking, diagnostic session) by enabling/disabling firewall rules based on the active mode. For blocked messages security events to the [Adaptive Intrusion Detection System Manager](#page-95-1) will be reported to

interface to determine timestamps of security events.

**Figure 9.64: Interfaces required by Adaptive Intrusion Detection System Manager**

TCP/IP Stack [Adaptive Intrusion Detection System Manager](#page-95-1) shall use this

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Adaptive Intrusion Detection System Manager](#page-95-1) shall use this

**Table 9.21: Interfaces required by Adaptive Intrusion Detection System Manager**

*Responsibilities:* The [Firewall](#page-98-1) is responsible for filtering network traffic based on firewall rules to protect the

99 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

which is considered to be an implementation detail.

support the AUTOSAR intrusion detection system.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapRequiredPort» «use» «use»

**9.5.3.3 Required interfaces**

daemon-based

+ GetCurrentTime() + GetRateDeviation()

daemon-based

*Interface Purpose*

[Time Synchronization:](#page-55-1)[:SynchronizedTimeBase](#page-58-0)

[Consumer](#page-58-0)

<span id="page-98-1"></span><span id="page-98-0"></span>**9.5.4 Firewall**

*Name:* Firewall *Short Name:* fw *Category:* Security *Daemon-based:* Yes

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

Architecture

«aapFunctionalCluster» Firewall

**Figure 9.65: Interfaces of Firewall**

*Operations:* SwitchFirewallState This method triggers a switch of the firewall state.

The [Firewall](#page-98-1) does not provide interfaces to other Functional Clusters.

«aapFunctionalCluster» Firewall

**Figure 9.66: Interfaces required by Firewall**

100 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «use»

«aapInternal» TCP/IP Stack

Operating System

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

«aapAPI,aapPortInterface» FirewallStateSwitchInterface

Adaptive Application

«use» «aapRequiredPort»

daemon-based

<span id="page-99-0"></span>FirewallStateSwitchInterface

*Description:* Provides functionality to switch the firewall state.

daemon-based

+ ReportEvent()

daemon-based

+ SwitchFirewallState()

**9.5.4.1 Defined interfaces**

*Name:* FirewallStateSwitchInterface

*Technology:* Port interface

*Usage:* Public API

**9.5.4.2 Provided interfaces**

**9.5.4.3 Required interfaces**

*Generated:* No

*Meta-model interface type:* Architecture

The [Firewall](#page-98-1) uses this interface to report security events.

*Interface Purpose*

[Adaptive Intrusion Detection System Manager:](#page-95-1)[:](#page-96-0)

<span id="page-100-2"></span><span id="page-100-1"></span>**9.6.1 Platform Health Management**

*Name:* Platform Health Management

[Management](#page-100-2).

*Short Name:* phm *Category:* Safety *Daemon-based:* Yes

**9.6.1.1 Defined interfaces**

[9.6.1.1.3\)](#page-102-1).

[EventReporter](#page-96-0)

<span id="page-100-0"></span>**9.6 Safety**

TCP/IP Stack The [Firewall](#page-98-1) uses this interface to enable/disable firewall rules.

**Table 9.22: Interfaces required by Firewall**

«aapFunctionalCluster» Platform Health Management

**Figure 9.67: Functional Clusters in category Safety**

*Responsibilities:* [Platform Health Management](#page-100-2) performs (aliveness, logical, and deadline) supervision of

The interfaces of [Platform Health Management](#page-100-2) are categorized into interfaces for supervision (see Section [9.6.1.1.1\)](#page-101-1), interfaces for performing recovery actions (see Section [9.6.1.1.2\)](#page-101-2), and interfaces for hardware watchdog handling (see Section

101 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Processes in safety-critical setups and reports failures to [State Management](#page-35-1). [Platform](#page-100-2) [Health Management](#page-100-2) also controls the Watchdog that in turn supervises the [Platform Health](#page-100-2)

An Alive Supervision checks that a supervised entity is not running too frequently and not too rarely. A Deadline Supervision checks that steps in a supervised entity are executed within the configured minimum and maximum time. A Logical Supervision checks that the control flow during execution matches the designed control flow. All types of supervision can be used independently and are performed based on reporting of Checkpoints by the supervised entity. [State Management](#page-35-1) and [Execution Management](#page-29-2) are the fundamental Functional Clusters of the AUTOSAR Adaptive Platform and need to run and work properly in any case. Therefore, [Platform Health Management](#page-100-2) shall always supervise the corresponding

Processes for [State Management](#page-35-1) and [Execution Management](#page-29-2). Supervision failures in these Processes shall be recovered by a reset of the Machine because the normal way of error recovery (via [State Management](#page-35-1) and [Execution Management](#page-29-2)) is no longer reliable.

daemon-based

Architecture

<span id="page-101-1"></span>**9.6.1.1.1 Interfaces for supervision**

*Name:* SupervisedEntity *Technology:* Port interface

*Generated:* No

*Usage:* Public API

<span id="page-101-2"></span>**9.6.1.1.2 Interfaces for recovery**

*Meta-model interface type:*

in the expected order (depending on the type of supervision).

Processes that are supervised by [Platform Health Management](#page-100-2) shall report via the [SupervisedEntity](#page-101-0) interface when they have reached a certain checkpoint in their control flow (see Figure [9.68\)](#page-101-3). [Platform Health Management](#page-100-2) independently monitors that all checkpoints configured in the Manifest have been reached in time and

> <span id="page-101-3"></span>«aapFunctionalCluster» Platform Health Management

**Figure 9.68: Interfaces for supervision**

*Description:* This interface provides functions to report checkpoints to [Platform Health Management](#page-100-2).

[Platform Health Management](#page-100-2) defines the [RecoveryAction](#page-102-0) API to trigger a recov-

102 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Operations:* ReportCheckpoint Reports an occurrence of a checkpoint.

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapProvidedPort»

Adaptive Application

daemon-based

<span id="page-101-0"></span>PhmSupervisedEntityInterface

ery action in case a supervision failed (see Figure [9.69\)](#page-102-2).

+ ReportCheckpoint()

Architecture

«aapFunctionalCluster» Platform Health Management

«use»

**Figure 9.69: Interfaces for recovery**

*Description:* This interface provides functions to control triggering of recovery actions, to determine the status of

GetGlobalSupervisionStatus Returns the status of global supervision that the

<span id="page-102-4"></span>Offer Enables potential invocations of the callback

<span id="page-102-3"></span>*RecoveryHandler* Callback to be invoked by [Platform Health](#page-100-2)

StopOffer Disables potential invocations of the callback

[Platform Health Management](#page-100-2) defines the [WatchdogInterface](#page-103-0) extension API to in-

103 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

supervised entity belongs to.

[Management](#page-100-2) upon a supervision failure. The handler invocation needs to be enabled before using [Offer\(\).](#page-102-4)

[RecoveryHandler\(\).](#page-102-3)

[RecoveryHandler\(\).](#page-102-3)

«aapFunctionalCluster» State Management

«aapPortInterface,aapAPI» Platform Health Management:: RecoveryAction + GetGlobalSupervisionStatus()

«aapProvidedPort»

daemon-based

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

<span id="page-102-2"></span>daemon-based

<span id="page-102-0"></span>PhmRecoveryActionInterface

<span id="page-102-1"></span>**9.6.1.1.3 Interfaces for watchdog handling**

teract with the hardware watchdog (see Figure [9.70\)](#page-103-1).

the supervision and a callback to perform recovery.

*Name:* RecoveryAction *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

Architecture

in configurable cycle time. Note: This time might differ from the cycle time of triggering the "real" hardware watchdog. If [Platform Health Management](#page-100-2) does

[WatchdogInterface](#page-103-0) shall initiate watchdog reaction.

«aapFunctionalClust... Time Synchronization daemon-based

> «use» «aapRequiredPort»

not report aliveness in configured time,

«aapFunctionalCluster» Platform Health Management

«use»

<span id="page-103-0"></span>**Figure 9.70: Interfaces for watchdog handling**

«aapFunctionalCluster» Platform Health Management

**Figure 9.71: Users of the SupervisedEntity interface**

104 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» SupervisedEntity

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

AliveNotification Called cyclically by [Platform Health Management](#page-100-2)

FireWatchdogReaction Initiates an error reaction of the hardware watchdog.

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

«aapNativeInterface,aapPlatformExtension» Platform Health Management::WatchdogInterface

Watchdog

<span id="page-103-1"></span>daemon-based

*Description:* This interface provides functions to control the hardware watchdog.

«aapFunctionalClust... Execution Management daemon-based

> «use» «aapRequiredPort»

*Name:* WatchdogInterface *Technology:* Native interface *Usage:* Platform extension

**9.6.1.2 Provided interfaces**

«aapFunctionalClust... State Management daemon-based

> «aapFunctionalClust... Cryptography daemon-based

> > «use» «aapRequiredPort»

daemon-based

+ ReportCheckpoint()

«use» «aapRequiredPort»

*Operations:*

+ AliveNotification() + FireWatchdogReaction() Architecture

«aapPortInterface,aapAPI» Platform Health Management:: RecoveryAction + GetGlobalSupervisionStatus()

«use»

«aapFunctionalCluster» State Management

«aapProvidedPort»

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

*Interface Requiring functional clusters*

[Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0)

**9.6.1.3 Required interfaces**

daemon-based

+ AliveNotification() + FireWatchdogReaction()

[Platform Health Management:](#page-100-2)[:Watchdog](#page-103-0)

[Interface](#page-103-0)

«aapNativeInterface,aapPlatformExtens... Platform Health Management:: WatchdogInterface

Watchdog

*Interface Purpose*

**ters**

[Cryptography](#page-69-2)

[Diagnostic Management](#page-116-1) [Execution Management](#page-29-2) [State Management](#page-35-1) [Time Synchronization](#page-55-1)

**Table 9.23: Interfaces provided by Platform Health Management to other Functional Clus-**

«aapFunctionalCluster» Platform Health Management

«aapAPI,aapNativeInterface» Execution Management::ExecutionClient + ReportExecutionState(ExecutionState): Result

> «aapFunctionalCluster» Execution Management

**Figure 9.72: Interfaces required by Platform Health Management**

[Execution Management:](#page-29-2)[:ExecutionClient](#page-30-2) [Platform Health Management](#page-100-2) uses this interface to report the state

standardized messages. [Platform Health Management:](#page-100-2)[:RecoveryAction](#page-102-0) [Platform Health Management](#page-100-2) uses this interface to trigger failure

hardware watchdog. [Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Platform Health Management](#page-100-2) shall use this interface to read

**Table 9.24: Interfaces required by Platform Health Management**

105 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Platform Health Management](#page-100-2) shall use this interface to log

recovery.

of its daemon process to [Execution Management](#page-29-2).

[Platform Health Management](#page-100-2) uses this interface to control the

information about [SupervisedEntities](#page-101-0) from the Manifests.

daemon-based

«use» «use»

[Update and Configuration Management](#page-105-2)

Architecture

«aapFunctionalCluster» Registry

**Figure 9.73: Functional Clusters in category Configuration**

*Responsibilities:* [Update and Configuration Management](#page-105-2) is responsible for updating, installing, removing and

The interfaces of [Update and Configuration Management](#page-105-2) are categorized into interfaces for UCM Subordinate (see Section [9.7.1.1.1\)](#page-106-0), interfaces for UCM Master (see Section [9.7.1.1.2\)](#page-108-0), and interfaces for the D-PDU API (see Section [9.7.1.1.3\)](#page-110-0).

106 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

configuration flexibly through over-the-air updates (OTA).

keeping a record of the software on an AUTOSAR Adaptive Platform in a safe and secure way. Hereby, [Update and Configuration Management](#page-105-2) enables to update the software and its

[Update and Configuration Management](#page-105-2) is separated into two main components UCM Master and UCM Subordinate. UCM Subordinate controls the update process on the local Adaptive Platform. UCM Master controls an update of the software in the entire vehicle.

«aapFunctionalCluster» Update and Configuration Management

daemon-based

<span id="page-105-2"></span><span id="page-105-1"></span>**9.7.1 Update and Configuration Management**

*Name:* Update and Configuration Management

<span id="page-105-0"></span>**9.7 Configuration**

*Short Name:* ucm

*Daemon-based:* Yes

*Category:* Configuration

**9.7.1.1 Defined interfaces**

Architecture

Adaptive Application

Diagnostic Application

«aapAPI,aapAraComServiceInterface» PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

UCM Subordinate

**Figure 9.74: Interfaces of UCM Subordinate**

*Description:* This interface provides functionality for managing and transferring Software Packages to an UCM

Activate Activates the processed components.

Cancel Aborts an ongoing processing of a Software Package.

Finish Finishes the processing for the current set of processed

Packages. GetHistory Retrieve all actions that have been performed by UCM Subordinate.

GetId Get the UCM Subordinate Instance Identifier.

5

107 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Software Packages. It does a cleanup of all data of the processing including the sources of the Software

DeleteTransfer Delete a transferred Software Package.

daemon-based

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterDescription() + GetSwClusterInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

«use» «aapRequiredPort»

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

<span id="page-106-0"></span>**9.7.1.1.1 UCM Subordinate**

*Name:* PackageManagement *Technology:* ara::com service interface

Subordinate.

*Usage:* Public API

*Operations:*

Architecture

Clusters on the Adaptive Platform. The returned list includes all Software Clusters that are to be added, updated or removed. The list of changes is extended in the course of processing Software Packages.

[ProcessSwPackage\(\)\)](#page-107-0) of one or several Softwar[e](#page-107-0)

Clusters present in the platform.

4

GetSwClusterChangeInfo Get a list of pending changes to the set of Software

GetSwClusterInfo Get a list of Software Clusters that are in state k Present. GetSwPackages Get the Software Packages that available in UCM Subordinate. GetSwProcessProgress Get the progress of the currently processed Software Package. ProcessSwPackage Process a previously transferred Software Package. RevertProcessedSwPackages Revert the changes done by processing (by calling

<span id="page-107-0"></span>Packages. Rollback Rollback the system to the state before the packages were processed. TransferData Block-wise transfer of a Software Package to UCM Subordinate. TransferExit Finish the transfer of a Software Package to UCM Subordinate.

TransferStart Start the transfer of a Software Package.

*Fields:* CurrentStatus The current status of the UCM Subordinate.

108 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetSwClusterDescription Get the general information of the Software

Architecture

«aapAPI,aapAraComServiceInterface» VehicleStateManager «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

+ SafetyPolicy

+ SafetyState()

«aapProvidedPort» «aapProvidedPort»

<span id="page-108-0"></span>**9.7.1.1.2 UCM Master**

«aapAPI,aapAraComServiceInterface» VehiclePackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

> «aapAPI,aapAraComServiceInterface» VehicleDriverApplication «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

Adaptive Application

OTA Client Vehicle Driver Interface Vehicle State Manager

«aapAccessControlled, aapServiceMeth...

«aapFunctionalCluster» Update and Configuration Management

UCM Master

**Figure 9.75: Interfaces of UCM Master**

*Description:* This interface provides functionality for managing and transferring Vehicle Packages and

AllowCampaign Allows a new campaign to start.

5

109 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CancelCampaign Aborts an ongoing campaign processing of a Vehicle Package. DeleteTransfer Delete a transferred Software Package or Vehicle Package. GetCampaignHistory Retrieve all actions that have been performed by UCM Master. GetSwClusterInfo Get a list of SoftwareClusters that are in state k Present. GetSwPackages Get the Software Packages that are part of current

SwPackageInventory Performs an inventory of all Software Packages.

TransferData Block-wise transfer of a Software Package or

campaign handled by UCM Master.

Vehicle Package to UCM Master.

Software Packages to UCM Master.

+ ApprovalRequired + CampaignState + SafetyPolicy + SafetyState

+ AllowCampaign() + CancelCampaign() + DriverApproval() + GetCampaignHistory() + GetSwClusterDescription() + GetSwPackageDescription() + GetSwProcessProgress() + GetSwTransferProgress()

«aapAccessControlled, aapServiceMeth...

«aapProvidedPort»

*Name:* VehiclePackageManagement *Technology:* ara::com service interface

+ RequestedPackage + SafetyState + TransferState

+ AllowCampaign() + CancelCampaign() + DeleteTransfer() + GetCampaignHistory() + GetSwClusterInfo() + GetSwPackages() + SwPackageInventory() + TransferData() + TransferExit() + TransferStart() + TransferVehiclePackage()

daemon-based

*Usage:* Public API

*Operations:*

Architecture

Vehicle Package to UCM Master.

Manager Adaptive Application.

resolution (approve or reject).

Clusters present in the Adaptive Platform.

Packages that are part of current campaign handled by

driver is required at current state based on the Vehicle

computed by the Vehicle State Manager Adaptive

4

*Description:* This interface provides functionality to interact with the vehicle driver, for example to approve

AllowCampaign Allow a new campaign to start.

*Fields:*

*Operations:*

*Fields:*

*Name:* VehicleDriverApplication *Technology:* ara::com service interface

*Name:* VehicleStateManager *Technology:* ara::com service interface

*Usage:* Public API

updates.

*Usage:* Public API

TransferExit Finish the transfer of a Software Package or

TransferStart Start the transfer of a Software Package to UCM Master. TransferVehiclePackage Start the transfer of a Vehicle Package to UCM Master. RequestedPackage Software Package to be transferred to UCM Master. SafetyState Vehicle state computed by the Vehicle State

TransferState The current status of a campaign from an OTA Client perspective.

CancelCampaign Aborts an ongoing campaign processing of a Vehicle Package. DriverApproval Inform UCM Master of the driver's notification

GetCampaignHistory Retrieve all actions that have been performed by UCM Master. GetSwClusterDescription Get the general information of the Software

UCM Master. GetSwProcessProgress Get the progress of the current package processing.

Package Manifest.

Manager Adaptive Application.

Application when safety state is changed.

computed by the Vehicle State Manager Adaptive

GetSwPackageDescription Get the general information of the Software

GetSwTransferProgress Get the progress of the current package transfer. ApprovalRequired Flag to inform an Adaptive Application if approval from a

SafetyPolicy Safety policy from the Vehicle Package to be

SafetyState Vehicle state computed by the Vehicle State

Application.

Application.

CampaignState The current status of campaign.

*Description:* This interface provides functionality for a Vehicle State Manager Adaptive Application to inform

110 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Operations:* SafetyState Called by the Vehicle State Manager Adaptive

*Fields:* SafetyPolicy Safety policy from the Vehicle Package to be

UCM Master about the safety state and policy of the vehicle.

Architecture

«aapFunctionalCluster» Update and Configuration Management

«aapAPI,aapNativeInterface» D-PDU API

«use»

Adaptive Application

Flashing Adapter

D-PDU API

**Figure 9.76: Interfaces of UCM Master**

*Description:* This interface represents the Diagnostic Protocol Data Unit Application Programming Interface as specified in ISO 22900-2 . This interface is not detailed in this document.

[Update and Configuration Management](#page-105-2) does not provide any interfaces to

Figures [9.77](#page-111-0) and [9.78](#page-111-1) show the interfaces that are required by [Update and Con](#page-105-2)[figuration Management](#page-105-2). These interface are thus required by both UCM Subor-

111 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

<span id="page-110-0"></span>**9.7.1.1.3 D-PDU API**

*Name:* D-PDU API *Technology:* Native interface *Usage:* Public API

**9.7.1.2 Provided interfaces**

other Functional Clusters.

**9.7.1.3 Required interfaces**

dinate and UCM Master.

Architecture

«aapFunctionalCluster» Update and Configuration Management

> + DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

**Figure 9.77: Interfaces required by Update and Configuration Management (part 1)**

«aapFunctionalCluster» Update and Configuration Management

«use» «use»

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterface» ExecutionClient + ReportExecutionState(ExecutionState): Result

> «aapFunctionalCluster» Execution Management

daemon-based

**Figure 9.78: Interfaces required by Update and Configuration Management (part 2)**

Figure [9.79](#page-112-0) shows the interfaces that are only required by UCM Subordinate. Correspondingly, Figure [9.80](#page-112-1) shows the interfaces that are only required by UCM Master.

112 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

> <span id="page-111-0"></span>«aapFunctionalCluster» Time Synchronization

> > «aapAPI,aapNativeInterface» Logger

<span id="page-111-1"></span>«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

daemon-based

Architecture

AUTOSAR AP R22-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Cryptography daemon-based

«aapFunctionalCluster» State Management

«aapProvidedPort»

«aapAraComServiceInterface,aapIn... UpdateRequest «aapAccessControlled, aapService...

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

UCM Subordinate

**Figure 9.79: Interfaces required by UCM Subordinate**

«aapFunctionalCluster» Update and Configuration Management

UCM Master UCM Subordinate

**Figure 9.80: Interfaces required by UCM Master**

113 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapProvidedPort»

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

<span id="page-112-0"></span>daemon-based

«aapAPI,aapAraComServiceInterface» PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

daemon-based

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterDescription() + GetSwClusterInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

Adaptive Application

«aapProvidedPort»

<span id="page-112-1"></span>Flashing Adapter

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart() «aapAPI,aapNativeInterf... CryptoStack

«use»

Architecture

[and Configuration Management](#page-105-2) to report their execution state to

*Interface Purpose*

[Time Synchronization:](#page-55-1)[:SynchronizedTimeBase](#page-58-0)

[Consumer](#page-58-0)

<span id="page-113-1"></span><span id="page-113-0"></span>**9.7.2 Registry**

*Name:* Registry *Short Name:* n/a

*Daemon-based:* No

*Category:* Configuration

directly.

[Execution Management:](#page-29-2)[:ExecutionClient](#page-30-2) This interface shall be used by the daemon process(es) inside [Update](#page-105-2)

[Persistency:](#page-62-1)[:FileStorage](#page-63-0) This interface should be used to store files, for example downloaded packages. [Persistency:](#page-62-1)[:KeyValueStorage](#page-65-0) This interface should be used to store internal state of [Update and](#page-105-2)

[Persistency:](#page-62-1)[:ReadAccessor](#page-64-1) This interface should be used to store files, for example downloaded packages. [Persistency:](#page-62-1)[:ReadWriteAccessor](#page-64-2) This interface should be used to store files, for example downloaded packages.

[Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0) This interface should be used to supervise the daemon process(es) of

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Update and Configuration Management](#page-105-2) shall use this interface to

get latest timestamp. **Table 9.25: Interfaces required by Update and Configuration Management**

*Responsibilities:* The [Registry](#page-113-1) is an internal component of the AUTOSAR Adaptive Platform that provides access

114 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

the information stored in Manifests. It is not intended to be used by [Adaptive Application](#page-19-5)s

[Execution Management](#page-29-2). [Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Update and Configuration Management](#page-105-2) shall use this interface to log standardized messages.

[Configuration Management](#page-105-2).

[Update and Configuration Management](#page-105-2).

read information about its configuration from the Manifests.

[Update and Configuration Management](#page-105-2) shall use this interface to

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalCluster» Update and Configuration Management daemon-based

«use» «use»

«aapFunctionalClust... Log and Trace

«aapFunctionalClust... Platform Health Management daemon-based

**9.7.2.1 Defined interfaces**

«aapFunctionalClust... Network Management

«use»

<span id="page-114-0"></span>interface is not detailed in this document.

«aapFunctionalClust... Network Management

«aapFunctionalClust... Communication Management

> «aapFunctionalCluster» Registry

*Name:* ManifestAccessor *Technology:* Native interface *Usage:* Internal

**9.7.2.2 Provided interfaces**

«aapFunctionalClust... Communication Management

> «aapFunctionalCluster» Registry

«aapFunctionalClust... Cryptography daemon-based

«use»

«aapFunctionalClust... Cryptography daemon-based

> «aapInternal,aapNativeInterface» ManifestAccessor

**Figure 9.81: Interfaces of Registry**

*Description:* This interface provides functionality to read information that was modeled in the Manifest(s). This

«aapInternal,aapNativeInterface» ManifestAccessor

**Figure 9.82: Users of the Registry interfaces**

115 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «use» «use» «use» «use»

«aapFunctionalClust... Persistency

«use»

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... Time Synchronization daemon-based

«aapFunctionalClust... Persistency

«aapFunctionalClust... Diagnostic Management daemon-based

«use» «use» «use»

«aapFunctionalClust... Time Synchronization daemon-based

«use» «use» «use» «use»

«use» «use»

«aapFunctionalClust... Identity and Access Management

«aapFunctionalClust... Identity and Access Management

«aapFunctionalClust... Execution Management daemon-based

«use» «use»

«aapFunctionalClust... Execution Management daemon-based

Architecture

AUTOSAR AP R22-11

«aapFunctionalClust... Log and Trace

«use»

«aapFunctionalClust... Platform Health Management daemon-based

*Interface Requiring functional clusters*

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0)

**9.7.2.3 Required interfaces**

*Interface Purpose*

<span id="page-115-0"></span>**9.8 Diagnostics**

[Communication Management](#page-48-2)

[Identity and Access Management](#page-93-1)

[Platform Health Management](#page-100-2) [Time Synchronization](#page-55-1)

**Table 9.26: Interfaces provided by Registry to other Functional Clusters**

«aapFunctionalCluster» Registry

> «aapInternal» Non-volatile Storage

«use»

Operating System

**Figure 9.83: Interfaces required by Registry**

**Table 9.27: Interfaces required by Registry**

«aapFunctionalCluster» Diagnostic Management

**Figure 9.84: Functional Clusters in category Diagnostics**

116 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

Non-volatile Storage [Registry](#page-113-1) shall use this interface to read the information from the Manifest(s).

[Update and Configuration Management](#page-105-2)

[Diagnostic Management](#page-116-1) [Execution Management](#page-29-2)

[Cryptography](#page-69-2)

[Log and Trace](#page-41-1) [Network Management](#page-53-1)

[Persistency](#page-62-1)

Architecture

<span id="page-116-1"></span><span id="page-116-0"></span>**9.8.1 Diagnostic Management**

*Name:* Diagnostic Management

*Responsibilities:* [Diagnostic Management](#page-116-1) is responsible for handling diagnostic events produced by the

based on the ISO 14229-1 (UDS) and ISO 13400-2 (DoIP)).

«aapNativeInterface,aapAPI» Conversation

*Description:* This interface provides functionality to handle diagnostic conversations.

+ GetActivityStatus() + GetAllConversations() + GetConversation(): Conversation + GetConversationIdentifier() + GetCurrentActiveConversations() + GetDiagnosticSecurityLevel() + GetDiagnosticSecurityLevelShortName()

+ GetDiagnosticSession() + GetDiagnosticSessionShortName() + ResetToDefaultSession() + SetActivityNotifier() + SetDiagnosticSessionNotifier() + SetSecurityLevelNotifier()

> «aapFunctionalCluster» Diagnostic Management

**Figure 9.85: Common interfaces of Diagnostic Management (1 of 2)**

GetAllConversations Get all possible conversations.

5

117 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetActivityStatus Represents the status of an active conversation.

GetConversation Get one conversation based on given meta information.

Adaptive Application

daemon-based

individual Processes running in an AUTOSAR Runtime for Adaptive Applications. [Diagnostic](#page-116-1) [Management](#page-116-1) stores such events and the associated data persistently according to rendition policies. [Diagnostic Management](#page-116-1) also provides access to diagnostic data for external Diagnostic Clients via standardized network protocols (ISO 14229-5 (UDSonIP) which is

> «aapAPI,aapPortInterface» DTCInformation

«use»

+ Clear() + EnableControlDtc() + GetControlDTCStatus() + GetCurrentStatus() + GetEventMemoryOverflow() + GetNumberOfStoredEntries() + SetControlDtcStatusNotifier() + SetDTCStatusChangedNotifier() + SetEventMemoryOverflowNotifier() + SetNumberOfStoredEntriesNotifier() + SetSnapshotRecordUpdatedNotifier()

«aapRequiredPort» «use»

*Short Name:* diag *Category:* Diagnostics *Daemon-based:* Yes

**9.8.1.1 Defined interfaces**

*Name:* Conversation *Technology:* Native interface *Usage:* Public API

*Operations:*

**9.8.1.1.1 Common interfaces**

Architecture

4

GetCurrentActiveConversations Get all currently active conversations.

GetConversationIdentifier Getter for the current identification properties of the

GetDiagnosticSecurityLevel Represents the current active diagnostic Security

GetDiagnosticSecurityLevelShortName Converts the given diagnostic SecurityLevel into the ShortName. GetDiagnosticSession Represents the current active diagnostic session of an active conversation.

GetDiagnosticSessionShortName Converts the given diagnostic session into the Short Name. ResetToDefaultSession Method to reset the current session to the default session. SetActivityNotifier Register a notifier function which is called if the activity is changed. SetDiagnosticSessionNotifier Register a notifier function which is called if the Session is changed.

SetSecurityLevelNotifier Register a notifier function which is called if the

Clear Method for Clearing a DTC or a group of DTCs. EnableControlDtc Enforce restoring ControlDTCStatus setting to enabled

demands to do so.

DTC setting is changed.

SnapshotRecord is changed.

event memory overflow status changed.

of currently stored fault memory entries changed.

SetDTCStatusChangedNotifier Register a notifier function which is called if a UDS DTC status is changed. SetEventMemoryOverflowNotifier Register a notifier function which is called if the current

SetNumberOfStoredEntriesNotifier Register a notifier function which is called if the number

SetSnapshotRecordUpdatedNotifier Register a notifier function which is called if the

118 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetControlDTCStatus Contains the current status of the ControlDTCStatus. GetCurrentStatus Retrieves the current UDS DTC status byte of the given DTC identifier. GetEventMemoryOverflow Contains the current event memory overflow status. GetNumberOfStoredEntries Contains the number of currently stored fault memory entries. SetControlDtcStatusNotifier Registers a notifier function which is called if the control

DiagnosticDTCInformationInterface

*Description:* This interface provides operations on DTC information per configured DiagnosticMemory

*Name:* DTCInformation *Technology:* Port interface

*Generated:* No

*Usage:* Public API

destination.

*Meta-model interface type:*

*Operations:*

active conversation.

Level of an active conversation.

SecurityLevel is changed.

in case the monitor has some conditions or states

Architecture

«aapFunctionalCluster» Diagnostic Management

**Figure 9.86: Common interfaces of Diagnostic Management (2 of 2)**

*Description:* This interface specifies a mechanism to provide meta information, i.e. from transport protocol layer,

«aapFunctionalCluster» Diagnostic Management

**Figure 9.87: Interfaces for request handling**

119 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application

«aapAPI,aapPortInterface» OperationCycle + GetOperationCycle() + SetNotifier() + SetOperationCycle()

«use» «aapRequiredPort»

GetValue Get the metainfo value for a given key.

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» MetaInfo

+ GetContext() + GetValue()

IsCanceled Returns true in if the diagnostic service execution is canceled.

diagnostic service execution is canceled.

«aapAPI,aapPortInterface» Indicator + GetIndicator() + SetNotifier()

«use» «aapRequiredPort»

SetNotifier Registers a notifier function which is called if the

daemon-based

to an interested application.

«aapAPI,aapPortInterface» Condition + GetCondition() + SetCondition()

«use» «aapRequiredPort»

**9.8.1.1.2 Interfaces for request handling**

daemon-based

*Name:* CancellationHandler *Technology:* Native interface *Usage:* Public API

*Name:* MetaInfo *Technology:* Native interface *Usage:* Public API

*Operations:*

+ IsCanceled() + SetNotifier()

«aapAPI,aapNativeInterface» CancellationHandler

*Description:* This interface holds a shared state if the processing should be canceled.

*Operations:* GetContext Get the context of the invocation.

Architecture

*Name:* Condition *Technology:* Port interface

*Usage:* Public API

*Name:* OperationCycle *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Name:* Indicator *Technology:* Port interface

*Usage:* Public API

*Generated:* No

DiagnosticConditionInterface

*Description:* This interface provides functionality for condition management. *Operations:* GetCondition Get the current condition.

DiagnosticOperationCycleInterface

*Description:* This interface provides functionality for handling of operation cycles.

DiagnosticIndicatorInterface

*Description:* This interface provides functionality for handling indicators. *Operations:* GetIndicator Get current Indicator.

daemon-based

«aapPortInterface,aapAPI» SecurityAccess + CompareKey() + GetSeed() + Offer() + StopOffer()

> «use» «aapRequiredPort»

SetCondition Set the current condition.

GetOperationCycle Get the current OperationCycle.

SetOperationCycle Set the current OperationCycle.

«aapFunctionalCluster» Diagnostic Management

**Figure 9.88: Interfaces for request handling**

120 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application

SetNotifier Registers a notifier function which is called if the

SetNotifier Register a notifier function which is called if the indicator is updated.

> «aapPortInterface,aapAPI» ServiceValidation + Confirmation() + Offer() + StopOffer() + Validate()

> > «use» «aapRequiredPort»

OperationCycle is changed.

*Generated:* No

*Meta-model interface type:*

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:* Architecture

been finished, to notify about the outcome.

been finished, to notify about the outcome.

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

«aapPortInterface,aap... GenericUDSService + HandleMessage() + Offer() + StopOffer()

> «use» «aapRequiredPort»

«aapPortInterface,aap... GenericRoutine

«use» «aapRequiredPort»

+ Offer() + RequestResults() + Start() + Stop() + StopOffer()

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

*Name:* SecurityAccess *Technology:* Port interface

<span id="page-120-0"></span>DiagnosticSecurityLevelInterface

*Description:* This interface provides functionality for handling SecurityAccess requests.

<span id="page-120-1"></span>DiagnosticServiceValidationInterface

*Description:* This interface provides functionality for handling ServiceValidation requests.

CompareKey This method is called, when a diagnostic request has

Confirmation This method is called, when a diagnostic request has

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Validate Called for any request message.

Adaptive Application

«aapPortInterface,aap... GenericDataIdentifier

+ Offer() + Read() + StopOffer() + Write()

«aapFunctionalCluster»

**Figure 9.89: Interfaces for generic request handling**

121 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «aapRequiredPort»

Diagnostic Management daemon-based

«aapPortInterface,aapAPI» Event + GetDebouncingStatus() + GetDTCNumber() + GetEventStatus() + GetFaultDetectionCounter() + GetLatchedWIRStatus() + GetTestComplete() + SetEventStatusChangedNotifier() + SetLatchedWIRStatus()

«use» «aapRequiredPort»

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

GetSeed Called for any request message.

*Generated:* No

*Usage:* Public API

*Name:* ServiceValidation *Technology:* Port interface

*Generated:* No

«aapPortInterface,a... Monitor

«use» «aapRequiredPort»

+ ReportMonitorAction() + StopOffer()

+ Offer()

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

Architecture

*Name:* Monitor *Technology:* Port interface

*Usage:* Public API

*Name:* Event *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Name:* GenericDataIdentifier *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

DiagnosticMonitorInterface

DiagnosticEventInterface

*Description:* This interface defines functionality for diagnostic events.

debouncing options.

*Description:* This interface provides functionality to report qualified and unqualified test results and to control

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

GetDTCNumber Returns the DTC-ID related to this event instance.

GetFaultDetectionCounter Returns the current value of Fault Detection Counter of this event.

SetEventStatusChangedNotifier Register a notifier function which is called if a diagnostic event is changed.

completed (corresponds to FDC = -128 or FDC = 127).

GetEventStatus Returns the current diagnostic event status.

GetLatchedWIRStatus Returns the current warning indicator status. GetTestComplete Get the status if the event has matured to test

GetDebouncingStatus Get the current debouncing status.

<span id="page-121-0"></span>SetLatchedWIRStatus Set the warning indicator status.

*Description:* Generic interface to handle ReadDataByIdentifier and WriteDataByIdentifier requests.

122 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Read Called for a ReadDataByIdentifier request for this

Write Called for a WriteDataByIdentifier request for this

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

DiagnosticDataIdentifier.

DiagnosticDataIdentifier.

DiagnosticDataIdentifierGenericInterface

ReportMonitorAction Report the status information being relevant for error monitoring paths.

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

Architecture

*Name:* GenericUDSService *Technology:* Port interface

<span id="page-122-1"></span>DiagnosticGenericUdsInterface

DiagnosticRoutineGenericInterface

*Description:* Generic interface to handle RoutineControl requests.

HandleMessage Handles an UDS request message.

Offer Enable forwarding of request messages from

<span id="page-122-0"></span>StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with SubFunction

Start Called for RoutineControl with SubFunction

StopOffer Disable forwarding of request messages from

«aapFunctionalCluster»

**Figure 9.90: Generated interfaces for request handling**

123 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «aapRequiredPort»

«aapPortInterface,aapAPI» DataIdentifier

Adaptive Application

+ Offer() + Read() + StopOffer() + Write()

Diagnostic Management daemon-based

«aapPortInterface,aapAPI» Routine

> «use» «aapRequiredPort»

+ Offer() + RequestResults() + Start() + Stop() + StopOffer()

Identifier. Stop Called for RoutineControl with SubFunction Stop

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

+ Offer() + Read() + StopOffer()

RoutineIdentifier.

RequestResults request for this Diagnostic

Start request for this DiagnosticRoutine

«aapPortInterface,aapAPI» DataElement

> «use» «aapRequiredPort»

request for this DiagnosticRoutineIdentifier.

*Description:* Generic interface to handle UDS messages.

*Generated:* No

*Usage:* Public API

*Name:* GenericRoutine *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

Architecture

*Name:* DataIdentifier *Technology:* Port interface

*Usage:* Public API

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

requests.

<span id="page-123-1"></span>DiagnosticDataIdentifierInterface

<span id="page-123-0"></span>DiagnosticDataElementInterface

*Description:* Generated interface to handle read requests for DataElements.

<span id="page-123-2"></span>DiagnosticRoutineInterface

*Description:* Generated interface to handle RoutineControl requests.

*Description:* Generated interface to handle ReadDataByIdentifier and WriteDataByIdentifier

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with SubFunction

Start Called for RoutineControl with SubFunction

StopOffer Disable forwarding of request messages from

124 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Identifier. Stop Called for RoutineControl with SubFunction Stop

Read Called for reading a DataElement.

Read Called for a ReadDataByIdentifier request for this

Write Called for a WriteDataByIdentifier request for this

[Diagnostic Management](#page-116-1).

Diagnostic Management.

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

RoutineIdentifier.

RequestResults request for this Diagnostic

Start request for this DiagnosticRoutine

request for this DiagnosticRoutineIdentifier.

DiagnosticDataIdentifier.

DiagnosticDataIdentifier.

*Generated:* Yes

*Meta-model interface type:*

*Operations:*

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

<span id="page-124-1"></span>**Figure 9.91: Interfaces for Upload and Download**

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

UploadData Called for TransferData following a previous

DownloadData Called for TransferData following a previous

Offer Enable forwarding of request messages from

RequestDownload Called for RequestDownload. 5

125 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

RequestUpload Called for RequestUpload.

RequestUploadExit Called for RequestTransferExit.

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

RequestUpload.

RequestDownload.

[Diagnostic Management](#page-116-1).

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

<span id="page-124-0"></span>DiagnosticDownloadInterface

«aapProvidedPort»

Architecture

4 RequestDownloadExit Called for RequestTransferExit.

> «aapPortInterface,aapAPI» CommunicationControl + CommCtrlRequest() + Offer() + StopOffer()

> > «use» «aapRequiredPort»

daemon-based

*Description:* This interface provides functionality for CommunicationControl.

DiagnosticEcuResetInterface

*Description:* This interface provides functionality for EcuReset requests.

DiagnosticComControl

daemon-based

«aapFunctionalCluster» Diagnostic Management

<span id="page-125-0"></span>**Figure 9.92: Interfaces for State Management**

«aapFunctionalCluster» State Management

**9.8.1.1.4 Interfaces for State Management**

*Name:* CommunicationControl

*Technology:* Port interface

*Usage:* Public API

*Name:* EcuResetRequest *Technology:* Port interface

*Generated:* Yes

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:* StopOffer Disable forwarding of request messages from

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

> «use» «aapRequiredPort»

CommCtrlRequest Called for CommunicationControl (0x28) with any

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

Offer Enable forwarding of request messages from

<span id="page-125-1"></span>StopOffer Disable forwarding of request messages from

*Operations: EnableRapidShutdown* Called for subfunction En-/DisableRapidShutdown. ExecuteReset Execute the requested reset. 5

126 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

subfunction as subfunction value is part of argument list.

[Diagnostic Management](#page-116-1).

Architecture

4

«aapFunctionalCluster» Diagnostic Management

«use» «use»

<span id="page-126-0"></span>**Figure 9.93: Interfaces for the UDS Transportlayer API (1 of 2)**

*Description:* This interface provides functionality for general Transport Protocol handling.

Initialize Initializes the handler.

UDS Transportlayer Extension

**9.8.1.1.5 Interfaces for UDS Transportlayer API**

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolHandler

daemon-based

*Name:* UdsTransportProtocolHandler

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

+ GetHandlerID() + GetPeriodicHandler() + Initialize() + NotifyReestablishment()

+ Start() + Stop() + Transmit()

Offer Enable forwarding of request messages from

RequestReset Called for any EcuReset subfunction, except

StopOffer Disable forwarding of request messages from

[Diagnostic Management](#page-116-1).

En-/DisableRapidShutdown.

[Diagnostic Management](#page-116-1).

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolMgr

+ ChannelReestablished() + HandleMessage() + HandlerStopped() + IndicateMessage() + NotifyMessageFailure() + PeriodicTransmitConfirmation() + TransmitConfirmation()

GetHandlerID Return the UdsTransportProtocolHandlerID,

GetPeriodicHandler Returns the corresponding periodic Transport Protocol handler.

NotifyReestablishment Notify the [Diagnostic Management](#page-116-1) core if the given

Start Start processing the implemented UDS Transport Protocol.

<span id="page-126-1"></span>Transmit Transmit a UDS message via the underlying UDS

Stop Indicate that this instance should terminate.

127 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

construction (ctor call).

channel has been re-established.

Transport Protocol channel.

which was given to the implementation during

Architecture

has been reestablished since the last (Re)Start from the [UdsTransportProtocolHandler](#page-126-0) to which this channel

this is only a request type) from transport layer to

closed down network connections, freed resources,

[IndicateMessage\(\)](#page-127-0) has failure and will not lead to a final

called by core [Diagnostic Management](#page-116-1) at the

*Name:* UdsTransportProtocolMgr

*Description:* This interface provides functionality to manage messages and their handling.

<span id="page-127-3"></span>ChannelReestablished Notification call from the given transport channel, that it

<span id="page-127-1"></span>belongs. HandleMessage Hands over a valid received UDS message (currently

etc...)

NotifyMessageFailure Indicates, that the message indicated via

PeriodicTransmitConfirmation Confirmation of sent messages and number.

TransmitConfirmation Notification about the outcome of a transmit request

<span id="page-127-0"></span>IndicateMessage Indicates a message start.

UDS Transportlayer Extension

«aapFunctionalCluster» Diagnostic Management

«use» «use»

<span id="page-127-2"></span>**Figure 9.94: Interfaces for the UDS Transportlayer API (2 of 2)**

*Description:* Represents an UDS message exchanged between [Diagnostic Management](#page-116-1)'s generic core (Uds

5

128 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

on diagnostic request reception path or diagnostic response transmission path.

TransportProtocolMgr) and a specific implementation of UdsTransportProtocolHandler

AddMetaInfo Called by the transport plugin to add channel specific meta-info. GetPayload Get the UDS message data starting with the SID (A\_ Data as per ISO).

GetSa Get the source address of the UDS message.

daemon-based

*Name:* UdsMessage *Technology:* Native interface *Usage:* Platform extension

*Operations:*

+ AddMetaInfo() + GetPayload() + GetSa() + GetTa() + GetTaType()

«aapNativeInterface,aapPlatformExtensi... UdsMessage

session layer. HandlerStopped Notification from handler, that it has stopped now (e.g.

[HandleMessage\(\)](#page-127-1) call.

handler via [Transmit\(\)](#page-126-1)

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolPeriodicHandler

+ GetMaxPayloadLength() + GetNumberOfPeriodicMessages() + PeriodicTransmit()

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

Architecture

single periodic transmission on the channel.

connection specific number of periodic messages.

4

*Description:* This interface provides functionality for Transport Protocol handling of periodic messages.

«aapFunctionalCluster» Diagnostic Management

<span id="page-128-0"></span>**Figure 9.95: Interfaces for the DoIP API (1 of 2)**

DiagnosticDoIPGroupIdentificationInterface

*Description:* This interface provides functionality to get the GID state of the DoIP protocol.

DoIP Extension

*Name:* UdsTransportProtocolPeriodicHandler

*Technology:* Native interface *Usage:* Platform extension

**9.8.1.1.6 Interfaces for DoIP API**

daemon-based

*Name:* DoIPGroupIdentification

*Technology:* Port interface

*Usage:* Platform extension

*Generated:* No

*Meta-model interface type:*

*Operations:*

+ GetGidStatus() + Offer() + StopOffer()

«aapPortInterface,aapPlatformExtension» DoIPGroupIdentification

> «use» «aapRequiredPort»

*Operations:*

<span id="page-128-1"></span>GetTa Get the target address of the UDS message. GetTaType Get the target address type (phys/func) of the UDS message.

GetMaxPayloadLength Reports the maximum payload length supported for a

GetNumberOfPeriodicMessages Reports the Transport Protocol implementation and

PeriodicTransmit Sends all the messages in the list in the given order.

«aapPortInterface,aapPlatformExtension» DoIPActivationLine

> «use» «aapRequiredPort»

+ GetActivationLineState() + GetNetworkInterfaceId()

+ UpdateActivationLineState()

GetGidStatus Called to get the current GID state for the DoIP protocol.

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

Offer Enable forwarding of request messages from

StopOffer Disables forwarding of request messages from

129 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ Offer() + StopOffer() Architecture

*Name:* DoIPActivationLine *Technology:* Port interface

*Usage:* Platform extension

daemon-based

*Name:* DoIPPowerMode *Technology:* Port interface

*Usage:* Platform extension

*Generated:* No

*Meta-model interface type:*

*Operations:*

+ Offer() + StopOffer()

<span id="page-129-0"></span>DiagnosticDoIPActivationLineInterface

GetActivationLineState Get the current activation line state.

UpdateActivationLineState Update current activation line state.

DoIP Extension

«aapFunctionalCluster» Diagnostic Management

<span id="page-129-1"></span>**Figure 9.96: Interfaces for the DoIP API (2 of 2)**

GetDoIPPowerMode Called to get the current Power Mode for the DoIP protocol. Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

130 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

GetNetworkInterfaceId Get the network interface Id for which this instance is responsible.

[Diagnostic Management](#page-116-1).

[Diagnostic Management](#page-116-1).

«aapPortInterface,aapPlatformExtension» DoIPTriggerVehicleAnnouncement + GetDoIPTriggerVehicleAnnouncement() + TriggerVehicleAnnouncement()

> «use» «aapProvidedPort»

Offer Enable provision of the activation line state to

StopOffer Disable provision of the activation line state to

*Description:* This interface provides functionality to control the DoIP activation line.

«aapPortInterface,aapPlatformExtension» DoIPPowerMode

> «use» «aapRequiredPort»

DiagnosticDoIPPowerModeInterface

*Description:* This interface provides functionality to control the power mode via DoIP.

+ GetDoIPPowerMode()

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

*Name:* DoIPTriggerVehicleAnnouncement

<span id="page-130-0"></span>DiagnosticDoIPTriggerVehicleAnnouncementInterface

*Operations:* GetDoIPTriggerVehicleAnnouncement Get the [DoIPTriggerVehicleAnnouncement](#page-130-0) interface.

[Diagnostic Management](#page-116-1) does not provide any interfaces to other Functional Clus-

«aapFunctionalCluster»

«use» «use» «use»

**Figure 9.97: Interfaces required by Diagnostic Management**

131 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

TriggerVehicleAnnouncement Send out vehicle announcements on the given network interface Id.

> «aapAPI,aapNativeInterf... Logger

«aapInternal,aapNativeInterface» PolicyDecisionPoint

«aapFunctionalCluster» Identity and Access Management

+ CheckAccess()

«aapFunctionalClust... Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

*Description:* This interface provides functionality to trigger a vehicle announcement via DoIP.

*Technology:* Port interface

*Usage:* Platform extension

**9.8.1.2 Provided interfaces**

**9.8.1.3 Required interfaces**

«aapAPI,aapPortInterface» FileStorage

«aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

Diagnostic Management daemon-based

«aapFunctionalCluster» Persistency

*Generated:* No

*Meta-model interface type:*

ters.

Architecture

«aapPortInterface,aapAPI» CommunicationControl + CommCtrlRequest() + Offer() + StopOffer()

> «use» «aapRequiredPort»

daemon-based

*Interface Purpose*

[Diagnostic Management:](#page-116-1)[:Communication](#page-125-0)

[Diagnostic Management:](#page-116-1)[:DoIPGroup](#page-128-0)

[Diagnostic Management:](#page-116-1)[:DoIPTriggerVehicle](#page-130-0)

[Control](#page-125-0)

[Identification](#page-128-0)

[Announcement](#page-130-0)

daemon-based

«aapFunctionalCluster» Diagnostic Management

**Figure 9.98: Interfaces required by Diagnostic Management from State Management**

«aapFunctionalClust... Diagnostic Management daemon-based

> «aapInternal» TCP/IP Stack

«use»

Operating System

**Figure 9.99: Interfaces required by Diagnostic Management from external components**

CommunicationControl.

DataByIdentifier requests.

[Diagnostic Management:](#page-116-1)[:DataIdentifier](#page-123-1) This interface is used to handle ReadDataByIdentifier and Write

[Diagnostic Management:](#page-116-1)[:DoIPActivationLine](#page-129-0) This interface is used to control a DoIP Transport Layer implementation.

[Diagnostic Management:](#page-116-1)[:DoIPPowerMode](#page-129-1) This interface is used to control a DoIP Transport Layer implementation.

[Diagnostic Management:](#page-116-1)[:GenericDataIdentifier](#page-121-0) This interface is used to handle ReadDataByIdentifier and Write

5

132 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Diagnostic Management:](#page-116-1)[:GenericRoutine](#page-122-0) This interface is used to handle RoutineControl requests.

[Diagnostic Management:](#page-116-1)[:Routine](#page-123-2) This interface is used to handle RoutineControl requests. [Diagnostic Management:](#page-116-1)[:SecurityAccess](#page-120-0) This interface is used to handle SecurityAccess requests.

DataByIdentifier requests.

[Diagnostic Management:](#page-116-1)[:DataElement](#page-123-0) This interface is used to handle read DataElement requests.

This interface should be used to realize UDS Service 0x28 -

This interface is used to control a DoIP Transport Layer implementation.

This interface is used to control a DoIP Transport Layer implementation.

TCP/IP Stack This interface is used for DoIP Transport Protocols.

[Diagnostic Management:](#page-116-1)[:DownloadService](#page-124-0) This interface is used to handle download requests. [Diagnostic Management:](#page-116-1)[:EcuResetRequest](#page-125-1) This interface is used to handle reset requests.

[Diagnostic Management:](#page-116-1)[:GenericUDSService](#page-122-1) This interface is used to handle UDS requests.

«aapFunctionalCluster» State Management

> «aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

> > «use» «aapRequiredPort»

Architecture

This interface is used to access an UDS Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

[Diagnostic Management](#page-116-1) shall use this interface to check access from

4

[Diagnostic Management:](#page-116-1)[:UdsMessage](#page-127-2) This interface is used to access an UDS Transport Layer implementation.

[Management](#page-116-1) daemon process(es).

configuration information from the Manifests.

Diagnostic Clients. [Log and Trace:](#page-41-1)[:Logger](#page-42-0) [Diagnostic Management](#page-116-1) shall use this interface to log standardized messages.

[Platform Health Management:](#page-100-2)[:SupervisedEntity](#page-101-0) This interface is used to supervise the [Diagnostic Management](#page-116-1) daemon process(es).

**Table 9.28: Interfaces required by Diagnostic Management**

133 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Registry:](#page-113-1)[:ManifestAccessor](#page-114-0) [Diagnostic Management](#page-116-1) shall use this interface to read its

[State Management:](#page-35-1)[:DiagnosticReset](#page-37-1) This interface is used to handle diagnostic reset requests.

[Diagnostic Management:](#page-116-1)[:ServiceValidation](#page-120-1) This interface is used to handle ServiceValidation requests.

[Diagnostic Management:](#page-116-1)[:UploadService](#page-124-1) This interface is used to handle upload requests.

[Persistency:](#page-62-1)[:FileStorageOperations](#page-63-3) This interface is used to read and write data to files. [Persistency:](#page-62-1)[:KeyValueStorageOperations](#page-65-1) This interface should be used to persist key-value data. [Persistency:](#page-62-1)[:PersistencyHandlingOperations](#page-66-3) This interface is used for general persistency handling. [Persistency:](#page-62-1)[:FileStorage](#page-63-0) This interface is used to read and write data to files. [Persistency:](#page-62-1)[:KeyValueStorage](#page-65-0) This interface should be used to persist key-value data. [Persistency:](#page-62-1)[:ReadAccessor](#page-64-1) This interface is used to read and write data to files. [Persistency:](#page-62-1)[:ReadWriteAccessor](#page-64-2) This interface is used to read and write data to files.

[Execution Management:](#page-29-2)[:ExecutionClient](#page-30-2) This interface is used to report the status of the [Diagnostic](#page-116-1)

*Interface Purpose*

[Diagnostic Management:](#page-116-1)[:UdsTransportProtocol](#page-126-0)

[Diagnostic Management:](#page-116-1)[:UdsTransportProtocol](#page-127-3)

[Diagnostic Management:](#page-116-1)[:UdsTransportProtocol](#page-128-1)

[Identity and Access Management:](#page-93-1)[:Policy](#page-94-0)

[Handler](#page-126-0)

[PeriodicHandler](#page-128-1)

[DecisionPoint](#page-94-0)

[Mgr](#page-127-3)

Architecture

A brief description how the actor triggers

A brief description how the actor participates the use case.

A brief description of the reason for

A brief description of the condition for

A brief description of the scenario.

including the use case.

extending this use case.

This chapter provides an overview of the use cases of the AUTOSAR Adaptive Platform. The use cases are defined on the level of the Functional Clusters in the AUTOSAR Adaptive Platform. The chapter structure corresponds to the Building Block

The use cases in this chapter are specified in a solution-neutral way. As a consequence, include and extend relationships are used sparingly to avoid "programming" with use cases. Please refer to the individual scenarios in chapter [11](#page-146-0) that provide a detailed insight how the use cases could be implemented and how they refer to each

The use cases are described using tables that are based on the template shown in

*Supporting:* If yes, this use case is defined just for factoring out common behavior by

*Base use case:* The name of the use case that this use cases specializes. This row is optional.

*Preconditions:* A list of preconditions that need to be fulfilled before the use case can be

*Postconditions:* A list of postconditions that need to be fulfilled after the use case has been

**Table 10.1: Template for Use Cases**

134 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Invariants:* A list of invariants that need to be fulfilled before the use case can be

means of include or extend relationships only. The use case is not triggered directly by an actor and usually does not have own scenarios. This row is

executed, while the use case is executed, and after the use case has been

the use case.

Table [10.1.](#page-133-1) Some rows are optional and will be left out if empty.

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

<span id="page-133-1"></span>*Name:* The name of this use case

*Description:* A brief description of this use case.

optional.

is optional.

<span id="page-133-0"></span>**10 Use-Case View**

View in Section [9.](#page-28-0)

other.

*Triggering Actors:*

*Participating Actors:*

*Included use cases:*

*Extending use*

*cases:*

Architecture

Adaptive Platform

«aapFunctionalCluster» State Management

«aapFunctionalCluster» Platform Health Management

daemon-based

«aapTriggers»

Operating System The [Operating System](#page-20-4) triggers this

use case by starting [Execution](#page-29-2) [Management](#page-29-2) as the first process of the AUTOSAR Adaptive Platform. The [Operating System](#page-20-4) also participates in this use case by starting processes.

This use case is included to perform the transition to the Machine Function Group State named Startup.

**Figure 10.1: Use cases for Execution Management**

*Description:* This use case describes the start of the AUTOSAR Adaptive Platform.

*Preconditions:* • The base software, for example a operating system or a hypervisor, is

particular the processes of base software.

5

135 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Invariants:* • The configuration of the base software remains unchanged, in

*Postconditions:* • The standardized Machine Function Group State named Startup has been entered.

[Change Function Group](#page-135-1)

initialized and running.

«aapParticipates»

«aapTriggers»

daemon-based

Execution Management

«aapUseCase» Start Adaptive Platform

«aapUseCase» Change Function Group State

«include»

«aapUseCase» Shutdown Adaptive Platform

«include»

<span id="page-134-0"></span>**10.1 Runtime**

<span id="page-134-1"></span>**10.1.1 Execution Management**

Operating System (from Actors)

<span id="page-134-2"></span>**10.1.1.1 Start Adaptive Platform**

*Triggering Actors:*

*Included use cases:*

*Name:* Start Adaptive Platform

[State](#page-135-1)

Adaptive Application (from Actors)

«aapTriggers»

«aapTriggers»

«aapParticipates»

«aapParticipates»

Architecture

This scenario shows the startup of the Adaptive Platform with an supervision of Adaptive Applications. It therefore includes the startup of [Platform](#page-100-2) [Health Management](#page-100-2) that performs supervision and the startup of an Adaptive Application that is supervised as part of the Startup Machine Function Group State. Additional Functional Clusters and Application processes may need to be started in addition depending on the Adaptive Platform implementation and

project-specific needs.

case by requesting the standardized Machine Function Group State

this use case by starting and stopping

This use case is included to perform the transition to the Machine Function Group State named Shutdown.

This scenario shows the regular shutdown of the Adaptive Platform. It includes the shutdown of [Platform Health](#page-100-2)

[Management](#page-100-2) that performs supervision of

named Shutdown.

4

**Table 10.2: Use-Case Start Adaptive Platform**

*Description:* This use case describes the shutdown of the AUTOSAR Adaptive Platform.

State Management [State Management](#page-35-1) triggers this use

Operating System The [Operating System](#page-20-4) participates in

processes.

applications.

*Scenarios:* [Start Platform with](#page-146-3)

<span id="page-135-0"></span>**10.1.1.2 Shutdown Adaptive Platform**

*Name:* Shutdown Adaptive Platform

[State](#page-135-1)

*Scenarios:* [Shutdown Platform with](#page-148-0)

<span id="page-135-1"></span>**10.1.1.3 Change Function Group State**

[Supervision of](#page-148-0) [Applications](#page-148-0)

[Change Function Group](#page-135-1)

*Postconditions:* • The AUTOSAR Adaptive Platform has been shutdown.

**Table 10.3: Use-Case Shutdown Adaptive Platform**

136 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Triggering Actors:*

*Participating Actors:*

*Included use cases:*

*Preconditions:* None *Invariants:* None

[Supervision of](#page-146-3) [Applications](#page-146-3)

Architecture

case by requesting a Function Group State from [Execution Management](#page-29-2).

participates in this use case by reporting its execution state to [Execution](#page-29-2)

participates in this use case by using

coordination with supervision checkpoints.

information from [Execution](#page-29-2) [Management](#page-29-2) about processes to be newly started or terminated for

a Function Group State.

«aapFunctionalClust... Execution Management

«aapFunctionalClust... Platform Health Management daemon-based

daemon-based

this use case by starting / stopping processes as requested by [Execution](#page-29-2)

*Name:* Change Function Group State

*Triggering Actors:*

*Participating Actors:*

*Preconditions:* None

<span id="page-136-0"></span>**10.1.2 State Management**

Adaptive Application

*Description:* This use case describes the change of a Function Group State. The use

See Sections [13.2](#page-163-0) and [13.3](#page-163-1) for details.

*Invariants:* • The configuration of the base software remains unchanged, in

*Postconditions:* • The requested Function Group State has been entered

State Management

«aapUseCase» Change System State

«aapTriggers» «aapParticipates»

«aapUseCase» Recover from Supervision Failure

**Figure 10.2: Use cases for State Management**

137 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«include»

successfully.

particular the processes of base software.

*Scenarios:* [Change Function Group State](#page-149-0) This scenario shows the regular change of

**Table 10.4: Use-Case Change Function Group State**

Adaptive Platform

«aapTriggers»

case is applicable to both, Function Group States defined by an application as well as predefined Function Group States of the AUTOSAR Adaptive Platform (i.e., Machine Function Group State).

State Management [State Management](#page-35-1) triggers this use

Operating System The Operating System participates in

Adaptive Application The [Adaptive Application](#page-19-5)

Platform Health Management Platform Health Management

[Management](#page-29-2).

[Management](#page-29-2).

Architecture

this use case by changing the value of the

TriggerInOut\_{StateGroup} service

this use case by requesting a start or termination of processes from the

reaction by [State Management](#page-35-1) after a change to a TriggerIn\_{StateGroup} or TriggerInOut\_{StateGroup}

to a TriggerIn\_{StateGroup} or TriggerInOut\_{StateGroup} service interface does not lead to a state change reaction by [State Management](#page-35-1).

TriggerIn\_{StateGroup} or

<span id="page-137-0"></span>**10.1.2.1 Change System State**

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

*Triggering Actors:*

*Included use cases:*

*Invariants:* None

**10.1.2.2 Perform Recovery**

*Name:* Recover from Supervision Failure

*Name:* Change System State

*Description:* This use case describes the change the state of the system (i.e., the configuration and extent of the running Processes).

*Preconditions:* • The system is not in Machine State Shutdown.

*Postconditions:* • The system state (i.e. the configuration and extent of running Processes) has changed.

**Table 10.5: Use-Case Change System State**

*Description:* This use case describes the recovery from a supervision failure reported by

5

138 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Platform Health Management [Platform Health Management](#page-100-2)

[Change System State](#page-137-0) This use case is included to perform

triggers this use case.

new system state.

recovery by requesting a transition to a

[Platform Health Management](#page-100-2).

Adaptive Application The [Adaptive Application](#page-19-5) triggers

interface.

Execution Management [Execution Management](#page-29-2) participates in

[Accept Trigger Input](#page-151-1) This scenario shows a state change

field Trigger in a

Operating System.

service interface.

[Reject Trigger Input](#page-151-2) This scenario demonstrates how a change

Architecture

recovery from a supervision failure by switching to a new system state.

> «aapFunctionalCluster» Cryptography

daemon-based

«aapParticipates»

4

*Scenarios:* [Successful Recovery](#page-152-0) Default scenario that shows a successful

**Table 10.6: Use-Case Recover from Supervision Failure**

The use cases for [Persistency](#page-62-1) are organized into three categories. Section [10.2.1.1](#page-138-2) lists the use cases for reading persistent data. Section [10.2.1.2](#page-141-0) lists the use cases for storing persistent data. Section [10.2.1.3](#page-143-0) lists the use cases related to monitoring of

Persistency

«extend»

**Figure 10.3: Use cases for Reading Persistent Data**

139 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapUseCase» Read Persistent Data

«aapUseCase» Detect and Correct Data Errors

«extend»

Adaptive Platform

«aapUseCase» Read Persistent Data with Unique ID

«aapUseCase» Read Persistent Data from File

«aapUseCase» Decrypt Persistent Data

[RecoveryAction](#page-102-0) interface of [Platform Health Management](#page-100-2).

*Preconditions:* • [State Management](#page-35-1) needs to be registered with the

*Postconditions:* No postconditions defined at the moment.

*Invariants:* None

<span id="page-138-0"></span>**10.2 Storage**

<span id="page-138-1"></span>**10.2.1 Persistency**

persistent storage.

Adaptive Application (from Actors)

Operating System (from Actors)

<span id="page-138-2"></span>**10.2.1.1 Reading Persistent Data**

«aapParticipates»

**10.2.1.1.1 Read Persistent Data from File**

«aapTriggers»

Architecture

this use case by providing access to the

[Detect and Correct Data Errors](#page-140-0) extends this use case if redundancy is configured in the Manifest (see

PersistencyRedundancyHandling).

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

ToCryptoKeySlotMapping).

from a file successfully.

This scenario shows how data is read

this use case by providing access to the

[Detect and Correct Data Errors](#page-140-0) extends this use case if redundancy is configured in the Manifest (see

PersistencyRedundancyHandling).

*Name:* Read Persistent Data from File

*Base use case:* Read Persistent Data

[Errors](#page-140-0)

*Preconditions:* • The requested file exists.

[Successfully](#page-153-2)

**10.2.1.1.2 Read Persistent Data with Unique ID**

*Name:* Read Persistent Data With Unique ID

[Detect and Correct Data](#page-140-0)

(key).

*Base use case:* Read Persistent Data

[Errors](#page-140-0)

*Scenarios:* [Read Data from File](#page-153-2)

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*cases:*

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*cases:*

*Description:* This use case describes reading persistent data from a file.

[Detect and Correct Data](#page-140-0)

Adaptive Application The [Adaptive Application](#page-19-5) triggers

Operating System The [Operating System](#page-20-4) participates in

[Decrypt Persistent Data](#page-140-1) [Decrypt Persistent Data](#page-140-1) extends

**Table 10.7: Use-Case Read Persistent Data from File**

*Description:* This use case describes reading persistent data associated with a unique ID

5

140 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application The [Adaptive Application](#page-19-5) triggers

Operating System The Operating System participates in

this use case.

underlying storage.

this use case.

underlying storage.

Architecture

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

This scenario shows how data is read for

ToCryptoKeySlotMapping).

a unique ID successfully.

case by decrypting data.

4

**Table 10.8: Use-Case Read Persistent Data With Unique ID**

**Table 10.9: Use-Case Decrypt Persistent Data**

*Description:* This use case describes detection of errors in persistent data and their

**Table 10.10: Use-Case Detect and Correct Data Errors**

141 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Preconditions:* • The requested unique ID (key) exists.

*Description:* This use case describes decryption of persistent data.

*Scenarios:* [Read Data with Unique ID](#page-154-0) [Successfully](#page-154-0)

<span id="page-140-1"></span>**10.2.1.1.3 Decrypt Persistent Data**

*Name:* Decrypt Persistent Data

<span id="page-140-0"></span>**10.2.1.1.4 Detect and Correct Data Errors**

*Name:* Detect and Correct Data Errors

correction.

*Invariants:* None *Postconditions:* None

*Supporting:* Yes

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Supporting:* Yes *Preconditions:* None *Invariants:* None *Postconditions:* None

*Participating Actors:*

[Decrypt Persistent Data](#page-140-1) [Decrypt Persistent Data](#page-140-1) extends

Cryptography [Cryptography](#page-69-2) participates in this use

Architecture

«aapFunctionalCluster» Cryptography

daemon-based

this use case by providing access to the

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

ToCryptoKeySlotMapping).

This scenario shows how data is successfully stored to a file.

Adaptive Platform

«aapUseCase» Store Persistent Data with Unique ID

«aapUseCase» Store Persistent Data in File

«aapParticipates»

Adaptive Application The [Adaptive Application](#page-19-5) triggers

Operating System The [Operating System](#page-20-4) participates in

[Encrypt Persistent Data](#page-142-0) [Encrypt Persistent Data](#page-142-0) extends

**Table 10.11: Use-Case Store Persistent Data in File**

142 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

this use case.

underlying storage.

Persistency

**Figure 10.4: Use cases for Storing Persistent Data**

«aapUseCase» Encrypt Persistent Data

*Description:* This use case describes storing persistent data to a file.

«extend»

«aapUseCase» Store Persistent Data

<span id="page-141-0"></span>**10.2.1.2 Storing Persistent Data**

«aapParticipates»

**10.2.1.2.1 Store Persistent Data in File**

*Name:* Store Persistent Data in File

*Base use case:* Store Persistent Data

*Preconditions:* • The requested file exists.

[Successfully](#page-154-1)

*Scenarios:* [Store Data to File](#page-154-1)

«aapTriggers»

Adaptive Application (from Actors)

Operating System (from Actors)

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*cases:*

Architecture

this use case by providing access to the

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

ToCryptoKeySlotMapping).

This scenario shows how data is

successfully stored with a unique ID (key).

scenario by encrypting persistent data.

**10.2.1.2.2 Store Persistent Data with Unique ID**

*Name:* Store Persistent Data with Unique ID

*Preconditions:* • The requested unique ID (key) exists.

[ID Sucessfully](#page-155-0)

*Description:* This use case describes the encryption of persistent data.

*Scenarios:* [Store Data with Unique](#page-155-0)

<span id="page-142-0"></span>**10.2.1.2.3 Encrypt Persistent Data**

*Name:* Encrypt Persistent Data

(key).

*Base use case:* Store Persistent Data

*Triggering Actors:*

*PArticipating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*Supporting:* Yes

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Participating Actors:*

*cases:*

*Description:* This use case describes storing persistent data associated with a unique ID

**Table 10.12: Use-Case Store Persistent Data with Unique ID**

**Table 10.13: Use-Case Encrypt Persistent Data**

143 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application The [Adaptive Application](#page-19-5) triggers

Operating System The [Operating System](#page-20-4) participates in

[Encrypt Persistent Data](#page-142-0) [Encrypt Persistent Data](#page-142-0) extends

Cryptography The [Cryptography](#page-69-2) participates in this

this use case.

underlying storage.

Architecture

Adaptive Platform Persistency

«aapUseCase» Get Storage Size

<span id="page-143-0"></span>**10.2.1.3 Monitoring**

**10.2.1.3.1 Get Storage Size**

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Name:* Get Storage Size

Adaptive Application (from Actors)

Operating System (from Actors)

by persistent data.

«aapParticipates»

**Figure 10.5: Use cases for Monitoring**

*Description:* This use case describes determining the size of the storage space occupied

Adaptive Application The [Adaptive Application](#page-19-5) triggers

Operating System The [Operating System](#page-20-4) participates in

[Get FileStorage Size](#page-156-0) This scenario shows how to obtain

[Get KeyValueStorage Size](#page-157-2) This scenario shows how to obtain

**Table 10.14: Use-Case Get Storage Size**

144 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

this use case.

of a [FileStorage.](#page-63-0)

of a [KeyValueStorage.](#page-65-0)

from underlying storage.

this use case by providing information

information about occupied storage space

information about occupied storage space

«aapTriggers»

Architecture

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

this use case by applying the firewall rules associated with the target firewall state to its TCP/IP stack or, for example, a

This scenario shows the successful switch

daemon-based

<span id="page-144-0"></span>**10.3 Security**

<span id="page-144-1"></span>**10.3.1 Firewall**

Adaptive Application (from Actors)

«aapParticipates»

«aapTriggers»

*Description:* This use case describes switching the firewall state.

«aapTriggers»

Operating System (from Actors)

**10.3.1.1 Switch Firewall State**

*Triggering Actors:*

*Participating Actors:*

*Preconditions:* None *Invariants:* None

*Name:* Switch Firewall State

*Scenarios:* [Switch Firewall State](#page-157-3)

**10.3.1.2 Report Security Event**

[Successfully](#page-157-3)

Firewall

«aapUseCase» Switch Firewall State

«aapUseCase» Report Security Event

**Figure 10.6: Use cases for Firewall**

*Postconditions:* • The active firewall state has changed to the requested target state.

**Table 10.15: Use-Case Switch Firewall State**

145 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

firewall implementation.

Adaptive Platform

«aapParticipates»

Adaptive Application The [Adaptive Application](#page-19-5) triggers

Operating System The [Operating System](#page-20-4) participates in

• The configured firewall rules have been applied to the underlying

this use case.

hardware firewall.

of the firewall state.

Architecture

use case by informing the [Firewall](#page-98-1) that a message was received that matches a configured rule for blocked messages.

[Adaptive Intrusion Detection](#page-95-1) [System Manager](#page-95-1) participates in this use

case by handling the generated

This scenario shows the successful reporting of an security event.

Security Event.

*Name:* Report Security Event

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None

*Description:* This use case describes reporting a Security Event to [Adaptive](#page-95-1)

Adaptive Intrusion Detection

System Manager

*Scenarios:* [Report Security Event](#page-158-0)

[Successfully](#page-158-0)

matches a configured rule for blocked messages.

*Preconditions:* • A rule for blocked messages and a corresponding Security Event have been configured in the Manifest.

**Table 10.16: Use-Case Report Security Event**

146 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Postconditions:* • A Security Event has been generated and forwarded to the

[Intrusion Detection System Manager](#page-95-1) if a message is received that

Operating System The [Operating System](#page-20-4) triggers this

[Adaptive Intrusion Detection System Manager](#page-95-1).

Architecture

This chapter shows the original design approach of the AUTOSAR Adaptive Platform for implementing selected use cases. The presented use cases currently cover just a small part of the functionality of the AUTOSAR Adaptive Platform. More use cases will be added in future versions of this document. Please note that individual implementations of the AUTOSAR Adaptive Platform may always choose a different design internally. Thus, interaction partners, the type of messages, and their order may differ.

<span id="page-146-3"></span>**11.1.1.1.1 Scenario: Start Platform with Supervision of Applications**

147 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-146-0"></span>**11 Runtime View**

<span id="page-146-1"></span>**11.1 Runtime**

<span id="page-146-2"></span>**11.1.1 Execution Management**

**11.1.1.1 Start Adaptive Platform**

Architecture

:Adaptive Application

Initialize()

:WatchdogInterface

:Operating System

opt

opt

«aapFunctionalClust... :Execution Management

main()

main()

ReportExecutionState(kRunning): Result

exec()

main()

exec()

exec()

ref Change Function Group State (Running)

<span id="page-147-0"></span>GetInitialMachineStateTransitionResult()

is supervised as part of the Startup Machine Function Group State.

«aapFunctionalClust... :State Management

ReportExecutionState(kRunning): Result

SetState(Startup)

enable()

«aapFunctionalCluster» :Platform Health Management

AliveNotification()

AliveNotification()

performSupervision()

ReportCheckpoint()

loop Supervision Loop

Offer()

ReportExecutionState(kRunning): Result

**Figure 11.1: Scenario: Start Platform with Supervision of Applications**

Figure [11.1](#page-147-0) shows a scenario of for [Start Adaptive Platform](#page-134-2) with an supervision of Adaptive Applications. It therefore includes the startup of [Platform Health](#page-100-2) [Management](#page-100-2) that performs supervision and the startup of an Adaptive Application that

During the preceding startup of the Machine the [Operating System](#page-20-4) performs initialization steps in an implementation-specific way. These steps include starting any middleware related to the [Operating System](#page-20-4), including device-drivers and services [h](#page-20-5)andling low-level middleware. The AUTOSAR Adaptive Platform demands that the

148 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

main()

Architecture

AUTOSAR AP R22-11

«aapFunctionalCluster» :Core

[Watchdog](#page-20-5) is enabled prior to the startup of the AUTOSAR Adaptive Platform, for example, the [Watchdog](#page-20-5) could already be enabled by the Bootloader or the [Operat-](#page-20-4)

[Execution Management](#page-29-2) is started by the [Operating System](#page-20-4) as the first process of the AUTOSAR Adaptive Platform. [Execution Management](#page-29-2) then controls the startup of the AUTOSAR Adaptive Platform by activating the standardized Function Group State called Startup of the Machine Function Group State. This triggers the start of additional processes that are configured to run in the Startup state. It is mandatory that [State Management](#page-35-1) is part of the Startup state. Other processes of the AUTOSAR Adaptive Platform, for example [Platform Health Management](#page-100-2) and application processes may also be part of the Startup state (see Figure [11.1\)](#page-147-0).

[Platform Health Management](#page-100-2) is responsible to service the [Watchdog](#page-20-5). Thus, the time between enabling the [Watchdog](#page-20-5) during the start of the Machine and the start of [Platform Health Management](#page-100-2) needs to be less than the [Watchdog](#page-20-5) timeout. The

After the Startup state has been reached, [State Management](#page-35-1) takes over control

<span id="page-148-0"></span>**11.1.1.2.1 Scenario: Shutdown Platform with Supervision of Applications**

«aapFunctionalCluster» :Platform Health Management

Change Function Group State (Shutdown)

exec()

SIGTERM()

SIGTERM()

SIGTERM()

<span id="page-148-1"></span>**Figure 11.2: Scenario: Shutdown Platform with Supervision of Applications**

149 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

:Operating System

shutdownApp: Adaptive Application

shutdown() SIGTERM()

main()

[ing System](#page-20-4).

integrator needs to fulfill this constraint.

**11.1.1.2 Shutdown Adaptive Platform**

«aapFunctionalClust... :State Management

ref

to determine the desired Function Group States.

«aapFunctionalClust... :Execution Management

StopOffer()

Architecture

Figure [11.2](#page-148-1) shows a scenario for [Shutdown Adaptive Platform](#page-135-0) with a supervision of Adaptive Applications. It therefore includes the shutdown of [Platform](#page-100-2)

The shutdown is triggered by [State Management](#page-35-1) by requesting the standardized Machine Function Group State called Shutdown. In general, it is assumed that the only processes configured to run in the Shutdown state are [State Management](#page-35-1) and an application that issues a shutdown request towards the [Operating System](#page-20-4) (shutdownApp in Figure [11.2\)](#page-148-1). [Execution Management](#page-29-2) will therefore perform an orderly shutdown of the other running application and platform processes (including [Platform Health Management](#page-100-2)) before starting the application process that issues a shutdown request towards the [Operating System](#page-20-4). The [Operating System](#page-20-4) terminates the remaining processes (i.e. [State Management](#page-35-1), [Execution Man](#page-29-2)[agement](#page-29-2)) of the AUTOSAR Adaptive Platform and shuts down the Machine in an

150 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Health Management](#page-100-2) that performs supervision.

implementation-specific way.

**11.1.1.3 Change Function Group State**

<span id="page-149-0"></span>**11.1.1.3.1 Scenario: Change Function Group State**

Architecture

:Operating System «aapFunctionalCluster»

Deinitialize()

«aapFuncti... :Core

old: Adaptive Application 0..\*

startStateTransition(old, new)

processTerminating(process)

new: Adaptive Application 0..\*

processStarted(process, timestamp)

Initialize()

ReportCheckpoint()

«aapFunctionalClust... :State Management

Manifest.

SetState(FunctionGroupState)

«aapFunctionalClust... :Execution Management

loop Terminate obsolete Processes

determineObsoleteProcesses()

SIGTERM()

determineProcessesToStart()

exec()

that have a different StateDependentStartupConfig.

ReportExecutionState(kRunning)

main()

<span id="page-150-0"></span>**Figure 11.3: Scenario: Regular change of a Function Group State**

Figure [11.3](#page-150-0) shows a scenario for changing a Function Group State. The scenario is triggered by [State Management](#page-35-1). [Execution Management](#page-29-2) will terminate all processes that are not part of the requested target Function Group State or

Just before terminating a process (with a SIGTERM signal), [Execution Manage](#page-29-2)[ment](#page-29-2) notifies [Platform Health Management](#page-100-2) that will stop all supervisions of the process. Consequently, [State Management](#page-35-1) will not receive any information about failed supervisions during the shutdown of the process. The shutdown is monitored by [Execution Management](#page-29-2) by means of StartupConfig.timeout configured in the

Afterwards, [Execution Management](#page-29-2) starts the processes of the target Function Group State in the order imposed by their StateDependentStartupConfig. When a processes reports its execution state as kRunning, [Execution Manage](#page-29-2)[ment](#page-29-2) notifies [Platform Health Management](#page-100-2) to start Alive Supervision for

151 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

loop Start Processes

Architecture

stopSupervision()

startAliveSupervision()

AUTOSAR AP R22-11

:Platform Health Management

«aapFunctionalClust... :Execution Management

that process. Other kinds of supervisions (Deadline Supervision, and Logical

«aapFunctionalClust... :State Management

SetState(desiredState)

handleNewFGState()

determineDesiredFGSate(): desiredState

Supervision) are started when the first checkpoint is reported for them.

<span id="page-151-3"></span>TriggerOut\_{StateGroup}::notify(value)

Group States from [Execution Management](#page-29-2) by calling [SetState\(\)](#page-32-4).

**Figure 11.4: Scenario: Accept Trigger Input**

Figure [11.4](#page-151-3) shows the default scenario for changing the system state. An [Adaptive](#page-19-5) [Application](#page-19-5) changes a field in the TriggerIn\_{StateGroup} service interface. Alternatively, the TriggerInOut\_{StateGroup} may be used (not shown). Based on the new input data, [State Management](#page-35-1) determines a new desired system state, that is a set of desired Function Group States, and requests these Function

After the new system state has been reached, [State Management](#page-35-1) updates the fields in the TriggerOut\_{StateGroup} (and TriggerInOut\_{StateGroup},

152 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

TriggerIn\_{StateGroup}::Set(value)

<span id="page-151-0"></span>**11.1.2 State Management**

**11.1.2.1 Change System State**

not shown) interfaces accordingly.

<span id="page-151-2"></span>**11.1.2.1.2 Scenario: Reject Trigger Input**

<span id="page-151-1"></span>**11.1.2.1.1 Scenario: Accept Trigger Input**

app: Adaptive Application

Architecture

{desiredState = currentState}

«aapFunctionalCluster» :Execution Management

Change System State

determineDesiredFGState(): desiredState

determineDesiredFGState(): desiredState

app: Adaptive Application

TriggerIn\_{StateGroup}::Set(value)

Therefore, no further action is taken by [State Management](#page-35-1).

**11.1.2.2 Recover from Supervision Failure**

<span id="page-152-0"></span>**11.1.2.2.1 Scenario: Successful Recovery**

«aapFunctionalCluster» :Platform Health Management

supervisionFailed()

State transitions from [Execution Management](#page-29-2).

«aapFunctionalClust... :State Management

<span id="page-152-1"></span>**Figure 11.5: Scenario: Reject Trigger Input**

Figure [11.5](#page-152-1) shows an alternate scenario. An [Adaptive Application](#page-19-5) changes a field in the TriggerIn\_{StateGroup} (alternatively TriggerInOut\_{StateGroup}) service interface. Despite the new input data, [State Man](#page-35-1)[agement](#page-35-1) determines that the current system state is still the desired system state.

> «aapFunctionalCluster» :State Management

**Figure 11.6: Scenario: Successful Recovery**

Figure [11.6](#page-152-2) shows the scenario for performing successful recovery after a supervision failure has been detected by [Platform Health Management](#page-100-2). [Platform Health](#page-100-2) [Management](#page-100-2) notifies [State Management](#page-35-1) by invoking the call-back method [Recov](#page-102-3)[eryHandler\(\).](#page-102-3) [State Management](#page-35-1) then determines a new desired state (which may be the same as the current state) and requests corresponding Function Group

153 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-152-2"></span>ref

RecoveryHandler()

handleFailedSupervision()

Offer()

Architecture

:Operating System

Initialize Cipher

ProcessBlock()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Detect and Correct Data Errors

open()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

read()

<span id="page-153-3"></span>**Figure 11.7: Scenario: Read Data from File Successfully**

Figure [11.7](#page-153-3) shows the scenario for successfully reading data from a file successfully. The [Adaptive Application](#page-19-5) needs to open a [FileStorage](#page-63-0) by calling [OpenFileStor](#page-63-2)[age\(\).](#page-63-2) Afterwards, the [Adaptive Application](#page-19-5) needs to open an individual file by calling [OpenFileReadOnly\(\)](#page-63-4) or [OpenFileReadWrite\(\)](#page-63-5) depending if the [Adaptive Ap](#page-19-5)[plication](#page-19-5) needs to write data to the file as well. Then, the [Adaptive Applica](#page-19-5)[tion](#page-19-5) can read data via the methods provided by [ReadAccessor](#page-64-1) either as binary data

If enabled in the Manifest, [Persistency](#page-62-1) will detect and try to correct data errors when reading from a file. If the file or [FileStorage](#page-63-0) is configured to use encryption, the

154 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

contents of the file will be transparently decrypted during read.

<span id="page-153-0"></span>**11.2 Storage**

<span id="page-153-1"></span>**11.2.1 Persistency**

:Adaptive Application

loop

or text data.

[not readAccessor.IsEof()]

**11.2.1.1 Read Persistent Data from File**

<span id="page-153-2"></span>**11.2.1.1.1 Scenario: Read Data from File Successfully**

readAccessor= OpenFileReadOnly(): ReadAccessor

line= ReadLine()

OpenFileStorage(): FileStorage

alt

ref

alt

ref

loop

alt

«aapFunctionalCluster» :Persistency

[Redundancy enabled in Manifest]

Architecture

AUTOSAR AP R22-11

«aapFunctionalCluster» :Cryptography

«aapFunctionalClust... :Cryptography

**11.2.1.2 Read Persistent Data with Unique ID**

:Adaptive Application

associated to a key by calling [GetValue\(\).](#page-65-4)

**11.2.1.3 Store Persistent Data to File**

cryption, data will be transparently decrypted during read.

<span id="page-154-1"></span>**11.2.1.3.1 Scenario: Store Data to File Successfully**

<span id="page-154-0"></span>**11.2.1.2.1 Scenario: Read Data with Unique ID Successfully**

ref

alt

GetValue(key)

OpenKeyValueStorage(): KeyValueStorage

alt

ref

«aapFunctionalClust... :Persistency

:Operating System

Detect and Correct Data Errors

read()

open()

[Redundancy enabled in the Manifest]

<span id="page-154-2"></span>**Figure 11.8: Scenario: Read Data with Unique ID Successfully**

Figure [11.8](#page-154-2) shows the scenario for successfully reading data by providing a unique identifier (key). The [Adaptive Application](#page-19-5) needs to open a [KeyValueStorage](#page-65-0) by calling [OpenKeyValueStorage\(\).](#page-65-3) Then, the [Adaptive Application](#page-19-5) can read data

If enabled in the Manifest, [Persistency](#page-62-1) will detect and try to correct data errors when reading data. If the individual key or [KeyValueStorage](#page-65-0) is configured to use en-

155 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Initialize Cipher

ProcessBlock()

Architecture

«aapFunctionalClust... :Cryptography

:Adaptive Application

or text data.

«aapFunctionalClust... :Persistency

alt

OpenFileWriteOnly(): ReadWriteAccessor

OpenFileStorage(): FileStorage

ref

alt

WriteText()

**11.2.1.4 Store Persistent Data with Unique ID**

<span id="page-155-0"></span>**11.2.1.4.1 Scenario: Store Data with Unique ID Successfully**

:Operating System

Initialize Cipher

ProcessBlock()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

open()

<span id="page-155-1"></span>[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

write()

**Figure 11.9: Scenario: Store Data to File Successfully**

Figure [11.9](#page-155-1) shows a scenario for storing data to a file successfully. The [Adaptive](#page-19-5) [Application](#page-19-5) needs to open a [FileStorage](#page-63-0) by calling [OpenFileStorage\(\).](#page-63-2) Afterwards, the [Adaptive Application](#page-19-5) needs to open an individual file for writing by calling [OpenFileWriteOnly\(\)](#page-63-6) or [OpenFileReadWrite\(\)](#page-63-5) depending if the [Adaptive Applica](#page-19-5)[tion](#page-19-5) needs to read data from the file as well. Then, the [Adaptive Application](#page-19-5) can store data via the methods provided by [ReadWriteAccessor](#page-64-2) either as binary data

If enabled in the Manifest, [Persistency](#page-62-1) stores redundant data to detect and correct errors when reading from a file later. If the file or [FileStorage](#page-63-0) is configured to use

156 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

encryption, data will be encrypted before it is written to the underlying storage.

Architecture

«aapFunctionalClust... :Cryptography

:Adaptive Application

lying storage.

**11.2.1.5 Get Storage Size**

<span id="page-156-0"></span>**11.2.1.5.1 Scenario: File Store**

:Adaptive Application

<span id="page-156-2"></span>GetCurrentFileStorageSize()

«aapFunctionalClust... :Persistency

alt

OpenKeyValueStorage(): KeyValueStorage

SetValue() SyncToStorage()

ref

:Operating System

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

open()

write()

<span id="page-156-1"></span>**Figure 11.10: Scenario: Store Persistent Data with a Unique ID Successfully**

Figure [11.10](#page-156-1) shows a scenario for storing data associated with a unique identifier (key) successfully. The [Adaptive Application](#page-19-5) needs to open a [KeyValueStorage](#page-65-0) by calling [OpenKeyValueStorage\(\).](#page-65-3) Then, the [Adaptive Application](#page-19-5) can store data associated to a key by calling [SetValue\(\).](#page-66-1) The data is updated in memory by calling [SetValue\(\)](#page-66-1) but not written to persistent storage. The [Adaptive Application](#page-19-5) needs

to call [SyncToStorage\(\)](#page-66-4) to write one or more such changes to persistent storage.

If enabled in the Manifest, [Persistency](#page-62-1) stores redundant data to detect and correct errors when reading from a [KeyValueStorage](#page-65-0) later. If the key or [KeyValueStorage](#page-65-0) is configured to use encryption, data will be encrypted before it is written to the under-

> «aapFunctionalClust... :Persistency

**Figure 11.11: Scenario for determining the size of a FileStorage**

157 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

:Operating System

getSize()

Initialize Cipher

ProcessBlock()

Architecture

Figure [11.11](#page-156-2) shows the scenario for monitoring the storage space of a [FileStorage.](#page-63-0) The [Adaptive Application](#page-19-5) needs to call [GetCurrentFileStorageSize\(\)](#page-63-7) to determine the

> «aapFunctionalClust... :Persistency

**Figure 11.12: Scenario for determining the size of a KeyValueStorage**

Figure [11.12](#page-157-4) shows the scenario for monitoring the storage space of a [KeyValueStor](#page-65-0)[age.](#page-65-0) The [Adaptive Application](#page-19-5) needs to call [GetCurrentKeyValueStorageSize\(\)](#page-65-5)

> «aapFunctionalCl... :Firewall

[foreach FirewallRule]

<span id="page-157-5"></span>**Figure 11.13: Scenario: Switch Firewall State Successfully**

Figure [11.13](#page-157-5) shows the scenario for successfully switching the state of the [Firewall](#page-98-1). The [Adaptive Application](#page-19-5) triggers the state switch by calling [SwitchFirewallState](#page-99-0) [\(\).](#page-99-0) The [Firewall](#page-98-1) will then apply the FirewallRules configured for the request state

158 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

applyRule()

loop

SwitchFirewallState()

:Operating System

:Operating System

getSize()

current size.

<span id="page-157-2"></span>**11.2.1.5.2 Scenario: Key Value Store**

to determine the current size.

**11.3.1.1 Switch Firewall State**

<span id="page-157-0"></span>**11.3 Security**

<span id="page-157-1"></span>**11.3.1 Firewall**

:Adaptive Application

<span id="page-157-3"></span>**11.3.1.1.1 Scenario: Switch Firewall State Successfully**

:Adaptive Application

<span id="page-157-4"></span>GetCurrentKeyValueStorageSize()

Architecture

in an implementation-specific way (e.g., using tools provided with the TCP/IP stack of

«aapFunctionalCl... :Firewall

packetBlocked()

<span id="page-158-1"></span>handlePacketBlocked()

[Manager](#page-95-1) will then handle the Security Event accordingly.

«aapFunctionalCluster» :Adaptive Intrusion Detection System Manager

ReportEvent() raiseSecurityEvent()

**Figure 11.14: Scenario: Report Security Event Successfully**

Figure [11.14](#page-158-1) shows the scenario for successfully reporting a Security Event to [Adaptive Intrusion Detection System Manager](#page-95-1). The [Operating System](#page-20-4) (or another component that implements the actual firewall) reports that a packet has been blocked by a specific rule to the [Firewall](#page-98-1). If a Security Event has been configured for that rule in the Manifest, the [Firewall](#page-98-1) will create a corresponding Security Event and report it to [Adaptive Intrusion Detection System](#page-95-1) [Manager](#page-95-1) by calling [ReportEvent\(\).](#page-96-1) [Adaptive Intrusion Detection System](#page-95-1)

159 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

the [Operating System](#page-20-4)).

**11.3.1.2 Report Security Event**

<span id="page-158-0"></span>**11.3.1.2.1 Scenario: Report Security Event Successfully**

:Operating System

Architecture

This chapter provides an overview of exemplary deployment scenarios for an AU-TOSAR Adaptive Platform. Since the AUTOSAR Adaptive Platform is highly configurable in its deployment, this section rather provides constraints on supported deploy-

> «device» Vehicle

:Backend System :Diagnostic Client

«device» gateway: Machine

«executionEnvironment» :Adaptive Runtime

«executa... OTA Client Application

«device» ecu1: ECU

«executionEnviron... :Classic Platform

«device» machine1: Machine

«executa... Update and Configuration Management

«executionEnvironment» :Adaptive Runtime

> «executa... Update and Configuration Management

**Figure 12.1: Exemplary vehicle software update scenario**

[Update and Configuration Management](#page-105-2) allows to install and update software on the AUTOSAR Adaptive Platform and AUTOSAR Classic Platform. For the AU-TOSAR Adaptive Platform, [Update and Configuration Management](#page-105-2) also allows to remove software. The software packages can be received either from a Diagnostic Client or from a specific Backend System for over-the-air updates. In a vehicle, one [Adaptive Application](#page-19-5) takes the role of a master that controls the update process in the vehicle and distributes individual software packages to the Ma-

160 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-159-0"></span>**12 Deployment View**

OTA Client

ments and a selection of relevant deployment scenarios.

<span id="page-159-1"></span>**12.1 Vehicle Software Deployment**

«manifest»

chines and ECUs within a vehicle.

Architecture

AUTOSAR AP R22-11

UCM Master

«manifest»

«manifest»

«manifest»

UCM Subordinate

«aapFunctionalClust... Platform Health Management daemon-based

«aapFunctionalClust... Cryptography daemon-based

 

-

«manifest»

Watchdog

«manifest»

<span id="page-160-0"></span>**12.2 Deployment of Software Packages on a Machine**

-

 

«manifest»

Operating System

**Figure 12.2: Exemplary deployment of Software Packages on a Machine**

[Update and Configuration Management](#page-105-2) manages the software installed on a Machine using one or more Software Packages. The configuration of the contents of a Software Package is done in the Manifest by means of a Software Cluster. Software Cluster defines the enumeration attribute category with the values APPLICATION, PLATFORM, and PLATFORM\_CORE. Some rules apply on the use of the Software Cluster category and corresponding Software Packages which

For a Machine there shall exist exactly one Software Cluster with category PLATFORM\_CORE. The corresponding Platform Core Package needs to include all required core components provided by the Platform Vendor and Machine Vendor, for example the operating system, device drivers, and the required Functional Clusters of the Adaptive Platform (see Figure [12.2\)](#page-160-1). It is assumed that at least the Functional Clusters [Execution Management](#page-29-2), [State Management](#page-35-1), and [Update and Configuration Management](#page-105-2) are part of the Platform Core Package since they are required to install any additional Software Packages. However, the concrete extend of a Platform Core Package is vendor and/or project specific. A Platform Core Package cannot be removed. The Software Cluster with category PLATFORM\_CORE needs to be self-contained and therefore shall

Optional Functional Clusters of the Adaptive Platform may be distributed as part of any number of additional Software Clusters with category PLATFORM within Platform Packages. Such Software Clusters may depend on the the

161 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

<span id="page-160-1"></span>Bootloader / Hypervisor

are outlined in the following.

not have dependencies to other Software Clusters.

Multiplicity = 1

Multiplicity = \*

Architecture

AUTOSAR AP R22-11

user platformVendor machineVendor

**Legend**

«aapFunctionalCl... State Management daemon-based

«manifest» «manifest»

«aapFunctionalCl... Execution Management daemon-based

Software Cluster with category PLATFORM\_CORE (see Figure [12.2\)](#page-160-1). Platform

Application components should be distributed as part of additional Software Clusters with category APPLICATION within Application Packages. Such Software Clusters may depend on the on Software Clusters with any kind of category (see Figure [12.2\)](#page-160-1). Application Packages may be installed and removed

The Platform Core Package and Platform Packages shall include all required Functional Cluster daemons and their respective configuration (e.g., startup configuration). This frees applications (distributed as Application Packages) from tak-

162 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Packages may be installed and removed as needed.

ing care of the configuration of the platform.

as needed.

Architecture

<span id="page-162-0"></span>**13 Cross-cutting Concepts**

<span id="page-162-1"></span>**13.1 Overview of Platform Entities**

tions in the [\[9,](#page-175-8) manifest specification].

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

The AUTOSAR Adaptive Platform defines design entities that several Functional Clusters depend on. Figure [13.1](#page-162-2) provides an overview of these entities, their logical relationships, and the Functional Clusters that depend on them. For the sake of brevity, this overview uses simplifications and abstractions over the actual specifica-

> «aapFunctionalCluster» State Management

> > 2..\*

1 +executable

«aapFunctionalCluster» Platform Health Management

<span id="page-162-2"></span>**Figure 13.1: Overview of platform entities and their logical relationships**

A Software Package is a digitally signed package that can be installed/uninstalled via [Update and Configuration Management](#page-105-2). A Software Package contains exactly one Software Cluster (see Section [13.4](#page-163-2) for details). A Software Cluster refers to a set of Executables (and other files). The corresponding executable file then holds the executable code for the Machine that the AUTOSAR Adaptive Plat-

Additionally, a Software Cluster configuration collects a set of Processes (cf. Section [13.4\)](#page-163-2) and related entities. A Process refers to an Executable and provides different Startup Configuration values, for example parameters, a scheduling

163 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

Function Group

daemon-based

Executable Process

PhmSupervision Supervision Checkpoint

Function Group State

Architecture

AUTOSAR AP R22-11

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

During runtime, [State Management](#page-35-1) requests to enter a Function Group State from [Execution Management](#page-29-2). [Execution Management](#page-29-2) then terminates and

For safety-critical systems, [Platform Health Management](#page-100-2) performs supervision of Processes according to rules (logical sequence, deadlines) defined in PhmSupervisions. A PhmSupervision refers to a number of Supervision Checkpoints. During runtime, a process reports whenever it has reached such a checkpoint in its

A Function Group is (logically) made up a set of modeled Processes that provide a certain functionality. For example, a Function Group could be an application, or a service. A special Function Group is the Machine State that groups the Process of the AUTOSAR Adaptive Platform itself. A Function Group contains a

A Function Group State defines which Processes of a Function Group with what configuration parameters shall be running or not. The Machine State (that refers to the Processes of the AUTOSAR Adaptive Platform itself) defines at least the following Function Group States: Off, Startup, Shutdown, and Restart.

A Software Cluster configuration refers to a set of modeled Processes. Those Processes are (transitively) used by one or more Function Group(s). Hereby, a Function Group and its associated entities shall be part of only one Software Cluster. In other words, Function Groups that span several Software Clusters are invalid. A Software Cluster is packaged into one Software Package - the atomic installable/updateable unit managed by Update and Configuration Management. A Software Cluster may depend on other Software Clusters. Such dependencies are expressed by version constraints. A Software Cluster may also specify structural dependencies to Sub Software Clusters in order to build larger installable units. The top of such a structural dependency hierarchy is called a Root Software Cluster. Please note that a Software Cluster is only used to configure deployment aspects. A Software Cluster is not a runtime entity.

164 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

starts the Processes accordingly using the underlying [Operating System](#page-20-4).

to a Function Group.

<span id="page-163-0"></span>**13.2 Function Group**

set of Function Group States.

<span id="page-163-1"></span>**13.3 Function Group State**

<span id="page-163-2"></span>**13.4 Software Cluster**

control flow.

Architecture

A Root Software Cluster may specify a diagnostic configuration, in particular, a diagnostic address. In contrast, a Sub Software Cluster may depend on a diagnostic configuration of its Root Software Cluster. The diagnostic configuration applies to Processes that are (transitively) contained in a Root Software Cluster and its Sub Software Cluster(s). That means, at runtime, any diagnostic event produced by those Processes will be associated with the diagnostic address.

An exemplary Software Cluster during application design is shown in Figure [13.2.](#page-164-0) The application Software Cluster(s) are modeled/configured in the same way as the platform Software Cluster by defining Function Groups with Function Group States and associating StartupConfigurations of Processes to them.

A Software Cluster serves as a grouping entity during application design. As a result, entities within a Software Cluster, in particular the Function Groups, do not need to have a unique (simple) name within the overall model because their path is still unique. This allows to design Software Clusters independently, for example,

Please refer to Section [13.11](#page-169-1) for further details on the diagnostic deployment.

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

<span id="page-164-0"></span>**Figure 13.2: Exemplary Software Cluster during application design**

165 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

From such a standardized model, an equivalent implementation-specific configuration for [Execution Management](#page-29-2) is derived that is used during runtime (see Figure [13.3\)](#page-165-0). That configuration advises [Execution Management](#page-29-2) to start and configure processes accordingly when a Function Group State is requested. Hereby, [Ex](#page-29-2)[ecution Management](#page-29-2) (logically) merges configurations contributed by all installed Software Packages. Other Functional Clusters that depend on configuration provided in the Manifests merge the configurations contributed by all installed Software Packages in the same way. Please also note that there is no corresponding

runtime entity for a Software Cluster (see Figure [13.3\)](#page-165-0).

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

An AUTOSAR Adaptive Platform vendor may deviate from this design guide but should provide additional countermeasures to keep [Adaptive Application](#page-19-5)s portable.

166 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-165-0"></span>Configuration

- -

 -

process.

 - Architecture

The AUTOSAR Adaptive Platform regards hardware it runs on as a Machine. The rationale behind that is to achieve a consistent platform view regardless of any virtualization technology which might be used. The Machine might be a real physical machine, a fully-virtualized machine, a para-virtualized OS, an OS-level-virtualized container or

On hardware, there can be one or more Machine, and only a single instance of AU-TOSAR Adaptive Platform runs on a machine. It is generally assumed that this hardware includes a single chip, hosting a single or multiple Machines. However, it is also possible that multiple chips form a single Machine if the AUTOSAR Adaptive Platform

A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an AUTOSAR Adaptive Platform product and which is uploaded to the AUTOSAR Adaptive Platform product, potentially in combination with other artifacts (like binary files) that contain executable code to which the Manifest applies. Please note that a typical [Adaptive Application](#page-19-5) will make use of several distinct but interrelated Manifests. Hereby, the individual Manifests contribute information to the complete application model. For example, each Software Cluster

may contribute a self-contained set of Manifests to configure its functionality.

Machines created on top of the AUTOSAR Adaptive Platform.

The usage of a Manifest is limited to the AUTOSAR Adaptive Platform. This does not mean, however, that all ARXML produced in a development project that targets the AUTOSAR Adaptive Platform is automatically considered a Manifest. In fact, the AUTOSAR Adaptive Platform is usually not exclusively used in a vehicle project. A typical vehicle will most likely be also equipped with a number of ECUs developed on the AUTOSAR Classic Platform and the system design for the entire vehicle will, therefore, have to cover both, ECUs built on top of the AUTOSAR Classic Platform and

In principle, the term Manifest could be defined such that there is conceptually just one "Manifest" and every deployment aspect would be handled in this context. This does not seem appropriate because it became apparent that Manifest-related modelelements exist that are relevant in entirely different phases of a typical development

This aspect is taken as the main motivation that next to the application design it is necessary to subdivide the definition of the term Manifest in three different partitions:

**Application Design** This kind of description specifies all design-related aspects that apply to the creation of application software for the AUTOSAR Adaptive Platform. It is not necessarily required to be deployed to the adaptive platform machine, but the application design aids the definition of the deployment of application software in the

167 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-166-0"></span>**13.5 Machine**

any other virtualized environment.

implementation allows it.

<span id="page-166-1"></span>**13.6 Manifest**

project.

Architecture

Execution Manifest and Service Instance Manifest. See Section [13.7](#page-167-0) for

**Execution Manifest** This kind of Manifest is used to specify the deployment-related information of applications running on the AUTOSAR Adaptive Platform. An Execution Manifest is bundled with the actual executable code to support the integration

**Service Instance Manifest** This kind of Manifest is used to specify how serviceoriented communication is configured in terms of the requirements of the underlying transport protocols. A Service Instance Manifest is bundled with the actual executable code that implements the respective usage of service-oriented communi-

**Machine Manifest** This kind of Manifest is supposed to describe deployment-related content that applies to the configuration of just the underlying machine (i.e. without any applications running on the machine) that runs an AUTOSAR Adaptive Platform. A Machine Manifest is bundled with the software taken to establish an instance of

The temporal division between the definition (and usage) of different kinds of Manifest leads to the conclusion that in most cases different physical files will be used to store the content of the three kinds of Manifest. In addition to the Application Design and the different kinds of Manifest, the AUTOSAR Methodology supports a System Design with the possibility to describe Software Components of both AUTOSAR Platforms that will be used in a System in one single model. The Software Components of the different AUTOSAR platforms may communicate in a service-oriented way with each other. But it is also possible to describe a mapping of Signals to Services to create a bridge between the service-oriented communication and the signal-based

The application design describes all design-related modeling that applies to the creation of application software for the AUTOSAR AP. Application Design focuses on the

• Data types used to classify information for the software design and implementa-

• Service interfaces as the pivotal element for service-oriented communication

• Definition how service-oriented communication is accessible by the application

• Persistency Interfaces as the pivotal element to access persistent data and files

168 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Definition how persistent storage is accessible by the application

• Definition how files are accessible by the application

of the executable code onto the machine. See Section [13.8](#page-168-0) for details.

the AUTOSAR Adaptive Platform. See Section [13.10](#page-169-0) for details.

details.

communication.

following aspects:

tion

<span id="page-167-0"></span>**13.7 Application Design**

cation. See Section [13.9](#page-168-1) for details.

Architecture

• Definition how crypto software is accessible by the application

• Definition how Time Bases are accessible by the application

• Grouping of applications in order to ease the deployment of software.

the transport on the network

different deployment scenarios.

<span id="page-168-0"></span>**13.8 Execution Manifest**

controlled, thus it is possible to

tion software per machine.

<span id="page-168-1"></span>**13.9 Service Instance Manifest**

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

169 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

A diagnostic configuration, in particular a diagnostic address, may only be assigned to a Root Software Cluster in the Manifest. Nevertheless, the mapped DiagnosticContributionSet(s) may be distributed across several Software Clusters. This concept provides a lot of flexibility in assignment of a single diagnostic address to Software Clusters. For example, in one extreme this allows to use a single diagnostic address for the whole Machine (see Figure [13.4\)](#page-170-0), in another extreme

170 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

the definition of the IP port and IP multi-cast address to be used).

the operating system provides a list of OS users with specific rights).

instances the required credentials for the communication technology.

specific communication technology.

• The configuration of E2E protection

• The configuration of Log and Trace

<span id="page-169-0"></span>**13.10 Machine Manifest**

on specific hardware (machine).

or the definition of DHCP).

• Definition of the used machine states.

• Definition of the used function groups.

• The configuration of the Crypto platform Module.

• The configuration of Time Synchronization.

<span id="page-169-1"></span>**13.11 Diagnostics deployment**

• The configuration of Platform Health Management.

able; how many processor cores are available).

• The configuration of Security protection

The Machine Manifest focuses on the following aspects:

Architecture

-

-

 -

-

 

-

-

 

 

-

 --

 

 --

 

 - --

 

 
--

 

 

  - 

 

 

 

  -

 -

 

 

 

  - 

 

a single diagnostic address per Software Cluster could be used (see Figure [13.5\)](#page-170-1).

Platform: Software Cluster

app2Root: Software Cluster

Platform: Software Cluster

:DiagnosticContributionSet

app2Root: Software Cluster

 -
-

-

**Figure 13.5: Example using one diagnostic address for each Software Cluster**

In the case of a distributed DiagnosticContributionSet, each Software Cluster shall include its related diagnostic configuration objects (for example, the Data Identifier configuration). The merge of such a split DiagnosticContribution-Set is done internally by the AUTOSAR Adaptive Platform (e.g. during installation or

171 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

app2Sub2: Software Cluster - category = APPLICATION\_LAYER

> app2Sub2: Software Cluster - category = APPLICATION\_LAYER

Deployment scenarios in between those extremes are also possible.

- category = PLATFORM

Diagnostic address 0x1 Shared diagnostic address 0x2

Dinagnostic address 0x3 Diagnostic address 0x4

- DID 0x1234

<span id="page-170-1"></span> 

during start up the Diagnostic Management daemon).

- category = PLATFORM - diagnosticAddress = 0x4

 

- category = APPLICATION\_LAYER - diagnosticAddress = 0x2

app2Sub1: Software Cluster - category = APPLICATION\_LAYER

**Figure 13.4: Example defining a single diagnostic address for the whole Machine**

<span id="page-170-0"></span> 

Platform Core: Software Cluster - category = PLATFORM\_CORE - diagnosticAddress = 0x1234

Platform Core: Software Cluster - category = PLATFORM\_CORE - diagnosticAddress = 0x3

:DiagnosticContributionSet

  -

app1: Software Cluster - category = APPLICATION\_LAYER - diagnosticAddress = 0x1

:DiagnosticContributionSet

shared: DiagnosticContributionSet

app1: Software Cluster - category = APPLICATION\_LAYER

-

 -
-

- DID 0x1234 - DID 0x2314

- DID 0x1234

- DID 0x2314 - DID 0x4321 Shared diagnostic address 0x1234

- category = APPLICATION\_LAYER

app2Sub1: Software Cluster - category = APPLICATION\_LAYER Architecture

Proper handling of errors during runtime is an important aspect to build safe and secure systems. The AUTOSAR Adaptive Platform does provide means for raising and

[Platform Health Management](#page-100-2) detects errors (errors in the logical control flow, missed deadlines, and missed liveness reporting) at the level of Processes and performs recovery actions (for example, degradation) according to rules defined in the Manifest. [Execution Management](#page-29-2) detects unexpected termination of Pro-

During execution of a Process of an [Adaptive Application](#page-19-5), different abnormal conditions might be detected and need to be handled and/or reported. The following types of unsuccessful operations are distinguished within the AUTOSAR Adaptive

• An Error is the inability of an AUTOSAR Runtime for Adaptive Applications API function to fulfill its specified purpose. An Error it is often a consequence of invalid and/or unexpected input data. An Error is considered to be recoverable

• A Violation is the consequence of failed pre- or post-conditions of internal state of the AUTOSAR Runtime for Adaptive Applications. A Violation is con-

• A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (for example, a detected bit

• A failed default allocation is the inability of the AUTOSAR Runtime for Adaptive Applications's default memory allocation mechanism to satisfy an allo-

cation request (for example, there is not enough free memory available).

It is expected that a Violation or Corruption will not be experienced by a user of the AUTOSAR Adaptive Platform (i.e. an application developer), unless there is something seriously wrong in the overall system. For example, faulty hardware may lead to a Corruption. A Violation may occur if basic assumptions about resource requirements are violated, or the user runs the AUTOSAR Runtime for Adaptive Applications

To guarantee the correct function of the system, it is crucial to ensure that the code executed on the AUTOSAR Adaptive Platform is unaltered (integrity) and has legitimate origin (authenticity). Keeping this property allows the integrator to build a Trusted Platform. A key property of a system that implements a Trusted Platform is a Trust Anchor (also called Root of Trust). A Trust Anchor is often realized

172 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

cesses and reports to [State Management](#page-35-1) for handling of such errors.

handling of such errors on different levels in the platform.

and therefore shall be handled by applications.

in a configuration that is not supported by its vendor.

<span id="page-171-1"></span>**13.13 Trusted Platform**

flip). A Corruption is considered to be non-recoverable.

sidered to be non-recoverable.

<span id="page-171-0"></span>**13.12 Error Handling**

Platform:

Architecture

as a public key that is stored in a secure environment, e.g. in non-modifiable persistent memory or in an Hardware Security Module. A system designer is responsible to ensure that the system starts beginning with a Trust Anchor and that the chain of trust is kept until the [Execution Management](#page-29-2) is launched. Depending on the mechanism that is chosen by the system designer to establish the chain of trust, the integrity and authenticity of the entire system (including all executables) may be checked during system start-up. Alternatively, the system designer might only ensure that the already executed software has been checked regarding integrity and authenticity and [Execu](#page-29-2)[tion Management](#page-29-2) takes over responsibility on continuing the chain of trust when it takes over control of the system. In the latter case, the system integrator is responsible

Passing trust requires that a trusted entity checks (using trusted functionality) that the entity down the chain is authentic. The Trust Anchor (the first entity in the chain) is authentic by definition. An example of such a chain of trust could look like this: The Trust Anchor authenticates the bootloader before the bootloader is being started. In each subsequent step in the boot process, the to-be-started executable shall be authenticated first, for example by the executable started previously or by some external entity like an Hardware Security Module. After the relevant parts of the [Operat](#page-20-4)[ing System](#page-20-4) have been authentically started, it shall launch [Execution Manage](#page-29-2)[ment](#page-29-2) as one of its first processes in the same manner passing trust to the AUTOSAR Adaptive Platform. Then, [Execution Management](#page-29-2) takes over the responsibility of

As stated above, if authenticity is not checked by the functionality of the Trust Anchor itself, which is authentic by definition, the functionality that shall be applied to verify authenticity of an executable has to be authenticated as well before it is applied. For instance, if the Crypto Functional Cluster shall be used to verify authenticity of executables, the Crypto Functional Cluster itself shall be authenticated by

AUTOSAR supports different protocols that provide communication security over a network. Integrity of messages can be ensured by the end-to-end protection offered by the [\[10,](#page-175-9) AUTOSAR E2E library]. End-to-end protection assumes that safety- and securityrelated data exchange shall be protected at runtime against the effects of faults within the communication link. Such faults include random hardware faults (e.g. corrupt registers of a transceiver), interference (e.g. electromagnetic interference), and systematic faults in the communication stack. The configuration of end-to-end-protection is done via Service Instance Manifest on level of Service events, methods, and fields (notifier, get, and set methods). Confidentiality and authenticity of messages can be ensured by dedicated configurations for the individual transport protocols (e.g. TLS, SecOC) in the Service Instance Manifest on level of Service events, meth-

173 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

to ensure that the [Execution Management](#page-29-2) is configured accordingly.

authenticating [Adaptive Application](#page-19-5)s before launching them.

some trusted entity before it is used.

<span id="page-172-0"></span>**13.14 Secure Communication**

ods, and fields (notifier, get, and set methods).

Architecture

<span id="page-173-0"></span>**14 Risks and Technical Debt**

• **very low** - probability is less than 1 thousandth

• **very high** - probability is more than 50 percent

The impact of a risk is categorized as follows:

• **low** - probability is between 1 thousandth and 1 percent

• **high** - probability is between 10 percent and 50 percent

• **medium** - probability is between 1 percent and 10 percent

maintainability.

<span id="page-173-1"></span>**14.1 Risks**

satisfied

satisfied

<span id="page-173-2"></span>**14.1.1 Risk Assessment**

This chapter lists and rates risks associated with the overall architecture of the AU-TOSAR Adaptive Platform in Section [14.1.](#page-173-1) These risks usually might cause that some of the quality attributes of the AUTOSAR Adaptive Platform are not (fully) meat. Section [14.2](#page-174-1) lists technical debt of the AUTOSAR Adaptive Platform that may impact its

This document categorizes risks according to their severity. The severity is a function of the probability and the impact of a risk. The probabilities are categorized as follows:

• **very low** - at most one quality scenario will take additional significant effort to be

• **low** - more than one quality scenario will take additional significant effort to be

**Probability**

• **medium** - at most one quality scenario is not satisfied with small gaps

• **very high** - more than one quality scenario is not satisfied with big gaps

**Impact** very low low medium high very high very low low (1) low (2) low (3) medium (4) medium (5) low low (2) medium (4) medium (6) high (8) high (10) medium low (3) medium (6) high (9) high (12) high (15) high medium (4) high (8) high (12) extreme (16) extreme (20) very high medium (5) high (10) high (15) extreme (20) extreme (25)

**Table 14.1: Risk Severity Matrix**

174 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• **high** - at most one quality scenario is not satisfied with big gaps

<span id="page-173-3"></span>The final severity of a risk is then calculated according to table [14.1.](#page-173-3)

Architecture

<span id="page-174-0"></span>**14.1.2 Risk List**

<span id="page-174-1"></span>**14.2 Technical Debt**

No architectural risks were identified yet.

No technical debt has been identified yet.

175 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

<span id="page-175-0"></span>[1] ISO 42010:2011 – Systems and software engineering – Architecture description

<span id="page-175-1"></span>[2] Explanation of Adaptive and Classic Platform Software Architectural Decisions

[https://resources.sei.cmu.edu/asset\\_files/TechnicalReport/2000\\_005\\_001](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<span id="page-175-7"></span><span id="page-175-6"></span>[7] Agile Software Development: Principles, Patterns, and Practices

[8] Guide to the Software Engineering Body of Knowledge, Version 3.0

<span id="page-175-9"></span>[10] Specification of SW-C End-to-End Communication Protection Library

176 of 176 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**References**

<span id="page-175-2"></span>[3] Glossary

<http://www.iso.org>

<span id="page-175-3"></span>[4] Main Requirements

[\\_13706.pdf](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<www.swebok.org>

<span id="page-175-8"></span>[9] Specification of Manifest

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_General

AUTOSAR\_TR\_Glossary

AUTOSAR\_EXP\_SWArchitecturalDecisions

<span id="page-175-4"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-175-5"></span>[6] ATAMSM: Method for Architecture Evaluation

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_E2ELibrary

Architecture