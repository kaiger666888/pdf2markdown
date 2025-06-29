**Document Title** Explanation of Adaptive Platform

**Document Change History**

1 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 982

Software Architecture

• Applied a more fine-grained

Building Block View.

Communication

• Initial release

description schema for functional clusters and interfaces in the

• Removed functional cluster RESTful

Intrusion Detection System Manager

• Added functional cluster Adaptive

• Added section for clarification of diagnostic deployment options

Architecture

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

3 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[8.1 Architectural Approach](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Decomposition Strategy](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 UML Profile](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4 Technology](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Adaptive Application](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Dependencies](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Crypto Provider](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Operating System](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Watchdog](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 External Systems](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 AUTOSAR Adaptive Application](#page-20-3) . . . . . . . . . . . . . . . . 21 [7.3.2 AUTOSAR Classic Platform](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.3.3 Third-party Platform](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.4 Diagnostic Client](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.5 Backend](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 Internal Interfaces](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Distributed Work](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[6.1 Quality Attributes](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.1 AUTOSAR Adaptive Platform Standard](#page-14-2) . . . . . . . . . . . . 15 [6.1.2 AUTOSAR Adaptive Platform Stack](#page-17-0) . . . . . . . . . . . . . . 18 [6.1.3 AUTOSAR Adaptive Application](#page-17-1) . . . . . . . . . . . . . . . . 18 [6.2 Quality Scenarios](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[4.1 Requirements Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Quality Goals](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Stakeholders](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definition of Terms](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Scope](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Document Structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

Architecture

[8.4.1 Implementation Language](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [8.4.2 Parallel Processing](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.5 Design Principles](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.5.1 Leveraging existing standards](#page-25-2) . . . . . . . . . . . . . . . . . 26 [8.5.2 SOLID principles](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.5.3 Acyclic Dependencies Principle](#page-26-0) . . . . . . . . . . . . . . . . 27 [8.6 Deployment](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.7 Verification and Validation](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[9 Building Block View](#page-28-0) 29

[10 Runtime View](#page-149-0) 150

4 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[10.1 Overview](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2 AUTOSAR Runtime for Adaptive Applications Lifecycle](#page-149-2) . . . . . . . . . 150 [10.2.1 Machine Startup](#page-149-3) . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.2 Machine Shutdown](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.3 Function Group State Transition](#page-151-0) . . . . . . . . . . . . . . . . 152 [10.2.4 Failure Recovery](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . . 153 [10.3 Communication](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [10.4 Update and Configuration Management](#page-154-0) . . . . . . . . . . . . . . . . . 155 [10.4.1 Update of an Adaptive Application](#page-154-1) . . . . . . . . . . . . . . . 155

[9.1 Overview](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [9.1.1 Description pattern](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [9.2 Runtime](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.2.1 Execution Management](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [9.2.2 State Management](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [9.2.3 Log and Trace](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.2.4 Core](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.2.5 Operating System Interface](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [9.3 Communication](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.3.1 Communication Management](#page-50-1) . . . . . . . . . . . . . . . . . . 51 [9.3.2 Network Management](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [9.3.3 Time Synchronization](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [9.4 Storage](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.4.1 Persistency](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.5 Security](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [9.5.1 Cryptography](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.5.2 Identity and Access Management](#page-106-0) . . . . . . . . . . . . . . . 107 [9.5.3 Adaptive Intrusion Detection System Manager](#page-109-0) . . . . . . . . 110 [9.6 Safety](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [9.6.1 Platform Health Management](#page-112-0) . . . . . . . . . . . . . . . . . . 113 [9.7 Configuration](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [9.7.1 Update and Configuration Management](#page-117-0) . . . . . . . . . . . . 118 [9.7.2 Registry](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [9.8 Diagnostics](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [9.8.1 Diagnostic Management](#page-128-1) . . . . . . . . . . . . . . . . . . . . 129

Architecture

[11 Deployment View](#page-156-0) 157

[12 Cross-cutting Concepts](#page-157-0) 158

[13 Risks and Technical Debt](#page-168-0) 169

5 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[13.1 Risks](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [13.1.1 Risk Assessment](#page-168-2) . . . . . . . . . . . . . . . . . . . . . . . . 169 [13.1.2 Risk List](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [13.2 Technical Debt](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170

[11.1 Vehicle Software Deployment](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . 157

[12.1 Overview of Platform Entities](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . 158 [12.2 Function Group](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [12.3 Function Group State](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [12.4 Software Cluster](#page-158-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [12.5 Machine](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [12.6 Manifest](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [12.7 Application Design](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [12.8 Execution Manifest](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [12.9 Service Instance Manifest](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . 164 [12.10 Machine Manifest](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 165 [12.11 Diagnostics deployment](#page-164-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 165 [12.12 Error Handling](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [12.13 Trusted Platform](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [12.14 Secure Communication](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 168

Architecture

This explanatory document provides an overview of the software architecture of the

This document is an architecture description of the AUTOSAR Adaptive Platform in

• Identify the **stakeholders** of the AUTOSAR Adaptive Platform and their **con-**

• Identify the **system scope** and provide **overview information** of the AUTOSAR

• Provide definitions for all used **architecture viewpoints** and a **mapping of all**

• Provide an **architecture view** and its **architecture models** for each architecture

• Provide **correspondence rules** and **correspondences** among the contents of

• Provide an **architecture rationale** (explanation, justification, reasoning for decisions made) on a high level. A more in-depth documentation of decisions is

• Provide a **record of known inconsistencies** among the architecture description.

Please note that the AUTOSAR Adaptive Platform standard is defined by means of requirements and software specification documents. Those documents deliberately lack specifications of dependencies and interfaces between the building blocks of the AUTOSAR Adaptive Platform to provide more degrees of freedom for stack vendors in their solution design. This document describes the original architectural design of the AUTOSAR Adaptive Platform including details how the building blocks should interact with each other. It is an example how an implementation of the standard should work internally. However, a stack vendor is free to choose another design as long as it

This explanatory document applies to the AUTOSAR Adaptive Platform. It is recommended to get an overview of the AUTOSAR Adaptive Platform for all members of the

6 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

accordance to [\[1,](#page-170-0) ISO/IEC 42010] and has the following main objectives:

**stakeholder concerns to those viewpoints**.

viewpoint used in this architecture description.

provided in [\[2,](#page-170-1) EXP\_SWArchitecturalDecisions].

complies with the binding AUTOSAR Adaptive Platform standard.

working groups, stack vendors, and application developers.

<span id="page-5-0"></span>**1 Introduction**

<span id="page-5-1"></span>**1.1 Objectives**

**cerns**.

<span id="page-5-2"></span>**1.2 Scope**

Adaptive Platform.

this architecture description.

AUTOSAR Adaptive Platform standard.

Architecture

This document is organized as follows. Section [4](#page-9-0) provides an overview of the main requirements for the AUTOSAR Adaptive Platform, the top quality goals of its architecture, and a list of stakeholders that are affected by it. Section [5](#page-12-0) lists requirements that constrain design and implementation decisions or decisions about the development

Section [6](#page-14-0) is the base for discovering trade-offs and sensitivity points in the architecture of the AUTOSAR Adaptive Platform by introducing a quality attribute tree followed by the most important quality scenarios. The system context in which the AUTOSAR Adaptive Platform is intended to be used is outlined in section [7.](#page-19-0) Section [8](#page-22-0) summarizes the fundamental decisions and solution strategies, that shape the architecture of the AUTOSAR Adaptive Platform such as technology decisions or architectural patterns to

Sections [9](#page-28-0) to [11](#page-156-0) explain the software architecture from different view points. First, section [9](#page-28-0) explains the decomposition of the AUTOSAR Adaptive Platform into Functional Clusters and their interdependencies. Then, section [10](#page-149-0) demonstrates how the main use cases are realized using the Functional Clusters in the AUTOSAR Adaptive Platform. Section [11](#page-156-0) shows different scenarios how applications based on the AUTOSAR

Section [12](#page-157-0) provides an overview of concepts and patterns used by the AUTOSAR Adaptive Platform. Section [13](#page-168-0) lists and rates risks associated with the architecture of

7 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-6-0"></span>**1.3 Document Structure**

Adaptive Platform may be deployed.

the AUTOSAR Adaptive Platform and technical debt.

process.

be used.

Architecture

<span id="page-7-0"></span>**2 Definition of Terms and Acronyms**

DoIP Diagnostics over Internet Protocol POSIX Portable Operating System Interface

TLS Transport Layer Security UML Unified Modeling Language

SecOC AUTOSAR Secure Onboard Communication

This section lists terms that are specific to this document. A list of general terms for

Functional Cluster A logical group of functionality within the AUTOSAR Adaptive

Function Group A set of modeled Processes. See Section [12.2](#page-158-0) for details. Thread The smallest sequence of instructions the can be managed in-

Watchdog An external component that supervises execution of the AU-

8 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

as memory.

the AUTOSAR Adaptive Platform standard.

Platform. Functional Clusters are the second level of abstraction in the building block view (cf. Chapter [9\)](#page-28-0). They are also subject of the individual specification documents that make up

dependently by a scheduler. Multiple Threads can be executed concurrently within one Process sharing resources such

TOSAR Adaptive Platform. See Section [7.2.3](#page-20-1) for details.

<span id="page-7-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

AUTOSAR is provided in the [\[3,](#page-170-2) glossary].

**Term Description**

<span id="page-7-2"></span>**2.2 Definition of Terms**

Architecture

<span id="page-8-0"></span>**3 Related Documentation**

documented in [\[2,](#page-170-1) EXP\_SWArchitecturalDecisions].

This document provides a high-level overview of the AUTOSAR Adaptive Platform architecture. It is closely related to general requirements for AUTOSAR Adaptive Platform specified in [\[4,](#page-170-3) RS\_Main] and [\[5,](#page-170-4) RS\_General], and the architectural decisions

The individual building blocks of the architecture (Functional Clusters) are specified in separate documents. Each Functional Cluster defines one or more requirements specification(s) (RS document), one or more software specification(s) (SWS document) and one or more explanatory document(s) (EXP document). Please refer to these documents for any details on the AUTOSAR Adaptive Platform standard.

9 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

In conventional automotive systems ECUs are used to replace or augment electromechanical systems. Those resource constrained,deeply-embedded ECUs typically perform basic control functions by creating electrical output signals (e.g. for actors) based on input signals (e.g. from sensors) and information from other ECUs connected to the vehicle network. Much of the control software is specifically designed and implemented for the target vehicle and does not change significantly during vehicle lifetime. The AUTOSAR Classic Platform standard addresses the needs of these

Recent and future vehicle functions, such as highly automated driving, will introduce complex and computing resource demanding software that shall fulfill strict safety, integrity and security requirements. Such software performs for example, environment perception and behavior planning, and interacts with external backend and infrastructure systems. The software in the vehicle regularly needs to be updated during the life-cycle of the vehicle, due to evolving external systems, improved or added functionality, or security problems. The AUTOSAR Classic Platform standard cannot fulfill the needs of such systems. Therefore, AUTOSAR specifies a second software platform, the AUTOSAR Adaptive Platform. It provides high-performance computing and communication mechanisms as well as a flexible software configuration, for example, to support software update over-the-air. Features that are specifically defined for the AU-TOSAR Classic Platform, such as access to electrical signals and automotive specific bus systems, can be integrated into the AUTOSAR Adaptive Platform but is not in the

This section provides an overview of the basic requirements for the AUTOSAR Adaptive Platform that impact its architecture. The corresponding requirement identifiers are provided in square brackets. Please refer to [\[4,](#page-170-3) RS\_Main] and [\[5,](#page-170-4) RS\_General] for any

The AUTOSAR Adaptive Platform aims to support resource-intensive (memory, cpu) applications on state-of-the-art hardware. Therefore, the AUTOSAR Adaptive Platform shall support high performance computing platforms [RS\_Main\_00002] as well as virtualized environments [RS\_Main\_00511]. The AUTOSAR Adaptive Platform shall be able to run multiple applications in parallel [RS\_Main\_00049], each with concurrent

10 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

11 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

12 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

13 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

Standardization of the AUTOSAR Adaptive Platform is a worldwide distributed effort. The individual building blocks are specified by dedicated working groups in separate documents to be able to scale in that distributed setup. This impacts the way the

First, this document shows interfaces on an architectural level only. This document does not specify details of interfaces such as individual operations. This keeps redundancies and thus dependencies between this document and the documents actually specifying the individual building blocks manageable. Another consequence is that the interactions shown in this document are not based on actual operations specified in the

Second, this document aims to provide guidance for the working groups in specifying the individual building blocks by defining patterns and concepts to solve common problems. This guidance should help to build a uniform and consistent standard from

14 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

The quality attributes are organized according to the Architecture Tradeoff Analysis Method (ATAM) [\[6\]](#page-170-5) as a tree, one for each of the quality attribute categories. The leafs

**–** The software architecture shall reflect the project objectives (POs) and be the consistent source for all specifications (here: completeness with respect

**–** The standard shall not contain elements that are not traceable to POs,

15 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

16 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

17 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**–** It shall be possible to drop/deprecate elements of the standard.

with low effort, local changes only and no heavy side effects.

implementers in getting a certification, if they follow the standard.)

terms of effort on the modification of the standard).

**–** The maturity of parts of the standard shall be visible.

stage of the change process.

functionality multiple times.

different machines.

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

18 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-17-0"></span>**6.1.2 AUTOSAR Adaptive Platform Stack**

the contents of the standard.

versions of the same service.

same vehicle.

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

<span id="page-17-1"></span>**6.1.3 AUTOSAR Adaptive Application**

tation for pre-defined platform functionality.

source code itself (source code compatibility).

parts.

Architecture

There are currently no quality scenarios defined for the AUTOSAR Adaptive Platform.

19 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-18-0"></span>**6.2 Quality Scenarios**

Architecture

Watchdog

«aapNativeInterf... Platform Health Management:: WatchdogInterface

«aapInternal» TCP/IP Stack

<span id="page-19-0"></span>**7 System Scope and Context**

tion partners for the AUTOSAR Adaptive Platform.

«aapInternal» Multi-Process System Interface

<span id="page-19-1"></span>**7.1 Adaptive Application**

<span id="page-19-2"></span>**7.2 Dependencies**

<span id="page-19-3"></span>**7.2.1 Crypto Provider**

AUTOSAR Adaptive Platform

This chapter provides an overview of the AUTOSAR Adaptive Platform system context by separating the AUTOSAR Adaptive Platform and its communication partners (e.g., external systems). Considering Figure [7.1,](#page-19-4) there are three categories of communica-

Adaptive Application

«aapInternal» Non-volatile Storage

<span id="page-19-4"></span>**Figure 7.1: Overview of AUTOSAR Adaptive Platform and its context**

The AUTOSAR Adaptive Platform is conceptually a middleware. AUTOSAR Adaptive Platform provides services to Adaptive Applications (cf. Section [7.1\)](#page-19-1) beyond those available from the underlying operating system, drivers, and extensions (cf. Section [7.2\)](#page-19-2). Section [7.3](#page-20-2) describes the third category that are external systems communi-

Adaptive Applications are built on the functionality provided by the AUTOSAR Adaptive Platform. They directly use the various interfaces provided by the individual building blocks of AUTOSAR Adaptive Platform described in more detail in chapter [9.](#page-28-0)

Crypto Provider is a component that provides implementations of cryptographic

20 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

routines and hash functions to the AUTOSAR Adaptive Platform.

cating with (an Adaptive Application via) AUTOSAR Adaptive Platform.

«use»

«use» «use» «use» «use»

«use»

Operating System

«aapInternal» Single-Process POSIX API

Architecture

The Operating System is the main component that AUTOSAR Adaptive Platform uses to provide its services. The Operating System controls processes and threads, and provides inter-process communication facilities. The Operating System also provides access to network interfaces, protocols like TCP/IP, and access to

The Watchdog is a component to control the hardware watchdog of the machine an

AUTOSAR Adaptive Platform

**Figure 7.2: Overview of the AUTOSAR Adaptive Platform and external systems**

The AUTOSAR Adaptive Platform supports applications that are operated in heterogeneous environments. This section lists the external systems that AUTOSAR Adaptive

There may be many Adaptive Applications deployed in a vehicle on different Machines. An Adaptive Application that does not run on the current instance of the AUTOSAR Adaptive Platform is therefore an external system to the AUTOSAR Adaptive Platform. Such Adaptive Applications may exchange data such as sensor or status information. During a software update of the entire vehicle, the update of the individual AUTOSAR Adaptive Platforms could be coordinated by a central Adaptive

21 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Application that makes use of the UCM Master addon to UCM.

<span id="page-20-0"></span>**7.2.2 Operating System**

non-volatile storage.

<span id="page-20-1"></span>**7.2.3 Watchdog**

AUTOSAR Adaptive Platform runs on.

«flow»

«flow»

<span id="page-20-2"></span>**7.3 External Systems**

Backend

Platform is intended to interface.

<span id="page-20-3"></span>**7.3.1 AUTOSAR Adaptive Application**

Diagnostic Client

Architecture

AUTOSAR AP R21-11

AUTOSAR Classic Platform

Third-party Platform

Adaptive Application

«flow»

«flow»

«flow»

The AUTOSAR Classic Platform is the main platform for deeply-embedded applications such as sensor/actor systems. Adaptive Applications may require access for example to sensor data provided by an AUTOSAR Classic Platform ECU and vice

Besides the both platforms (AUTOSAR Adaptive Platform and AUTOSAR Classic Platform) provided by AUTOSAR, there may be ECUs in a vehicle and other systems that are built on different platforms that need to communicate with an Adaptive Appli-

A Diagnostic Client uses the diagnostic services provided by the AUTOSAR

A Backend system provides Software Packages for download and controls the

22 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

update process via Update and Configuration Management.

<span id="page-21-0"></span>**7.3.2 AUTOSAR Classic Platform**

<span id="page-21-1"></span>**7.3.3 Third-party Platform**

<span id="page-21-2"></span>**7.3.4 Diagnostic Client**

Adaptive Platform.

<span id="page-21-3"></span>**7.3.5 Backend**

cation via AUTOSAR Adaptive Platform.

versa.

Architecture

The AUTOSAR Adaptive Platform is a standard for an automotive middleware. It is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to its implementers by defining requirements and software

To support the complex applications, while allowing maximum flexibility and scalability in processing distribution and compute resource allocations, AUTOSAR Adaptive Platform follows the concept of a service-oriented architecture (SOA). In a serviceoriented architecture a system consists of a set of services, in which one may use another in turn, and applications that use one or more of the services depending on its needs. Often service-oriented architectures exhibit system-of-system characteristics, which AUTOSAR Adaptive Platform also has. A service, for instance, may reside on a local ECU that an application also runs, or it can be on a remote ECU, which is also running another instance of AP. The application code is the same in both cases the communication infrastructure will take care of the difference providing transparent communication. Another way to look at this architecture is that of distributed computing, communicating over some form of message passing. At large, all these represent the same concept. This message passing, communication-based architecture can also benefit from the rise of fast and high-bandwidth communication such as Ethernet.

The building blocks of the AUTOSAR Adaptive Platform architecture are refined stepby-step in this document according to the model depicted in figure [8.1.](#page-23-1) The top-level categories are chosen to give an overview from a users perspective what kind of functionality the AUTOSAR Adaptive Platform provides. A category contains one or more Functional Clusters. The Functional Clusters of the AUTOSAR Adaptive Platform are defined to group a specific coherent technical functionality. Functional Clusters themselves specify a set of interfaces and components to provide and realize that technical functionality. The building block view also contains information of the Functional Clusters interdependencies based on interfaces from other Functional Clusters they use. However, note that these interdependencies are recommendations rather than strict specifications because they would constrain implementa-

23 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

24 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

aapPortInterface Interface An aapPortInterface relates to an ele-

aapAraComServiceInterface Interface An ara::com service interface defined and

aapFunctionalCluster Component A functional cluster of the AUTOSAR Adap-

aapServiceMethod Operation A method specified as part of an ara::com

aapServiceField Attribute A field specified as part of an ara::com ser-

aapServiceEvent Attribute An event specified as part of an ara::com ser-

**Table 8.1: Overview of Stereotypes**

C++ is the programming language of choice for the AUTOSAR Adaptive Platform and Adaptive Applications. C++ was chosen due to its safer programming model (compared to C) and availability of certified compilers that produce highly optimized machine code. Such properties are especially important for safety- and performancecritical, real-time applications (such as typical Adaptive Applications) where C++

25 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

has become more and more popular in the software industry and academics.

aapCallbackMethod Operation A method that acts as a callback.

tion

tion

Architecture

Although the design for AUTOSAR Adaptive Platform as a service-oriented architecture inherently leverages parallel processing, the advancement of (heterogeneous) manycore processors offers additional opportunities. The AUTOSAR Adaptive Platform is designed to scale its functionality and performance as (heterogeneous) many-core technologies advance. Hardware and platform interface specifications are one part of that equation. However, advancements in operating system and hypervisor technologies as well as development tools (for example automatic parallelization) are also crucial and are to be fulfilled by AUTOSAR Adaptive Platform providers, the software

The architecture of the AUTOSAR Adaptive Platform is based on several design prin-

AUTOSAR Adaptive Platform aims to leverage existing standards and specifications wherever possible. For example, AUTOSAR Adaptive Platform ist built on the existing and open C++ standard (cf. Section [8.4.1\)](#page-24-1) to facilitate a faster development of the AUTOSAR Adaptive Platform itself and benefiting from the eco-systems of such standards. It is, therefore, a critical focus in developing the AUTOSAR Adaptive Platform specification not to casually introduce a new replacement functionality that an existing standard already offers. For instance, no new interfaces are casually introduced just because an existing standard provides the functionality required but the interface is

The SOLID principles [\[7\]](#page-170-6) are a central part of the design principles of AUTOSAR. While these five principles are all valid, only the Single-responsibility Principle, the Interface Segregation Principle and the Dependency Inversion Principle are relevant on the ab-

The single-responsibility principle (SRP,SWEBOK3) [\[7\]](#page-170-6) states that a component or class should be responsible for a single part of the overall functionality provided by the software. That responsibility should be encapsulated by the component or class. The

26 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

straction level of this document. Therefore, they are elaborated in the following.

<span id="page-25-0"></span>**8.4.2 Parallel Processing**

industry, and academics.

<span id="page-25-1"></span>**8.5 Design Principles**

ciples that are outlined below.

superficially hard to understand.

**8.5.2.1 Single-responsibility Principle**

<span id="page-25-3"></span>**8.5.2 SOLID principles**

<span id="page-25-2"></span>**8.5.1 Leveraging existing standards**

Architecture

services provided by the component or class (via its interface(s)) should be closely

The single-responsibility principle minimizes the reasons (i.e. a change to the single responsibility) that require a change to its interface. Thus, it minimizes impact on clients

The interface segregation principle (ISP) [\[7\]](#page-170-6), [\[8\]](#page-170-7) states that clients should not be forced to depend on methods that they don't use. As a consequence of the interface segre-

Similar to the single-responsibility principle, the segregation of interfaces reduce the impact of a change to an interface to the clients and suppliers of an segregated inter-

The dependency inversion principle (DIP) [\[7\]](#page-170-6), [\[8\]](#page-170-7) states that high-level building blocks should not depend on low-level building blocks. Both should depend on abstractions (e.g. interfaces). Furthermore, the dependency inversion principle states that abstractions (e.g. interfaces) should not depend on details. Details (e.g. a concrete imple-

The dependency inversion principle results in a decoupling of the implementations of building blocks. This is important to scale implementation efforts (cf. Section [5.2\)](#page-13-0) and

The acyclic dependencies principle (ADP) [\[7\]](#page-170-6), [\[8\]](#page-170-7) states that dependencies between

The acyclic dependencies principle helps to identify participating building blocks and reason about error propagation and freedom from interference. In general, it also reduces the extend of building blocks to consider during activities such as test, build and

The AUTOSAR Adaptive Platform supports the incremental deployment of applications, where resources and communications are managed dynamically to reduce the

27 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of such an interface and leads to a more maintainable architecture (or code).

gation principle, interfaces should be split up to reflect different roles of clients.

aligned with its responsibility.

face.

deployment.

<span id="page-26-1"></span>**8.6 Deployment**

**8.5.2.2 Interface Segregation Principle**

**8.5.2.3 Dependency Inversion Principle**

mentation) should depend on abstractions.

<span id="page-26-0"></span>**8.5.3 Acyclic Dependencies Principle**

building blocks should form a directed acyclic graph.

to perform proper integration tests.

Architecture

effort for software development and integration, enabling short iteration cycles. Incremental deployment also supports explorative software development phases. For product delivery, the AUTOSAR Adaptive Platform allows the system integrator to carefully limit dynamic behavior to reduce the risk of unwanted or adverse effects allowing safety qualification. Dynamic behavior of an application will be limited by constraints stated in the Execution Manifest (cf. Section [12.8\)](#page-163-0), for example, dynamic allocation of resources and communication paths are only possible in defined ways, within configured ranges. Implementations of an AUTOSAR Adaptive Platform may further remove dynamic capabilities from the software configuration for production use. Examples of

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

28 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Fair scheduling policy in addition to priority-based scheduling

Architecture

This chapter provides an overview of the static structure of the AUTOSAR Adaptive Platform by describing the high-level building blocks and their inter-dependencies. Please note that the use of interfaces between Functional Clusters in the AU-TOSAR Adaptive Platform is currently not standardized. Some aspects, for example, access management, are also not yet fully incorporated and standardized in all Func-

Figure [9.1](#page-28-3) provides an overview of the different categories of building blocks available in the AUTOSAR Adaptive Platform. The categories are explained in more detail in the

**Figure 9.1: Overview of the AUTOSAR Adaptive Platform and its building block cate-**

The description of all building blocks (FunctionalClusters) in this section uses the same pattern. Each FunctionalCluster is described in a separate section of the document. Such a section starts with an overview of the responsibilities of the FunctionalCluster followed by a sub-section called "Defined interfaces". The subsection "Defined interfaces" lists all architectural interfaces specified in the namespace

29 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

**Figure 9.2: Overview of Runtime and its building blocks**

Execution Management is responsible to control Processes of the AUTOSAR Adaptive Platform and Adaptive Applications. That is, it starts, configures, and stops Processes as configured in Function Group States using interfaces of the Operating System. The Operating System is responsible for runtime scheduling of those Process. The

Groups provided by the Operating System.

5

30 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

configuration of Processes that Execution Management performs includes limiting their resource consumption (CPU time, memory) using Resource

Execution Management is the entry point of AUTOSAR Adaptive Platform and is started by the Operating System during system boot. Execution Management then controls the startup and shutdown of the AUTOSAR Adaptive Platform (see Section [10.2.1](#page-149-3) for details). Execution Management 5

Execution Management State Management Log and Trace Core

FunctionalClusters.

the operating system.

Operating System Interface

<span id="page-29-1"></span>**9.2.1 Execution Management**

*Short name:* exec *Category:* Runtime *Daemon-based:* Yes

*Responsibili-*

*ties:*

*Name:* Execution Management

<span id="page-29-0"></span>**9.2 Runtime**

Architecture

4

The interfaces of Execution Management are categorized into interfaces for state reporting (see Section [9.2.1.1.1\)](#page-30-0), interfaces for the deterministic execution (see Section

All processes started by Execution Management (i.e. all processes of the AU-TOSAR Adaptive Platform and all processes of Adaptive Applications) shall report their execution state back to Execution Management via the [ExecutionClient](#page-30-1) interface

> «aapFunctionalCluster» Execution Management

**Figure 9.3: Interfaces for state reporting**

*Description:* This interface provides functionality for a Process to report its execution state

*Operations:* ReportExecutionState Report the internal state of a Process to

31 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Execution Management.

«aapAPI,aapNativeInterface» ExecutionClient + ReportExecutionState(ExecutionState): Result

«use»

Adaptive Application

<span id="page-30-2"></span>daemon-based

to Execution Management.

[9.2.1.1.2\)](#page-31-0), and interfaces for State Management (see Section [9.2.1.1.3\)](#page-32-0).

**9.2.1.1 Defined interfaces**

(cf. Figure [9.3\)](#page-30-2).

<span id="page-30-0"></span>**9.2.1.1.1 Interfaces for state reporting**

<span id="page-30-1"></span>*Name:* ExecutionClient *Technology:* Native interface *Usage:* Public API

when starting from a Trust Anchor. During authenticated startup Execution Management validates the authenticity and integrity of

4 optionally supports authenticated startup where it maintains the chain of trust

Processes and shall prevent their execution if violations are detected. Through these mechanisms, a trusted platform can be established (cf. Section [12.13\)](#page-166-1).

Architecture

«aapAPI,aapNativeInterface» WorkerRunnable + Run(ValueType, WorkerThread)

«use»

redundantly executed deterministic clients.

value when the next activation is triggered by

<span id="page-31-0"></span>**9.2.1.1.2 Interfaces for deterministic execution**

«aapAPI,aapNativeInterface» DeterministicClient

+ GetActivationTime() + GetNextActivationTime() + GetRandom() + RunWorkerPool() + SetRandomSeed() + WaitForActivation()

<span id="page-31-1"></span>*Name:* DeterministicClient *Technology:* Native interface *Usage:* Public API

<span id="page-31-3"></span>*Name:* WorkerRunnable *Technology:* Native interface *Usage:* Public API

*Operations:*

Execution Management daemon-based

istic execution of tasks.

The [DeterministicClient](#page-31-1) API (cf. Figure [9.4\)](#page-31-2) provides operations to perform determin-

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» WorkerThread

<span id="page-31-2"></span>«aapFunctionalCluster»

**Figure 9.4: Interfaces for deterministic execution**

cyclic deterministic execution has to instantiate this interface.

5

32 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

deterministic execution. Each modelled Process which needs support for

GetActivationTime Get the timestamp of the activation point. GetNextActivationTime Get the timestamp of the next activation point. GetRandom Returns a deterministic sequence of random numbers. RunWorkerPool Runs tasks in a deterministic worker pool. SetRandomSeed Seed the random number generator used for

WaitForActivation Blocks and returns with a process control

the runtime.

*Description:* This interface provides the functionality for an application to run a cyclic

+ GetRandom()

Architecture

number which is unique for each container

«aapAPI,aapPortInterface» FunctionGroupState

«aapProvidedPort»

element in the worker pool.

4 *Description:* This interface is used to implement worker runnables for the [DeterministicClient.](#page-31-1)

*Description:* This interface is used to implement worker threads for the [DeterministicClient.](#page-31-1) *Operations:* GetRandom Returns a deterministic pseudo-random

The [StateClient](#page-32-1) API (cf. Figure [9.5\)](#page-32-2) provides operations to control [FunctionGroups](#page-33-0) and

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

> > «aapRequiredPort» «aapRequiredPort»

«use» «use»

«use» «aapProvidedPort»

<span id="page-32-2"></span>«aapFunctionalCluster» Execution Management

**Figure 9.5: Interfaces for State Management**

transitions and to perform error detection and error handling. 5

33 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Description:* This interface provides the functionality to request [FunctionGroupState](#page-33-1)

runnable.

*Operations:* Run Runs the deterministic client worker

*Name:* WorkerThread *Technology:* Native interface *Usage:* Public API

their [FunctionGroupStates](#page-33-1).

daemon-based

+ GetExecutionError()

+ StateClient(function)

daemon-based

<span id="page-32-1"></span>*Name:* StateClient *Technology:* Native interface *Usage:* Public API

<span id="page-32-0"></span>**9.2.1.1.3 Interfaces for State Management**

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

Architecture

the given [FunctionGroup](#page-33-0) to an undefined

callback to be invoked if a [FunctionGroup](#page-33-0) changes its state unexpectedly to an undefined [FunctionGroupState,](#page-33-1) i.e. without previous request by [SetState\(\).](#page-33-2) The affected [FunctionGroup](#page-33-0) is provided as an argument

Retrieve the result of Machine State initial

4

GetInitialMachineStateTransi-

tionResult

<span id="page-33-1"></span>*Name:* FunctionGroupState

ModeDeclaration

ModeDeclarationGroup

*Description:* Represents a Function Group defined in the Manifest.

34 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Description:* Represents a Function Group State defined in the Manifest.

*Technology:* Port interface

*Usage:* Public API

<span id="page-33-0"></span>*Name:* FunctionGroup *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Generated:* No

*Meta-model interface type:*

*Meta-model interface type:*

*Operations:*

GetExecutionError Returns the execution error which changed

<span id="page-33-2"></span>SetState Request a [FunctionGroupState](#page-33-1) transition for

to the callback.

StateClient Constructor of this interface. It requires a

[FunctionGroupState.](#page-33-1)

transition to Startup state.

a single [FunctionGroup.](#page-33-0)

Architecture

«aapAPI,aapPortInterface» FunctionGroupState

«aapProvidedPort»

«aapFunctionalClust... Update and Configuration Management daemon-based

«aapFunctionalCluster» Execution Management

**Figure 9.6: Users of the ExecutionClient interface**

«aapAPI,aapPortInterface» FunctionGroup

«aapRequiredPort» «aapRequiredPort»

Diagnostic Management (see Section [9.8.1\)](#page-128-1) Platform Health Management (see Section [9.6.1\)](#page-112-0)

Update and Configuration Management (see Section

State Management (see Section [9.2.2\)](#page-36-0) Time Synchronization (see Section [9.3.3\)](#page-58-0)

«use» «use»

«use» «aapProvidedPort»

«aapFunctionalCluster» State Management

«aapFunctionalCluster» Execution Management

**Figure 9.7: Users of the State Management interfaces**

**Table 9.1: Interfaces provided by Execution Management to other Functional Clusters**

35 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Interface Requiring functional clusters*

[9.7.1\)](#page-117-0)

FunctionGroup State Management (see Section [9.2.2\)](#page-36-0) FunctionGroupState State Management (see Section [9.2.2\)](#page-36-0) StateClient State Management (see Section [9.2.2\)](#page-36-0)

«aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use» «use» «use»

«aapFunctionalClust... Diagnostic Management

daemon-based

**9.2.1.2 Provided interfaces**

«aapFunctionalClust... Platform Health Management daemon-based

+ ReportExecutionState(ExecutionState): Result

daemon-based

+ GetExecutionError()

+ StateClient(function)

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

daemon-based

ExecutionClient

daemon-based

«aapFunctionalClust... State Management

daemon-based

Architecture

AUTOSAR AP R21-11

«aapFunctionalClust... Time Synchronization

daemon-based

«aapAPI,aapPortInterface» SupervisedEntity + ReportCheckpoint()

«use»

«aapFunctionalClust... Platform Health Management daemon-based

the configuration of its [DeterministcClient](#page-31-1) and information about Function Groups and Processes from the

configure and control os-level processes.

enable supervision of its process(es) by Platform

Management should use this interface to synchronize

execute [WorkerRunnables](#page-31-3) using its [DeterministicClient](#page-31-1)

«aapFunctionalCluster» Execution Management

«aapRequiredPort» «use» «use»

**Figure 9.8: Interfaces required by Execution Management**

[n/a](#page-68-0) Execution Management should use this interface to

[KeyValueStorage](#page-69-0) Execution Management should use this interface to

[Logger](#page-43-0) Execution Management shall use this interface to log

[Manifest Accessor](#page-126-1) Execution Management shall use this interface to read

Manifests. Multi-Process System Interface Execution Management shall use this interface to start,

[SupervisedEntity](#page-113-0) Execution Management shall use this interface to

[SynchronizedTimeBaseConsumer](#page-61-0) The [DeterministicClient](#page-31-1) implementation in Execution

[WorkerRunnable](#page-31-3) Execution Management shall use this interface to

implementation. **Table 9.2: Interfaces required by Execution Management**

36 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

read/write persistent data.

read/write persistent data.

standardized messages.

Health Management.

execution of [DeterministicClients](#page-31-1).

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

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

**9.2.1.3 Required interfaces**

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

Architecture

AUTOSAR AP R21-11

«aapInternal» Multi-Process System Interface + SetProcessConfiguration() + StartProcess() + TerminateProcess()

Operating System

State Management determines the desired target state of the AUTOSAR Runtime for Adaptive Applications based on various application-specific inputs.

Applications. State Management delegates to Execution Management to switch the individual Function Groups to the respective Function Group

application-specific code and then configured and integrated with an AUTOSAR

That target state is the set of active Function Group States of all Function Groups running on the AUTOSAR Runtime for Adaptive

State Management is a unique component in the AUTOSAR Adaptive Platform because it is not part of an AUTOSAR Adaptive Platform stack. The

logic of State Management currently needs to be implemented as

The interfaces of State Management are categorized into interfaces for triggering state changes (see Section [9.2.2.1.1\)](#page-36-1), interfaces for diagnostic reset (see Section [9.2.2.1.2\)](#page-37-0), interfaces for requesting a Power Mode (see Section [9.2.2.1.3\)](#page-38-0), and interfaces for interaction with Update and Configuration Management (see Section

State Management provides several interface blueprints to get and set its internal

Adaptive Application

<span id="page-36-2"></span>«aapFunctionalCluster» State Management

**Figure 9.9: Interfaces for triggering state changes**

37 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ Notifier

«aapProvidedPort» «aapProvidedPort»

«aapAraComServiceInterface,aapAPI» TriggerOut\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort»

> «aapAraComServiceInterface,aapAPI» TriggerInOut\_{StateGroup} «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapProvidedPort»

+ Notifier + Trigger

<span id="page-36-0"></span>**9.2.2 State Management**

*Short name:* sm *Category:* Runtime *Daemon-based:* Yes

*Responsibili-*

*ties:*

[9.2.2.1.4\)](#page-39-0).

state (cf. Figure [9.9\)](#page-36-2).

daemon-based

+ Trigger

«aapAraComServiceInterface,aapAPI» TriggerIn\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort»

*Name:* State Management

States.

**9.2.2.1 Defined interfaces**

Adaptive Platform stack.

<span id="page-36-1"></span>**9.2.2.1.1 Interfaces for triggering state changes**

Architecture

Management in a project-specific way.

project-specific way to inform Adaptive Applications about changes within

project-specific way to inform Adaptive Applications about changes within

Management in a project-specific way.

State Management.

State Management.

*Name:* TriggerIn\_{StateGroup} *Technology:* ara::com service interface

*Name:* TriggerOut\_{StateGroup} *Technology:* ara::com service interface

*Name:* TriggerInOut\_{StateGroup} *Technology:* ara::com service interface

carried out.

<span id="page-37-0"></span>**9.2.2.1.2 Interfaces for requesting a diagnostic reset**

diagnostic reset request by calling [DiagnosticReset::event\(\).](#page-38-3)

*Description:* This interface is to be used by Adaptive Applications to trigger State

*Description:* This interface is to be used by Adaptive Applications to be informed when

State Management has changed its internal state. *Fields:* Notifier To be set by State Management in a

*Description:* This interface is to be used by Adaptive Applications to trigger State

Management to change its internal state and to get information when it is

Notifier To be set by State Management in a

Trigger A value to be evaluated by State

The [DiagnosticReset](#page-38-1) interface propagates a diagnostic reset request [\(DiagnosticRe](#page-38-2)[set::message\(\)\)](#page-38-2) to all affected Processes. These Processes then shall answer the

38 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Management to change its internal state.

*Fields:* Trigger A value to be evaluated by State

*Usage:* Public API

*Usage:* Public API

*Usage:* Public API

*Fields:*

Architecture

request shall call this method to provide an

answer to State Management.

affected Processes.

«aapFunctionalCluster» State Management

«aapProvidedPort»

**Figure 9.10: Interface for handling a diagnostic reset**

*Description:* This interface provides functionality to handle diagnostic reset requests.

The [PowerMode](#page-38-4) interface propagates a diagnostic Power Mode request [\(Power-](#page-39-1)[Mode::message\(\)\)](#page-39-1) to all running Processes. These Processes then shall answer

Adaptive Application

«aapFunctionalCluster» State Management

«aapProvidedPort»

**Figure 9.11: Interface for handling a Power Mode request**

<span id="page-38-4"></span>39 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapAraComServiceInterfa... PowerMode «aapAccessControlled, aapService... + event(PowerModeRespMsg\*) + message(PowerModeMsg\*)

«use» «aapRequiredPort»

daemon-based

<span id="page-38-3"></span>event All Processes which got a diagnostic reset

<span id="page-38-2"></span>message Sends a diagnostic reset message to all

«aapAPI,aapAraComServiceInterface» DiagnosticReset

Adaptive Application «aapFunctionalCluster»

daemon-based

Diagnostic Management

«use» «aapRequiredPort»

daemon-based

<span id="page-38-1"></span>*Name:* DiagnosticReset

*Usage:* Public API

*Operations:*

*Technology:* ara::com service interface

<span id="page-38-0"></span>**9.2.2.1.3 Interfaces for requesting a Power Mode**

the Power Mode request by calling [PowerMode::event\(\).](#page-39-2)

«aapAccessControlled, aapServiceMethod» + event(DiagnosticResetRespMsg\*) + message(DiagnosticResetMsg\*)

«use» «aapRequiredPort» Architecture

Mode request shall call this method to provide an answer to State Management.

*Name:* PowerMode

*Usage:* Public API

*Name:* UpdateRequest

*Usage:* Internal

*Operations:*

*Technology:* ara::com service interface

*Operations:*

*Technology:* ara::com service interface

*Description:* This interface provides functionality to handle Power Mode requests.

<span id="page-39-0"></span>**9.2.2.1.4 Interfaces for interaction with Update and Configuration Management**

UCM Subordinate

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«use» «aapRequiredPort»

«aapFunctionalCluster» State Management

«aapProvidedPort»

**Figure 9.12: Interface for software update handling**

*Description:* This interface is intended to be used by Update and Configuration

Management to interact with State Management to perform updates

PrepareRollback Prepares the affected Function Groups for a rollback.

PrepareUpdate Prepares the affected Function Groups for an update.

(including installation and removal) of Software Clusters.

5

40 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

<span id="page-39-2"></span>event All Processes which have received a Power

<span id="page-39-1"></span>message Sends a Power Mode request to all running Processes.

Architecture

Management might decline this request when the Machine is not in a state to be

Before the reset is performed all information within the Machine shall be persisted.

4

StopUpdateSession Ends an update session.

«aapFunctionalCluster» State Management

**Figure 9.13: Users of the State Management interfaces**

**Table 9.3: Interfaces provided by State Management to other Functional Clusters**

41 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**9.2.2.2 Provided interfaces**

«aapFunctionalCluster» Diagnostic Management

> «aapAPI,aapAraComServiceInter... DiagnosticReset «aapAccessControlled, aapServic... + event(DiagnosticResetRespMsg\*) + message(DiagnosticResetMsg\*)

*Interface Requiring functional clusters*

CommunicationControl Diagnostic Management (see Section [9.8.1\)](#page-128-1) DiagnosticReset Diagnostic Management (see Section [9.8.1\)](#page-128-1) EcuResetRequest Diagnostic Management (see Section [9.8.1\)](#page-128-1) RecoveryAction Platform Health Management (see Section [9.6.1\)](#page-112-0) UpdateRequest Update and Configuration Management (see Section [9.7.1\)](#page-117-0)

«use» «aapRequiredPort»

daemon-based

daemon-based

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

«use» «aapRequiredPort» RequestUpdateSession Requests an update session. State

updated. ResetMachine Requests an orderly reset of the Machine.

VerifyUpdate Verifies the affected Function Groups

after an update.

UCM Subordinate

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«aapProvidedPort» «aapProvidedPort» «aapProvidedPort»

«use» «aapRequiredPort»

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

Architecture

AUTOSAR AP R21-11

«aapPortInterface,aapAPI» RecoveryAction + GetGlobalSupervisionStatus()

«use»

«aapFunctionalCluster» Platform Health Management

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

«aapFunctionalClust... Diagnostic Management daemon-based

«aapRequiredPort» «aapRequiredPort»

«use» «aapRequiredPort»

«aapPortInterface,aapAPI» CommunicationControl + CommCtrlRequest() + Offer() + StopOffer()

«aapFunctionalCluster» State Management

«aapAraComServiceInterface,aapAPI» NetworkState\_{NetworkHandle} «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapFunctionalCluster» Network Management

«aapProvidedPort»

**Figure 9.14: Interfaces required by State Management**

«aapAPI,aapPortInterface» Execution Management:: FunctionGroup

«use» «use»

«use» «aapProvidedPort»

«aapFunctionalCluster» State Management

«aapFunctionalCluster» Execution Management

**Figure 9.15: Interfaces of Execution Management required by State Management**

[n/a](#page-68-0) This interface should be used to persist information (e.g. update session). [ExecutionClient](#page-30-1) This interface shall be used to report the state of the

[FunctionGroup](#page-33-0) This interface shall be used to request

[FunctionGroupState](#page-33-1) This interface shall be used to request

status.

status.

5

42 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

StateManagement process(es).

FunctionGroupState transitions and to check their

FunctionGroupState transitions and to check their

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

*Interface Purpose*

daemon-based

daemon-based

Architecture

AUTOSAR AP R21-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use»

«aapFunctionalClust... Persistency

«aapAPI,aapPortInterface» Execution Management:: FunctionGroupState

«aapProvidedPort»

4 [KeyValueStorage](#page-69-0) This interface should be used to persist information (e.g. update session).

standardized messages.

the network status of a NetworkHandle.

supervision of its process(es) by Platform Health

FunctionGroupState transitions.

Log and Trace provides functionality to build and log messages of different severity. An Adaptive Application can be configured to forward log messages to various sinks, for example to a network, a serial bus, the console,

The entry point to the Log and Trace framework is the [CreateLogger\(\)](#page-44-0) operation that constructs a new [Logger](#page-43-0) context. Afterwards, new messages can be constructed using the [LogStream](#page-44-1) that is returned by the operations in [Logger,](#page-43-0) for example [LogInfo](#page-43-1)

43 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[Logger](#page-43-0) State Management shall use this interface to log

[StateClient](#page-32-1) This interface shall be used to request

and to non-volatile storage.

<span id="page-42-0"></span>**9.2.3 Log and Trace**

*Short name:* log *Category:* Runtime

*Daemon-based:* No

*Responsibili-*

*ties:*

[\(\).](#page-43-1)

*Name:* Log and Trace

**9.2.3.1 Defined interfaces**

[NetworkState\\_{NetworkHandle}](#page-56-1) This interface shall be used to retrieve information about

[SupervisedEntity](#page-113-0) State Management shall use this interface to enable

Management. **Table 9.4: Interfaces required by State Management** Architecture

«aapAPI,aapNativeInterface» Log and Trace::LogStream

+ Flush(): void + operator<<(): void + WithLocation(): void

«aapFunctionalCluster» Log and Trace

**Figure 9.16: Interfaces of Log and Trace**

*Description:* This interface represents a logger context. The logging framework defines

contexts which can be seen as logger instances within one application process or process scope. A context will be automatically registered against the Logging back-end during creation phase, as well as automatically deregistered during

IsEnabled Check if the provided log level is enabled in

Log Logs a message modeled in the Manifest. LogDebug Creates a [LogStream](#page-44-1) object with Debug severity. LogError Creates a [LogStream](#page-44-1) object with Error severity. LogFatal Creates a [LogStream](#page-44-1) object with Fatal severity. LogInfo Creates a [LogStream](#page-44-1) object with Info severity. LogVerbose Creates a [LogStream](#page-44-1) object with Verbose severity. LogWarn Creates a [LogStream](#page-44-1) object with Warn severity.

<span id="page-43-1"></span>WithLevel Creates a [LogStream](#page-44-1) object with the

44 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

provided log level.

the current configured log level.

Adaptive Application

«aapAPI,aapNativeInt... Log and Trace

«use» «use» «use»

+ Arg() + BinFormat() + CreateLogger(): Logger + HexFormat() + remoteClientState()

«aapAPI,aapNativeInterf... Log and Trace::Logger

process shutdown phase.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

<span id="page-43-0"></span>*Name:* Logger

*Operations:*

*Technology:* Native interface *Usage:* Public API

Architecture

holds a value and an optional name and unit

complement. The number of represented digits depends on the overloaded parameter

which is registered in the logging framework.

value. Negatives are represented in 2's complement. The number of represented digits depends on the overloaded parameter

back-end of a possibly available remote

a new message stream. Calling this

operation is only necessary if the [LogStream](#page-44-1) is intended to be reused within the same

overloads exist to control the output format.

Negatives are represented in 2's

*Description:* This interface provides access to the logging framework and utility operations to

Arg Create a wrapper object. The wrapper object

of the value. BinFormat Conversion of an integer into a binary value.

<span id="page-44-0"></span>type length. CreateLogger Creates a [Logger](#page-43-0) object, holding the context

HexFormat Conversion of an integer into a hexadecimal

type length.

remoteClientState Fetches the connection state from the DLT

Flush Sends out the current log buffer and initiates

scope. WithLocation Add source file location into the message.

operator« Writes a value into the log message. Several

client.

control the format of value printed to the log output.

*Description:* This interface provides functionality to construct a single log message by

45 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

appending data using stream operators.

*Name:* n/a

*Operations:*

*Technology:* Native interface *Usage:* Public API

<span id="page-44-1"></span>*Name:* LogStream *Technology:* Native interface *Usage:* Public API

*Operations:*

Architecture

«aapFunctionalCluster» Communication Management

«aapAPI,aapNativeInterface» Logger

«use» «use» «use» «use» «use» «use»

«aapFunctionalClust... Time Synchronization daemon-based

«aapFunctionalClust... Cryptography daemon-based

«use» «use» «use»

«aapFunctionalCluster» Adaptive Intrusion Detection System

Cryptography (see Section [9.5.1\)](#page-74-0)

Persistency (see Section [9.4.1\)](#page-65-1)

Adaptive Intrusion Detection System Manager (see

Communication Management (see Section [9.3.1\)](#page-50-1)

Identity and Access Management (see Section [9.5.2\)](#page-106-0)

Platform Health Management (see Section [9.6.1\)](#page-112-0)

Update and Configuration Management (see Section

Diagnostic Management (see Section [9.8.1\)](#page-128-1) Execution Management (see Section [9.2.1\)](#page-29-1)

Network Management (see Section [9.3.2\)](#page-56-0)

State Management (see Section [9.2.2\)](#page-36-0) Time Synchronization (see Section [9.3.3\)](#page-58-0)

«aapFunctionalClust... Identity and Access Management

daemon-based Manager

**Figure 9.17: Users of the Log and Trace interfaces**

Section [9.5.3\)](#page-109-0)

[9.7.1\)](#page-117-0)

**Table 9.5: Interfaces provided by Log and Trace to other Functional Clusters**

46 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «use»

**9.2.3.2 Provided interfaces**

«aapFunctionalClust... State Management daemon-based

> «aapFunctionalCluster» Platform Health Management

*Interface Requiring functional clusters*

daemon-based

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... Log and Trace

Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Execution Management daemon-based

Architecture

«aapFunctionalClust... Network Management

AUTOSAR AP R21-11

«aapFunctionalCluster» Update and Configuration Management

«use»

daemon-based

«aapFunctionalCluster» Persistency

«aapInternal» Non-volatile Storage

«aapFunctionalCluster» Log and Trace

**Figure 9.18: Interfaces required by LogAndTrace**

[Manifest Accessor](#page-126-1) Log and Trace shall use this interface to read

Manifests. Non-volatile Storage Log and Trace should use this interface to write log

filesystem.

TCP/IP Stack Log and Trace shall use this interface to write log

[SynchronizedTimeBaseConsumer](#page-61-0) Log and Trace shall use this interface to determine the

**Table 9.6: Interfaces required by Log and Trace**

5

47 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapInternal» TCP/IP Stack

«use» «use» «use»

Operating System

information about modeled messages from the

messages to a non-volatile storage, e.g., a file in a

timestamps that are associated with log messages.

messages to an IP-based network stream.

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

<span id="page-46-0"></span>**9.2.4 Core**

*Name:* Core *Short name:* core *Category:* Runtime

*Daemon-based:* No

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

**9.2.3.3 Required interfaces**

Architecture

4

«aapFunctionalCluster» Core

**Figure 9.19: Interfaces of Core**

The AUTOSAR Adaptive Platform for Applications needs to be initialized by an application before it is used (using [Initialize\(\)\)](#page-47-0) and de-initialized after it is no longer used

*Description:* This interface provides global initialization and shutdown functions that initialize

48 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

respectively deinitialize data structures and threads of the AUTOSAR Runtime

<span id="page-47-1"></span>Deinitialize Destroy all data structures and threads of the

<span id="page-47-0"></span>Initialize Initializes data structures and threads of the

AUTOSAR Adaptive Runtime for

AUTOSAR Adaptive Runtime for

Applications is possible.

Applications is possible.

Applications. After this call, no interaction with the AUTOSAR Adaptive Runtime for

Applications. Prior to this call, no interaction with the AUTOSAR Adaptive Runtime for

«aapAPI,aapNativeInterf... Core

+ Deinitialize() + Initialize()

**9.2.4.1.1 Interfaces for initialization and de-initialization**

for Adaptive Applications.

Core provides functionality for initialization and de-initialization of the AUTOSAR Runtime for Adaptive Applications as well as termination of

> + Abort() + SetAbortHandler()

«aapAPI,aapNativeInterface» Core

*Responsibili-*

**9.2.4.1 Defined interfaces**

(using [Deinitialize\(\)\)](#page-47-1).

*Name:* n/a

*Operations:*

*Technology:* Native interface *Usage:* Public API

Processes.

*ties:*

Architecture

**9.2.4.1.2 Interfaces for process termination**

nation facility using [Abort\(\).](#page-48-1)

*Technology:* Native interface *Usage:* Public API

**9.2.4.2 Provided interfaces**

**9.2.4.3 Required interfaces**

*Short name:* n/a *Category:* Runtime

*Daemon-based:* No

*Responsibili-*

*ties:*

Core currently requires no interfaces.

<span id="page-48-0"></span>**9.2.5 Operating System Interface**

*Name:* Operating System Interface

*Name:* n/a

*Operations:*

The AUTOSAR Adaptive Platform for Applications provides an explicit abnormal termi-

*Description:* This interface provides operation for abnormal termination of processes.

Core currently provides no interfaces to other Functional Clusters.

are provided as well but no file system APIs.

5

49 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-48-1"></span>Abort Abort the current process. This function will

SetAbortHandler Set a custom global abort handler function

The Operating System Interface provides functionality for implementing multi-threaded real-time embedded applications and corresponds to the [\[9,](#page-170-8) POSIX PSE51 profile]. That profile provides support to create Threads that may be executed in parallel on modern multi-core processors and to control their properties such as stack memory or their scheduling. In addition, primitives for shared resource access are provided such as Semaphores or memory locking. Asynchronous (real-time) signals and message passing enable inter-process communication. High resolution timers and clocks are provided to control real-time behavior precisely. Some input/output functions

5

never return to its caller.

and return the previously installed one.

Architecture

4

«aapFunctionalCluster» Operating System Interface

**Figure 9.20: Interfaces defined by Operating System Interface**

*Description:* This interface represents the [\[9,](#page-170-8) POSIX PSE51 profile] API. The API is not

Operating System Interface currently provides no interfaces to other Func-

50 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

Adaptive Application

interfaces that are implementation specific.

language (e.g. Standard C++ Library).

**9.2.5.1 Defined interfaces**

<span id="page-49-0"></span>*Name:* OperatingSystemInterface

detailed in this document.

*Technology:* Native interface *Usage:* Public API

**9.2.5.2 Provided interfaces**

tional Clusters.

4 POSIX PSE51 and the Operating System Interface do not provide any means to execute and control Processes. Processes (of the AUTOSAR Adaptive Platform) are entirely controlled by Execution Management via

Note that a typical AUTOSAR Adaptive Platform stack will not provide an actual

implementation of the Operating System Interface because all functionality is already provided by standard libraries of the programming

Architecture

«aapFunctionalCluster» Operating System Interface

«aapInternal» Single-Process POSIX API

«use»

Operating System

**Figure 9.21: Interfaces required by Operating System Interface**

Single-Process POSIX API Operating System Interface uses this interface to

Adaptive Platform stack.

**Table 9.7: Interfaces required by Operating System Interface**

Communication Management Network Management Time Synchronization

**Figure 9.22: Overview of Communication and its building blocks**

5

51 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

provide the functionality of the [\[9,](#page-170-8) POSIX PSE51 profile], e.g. Threads. Usually the whole [\[9,](#page-170-8) POSIX PSE51 profile] API will already be provided by the underlying operating

system. In this case, the Operating System Interface will not have an implementation in the

**9.2.5.3 Required interfaces**

*Interface Purpose*

<span id="page-50-0"></span>**9.3 Communication**

*Short name:* com

*Category:* Communication

<span id="page-50-1"></span>**9.3.1 Communication Management**

*Name:* Communication Management

Architecture

4

Communication Management is responsible for all levels of service-oriented

configuration as well as (potentially generated) skeletons for service providers

«aapAPI,aapPortInterface» RawDataStreamServer

«aapProvidedPort»

+ ReadData() + Shutdown() + WaitForConnection() + WriteData()

and raw communication between applications in a distributed real-time embedded environment. That is, intra-process communication, inter-process communication and inter-machine communication. The latter is also possible with AUTOSAR Classic Platforms and third-party platforms. Communication paths can be established at design-, start-up-, and run-time. Communication

Management consists of a generic part that handles brokering and

The interfaces of Communication Management are categorized into interfaces for raw data streams (see Section [9.3.1.1.1\)](#page-51-0), interfaces for SecOC (see Section [9.3.1.1.2\)](#page-53-0), and interfaces freshness value management (see Section [9.3.1.1.3\)](#page-54-0). Please note that a implementation of Communication Management will generate additional interfaces for each modeled Service, e.g. a Proxy and a Skeleton interface. However,

> «aapFunctionalCluster» Communication Management

**Figure 9.23: Interfaces for raw data streams**

5

52 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application

«use» «use»

and respective proxies for service consumers.

these generated interfaces are not covered in this document.

«aapAPI,aapPortInterface» RawDataStreamClient

«aapProvidedPort»

RawDataStreamClientInterface

+ Connect() + ReadData() + Shutdown() + WriteData()

<span id="page-51-0"></span>**9.3.1.1.1 Interfaces for raw data streams**

*Name:* RawDataStreamClient

*Technology:* Port interface

*Generated:* No

*Meta-model interface type:*

*Daemon-based:* No

**9.3.1.1 Defined interfaces**

*Responsibili-*

*ties:*

Architecture

stream defined by the instance, and establish a connection to the TCP server.

stream defined by the instance.

from the socket connection for the raw data

data stream defined by the instance. Both, the receiving and the sending part of the socket connection shall be shut down.

socket connection for the raw data stream

from the socket connection for the raw data

data stream defined by the instance. Both the receiving and the sending part of the socket connection shall be shut down.

socket connection for the raw data stream

[RawDataStreamServer](#page-52-0) instance for

incoming connections.

defined by the instance.

stream defined by the instance.

4

*Description:* This interface provides functionality for a client reading and writing binary data

Connect Sets up a socket connection for the raw data

ReadData Requests to read a number of bytes of data

Shutdown Closes the socket connection for the raw

WriteData Requests to write of a number of bytes to the

ReadData Requests to read a number of bytes of data

Shutdown Closes the socket connection for the raw

WaitForConnection Initializes the socket and prepare the

WriteData Requests to write of a number of bytes to the

defined by the instance.

streams over a network connection.

RawDataStreamServerInterface

streams over a network connection.

*Description:* This interface provides functionality for a server reading and writing binary data

53 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Usage:* Public API

<span id="page-52-0"></span>*Name:* RawDataStreamServer

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Operations:*

Architecture

«aapAraComServiceInterface,aapA... VerificationStatus «aapAccessControlled, aapServiceE...

«use» «aapRequiredPort»

«aapProvidedPort»

+ VerificationStatus

holds the verification status.

force to accept or to drop a message with or

authenticator verification result, and to force a specific result allowing additional fault

without performing the verification of authenticator or independent of the

handling in the application.

<span id="page-53-0"></span>**9.3.1.1.2 Interfaces for SecOC**

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByDataId «aapAccessControlled, aapServiceMeth...

«use» «aapRequiredPort»

«aapProvidedPort»

*Name:* VerificationStatus

*Usage:* Public API

*Usage:* Public API

*Technology:* ara::com service interface

*Technology:* ara::com service interface

*Technology:* ara::com service interface

messages.

messages.

*Name:* VerificationStatusConfigurationByDataId

*Name:* VerificationStatusConfigurationByFreshnessId

+ VerifyStatusOverride()

«aapFunctionalCluster» Communication Management

**Figure 9.24: Interfaces for SecOC**

*Description:* This interface provides an event to informed about the verification status of

*Events:* VerificationStatus This event is fired for each verification and

*Description:* This interface provides functionality to control the verification status of

*Operations:* VerifyStatusOverride This service method provides the ability to

5

54 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ VerifyStatusOverride()

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByFreshnessId «aapAccessControlled, aapServiceMethod»

«aapProvidedPort»

«use» «aapRequiredPort»

Adaptive Application

Architecture

force to accept or to drop a message with or

authenticator verification result, and to force a specific result allowing additional fault

without performing the verification of authenticator or independent of the

handling in the application.

4

*Operations:* VerifyStatusOverride This service method provides the ability to

«aapFunctionalCluster» Communication Management

«use»

**Figure 9.25: Interfaces for freshness value management**

CommunicationManagement currently provides no interfaces to other Functional

55 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetRxFreshness Obtain the current freshness value for

GetTxFreshness Obtain the current freshness value for

Initialize Initializes freshness value manager plugin

received messages.

implementation.

transmitted messages.

*Description:* This interface provides functionality for freshness value management.

«aapNativeInterface,aapPlatformExtension» FVM

*Description:* This interface provides functionality to control the verification status of

*Usage:* Public API

<span id="page-54-1"></span>*Name:* FVM

*Operations:*

Clusters.

*Technology:* Native interface *Usage:* Platform extension

**9.3.1.2 Provided interfaces**

messages.

<span id="page-54-0"></span>**9.3.1.1.3 Interfaces for freshness value management**

+ GetRxFreshness() + GetTxFreshness() + Initialize()

Architecture

«aapFunctionalClust... Operating System

establish encrypted connections and generate / verify

read service information from the Manifests.

check access to ara::com service methods, fields, and

establish and control TCP/IP-based network connections.

to create and control Threads used by the

«aapFunctionalClust... Registry

«aapInternal,aapNativeI... Manifest Accessor

«aapFunctionalCluster» Communication Management

+ CheckAccess()

«aapInternal,aapNativeI... PolicyDecisionPoint

«use» «use» «use» «use» «use»

Identity and Access Management

**Figure 9.26: Interfaces required by Communication Management**

CryptoStack Communication Management shall use this interface to

checksums (MAC). [EventReporter](#page-109-1) This interface should be used to report security events. [FVM](#page-54-1) Communication Management shall use this interface to get freshness values. [Logger](#page-43-0) Communication Management shall use this interface to

[Manifest Accessor](#page-126-1) Communication Management shall use this interface to

[OperatingSystemInterface](#page-49-0) Communication Management should use this interface

implementation. [PolicyDecisionPoint](#page-107-0) Communication Management shall use this interface to

TCP/IP Stack Communication Management shall use this interface to

**Table 9.8: Interfaces required by Communication Management**

56 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

events.

log standardized messages.

**9.3.1.3 Required interfaces**

«aapFunctionalClust... Log and Trace

«aapFunctionalClust... Cryptography daemon-based

*Interface Purpose*

«aapAPI,aapNativeInterf... CryptoStack

«aapAPI,aapNativeInterf... Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Architecture

AUTOSAR AP R21-11

«aapInternal» TCP/IP Stack

Network Management provides functionality to request and query the network states for logical network handles, Such network handles can be

> «aapFunctionalCluster» State Management

«aapAraComServiceInterface,aapAPI» NetworkState\_{NetworkHandle}

«use» «aapRequiredPort»

«aapFunctionalCluster» Network Management

«aapProvidedPort»

**Figure 9.27: Interfaces for time base providers**

57 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

NetworkHandle.This interface is intended to be used by StateManagement

NetworkCurrentState Indicates if a PNC / VLAN / Physical Network

NetworkRequestedState Request a PNC / VLAN / Physical Network to

is currently active or not.

get active or to release it.

«aapAccessControlled, aapServiceField»

mapped to physical or partial networks.

daemon-based

+ NetworkCurrentState + NetworkRequestedState

*Description:* This interface provides information about network status per

<span id="page-56-1"></span>*Name:* NetworkState\_{NetworkHandle}

*Technology:* ara::com service interface

only.

*Usage:* Public API

*Fields:*

<span id="page-56-0"></span>**9.3.2 Network Management**

*Category:* Communication

**9.3.2.1 Defined interfaces**

*Short name:* nm

*Daemon-based:* No

*Responsibili-*

*ties:*

*Name:* Network Management

Architecture

«aapFunctionalCluster» State Management

«aapAraComServiceInterface,aapAPI» NetworkState\_{NetworkHandle}

«use» «aapRequiredPort»

«aapFunctionalCluster» Network Management

«aapProvidedPort»

**Figure 9.28: Users of Network Management interfaces**

**Table 9.9: Interfaces provided by Network Management to other Functional Clusters**

«aapFunctionalCluster» Network Management

«use» «use»

**Figure 9.29: Interfaces required by Network Management**

58 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapInternal» TCP/IP Stack

Operating System

«aapAccessControlled, aapServiceField»

daemon-based

+ NetworkCurrentState + NetworkRequestedState

*Interface Requiring functional clusters*

NetworkState\_{NetworkHandle} State Management (see Section [9.2.2\)](#page-36-0)

«aapAPI,aapNativeInterface» Log and Trace::Logger

«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

**9.3.2.2 Provided interfaces**

**9.3.2.3 Required interfaces**

Architecture

*Interface Purpose*

<span id="page-58-0"></span>**9.3.3 Time Synchronization**

*Short name:* tsync

*Daemon-based:* Yes

*Responsibili-*

*ties:*

*Name:* Time Synchronization

*Category:* Communication

**9.3.3.1 Defined interfaces**

tion (see Section [9.3.3.1.2\)](#page-60-0).

<span id="page-58-1"></span>**9.3.3.1.1 Interfaces for time base providers**

[Logger](#page-43-0) Network Management shall use this interface to log

[Manifest Accessor](#page-126-1) Network Management shall use this interface to read

Manifests. TCP/IP Stack Network Management should use this interface to set

**Table 9.10: Interfaces required by Network Management**

Time Synchronization provides synchronized time information in distributed applications. Synchronized time information between different applications and/or Machines is of paramount importance when the correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at an accurate point in time.

The interfaces of Time Synchronization are categorized into interfaces for providing time information (see Section [9.3.3.1.1\)](#page-58-1) and interfaces for consuming time informa-

Time Synchronization defines the [SynchronizedTimeBaseProvider](#page-59-0) and [Offset-](#page-60-1)[TimeBaseProvider](#page-60-1) interfaces to provide time information for a synchronized time base.

59 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

standardized messages.

information about NmNetworkHandles from the

and to determine the status of IP-based networks.

Architecture

«aapPortInterface,aapAPI» Time Synchronization:: OffsetTimeBaseProvider

«use» «aapProvidedPort»

+ RegisterTimeValidationNotification()

+ UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateCorrection() + GetUserData()

+ SetOffsetTime() + SetRateCorrection() + SetUserData()

«aapFunctionalCluster»

**Figure 9.30: Interfaces for time base providers**

SynchronizedTimeBaseProviderInterface

*Description:* Provides access to a synchronized time base. It allows to get the current time

point, the rate deviation, the current status and the received user data.

GetCurrentTime Obtain the current time (regardless of the

GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

registration. SetRateCorrection Set the rate correction that will be applied to time values. SetTime Set a new time value for the clock. Setting a

bus. SetUserData Set the user data of the time base.

60 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

UpdateTime Set a new time value for the clock. The clock

current sync status).

time sync parameters.

Used by time provider applications to receive time sync parameters. A maximum of one notifier can be registered. Every further registration overwrites the current

new time also triggers transmission on the

Used by time provider applications to receive

value is only updated locally, transmission on

the bus will happen in the next cycle.

Adaptive Application

Time Synchronization daemon-based

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseProvider

«use» «aapProvidedPort»

+ RegisterTimeValidationNotification()

+ UnregisterTimeValidationNotification()

RegisterTimeValidationNotifi-

UnregisterTimeValidationNotifi-

+ GetCurrentTime() + GetRateCorrection() + GetUserData()

+ SetRateCorrection() + SetTime() + SetUserData()

+ UpdateTime()

<span id="page-59-0"></span>*Name:* SynchronizedTimeBaseProvider

cation

cation

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

Used by time provider applications to receive time sync parameters. A maximum of one notifier can be registered. Every further registration overwrites the current

Setting a new time also triggers transmission

Used by time provider applications to receive

<span id="page-60-1"></span>*Name:* OffsetTimeBaseProvider

cation

cation

<span id="page-60-0"></span>**9.3.3.1.2 Interfaces for time base consumers**

SynchronizedTimeBaseProviderInterface

RegisterTimeValidationNotifi-

UnregisterTimeValidationNotifi-

is used to determine the status of a synchronized time base.

*Description:* Provides access to the offset time base. It allows to get the current time point, the rate deviation, the current status and the received user data.

GetCurrentTime Get the current time (regardless of the

GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

registration.

on the bus. SetRateCorrection Set the rate correction that will be applied to time values.

time sync parameters.

SetOffsetTime Set a new offset time value for the clock.

SetUserData Set the user data of the time base.

Time Synchronization defines the [SynchronizedTimeBaseConsumer](#page-61-0) interface to retrieve time information for a synchronized time base. [SynchronizedTimeBaseStatus](#page-62-0)

61 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

current sync status).

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

«aapAPI,aapNativeInterface» Time Synchronization:: SynchronizedTimeBaseStatus

+ GetCreationTime() + GetLeapJump() + GetSynchronizationStatus() + GetUserData()

«aapFunctionalCluster»

**Figure 9.31: Interfaces for time base consumers**

SynchronizedTimeBaseConsumerInterface

*Description:* Provides access to the synchronized time base. It allows to get the current time

5

62 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

point, the rate deviation, the current status and the received user data.

GetCurrentTime Obtain the current time (regardless of the

GetRateDeviation Obtain the current rate deviation of the clock. GetTimeWithStatus Obtain a snapshot of the current state of the

RegisterStatusChangeNotifier Register a notifier function which is called if a

registration.

current registration.

current sync status).

created status object.

clock. This includes status flags, clock configuration and the actual time value of the

status flag is changed (i.e. synchronization state, time leap or userdata). A maximum of one notifier can be registered. Every further

Register a notifier function which is called if a

registration overwrites the current

synchronization state is changed. A maximum of one notifier can be registered. Every further registration overwrites the

Adaptive Application

«aapRequiredPort» «use»

Time Synchronization daemon-based

RegisterSynchronizationState-

ChangeNotifier

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseConsumer

«use»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateDeviation()

<span id="page-61-0"></span>*Name:* SynchronizedTimeBaseConsumer

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

Architecture

time leap happened. A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a new time precision snapshot is available. A maximum of one notifier can be registered. Every further registration overwrites the

Synchronization will not do any queuing. If needed it has to be done within the notifier.

Unregister a notifier function which is called

synchronization state, time leap or userdata).

Unregister a notifier function which is called if a synchronization state is changed.

Unregister a notifier function which is called if a new time precision snapshot is available.

Unregister a notifier function for receiving

the jump until the previous object creation is

Used by time consumer applications to receive time sync parameters. A maximum of one notifier can be registered. Every further registration overwrites the current

4

RegisterTimePrecisionMea-

RegisterTimeValidationNotifi-

UnregisterStatusChangeNotifier

UnregisterSynchronizationStat-

UnregisterTimePrecisionMea-

UnregisterTimeValidationNotifi-

*Description:* Represents a snapshot of a time point including its states.

eChangeNotifier

surementNotifier

cation

<span id="page-62-0"></span>*Name:* SynchronizedTimeBaseStatus

*Technology:* Native interface *Usage:* Public API

*Operations:*

surementNotifier

cation

RegisterTimeLeapNotifier Register a notifier function which is called if a

registration.

registration.

UnregisterTimeLeapNotifier Unregister a notifier function which is called

GetCreationTime Obtain the creation time of this object.

GetLeapJump Determine the direction of a leap jump. Only

included. GetSynchronizationStatus Returns the synchronization state when the

GetUserData Returns the user defined data of the time base.

63 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

object was created.

current registration. Time

if a status flag is changed (i.e.

if a time leap happened.

time sync parameters.

Architecture

«aapFunctionalCluster» Adaptive Intrusion Detection System

> «use» «aapRequiredPort»

daemon-based Manager

«aapFunctionalCluster» Time Synchronization

**Figure 9.32: Users of Time Synchronization interfaces**

Section [9.5.3\)](#page-109-0)

**Table 9.11: Interfaces provided by Time Synchronization to other Functional Clusters**

64 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Intrusion Detection System Manager (see

Execution Management (see Section [9.2.1\)](#page-29-1)

Log and Trace (see Section [9.2.3\)](#page-42-0)

Persistency (see Section [9.4.1\)](#page-65-1)

«aapFunctionalClust... Persistency

> «use» «aapRequiredPort»

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

**9.3.3.2 Provided interfaces**

«aapFunctionalClust... Log and Trace

> «use» «aapRequiredPort»

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

SynchronizedTimeBaseConsumer

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

«aapFunctionalClust... Execution Management daemon-based

> «use» «aapRequiredPort»

*Interface Requiring functional clusters*

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

daemon-based

Architecture

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapFunctionalClust... Persistency

persist the last received timestamp to enable a faster

persist the last received timestamp to enable a faster

information about TimeBaseResources as well as their

send and receive raw ethernet packets as required by the

enable supervision of its daemon process by Platform

providers and consumers from the Manifests.

report the state of its daemon process.

**9.3.3.3 Required interfaces**

Operating System

*Interface Purpose*

«aapInternal» Raw Socket API «aapFunctionalCluster»

«use» «use» «use»

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 9.33: Interfaces required by Time Synchronization**

[n/a](#page-68-0) Time Synchronization should use this interface to

[KeyValueStorage](#page-69-0) Time Synchronization should use this interface to

[Logger](#page-43-0) Time Synchronization shall use this interface to log

[Manifest Accessor](#page-126-1) Time Synchronization shall use this interface to read

Raw Socket API Time Synchronization should use this interface to

[SupervisedEntity](#page-113-0) Time Synchronization should use this interface to

standardized messages.

time synchronization protocol.

Health Management

**Table 9.12: Interfaces required by Time Synchronization**

65 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

startup. [ExecutionClient](#page-30-1) Time Synchronization shall use this interface to

startup.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Time Synchronization daemon-based

Architecture

Persistency

non-volatile storage of a Machine.

data using encryption.

running in the context of the same Process.

**Figure 9.34: Overview of Storage and its building blocks**

Persistency provides functionality to store and retrieve information to/from

Persistent data is always private to one Process and is persisted across boot and ignition cycles. There is no mechanism available to share data between different Processes using Persistency to prevent a second path of data exchange besides Communication Management. However, Persistency supports concurrent access from multiple threads of the same application

Persistency offers integrity of the stored data and provides error detection and correction schemes. Persistency also offers confidentiality of the stored

Persistency provides statistics, for example, the number of used resources.

The interfaces of Persistency are categorized into interfaces for file access (see Section [9.4.1.1.1\)](#page-65-2), interfaces for a key-value-based data access (see Section [9.4.1.1.2\)](#page-68-1) and interfaces for general management of persistent data (see Section [9.4.1.1.3\)](#page-70-0).

Persistency provides read and write access to plain files by means of a [FileStor](#page-66-0)[age](#page-66-0) (cf. Figure [9.35\)](#page-66-1). A [FileStorage](#page-66-0) has to be opened using OpenFileStorage. A

66 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[FileStorage](#page-66-0) then provides access to several files using their name.

<span id="page-65-0"></span>**9.4 Storage**

<span id="page-65-1"></span>**9.4.1 Persistency**

*Short name:* per *Category:* Storage *Daemon-based:* No

*Responsibili-*

*ties:*

*Name:* Persistency

**9.4.1.1 Defined interfaces**

<span id="page-65-2"></span>**9.4.1.1.1 Interfaces for file storage**

Architecture

«aapAPI,aapNativeInterface» Persistency::ReadAccessor

+ GetByte() + GetChar() + GetPosition() + GetSize() + IsEof() + MovePosition() + PeekByte() + PeekChar() + ReadBinary() + ReadLine() + ReadText() + SetPosition()

<span id="page-66-1"></span>«aapFunctionalCluster» Persistency

**Figure 9.35: Interfaces for file storage**

GetCurrentFileStorageSize Returns the space in bytes currently

RecoverAllFiles Recovers a [FileStorage](#page-66-0) including all files.

ResetAllFiles Resets a [FileStorage](#page-66-0) including all files.

DeleteFile Deletes a file from this [FileStorage.](#page-66-0)

5

67 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

FileExists Checks if a file exists in this [FileStorage.](#page-66-0)

GetAllFileNames Returns a list of all currently available files of this [FileStorage.](#page-66-0)

occupied by a [FileStorage.](#page-66-0)

*Description:* This interface provides functions to open and manage [FileStorages](#page-66-0).

PersistencyFileStorageInterface

*Description:* This interface provides functions to open and manage files.

OpenFileStorage Opens a [FileStorage.](#page-66-0)

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapPortInterface» Persistency::FileStorage

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

«aapAPI,aapNativeInterface» Persistency + GetCurrentFileStorageSize() + OpenFileStorage(): FileStorage

<span id="page-66-2"></span>*Name:* n/a

*Operations:*

*Technology:* Native interface *Usage:* Public API

<span id="page-66-0"></span>*Name:* FileStorage *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

+ RecoverAllFiles() + ResetAllFiles()

> + RecoverFile() + ResetFile()

Architecture

AUTOSAR AP R21-11

«aapAPI,aapNativeInterface» Persistency::ReadWriteAccessor

+ operator<<() + SetFileSize() + SyncToFile() + WriteBinary() + WriteText()

occupied by the content of a file of this

the file, advancing the current position.

of the file, advancing the current position.

Byte, starting from the current position.

String, advancing the current position

starting from the current position.

4

GetCurrentFileSize Returns the space in bytes currently

RecoverFile Recovers a file of this [FileStorage.](#page-66-0)

*Description:* This interface provides functions to read text and binary data from a file.

<span id="page-67-0"></span>*Name:* ReadAccessor *Technology:* Native interface *Usage:* Public API

*Operations:*

[FileStorage.](#page-66-0)

this [FileStorage.](#page-66-0)

GetFileInfo Returns additional information on a file of

OpenFileReadOnly Opens a file of this [FileStorage](#page-66-0) for reading. OpenFileReadWrite Opens a file of this [FileStorage](#page-66-0) for reading and writing. OpenFileWriteOnly Opens a file of this [FileStorage](#page-66-0) for writing.

ResetFile Resets a file of this [FileStorage](#page-66-0) to its initial content.

GetByte Returns the byte at the current position of

GetChar Returns the character at the current position

GetPosition Returns the current position relative to the

GetSize Returns the current size of a file in bytes. IsEof Checks if the current position is at end of file. MovePosition Moves the current position in the file relative to the origin.

PeekByte Returns the byte at the current position of the file. PeekChar Returns the character at the current position of the file. ReadBinary Reads all remaining bytes into a Vector of

ReadLine Reads a complete line of characters into a

SetPosition Sets the current position relative to the

<span id="page-67-1"></span>68 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

accordingly. ReadText Reads all remaining characters into a String,

beginning of the file.

beginning of the file.

Architecture

effectively removing the current content of

the file beyond this size.

the physical storage.

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

*Name:* ReadWriteAccessor

a file.

<span id="page-68-1"></span>**9.4.1.1.2 Interfaces for key-value storage**

*Technology:* Native interface *Usage:* Public API

[ReadAccessor](#page-67-0)

*Description:* This interface provides functions to read and write text and binary data from / to

SetFileSize Reduces the size of the file to 'size',

WriteBinary Writes binary data to the file. WriteText Writes a string to the file.

operator« Writes a string to the file.

Persistency provides read and write access to data structured as key-value pairs by means of the [KeyValueStorage](#page-69-0) API (cf. Figure [9.36\)](#page-68-2). A [KeyValueStorage](#page-69-0) has to be created by calling OpenKeyValueStorage. A [KeyValueStorage](#page-69-0) then provides access to

Adaptive Application

«use» «use»

<span id="page-68-2"></span>«aapFunctionalCluster» Persistency

<span id="page-68-0"></span>**Figure 9.36: Interfaces for key-value-based data storage**

69 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

data stored for individual keys using the [GetValue](#page-69-1) and [SetValue](#page-69-2) operations.

«aapAPI,aapNativeInterface» Persistency + GetCurrentKeyValueStorageSize() + OpenKeyValueStorage(): KeyValueStorage

+ RecoverKeyValueStorage() + ResetKeyValueStorage()

SyncToFile Triggers flushing of the current file content to

*Extended interface:*

*Operations:*

Architecture

Returns the space in bytes currently occupied by a [KeyValueStorage.](#page-69-0)

[KeyValueStorage](#page-69-0) an re-reads them from the

*Name:* n/a

*Operations:*

*Technology:* Native interface *Usage:* Public API

Size

<span id="page-69-0"></span>*Name:* KeyValueStorage *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Description:* This interface provides functions to open and manage [KeyValueStorages](#page-69-0).

PersistencyKeyValueStorageInterface

*Description:* This interface provides functions to access values associated with keys.

OpenKeyValueStorage Opens a [KeyValueStorage.](#page-69-0) RecoverKeyValueStorage Recovers a [KeyValueStorage.](#page-69-0)

ResetKeyValueStorage Resets a [KeyValueStorage](#page-69-0) to the initial state.

DiscardPendingChanges Discards changed key-value pairs of the

physical storage.

[KeyValueStorage.](#page-69-0)

[KeyValueStorage.](#page-69-0)

[KeyValueStorage.](#page-69-0)

from this [KeyValueStorage.](#page-69-0)

from this [KeyValueStorage.](#page-69-0)

of the [KeyValueStorage](#page-69-0) to the physical

this [KeyValueStorage.](#page-69-0)

GetAllKeys Returns a list of all currently available keys of

<span id="page-69-1"></span>GetValue Returns the value assigned to a key of this

RemoveAllKeys Removes all keys and associated values

RemoveKey Removes a key and the associated value

ResetKey Resets a key of this [KeyValueStorage](#page-69-0) to its initial value.

SyncToStorage Triggers flushing of changed key-value pairs

storage.

<span id="page-69-2"></span>SetValue Stores a key in this [KeyValueStorage.](#page-69-0)

70 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

KeyExists Checks if a key exists in this

RecoverKey Recovers a single key of this

GetCurrentKeyValueStorage-

Architecture

Registers an application data update

Register a recovery reporting callback with

[KeyValueStorages](#page-69-0) by entirely removing their

[KeyValueStorages](#page-69-0) after a new manifest was

callback with Persistency.

Persistency.

content.

installed.

<span id="page-70-0"></span>**9.4.1.1.3 Interfaces for general persistency handling**

Process (cf. Figure [9.37\)](#page-70-1).

<span id="page-70-2"></span>*Name:* n/a

*Operations:*

*Technology:* Native interface *Usage:* Public API

Persistency provides operations for handling and recovery of persistent data of a

Adaptive Application

«aapAPI,aapNativeInterface» Persistency + RegisterApplicationDataUpdateCallback() + RegisterRecoveryReportCallback()

«use»

<span id="page-70-1"></span>«aapFunctionalCluster» Persistency

**Figure 9.37: Interfaces for general persistency handling**

ResetPersistency Resets all [FileStorages](#page-66-0) and

UpdatePersistency Updates all [FileStorages](#page-66-0) and

71 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ ResetPersistency() + UpdatePersistency()

*Description:* This interface provides operations manage persistent data.

RegisterApplicationDataUp-

RegisterRecoveryReportCall-

dateCallback

back

Architecture

«aapFunctionalCluster» Persistency

**Figure 9.38: Users of the FileStorage interfaces**

«aapAPI,aapPortInterface» Persistency::KeyValueStorage

«aapFunctionalClust... State Management

daemon-based

«use» «use» «use» «use»

*Interface Requiring functional clusters*

n/a Diagnostic Management (see Section [9.8.1\)](#page-128-1)

[9.7.1\)](#page-117-0) n/a Diagnostic Management (see Section [9.8.1\)](#page-128-1)

«aapFunctionalCluster» Persistency

**Figure 9.39: Users of the KeyValueStorage interfaces**

5

72 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» Persistency::FileStorage

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

> > «aapFunctionalClust... Execution Management

daemon-based

Update and Configuration Management (see Section

Execution Management (see Section [9.2.1\)](#page-29-1)

«aapFunctionalClust... Diagnostic Management

> «use» «aapRequiredPort»

daemon-based

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

«aapFunctionalClust... Time Synchronization

daemon-based

«aapFunctionalClust... Diagnostic Management

«aapRequiredPort»

+ DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

daemon-based

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

**9.4.1.2 Provided interfaces**

Architecture

AUTOSAR AP R21-11

«aapFunctionalClust... Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

4

[9.7.1\)](#page-117-0) n/a Diagnostic Management (see Section [9.8.1\)](#page-128-1)

[9.7.1\)](#page-117-0) FileStorage Diagnostic Management (see Section [9.8.1\)](#page-128-1)

[9.7.1\)](#page-117-0)

[9.7.1\)](#page-117-0) ReadAccessor Diagnostic Management (see Section [9.8.1\)](#page-128-1)

[9.7.1\)](#page-117-0) ReadWriteAccessor Diagnostic Management (see Section [9.8.1\)](#page-128-1)

[9.7.1\)](#page-117-0)

**Table 9.13: Interfaces provided by Persistency to other Functional Clusters**

73 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

KeyValueStorage

State Management (see Section [9.2.2\)](#page-36-0) Time Synchronization (see Section [9.3.3\)](#page-58-0)

Update and Configuration Management (see Section

Update and Configuration Management (see Section

Update and Configuration Management (see Section

Update and Configuration Management (see Section

Update and Configuration Management (see Section

Update and Configuration Management (see Section

Diagnostic Management (see Section [9.8.1\)](#page-128-1) Execution Management (see Section [9.2.1\)](#page-29-1) State Management (see Section [9.2.2\)](#page-36-0) Time Synchronization (see Section [9.3.3\)](#page-58-0)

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

configuration information from the Manifests.

non-volatile storage provided by the underlying operating

timestamps included in the meta-information of files, e.g.,

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

«aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 9.40: Interfaces required by Persistency**

CryptoStack Persistency uses this interface to ensure confidentiality

[Logger](#page-43-0) Persistency shall use this interface to log standardized messages. [Manifest Accessor](#page-126-1) Persistency shall use this interface to read its

Non-volatile Storage Persistency uses this interface to access the

[SynchronizedTimeBaseConsumer](#page-61-0) Persistency should use this interface to determine

modification timestamp.

**Table 9.14: Interfaces required by Persistency**

Cryptography Identity and Access Management Adaptive Intrusion Detection System Manager

**Figure 9.41: Overview of Security and its building blocks**

74 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

and integrity of the persisted data.

system, for example, a file system.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use»

**9.4.1.3 Required interfaces**

«aapInternal» Non-volatile Storage

«use»

Operating System

<span id="page-73-0"></span>**9.5 Security**

«aapAPI,aapNativeInterf... Cryptography::CryptoStack

«aapFunctionalClust... Cryptography daemon-based

*Interface Purpose*

Architecture

Cryptography provides various cryptographic routines to ensure

Identity and Access Management.

protocols such as TLS and SecOC.

confidentiality of data, to ensure integrity of data (e.g., using hashes), and auxiliary functions for example key management and random number generation. Cryptography is designed to support encapsulation of

security-sensitive operations and decisions in a separate component, such as a Hardware Security Module (HSM). Additional protection of keys and key usage can be provided by constraining keys to particular usages (e.g., decrypt-only), or limiting the availability of keys to individual applications as reported by

Depending on application support, Cryptography can also be used to protect

«aapAPI,aapNativeInt... Serializable + ExportPublicly()

«aapAPI,aapNativeInt... VolatileTrustedContainer + GetIOInterface()

session keys and intermediate secrets when processing cryptographic

The main entry point for using the Cryptography API are the factory functions [Load-](#page-75-0)[CryptoProvider\(\)](#page-75-0) for using cryptographic routines, [LoadKeyStorageProvider\(\)](#page-75-1) for ac-

Adaptive Application

«use» «use» «use» «use»

«aapFunctionalCluster» Cryptography

**Figure 9.42: Common Interfaces of Cryptography**

75 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

cess to the key store, and [LoadX509Provider\(\)](#page-75-2) for X.509 certificate handling.

«aapAPI,aapNativeInt... IOInterface + GetAllowedUsage() + GetCapacity() + GetCryptoObjectType() + GetObjectId() + GetPayloadSize() + GetPrimitiveId() + GetTypeRestriction() + IsObjectExportable() + IsObjectSession() + IsValid() + IsVolatile() + IsWritable()

<span id="page-74-0"></span>**9.5.1 Cryptography**

*Short name:* crypto *Category:* Security *Daemon-based:* Yes

*Responsibili-*

*ties:*

*Name:* Cryptography

**9.5.1.1 Defined interfaces**

**9.5.1.1.1 Common interfaces**

«aapAPI,aapNativeInterface» + GenerateRandomData() + GetSecureCounter() + LoadCryptoProvider() + LoadKeyStorageProvider() + LoadX509Provider()

daemon-based

Architecture

*Name:* n/a

*Operations:*

*Operations:*

*Technology:* Native interface *Usage:* Public API

<span id="page-75-3"></span>*Name:* IOInterface *Technology:* Native interface *Usage:* Public API

*Description:* Interface for saving and loading of security objects.

*Description:* This interface provides the main entry points for using the Cryptograhy API.

GenerateRandomData Generate random data of the requested size. GetSecureCounter Get current value of 128 bit SecureCounter

<span id="page-75-0"></span>LoadCryptoProvider Factory that creates or returns existing single

<span id="page-75-1"></span>LoadKeyStorageProvider Factory that creates or returns an existing

<span id="page-75-2"></span>LoadX509Provider Factory that creates or returns an existing

GetAllowedUsage Return actual allowed key/seed usage flags

GetCapacity Return capacity of the underlying resource. GetCryptoObjectType Return the type of the object referenced by

GetObjectId Return an ID of an object stored to this [IOInterface.](#page-75-3) GetPayloadSize Return size of an object payload stored in

GetPrimitiveId Get vendor specific ID of the primitive.

IsObjectExportable Return the exportable attribute of an

IsObjectSession Return the session (or temporary)

IsWritable Get whether the underlying [KeySlot](#page-97-1) is writable.

<span id="page-75-4"></span>76 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

IsValid Get whether the underlying [KeySlot](#page-97-1) is valid. IsVolatile Return volatility of the underlying buffer.

GetTypeRestriction Return content type restriction.

this [IOInterface.](#page-75-3)

the underlying buffer.

object stored to the container.

attribute of an object as set.

supported by the Crypto Stack.

instance of a specific [CryptoProvider.](#page-77-0)

single instance of the [X509Provider.](#page-99-0)

defined by the key slot prototype for this "Actor" and current content of the container.

single instance of the [KeyStorageProvider.](#page-97-0)

Architecture

importing/exporting objects into this

container.

*Name:* Serializable *Technology:* Native interface *Usage:* Public API

*Description:* Serializable object interface.

*Name:* VolatileTrustedContainer

**9.5.1.1.2 General cryptography interfaces**

*Technology:* Native interface *Usage:* Public API

*Operations:* ExportPublicly Serialize itself publicly.

*Description:* This interface is used for buffering Cryptography API objects in RAM. *Operations:* GetIOInterface Retrieve the [IOInterface](#page-75-3) used for

The [CryptoProvider](#page-77-0) interface provides access to various cryptographic routines. Each

77 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of those routines is managed by specializations of the [CryptoContext](#page-79-0) interface.

Architecture

«aapAPI,aapNativeInterface» CryptoContext + GetCryptoPrimitiveId() + IsInitialized() + MyProvider()

«aapFunctionalCluster» Cryptography

**Figure 9.43: General Cryptography Interfaces**

*Description:* This is a "factory" interface of all supported crypto primitives and a "trusted environment" for internal communications between them.

5

78 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

AllocVolatileContainer Allocate a VolativeTrustedContainer

ConvertToAlgId Convert a common name of crypto algorithm

algorithm ID.

crypto algorithm.

ConvertToAlgName Convert a vendor specific binary algorithm ID

according to directly specified capacity.

to a correspondent vendor specific binary

to a correspondent common name of the

daemon-based

<span id="page-77-0"></span>*Name:* CryptoProvider *Technology:* Native interface *Usage:* Public API

*Operations:*

«aapAPI,aapNativeInterface» CryptoProvider

Adaptive Application

«use» «use»

+ AllocVolatileContainer() + ConvertToAlgId() + ConvertToAlgName() + CreateAuthCipherCtx() + CreateDecryptorPrivateCtx() + CreateEncryptorPublicCtx() + CreateHashDigest() + CreateHashFunctionCtx() + CreateKeyAgreementPrivateCtx() + CreateKeyDecapsulatorPrivateCtx() + CreateKeyDerivationFunctionCtx() + CreateKeyEncapsulatorPublicCtx() + CreateMessageAuthCodeCtx() + CreateMsgRecoveryPublicCtx() + CreateRandomGeneratorCtx() + CreateSigEncodePrivateCtx() + CreateSignature() + CreateSignerPrivateCtx() + CreateStreamCipherCtx() + CreateSymmetricBlockCipherCtx() + CreateSymmetricKeyWrapperCtx() + CreateVerifierPublicCtx() + ExportPublicObject() + ExportSecuredObject() + GeneratePrivateKey() + GenerateSeed() + GenerateSymmetricKey() + GetPayloadStorageSize() + GetSerializedSize() + ImportPublicObject() + ImportSecuredObject() + LoadObject() + LoadPrivateKey() + LoadPublicKey() + LoadSecretSeed() + LoadSymmetricKey()

Architecture

provided components of a hash digest.

Create a key-decapsulator private key context of a key encapsulation mechanism.

Create a key derivation function context.

of a key encapsulation mechanism.

provided components of a digital

signature/MAC or authenticated encryption

Create a symmetric block cipher context.

Create a symmetric key-wrap algorithm

correspondent type and generates the key

it by a new randomly generated value.

Create a key-encapsulator public key context

Create a key-agreement private key context.

4

CreateHashFunctionCtx Create a hash function context.

CreateKeyAgreementPrivateCtx

CreateKeyDecapsulatorPriva-

CreateKeyEncapsulatorPublic-

CreateKeyDerivationFunc-

CreateSymmetricBlockCi-

CreateSymmetricKeyWrap-

pherCtx

perCtx

teCtx

tionCtx

Ctx

CreateAuthCipherCtx Create a symmetric authenticated cipher context. CreateDecryptorPrivateCtx Create a decryption private key context. CreateEncryptorPublicCtx Create an encryption public key context. CreateHashDigest Construct signature object from directly

CreateMessageAuthCodeCtx Create a symmetric message authentication code context.

(AE/AEAD).

CreateSignerPrivateCtx Create a signature private key context. CreateStreamCipherCtx Create a symmetric stream cipher context.

context. CreateVerifierPublicCtx Create a signature verification public key context.

ExportSecuredObject Export a crypto object in a secure manner.

GenerateSeed Generate a random Secret Seed object of

GenerateSymmetricKey Allocate a new symmetric key object and fill

value randomly.

requested algorithm.

GeneratePrivateKey Allocate a new private key context of

ExportPublicObject Export publicly an object.

5

79 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CreateMsgRecoveryPublicCtx Create a message recovery public key context. CreateRandomGeneratorCtx Create a random number generator context. CreateSigEncodePrivateCtx Create a signature encoding private key context. CreateSignature Construct a signature object from directly

Architecture

slot for saving of the object's payload.

an object in specific format.

persistent or volatile storage.

containing instance identification.

initialized and ready to use.

4

GetPayloadStorageSize Return minimally required capacity of a key

GetSerializedSize Return required buffer size for serialization of

ImportPublicObject Import publicly serialized object to a storage location. ImportSecuredObject Import securely serialized object to the

LoadObject Load any crypto object from the [IOInterface](#page-75-3) provided. LoadPrivateKey Load a [PrivateKey](#page-96-0) from the [IOInterface](#page-75-3) provided.

LoadPublicKey Load a [PublicKey](#page-96-1) from the [IOInterface](#page-75-3) provided. LoadSecretSeed Load a [SecretSeed](#page-95-0) from the [IOInterface](#page-75-3) provided. LoadSymmetricKey Load a [SymmetricKey](#page-95-1) from the [IOInterface](#page-75-3) provided.

*Description:* A common interface of a mutable cryptographic context, i.e. that is not bound to

80 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetCryptoPrimitiveId Returns a [CryptoPrimitiveId](#page-94-0) instance

IsInitialized Check if the crypto context is already

MyProvider Get a reference to the [CryptoProvider](#page-77-0) of this context.

<span id="page-79-0"></span>*Name:* CryptoContext *Technology:* Native interface *Usage:* Public API

*Operations:*

a single crypto object.

Architecture

ExtensionService

«aapAPI,aapNativeInterface» BlockService + GetActualIvBitLength() + GetBlockSize() + GetIvSize() + IsValidIvSize()

**9.5.1.1.3 Cryptography context interfaces**

«aapFunctionalCluster» Cryptography

**Figure 9.44: BlockService and CryptoContext Interfaces**

GetActualIvBitLength Get the actual bit-length of an initialization

GetBlockSize Get the block (or internal buffer) size of the base algorithm.

GetIvSize Get default expected size of the initialization vector or nonce.

IsValidIvSize Verify validity of specific initialization vector length.

5

81 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

vector loaded to the context.

CryptoContext

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» StreamCipherCtx

+ CountBytesInCache() + EstimateMaxInputSize() + EstimateRequiredCapacity()

+ FinishBytes() + GetBlockService() + GetTransformation() + IsBytewiseMode() + IsSeekableMode() + ProcessBlocks() + ProcessBytes() + Reset() + Seek() + SetKey() + Start()

daemon-based

[ExtensionService](#page-86-0)

*Description:* Extension meta-information service for block cipher contexts.

<span id="page-80-0"></span>*Name:* BlockService

*Technology:* Native interface *Usage:* Public API

*Name:* StreamCipherCtx

[CryptoContext](#page-79-0)

*Extended interface:*

*Operations:*

*Extended interface:* Architecture

may be processed for filling of an output

output buffer, which is enough for saving a

be not aligned to the block-size boundary).

not aligned to the block-size boundary).

stream of the encryption/decryption gamma.

processing or generation (depending from

4

*Description:* Generalized stream cipher context interface covering all modes of operation.

CountBytesInCache Count number of bytes now kept in the

EstimateRequiredCapacity Estimate minimal required capacity of the

FinishBytes Process the final part of message (that may

GetTransformation Get the kind of transformation configured for

IsBytewiseMode Check the operation mode for the byte-wise property. IsSeekableMode Check if the seek operation is supported in

ProcessBlocks Process initial parts of message aligned to

ProcessBytes Process a non-final part of message (that is

Seek Set the position of the next byte within the

Start Initialize the context for a new data stream

the primitive).

SetKey Set (deploy) a key to the stream cihper

the current mode.

algorithm context.

the block-size boundary.

GetBlockService Get the [BlockService](#page-80-0) instance.

Reset Clear the crypto context.

82 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

context cache. EstimateMaxInputSize Estimate maximal number of input bytes that

buffer without overflow.

result of input data processing.

this context: Encrypt or Decrypt.

*Technology:* Native interface *Usage:* Public API

*Operations:*

Architecture

CryptoContext

«aapAPI,aapNativeInterface» SymmetricBlockCipherCtx + GetCryptoService() + GetTransformation() + ProcessBlock() + ProcessBlocks() + Reset() + SetKey()

GetBlockSize Get block (or internal buffer) size of the base algorithm. GetMaxInputSize Get maximum expected size of the input data block.

GetMaxOutputSize Get maximum possible size of the output data block.

GetCryptoService Get the [CryptoService](#page-82-0) instance.

Reset Clear the crypto context.

83 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

ProcessBlock Encrypt an input block according to the

SetKey Set (deploy) a key to the decryptor private

encryptor configuration.

algorithm context.

«aapFunctionalCluster» Cryptography

**Figure 9.45: CryptoService and CryptoContext Interfaces**

CryptoContext

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» DecryptorPrivateCtx

*Description:* Extension meta-information service for cryptographic contexts.

+ GetCryptoService() + ProcessBlock() + Reset() + SetKey()

CryptoContext

«aapAPI,aapNativeInterface» EncryptorPrivateCtx

<span id="page-82-0"></span>*Name:* CryptoService

*Technology:* Native interface *Usage:* Public API

*Name:* EncryptorPrivateCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Description:* Asymmetric decryption private key context interface.

[ExtensionService](#page-86-0)

+ GetCryptoService() + ProcessBlock() + Reset() + SetKey()

daemon-based

*Extended interface:*

*Operations:*

*Extended interface:*

*Operations:*

Architecture

AUTOSAR AP R21-11

ExtensionService

«aapAPI,aapNativeInterface» CryptoService

+ GetBlockSize() + GetMaxInputSize() + GetMaxOutputSize()

*Name:* DecryptorPrivateCtx

*Name:* SymmetricBlockCipherCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Description:* Asymmetric decryption private key context interface.

*Description:* Interface of a symmetric block cipher context with padding.

GetCryptoService Get the [CryptoService](#page-82-0) instance.

GetCryptoService Get the [CryptoService](#page-82-0) instance.

Reset Clear the crypto context.

84 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetTransformation Get the kind of transformation configured for

ProcessBlock Process (encrypt / decrypt) an input block

ProcessBlocks Process (encrypt / decrypt) input blocks

SetKey Set (deploy) a key to the symmetric

this context: Encrypt or Decrypt.

according to the configuration.

according to the configuration.

algorithm context.

Reset Clear the crypto context.

ProcessBlock Decrypt an input block according to the

SetKey Set (deploy) a key to the decryptor private

decryptor configuration.

algorithm context.

*Extended interface:*

*Operations:*

*Extended interface:*

*Operations:*

Architecture

CryptoContext

«aapAPI,aapNativeInterface» MessageAuthnCodeCtx

+ Check() + Finish() + GetDigest() + GetDigestService() + Reset() + SetKey() + Start() + Update()

«aapFunctionalCluster» Cryptography

**Figure 9.46: DigestService and CryptoContext Interfaces**

GetDigestSize Get the output digest size.

IsFinished Check current status of the stream

IsStarted Check current status of the stream

Compare Compare the calculated digest against an

expected value.

processing: finished or not.

processing: started or not.

expected signature object.

*Description:* Extension meta-information service for digest producing contexts.

CryptoContext

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» HashFunctionCtx

+ Finish() + GetDigest() + GetDigestService() + Start() + Update()

daemon-based

*Extended interface:*

*Operations:*

*Extended interface:*

+ Check() + GetDigest() + GetDigestService() + GetMaxAssociatedDataSize() + GetTransformation() + ProcessConfidentialData()

+ Reset() + SetKey() + Start()

CryptoContext

«aapAPI,aapNativeInterface» AuthCipherCtx

+ UpdateAssociatedData()

<span id="page-84-0"></span>*Name:* DigestService

*Technology:* Native interface *Usage:* Public API

*Name:* AuthCipherCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Description:* Generalized authenticated cipher context interface.

*Operations:* Check Check the calculated digest against an

5

85 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[BlockService](#page-80-0)

Architecture

AUTOSAR AP R21-11

BlockService

«aapAPI,aapNativeInterface» DigestService

+ Compare() + GetDigestSize() + IsFinished() + IsStarted()

this context: Encrypt or Decrypt.

cipher symmetric algorithm context.

processing or generation (depending from

4

Reset Clear the crypto context.

*Name:* HashFunctionCtx

*Technology:* Native interface *Usage:* Public API

*Description:* Hash function interface.

*Name:* MessageAuthnCodeCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

[CryptoContext](#page-79-0)

*Extended interface:*

*Operations:*

*Extended interface:* GetDigest Retrieve the calculated digest. GetDigestService Get the [DigestService](#page-84-0) instance.

GetMaxAssociatedDataSize Get maximal supported size of associated public data. GetTransformation Get the kind of transformation configured for

ProcessConfidentialData Process confidential data and return the result.

SetKey Set (deploy) a key to the authenticated

the primitive).

specified data.

Finish Finish the digest calculation and optionally

GetDigest Get requested part of calculated digest.

Start Initialize the context for a new data stream

primitive).

Update Update the digest calculation context by a

GetDigestService Get the [DigestService](#page-84-0) instance.

5

86 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

produce the "signature" object.

new part of the message.

processing or generation (depending on the

Start Initialize the context for a new data

UpdateAssociatedData Update the digest calculation by the

Architecture

4 *Description:* Keyed message authentication code context interface definition (MAC/HMAC).

*Operations:*

daemon-based

Check Check the calculated digest against an

Finish Finish the digest calculation and optionally

GetDigest Get requested part of calculated digest to

SetKey Set (deploy) a key to the message authn

Start Initialize the context for a new data stream

Update Update the digest calculation context by a

CryptoContext

«aapAPI,aapNativeInterface» SymmetricKeyWrapperCtx + CalculateWrappedKeySize() + GetExtensionService() + GetMaxTargetKeyLength() + GetTargetKeyGranularity()

«use» «use» «use» «use» «use»

Adaptive Application

the primitive).

GetDigestService Get the [DigestService](#page-84-0) instance.

Reset Clear the crypto context.

«aapFunctionalCluster» Cryptography

**Figure 9.47: ExtensionService and CryptoContext Interfaces (1 of 2)**

*Operations:* GetActualKeyBitLength Get actual bit-length of a key loaded to the

5

87 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

context.

+ Reset() + SetKey() + UnwrapConcreteKey() + UnwrapKey() + UnwrapSeed() + WrapKeyMaterial()

CryptoContext

*Description:* Basic meta-information service for all contexts.

«aapAPI,aapNativeInterf... KeyDecapsulatorPrivateCtx + DecapsulateKey() + DecapsulateSeed() + GetEncapsulatedSize() + GetExtensionService() + GetKekEntropy() + Reset() + SetKey()

CryptoContext

<span id="page-86-0"></span>*Name:* ExtensionService *Technology:* Native interface *Usage:* Public API

«aapAPI,aapNativeInterf... KeyEncapsulatorPublicCtx + AddKeyingData() + Encapsulate() + GetEncapsulatedSize() + GetExtensionService() + GetKekEntropy() + Reset() + SetKey()

expected "signature" object.

existing memory buffer.

code algorithm context.

new part of the message.

processing or generation (depending from

CryptoContext

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

«aapAPI,aapNativeInt... RandomGeneratorCtx + AddEntropy() + Generate() + GetExtensionService()

+ Seed() + SetKey()

produce the "signature" object.

Architecture

to the context this extension service is

(according to the key object attributes loaded

(payload) according to RFC 5990 ("keying

4

*Description:* Asymmetric key encapsulation mechanism public key context interface.

Reset Clear the crypto context.

*Description:* Asymmetric key encapsulation mechanism private key context interface.

5

88 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

AddKeyingData Add the content to be encapsulated

data"). Encapsulate Encapsulate the last set keying-data. GetEncapsulatedSize Get fixed size of the encapsulated data block. GetExtensionService Get the [ExtensionService](#page-86-0) instance.

GetKekEntropy Get entropy (bit-length) of the key encryption

SetKey Set (deploy) a key to the key encapsulator

key (KEK) material.

public algorithm context.

*Name:* KeyEncapsulatorPublicCtx

*Name:* KeyDecapsulatorPrivateCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Extended interface:*

*Operations:*

*Extended interface:* GetActualKeyCOUID Get the CryptoObjectUid of the key deployed

attached to.

GetMaxKeyBitLength Get maximum supported key length in bits. GetMinKeyBitLength Get minimal supported key length in bits. IsKeyAvailable Check if a key has been set to this context. IsKeyBitLengthSupported Verify if the specific key length is supported by the context.

to this context).

GetAllowedUsage Get allowed usages of this context

Architecture

subsequent processing (e.g. secure

4

*Operations:*

*Extended interface:*

*Operations:*

*Name:* SymmetricKeyWrapperCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

RFC3394 or RFC5649).

DecapsulateSeed Decapsulate key material.

Reset Clear the crypto context.

*Description:* Context of a symmetric key wrap algorithm (for AES it should be compatible with

Reset Clear the crypto context.

89 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

DecapsulateKey Decapsulate the keying data to be used for

GetEncapsulatedSize Get fixed size of the encapsulated data block. GetExtensionService Get the [ExtensionService](#page-86-0) instance.

GetKekEntropy Get entropy (bit-length) of the key encryption

SetKey Set (deploy) a key to the key decapsulator

CalculateWrappedKeySize Calculate size of the wrapped key in bytes

GetTargetKeyGranularity Get expected granularity of the target key (block size).

SetKey Set (deploy) a key to the symmetric key

UnwrapConcreteKey Execute the "key unwrap" operation for the

UnwrapKey Execute the "key unwrap" operation for the

UnwrapSeed Execute the "key unwrap" operation for the

object.

WrapKeyMaterial Execute the "key wrap" operation for the

GetExtensionService Get the [ExtensionService](#page-86-0) instance. GetMaxTargetKeyLength Get maximum length of the target key

key (KEK) material.

private algorithm context.

from original key length in bits.

supported by the implementation.

provided BLOB and produce a key object of

provided BLOB and produce a key object.

provided BLOB and produce a [SecretSeed](#page-95-0)

wrapper algorithm context.

the expected type.

provided key material.

communication).

Architecture

mixing it with the provided additional entropy.

random sequence of the requested size.

CryptoContext

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

«aapAPI,aapNativeInt... SigEncodePrivateCtx + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey() + SignAndEncode()

*Name:* RandomGeneratorCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Description:* Interface of a random number generator context.

CryptoContext

«aapAPI,aapNativeInterf... KeyAgreementPrivateCtx

+ AgreeKey() + AgreeSeed() + GetExtensionService()

+ Reset() + SetKey()

*Name:* KeyDerivationFunctionCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Description:* Key derivation function interface.

CryptoContext

«aapAPI,aapNativeInterface» KeyDerivationFunctionCtx

+ SetSourceKeyMaterial()

AddEntropy Update the internal state of the RNG by

GetExtensionService Get the [ExtensionService](#page-86-0) instance.

CryptoContext

«aapAPI,aapNativeInt... MsgRecoveryPublicCtx + DecodeAndVerify() + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey()

Adaptive Application

«use» «use» «use» «use» «use»

«aapFunctionalCluster» Cryptography

**Figure 9.48: ExtensionService and CryptoContext Interfaces (2 of 2)**

5

90 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Generate Return an allocated buffer with a generated

Seed Set the internal state of the RNG using the provided seed.

SetKey Set the internal state of the RNG using the provided seed.

*Extended interface:*

*Operations:*

daemon-based

*Extended interface:*

+ Init() + Reset()

+ AddSalt() + AddSecretSalt() + ConfigIterations() + DeriveKey() + DeriveSeed() + GetExtensionService() + GetKeyIdSize() + GetTargetAlgId() + GetTargetAllowedUsage() + GetTargetKeyBitLength()

Architecture

4

*Operations:*

AddSalt Add a salt value stored in a non-secret

ConfigIterations Configure the number of iterations that will

DeriveKey Derive a symmetric key from the provided

DeriveSeed Derive key material (secret seed) from the

GetTargetAlgId Get the symmetric algorithm ID of target key.

GetTargetKeyBitLength Get the bit-length of target (diversified) keys. Init Initialize this context by setting at least the target key ID.

GetExtensionService Get the [ExtensionService](#page-86-0) instance. GetKeyIdSize Get the fixed size of the target key ID

GetTargetAllowedUsage Get allowed key usage of target key.

SetSourceKeyMaterial Set (deploy) key-material to the key

AgreeKey Produce a common symmetric key via

AgreeSeed Produce a common secret seed via

GetExtensionService Get the [ExtensionService](#page-86-0) instance.

SetKey Set (deploy) a key to the key agreement

Reset Clear the crypto context.

91 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Reset Clear the crypto context.

*Description:* Key agreement private key context interface (Diffie Hellman or conceptually

*Name:* KeyAgreementPrivateCtx

similar).

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Extended interface:*

*Operations:*

configuration.

AddSecretSalt Add a secret salt value stored in a

memory region.

[SecretSeed](#page-95-0) object.

be applied by default.

key material and provided context

provided context configuration.

derivation algorithm context.

execution of the key-agreement algorithm

execution of the key-agreement algorithm

between this private key.

between this private key.

private algorithm context.

provided "master" key material and the

required by diversification algorithm.

Architecture

according to the cryptor configuration.

*Name:* MsgRecoveryPublicCtx

*Technology:* Native interface *Usage:* Public API

*Name:* SigEncodePrivateCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

encoding (RSA-like).

[CryptoContext](#page-79-0)

*Description:* A public key context for asymmetric recovery of a short message and its

DecodeAndVerify Process (encrypt / decrypt) an input block

SetKey Set (deploy) a key to the msg recovery public algorithm context.

GetExtensionService Get the [ExtensionService](#page-86-0) instance. GetMaxInputSize Get maximum expected size of the input data block. GetMaxOutputSize Get maximum possible size of the output data block.

Reset Clear the crypto context.

*Description:* A private key context for asymmetric signature calculation and short message

Reset Clear the crypto context.

92 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetExtensionService Get the [ExtensionService](#page-86-0) instance. GetMaxInputSize Get maximum expected size of the input data block. GetMaxOutputSize Get maximum possible size of the output data block.

SetKey Set (deploy) a key to the sig encode private

SignAndEncode Process (encrypt / decrypt) an input block

algorithm context.

according to the cryptor configuration.

signature verification (RSA-like).

*Extended interface:*

*Operations:*

*Extended interface:*

*Operations:*

Architecture

ExtensionService

«aapAPI,aapNativeInterface» SignatureService + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize()

«aapFunctionalCluster» Cryptography

**Figure 9.49: SignatureService and CryptoContext Interfaces**

GetRequiredHashAlgId Get an ID of hash algorithm required by

GetRequiredHashSize Get the hash size required by current

GetSignatureService Get the [SignatureService](#page-92-0) instance.

SetKey Set (deploy) a key to the signer private

Sign Sign a directly provided hash or message value.

algorithm context.

Reset Clear the crypto context.

5

93 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetSignatureSize Get size of the signature value produced and

current signature algorithm.

required by the current algorithm.

signature algorithm.

«aapAPI,aapNativeInterface» VerifierPublicCtx + GetSignatureService()

«use» «use» «use»

Adaptive Application

+ Verify() + VerifyPrehashed()

CryptoContext

daemon-based

<span id="page-92-0"></span>*Name:* SignatureService

*Technology:* Native interface *Usage:* Public API

*Name:* SignerPrivateCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

*Description:* Signature private key context interface.

*Extended interface:*

*Operations:*

*Extended interface:*

*Operations:*

+ Reset() + SetKey() + Sign() + SignPreHashed()

CryptoContext

«aapAPI,aapNativeInterface» SignerPrivateCtx + GetSignatureService()

[ExtensionService](#page-86-0)

*Description:* Extension meta-information service for signature contexts.

Architecture

4

*Name:* VerifierPublicCtx

*Technology:* Native interface *Usage:* Public API

[CryptoContext](#page-79-0)

**9.5.1.1.4 Cryptographic object interfaces**

RestrictedUseObject «aapAPI,aapNat... SecretSeed + Clone() + Jump() + JumpFrom() + Next() + operator ^=()

*Description:* Signature verification public key context interface.

*Extended interface:*

*Operations:*

daemon-based

«aapAPI,aapNativ... CryptoPrimitiveId + GetPrimitiveId() + GetPrimitiveName() SignPreHashed Sign a provided digest value stored in the

GetSignatureService Get the [SignatureService](#page-92-0) instance.

«aapFunctionalCluster» Cryptography

**Figure 9.50: Cryptographic Object Interfaces**

94 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application

«use» «use» «use» «use» «use» «use»

RestrictedUseObject «aapAPI,aapNat... SymmetricKey

Verify Verify signature BLOB by a directly provided

VerifyPrehashed Verify a signature by a digest value stored in

RestrictedUseObject Serializable «aapAPI,aapNativ... PublicKey + CheckKey() + HashPublicKey()

hash or message value.

the hash-function context.

RestrictedUseObject «aapAPI,aapNativ... PrivateKey + GetPublicKey()

hash-function context.

Architecture

CryptoObject Serializable

«aapAPI,aapNativeInt... Signature + GetHashAlgId() + GetRequiredHashSize()

«aapAPI,aapNativeInterf... PublicKey

includes the object's type and UID.

«aapAPI,aapNativeInterf... PrivateKey

**Figure 9.51: Taxonomy of Cryptographic Object Interfaces**

GetCryptoPrimitiveId Return the [CryptoPrimitiveId](#page-94-0) of this object. GetObjectId Return the object's COIdentifier, which

GetPayloadSize Return actual size of the object's payload. HasDependence Return the COIdentifier of the object that this

IsExportable Get the exportability attribute of the crypto object.

IsSession Return the session (or temporary)

Save Save itself to provided [IOInterface](#page-75-3)

object depends on.

attribute of the object.

*Description:* A common interface for all cryptographic objects recognizable by the

<span id="page-94-0"></span>*Description:* A common interface for all objects supporting the usage restriction. *Operations:* GetAllowedUsage Get allowed usages of this object.

95 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterf... SecretSeed

[CryptoProvider.](#page-77-0)

«aapAPI,aapNativeInterf... CryptoObject

«aapAPI,aapNativeInterf... RestrictedUseObject

«aapAPI,aapNativeInterf... SymmetricKey

*Operations:*

*Extended interface:*

<span id="page-94-1"></span>*Name:* CryptoObject *Technology:* Native interface *Usage:* Public API

<span id="page-94-2"></span>*Name:* RestrictedUseObject

*Technology:* Native interface *Usage:* Public API

[CryptoObject](#page-94-1)

Architecture

AUTOSAR AP R21-11

«aapAPI,aapNativeInterface» Serializable

«aapAPI,aapNativeInterf... Signature

from it's current state to specified number of steps, according to "counting" expression defined by a cryptographic algorithm

an initial state to specified number of steps, according to "counting" expression defined by a cryptographic algorithm associated with

to "counting" expression defined by a cryptographic algorithm associated with this

one and save result to this object. If seed sizes in this object and in the source argument are different then only

correspondent number of leading bytes in

this seed object shall be updated.

associated with this object.

*Description:* Common interface for identification of all CryptoPrimitives and their keys &

*Description:* Secret seed object contains a raw bit sequence of specific length (without any

filtering of allowed/disallowed values)!

GetPrimitiveName Get a unified name of the primitive.

Clone Clone this object to new session object. Jump Set value of this seed object as a "jump"

JumpFrom et value of this seed object as a "jump" from

this object. Next Set next value of the secret seed according

object.

5

96 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

operator ˆ= XOR value of this seed object with another

*Operations:* GetPrimitiveId Get vendor specific ID of the primitive.

*Name:* CryptoPrimitiveId *Technology:* Native interface *Usage:* Public API

<span id="page-95-0"></span>*Name:* SecretSeed

*Technology:* Native interface *Usage:* Public API

<span id="page-95-1"></span>*Name:* SymmetricKey

*Technology:* Native interface

[RestrictedUseObject](#page-94-2)

*Extended interface:*

*Extended interface:*

*Operations:*

parameters.

[RestrictedUseObject](#page-94-2)

Architecture

4

*Usage:* Public API

<span id="page-96-1"></span>*Name:* PublicKey

<span id="page-96-0"></span>*Name:* PrivateKey

*Name:* Signature

*Technology:* Native interface *Usage:* Public API

*Technology:* Native interface *Usage:* Public API

*Technology:* Native interface *Usage:* Public API

*Extended interface:*

*Extended interface:*

*Extended interface:*

*Operations:*

*Description:* Symmetric Key interface.

[RestrictedUseObject](#page-94-2) [Serializable](#page-75-4)

*Operations:* CheckKey Check the key for its correctness.

*Operations:* GetPublicKey Get the public key correspondent to this

*Description:* This interface is applicable for keeping the Digital Signature, Hash Digest, (Hash-based) Message Authentication Code (MAC/HMAC).

97 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

HashPublicKey Calculate hash of the public key value.

private key.

GetHashAlgId Get an ID of hash algorithm used for this

GetRequiredHashSize Get the hash size required by current

signature object production.

signature algorithm.

*Description:* General asymmetric public key interface.

[RestrictedUseObject](#page-94-2)

*Description:* Generalized asymmetric private key interface.

[CryptoObject](#page-94-1) [Serializable](#page-75-4)

Architecture

«aapAPI,aapNativeInterface» UpdatesObserver «aapCallbackMethod» + OnUpdate()

«use»

[UpdatesObserver](#page-98-0) for key slots.

transaction in storage.

**9.5.1.1.5 Cryptographic key handling interfaces**

«aapAPI,aapNativeInterface» KeyStorageProvider + BeginTransaction() + CommitTransaction() + GetRegisteredObserver() + LoadKeySlot() + RegisterObserver() + RollbackTransaction() + UnsubscribeObserver()

«use»

daemon-based

<span id="page-97-0"></span>*Name:* KeyStorageProvider *Technology:* Native interface *Usage:* Public API

*Operations:*

<span id="page-97-1"></span>*Name:* KeySlot

*Generated:* No

*Meta-model interface type:*

*Technology:* Port interface

*Usage:* Public API

CryptoKeySlot

*Description:* Key Storage Provider interface.

«aapFunctionalCluster» Cryptography

**Figure 9.52: Cryptographic Key Handling Interfaces**

BeginTransaction Begin new transaction for key slots update.

RegisterObserver Register an [UpdatesObserver](#page-98-0) for key slots. RollbackTransaction Rollback all changes executed during the

UnsubscribeObserver Unregister an [UpdatesObserver](#page-98-0) from key slots.

CommitTransaction Commit changes of the transaction to storage.

GetRegisteredObserver Get the currently registered

5

98 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

LoadKeySlot Load a key slot.

«aapAPI,aapPortInterface» KeySlot

«use» «aapRequiredPort»

Adaptive Application

+ Clear() + GetContentProps() + GetPrototypedProps() + IsEmpty() + MyProvider() + Open() + SaveCopy()

Architecture

4

Clear Clear the content of this key slot.

IsEmpty Check the slot for emptiness.

*Operations:* OnUpdate This method is called if the content of the

99 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetContentProps Get an actual properties of a content in the key slot. GetPrototypedProps Get the prototyped properties of the key slot.

MyProvider Retrieve the instance of the [CryptoProvider](#page-77-0)

Open Open this key slot and return an [IOInterface](#page-75-3) to its content.

SaveCopy Save the content of a provided source

that owns this [KeySlot.](#page-97-1)

[IOInterface](#page-75-3) to this key slot.

specified slots was changed.

*Description:* Key slot interface enables access to a physical key-slot.

*Operations:*

<span id="page-98-0"></span>*Name:* UpdatesObserver *Technology:* Native interface *Usage:* Public API

*Description:* Interface for observing updates on key slots.

Architecture

«aapAPI,aapNativeInterface» X509CustomExtensionsParser

«use»

+ OnBitString() + OnBool() + OnGeneralizedTime() + OnIa5String() + OnInteger() + OnNull() + OnOctetString() + OnOid() + OnParsingEnd() + OnPrintableString() + OnSequenceEnd() + OnSequenceStart() + OnSetEnd() + OnSetStart() + OnUtcTime() + OnUtf8String()

Adaptive Application

**9.5.1.1.6 X.509 certificate handling interfaces**

+ BuildDn() + CheckCertStatus() + CheckCertStatusOnline() + CleanupVolatileStorage() + CountCertsInChain() + CreateCertSignRequest() + CreateEmptyDn() + CreateEmptyExtensions() + CreateOcspRequest() + DecodeDn() + FindCertByDn() + FindCertByKeyIds() + FindCertBySn() + Import() + ImportCrl() + LoadCertificate() + ParseCert() + ParseCertChain() + ParseCertSignRequest() + ParseCustomCertExtensions() + ParseOcspResponse() + Remove() + SendRequest() + SetAsRootOfTrust() + SetPendingStatus() + UpdateCrlOnline() + VerifyCert() + VerifyCertChain()

«aapAPI,aapNativeInterface» X509Provider

«use»

«aapFunctionalCluster» Cryptography

**Figure 9.53: X.509 Certificate Handling Interfaces**

*Description:* X.509 Provider interface supporting two internal storage types: volatile (or

BuildDn Create completed X.500 Distinguished

CheckCertStatusOnline Check certificate status via On-line

5

100 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CleanupVolatileStorage Cleanup the volatile certificates storage.

representation.

OCSP response.

CheckCertStatus Check certificate status by directly provided

Name structure from the provided string

Certificate Status Protocol (OCSP).

daemon-based

session) and persistent.

<span id="page-99-0"></span>*Name:* X509Provider *Technology:* Native interface *Usage:* Public API

*Operations:*

Architecture

certificate chain represented by a single

from the provided serialized format.

Delta CRL from a memory BLOB.

certificate and create its instance.

correspondent interface instance.

certificate chain and create their instances.

storage (volatile or persistent) and destroy it.

CSR that means that the CSR already sent

locally stored CA certificates and CRLs only.

Delta CRL via on-line connection.

save it to volatile or persistent storage.

Distinguished Names (DN).

4

CountCertsInChain Count number of certificates in a serialized

BLOB. CreateCertSignRequest Create certification request for a private key

CreateEmptyDn Create an empty X.500 Distinguished Name (DN) structure. CreateEmptyExtensions Create an empty X.509 Extensions structure.

certificate(s). DecodeDn Decode X.500 Distinguished Name structure

FindCertByDn Find a certificate by the subject and issuer

FindCertByKeyIds Find a certificate by its SKID & AKID. FindCertBySn Find a certificate by its serial number and issue DN. Import Import the certificate to volatile or persistent storage. ImportCrl Import Certificate Revocation List (CRL) or

LoadCertificate Load a certificate from the persistent

ParseCert Parse a serialized representation of the

ParseCertChain Parse a serialized representation of the

ParseCertSignRequest Parse a certificate signing request (CSR)

ParseOcspResponse Parse serialized OCSP response and create

SendRequest Send prepared certificate request to CA and

SetAsRootOfTrust Set specified CA certificate as a "root of trust". SetPendingStatus Set the "pending" status associated to the

to CA. UpdateCrlOnline Get Certificate Revocation List (CRL) or

VerifyCert Verify status of the provided certificate by

5

101 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

ParseCustomCertExtensions Parse the custom X.509 extensions.

Remove Remove specified certificate from the

certificate storage.

provided by the user.

CreateOcspRequest Create OCSP request for specified

loaded to the context.

Architecture

chain by locally stored CA certificates and

4

*Description:* X.509 custom extensions parser. This callback interface is to be implemented

<span id="page-101-0"></span>*Name:* X509CustomExtensionsParser

by an application.

*Technology:* Native interface *Usage:* Public API

*Operations:*

VerifyCertChain Verify status of the provided certification

OnBitString Called when a bit string is encountered. OnBool Called when a boolean is encountered. OnGeneralizedTime Called when a generalized time is

encountered. OnIa5String Called when an IA5 string is encountered. OnInteger Called when an integer is encountered. OnNull Called when a NULL is encountered.

OnOctetString Called when an octet string is encountered.

encountered.

OnUtcTime Called when a UTC time is encountered.

OnUtf8String Called when an UTF8 string is encountered.

OnOid Called when an oid is encountered. OnParsingEnd Called when the parsing is completed.

OnPrintableString Called when a printable string is

OnSequenceEnd Called when a sequence ends. OnSequenceStart Called when a sequence starts.

OnSetEnd Called when a set ends. OnSetStart Called when a set starts.

102 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CRLs only.

Architecture

X509Object «aapAPI,aa... X509DN + GetAttribute() + GetDnString() + SetAttribute() + SetDn()

X509Object «aapAPI,aa... X509Extensions + Count()

«aapFunctionalCluster» Cryptography

**Figure 9.54: X.509 Certificate Object Interfaces**

«aapAPI,aapNativeI... X509Object

«aapAPI,aapNativeI... X509DN

**Figure 9.55: Taxonomy of X.509 Certificate Object Interfaces**

5

103 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

BasicCertInfo

«aapAPI,aapNativeInterface» CertSignRequest + ExportASN1CertSignRequest()

Adaptive Application

«use» «use» «use» «use» «use» «use» «use»

+ GetSignature() + Verify() + Version()

BasicCertInfo «aapAPI,aap... Certificate + AuthorityKeyId() + EndTime() + GetFingerprint() + GetStatus() + IsRoot() + IssuerDn() + SerialNumber() + StartTime() + SubjectKeyId() + VerifyMe() + X509Version()

> «aapAPI,aapNativeI... OcspResponse

daemon-based

X509Object «aapAPI,... OcspRequest + Version()

X509Object «aapAPI,... OcspResponse + Version()

«aapAPI,aapNativeI... OcspRequest

*Name:* OcspRequest

*Technology:* Native interface *Usage:* Public API

X509Object

*Description:* On-line Certificate Status Protocol Request.

*Extended interface:* Architecture

Serializable

«aapAPI,aapNativeInt... X509PublicKeyInfo + GetAlgorithmId() + GetPublicKey() + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize() + IsSameKey()

AUTOSAR AP R21-11

«aapAPI,aapNativeI... BasicCertInfo

«aapAPI,aapNativeI... X509PublicKeyInfo

«aapAPI,aapNativeI... CertSignRequest

«aapAPI,aapPortInt... Certificate

«aapAPI,aapNativeI... X509Extensions

«aapAPI,aapNativeI... Serializable

AuthorityKeyIdentifier of this

SubjectKeyIdentifier of this certificate.

4 *Operations:* Version Get version of the OCSP request format.

*Operations:* Version Get version of the OCSP response format.

AuthorityKeyId Get the DER encoded

certificate.

certificate. IsRoot Check whether this certificate belongs to a root CA.

EndTime Get the NotAfter of the certificate. GetFingerprint Calculate a fingerprint from the whole certificate.

GetStatus Return last verification status of the

SerialNumber Get the serial number of this certificate. StartTime Get the NotBefore of the certificate.

X509Version Get the X.509 version of this certificate object.

IssuerDn Get the issuer certificate DN.

VerifyMe Verify signature of the certificate.

SubjectKeyId Get the DER encoded

104 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Name:* OcspResponse

*Technology:* Native interface *Usage:* Public API

*Name:* Certificate

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

X509Object

BasicCertInfo

*Description:* X.509 Certificate interface.

CryptoCertificate

*Description:* On-line Certificate Status Protocol Response.

*Extended interface:*

*Extended interface:*

*Meta-model interface type:*

*Operations:*

Architecture

ExportASN1CertSignRequest Export this certificate signing request in DER

GetSignature Return signature object of the request. Verify Verifies self-signed signature of the

Version Return format version of the certificate request.

*Operations:* Count Count number of elements in the sequence.

GetAttribute Get a DN attribute.

SetAttribute Set a DN attribute.

105 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetDnString Get the whole Distinguished Name (DN) as a single string.

SetDn Set whole Distinguished Name (DN) from a single string.

encoded ASN1 format.

certificate request.

*Name:* CertSignRequest

*Technology:* Native interface *Usage:* Public API

*Name:* X509Extensions

*Technology:* Native interface *Usage:* Public API

*Name:* X509DN

*Technology:* Native interface *Usage:* Public API

X509Object

*Description:* Interface of X.509 Extensions.

X509Object

*Description:* Interface of X.509 Distinguished Name (DN).

BasicCertInfo

*Description:* Certificate Signing Request (CSR) object interface.

*Extended interface:*

*Operations:*

*Extended interface:*

*Extended interface:*

*Operations:*

Architecture

GetAlgorithmId Get the CryptoPrimitiveId instance of this class. GetPublicKey Get public key object of the subject. GetRequiredHashAlgId Get an ID of hash algorithm required by

GetRequiredHashSize Get the hash size required by current

«aapAPI,aapNativeInterface» CryptoStack

«use» «use» «use»

UCM Subordinate

«aapFunctionalCluster» Cryptography

**Figure 9.56: Users of the Cryptography interfaces**

**Table 9.15: Interfaces provided by Cryptography to other Functional Clusters**

106 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetSignatureSize Get size of the signature value produced and

IsSameKey Verify the sameness of the provided and kept public keys.

current signature algorithm.

required by the current algorithm.

«aapFunctionalClust... Communication Management

Communication Management (see Section [9.3.1\)](#page-50-1)

Update and Configuration Management (see Section

Persistency (see Section [9.4.1\)](#page-65-1)

signature algorithm.

*Name:* X509PublicKeyInfo

*Technology:* Native interface *Usage:* Public API

**9.5.1.2 Provided interfaces**

daemon-based

*Interface Requiring functional clusters*

[9.7.1\)](#page-117-0)

«aapFunctionalCluster» Persistency

[Serializable](#page-75-4)

*Description:* X.509 Public Key Information interface.

*Extended interface:*

*Operations:*

CryptoStack

Architecture

«aapAPI,aapPortInterf... SupervisedEntity + ReportCheckpoint()

«use» «use»

«aapFunctionalCl... Platform Health Management daemon-based

configuration information from the Manifests.

«aapFunctionalCluster» Cryptography

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterf... Logger

«aapRequiredPort» «use»

«aapFunctionalClust... Log and Trace

**Figure 9.57: Interfaces required by Cryptography**

[EventReporter](#page-109-1) This interface should be used to e.g., report attempts to

[Logger](#page-43-0) Cryptography shall use this interface to log standardized messages. [Manifest Accessor](#page-126-1) Cryptography shall use this interface to read its

[PolicyDecisionPoint](#page-107-0) Cryptography shall use this interface to check access to certificates. [SupervisedEntity](#page-113-0) Cryptography should use this interface for supervision

[UpdatesObserver](#page-98-0) Cryptography uses this interface to notify when a key has been updated. [X509CustomExtensionsParser](#page-101-0) Cryptography uses this interface for propagating parser

**Table 9.16: Interfaces required by Cryptography**

5

107 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

events.

change root certificates.

of its daemon process(es).

**9.5.1.3 Required interfaces**

daemon-based

+ CheckAccess()

«aapFunctionalCluster» Identity and Access Management

*Interface Purpose*

<span id="page-106-0"></span>**9.5.2 Identity and Access Management**

*Short name:* iam

*Name:* Identity and Access Management

«aapInternal,aapNativeInterf... PolicyDecisionPoint

Architecture

authorization policies (Grant) before issuing

an access decision.

4

«aapFunctionalCluster» Identity and Access Management

**Figure 9.58: Interfaces of Identity and Access Management**

*Description:* This interface serves Policy Enforcement Points with authorization decisions. *Operations:* CheckAccess Evaluates an access request against the

108 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ CheckAccess()

«aapInternal,aapNativeInterface» PolicyDecisionPoint

Identity and Access Management checks access to resources of the AUTOSAR Adaptive Platform, for example, on Service Interfaces and Functional Clusters. Identity and Access Management hereby introduces access control for Adaptive Applications and protection against privilege escalation in case of attacks. In addition, Identity and Access Management enables integrators to verify access on resources requested by Adaptive Applications in advance during deployment.

*Category:* Security *Daemon-based:* No

**9.5.2.1 Defined interfaces**

<span id="page-107-0"></span>*Name:* PolicyDecisionPoint *Technology:* Native interface

*Usage:* Internal

*Responsibili-*

*ties:*

Architecture

«aapFunctionalClust... Diagnostic Management

daemon-based

Communication Management (see Section [9.3.1\)](#page-50-1)

Diagnostic Management (see Section [9.8.1\)](#page-128-1)

«aapInternal,aapNativeI... Manifest Accessor

«aapFunctionalClust... Registry

Cryptography (see Section [9.5.1\)](#page-74-0)

«aapFunctionalCluster» Identity and Access Management

**Figure 9.59: Users of the Identity and Access Management interfaces**

**Table 9.17: Interfaces provided by Identity and Access Management to other Functional**

«aapFunctionalCluster» Identity and Access Management

«use» «use»

**Figure 9.60: Interfaces required by Identity and Access Management**

109 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

*Interface Requiring functional clusters*

«aapInternal,aapNativeInterface» PolicyDecisionPoint

«use» «use» «use»

«aapFunctionalClust... Cryptography

daemon-based

**9.5.2.2 Provided interfaces**

PolicyDecisionPoint

**9.5.2.3 Required interfaces**

**Clusters**

+ CheckAccess()

«aapFunctionalClust... Communication Management

Architecture

*Interface Purpose*

<span id="page-109-0"></span>**9.5.3 Adaptive Intrusion Detection System Manager**

*Name:* Adaptive Intrusion Detection System Manager

daemon-based

SecurityEventDefinition

+ ReportEvent()

functionality to report security events.

«aapPortInterface,aapAPI» EventReporter

*Short name:* idsm *Category:* Security *Daemon-based:* Yes

**9.5.3.1 Defined interfaces**

<span id="page-109-1"></span>*Name:* EventReporter *Technology:* Port interface

*Generated:* No

*Meta-model interface type:*

*Responsibili-*

*ties:*

[EventReporter](#page-109-1) This interface should be used to e.g., report denied access. [Logger](#page-43-0) Identity and Access Management shall use this

[Manifest Accessor](#page-126-1) Identity and Access Management should use this

Adaptive Intrusion Detection System Manager provides

«aapNativeInterface,aapAPI» + RegisterTimestampProvider()

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

**Figure 9.61: Interfaces of Adaptive Intrusion Detection System Manager**

5

110 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Adaptive Application

«use» «use»

Manifests. **Table 9.18: Interfaces required by Identity and Access Management**

interface to log standardized messages.

interface to access Grant information modeled in the

Architecture

Adaptive Intrustion Detection

to the Adaptive Intrustion Detection System Manager.

> «aapFunctionalClust... Identity and Access Management

Communication Management (see Section [9.3.1\)](#page-50-1)

Identity and Access Management (see Section [9.5.2\)](#page-106-0)

Cryptography (see Section [9.5.1\)](#page-74-0)

System Manager.

4

*Description:* This interface is used to report security events to the Adaptive Intrustion

*Operations:* ReportEvent Create a new security event at the

*Description:* Provides functionality to register a timestamp provider with the Adaptive Intrustion Detection System Manager.

*Operations:* RegisterTimestampProvider Register a callback for providing timestamps

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

**Figure 9.62: Users of the Adaptive Intrusion Detection System Manager interfaces**

**Table 9.19: Interfaces provided by Adaptive Intrusion Detection System Manager to other**

111 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapPortInterface,aapAPI» EventReporter

«use» «use» «use»

«aapFunctionalClust... Communication Management

Detection System Manager.

*Usage:* Public API

*Name:* n/a

*Technology:* Native interface *Usage:* Public API

**9.5.3.2 Provided interfaces**

EventReporter

**Functional Clusters**

daemon-based

*Interface Requiring functional clusters*

+ ReportEvent()

«aapFunctionalClust... Cryptography daemon-based

Architecture

«aapInternal» TCP/IP Stack

Operating System

«aapFunctionalCluster» Adaptive Intrusion Detection System Manager

> «aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

shall use this interface to log standardized messages.

shall use this interface to propagate qualified security

shall use this interface to determine timestamps of security

**Figure 9.63: Interfaces required by Adaptive Intrusion Detection System Manager**

[Logger](#page-43-0) Adaptive Intrusion Detection System Manager

[SynchronizedTimeBaseConsumer](#page-61-0) Adaptive Intrusion Detection System Manager

TCP/IP Stack Adaptive Intrusion Detection System Manager

**Table 9.20: Interfaces required by Adaptive Intrusion Detection System Manager**

Platform Health Management

**Figure 9.64: Overview of Safety and its building blocks**

112 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

events via the IDS protocol.

events.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use» «use»

**9.5.3.3 Required interfaces**

daemon-based

+ GetCurrentTime() + GetRateDeviation()

daemon-based

<span id="page-111-0"></span>**9.6 Safety**

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

*Interface Purpose*

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

Architecture

Platform Health Management performs (aliveness, logical, and deadline) supervision of Processes in safety-critical setups and reports failures to State Management. Platform Health Management also controls the Watchdog that in turn supervises the Platform Health Management. An Alive Supervision checks that a supervised entity is not running too frequently and not too rarely. A Deadline Supervision checks that steps in a supervised entity are executed within the configured minimum and maximum time. A Logical Supervision checks that the control flow during execution matches the designed control flow. All types of supervision can be used independently and are performed based on reporting of Checkpoints by the

State Management and Execution Management are the fundamental Functional Clusters of the AUTOSAR Adaptive Platform and need to run and work properly in any case. Therefore, Platform Health Management shall always supervise the corresponding Processes for State Management and Execution Management. Supervision failures in these Processes shall be recovered by a reset of the Machine because the normal way of error recovery (via State Management and Execution Management) is no

The interfaces of Platform Health Management are categorized into interfaces for supervision (see Section [9.6.1.1.1\)](#page-112-1), interfaces for performing recovery actions (see Section [9.6.1.1.2\)](#page-113-1), and interfaces for hardware watchdog handling (see Section

Processes that are supervised by Platform Health Management shall report via the [SupervisedEntity](#page-113-0) interface when they have reached a certain checkpoint in their control flow (see Figure [9.65\)](#page-113-2). Platform Health Management independently monitors that all checkpoints configured in the Manifest have been reached in time and

113 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-112-0"></span>**9.6.1 Platform Health Management**

*Short name:* phm *Category:* Safety *Daemon-based:* Yes

*Responsibili-*

*ties:*

*Name:* Platform Health Management

supervised entity.

longer reliable.

**9.6.1.1 Defined interfaces**

<span id="page-112-1"></span>**9.6.1.1.1 Interfaces for supervision**

in the expected order (depending on the type of supervision).

[9.6.1.1.3\)](#page-114-0).

Architecture

<span id="page-113-2"></span>«aapFunctionalCluster» Platform Health Management

**Figure 9.65: Interfaces for supervision**

*Description:* This interface provides functions to report checkpoints to Platform Health

Platform Health Management defines the [RecoveryAction](#page-113-3) API to trigger a recov-

«aapFunctionalCluster» State Management

«aapPortInterface,aapAPI» Platform Health Management:: RecoveryAction + GetGlobalSupervisionStatus()

«aapProvidedPort»

daemon-based

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

«aapFunctionalCluster» Platform Health Management

«use»

**Figure 9.66: Interfaces for recovery**

<span id="page-113-3"></span>114 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-113-4"></span>daemon-based

*Operations:* ReportCheckpoint Reports an occurrence of a checkpoint.

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapProvidedPort»

Adaptive Application

daemon-based

PhmSupervisedEntityInterface

<span id="page-113-0"></span>*Name:* SupervisedEntity *Technology:* Port interface

<span id="page-113-1"></span>**9.6.1.1.2 Interfaces for recovery**

Management.

ery action in case a supervision failed (see Figure [9.66\)](#page-113-4).

*Generated:* No

*Usage:* Public API

*Meta-model interface type:* + ReportCheckpoint()

Architecture

the supervised entity belongs to.

[RecoveryAction::RecoveryHandler](#page-114-1)

[RecoveryAction::RecoveryHandler](#page-114-1)

Health Management upon a supervision failure. The handler invocation needs to be enabled before using [RecoveryAction::Offer.](#page-114-2)

*Name:* RecoveryAction *Technology:* Port interface

PhmRecoveryActionInterface

*Description:* This interface provides functions to control triggering of recovery actions, to

determine the status of the supervision and a callback to perform recovery. GetGlobalSupervisionStatus Returns the status of global supervision that

<span id="page-114-1"></span>RecoveryHandler Callback to be invoked by Platform

Platform Health Management defines the [WatchdogInterface](#page-114-3) extension API to in-

Watchdog

«aapFunctionalCluster» Platform Health Management

«use»

**Figure 9.67: Interfaces for watchdog handling**

5

115 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapNativeInterface,aapPlatformExtension» Platform Health Management::WatchdogInterface

<span id="page-114-4"></span>daemon-based

+ AliveNotification() + FireWatchdogReaction()

<span id="page-114-2"></span>Offer Enables potential invocations of the callback

StopOffer Disables potential invocations of the callback

*Generated:* No

*Usage:* Public API

<span id="page-114-0"></span>**9.6.1.1.3 Interfaces for watchdog handling**

<span id="page-114-3"></span>*Name:* WatchdogInterface *Technology:* Native interface *Usage:* Platform extension

teract with the hardware watchdog (see Figure [9.67\)](#page-114-4).

*Meta-model interface type:*

*Operations:*

Architecture

Management in configurable cycle time. Note: This time might differ from the cycle time of triggering the "real" hardware watchdog. If Platform Health

Management does not report aliveness in configured time, [WatchdogInterface](#page-114-3) shall

> «aapFunctionalClust... Time Synchronization

> > «use» «aapRequiredPort»

daemon-based

initiate watchdog reaction.

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

4

«aapFunctionalCluster» Platform Health Management

**Figure 9.68: Users of the SupervisedEntity interface**

Cryptography (see Section [9.5.1\)](#page-74-0)

Diagnostic Management (see Section [9.8.1\)](#page-128-1) Execution Management (see Section [9.2.1\)](#page-29-1) State Management (see Section [9.2.2\)](#page-36-0) Time Synchronization (see Section [9.3.3\)](#page-58-0)

Update and Configuration Management (see Section

«aapAPI,aapPortInterface» SupervisedEntity

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

AliveNotification Called cyclically by Platform Health

FireWatchdogReaction Initiates an error reaction of the hardware watchdog.

*Description:* This interface provides functions to control the hardware watchdog.

«aapFunctionalClust... Execution Management daemon-based

> «use» «aapRequiredPort»

*Interface Requiring functional clusters*

[9.7.1\)](#page-117-0)

**Table 9.21: Interfaces provided by Platform Health Management to other Functional Clus-**

116 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Operations:*

**9.6.1.2 Provided interfaces**

«aapFunctionalClust... State Management daemon-based

> «aapFunctionalClust... Cryptography

> > «use» «aapRequiredPort»

daemon-based

daemon-based

SupervisedEntity

**ters**

+ ReportCheckpoint()

«use» «aapRequiredPort» Architecture

«aapPortInterface,aapAPI» Platform Health Management:: RecoveryAction + GetGlobalSupervisionStatus()

«use»

«aapFunctionalCluster» State Management

«aapProvidedPort»

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

report the state of its daemon process to Execution

to read information about [SupervisedEntities](#page-113-0) from the

«aapFunctionalCluster» Platform Health Management

«aapAPI,aapNativeInterface» Execution Management::ExecutionClient + ReportExecutionState(ExecutionState): Result

> «aapFunctionalCluster» Execution Management

**Figure 9.69: Interfaces required by Platform Health Management**

[ExecutionClient](#page-30-1) Platform Health Management uses this interface to

Management. [Logger](#page-43-0) Platform Health Management shall use this interface

[Manifest Accessor](#page-126-1) Platform Health Management shall use this interface

trigger failure recovery.

Manifests. [RecoveryAction](#page-113-3) Platform Health Management uses this interface to

[WatchdogInterface](#page-114-3) Platform Health Management uses this interface to

**Table 9.22: Interfaces required by Platform Health Management**

**Figure 9.70: Overview of Configuration and its building blocks**

117 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Update and Configuration Management Registry

to log standardized messages.

control the hardware watchdog.

daemon-based

«use» «use»

**9.6.1.3 Required interfaces**

«aapNativeInterface,aapPlatformExtens... Platform Health Management:: WatchdogInterface

Watchdog

*Interface Purpose*

daemon-based

+ AliveNotification() + FireWatchdogReaction()

<span id="page-116-0"></span>**9.7 Configuration**

Architecture

Update and Configuration Management is responsible for updating, installing, removing and keeping a record of the software on an AUTOSAR

Update and Configuration Management is separated into two main components UCM Master and UCM Subordinate. UCM Subordinate controls the update process on the local Adaptive Platform. UCM Master

Adaptive Platform in a safe and secure way. Hereby, Update and Configuration Management enables to update the software and its

configuration flexibly through over-the-air updates (OTA).

controls an update of the software in the entire vehicle.

The interfaces of Update and Configuration Management are categorized into interfaces for UCM Subordinate (see Section [9.7.1.1.1\)](#page-118-0), interfaces for UCM Master (see Section [9.7.1.1.2\)](#page-120-0), and interfaces for the D-PDU API (see Section [9.7.1.1.3\)](#page-123-0).

118 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-117-0"></span>**9.7.1 Update and Configuration Management**

*Name:* Update and Configuration Management

*Short name:* ucm

*Daemon-based:* Yes

*Responsibili-*

*ties:*

*Category:* Configuration

**9.7.1.1 Defined interfaces**

Architecture

Adaptive Application

Diagnostic Application

«aapAPI,aapAraComServiceInterface» PackageManagement

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceField»

«aapAccessControlled, aapServiceMethod»

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterDescription() + GetSwClusterInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

«use» «aapRequiredPort»

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

> «aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

UCM Subordinate

**Figure 9.71: Interfaces of UCM Subordinate**

*Description:* This interface provides functionality for managing and transferring Software

5

119 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Activate Activates the processed components. Cancel Aborts an ongoing processing of a

DeleteTransfer Delete a transferred Software Package.

Software Package.

daemon-based

*Name:* PackageManagement *Technology:* ara::com service interface

Packages to an UCM.

*Usage:* Public API

*Operations:*

<span id="page-118-0"></span>**9.7.1.1.1 UCM Subordinate**

Architecture

processed Software Packages. It does a

cleanup of all data of the processing including the sources of the Software

Software Clusters on the Adaptive Platform. The returned list includes all Software Clusters that are to be added, updated or removed. The list of changes is extended in the course of processing

Clusters present in the platform.

calling [ProcessSwPackage\(\)\)](#page-119-0) of one or

several Software Packages.

packages were processed.

Package to UCM.

4

Finish Finishes the processing for the current set of

Packages.

GetSwClusterChangeInfo Get a list of pending changes to the set of

GetSwClusterDescription Get the general information of the Software

GetSwClusterInfo Get a list of Software Clusters that are

GetSwPackages Get the Software Packages that available in UCM. GetSwProcessProgress Get the progress of the currently processed

<span id="page-119-0"></span>ProcessSwPackage Process a previously transferred Software Package. RevertProcessedSwPackages Revert the changes done by processing (by

Rollback Rollback the system to the state before the

TransferExit Finish the transfer of a Software Package to UCM. TransferStart Start the transfer of a Software Package.

TransferData Block-wise transfer of a Software

*Fields:* CurrentStatus The current status of the UCM.

120 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

performed by UCM.

Software Packages.

in state kPresent.

Software Package.

GetHistory Retrieve all actions that have been

GetId Get the UCM Instance Identifier.

Architecture

«aapAPI,aapAraComServiceInterface» VehicleStateManager «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

+ SafetyPolicy

+ SafetyState()

«aapProvidedPort» «aapProvidedPort»

<span id="page-120-0"></span>**9.7.1.1.2 UCM Master**

+ RequestedPackage + SafetyState + TransferState

+ AllowCampaign() + CancelCampaign() + DeleteTransfer() + GetCampaignHistory() + GetSwClusterInfo() + GetSwPackages() + SwPackageInventory() + TransferData() + TransferExit() + TransferStart() + TransferVehiclePackage()

daemon-based

*Usage:* Public API

*Operations:*

«aapAPI,aapAraComServiceInterface» VehiclePackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

> «aapAPI,aapAraComServiceInterface» VehicleDriverApplication «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

Adaptive Application

OTA Client Vehicle Driver Interface Vehicle State Manager

«aapAccessControlled, aapServiceMeth...

«aapFunctionalCluster» Update and Configuration Management

UCM Master

**Figure 9.72: Interfaces of UCM Master**

*Description:* This interface provides functionality for managing and transferring Vehicle Packages and Software Packages to UCM Master.

AllowCampaign Allows a new campaign to start.

GetCampaignHistory Retrieve all actions that have been

5

121 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CancelCampaign Aborts an ongoing campaign processing of a

DeleteTransfer Delete a transferred Software Package or

GetSwClusterInfo Get a list of SoftwareClusters that are in state kPresent.

Vehicle Package.

Vehicle Package.

performed by UCM Master.

+ ApprovalRequired + CampaignState + SafetyPolicy + SafetyState

+ AllowCampaign() + CancelCampaign() + DriverApproval() + GetCampaignHistory() + GetSwClusterDescription() + GetSwPackageDescription() + GetSwProcessProgress() + GetSwTransferProgress()

«aapAccessControlled, aapServiceMeth...

«aapProvidedPort»

*Name:* VehiclePackageManagement *Technology:* ara::com service interface

Architecture

of current campaign handled by UCM

Package or Vehicle Package to UCM

or Vehicle Package to UCM Master.

State Manager Adaptive Application.

notification resolution (approve or reject).

Clusters present in the Adaptive Platform.

Software Packages that are part of current campaign handled by UCM Master.

OTA Client perspective.

4

GetSwPackages Get the Software Packages that are part

Master. SwPackageInventory Performs an inventory of all Software Packages.

Master. TransferExit Finish the transfer of a Software Package

TransferStart Start the transfer of a Software Package

RequestedPackage Software Package to be transferred to UCM Master.

*Fields:*

*Name:* VehicleDriverApplication *Technology:* ara::com service interface

*Usage:* Public API

*Operations:*

SafetyState Vehicle state computed by the Vehicle

TransferState The current status of a campaign from an

*Description:* This interface provides functionality to interact with the vehicle driver, for

AllowCampaign Allow a new campaign to start.

DriverApproval Inform UCM Master of the driver's

GetCampaignHistory Retrieve all actions that have been

GetSwPackageDescription Get the general information of the

GetSwProcessProgress Get the progress of the current package processing.

GetSwTransferProgress Get the progress of the current package transfer.

5

122 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CancelCampaign Aborts an ongoing campaign processing of a

GetSwClusterDescription Get the general information of the Software

Vehicle Package.

performed by UCM Master.

example to approve updates.

to UCM Master. TransferVehiclePackage Start the transfer of a Vehicle Package to UCM Master.

TransferData Block-wise transfer of a Software

Architecture

approval from a driver is required at current state based on the Vehicle Package

to be computed by the Vehicle State

State Manager Adaptive Application.

Adaptive Application when safety state is

to be computed by the Vehicle State

Manager Adaptive Application.

Manager Adaptive Application.

4

*Description:* This interface provides functionality for a Vehicle State Manager Adaptive

*Operations:* SafetyState Called by the Vehicle State Manager

*Fields:* SafetyPolicy Safety policy from the Vehicle Package

123 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

*Fields:*

*Name:* VehicleStateManager *Technology:* ara::com service interface

vehicle.

*Usage:* Public API

ApprovalRequired Flag to inform an Adaptive Application if

CampaignState The current status of campaign.

Manifest.

SafetyPolicy Safety policy from the Vehicle Package

SafetyState Vehicle state computed by the Vehicle

Application to inform UCM Master about the safety state and policy of the

changed.

Architecture

«aapFunctionalCluster» Update and Configuration Management

«aapAPI,aapNativeInterface» D-PDU API

«use»

Adaptive Application

Flashing Adapter

D-PDU API

**Figure 9.73: Interfaces of UCM Master**

Update and Configuration Management does not provide any interfaces to

124 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

*Description:* This interface represents the Diagnostic Protocol Data Unit Application Programming Interface. It is not detailed in this document.

<span id="page-123-0"></span>**9.7.1.1.3 D-PDU API**

*Name:* D-PDU API *Technology:* Native interface *Usage:* Public API

**9.7.1.2 Provided interfaces**

other Functional Clusters.

Architecture

«aapAPI,aapPortInterface» FileStorage

«aapRequiredPort»

«use» «use»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

«aapFunctionalClust... Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«use»

«aapFunctionalCluster» Persistency

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

«aapFunctionalCluster» Update and Configuration Management

**Figure 9.74: Interfaces required by Update and Configuration Management**

«aapFunctionalCluster» Update and Configuration Management

UCM Subordinate

**Figure 9.75: Interfaces required by UCM Subordinate**

125 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» ExecutionClient + ReportExecutionState(ExecutionState): Result

«use» «use»

«aapFunctionalCluster» Execution Management

> «aapFunctionalCluster» State Management

«aapProvidedPort»

«aapAraComServiceInterface,aapIn... UpdateRequest «aapAccessControlled, aapService...

«use» «aapRequiredPort»

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

daemon-based

daemon-based

**9.7.1.3 Required interfaces**

«aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

daemon-based

Architecture

AUTOSAR AP R21-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

UCM Master UCM Subordinate

**Figure 9.76: Interfaces required by UCM Master**

[ExecutionClient](#page-30-1) This interface shall be used by the daemon process(es)

[FileStorage](#page-66-0) This interface should be used to store files, for example

[KeyValueStorage](#page-69-0) This interface should be used to store internal state of

[Logger](#page-43-0) Update and Configuration Management shall use

[Manifest Accessor](#page-126-1) Update and Configuration Management shall use

[ReadAccessor](#page-67-0) This interface should be used to store files, for example

126 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

from the Manifests.

downloaded packages. 5

downloaded packages.

inside Update and Configuration Management to report their execution state to Execution Management.

Update and Configuration Management.

this interface to read information about its configuration

this interface to log standardized messages.

«aapProvidedPort»

daemon-based

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterDescription() + GetSwClusterInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

Adaptive Application

«aapProvidedPort»

Flashing Adapter

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

*Interface Purpose*

«aapAPI,aapAraComServiceInterface» PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

Architecture

4 [ReadWriteAccessor](#page-67-1) This interface should be used to store files, for example

[SupervisedEntity](#page-113-0) This interface should be used to supervise the daemon

Management. **Table 9.23: Interfaces required by Update and Configuration Management**

be used by Adaptive Applications directly.

«aapFunctionalClust... Diagnostic Management

daemon-based

«aapFunctionalClust... Network Management

> «aapInternal,aapNativeInterface» Manifest Accessor

**Figure 9.77: Interfaces of Registry**

5

127 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «use» «use» «use»

«aapFunctionalClust... Persistency

«use»

«aapFunctionalClust... Identity and Access Management

«use»

«aapFunctionalClust... Execution Management

«use»

«use» «use»

daemon-based

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «aapFunctionalClust... Log and Trace

«use»

«aapFunctionalClust... Platform Health Management daemon-based

<span id="page-126-0"></span>**9.7.2 Registry**

*Name:* Registry *Short name:* n/a

*Daemon-based:* No

«aapFunctionalClust... Communication Management

«use»

*Responsibili-*

*ties:*

*Category:* Configuration

**9.7.2.1 Defined interfaces**

«aapFunctionalClust... Cryptography

daemon-based

«aapFunctionalCluster» Registry

<span id="page-126-1"></span>*Name:* Manifest Accessor *Technology:* Native interface

downloaded packages.

process(es) of Update and Configuration

The Registry is an internal component of the AUTOSAR Adaptive Platform that provides access the information stored in Manifests. It is not intended to

> «aapFunctionalClust... Time Synchronization

daemon-based

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

«use» «use»

4

*Description:* This interface provides functionality to read information that was modeled in the Manifest(s). This interface is not detailed in this document.

> «aapInternal,aapNativeInterface» Manifest Accessor

**Figure 9.78: Users of the Registry interfaces**

«aapFunctionalClust... Persistency

[9.7.1\)](#page-117-0)

**Table 9.24: Interfaces provided by Registry to other Functional Clusters**

128 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use»

«aapFunctionalClust... Time Synchronization

«use» «use» «use» «use» «use» «use»

«use»

daemon-based

«aapFunctionalClust... Diagnostic Management

daemon-based

*Interface Requiring functional clusters*

«aapFunctionalClust... Identity and Access Management

Communication Management (see Section [9.3.1\)](#page-50-1)

Identity and Access Management (see Section [9.5.2\)](#page-106-0)

Platform Health Management (see Section [9.6.1\)](#page-112-0)

Update and Configuration Management (see Section

Diagnostic Management (see Section [9.8.1\)](#page-128-1) Execution Management (see Section [9.2.1\)](#page-29-1)

Network Management (see Section [9.3.2\)](#page-56-0)

Time Synchronization (see Section [9.3.3\)](#page-58-0)

Cryptography (see Section [9.5.1\)](#page-74-0)

Log and Trace (see Section [9.2.3\)](#page-42-0)

Persistency (see Section [9.4.1\)](#page-65-1)

«aapFunctionalClust... Execution Management

daemon-based

*Usage:* Internal

**9.7.2.2 Provided interfaces**

«aapFunctionalClust... Cryptography

daemon-based

«aapFunctionalClust... Network Management

«aapFunctionalClust... Communication Management

«use»

Manifest Accessor

«aapFunctionalCluster» Registry

Architecture

AUTOSAR AP R21-11

«aapFunctionalClust... Log and Trace

«aapFunctionalClust... Platform Health Management daemon-based

«aapFunctionalCluster» Registry

> «aapInternal» Non-volatile Storage

«use»

Operating System

**Figure 9.79: Interfaces required by Registry**

Non-volatile Storage Registry shall use this interface to read the information from the Manifest(s).

**Table 9.25: Interfaces required by Registry**

Diagnostic Management

**Figure 9.80: Overview of Diagnostics and its building blocks**

5

129 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**9.7.2.3 Required interfaces**

*Interface Purpose*

<span id="page-128-0"></span>**9.8 Diagnostics**

<span id="page-128-1"></span>**9.8.1 Diagnostic Management**

*Short name:* diag

*Daemon-based:* Yes

*Category:* Diagnostics

*Name:* Diagnostic Management

Architecture

«aapAPI,aapPortInterface» DTCInformation

+ Clear() + EnableControlDtc() + GetControlDTCStatus() + GetCurrentStatus() + GetEventMemoryOverflow() + GetNumberOfStoredEntries() + SetControlDtcStatusNotifier() + SetDTCStatusChangedNotifier() + SetEventMemoryOverflowNotifier() + SetNumberOfStoredEntriesNotifier() + SetSnapshotRecordUpdatedNotifier()

4

based on the ISO 14229-1 (UDS) and ISO 13400-2 (DoIP)).

Adaptive Application

«use» «use» «use»

«aapFunctionalCluster» Diagnostic Management

**Figure 9.81: Common interfaces of Diagnostic Management**

GetActivityStatus Represents the status of an active

GetAllConversations Get all possible conversations.

5

130 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

conversation.

GetConversation Get one conversation based on given meta information.

GetConversationIdentifier Getter for the current identification properties

of the active conversation.

*Description:* This interface provides functionality to handle diagnostic conversations.

«aapAPI,aapNat... CancellationHandler + IsCanceled() + SetNotifier()

Diagnostic Management is responsible for handling diagnostic events produced by the individual Processes running in an AUTOSAR Runtime for Adaptive Applications. Diagnostic Management stores such events and the associated data persistently according to rendition policies. Diagnostic Management also provides access to diagnostic data for external Diagnostic Clients via standardized network protocols (ISO 14229-5 (UDSonIP) which is

> «aapAPI,aap... MetaInfo + GetContext() + GetValue()

«aapRequiredPort» «use»

*Responsibili-*

**9.8.1.1 Defined interfaces**

+ GetActivityStatus() + GetAllConversations() + GetConversation(): Conversation + GetConversationIdentifier() + GetCurrentActiveConversations() + GetDiagnosticSecurityLevel() + GetDiagnosticSecurityLevelShortName()

+ GetDiagnosticSession() + GetDiagnosticSessionShortName() + ResetToDefaultSession() + SetActivityNotifier() + SetDiagnosticSessionNotifier() + SetSecurityLevelNotifier()

daemon-based

*Operations:*

*Name:* Conversation *Technology:* Native interface *Usage:* Public API

**9.8.1.1.1 Common interfaces**

«aapNativeInterface,aapAPI» Conversation

*ties:*

Architecture

Get all currently active conversations.

Converts the given diagnostic

session of an active conversation.

SecurityLevel of an active conversation.

SecurityLevel into the ShortName.

Converts the given diagnostic session into

4

GetDiagnosticSecurityLevel Represents the current active diagnostic

GetDiagnosticSession Represents the current active diagnostic

ResetToDefaultSession Method to reset the current session to the

SetActivityNotifier Register a notifier function which is called if

SetDiagnosticSessionNotifier Register a notifier function which is called if

SetSecurityLevelNotifier Register a notifier function which is called if

IsCanceled Returns true in if the diagnostic service

GetValue Get the metainfo value for a given key.

SetNotifier Registers a notifier function which is called if

*Description:* This interface holds a shared state if the processing should be canceled.

*Description:* This interface specifies a mechanism to provide meta information, i.e. from transport protocol layer, to an interested application. *Operations:* GetContext Get the context of the invocation.

131 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

the ShortName.

default session.

the activity is changed.

the Session is changed.

execution is canceled.

the diagnostic service execution is canceled.

the SecurityLevel is changed.

GetCurrentActiveConversations

GetDiagnosticSessionShort-

GetDiagnosticSecurityLevelShortName

Name

*Name:* CancellationHandler *Technology:* Native interface *Usage:* Public API

*Operations:*

*Name:* MetaInfo

*Technology:* Native interface *Usage:* Public API

Architecture

to enabled in case the monitor has some conditions or states demands to do so.

*Name:* DTCInformation *Technology:* Port interface

DiagnosticDTCInformationInterface

DiagnosticMemory destination.

SetEventMemoryOverflowNoti-

SetNumberOfStoredEntriesNo-

SetSnapshotRecordUpdated-

fier

tifier

Notifier

*Description:* This interface provides operations on DTC information per configured

Clear Method for Clearing a DTC or a group of DTCs. EnableControlDtc Enforce restoring ControlDTCStatus setting

GetCurrentStatus Retrieves the current UDS DTC status byte

GetEventMemoryOverflow Contains the current event memory overflow status. GetNumberOfStoredEntries Contains the number of currently stored fault memory entries.

SetControlDtcStatusNotifier Registers a notifier function which is called if

SetDTCStatusChangedNotifier Register a notifier function which is called if a

changed.

132 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

entries changed.

ControlDTCStatus.

of the given DTC identifier.

the control DTC setting is changed.

Register a notifier function which is called if the current event memory overflow status

Register a notifier function which is called if the number of currently stored fault memory

Register a notifier function which is called if

the SnapshotRecord is changed.

UDS DTC status is changed.

GetControlDTCStatus Contains the current status of the

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

Architecture

«aapAPI,aapPortI... Indicator + GetIndicator() + SetNotifier()

«use» «aapRequiredPort»

**9.8.1.1.2 Interfaces for request handling**

daemon-based

*Name:* Condition *Technology:* Port interface

*Usage:* Public API

*Name:* OperationCycle *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Generated:* No

*Meta-model interface type:*

«aapAPI,aapPortI... Condition + GetCondition() + SetCondition()

«use» «aapRequiredPort»

> «aapFunctionalCluster» Diagnostic Management

**Figure 9.82: Interfaces for request handling**

SetCondition Set the current condition.

DiagnosticConditionInterface

*Description:* This interface provides functionality for condition management. *Operations:* GetCondition Get the current condition.

DiagnosticOperationCycleInterface

*Description:* This interface provides functionality for handling of operation cycles.

GetOperationCycle Get the current OperationCycle.

SetOperationCycle Set the current OperationCycle.

133 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

SetNotifier Registers a notifier function which is called if

the OperationCycle is changed.

Adaptive Application

«aapAPI,aapPortInterface» OperationCycle + GetOperationCycle() + SetNotifier() + SetOperationCycle()

«use» «aapRequiredPort» Architecture

*Name:* Indicator *Technology:* Port interface

*Usage:* Public API

<span id="page-133-0"></span>*Name:* SecurityAccess *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

DiagnosticIndicatorInterface

*Description:* This interface provides functionality for handling indicators. *Operations:* GetIndicator Get current Indicator.

> «aapPortInterface,aapAPI» SecurityAccess

> > «use» «aapRequiredPort»

DiagnosticSecurityLevelInterface

+ CompareKey() + GetSeed() + Offer() + StopOffer()

SetNotifier Register a notifier function which is called if

«aapPortInterface,aapAPI» ServiceValidation

> «use» «aapRequiredPort»

+ Confirmation() + Offer() + StopOffer() + Validate()

«aapFunctionalCluster» Diagnostic Management

**Figure 9.83: Interfaces for request handling**

*Description:* This interface provides functionality for handling SecurityAccess requests.

CompareKey This method is called, when a diagnostic

GetSeed Called for any request message.

<span id="page-133-1"></span>134 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

outcome.

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages

Diagnostic Management.

from Diagnostic Management.

request has been finished, to notify about the

Adaptive Application

daemon-based

the indicator is updated.

*Generated:* No

*Meta-model interface type:* Architecture

request has been finished, to notify about the

Diagnostic Management.

from Diagnostic Management.

«aapPortInterface,aap... GenericUDSService + HandleMessage() + Offer() + StopOffer()

> «use» «aapRequiredPort»

Diagnostic Management.

*Name:* ServiceValidation *Technology:* Port interface

requests.

Diagnostic Management daemon-based

DiagnosticMonitorInterface

results and to control debouncing options.

«aapPortInterface,aapAPI» Event + GetDebouncingStatus() + GetDTCNumber() + GetEventStatus() + GetFaultDetectionCounter() + GetLatchedWIRStatus() + GetTestComplete()

«use» «aapRequiredPort»

+ SetEventStatusChangedNotifier() + SetLatchedWIRStatus()

DiagnosticServiceValidationInterface

*Description:* This interface provides functionality for handling ServiceValidation

Confirmation This method is called, when a diagnostic

StopOffer Disable forwarding of request messages

Validate Called for any request message.

«aapPortInterface,aap... GenericDataIdentifier

+ Offer() + Read() + StopOffer() + Write()

Adaptive Application

«aapFunctionalCluster»

**Figure 9.84: Interfaces for generic request handling**

*Description:* This interface provides functionality to report qualified and unqualified test

*Operations:* Offer Enable forwarding of request messages from

5

135 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «aapRequiredPort»

outcome. Offer Enable forwarding of request messages from

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

«aapPortInterface,a... Monitor

+ ReportMonitorAction() + StopOffer()

> «use» «aapRequiredPort»

<span id="page-134-0"></span>*Name:* Monitor *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

+ Offer()

Architecture

AUTOSAR AP R21-11

«aapPortInterface,aap... GenericRoutine

«use» «aapRequiredPort»

+ Offer() + RequestResults() + Start() + Stop() + StopOffer()

4

*Name:* Event

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Technology:* Port interface

*Usage:* Public API

<span id="page-135-0"></span>*Name:* GenericDataIdentifier

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

DiagnosticEventInterface

*Description:* This interface defines functionality for diagnostic events.

SetEventStatusChangedNotifier

ReportMonitorAction Report the status information being relevant

StopOffer Disable forwarding of request messages

GetDTCNumber Returns the DTC-ID related to this event instance.

GetEventStatus Returns the current diagnostic event status. GetFaultDetectionCounter Returns the current value of Fault Detection

GetLatchedWIRStatus Returns the current warning indicator status. GetTestComplete Get the status if the event has matured to

Offer Enable forwarding of request messages from

request for this

Read Called for a ReadDataByIdentifier

5

136 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

or FDC = 127).

Counter of this event.

diagnostic event is changed.

Diagnostic Management.

DiagnosticDataIdentifier.

test completed (corresponds to FDC = -128

Register a notifier function which is called if a

GetDebouncingStatus Get the current debouncing status.

SetLatchedWIRStatus Set the warning indicator status.

DiagnosticDataIdentifierGenericInterface

*Description:* Generic interface to handle ReadDataByIdentifier and WriteDataByIdentifier requests.

for error monitoring paths.

from Diagnostic Management.

Architecture

from Diagnostic Management.

DiagnosticDataIdentifier.

4

DiagnosticGenericUdsInterface

DiagnosticRoutineGenericInterface

*Description:* Generic interface to handle RoutineControl requests.

*Description:* Generic interface to handle UDS messages.

<span id="page-136-1"></span>*Name:* GenericUDSService

*Technology:* Port interface

*Usage:* Public API

<span id="page-136-0"></span>*Name:* GenericRoutine *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Generated:* No

*Meta-model interface type:*

*Operations:*

StopOffer Disable forwarding of request messages

Write Called for a WriteDataByIdentifier

HandleMessage Handles an UDS request message.

Offer Enable forwarding of request messages from

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with

Start Called for RoutineControl with

Stop Called for RoutineControl with

137 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

StopOffer Disable forwarding of request messages

StopOffer Disable forwarding of request messages

Diagnostic Management.

Diagnostic Management.

SubFunction RequestResults request for this DiagnosticRoutineIdentifier.

SubFunction Start request for this DiagnosticRoutineIdentifier.

SubFunction Stop request for this DiagnosticRoutineIdentifier.

from Diagnostic Management.

from Diagnostic Management.

request for this

Architecture

«aapPortInterface,aapAPI» DataElement

> «use» «aapRequiredPort»

+ Offer() + Read() + StopOffer()

«aapFunctionalCluster»

**Figure 9.85: Generated interfaces for request handling**

Offer Enable forwarding of request messages from

request for this

request for this

Read Called for a ReadDataByIdentifier

StopOffer Disable forwarding of request messages

Write Called for a WriteDataByIdentifier

Diagnostic Management.

DiagnosticDataIdentifier.

from Diagnostic Management.

DiagnosticDataIdentifier.

Diagnostic Management.

«use» «aapRequiredPort»

«aapPortInterface,aapAPI» DataIdentifier

Adaptive Application

+ Offer() + Read() + StopOffer() + Write()

DiagnosticDataIdentifierInterface

*Description:* Generated interface to handle ReadDataByIdentifier and WriteDataByIdentifier requests.

DiagnosticDataElementInterface

*Description:* Generated interface to handle read requests for DataElements.

*Operations:* Offer Enable forwarding of request messages from

5

138 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Diagnostic Management daemon-based

«aapPortInterface,aapAPI» Routine

> «use» «aapRequiredPort»

+ Offer() + RequestResults() + Start() + Stop() + StopOffer()

<span id="page-137-1"></span>*Name:* DataIdentifier *Technology:* Port interface

*Usage:* Public API

<span id="page-137-0"></span>*Name:* DataElement *Technology:* Port interface

*Usage:* Public API

*Generated:* Yes

*Meta-model interface type:*

*Generated:* Yes

*Meta-model interface type:*

*Operations:*

Architecture

from Diagnostic Management.

4

DiagnosticRoutineInterface

*Description:* Generated interface to handle RoutineControl requests.

<span id="page-138-0"></span>*Name:* Routine *Technology:* Port interface

*Usage:* Public API

*Generated:* Yes

*Meta-model interface type:*

*Operations:*

Read Called for reading a DataElement. StopOffer Disable forwarding of request messages

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with

Start Called for RoutineControl with

Stop Called for RoutineControl with

139 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

StopOffer Disable forwarding of request messages

Diagnostic Management.

SubFunction RequestResults request for this DiagnosticRoutineIdentifier.

SubFunction Start request for this DiagnosticRoutineIdentifier.

SubFunction Stop request for this DiagnosticRoutineIdentifier.

from Diagnostic Management.

Architecture

**9.8.1.1.3 Interfaces for Upload and Download**

<span id="page-139-1"></span>*Name:* UploadService *Technology:* Port interface

*Usage:* Public API

*Description:* Upload service interface.

<span id="page-139-0"></span>*Name:* DownloadService *Technology:* Port interface

*Generated:* No

*Meta-model interface type:*

*Generated:* No

*Meta-model interface type:*

*Operations:*

«aapFunctionalCluster»

**Figure 9.86: Interfaces for Upload and Download**

Adaptive Application

Diagnostic Application

«aapPortInterface,aap... UploadService

«aapProvidedPort»

«use»

Offer Enable forwarding of request messages from

RequestUpload Called for RequestUpload.

5

140 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

RequestUploadExit Called for RequestTransferExit. StopOffer Disable forwarding of request messages

UploadData Called for TransferData following a

Diagnostic Management.

from Diagnostic Management.

previous RequestUpload.

+ Offer() + RequestUpload() + RequestUploadExit() + StopOffer() + UploadData()

Diagnostic Management daemon-based

«aapPortInterface,aap... DownloadService + DownloadData() + Offer() + RequestDownload() + RequestDownloadExit() + StopOffer()

«use»

DiagnosticUploadInterface

DiagnosticDownloadInterface

«aapProvidedPort»

Architecture

previous RequestDownload.

Diagnostic Management.

from Diagnostic Management.

4

DownloadData Called for TransferData following a

RequestDownload Called for RequestDownload.

RequestDownloadExit Called for RequestTransferExit.

StopOffer Disable forwarding of request messages

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

> «use» «aapRequiredPort»

CommCtrlRequest Called for CommunicationControl (x028)

Offer Enable forwarding of request messages from

part of argument list.

Diagnostic Management.

with any subfunction as subfunction value is

Offer Enable forwarding of request messages from

*Usage:* Public API

*Operations:*

*Description:* Download service interface.

**9.8.1.1.4 Interfaces for State Management**

<span id="page-140-0"></span>*Name:* CommunicationControl

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

«aapPortInterface,aapAPI» CommunicationControl + CommCtrlRequest() + Offer() + StopOffer()

> «use» «aapRequiredPort»

daemon-based

DiagnosticComControl

*Description:* This interface provides functionality for CommunicationControl.

daemon-based

«aapFunctionalCluster» Diagnostic Management

**Figure 9.87: Interfaces for State Management**

5

141 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapFunctionalCluster» State Management

Architecture

from Diagnostic Management.

En-/DisableRapidShutdown.

Diagnostic Management.

En-/DisableRapidShutdown.

from Diagnostic Management.

«aapNativeInterface,aapPlatformExte... UdsTransportProtocolPeriodicHandler

+ GetMaxPayloadLength() + GetNumberOfPeriodicMessages()

+ PeriodicTransmit()

4

DiagnosticEcuResetInterface

*Description:* This interface provides functionality for EcuReset requests.

**9.8.1.1.5 Interfaces for UDS Transportlayer API**

«aapNativeInterface,aapPl... UdsTransportProtocolHandler

+ GetHandlerID() + GetPeriodicHandler() + Initialize() + NotifyReestablishment()

+ Start() + Stop() + Transmit()

EnableRapidShutdown Called for subfunction

«aapFunctionalCluster» Diagnostic Management

**Figure 9.88: Interfaces for the UDS Transportlayer API**

142 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «use» «use» «use»

UDS Transportlayer Extension

ExecuteReset Execute the requested reset.

Offer Enable forwarding of request messages from

RequestReset Called for any EcuReset subfunction, except

StopOffer Disable forwarding of request messages

«aapNativeInterface,aapPlatf... UdsTransportProtocolMgr + ChannelReestablished() + HandleMessage() + HandlerStopped() + IndicateMessage() + NotifyMessageFailure() + PeriodicTransmitConfirmation() + TransmitConfirmation()

<span id="page-141-0"></span>*Name:* EcuResetRequest *Technology:* Port interface

*Generated:* Yes

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

<span id="page-141-1"></span>daemon-based

«aapNativeInterface,aapPl... UdsMessage

+ AddMetaInfo() + GetPayload() + GetSa() + GetTa() + GetTaType()

StopOffer Disable forwarding of request messages

Architecture

*Name:* UdsMessage *Technology:* Native interface *Usage:* Platform extension

<span id="page-142-0"></span>*Name:* UdsTransportProtocolHandler

<span id="page-142-2"></span>*Name:* UdsTransportProtocolMgr

*Technology:* Native interface *Usage:* Platform extension

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

*Operations:*

*Description:* Represents an UDS message exchanged between Diagnostic

reception path or diagnostic response transmission path.

*Description:* This interface provides functionality for general Transport Protocol handling.

Initialize Initializes the handler.

5

143 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetPeriodicHandler Returns the corresponding periodic

NotifyReestablishment Notify the DiagnosticManagement core if

Stop Indicate that this instance should terminate.

<span id="page-142-1"></span>Transmit Transmit a UDS message via the underlying

Transport Protocol.

Start Start processing the implemented UDS

GetHandlerID Return the

Management's generic core (UdsTransportProtocolMgr) and a specific implementation of UdsTransportProtocolHandler on diagnostic request

AddMetaInfo Called by the transport plugin to add channel

GetPayload Get the UDS message data starting with the

message. GetTa Get the target address of the UDS message.

GetTaType Get the target address type (phys/func) of

GetSa Get the source address of the UDS

specific meta-info.

the UDS message.

UdsTransportProtocolHandlerID, which was given to the implementation

the given channel has been re-established.

during construction (ctor call).

UDS Transport Protocol channel.

Transport Protocol handler.

SID (A\_Data as per ISO).

Architecture

channel, that it has been reestablished since

[UdsTransportProtocolHandler](#page-142-0) to which this

(currently this is only a request type) from

now (e.g. closed down network connections,

[IndicateMessage\(\)](#page-143-0) has failure and will not lead to a final [HandleMessage\(\)](#page-143-1) call.

supported for a single periodic transmission

implementation and connection specific

Reports the Transport Protocol

number of periodic messages.

request called by core Diagnostic Management at the handler via [Transmit\(\)](#page-142-1)

the last (Re)Start from the

transport layer to session layer.

freed resources, etc...)

channel belongs.

4 *Description:* This interface provides functionality to manage messages and their handling.

*Operations:*

<span id="page-143-0"></span>IndicateMessage Indicates a message start.

*Description:* This interface provides functionality for Transport Protocol handling of periodic

144 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetMaxPayloadLength Reports the maximum payload length

PeriodicTransmit Sends all the messages in the list in the given order.

on the channel.

<span id="page-143-2"></span>*Name:* UdsTransportProtocolPeriodicHandler

GetNumberOfPeriodicMes-

messages.

sages

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

ChannelReestablished Notification call from the given transport

<span id="page-143-1"></span>HandleMessage Hands over a valid received UDS message

HandlerStopped Notification from handler, that it has stopped

NotifyMessageFailure Indicates, that the message indicated via

PeriodicTransmitConfirmation Confirmation of sent messages and number.

TransmitConfirmation Notification about the outcome of a transmit

Architecture

**9.8.1.1.6 Interfaces for DoIP API**

«aapPortInterface,aap... DoIPPowerMode + GetDoIPPowerMode()

> «use» «aapRequiredPort»

+ Offer() + StopOffer()

<span id="page-144-0"></span>*Name:* DoIPGroupIdentification

*Technology:* Port interface

*Usage:* Platform extension

<span id="page-144-1"></span>*Name:* DoIPPowerMode *Technology:* Port interface

*Usage:* Platform extension

*Generated:* No

*Meta-model interface type:*

*Generated:* No

*Meta-model interface type:*

*Operations:*

daemon-based

«aapPortInterface,aap... DoIPGroupIdentification + GetGidStatus() + Offer() + StopOffer()

> «use» «aapRequiredPort»

> > «aapFunctionalCluster» Diagnostic Management

**Figure 9.89: Interfaces for the DoIP API**

DiagnosticDoIPGroupIdentificationInterface

*Description:* This interface provides functionality to get the GID state of the DoIP protocol.

DiagnosticDoIPPowerModeInterface

*Description:* This interface provides functionality to control the power mode via DoIP.

*Operations:* GetDoIPPowerMode Called to get the current Power Mode for the

5

145 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

GetGidStatus Called to get the current GID state for the DoIP protocol. Offer Enable forwarding of request messages from

StopOffer Disables forwarding of request messages

DoIP protocol.

Diagnostic Management.

from Diagnostic Management.

DoIP Extension

+ Offer() + StopOffer()

«aapPortInterface,aapPlatformEx... DoIPActivationLine + GetActivationLineState() + GetNetworkInterfaceId()

+ UpdateActivationLineState()

«use» «aapRequiredPort» Architecture

AUTOSAR AP R21-11

«aapPortInterface,aapPlatformExtension» DoIPTriggerVehicleAnnouncement + GetDoIPTriggerVehicleAnnouncement() + TriggerVehicleAnnouncement()

> «use» «aapProvidedPort»

4

DiagnosticDoIPActivationLineInterface

*Description:* This interface provides functionality to control the DoIP activation line.

<span id="page-145-1"></span>*Name:* DoIPActivationLine *Technology:* Port interface

*Usage:* Platform extension

<span id="page-145-0"></span>*Name:* DoIPTriggerVehicleAnnouncement

nouncement

GetDoIPTriggerVehicleAn-

*Technology:* Port interface

**9.8.1.2 Provided interfaces**

*Usage:* Platform extension

*Generated:* No

*Meta-model interface type:*

*Operations:*

ters.

*Generated:* No

*Meta-model interface type:*

*Operations:*

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages

GetActivationLineState Get the current activation line state. GetNetworkInterfaceId Get the network interface Id for which this

UpdateActivationLineState Update current activation line state.

DiagnosticDoIPTriggerVehicleAnnouncementInterface

interface.

given network interface Id.

TriggerVehicleAnnouncement Send out vehicle announcements on the

*Description:* This interface provides functionality to trigger a vehicle announcement via DoIP.

Diagnostic Management does not provide any interfaces to other Functional Clus-

146 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Offer Enable provision of the activation line state

StopOffer Disable provision of the activation line state

instance is responsible.

to Diagnostic Management.

to Diagnostic Management.

Get the [DoIPTriggerVehicleAnnouncement](#page-145-0)

Diagnostic Management.

from Diagnostic Management.

Architecture

«aapAPI,aapNativeInterf... Logger

«use» «use» «use»

«aapFunctionalClust... Log and Trace

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

> «use» «aapRequiredPort»

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalCluster»

**Figure 9.90: Interfaces required by Diagnostic Management**

«aapFunctionalCluster» State Management

«aapFunctionalCluster» Diagnostic Management

**Figure 9.91: Interfaces required by Diagnostic Management from State Management**

«aapFunctionalClust... Diagnostic Management daemon-based

> «aapInternal» TCP/IP Stack

«use»

Operating System

**Figure 9.92: Interfaces required by Diagnostic Management from external components**

147 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«aapPortInterface,aapAPI» CommunicationControl + CommCtrlRequest() + Offer() + StopOffer()

> «use» «aapRequiredPort»

daemon-based

daemon-based

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapRequiredPort»

**9.8.1.3 Required interfaces**

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

Diagnostic Management daemon-based

«aapFunctionalCluster» Persistency

Architecture

AUTOSAR AP R21-11

«aapInternal,aapNativeI... PolicyDecisionPoint

«aapFunctionalClust... Identity and Access Management

+ CheckAccess()

*Interface Purpose*

[n/a](#page-68-0) This interface should be used to persist key-value data. [n/a](#page-66-2) This interface is used to read and write data to files. [n/a](#page-70-2) This interface is used for general persistency handling. [CommunicationControl](#page-140-0) This interface should be used to realize UDS Service 0x28

[DataElement](#page-137-0) This interface is used to handle read DataElement requests.

[FileStorage](#page-66-0) This interface is used to read and write data to files.

[GenericRoutine](#page-136-0) This interface is used to handle RoutineControl requests. [GenericUDSService](#page-136-1) This interface is used to handle UDS requests.

[KeyValueStorage](#page-69-0) This interface should be used to persist key-value data. [Logger](#page-43-0) Diagnostic Management shall use this interface to log

[Manifest Accessor](#page-126-1) Diagnostic Management shall use this interface to

[Monitor](#page-134-0) This interface is used to report qualified and unqualified test results. [PolicyDecisionPoint](#page-107-0) Diagnostic Management shall use this interface to

[ReadAccessor](#page-67-0) This interface is used to read and write data to files. [ReadWriteAccessor](#page-67-1) This interface is used to read and write data to files. [Routine](#page-138-0) This interface is used to handle RoutineControl requests. [SecurityAccess](#page-133-0) This interface is used to handle SecurityAccess requests.

5

148 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

standardized messages.

[GenericDataIdentifier](#page-135-0) This interface is used to handle ReadDataByIdentifier

[DataIdentifier](#page-137-1) This interface is used to handle ReadDataByIdentifier

[DiagnosticReset](#page-38-1) This interface is used to handle diagnostic reset requests. [DoIPActivationLine](#page-145-1) This interface is used to control a DoIP Transport Layer implementation. [DoIPGroupIdentification](#page-144-0) This interface is used to control a DoIP Transport Layer implementation. [DoIPPowerMode](#page-144-1) This interface is used to control a DoIP Transport Layer implementation. [DoIPTriggerVehicleAnnouncement](#page-145-0) This interface is used to control a DoIP Transport Layer implementation. [DownloadService](#page-139-0) This interface is used to handle download requests. [EcuResetRequest](#page-141-0) This interface is used to handle reset requests. [ExecutionClient](#page-30-1) This interface is used to report the status of the

- CommunicationControl.

and WriteDataByIdentifier requests.

Diagnostic Management daemon process(es).

read its configuration information from the Manifests.

check access from Diagnostic Clients.

and WriteDataByIdentifier requests.

Architecture

4 [ServiceValidation](#page-133-1) This interface is used to handle ServiceValidation requests. [SupervisedEntity](#page-113-0) This interface is used to supervise the Diagnostic

TCP/IP Stack This interface is used for DoIP Transport Protocols. [UdsMessage](#page-141-1) This interface is used to access an UDS Transport Layer implementation. [UdsTransportProtocolHandler](#page-142-0) This interface is used to access an UDS Transport Layer implementation. [UdsTransportProtocolMgr](#page-142-2) This interface is used to access an UDS Transport Layer implementation. [UdsTransportProtocolPeriodicHandler](#page-143-2) This interface is used to access an UDS Transport Layer implementation.

[UploadService](#page-139-1) This interface is used to handle upload requests.

**Table 9.26: Interfaces required by Diagnostic Management**

149 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Management daemon process(es).

Architecture

This chapter shows the original design approach of the AUTOSAR Adaptive Platform for implementing selected use cases. The presented use cases currently cover just a small part of the functionality of the AUTOSAR Adaptive Platform. More use cases will be added in future versions of this document. Please note that individual implementations of the AUTOSAR Adaptive Platform may always choose a different design internally. Thus, interaction partners, the type of messages, and their order may differ.

The use cases are categorized in the subsequent sections. Section [10.2](#page-149-2) groups the use cases that control the lifecycle of an AUTOSAR Runtime for Adaptive Applications. Section [10.3](#page-153-0) lists use cases for communication with external systems. Section [10.4](#page-154-0) demonstrates how Adaptive Applications can be installed and how they and the

<span id="page-149-2"></span>**10.2 AUTOSAR Runtime for Adaptive Applications Lifecycle**

State Management and Platform Health Management Processes.

During the startup of a machine the Operating System performs initialization steps in an implementation-specific way. These steps include starting any middleware related to the Operating System, including device-drivers and services handling low-level middleware. In addition, Execution Management is started as the entry point of the AUTOSAR Runtime for Adaptive Applications. Execution Management then controls the startup of the AUTOSAR Runtime for Adaptive Applications by starting

After State Management and Platform Health Management are started, State Management takes control over the initialization of the AUTOSAR Adaptive Platform by requesting a transition to the standardized Machine State Startup from Execution Management. After the rest of the AUTOSAR Adaptive Platform has been initialized, State Management requests application-specific states for the other Function Groups on the Machine from Execution Management in the same way. Platform Health Management always supervises the Processes of Execution Management and State Management with a (probably fixed) implementation-specific set of rules. Platform Health Management itself is supervised by the Watchdog. In addition, Platform Health Management supervises application Processes according to the configuration in the Machine Man-

150 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

AUTOSAR Runtime for Adaptive Applications can be updated.

<span id="page-149-0"></span>**10 Runtime View**

<span id="page-149-1"></span>**10.1 Overview**

<span id="page-149-3"></span>**10.2.1 Machine Startup**

ifest.

Architecture

:WatchdogInterface app: Adaptive

:Operating System

ref

ref

<span id="page-150-0"></span>**10.2.2 Machine Shutdown**

«aapFunctionalClust... :Execution Management

 -

 

Enable ()

SetState(Startup): Future

GetInitialMachineStateTransitionResult ()

> SetState(Running): Future

 -

Function Group State Transition(Startup)

Function Group State Transition(Running)

- - 

 - 

> «aapFunction... :State Management

**Figure 10.1: Startup of the AUTOSAR Runtime for Adaptive Applications**

A shutdown is requested by State Management after an application-specific event. First, the application Function Groups may be brought to a corresponding state (not shown). Afterwards, State Management triggers a transition to the Shutdown Machine State. The shutdown procedure is controlled by Execution Management. Execution Management stops all platform Processes. Then, Execution Management terminates the State Management and Platform Health Manage-

ment Processes and requests a shutdown of the underlying operating system.

151 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

AUTOSAR AP R21-11

-

 -

#

\$
%

# &

-

-

!

-

 -

 

-

 -

 

"
-

 

-

 -

 

 

 

Application

:WatchdogInterface

SM: State Management EM: Execution :Operating System

Shutdown ()

TerminateProcess (PHM)

**Figure 10.2: Shutdown of the AUTOSAR Runtime for Adaptive Applications**

A switch to another Function Group State is requested by State Management based on its inputs and internal state. The transition to the new Function Group State is controlled by Execution Management. First, all Processes are terminated that are either not active in the target state, or do have a different Startup Configuration in the target state. The latter may also include different startup dependencies. Then, all Processes are started by Execution Management in the order imposed by their dependencies. During the state transition, Execution Management notifies Platform Health Management on any change of the state of the Processes. Platform Health Management adapts its supervisions accordingly.

152 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

TerminateProcess (SM)

ReportExecutionState(terminating): Result

PHM: Platform Health Management

> Disable ()

Management

ref Function Group State Transition(Shutdown)

ReportExecutionState(terminating): Result

<span id="page-151-0"></span>**10.2.3 Function Group State Transition**

event()

Architecture

 

 

 --

 

AUTOSAR AP R21-11

-- - 

-

 

 

Application

:Execution Management

loop all processes of requestedState

opt process not running

State (e.g., for degradation)

[process not active in requestedFGState]

TerminateProcess ()

TerminateProcess

StartProcess ()

[process active, but with different startupConfiguration]

taken to recover from a failure. There are two main possibilities:

restarting all Processes in the Function Group

() SIGTERM

loop all running processes

alt

<span id="page-152-0"></span>**10.2.4 Failure Recovery**

:Operating System :State Management :Adaptive

PerformDependencyResolution (requestedState)

SetState (requestedState)

> SIGTERM ()

> > ()

**Figure 10.3: Transition to another Function Group State**

In case Platform Health Management detects a failure in an entity it supervises it informs Execution Management about the supervision failure. Execution Management maps the supervised Process to the corresponding Function Group and delegates to State Management to handle that failure in the Function Group and perform recovery actions. State Management is an application-specific component that, depending on its various inputs, internal state etc., may decide upon actions to be

• recover by switching Function Group State to another Function Group

• recover by re-entering the same Function Group State and essentially

• as a last resort, advise Platform Health Management to reset the Machine

153 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

SetState(newState): Future

performRecovery ()

:State Management

:Platform Health Management

**Figure 10.4: Failure recovery scenarios**

Service-oriented communication in the AUTOSAR Adaptive Platform is guarded by Identity and Access Management that provides access control. All servicerequests are handled by Communication Management. Communication Management determines the Adaptive Application Identity (AAID) of the sender Process using Execution Management. Then, Communication Management requests an access control decision from Identity and Access Management using the identity of the sender and information about the called service. Communication Management enforces the access control decision by forwarding the request to the service in case the access was granted or dropping the request in case the access

154 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

RecoveryHandler ()

evaluateSupervision ()

Offer()

app1: Adaptive Application

 

ReportCheckpoint ()

 

 

 

<span id="page-153-0"></span>**10.3 Communication**

was denied.

 -

 

 

- 

 -  Architecture

AUTOSAR AP R21-11

«aapFunction... :Execution Management

app1: Adaptive Application :Communication Management :Execution Management :Identity and Access Management app2: Adaptive Application

CheckAccess(appID, target)

**Figure 10.5: Access control in service-oriented communication**

When an Adaptive Application has to be updated, the new version of the application first has to be transferred to the Update and Configuration Management instance. The state of the application as well as Update and Configuration Management are monitored by State Management. Only if there is nothing else run-

Update and Configuration Management then receives the signal to start processing the transferred data. After successful processing, the update enters activation phase and Update and Configuration Management checks dependencies in the transferred Software Packages. After successful activation, the Adaptive Application is restarted and after successful restart, running the updated software.

The last step for Update and Configuration Management is to finish the update process by cleaning up and deleting temporary data, old software version or stored data which are no longer required for the execution of the Adaptive Application.

155 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Deliver(request, targetIP)

alt

Send(request, target)

[Access allowed]

GetAppID(): appID

Drop()

<span id="page-154-0"></span>**10.4 Update and Configuration Management**

<span id="page-154-1"></span>**10.4.1 Update of an Adaptive Application**

ning (state kIdle), the actual update process starts.

[Access denied]

Architecture

:Backend :UCM Subordinate :State Management :Adaptive Application

CurrentStatus= : kIdle

> cleanup ()

kCleaning-up

CurrentStatus= : kIdle

**Figure 10.6: Successful update of an Adaptive Application**

156 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

CurrentStatus= : kActivating

kProcessing

CurrentStatus= : kVerifying

CurrentStatus= : kActivated

CheckPackageDependencies ()

restart()

Activate(): ActivateReturnType

TransferData(): TransferId ProcessSwPackage

> : ActivateReturnType

: FinishReturnType

FinishReturnType CurrentStatus= :

(TransferId) CurrentStatus= :

Finish():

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

**Figure 11.1: Exemplary vehicle software update scenario**

Update and Configuration Management allows to install and update software on the AUTOSAR Adaptive Platform and AUTOSAR Classic Platform. For the AU-TOSAR Adaptive Platform, Update and Configuration Management also allows to remove software. The software packages can be received either from a Diagnostic Client or from a specific Backend System for over-the-air updates. In a vehicle, one Adaptive Application takes the role of a master that controls the update process in the vehicle and distributes individual software packages to the Ma-

157 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-156-0"></span>**11 Deployment View**

OTA Client

ments and a selection of relevant deployment scenarios.

<span id="page-156-1"></span>**11.1 Vehicle Software Deployment**

«manifest»

chines and ECUs within a vehicle.

Architecture

AUTOSAR AP R21-11

UCM Master

«manifest»

«manifest»

«manifest»

UCM Subordinate

<span id="page-157-0"></span>**12 Cross-cutting Concepts**

<span id="page-157-1"></span>**12.1 Overview of Platform Entities**

- diagnosticConfig [0..1]

0..\*

tions in the [\[10,](#page-170-9) manifest specification].

- version

Software Package Software Cluster

1

+/requiredCluster 0..\*

«aapFunctionalCluster» Update and Configuration Management

daemon-based

form runs on.

AUTOSAR Adaptive Platform.

This section provides an overview of cross-cutting concepts and patterns used in the

The AUTOSAR Adaptive Platform defines design entities that several Functional Clusters depend on. Figure [12.1](#page-157-2) provides an overview of these entities, their logical relationships, and the Functional Clusters that depend on them. For the sake of brevity, this overview uses simplifications and abstractions over the actual specifica-

> «aapFunctionalCluster» State Management

> > 2..\*

1 +executable

«aapFunctionalCluster» Platform Health Management

<span id="page-157-2"></span>**Figure 12.1: Overview of platform entities and their logical relationships**

A Software Package is a digitally signed package that can be installed/uninstalled via Update and Configuration Management. A Software Package contains exactly one Software Cluster (see Section [12.4](#page-158-2) for details). A Software Cluster refers to a set of Executables (and other files). The corresponding executable file then holds the executable code for the Machine that the AUTOSAR Adaptive Plat-

Additionally, a Software Cluster configuration collects a set of Processes (cf. Section [12.4\)](#page-158-2) and related entities. A Process refers to an Executable and provides different Startup Configuration values, for example parameters, a scheduling

158 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

daemon-based

Function Group

daemon-based

Executable Process

PhmSupervision Supervision Checkpoint

Function Group State

Architecture

AUTOSAR AP R21-11

«aapFunctionalCluster» Execution Management

> - options - schedulingPriority

Startup Configuration

0..\*

Adaptive Application

+process 1

daemon-based

+state 0..\*

+executionDependecy 0..\*

+/checkpoints

1..\*

priority, and resource constraints. A Startup Configuration of a Process applies to one or more Function Group States. Function Group States belong

During runtime, State Management requests to enter a Function Group State from Execution Management. Execution Management then terminates and

For safety-critical systems, Platform Health Management performs supervision of Processes according to rules (logical sequence, deadlines) defined in PhmSupervisions. A PhmSupervision refers to a number of Supervision Checkpoints. During runtime, a process reports whenever it has reached such a checkpoint in its

A Function Group is (logically) made up a set of modeled Processes that provide a certain functionality. For example, a Function Group could be an application, or a service. A special Function Group is the Machine State that groups the Process of the AUTOSAR Adaptive Platform itself. A Function Group contains a

A Function Group State defines which Processes of a Function Group with what configuration parameters shall be running or not. The Machine State (that refers to the Processes of the AUTOSAR Adaptive Platform itself) defines at least the following Function Group States: Off, Startup, Shutdown, and Restart.

A Software Cluster configuration refers to a set of modeled Processes. Those Processes are (transitively) used by one or more Function Group(s). Hereby, a Function Group and its associated entities shall be part of only one Software Cluster. In other words, Function Groups that span several Software Clusters are invalid. A Software Cluster is packaged into one Software Package - the atomic installable/updateable unit managed by Update and Configuration Management. A Software Cluster may depend on other Software Clusters. Such dependencies are expressed by version constraints. A Software Cluster may also specify structural dependencies to Sub Software Clusters in order to build larger installable units. The top of such a structural dependency hierarchy is called a Root Software Cluster. Please note that a Software Cluster is only used to configure deployment aspects. A Software Cluster is not a runtime entity.

159 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

starts the Processes accordingly using the underlying Operating System.

to a Function Group.

<span id="page-158-0"></span>**12.2 Function Group**

set of Function Group States.

<span id="page-158-1"></span>**12.3 Function Group State**

<span id="page-158-2"></span>**12.4 Software Cluster**

control flow.

Architecture

A Root Software Cluster may specify a diagnostic configuration, in particular, a diagnostic address. In contrast, a Sub Software Cluster may depend on a diagnostic configuration of its Root Software Cluster. The diagnostic configuration applies to Processes that are (transitively) contained in a Root Software Cluster and its Sub Software Cluster(s). That means, at runtime, any diagnostic event produced by those Processes will be associated with the diagnostic address.

An exemplary Software Cluster during application design is shown in Figure [12.2.](#page-159-0) The application Software Cluster(s) are modeled/configured in the same way as the platform Software Cluster by defining Function Groups with Function Group States and associating StartupConfigurations of Processes to them.

A Software Cluster serves as a grouping entity during application design. As a result, entities within a Software Cluster, in particular the Function Groups, do not need to have a unique (simple) name within the overall model because their path is still unique. This allows to design Software Clusters independently, for example,

Please refer to Section [12.11](#page-164-1) for further details on the diagnostic deployment.

by external suppliers.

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

<span id="page-159-0"></span>**Figure 12.2: Exemplary Software Cluster during application design**

160 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

:Startup Configuration Architecture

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

From such a standardized model, an equivalent implementation-specific configuration for Execution Management is derived that is used during runtime (see Figure [12.3\)](#page-160-0). That configuration advises Execution Management to start and configure processes accordingly when a Function Group State is requested. Hereby, Execution Management (logically) merges configurations contributed by all installed Software Packages. Other Functional Clusters that depend on configuration provided in the Manifests merge the configurations contributed by all installed Software Packages in the same way. Please also note that there is no corresponding

runtime entity for a Software Cluster (see Figure [12.3\)](#page-160-0).

Platform EM :Execution Management

Software Clusters of category APPLICATION\_LAYER.

Configuration -

normal: Function Group State

degraded: Function Group State

 -

e1: Executable

p1: Process

cfg1: Startup Configuration

fg1: Function Group

 

off: Function Group State

fg1 EM

fg2 EM Configuration

**Figure 12.3: Impact of exemplary Software Cluster during runtime**

All Processes related to the Functional Clusters of the AUTOSAR Adaptive Platform should be referenced only in Software Clusters of category PLAT-FORM\_CORE or PLATFORM. This allows for platform-independent development of

In case a Functional Cluster may need multiple logical instances (for example, Diagnostic Management has a logical instance per diagnostic address), an implementation of the Functional Cluster should still use a single physical (daemon)

An AUTOSAR Adaptive Platform vendor may deviate from this design guide but should provide additional countermeasures to keep Adaptive Applications portable.

161 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-160-0"></span>Configuration

- -

 -

process.

 - Architecture

The AUTOSAR Adaptive Platform regards hardware it runs on as a Machine. The rationale behind that is to achieve a consistent platform view regardless of any virtualization technology which might be used. The Machine might be a real physical machine, a fully-virtualized machine, a para-virtualized OS, an OS-level-virtualized container or

On hardware, there can be one or more Machine, and only a single instance of AU-TOSAR Adaptive Platform runs on a machine. It is generally assumed that this hardware includes a single chip, hosting a single or multiple Machines. However, it is also possible that multiple chips form a single Machine if the AUTOSAR Adaptive Platform

A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an AUTOSAR Adaptive Platform product and which is uploaded to the AUTOSAR Adaptive Platform product, potentially in combination with other artifacts (like binary files) that contain executable code to which the Manifest applies. Please note that a typical Adaptive Application will make use of several distinct but interrelated Manifests. Hereby, the individual Manifests contribute information to the complete application model. For example, each Software Cluster

may contribute a self-contained set of Manifests to configure its functionality.

Machines created on top of the AUTOSAR Adaptive Platform.

The usage of a Manifest is limited to the AUTOSAR Adaptive Platform. This does not mean, however, that all ARXML produced in a development project that targets the AUTOSAR Adaptive Platform is automatically considered a Manifest. In fact, the AUTOSAR Adaptive Platform is usually not exclusively used in a vehicle project. A typical vehicle will most likely be also equipped with a number of ECUs developed on the AUTOSAR Classic Platform and the system design for the entire vehicle will, therefore, have to cover both, ECUs built on top of the AUTOSAR Classic Platform and

In principle, the term Manifest could be defined such that there is conceptually just one "Manifest" and every deployment aspect would be handled in this context. This does not seem appropriate because it became apparent that Manifest-related modelelements exist that are relevant in entirely different phases of a typical development

This aspect is taken as the main motivation that next to the application design it is necessary to subdivide the definition of the term Manifest in three different partitions:

**Application Design** This kind of description specifies all design-related aspects that apply to the creation of application software for the AUTOSAR Adaptive Platform. It is not necessarily required to be deployed to the adaptive platform machine, but the application design aids the definition of the deployment of application software in the

162 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-161-0"></span>**12.5 Machine**

any other virtualized environment.

implementation allows it.

<span id="page-161-1"></span>**12.6 Manifest**

project.

Architecture

Execution Manifest and Service Instance Manifest. See Section [12.7](#page-162-0) for

**Execution Manifest** This kind of Manifest is used to specify the deployment-related information of applications running on the AUTOSAR Adaptive Platform. An Execution Manifest is bundled with the actual executable code to support the integration

**Service Instance Manifest** This kind of Manifest is used to specify how serviceoriented communication is configured in terms of the requirements of the underlying transport protocols. A Service Instance Manifest is bundled with the actual executable code that implements the respective usage of service-oriented communi-

**Machine Manifest** This kind of Manifest is supposed to describe deployment-related content that applies to the configuration of just the underlying machine (i.e. without any applications running on the machine) that runs an AUTOSAR Adaptive Platform. A Machine Manifest is bundled with the software taken to establish an instance of

The temporal division between the definition (and usage) of different kinds of Manifest leads to the conclusion that in most cases different physical files will be used to store the content of the three kinds of Manifest. In addition to the Application Design and the different kinds of Manifest, the AUTOSAR Methodology supports a System Design with the possibility to describe Software Components of both AUTOSAR Platforms that will be used in a System in one single model. The Software Components of the different AUTOSAR platforms may communicate in a service-oriented way with each other. But it is also possible to describe a mapping of Signals to Services to create a bridge between the service-oriented communication and the signal-based

The application design describes all design-related modeling that applies to the creation of application software for the AUTOSAR AP. Application Design focuses on the

• Data types used to classify information for the software design and implementa-

• Service interfaces as the pivotal element for service-oriented communication

• Definition how service-oriented communication is accessible by the application

• Persistency Interfaces as the pivotal element to access persistent data and files

163 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Definition how persistent storage is accessible by the application

• Definition how files are accessible by the application

of the executable code onto the machine. See Section [12.8](#page-163-0) for details.

the AUTOSAR Adaptive Platform. See Section [12.10](#page-164-0) for details.

details.

communication.

following aspects:

tion

<span id="page-162-0"></span>**12.7 Application Design**

cation. See Section [12.9](#page-163-1) for details.

Architecture

• Definition how crypto software is accessible by the application

• Definition how Time Bases are accessible by the application

• Grouping of applications in order to ease the deployment of software.

the transport on the network

different deployment scenarios.

<span id="page-163-0"></span>**12.8 Execution Manifest**

controlled, thus it is possible to

tion software per machine.

<span id="page-163-1"></span>**12.9 Service Instance Manifest**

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

164 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

A diagnostic configuration, in particular a diagnostic address, may only be assigned to a Root Software Cluster in the Manifest. Nevertheless, the mapped DiagnosticContributionSet(s) may be distributed across several Software Clusters. This concept provides a lot of flexibility in assignment of a single diagnostic address to Software Clusters. For example, in one extreme this allows to use a single diagnostic address for the whole Machine (see Figure [12.4\)](#page-165-0), in another extreme

165 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

the definition of the IP port and IP multi-cast address to be used).

the operating system provides a list of OS users with specific rights).

instances the required credentials for the communication technology.

specific communication technology.

• The configuration of E2E protection

• The configuration of Log and Trace

<span id="page-164-0"></span>**12.10 Machine Manifest**

on specific hardware (machine).

or the definition of DHCP).

• Definition of the used machine states.

• Definition of the used function groups.

• The configuration of the Crypto platform Module.

• The configuration of Time Synchronization.

<span id="page-164-1"></span>**12.11 Diagnostics deployment**

• The configuration of Platform Health Management.

able; how many processor cores are available).

• The configuration of Security protection

The Machine Manifest focuses on the following aspects:

Architecture

a single diagnostic address per Software Cluster could be used (see Figure [12.5\)](#page-165-1).

Platform: Software Cluster

**Figure 12.4: Example defining a single diagnostic address for the whole Machine**

app2Root: Software Cluster

Platform: Software Cluster

:DiagnosticContributionSet

app2Root: Software Cluster

 

 -
-

 

-

**Figure 12.5: Example using one diagnostic address for each Software Cluster**

In the case of a distributed DiagnosticContributionSet, each Software Cluster shall include its related diagnostic configuration objects (for example, the Data Identifier configuration). The merge of such a split DiagnosticContribution-Set is done internally by the AUTOSAR Adaptive Platform (e.g. during installation or

166 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

app2Sub2: Software Cluster - category = APPLICATION\_LAYER

> app2Sub2: Software Cluster - category = APPLICATION\_LAYER

Deployment scenarios in between those extremes are also possible.

Shared diagnostic address 0x1234

- category = APPLICATION\_LAYER

app2Sub1: Software Cluster - category = APPLICATION\_LAYER

- category = PLATFORM

Diagnostic address 0x1 Shared diagnostic address 0x2

Dinagnostic address 0x3 Diagnostic address 0x4

- DID 0x1234

<span id="page-165-1"></span> 

during start up the Diagnostic Management daemon).

- category = PLATFORM - diagnosticAddress = 0x4

 

- category = APPLICATION\_LAYER - diagnosticAddress = 0x2

app2Sub1: Software Cluster - category = APPLICATION\_LAYER

<span id="page-165-0"></span> 

Platform Core: Software Cluster - category = PLATFORM\_CORE - diagnosticAddress = 0x1234

Platform Core: Software Cluster - category = PLATFORM\_CORE - diagnosticAddress = 0x3

:DiagnosticContributionSet

  -

app1: Software Cluster - category = APPLICATION\_LAYER - diagnosticAddress = 0x1

:DiagnosticContributionSet

shared: DiagnosticContributionSet

app1: Software Cluster - category = APPLICATION\_LAYER

-

 

- DID 0x1234 - DID 0x2314

- DID 0x1234

- DID 0x2314 - DID 0x4321

> -
> -

Architecture

 

  -

 

 

AUTOSAR AP R21-11

 --

 

 --

 

 - --

-

-

 -

-

 

-

-

 

-

 

 
--

 

 

  - 

 

 

 

  -

 -

 

 

Proper handling of errors during runtime is an important aspect to build safe and secure systems. The AUTOSAR Adaptive Platform does provide means for raising and

Platform Health Management detects errors (errors in the logical control flow, missed deadlines, and missed liveness reporting) at the level of Processes and performs recovery actions (for example, degradation) according to rules defined in the Manifest. Execution Management detects unexpected termination of Pro-

During execution of a Process of an Adaptive Application, different abnormal conditions might be detected and need to be handled and/or reported. The following types of unsuccessful operations are distinguished within the AUTOSAR Adaptive

• An Error is the inability of an AUTOSAR Runtime for Adaptive Applications API function to fulfill its specified purpose. An Error it is often a consequence of invalid and/or unexpected input data. An Error is considered to be recoverable

• A Violation is the consequence of failed pre- or post-conditions of internal state of the AUTOSAR Runtime for Adaptive Applications. A Violation is con-

• A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (for example, a detected bit

• A failed default allocation is the inability of the AUTOSAR Runtime for Adaptive Applications's default memory allocation mechanism to satisfy an allo-

cation request (for example, there is not enough free memory available).

It is expected that a Violation or Corruption will not be experienced by a user of the AUTOSAR Adaptive Platform (i.e. an application developer), unless there is something seriously wrong in the overall system. For example, faulty hardware may lead to a Corruption. A Violation may occur if basic assumptions about resource requirements are violated, or the user runs the AUTOSAR Runtime for Adaptive Applications

To guarantee the correct function of the system, it is crucial to ensure that the code executed on the AUTOSAR Adaptive Platform is unaltered (integrity) and has legitimate origin (authenticity). Keeping this property allows the integrator to build a Trusted Platform. A key property of a system that implements a Trusted Platform is a Trust Anchor (also called Root of Trust). A Trust Anchor is often realized

167 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

cesses and reports to State Management for handling of such errors.

handling of such errors on different levels in the platform.

and therefore shall be handled by applications.

in a configuration that is not supported by its vendor.

<span id="page-166-1"></span>**12.13 Trusted Platform**

flip). A Corruption is considered to be non-recoverable.

sidered to be non-recoverable.

<span id="page-166-0"></span>**12.12 Error Handling**

Platform:

Architecture

as a public key that is stored in a secure environment, e.g. in non-modifiable persistent memory or in an Hardware Security Module. A system designer is responsible to ensure that the system starts beginning with a Trust Anchor and that the chain of trust is kept until the Execution Management is launched. Depending on the mechanism that is chosen by the system designer to establish the chain of trust, the integrity and authenticity of the entire system (including all executables) may be checked during system start-up. Alternatively, the system designer might only ensure that the already executed software has been checked regarding integrity and authenticity and Execution Management takes over responsibility on continuing the chain of trust when it takes over control of the system. In the latter case, the system integrator is responsible

Passing trust requires that a trusted entity checks (using trusted functionality) that the entity down the chain is authentic. The Trust Anchor (the first entity in the chain) is authentic by definition. An example of such a chain of trust could look like this: The Trust Anchor authenticates the bootloader before the bootloader is being started. In each subsequent step in the boot process, the to-be-started executable shall be authenticated first, for example by the executable started previously or by some external entity like an Hardware Security Module. After the relevant parts of the Operating System have been authentically started, it shall launch Execution Management as one of its first processes in the same manner passing trust to the AUTOSAR Adaptive Platform. Then, Execution Management takes over the responsibility of

As stated above, if authenticity is not checked by the functionality of the Trust Anchor itself, which is authentic by definition, the functionality that shall be applied to verify authenticity of an executable has to be authenticated as well before it is applied. For instance, if the Crypto Functional Cluster shall be used to verify authenticity of executables, the Crypto Functional Cluster itself shall be authenticated by

AUTOSAR supports different protocols that provide communication security over a network. Integrity of messages can be ensured by the end-to-end protection offered by the [\[11,](#page-170-10) AUTOSAR E2E library]. End-to-end protection assumes that safety- and securityrelated data exchange shall be protected at runtime against the effects of faults within the communication link. Such faults include random hardware faults (e.g. corrupt registers of a transceiver), interference (e.g. electromagnetic interference), and systematic faults in the communication stack. The configuration of end-to-end-protection is done via Service Instance Manifest on level of Service events, methods, and fields (notifier, get, and set methods). Confidentiality and authenticity of messages can be ensured by dedicated configurations for the individual transport protocols (e.g. TLS, SecOC) in the Service Instance Manifest on level of Service events, meth-

168 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

to ensure that the Execution Management is configured accordingly.

authenticating Adaptive Applications before launching them.

some trusted entity before it is used.

<span id="page-167-0"></span>**12.14 Secure Communication**

ods, and fields (notifier, get, and set methods).

Architecture

<span id="page-168-0"></span>**13 Risks and Technical Debt**

• **very low** - probability is less than 1 thousandth

• **very high** - probability is more than 50 percent

The impact of a risk is categorized as follows:

• **low** - probability is between 1 thousandth and 1 percent

• **high** - probability is between 10 percent and 50 percent

• **medium** - probability is between 1 percent and 10 percent

maintainability.

<span id="page-168-1"></span>**13.1 Risks**

satisfied

satisfied

<span id="page-168-2"></span>**13.1.1 Risk Assessment**

This chapter lists and rates risks associated with the overall architecture of the AU-TOSAR Adaptive Platform in Section [13.1.](#page-168-1) These risks usually might cause that some of the quality attributes of the AUTOSAR Adaptive Platform are not (fully) meat. Section [13.2](#page-169-1) lists technical debt of the AUTOSAR Adaptive Platform that may impact its

This document categorizes risks according to their severity. The severity is a function of the probability and the impact of a risk. The probabilities are categorized as follows:

• **very low** - at most one quality scenario will take additional significant effort to be

• **low** - more than one quality scenario will take additional significant effort to be

**Probability**

• **medium** - at most one quality scenario is not satisfied with small gaps

• **very high** - more than one quality scenario is not satisfied with big gaps

**Impact** very low low medium high very high very low low (1) low (2) low (3) medium (4) medium (5) low low (2) medium (4) medium (6) high (8) high (10) medium low (3) medium (6) high (9) high (12) high (15) high medium (4) high (8) high (12) extreme (16) extreme (20) very high medium (5) high (10) high (15) extreme (20) extreme (25)

**Table 13.1: Risk Severity Matrix**

169 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• **high** - at most one quality scenario is not satisfied with big gaps

<span id="page-168-3"></span>The final severity of a risk is then calculated according to table [13.1.](#page-168-3)

Architecture

<span id="page-169-0"></span>**13.1.2 Risk List**

<span id="page-169-1"></span>**13.2 Technical Debt**

No architectural risks were identified yet.

No technical debt has been identified yet.

170 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

<span id="page-170-0"></span>[1] ISO 42010:2011 – Systems and software engineering – Architecture description

[https://resources.sei.cmu.edu/asset\\_files/TechnicalReport/2000\\_005\\_001](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<span id="page-170-7"></span><span id="page-170-6"></span>[7] Agile Software Development: Principles, Patterns, and Practices

<http://www.opengroup.org/austin/papers/wp-apis.txt>

[8] Guide to the Software Engineering Body of Knowledge, Version 3.0

<span id="page-170-10"></span>[11] Specification of SW-C End-to-End Communication Protection Library

171 of 171 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-170-1"></span>[2] Explanation of Adaptive Platform Software Architectural Decisions

AUTOSAR\_EXP\_SWArchitecturalDecisions

<span id="page-170-4"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-170-5"></span>[6] ATAMSM: Method for Architecture Evaluation

**References**

<span id="page-170-2"></span>[3] Glossary

<http://www.iso.org>

<span id="page-170-3"></span>[4] Main Requirements

[\\_13706.pdf](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<www.swebok.org>

<span id="page-170-9"></span>[10] Specification of Manifest

<span id="page-170-8"></span>[9] API standards for Open Systems

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_General

AUTOSAR\_TR\_Glossary

Architecture