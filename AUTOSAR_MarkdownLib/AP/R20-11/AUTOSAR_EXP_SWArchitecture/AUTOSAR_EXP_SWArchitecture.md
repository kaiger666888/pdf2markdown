**Document Title** Explanation of Adaptive Platform

**Document Change History**

1 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 982

Software Architecture

• Initial release

Architecture

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

3 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[8.1 Architectural Approach](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Decomposition Strategy](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Technology](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.1 Implementation Language](#page-23-1) . . . . . . . . . . . . . . . . . . . 24

[7.1 Adaptive Application](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Dependencies](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Crypto Provider](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Operating System](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Watchdog](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 External Systems](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 AUTOSAR Adaptive Application](#page-21-0) . . . . . . . . . . . . . . . . 22 [7.3.2 AUTOSAR Classic Platform](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [7.3.3 Third-party Platform](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.4 Diagnostic Client](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.5 Backend](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 Internal Interfaces](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Distributed Work](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[6.1 Quality Attributes](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.1 AUTOSAR Adaptive Platform Standard](#page-14-2) . . . . . . . . . . . . 15 [6.1.2 AUTOSAR Adaptive Platform Stack](#page-17-0) . . . . . . . . . . . . . . 18 [6.1.3 AUTOSAR Adaptive Application](#page-17-1) . . . . . . . . . . . . . . . . 18 [6.2 Quality Scenarios](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[4.1 Requirements Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Quality Goals](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Stakeholders](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definition of Terms](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Scope](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Document Structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

Architecture

[8.3.2 Parallel Processing](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4 Design Principles](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.1 Leveraging existing standards](#page-24-0) . . . . . . . . . . . . . . . . . 25 [8.4.2 SOLID principles](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4.3 Acyclic Dependencies Principle](#page-25-0) . . . . . . . . . . . . . . . . 26 [8.5 Deployment](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.6 Verification and Validation](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27

[9 Building Block View](#page-27-0) 28

[10 Runtime View](#page-55-0) 56

[11 Deployment View](#page-62-0) 63

4 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[11.1 Vehicle Software Deployment](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63

[10.1 Overview](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2 AUTOSAR Runtime for Adaptive Applications Lifecycle](#page-55-2) . . . . . . . . . 56 [10.2.1 Machine Startup](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.2 Machine Shutdown](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.3 Function Group State Transition](#page-57-0) . . . . . . . . . . . . . . . . 58 [10.2.4 Failure Recovery](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.3 Communication](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.4 Update and Configuration Management](#page-60-0) . . . . . . . . . . . . . . . . . 61 [10.4.1 Update of an Adaptive Application](#page-60-1) . . . . . . . . . . . . . . . 61

[9.1 Overview](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [9.1.1 Stereotypes](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [9.2 Runtime](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [9.2.1 Execution Management](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [9.2.2 State Management](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [9.2.3 Log and Trace](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.2.4 Core](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2.5 Operating System Interface](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [9.3 Communication](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.3.1 Communication Management](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [9.3.2 Network Management](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [9.3.3 Time Synchronization](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [9.4 Storage](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.4.1 Persistency](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.5 Security](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.5.1 Cryptography](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.5.2 Identity and Access Management](#page-47-0) . . . . . . . . . . . . . . . 48 [9.6 Safety](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.6.1 Platform Health Management](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [9.7 Configuration](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.7.1 Update and Configuration Management](#page-50-1) . . . . . . . . . . . . 51 [9.7.2 Registry](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.8 Diagnostics](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.8.1 Diagnostic Management](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54

Architecture

[12 Cross-cutting Concepts](#page-64-0) 65

[13 Risks and Technical Debt](#page-75-0) 76

5 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

[13.1 Risks](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [13.1.1 Risk Assessment](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . 76 [13.1.2 Risk List](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [13.2 Technical Debt](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77

[12.1 Overview of Platform Entities](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . 65 [12.2 Function Group](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [12.3 Function Group State](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [12.4 Software Cluster](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [12.5 Machine](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [12.6 Manifest](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [12.7 Application Design](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [12.8 Execution Manifest](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [12.9 Service Instance Manifest](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [12.10 Machine Manifest](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [12.11 Error Handling](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [12.12 Trusted Platform](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [12.13 Secure Communication](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75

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

6 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

accordance to [\[1,](#page-77-0) ISO/IEC 42010] and has the following main objectives:

**stakeholder concerns to those viewpoints**.

viewpoint used in this architecture description.

provided in [\[2,](#page-77-1) EXP\_SWArchitecturalDecisions].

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

Sections [9](#page-27-0) to [11](#page-62-0) explain the software architecture from different view points. First, section [9](#page-27-0) explains the decomposition of the AUTOSAR Adaptive Platform into Functional Clusters and their interdependencies. Then, section [10](#page-55-0) demonstrates how the main use cases are realized using the Functional Clusters in the AUTOSAR Adaptive Platform. Section [11](#page-62-0) shows different scenarios how applications based on the AUTOSAR

Section [12](#page-64-0) provides an overview of concepts and patterns used by the AUTOSAR Adaptive Platform. Section [13](#page-75-0) lists and rates risks associated with the architecture of

7 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

Function Group A set of modeled Processes. See Section [12.2](#page-65-0) for details. Thread The smallest sequence of instructions the can be managed in-

Watchdog An external component that supervises execution of the AU-

8 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

as memory.

the AUTOSAR Adaptive Platform standard.

Platform. Functional Clusters are the second level of abstraction in the building block view (cf. Chapter [9\)](#page-27-0). They are also subject of the individual specification documents that make up

dependently by a scheduler. Multiple Threads can be executed concurrently within one Process sharing resources such

TOSAR Adaptive Platform. See Section [7.2.3](#page-20-3) for details.

<span id="page-7-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

AUTOSAR is provided in the [\[3,](#page-77-2) glossary].

**Term Description**

<span id="page-7-2"></span>**2.2 Definition of Terms**

Architecture

<span id="page-8-0"></span>**3 Related Documentation**

documented in [\[2,](#page-77-1) EXP\_SWArchitecturalDecisions].

This document provides a high-level overview of the AUTOSAR Adaptive Platform architecture. It is closely related to general requirements for AUTOSAR Adaptive Platform specified in [\[4,](#page-77-3) RS\_Main] and [\[5,](#page-77-4) RS\_General], and the architectural decisions

The individual building blocks of the architecture (Functional Clusters) are specified in separate documents. Each Functional Cluster defines one or more requirements specification(s) (RS document), one or more software specification(s) (SWS document) and one or more explanatory document(s) (EXP document). Please refer to these documents for any details on the AUTOSAR Adaptive Platform standard.

9 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

In conventional automotive systems ECUs are used to replace or augment electromechanical systems. Those resource constrained,deeply-embedded ECUs typically perform basic control functions by creating electrical output signals (e.g. for actors) based on input signals (e.g. from sensors) and information from other ECUs connected to the vehicle network. Much of the control software is specifically designed and implemented for the target vehicle and does not change significantly during vehicle lifetime. The AUTOSAR Classic Platform standard addresses the needs of these

Recent and future vehicle functions, such as highly automated driving, will introduce complex and computing resource demanding software that shall fulfill strict safety, integrity and security requirements. Such software performs for example, environment perception and behavior planning, and interacts with external backend and infrastructure systems. The software in the vehicle regularly needs to be updated during the life-cycle of the vehicle, due to evolving external systems, improved or added functionality, or security problems. The AUTOSAR Classic Platform standard cannot fulfill the needs of such systems. Therefore, AUTOSAR specifies a second software platform, the AUTOSAR Adaptive Platform. It provides high-performance computing and communication mechanisms as well as a flexible software configuration, for example, to support software update over-the-air. Features that are specifically defined for the AU-TOSAR Classic Platform, such as access to electrical signals and automotive specific bus systems, can be integrated into the AUTOSAR Adaptive Platform but is not in the

This section provides an overview of the basic requirements for the AUTOSAR Adaptive Platform that impact its architecture. The corresponding requirement identifiers are provided in square brackets. Please refer to [\[4,](#page-77-3) RS\_Main] and [\[5,](#page-77-4) RS\_General] for any

The AUTOSAR Adaptive Platform aims to support resource-intensive (memory, cpu) applications on state-of-the-art hardware. Therefore, the AUTOSAR Adaptive Platform shall support high performance computing platforms [RS\_Main\_00002] as well as virtualized environments [RS\_Main\_00511]. The AUTOSAR Adaptive Platform shall be able to run multiple applications in parallel [RS\_Main\_00049], each with concurrent

10 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

11 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

**Table 4.1: Stakeholder table with roles and expectations**

12 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

forces of the AUTOSAR Adaptive Platform. Documentation of the original architectural design of the AUTOSAR Adaptive Platform standard. Documentation of identified technical risks and

chitecture. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the AUTOSAR Adaptive Platform. Guidelines and patterns for Functional

AUTOSAR Adaptive Platform. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the

form and their purpose and provided functionality. Explanation of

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

13 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

Standardization of the AUTOSAR Adaptive Platform is a worldwide distributed effort. The individual building blocks are specified by dedicated working groups in separate documents to be able to scale in that distributed setup. This impacts the way the

First, this document shows interfaces on an architectural level only. This document does not specify details of interfaces such as individual operations. This keeps redundancies and thus dependencies between this document and the documents actually specifying the individual building blocks manageable. Another consequence is that the interactions shown in this document are not based on actual operations specified in the

Second, this document aims to provide guidance for the working groups in specifying the individual building blocks by defining patterns and concepts to solve common problems. This guidance should help to build a uniform and consistent standard from

14 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

The quality attributes are organized according to the Architecture Tradeoff Analysis Method (ATAM) [\[6\]](#page-77-5) as a tree, one for each of the quality attribute categories. The leafs

**–** The software architecture shall reflect the project objectives (POs) and be the consistent source for all specifications (here: completeness with respect

**–** The standard shall not contain elements that are not traceable to POs,

15 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

16 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

17 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

18 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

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

19 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-18-0"></span>**6.2 Quality Scenarios**

Architecture

Watchdog Crypto Provider

«externalInterface» Watchdog Driver

«platformExtension... Crypto Provider

<span id="page-19-0"></span>**7 System Scope and Context**

tion partners for the AUTOSAR Adaptive Platform.

<span id="page-19-2"></span>Operating System

«externalInterface» Single-Process POSIX API

<span id="page-19-1"></span>**7.1 Adaptive Application**

«externalInterfac... Non-volatile Storage

«externalInterfac... Multi-Process System Interface

AUTOSAR Adaptive Platform

This chapter provides an overview of the AUTOSAR Adaptive Platform system context by separating the AUTOSAR Adaptive Platform and its communication partners (e.g., external systems). Considering Figure [7.1,](#page-19-2) there are three categories of communica-

Adaptive Application

«use»

«externalInterfac... TCP/IP Stack

«use» «use» «use» «use» «use» «use»

**Figure 7.1: Overview of AUTOSAR Adaptive Platform and its context**

The AUTOSAR Adaptive Platform is conceptually a middleware. AUTOSAR Adaptive Platform provides services to Adaptive Applications (cf. Section [7.1\)](#page-19-1) beyond those available from the underlying operating system, drivers, and extensions (cf. Section [7.2\)](#page-20-0). Section [7.3](#page-20-4) describes the third category that are external systems communi-

Adaptive Applications are built on the functionality provided by the AUTOSAR Adaptive Platform. They directly use the various interfaces provided by the individual building blocks of AUTOSAR Adaptive Platform described in more detail in chapter [9.](#page-27-0)

20 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

cating with (an Adaptive Application via) AUTOSAR Adaptive Platform.

Architecture

Crypto Provider is a component that provides implementations of cryptographic

The Operating System is the main component that AUTOSAR Adaptive Platform uses to provide its services. The Operating System controls processes and threads, and provides inter-process communication facilities. The Operating System also provides access to network interfaces, protocols like TCP/IP, and access to

The Watchdog is a component to control the hardware watchdog of the machine an

**AUTOSAR Adaptive Platform**

«flow» «flow»

**Figure 7.2: Overview of the AUTOSAR Adaptive Platform and external systems**

The AUTOSAR Adaptive Platform supports applications that are operated in heterogeneous environments. This section lists the external systems that AUTOSAR Adaptive

21 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

routines and hash functions to the AUTOSAR Adaptive Platform.

<span id="page-20-0"></span>**7.2 Dependencies**

<span id="page-20-1"></span>**7.2.1 Crypto Provider**

<span id="page-20-2"></span>**7.2.2 Operating System**

non-volatile storage.

<span id="page-20-3"></span>**7.2.3 Watchdog**

AUTOSAR Adaptive Platform runs on.

«flow»

<span id="page-20-4"></span>**7.3 External Systems**

Platform is intended to interface.

**Backend**

**Diagnostic Client**

Architecture

AUTOSAR AP R20-11

**AUTOSAR Classic Platform**

**Third-party Platform**

**Adaptive Application**

«flow»

«flow»

<span id="page-21-0"></span>**7.3.1 AUTOSAR Adaptive Application**

<span id="page-21-1"></span>**7.3.2 AUTOSAR Classic Platform**

<span id="page-21-2"></span>**7.3.3 Third-party Platform**

<span id="page-21-3"></span>**7.3.4 Diagnostic Client**

Adaptive Platform.

<span id="page-21-4"></span>**7.3.5 Backend**

cation via AUTOSAR Adaptive Platform.

versa.

There may be many Adaptive Applications deployed in a vehicle on different Machines. An Adaptive Application that does not run on the current instance of the AUTOSAR Adaptive Platform is therefore an external system to the AUTOSAR Adaptive Platform. Such Adaptive Applications may exchange data such as sensor or status information. During a software update of the entire vehicle, the update of the individual AUTOSAR Adaptive Platforms could be coordinated by a central Adaptive

The AUTOSAR Classic Platform is the main platform for deeply-embedded applications such as sensor/actor systems. Adaptive Applications may require access for example to sensor data provided by an AUTOSAR Classic Platform ECU and vice

Besides the both platforms (AUTOSAR Adaptive Platform and AUTOSAR Classic Platform) provided by AUTOSAR, there may be ECUs in a vehicle and other systems that are built on different platforms that need to communicate with an Adaptive Appli-

A Diagnostic Client uses the diagnostic services provided by the AUTOSAR

A Backend system provides Software Packages for download and controls the

22 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

update process via Update and Configuration Management.

Application that makes use of the UCM Master addon to UCM.

Architecture

The AUTOSAR Adaptive Platform is a standard for an automotive middleware. It is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to its implementers by defining requirements and software

To support the complex applications, while allowing maximum flexibility and scalability in processing distribution and compute resource allocations, AUTOSAR Adaptive Platform follows the concept of a service-oriented architecture (SOA). In a serviceoriented architecture a system consists of a set of services, in which one may use another in turn, and applications that use one or more of the services depending on its needs. Often service-oriented architectures exhibit system-of-system characteristics, which AUTOSAR Adaptive Platform also has. A service, for instance, may reside on a local ECU that an application also runs, or it can be on a remote ECU, which is also running another instance of AP. The application code is the same in both cases the communication infrastructure will take care of the difference providing transparent communication. Another way to look at this architecture is that of distributed computing, communicating over some form of message passing. At large, all these represent the same concept. This message passing, communication-based architecture can also benefit from the rise of fast and high-bandwidth communication such as Ethernet.

The building blocks of the AUTOSAR Adaptive Platform architecture are refined stepby-step in this document according to the model depicted in figure [8.1.](#page-23-4) The top-level categories are chosen to give an overview from a users perspective what kind of functionality the AUTOSAR Adaptive Platform provides. A category contains one or more Functional Clusters. The Functional Clusters of the AUTOSAR Adaptive Platform are defined to group a specific coherent technical functionality. Functional Clusters themselves specify a set of interfaces and components to provide and realize that technical functionality. The building block view also contains information of the Functional Clusters interdependencies based on interfaces from other Functional Clusters they use. However, note that these interdependencies are recommendations rather than strict specifications because they would constrain implementa-

23 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

specifications that need to be fulfilled without specifying how.

<span id="page-22-0"></span>**8 Solution Strategy**

<span id="page-22-1"></span>**8.1 Architectural Approach**

<span id="page-22-2"></span>**8.2 Decomposition Strategy**

tions.

Architecture

**Category**

**Functional Cluster**

1..\*

<span id="page-23-4"></span>**Interface Component** 1..\* 1..\*

**Figure 8.1: Type model of building blocks**

C++ is the programming language of choice for the AUTOSAR Adaptive Platform and Adaptive Applications. C++ was chosen due to its safer programming model (compared to C) and availability of certified compilers that produce highly optimized machine code. Such properties are especially important for safety- and performancecritical, real-time applications (such as typical Adaptive Applications) where C++

Although the design for AUTOSAR Adaptive Platform as a service-oriented architecture inherently leverages parallel processing, the advancement of (heterogeneous) manycore processors offers additional opportunities. The AUTOSAR Adaptive Platform is designed to scale its functionality and performance as (heterogeneous) many-core technologies advance. Hardware and platform interface specifications are one part of that equation. However, advancements in operating system and hypervisor technologies as well as development tools (for example automatic parallelization) are also crucial and are to be fulfilled by AUTOSAR Adaptive Platform providers, the software

The architecture of the AUTOSAR Adaptive Platform is based on several design prin-

24 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

has become more and more popular in the software industry and academics.

<span id="page-23-0"></span>**8.3 Technology**

<span id="page-23-1"></span>**8.3.1 Implementation Language**

<span id="page-23-2"></span>**8.3.2 Parallel Processing**

industry, and academics.

<span id="page-23-3"></span>**8.4 Design Principles**

ciples that are outlined below.

Architecture

<span id="page-24-0"></span>**8.4.1 Leveraging existing standards**

superficially hard to understand.

**8.4.2.1 Single-responsibility Principle**

**8.4.2.2 Interface Segregation Principle**

<span id="page-24-1"></span>**8.4.2 SOLID principles**

aligned with its responsibility.

face.

AUTOSAR Adaptive Platform aims to leverage existing standards and specifications wherever possible. For example, AUTOSAR Adaptive Platform ist built on the existing and open C++ standard (cf. Section [8.3.1\)](#page-23-1) to facilitate a faster development of the AUTOSAR Adaptive Platform itself and benefiting from the eco-systems of such standards. It is, therefore, a critical focus in developing the AUTOSAR Adaptive Platform specification not to casually introduce a new replacement functionality that an existing standard already offers. For instance, no new interfaces are casually introduced just because an existing standard provides the functionality required but the interface is

The SOLID principles [\[7\]](#page-77-6) are a central part of the design principles of AUTOSAR. While these five principles are all valid, only the Single-responsibility Principle, the Interface Segregation Principle and the Dependency Inversion Principle are relevant on the ab-

The single-responsibility principle (SRP,SWEBOK3) [\[7\]](#page-77-6) states that a component or class should be responsible for a single part of the overall functionality provided by the software. That responsibility should be encapsulated by the component or class. The services provided by the component or class (via its interface(s)) should be closely

The single-responsibility principle minimizes the reasons (i.e. a change to the single responsibility) that require a change to its interface. Thus, it minimizes impact on clients

The interface segregation principle (ISP) [\[7\]](#page-77-6), [\[8\]](#page-77-7) states that clients should not be forced to depend on methods that they don't use. As a consequence of the interface segre-

Similar to the single-responsibility principle, the segregation of interfaces reduce the impact of a change to an interface to the clients and suppliers of an segregated inter-

25 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of such an interface and leads to a more maintainable architecture (or code).

gation principle, interfaces should be split up to reflect different roles of clients.

straction level of this document. Therefore, they are elaborated in the following.

Architecture

**8.4.2.3 Dependency Inversion Principle**

mentation) should depend on abstractions.

<span id="page-25-0"></span>**8.4.3 Acyclic Dependencies Principle**

reduced behavioral dynamics might be:

• Pre-determination of the service discovery process

• Fixed allocation of processes to CPU cores

• Access to pre-existing files in the file-system only

• Restriction of dynamic memory allocation to the startup phase only

26 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Fair scheduling policy in addition to priority-based scheduling

building blocks should form a directed acyclic graph.

to perform proper integration tests.

deployment.

<span id="page-25-1"></span>**8.5 Deployment**

The dependency inversion principle (DIP) [\[7\]](#page-77-6), [\[8\]](#page-77-7) states that high-level building blocks should not depend on low-level building blocks. Both should depend on abstractions (e.g. interfaces). Furthermore, the dependency inversion principle states that abstractions (e.g. interfaces) should not depend on details. Details (e.g. a concrete imple-

The dependency inversion principle results in a decoupling of the implementations of building blocks. This is important to scale implementation efforts (cf. Section [5.2\)](#page-13-0) and

The acyclic dependencies principle (ADP) [\[7\]](#page-77-6), [\[8\]](#page-77-7) states that dependencies between

The acyclic dependencies principle helps to identify participating building blocks and reason about error propagation and freedom from interference. In general, it also reduces the extend of building blocks to consider during activities such as test, build and

The AUTOSAR Adaptive Platform supports the incremental deployment of applications, where resources and communications are managed dynamically to reduce the effort for software development and integration, enabling short iteration cycles. Incremental deployment also supports explorative software development phases. For product delivery, the AUTOSAR Adaptive Platform allows the system integrator to carefully limit dynamic behavior to reduce the risk of unwanted or adverse effects allowing safety qualification. Dynamic behavior of an application will be limited by constraints stated in the Execution Manifest (cf. Section [12.8\)](#page-71-0), for example, dynamic allocation of resources and communication paths are only possible in defined ways, within configured ranges. Implementations of an AUTOSAR Adaptive Platform may further remove dynamic capabilities from the software configuration for production use. Examples of

Architecture

• Constraints for AUTOSAR Adaptive Platform API usage by applications

The AUTOSAR Adaptive Platform standard uses a dedicated implementation of the standard (AUTOSAR Adaptive Platform Demonstrator) to validate the requirements and to verify the (still abstract) software design imposed by the individual software

27 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Execution of authenticated code only

<span id="page-26-0"></span>**8.6 Verification and Validation**

specifications.

Architecture

This chapter provides an overview of the static structure of the AUTOSAR Adaptive Platform by describing the high-level building blocks and their inter-dependencies. Please note that the use of interfaces between Functional Clusters in the AU-TOSAR Adaptive Platform is currently not standardized. Some aspects, for example, access management, are also not yet fully incorporated and standardized in all Func-

Figure [9.1](#page-27-3) provides an overview of the different categories of building blocks available in the AUTOSAR Adaptive Platform. The categories are explained in more detail in the

<span id="page-27-3"></span>**Figure 9.1: Overview of AUTOSAR Adaptive Platform and its building blocks**

The UML diagrams presented in this chapter use a UML profile to provide a more precise semantics of the elements and relationships. Table [9.1](#page-28-1) provides an overview

28 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of the stereotypes in that profile and their semantics.

**Runtime Communication Storage**

**Security Safety Configuration**

<span id="page-27-0"></span>**9 Building Block View**

tional Clusters.

<span id="page-27-1"></span>**9.1 Overview**

subsequent sections.

**AUTOSAR Adaptive Platform**

**Diagnostics**

<span id="page-27-2"></span>**9.1.1 Stereotypes**

Architecture

Adaptive Applications directly. Components within the AUTOSAR Adaptive Plat-

by components within the AUTOSAR Adap-

tionality of the AUTOSAR Adaptive Platform. Such interfaces are not intended to be used by Adaptive Applications directly.

stricted to be used by specific application components only. This applies in particular to interfaces used by State Management. State Management is considered to be a part of an Adaptive Application. However, State Management access to interfaces, for example, provided by Execution Management, that are not intended to be used by any other part of an Adaptive Ap-

form may use such interfaces as well.

<span id="page-28-1"></span>**Stereotype Metaclass Semantics**

platformExtension-

restrictedApplication-

Interface

Interface

<span id="page-28-0"></span>**9.2 Runtime**

**Operating System Interface**

applicationInterface Interface An interface that is intended to be used by

externalInterface Interface An interface that is provided by an external

internalInterface Interface An interface that is intended to be used only

**Table 9.1: Overview of Stereotypes**

**Figure 9.2: Overview of Runtime and its building blocks**

29 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**Execution Management State Management Log and Trace Core**

component.

plication.

tive Platform itself.

Interface An interface that is used to extend the func-

Interface An applicationInterface that is re-

Architecture

**State Management**

«restrictedApplicationInterface» **State Client** + SetState(FunctionGroupState): Future

«use»

**Operating System**

«externalInterface» **Multi-Process System Interface** + SetProcessConfiguration() + StartProcess() + TerminateProcess()

«use»

<span id="page-29-0"></span>**9.2.1 Execution Management**

«applicationInterface» **Execution Client** + ReportExecutionState(ExecutionState): Result

**Platform Health Monitor**

«use»

source Groups provided by the Operating System.

«internalInterface» **Request Execution Info**

+ GetFunctionGroupStates() + GetProcessStates()

**9.2.1.1 Responsibilities**

**Execution Management**

**Figure 9.3: Overview of Execution Management**

Execution Management is responsible to control Processes of the AUTOSAR Adaptive Platform and Adaptive Applications. That is, it starts, configures, and stops Processes as configured in Function Group States using interfaces of the Operating System. The Operating System is responsible for runtime scheduling of those Process. The configuration of Processes that Execution Management performs includes limiting their resource consumption (CPU time, memory) using Re-

Execution Management is the entry point of AUTOSAR Adaptive Platform and is started by the Operating System during system boot. Execution Management then controls the startup and shutdown of the AUTOSAR Adaptive Platform (see Section [10.2.1](#page-55-3) for details). Execution Management optionally supports authenticated

30 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«applicationInterface» **Deterministic Client** + GetActivationTime() + GetNextActivationTime() + GetRandom() + RunWorkerPool() + WaitForNextActivation()

Architecture

startup where it maintains the chain of trust when starting from a Trust Anchor. During authenticated startup Execution Management validates the authenticity and integrity of Processes and will prevent their execution if violations are detected. Through

The Deterministic Client interface provides the functionality to run a cyclic de-

Deterministic execution provides a mechanism such that a calculation using a given input data set always produces a consistent output within a bounded time. There is a distinction between time and data determinism. Time determinism states that the output is always produced by a fixed deadline. Data determinism refers to generating always the same output from the same input data set and internal state. In the AUTOSAR Adaptive Platform, time determinism has to be handled by the provisioning of sufficient resources. The support for data determinism is provided by Execution

If a software lockstep is used, Execution Management interacts with the software lockstep framework to ensure identical behavior of the redundantly executed Pro-

Execution Management also interacts with Communication Management to syn-

The Execution Client interface provides functionality for a Process to report its

The State Client interface provides functionality to request entering a Function Group State. This interface is intended to be used by State Management only.

State Management determines the desired state of the Function Groups that run on an AUTOSAR Adaptive Platform and requests corresponding state transitions via the State Client interface. Execution Management will start/stop Processes to reflect the configuration of the Function Group State made by the integrator

31 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Management through the Deterministic Client interface.

these mechanisms, a trusted platform can be established (cf. Section [12.12\)](#page-73-0).

**9.2.1.2 Provided Interfaces**

terministic execution.

cesses.

**Deterministic Client (applicationInterface)**

chronize data handling with cycle activation.

**Execution Client (applicationInterface)**

execution state to Execution Management.

**State Client (restrictedApplicationInterface)**

and report the result back to State Management.

Architecture

**Request Execution Info (internalInterface)**

ping Processes via the Operating System.

**9.2.1.3 Required Interfaces**

**Multi-Process System Interface**

tion about Processes and Function Group States.

The Request Execution Info interface provides functionality to retrieve informa-

Execution Management should use this interface for starting, controlling, and stop-

32 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

Interface is obsolete and creates dependency cycles.

<span id="page-32-0"></span>**9.2.2 State Management**

**Update and Configuration Management**

**9.2.2.1 Responsibilities**

«applicationInterface» **Package Management** + CurrentStatus + GetSwClusterInfo() + GetSwPackages()

«use»

«use»

**Platform Health Monitor**

«restrictedApplicationInterf... **Machine Manager**

«use»

+ ResetMachine()

«restrictedApplicationInterface» **State Client** + SetState(FunctionGroupState): Future

**Execution Management**

**Figure 9.4: Overview of State Management**

State Management determines the desired target state of the AUTOSAR Runtime for Adaptive Applications based on various application-specific inputs. That target state is the set of active Function Group States of all Function Groups running on

33 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«applicationInterface» **Execution Client** + ReportExecutionState(ExecutionState): Result

«use»

**State Management**

«use»

**Diagnostic Management**

«internalInterface» **Function Group State** + FunctionGroupState + ReleaseRequest() + RequestState()

«use»

Architecture

AUTOSAR AP R20-11

«restrictedApplicationInterface» **NetworkState** + NetworkCurrentState() + NetworkRequestedState()

«use»

**Network Management**

the AUTOSAR Runtime for Adaptive Applications. State Management delegates to Execution Management to switch the individual Function Groups to the respec-

State Management is a unique component in the AUTOSAR Adaptive Platform because it is not part of a AUTOSAR Adaptive Platform stack. The logic of State Management currently needs to be implemented as application-specific code and then

The (obsolete) Function Group State interface provides functionality to request a switch to a Function Group State. It is still included in the current release due to

State Management should use the Execution Client interface to report its own

State Management should use the State Client interface to request transitions

State Management should use the Network State interface to trigger activation and deactivation of (partial) networks and to subscribe for corresponding activation and

State Management should use the Package Management interface to subscribe for status changes of Update and Configuration Management. State Management shall use this information to prevent shutdown of the AUTOSAR Runtime for

34 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

compatibility reasons with Update and Configuration Management.

configured and integrated with an AUTOSAR Adaptive Platform stack.

tive Function Group States.

**9.2.2.2 Provided Interfaces**

**9.2.2.3 Required Interfaces**

to Function Group States.

**Execution Client**

**State Client**

**Network State**

deactivation events.

**Package Management**

**Function Group State (internalInterface)**

execution state back to Execution Management.

Architecture

Adaptive Applications while an update session is running and to reload/restart relevant parts of the application and AUTOSAR Runtime for Adaptive Applications after an

> «applicationInterface» **Logger** + LogDebug(): void + LogError(): void + LogFatal(): void + LogInfo(): void + LogVerbose(): void + LogWarn(): void

> > **Log and Trace**

«applicationInterface» **Time Base Resource**

«use»

**Time Synchronization**

**Figure 9.5: Overview of Log and Trace**

Log and Trace provides functionality to build and log messages of different severity. An Adaptive Application can be configured to forward log messages to various sinks, for example to a network, a serial bus, the console, and to non-volatile storage.

35 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

The Logger interface provides functionality to log textual messages.

update has been applied.

<span id="page-34-0"></span>**9.2.3 Log and Trace**

**9.2.3.1 Responsibilities**

**9.2.3.2 Provided Interfaces**

**Logger (applicationInterface)**

Architecture

The Time Base Resource interface should be used to determine timestamps for log

«applicationInterface» **Process Termination**

+ Abort() + SetAbortHandler()

**Core**

**Figure 9.6: Overview of Core**

Core provides functionality for initialization and de-initialization of the AUTOSAR Run-

The Runtime Controller interface provides functionality for initialization and de-

The Process Termination interface provides functionality to terminate the current

36 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Application Initializer does not require any standardized interfaces.

«applicationInterface» **Runtime Controller**

time for Adaptive Applications as well as termination of Processes.

initialization of the AUTOSAR Runtime for Adaptive Applications.

+ Deinitialize() + Initialize()

**9.2.3.3 Required Interfaces**

**Time Base Resource**

**9.2.4.1 Responsibilities**

**9.2.4.2 Provided Interfaces**

**9.2.4.3 Required Interfaces**

Process.

**Runtime Controller (applicationInterface)**

**Process Termination (applicationInterface)**

messages.

<span id="page-35-0"></span>**9.2.4 Core**

Architecture

<span id="page-36-0"></span>**9.2.5 Operating System Interface**

**9.2.5.1 Responsibilities**

Library).

are provided as well but no file system APIs.

**Operating System Interface**

**Operating System**

**Figure 9.7: Overview of Operating System Interface**

The Operating System Interface provides functionality for implementing multithreaded real-time embedded applications and corresponds to the [\[9,](#page-77-8) POSIX PSE51 profile]. That profile provides support to create Threads that may be executed in parallel on modern multi-core processors and to control their properties such as stack memory or their scheduling. In addition, primitives for shared resource access are provided such as Semaphores or memory locking. Asynchronous (real-time) signals and message passing enable inter-process communication. High resolution timers and clocks are provided to control real-time behavior precisely. Some input/output functions

POSIX PSE51 and the Operating System Interface do not provide any means to execute and control Processes. Processes (of the AUTOSAR Adaptive Platform) are entirely controlled by Execution Management via non-standardized interfaces.

Note that a typical AUTOSAR Adaptive Platform stack will not provide an actual implementation of the Operating System Interface because all functionality is already provided by standard libraries of the programming language (e.g. Standard C++

37 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«externalInterface» **Single-Process POSIX API**

«use»

«applicationInterface» **Operating System Interface** Architecture

**9.2.5.2 Provided Interfaces**

**9.2.5.3 Required Interfaces**

**Single-Process POSIX API**

<span id="page-37-0"></span>**9.3 Communication**

**Operating System Interface (applicationInterface)**

control of Threads to the Operating System.

The Operating System Interface is used by Adaptive Applications to create, configure and control multiple Threads with support for real-time guarantees.

The Single-Process POSIX API is used to delegate creation, configuration and

**Communication Management Network Management Time Synchronization**

**Figure 9.8: Overview of Communication and its building blocks**

38 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

**Management**

**Cryptography Registry**

«internalInterface» **Policy Decision Point** + CheckAccess(): boolean

<span id="page-38-0"></span>**9.3.1 Communication Management**

«externalInterface» **TCP/IP Stack**

**Log and Trace**

**9.3.1.1 Responsibilities**

«applicationInterface» **Logger** + LogDebug(): void + LogError(): void + LogFatal(): void + LogInfo(): void + LogVerbose(): void + LogWarn(): void

«use»

«applicationInterface» **Raw Data Interface** + ReadRawData() + WriteRawData()

**Communication Management**

«applicationInterface» **Service Interface**

+ GetField() + InvokeMethod() + ReceiveEvent() + RegisterMethod() + SendEvent() + SetField()

«applicationInterface» **Operating System Interface**

«use» «use» «use»

**Operating System Interface**

providers and respective proxies for service consumers.

**Operating System Identity and Access**

**Figure 9.9: Overview of Communication Management**

Communication Management is responsible for all levels of service-oriented and raw communication between applications in a distributed real-time embedded environment. That is, intra-process communication, inter-process communication and intermachine communication. The latter is also possible with AUTOSAR Classic Platforms and third-party platforms. Communication paths can be established at design-, startup-, and run-time. Communication Management consists of a generic part that handles brokering and configuration as well as (potentially generated) skeletons for service

39 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«applicationInterface» **Crypto Stack**

Architecture

«internalInterface» **Manifest Accessor**

«use» «use»

AUTOSAR AP R20-11

«applicationInterface» **Service Registry**

+ FindService() + OfferService()

**9.3.1.2 Provided Interfaces**

data.

during runtime.

**Logger**

**TCP/IP Stack**

machine communication.

**Operating System Interface**

tions for intra- and inter-process communication.

**Service Interface (applicationInterface)**

**Raw Data Interface (applicationInterface)**

**Service Registry (applicationInterface)**

**9.3.1.3 Required Interfaces**

The Service Interface is used for service-oriented communication.

Extensions are provided for secure communication and quality of service.

The Logger interface should be used to log for example failed checks.

A service consists of a combination of Events, Fields, and Methods. The Service Interface supports both synchronous callback-based communication (e.g., service method calls) and asynchronous communication (e.g., field changes, events).

The Raw Data Interface provides functionality to send and receive streams of raw

The Service Registry provides functionality to register and to discover services

The TCP/IP Stack interface should be used to control network connections for inter-

The Operating System Interface interface should be used to control connec-

40 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

The Crypto Application Interface should be used for end-to-end protection

The Manifest Accessor should be used to read service configuration from the

The Policy Decision Point interface should be used to check access.

**State Management**

«restrictedApplicationInterface» **NetworkState**

«use»

**Network Management**

«externalInterface» **TCP/IP Stack**

**Figure 9.10: Overview of Network Management**

Network Management provides functionality to request and query the network states

41 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

for logical network handles that can be mapped to physical or partial networks.

«use»

+ NetworkCurrentState() + NetworkRequestedState()

(integrity, authenticity, confidentiality) of communication channels.

**Crypto Application Interface**

**Manifest Accessor**

**Policy Decision Point**

<span id="page-40-0"></span>**9.3.2 Network Management**

**9.3.2.1 Responsibilities**

Manifests.

Architecture

**9.3.2.2 Provided Interfaces**

**9.3.2.3 Required Interfaces**

<span id="page-41-0"></span>**9.3.3 Time Synchronization**

**9.3.3.1 Responsibilities**

them at an accurate point in time.

**TCP/IP Stack**

**Network State (restrictedApplicationInterface)**

The Network State interface is used to request and query the network states for

Network Management should use the functionality of the underlying TCP/IP Stack

«applicationInterface» **Time Base Resource**

**Time Synchronization**

«externalInterface» **TCP/IP Stack**

**Figure 9.11: Overview of TimeSynchronization**

Time Synchronization provides synchronized time information in distributed applications. Synchronized time information between different applications and/or Machines is of paramount importance when the correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger

42 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use»

to send or receive Network Management messages on the physical networks.

logical network handles. It is intended to be used by State Management only.

Architecture

«applicationInterface» Data Management + RegisterApplicationDataUpdateCallback()

+ ResetPersistency() + UpdatePersistency()

«externalInterface» Non-volatile Storage

Operating System

**9.3.3.2 Provided Interfaces**

**9.3.3.3 Required Interfaces**

**TCP/IP Stack**

<span id="page-42-0"></span>**9.4 Storage**

<span id="page-42-1"></span>**9.4.1 Persistency**

«applicationInterface» Key-Value Storage

«applicationInterface» File Storage

«applicationInterface» Crypto Stack

Cryptography

**Time Base Resource (applicationInterface)**

The Time Base Resource interface is used retrieve and update time information.

The TCP/IP Stack should be used to perform synchronization via network.

**Persistency**

**Figure 9.12: Overview of Storage and its building blocks**

«applicationInterface» Redundancy Handling + RegisterRecoveryReportCallback()

Persistency

«use» «use»

**Figure 9.13: Overview of Persistency**

43 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

Persistency provides functionality to store and retrieve information to/from non-

Persistent data is always private to one Process and is persisted across boot and ignition cycles. There is no mechanism available to share data between different Processes using Persistency to prevent a second path of data exchange besides Communication Management. However, Persistency supports concurrent access from multiple threads of the same application running in the context of the same

Persistency offers integrity of the stored data and provides error detection and correction schemes. Persistency also offers confidentiality of the stored data using

The File Storage interface provides read and write access to plain files that may

The Key-Value Storage interface provides read and write access to data structured as key-value pairs. It supports strings as keys and all primitive types supported by AUTOSAR Adaptive Platform as values. Besides the plain types, Persistency shall store serialized binary data which are given by ara::core::Vector of ara:-

As Persistency supports redundant storage of data and files, an error in the stored data can be fixed implicitly by using the redundantly stored data. Only if this fails, an error will occur. The Redundancy Handling interface provides a way to track

44 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

:core::Byte as well as arbitrary CppImplementationDataTypes.

whether storage errors have been fixed using the available redundancy.

Persistency offers statistics, for example, the number of used resources.

**9.4.1.1 Responsibilities**

Process.

encryption.

volatile storage of a Machine.

**9.4.1.2 Provided Interfaces**

be used to store arbitrary data.

**File Storage (applicationInterface)**

**Key-Value Storage (applicationInterface)**

**Redundancy Handling (applicationInterface)**

Architecture

**Data Management (applicationInterface)**

after an software update) and data reset.

**9.4.1.3 Required Interfaces**

**Crypto Stack**

the stored data.

age.

**Non-volatile Storage**

<span id="page-44-0"></span>**9.5 Security**

The Data Management interface provides functionality to trigger data migration (e.g.,

The Crypto Stack interface should be used to ensure integrity and confidentiality of

The Non-volatile Storage interface should be used to access non-volatile stor-

**Cryptography Identity and Access Management**

**Figure 9.14: Overview of Security and its building blocks**

45 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

«platformExtensionInterface» **Crypto Provider**

«use»

**Cryptography**

**Figure 9.15: Overview of Cryptography**

Cryptography provides various cryptographic routines to ensure confidentiality of data, to ensure integrity of data (e.g., using hashes), and auxiliary functions for example key management and random number generation. Cryptography is designed to support encapsulation of security-sensitive operations and decisions in a separate component, such as a Hardware Security Module (HSM). Additional protection of keys and key usage can be provided by constraining keys to particular usages (e.g., decryptonly), or limiting the availability of keys to individual applications as reported by Iden-

Depending on application support, Cryptography can also be used to protect session keys and intermediate secrets when processing cryptographic protocols such as TLS

46 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use»

**Diagnostic Management**

«use»

«applicationInterface» **Crypto Stack**

«use»

**Management**

**Persistency Communication**

«use»

**Crypto Provider**

<span id="page-45-0"></span>**9.5.1 Cryptography**

**Identity and Access Management**

**9.5.1.1 Responsibilities**

tity and Access Management.

and SecOC.

«internalInterface» **Policy Decision Point** + CheckAccess(): boolean

«use»

«internalInterface» **Crypto Service Manager**

**Update and Configuration Management**

Architecture

**9.5.1.2 Provided Interfaces**

tive Applications.

ment and certificate storage.

**9.5.1.3 Required Interfaces**

libraries or hardware drivers.

control decisions, for example on keys.

**Policy Decision Point**

**Crypto Provider**

**Crypto Stack (applicationInterface)**

**Crypto Service Manager (internalInterface)**

The Crypto Stack provides cryptographic routines and auxiliary functions to Adap-

The Crypto Service Manager provides internal functionality for access manage-

Cryptography should use the Crypto Provider interface to access the actual implementation of cryptographic routines and auxiliary functions provided by external

Cryptography should use the Policy Decision Point interface to make access

47 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

«use»

<span id="page-47-0"></span>**9.5.2 Identity and Access Management**

**9.5.2.1 Responsibilities**

**9.5.2.2 Provided Interface**

**Policy Decision Point (internalInterface)**

deployment.

control decision.

«use»

**Identity and Access Management**

> «internalInterface» **Manifest Accessor**

«use»

**Registry**

**Figure 9.16: Overview of Identity and Access Management**

Identity and Access Management checks access to resources of the AUTOSAR Adaptive Platform, for example, on Service Interfaces and Functional Clusters. Identity and Access Management hereby introduces access control for Adaptive Applications and protection against privilege escalation in case of attacks. In addition, Identity and Access Management enables integrators to verify access on resources requested by Adaptive Applications in advance during

The Policy Decision Point interface provides functionality to make an access

48 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«internalInterface» **Policy Decision Point** + CheckAccess(): boolean

«use»

**Communication Management Cryptography Diagnostic Management**

Architecture

Intents of Adaptive Applications are stored in the application manifest and need

**Platform Health Monitor**

**Figure 9.17: Overview of Safety and its building blocks**

**State Management Execution Management**

«use»

«internalInterface» **Request Execution Info** + GetFunctionGroupStates() + GetProcessStates()

«use»

**Platform Health Monitor**

«applicationInterface» **Supervised Entity** + GetSupervisionStatus(): void + ReportCheckpoint()

> «externalInterface» **Watchdog Driver**

«use»

**Watchdog**

**Figure 9.18: Overview of Platform Health Management**

49 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

+ Disable() + Enable() + Reset()

to be extracted by Identity and Access Management.

«use» «use»

**9.5.2.3 Required Interfaces**

<span id="page-48-1"></span>**9.6.1 Platform Health Management**

«restrictedApplicationInt... **Machine Manager** + ResetMachine()

**Manifest Accessor**

<span id="page-48-0"></span>**9.6 Safety**

Architecture

Platform Health Management performs (aliveness, logical, and deadline) supervision of Processes in safety-critical setups and reports failures to State Management. Platform Health Management also controls the Watchdog that in turn

Alive Supervision checks that a supervised entity is not running too frequently and not too rarely. Deadline Supervision checks that steps in a supervised entity are executed within the configured minimum and maximum time. Logical Supervision checks that the control flow during execution matches the designed control flow. All types of supervision can be used independently and are performed based on

State Management and Execution Management are the fundamental Functional Clusters of the AUTOSAR Adaptive Platform and need to run and work properly in any case. Therefore, Platform Health Management shall always supervise the corresponding Processes for State Management and Execution Management. Supervision failures in these Processes shall be recovered by a reset of the Machine since the normal way of error recovery (via Execution Management

The Machine Manager interface provides functionality to trigger a reset of the Ma-

The Supervised Entity interface provides functionality to report Checkpoints to Platform Health Management, for example that a certain milestone in the control

Platform Health Management shall use the Watchdog Driver to control the

50 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**9.6.1.1 Responsibilities**

supervises the Platform Health Management.

reporting of Checkpoints by the supervised entity.

and State Management) is no longer reliable.

**Machine Manager (restrictedApplicationInterface)**

**Supervised Entity (applicationInterface)**

**9.6.1.2 Provided Interfaces**

flow has been reached.

**Watchdog Driver**

Watchdog.

**9.6.1.3 Required Interfaces**

chine.

Architecture

Platform Health Management should use the Request Execution Info to retrieve information about active Processes and Function Group States and en-

**Figure 9.19: Overview of Configuration and its building blocks**

Update and Configuration Management

«applicationInterface» Package Management

«use»

+ CurrentStatus + GetSwPackages()

State Management

«use» «use»

«applicationInterface» Crypto Stack

«applicationInterface» Logger + LogDebug(): void + LogError(): void + LogFatal(): void + LogInfo(): void + LogVerbose(): void + LogWarn(): void

«use»

«applicationInterface» Vehicle Package Management + GetSwPackages() + SwPackageInventory()

Log and Trace

Cryptography

**Figure 9.20: Overview of Update and Configuration Management**

51 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**Update and Configuration Management Registry**

**Request Execution Info**

<span id="page-50-0"></span>**9.7 Configuration**

able / disable its supervisions accordingly.

<span id="page-50-1"></span>**9.7.1 Update and Configuration Management**

«internalInterface» Function Group State + FunctionGroupState + ReleaseRequest() + RequestState()

«use»

Communication Management

«applicationInterface» Raw Data Interface + ReadRawData() + WriteRawData()

Architecture

Update and Configuration Management is responsible for updating, installing, removing and keeping a record of the software on an AUTOSAR Adaptive Platform in a safe and secure way. Hereby, Update and Configuration Management enables to update the software and its configuration flexibly through over-the-air updates (OTA).

The Package Management interface provides provides functionality to download, process, activate and remove Software Packages. Additionally, Package Management provides the status of ongoing updates to State Management in order to prevent switching into unsafe states during updates and shutdowns of the system dur-

The Vehicle Package Management interface provides functionality methods to

Update and Configuration Management should use the Raw Data Inter-

Update and Configuration Management should check the integrity and authen-

Update and Configuration Management should use the Logger interface to

52 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

face for raw data transfers, for example transfer of Software Packages.

ticity of software packages using functionality of the Crypto Stack.

**9.7.1.1 Responsibilities**

**9.7.1.2 Provided Interfaces**

ing the update process.

**9.7.1.3 Required Interfaces**

**Raw Data Interface**

**Crypto Stack**

**Logger**

write log messages.

**Package Management (applicationInterface)**

**Vehicle Package Management (applicationInterface)**

download, process, activate and remove Vehicle Packages.

Architecture

Update and Configuration Management should use the Function Group State interface to bring the AUTOSAR Runtime for Adaptive Applications into a state

**Registry**

**Figure 9.21: Overview of Registry**

The Registry is an internal component of the AUTOSAR Adaptive Platform that provides access the information stored in Manifests. It is not intended to be used by

The Manifest Accessor interface is used to access data stored in Manifests, for

53 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

This component does not require any standardized interfaces.

«internalInterface» **Manifest Accessor**

«use» «use»

**Identity and Access Management**

**Communication Management**

**Function Group State**

<span id="page-52-0"></span>**9.7.2 Registry**

**9.7.2.1 Responsibilities**

Adaptive Applications directly.

**Manifest Accessor (internalInterface)**

**9.7.2.2 Provided Interfaces**

example configuration settings.

**9.7.2.3 Required Interfaces**

that is safe before applying a software update.

Architecture

**Diagnostic Management**

**Figure 9.22: Overview of Diagnostics and its building blocks**

**Diagnostic Management**

«applicationInterface» **Logger** + LogDebug(): void + LogError(): void + LogFatal(): void + LogInfo(): void + LogVerbose(): void + LogWarn(): void

**Figure 9.23: Overview of Diagnostic Management**

Diagnostic Management is responsible for handling diagnostic events produced by the individual Processes running in an AUTOSAR Runtime for Adaptive Applications. Diagnostic Management stores such events and the associated data persistently according to rendition policies. Diagnostic Management also provides access to diagnostic data for external Diagnostic Clients via standardized network protocols (ISO 14229-5 (UDSonIP) which is based on the ISO 14229-1 (UDS) and ISO 13400-2

54 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«use» «use» «use» «use»

«internalInterface» **Policy Decision Point** + CheckAccess(): boolean

**Identity and Access Management**

«externalInterface» **TCP/IP Stack**

«use»

**Persistency Operating System Log and Trace**

<span id="page-53-0"></span>**9.8 Diagnostics**

<span id="page-53-1"></span>**9.8.1 Diagnostic Management**

«applicationInterface» **Diagnostic Interface**

«applicationInterface» **File Storage**

**9.8.1.1 Responsibilities**

(DoIP)).

Architecture

AUTOSAR AP R20-11

«applicationInterface» **Crypto Stack**

«platformExtensionInterface» **UDS Transport Protocol API**

**Cryptography**

**9.8.1.2 Provided Interfaces**

store them persistently.

specific implementation.

**File Storage**

**TCP/IP Stack**

**Logger**

**Policy Decision Point**

nostic Clients.

diagnostic sessions.

**Crypto Stack**

**9.8.1.3 Required Interfaces**

**Diagnostic Interface (applicationInterface)**

**UDS Transport Protocol API (platformExtensionInterface)**

Diagnostic Clients using the UDSonIP protocol.

The Diagnostic Interface provides functionality to create diagnostic events and

The UDS Transport Protocol API provides functionality to extend the AUTOSAR Adaptive Platform with UDS transport layer implementations, for example with an OEM

DM should use the File Storage interface to store diagnostic data persistently.

The TCP/IP Stack is used to accept and control network connections from external

DM should use the Policy Decision Point interface to check access of Diag-

DM should use the Crypto Stack interface for example to perform authentication of

55 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

DM should use the Logger interface to log errors and diagnostic events.

Architecture

This chapter shows the original design approach of the AUTOSAR Adaptive Platform for implementing selected use cases. The presented use cases currently cover just a small part of the functionality of the AUTOSAR Adaptive Platform. More use cases will be added in future versions of this document. Please note that individual implementations of the AUTOSAR Adaptive Platform may always choose a different design internally. Thus, interaction partners, the type of messages, and their order may differ.

The use cases are categorized in the subsequent sections. Section [10.2](#page-55-2) groups the use cases that control the lifecycle of an AUTOSAR Runtime for Adaptive Applications. Section [10.3](#page-59-0) lists use cases for communication with external systems. Section [10.4](#page-60-0) demonstrates how Adaptive Applications can be installed and how they and the

<span id="page-55-2"></span>**10.2 AUTOSAR Runtime for Adaptive Applications Lifecycle**

State Management and Platform Health Management Processes.

During the startup of a machine the Operating System performs initialization steps in an implementation-specific way. These steps include starting any middleware related to the Operating System, including device-drivers and services handling low-level middleware. In addition, Execution Management is started as the entry point of the AUTOSAR Runtime for Adaptive Applications. Execution Management then controls the startup of the AUTOSAR Runtime for Adaptive Applications by starting

After State Management and Platform Health Management are started, State Management takes control over the initialization of the AUTOSAR Adaptive Platform by requesting a transition to the standardized Machine State Startup from Execution Management. After the rest of the AUTOSAR Adaptive Platform has been initialized, State Management requests application-specific states for the other Function Groups on the Machine from Execution Management in the same way. Platform Health Management always supervises the Processes of Execution Management and State Management with a (probably fixed) implementation-specific set of rules. Platform Health Management itself is supervised by the Watchdog. In addition, Platform Health Management supervises application Processes according to the configuration in the Machine Man-

56 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

AUTOSAR Runtime for Adaptive Applications can be updated.

<span id="page-55-0"></span>**10 Runtime View**

<span id="page-55-1"></span>**10.1 Overview**

<span id="page-55-3"></span>**10.2.1 Machine Startup**

ifest.

Architecture

:Core

:Watchdog Driver

TBC: This currently leaves us with a gap in watchdog supervision between start of EM and activation of the

> PHM: Platform Health Monitor

> > Enable()

ReportExecutionState(running): Result

**Figure 10.1: Startup of the AUTOSAR Runtime for Adaptive Applications**

A shutdown is requested by State Management after an application-specific event. First, the application Function Groups may be brought to a corresponding state (not

57 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

watchdog.

SM: State Management

GetProcessStates()

GetFunctionGroupStates()

ReportExecutionState(running): Result

**Function Group State Transition(Startup)**

SetState(FunctionGroupState): Future

ReportExecutionState(runing): Result

:Operating System

EM: Execution Management

**loop all Processes**

StartProcess()

<span id="page-56-0"></span>**10.2.2 Machine Shutdown**

**loop all Function Groups**

StartProcess()

StartProcess()

**ref**

Architecture

AUTOSAR AP R20-11

app: Adaptive Application

Initialize()

An application must call the Initialize function before interacting with the Adaptive Runtime.

Activate the standard state "Startup" of the Machine State. Thiswill start the rest of the platform processes.

EM needsto be added for supervision. Thisshould be done by firing an ProcessChanged event.

:Watchdog Driver

shown). Afterwards, State Management triggers a transition to the Shutdown Machine State. The shutdown procedure is controlled by Execution Management. Execution Management stops all platform Processes. Then, Execution Management terminates the State Management and Platform Health Manage-

ment Processes and requests a shutdown of the underlying operating system.

PHM: Platform Health Monitor

TerminateProcess(SM)

TerminateProcess(PHM)

**Figure 10.2: Shutdown of the AUTOSAR Runtime for Adaptive Applications**

A switch to another Function Group State is requested by State Management based on its inputs and internal state. The transition to the new Function Group State is controlled by Execution Management. First, all Processes are terminated that are either not active in the target state, or do have a different Startup Configuration in the target state. The latter may also include different startup dependencies. Then, all Processes are started by Execution Management in the order imposed by their dependencies. During the state transition, Execution Management notifies Platform Health Management on any change of the state of the Processes. Platform Health Management adapts its supervisions accordingly.

58 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Disable()

SM: State Management EM: Execution :Operating System

**Function Group State Transition(Shutdown)**

ProcessChanged(terminating, SM)

ReportExecutionState(terminating): Result

Shutdown()

Management

ReportExecutionState(terminating): Result

<span id="page-57-0"></span>**10.2.3 Function Group State Transition**

**ref**

event()

Architecture

All application and platform processes will be terminated. Thisis not shown for brevity. Then, the Machine State "Shutdown" isrequested.

:Execution Management

:Operating System :Platform Health Monitor

SetState(requestedFGState): Future

:State Management

PerformDependencyResolution(requestedFGState)

GetProcessStates()

currentFGState= :requestedFGState

GetFunctionGroupStates()

**Figure 10.3: Transition to another Function Group State**

In case Platform Health Management detects a failure in an entity it supervises it informs Execution Management about the supervision failure. Execution Management maps the supervised Process to the corresponding Function Group and delegates to State Management to handle that failure in the Function Group and perform recovery actions. State Management is an application-specific component that, depending on its various inputs, internal state etc., may decide upon actions to be

• recover by switching Function Group State to another Function Group

• recover by re-entering the same Function Group State and essentially

59 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

taken to recover from a failure. There are two main possibilities:

restarting all Processes in the Function Group

**loop all processes of requestedFGState**

StartProcess()

**opt process not running**

<span id="page-58-0"></span>**10.2.4 Failure Recovery**

State (e.g., for degradation)

**loop all running processes**

[process not active in requestedFGState]

[process active, but with different startupConfig]

TerminateProcess()

TerminateProcess()

**alt**

Architecture

ResetMachine()

• as a last resort, advise Platform Health Management to reset the Machine

GetSupervisionStatus(): deadline missed

**Figure 10.4: Failure recovery scenarios**

Service-oriented communication in the AUTOSAR Adaptive Platform is guarded by Identity and Access Management that provides access control. All servicerequests are handled by Communication Management. Communication Management determines the Adaptive Application Identity (AAID) of the sender Process using Execution Management. Then, Communication Management requests an access control decision from Identity and Access Management using the identity of the sender and information about the called service. Communication Management enforces the access control decision by forwarding the request to the service in case the access was granted or dropping the request in case the access

60 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**alt** [recover]

ReportCheckpoint()

app1: Adaptive Application

Checkpoint reported too late. Deadline missed.

<span id="page-59-0"></span>**10.3 Communication**

was denied.

[else]

:Supervised Entity :Platform Health Monitor :Execution Management :State Management

SetSupervisionState(app1, deadline missed)

Architecture

AUTOSAR AP R20-11

MapProcessToFunctionGroup(app1): fg1

HandleFailure(fg1, deadline missed)

SetState(fg2): Future

:Execution Management app2: Adaptive Application

app1: Adaptive Application :Communication Management :Identity and Access Management

Drop()

<span id="page-60-0"></span>**10.4 Update and Configuration Management**

<span id="page-60-1"></span>**10.4.1 Update of an Adaptive Application**

ning (state kIdle), the actual update process starts.

GetAppID(): appID

CheckAccess(appID, target): boolean

**Figure 10.5: Access control in service-oriented communication**

When an Adaptive Application has to be updated, the new version of the application first has to be transferred to the Update and Configuration Management instance. The state of the application as well as Update and Configuration Management are monitored by State Management. Only if there is nothing else run-

Update and Configuration Management then receives the signal to start processing the transferred data. After successful processing, the update enters activation phase and Update and Configuration Management checks dependencies in the transferred Software Packages. After successful activation, the Adaptive Application is restarted and after successful restart, running the updated software.

The last step for Update and Configuration Management is to finish the update process by cleaning up and deleting temporary data, old software version or stored data which are no longer required for the execution of the Adaptive Application.

61 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Deliver(request, targetIP)

**alt** [Access allowed]

Send(request, target)

[Access denied]

Architecture

:State Manager :Adaptive Application

:Backend :Update and Configuration

TransferData(): TransferId

ProcessSwPackage(TransferId)

Activate(): ActivateReturnType

:ActivateReturnType

Finish(): FinishReturnType

:FinishReturnType

Management

CurrentStatus= :kCleaning-up

CurrentStatus= :kActivated

CurrentStatus= :kVerifying

CurrentStatus= :kIdle

CheckPackageDependencies()

CurrentStatus= :kActivating

CurrentStatus= :kProcessing

CurrentStatus= :kIdle

cleanup()

**Figure 10.6: Successful update of an Adaptive Application**

62 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

restart()

Architecture

This chapter provides an overview of exemplary deployment scenarios for an AU-TOSAR Adaptive Platform. Since the AUTOSAR Adaptive Platform is highly configurable in its deployment, this section rather provides constraints on supported deploy-

> «device» **Vehicle**

**:Backend System :Diagnostic Client**

«device» **gateway: Machine**

«executionEnvironment» **:Adaptive Runtime**

> «executable» **Update and Configuration Management**

**Figure 11.1: Exemplary vehicle software update scenario**

63 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

«device» **machine1: Machine**

«deployment spec» *UCM Master*

«executionEnvironment» **:Adaptive Runtime**

> «executable» **Update and Configuration Management** «deployment spec» *UCMSubordinate*

<span id="page-62-0"></span>**11 Deployment View**

ments and a selection of relevant deployment scenarios.

«executable» **OTA Client Application**

> «device» **ecu1: ECU**

«executionEnvironment» **:Classic Platform**

<span id="page-62-1"></span>**11.1 Vehicle Software Deployment**

Architecture

Update and Configuration Management allows to install and update software on the AUTOSAR Adaptive Platform and AUTOSAR Classic Platform. For the AU-TOSAR Adaptive Platform, Update and Configuration Management also allows to remove software. The software packages can be received either from a Diagnostic Client or from a specific Backend System for over-the-air updates. In a vehicle, one Adaptive Application takes the role of a master that controls the update process in the vehicle and distributes individual software packages to the Ma-

64 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

chines and ECUs within a vehicle.

Architecture

<span id="page-64-0"></span>**12 Cross-cutting Concepts**

<span id="page-64-1"></span>**12.1 Overview of Platform Entities**

tions in the [\[10,](#page-77-9) manifest specification].

- diagnosticConfig [0..1] - version

**Software Package Software Cluster**

1

form runs on.

+/requiredCluster 0..\*

**Update and Configuration Management**

AUTOSAR Adaptive Platform.

This section provides an overview of cross-cutting concepts and patterns used in the

The AUTOSAR Adaptive Platform defines design entities that several Functional Clusters depend on. Figure [12.1](#page-64-2) provides an overview of these entities, their logical relationships, and the Functional Clusters that depend on them. For the sake of brevity, this overview uses simplifications and abstractions over the actual specifica-

> **State Management**

**Function Group**

0..\*

**Platform Health Monitor**

<span id="page-64-2"></span>**Figure 12.1: Overview of platform entities and their logical relationships**

A Software Package is a digitally signed package that can be installed/uninstalled via Update and Configuration Management. A Software Package contains exactly one Software Cluster (see Section [12.4](#page-65-2) for details). A Software Cluster refers to a set of Executables (and other files). The corresponding executable file then holds the executable code for the Machine that the AUTOSAR Adaptive Plat-

65 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**Executable Process**

1 +executable

*PhmSupervision* **Supervision Checkpoint**

+/checkpoints

+executionDependecy 0..\*

0..\*

1..\*

**Function Group State**

1..\* +state

Architecture

AUTOSAR AP R20-11

**Execution Management**

**Startup Configuration**

0..\*

**Adaptive Application**

+process 1

- options - schedulingPriority

Additionally, a Software Cluster configuration collects a set of Processes (cf. Section [12.4\)](#page-65-2) and related entities. A Process refers to an Executable and provides different Startup Configuration values, for example parameters, a scheduling priority, and resource constraints. A Startup Configuration of a Process applies to one or more Function Group States. Function Group States belong

During runtime, State Management requests to enter a Function Group State from Execution Management. Execution Management then terminates and

For safety-critical systems, Platform Health Management performs supervision of Processes according to rules (logical sequence, deadlines) defined in PhmSupervisions. A PhmSupervision refers to a number of Supervision Checkpoints. During runtime, a process reports whenever it has reached such a checkpoint in its

A Function Group is (logically) made up a set of modeled Processes that provide a certain functionality. For example, a Function Group could be an application, or a service. A special Function Group is the Machine State that groups the Process of the AUTOSAR Adaptive Platform itself. A Function Group contains a

A Function Group State defines which Processes of a Function Group with what configuration parameters shall be running or not. The Machine State (that refers to the Processes of the AUTOSAR Adaptive Platform itself) defines at least the following Function Group States: Off, Startup, Shutdown, and Restart.

A Software Cluster configuration refers to a set of modeled Processes. Those Processes are (transitively) used by one or more Function Group(s). Hereby, a Function Group and its associated entities shall be part of only one Software Cluster. In other words, Function Groups that span several Software Clusters are invalid. A Software Cluster is packaged into one Software Package - the atomic installable/updateable unit managed by Update and Configuration Management. A Software Cluster may depend on other Software Clusters. Such dependencies are expressed by version constraints. A Software Cluster may also specify structural dependencies to Sub Software Clusters in order to

66 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

starts the Processes accordingly using the underlying Operating System.

to a Function Group.

<span id="page-65-0"></span>**12.2 Function Group**

set of Function Group States.

<span id="page-65-1"></span>**12.3 Function Group State**

<span id="page-65-2"></span>**12.4 Software Cluster**

control flow.

Architecture

build larger installable units. The top of such a structural dependency hierarchy is called a Root Software Cluster. Please note that a Software Cluster is only used to configure deployment aspects. A Software Cluster is not a runtime entity.

A Root Software Cluster may specify a diagnostic configuration, in particular, a diagnostic address. In contrast, a Sub Software Cluster may depend on a diagnostic configuration of its Root Software Cluster. The diagnostic configuration applies to Processes that are (transitively) contained in a Root Software Cluster and its Sub Software Cluster(s). That means, at runtime, any diagnostic event produced by those Processes will be associated with the diagnostic address.

An exemplary Software Cluster during application design is shown in Figure [12.2.](#page-67-0) The application Software Cluster(s) are modeled/configured in the same way as the platform Software Cluster by defining Function Groups with Function Group States and associating StartupConfigurations of Processes to them.

A Software Cluster serves as a grouping entity during application design. As a result, entities within a Software Cluster, in particular the Function Groups, do not need to have a unique (simple) name within the overall model because their path is still unique. This allows to design Software Clusters independently, for example,

67 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

by external suppliers.

Architecture

**b: Software Cluster**

**e2: Executable**

**executionManifest: Manifest**

**p2: Process**

**cfg2: Startup Configuration**

**fg2: Function Group**

**normal: Function Group State**

**off: Function Group State**

**a: Software Cluster**

**e1: Executable**

**executionManifest: Manifest**

**p1: Process**

**cfg1: Startup Configuration**

**fg1: Function Group**

**off: Function Group State**

Other elements not shown for brevity.

**normal: Function Group State**

**degraded: Function Group State**

runtime entity for a Software Cluster (see Figure [12.3\)](#page-68-1).

**platform: Software Cluster**

<span id="page-67-0"></span>**Figure 12.2: Exemplary Software Cluster during application design**

From such a standardized model, an equivalent implementation-specific configuration for Execution Management is derived that is used during runtime (see Figure [12.3\)](#page-68-1). That configuration advises Execution Management to start and configure processes accordingly when a Function Group State is requested. Hereby, Execution Management (logically) merges configurations contributed by all installed Software Packages. Other Functional Clusters that depend on configuration provided in the Manifests merge the configurations contributed by all installed Software Packages in the same way. Please also note that there is no corresponding

68 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**:Manifest**

**EM: Process**

**:Startup Configuration** Architecture

**e2: Executable**

**p2: Process**

**cfg2: Startup Configuration**

**fg2: Function Group**

Start Executable "e2" as process "p2" with configuration "cfg2" if "fg2::running" is requested.

**normal: Function Group State**

**off: Function Group State**

**Platform EM :Execution Management**

Software Clusters of category APPLICATION\_LAYER.

**normal: Function Group State**

**degraded: Function Group State**

> **fg1 EM Configuration**

**fg2 EM Configuration**

<span id="page-68-1"></span>**Figure 12.3: Impact of exemplary Software Cluster during runtime**

All Processes related to the Functional Clusters of the AUTOSAR Adaptive Platform should be referenced only in Software Clusters of category PLAT-FORM\_CORE or PLATFORM. This allows for platform-independent development of

In case a Functional Cluster may need multiple logical instances (for example, Diagnostic Management has a logical instance per diagnostic address), an implementation of the Functional Cluster should still use a single physical (daemon)

An AUTOSAR Adaptive Platform vendor may deviate from this design guide but should provide additional countermeasures to keep Adaptive Applications portable.

The AUTOSAR Adaptive Platform regards hardware it runs on as a Machine. The rationale behind that is to achieve a consistent platform view regardless of any virtualization technology which might be used. The Machine might be a real physical machine, a fully-virtualized machine, a para-virtualized OS, an OS-level-virtualized container or

69 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

**Configuration**

process.

<span id="page-68-0"></span>**12.5 Machine**

any other virtualized environment.

Start Executable "e1" as process "p1" with configuration "cfg1" if "fg1::running" is requested.

**off: Function Group State**

**e1: Executable**

**p1: Process**

**cfg1: Startup Configuration**

**fg1: Function Group**

Architecture

On hardware, there can be one or more Machine, and only a single instance of AU-TOSAR Adaptive Platform runs on a machine. It is generally assumed that this hardware includes a single chip, hosting a single or multiple Machines. However, it is also possible that multiple chips form a single Machine if the AUTOSAR Adaptive Platform

A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an AUTOSAR Adaptive Platform product and which is uploaded to the AUTOSAR Adaptive Platform product, potentially in combination with other artifacts (like binary files) that contain executable code to which the Manifest applies. Please note that a typical Adaptive Application will make use of several distinct but interrelated Manifests. Hereby, the individual Manifests contribute information to the complete application model. For example, each Software Cluster

may contribute a self-contained set of Manifests to configure its functionality.

Machines created on top of the AUTOSAR Adaptive Platform.

The usage of a Manifest is limited to the AUTOSAR Adaptive Platform. This does not mean, however, that all ARXML produced in a development project that targets the AUTOSAR Adaptive Platform is automatically considered a Manifest. In fact, the AUTOSAR Adaptive Platform is usually not exclusively used in a vehicle project. A typical vehicle will most likely be also equipped with a number of ECUs developed on the AUTOSAR Classic Platform and the system design for the entire vehicle will, therefore, have to cover both, ECUs built on top of the AUTOSAR Classic Platform and

In principle, the term Manifest could be defined such that there is conceptually just one "Manifest" and every deployment aspect would be handled in this context. This does not seem appropriate because it became apparent that Manifest-related modelelements exist that are relevant in entirely different phases of a typical development

This aspect is taken as the main motivation that next to the application design it is necessary to subdivide the definition of the term Manifest in three different partitions:

**Application Design** This kind of description specifies all design-related aspects that apply to the creation of application software for the AUTOSAR Adaptive Platform. It is not necessarily required to be deployed to the adaptive platform machine, but the application design aids the definition of the deployment of application software in the Execution Manifest and Service Instance Manifest. See Section [12.7](#page-70-0) for

**Execution Manifest** This kind of Manifest is used to specify the deployment-related information of applications running on the AUTOSAR Adaptive Platform. An Execution Manifest is bundled with the actual executable code to support the integration

70 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

of the executable code onto the machine. See Section [12.8](#page-71-0) for details.

implementation allows it.

<span id="page-69-0"></span>**12.6 Manifest**

project.

details.

Architecture

**Service Instance Manifest** This kind of Manifest is used to specify how serviceoriented communication is configured in terms of the requirements of the underlying transport protocols. A Service Instance Manifest is bundled with the actual executable code that implements the respective usage of service-oriented communi-

**Machine Manifest** This kind of Manifest is supposed to describe deployment-related content that applies to the configuration of just the underlying machine (i.e. without any applications running on the machine) that runs an AUTOSAR Adaptive Platform. A Machine Manifest is bundled with the software taken to establish an instance of

The temporal division between the definition (and usage) of different kinds of Manifest leads to the conclusion that in most cases different physical files will be used to store the content of the three kinds of Manifest. In addition to the Application Design and the different kinds of Manifest, the AUTOSAR Methodology supports a System Design with the possibility to describe Software Components of both AUTOSAR Platforms that will be used in a System in one single model. The Software Components of the different AUTOSAR platforms may communicate in a service-oriented way with each other. But it is also possible to describe a mapping of Signals to Services to create a bridge between the service-oriented communication and the signal-based

The application design describes all design-related modeling that applies to the creation of application software for the AUTOSAR AP. Application Design focuses on the

• Data types used to classify information for the software design and implementa-

• Service interfaces as the pivotal element for service-oriented communication

• Definition how service-oriented communication is accessible by the application

• Persistency Interfaces as the pivotal element to access persistent data and files

• Definition how the Platform Health Management is accessible by the application

• Serialization properties to define the characteristics of how data is serialized for

71 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• Definition how persistent storage is accessible by the application

• Definition how crypto software is accessible by the application

• Definition how Time Bases are accessible by the application

• Definition how files are accessible by the application

the transport on the network

the AUTOSAR Adaptive Platform. See Section [12.10](#page-72-0) for details.

cation. See Section [12.9](#page-71-1) for details.

communication.

following aspects:

tion

<span id="page-70-0"></span>**12.7 Application Design**

Architecture

• REST service interfaces as the pivotal element to communicate with a web ser-

The artifacts defined in the application design are independent of a specific deployment of the application software and thus ease the reuse of application implementations for

The purpose of the execution manifest is to provide information that is needed for the actual deployment of an application onto the AUTOSAR AP. The general idea is to keep the application software code as independent as possible from the deployment scenario to increase the odds that the application software can be reused in different deployment scenarios. With the execution manifest the instantiation of applications is

• instantiate the same application software several times on the same machine, or

• deploy the application software to several machines and instantiate the applica-

• Startup configuration to define how the application instance shall be started. The startup includes the definition of startup options and access roles. Each startup

The implementation of service-oriented communication on the network requires configuration which is specific to the used communication technology (e.g. SOME/IP). Since the communication infrastructure shall behave the same on the provider and the requesters of a service, the implementation of the service shall be compatible on both

• Service interface deployment to define how a service shall be represented on the

72 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

may be dependent on machines states and/or function group states.

• Resource Management, in particular resource group assignments.

The Service Instance Manifest focuses on the following aspects:

• Grouping of applications in order to ease the deployment of software.

vice by means of the REST pattern

different deployment scenarios.

<span id="page-71-0"></span>**12.8 Execution Manifest**

controlled, thus it is possible to

tion software per machine.

<span id="page-71-1"></span>**12.9 Service Instance Manifest**

specific communication technology.

The Execution manifest focuses on the following aspects:

to

sides.

• Description of client and server capabilities

Architecture

• Service instance deployment to define for specific provided and required service

The machine manifest allows to configure the actual adaptive platform instance running

• Configuration of the network connection and defining the basic credentials for the network technology (e.g. for Ethernet this involves setting of a static IP address

• Configuration of the service discovery technology (e.g. for SOME/IP this involves

• Configuration of the adaptive platform functional cluster implementations (e.g.

• Documentation of available hardware resources (e.g. how much RAM is avail-

Proper handling of errors during runtime is an important aspect to build safe and secure systems. The AUTOSAR Adaptive Platform does provide means for raising and

Platform Health Management detects errors (errors in the logical control flow, missed deadlines, and missed liveness reporting) at the level of Processes and performs recovery actions (for example, degradation) according to rules defined in the Manifest. Execution Management detects unexpected termination of Pro-

73 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

cesses and reports to State Management for handling of such errors.

the definition of the IP port and IP multi-cast address to be used).

the operating system provides a list of OS users with specific rights).

instances the required credentials for the communication technology.

• The configuration of E2E protection

• The configuration of Log and Trace

<span id="page-72-0"></span>**12.10 Machine Manifest**

on specific hardware (machine).

or the definition of DHCP).

<span id="page-72-1"></span>**12.11 Error Handling**

• Definition of the used machine states.

• Definition of the used function groups.

• The configuration of the Crypto platform Module.

• The configuration of Time Synchronization.

• The configuration of Platform Health Management.

able; how many processor cores are available).

handling of such errors on different levels in the platform.

• The configuration of Security protection

The Machine Manifest focuses on the following aspects:

Architecture

During execution of a Process of an Adaptive Application, different abnormal conditions might be detected and need to be handled and/or reported. The following types of unsuccessful operations are distinguished within the AUTOSAR Adaptive

• An Error is the inability of an AUTOSAR Runtime for Adaptive Applications API function to fulfill its specified purpose. An Error it is often a consequence of invalid and/or unexpected input data. An Error is considered to be recoverable

• A Violation is the consequence of failed pre- or post-conditions of internal state of the AUTOSAR Runtime for Adaptive Applications. A Violation is con-

• A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (for example, a detected bit

• A failed default allocation is the inability of the AUTOSAR Runtime for Adaptive Applications's default memory allocation mechanism to satisfy an allo-

cation request (for example, there is not enough free memory available).

It is expected that a Violation or Corruption will not be experienced by a user of the AUTOSAR Adaptive Platform (i.e. an application developer), unless there is something seriously wrong in the overall system. For example, faulty hardware may lead to a Corruption. A Violation may occur if basic assumptions about resource requirements are violated, or the user runs the AUTOSAR Runtime for Adaptive Applications

To guarantee the correct function of the system, it is crucial to ensure that the code executed on the AUTOSAR Adaptive Platform is unaltered (integrity) and has legitimate origin (authenticity). Keeping this property allows the integrator to build a Trusted Platform. A key property of a system that implements a Trusted Platform is a Trust Anchor (also called Root of Trust). A Trust Anchor is often realized as a public key that is stored in a secure environment, e.g. in non-modifiable persistent memory or in an Hardware Security Module. A system designer is responsible to ensure that the system starts beginning with a Trust Anchor and that the chain of trust is kept until the Execution Management is launched. Depending on the mechanism that is chosen by the system designer to establish the chain of trust, the integrity and authenticity of the entire system (including all executables) may be checked during system start-up. Alternatively, the system designer might only ensure that the already executed software has been checked regarding integrity and authenticity and Execution Management takes over responsibility on continuing the chain of trust when it takes over control of the system. In the latter case, the system integrator is responsible

to ensure that the Execution Management is configured accordingly.

74 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

and therefore shall be handled by applications.

in a configuration that is not supported by its vendor.

<span id="page-73-0"></span>**12.12 Trusted Platform**

flip). A Corruption is considered to be non-recoverable.

sidered to be non-recoverable.

Platform:

Architecture

Passing trust requires that a trusted entity checks (using trusted functionality) that the entity down the chain is authentic. The Trust Anchor (the first entity in the chain) is authentic by definition. An example of such a chain of trust could look like this: The Trust Anchor authenticates the bootloader before the bootloader is being started. In each subsequent step in the boot process, the to-be-started executable shall be authenticated first, for example by the executable started previously or by some external entity like an Hardware Security Module. After the relevant parts of the Operating System have been authentically started, it shall launch Execution Management as one of its first processes in the same manner passing trust to the AUTOSAR Adaptive Platform. Then, Execution Management takes over the responsibility of

As stated above, if authenticity is not checked by the functionality of the Trust Anchor itself, which is authentic by definition, the functionality that shall be applied to verify authenticity of an executable has to be authenticated as well before it is applied. For instance, if the Crypto Functional Cluster shall be used to verify authenticity of executables, the Crypto Functional Cluster itself shall be authenticated by

AUTOSAR supports different protocols that provide communication security over a network. Integrity of messages can be ensured by the end-to-end protection offered by the [\[11,](#page-77-10) AUTOSAR E2E library]. End-to-end protection assumes that safety- and securityrelated data exchange shall be protected at runtime against the effects of faults within the communication link. Such faults include random hardware faults (e.g. corrupt registers of a transceiver), interference (e.g. electromagnetic interference), and systematic faults in the communication stack. The configuration of end-to-end-protection is done via Service Instance Manifest on level of Service events, methods, and fields (notifier, get, and set methods). Confidentiality and authenticity of messages can be ensured by dedicated configurations for the individual transport protocols (e.g. TLS, SecOC) in the Service Instance Manifest on level of Service events, meth-

75 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

authenticating Adaptive Applications before launching them.

some trusted entity before it is used.

<span id="page-74-0"></span>**12.13 Secure Communication**

ods, and fields (notifier, get, and set methods).

Architecture

<span id="page-75-0"></span>**13 Risks and Technical Debt**

• **very low** - probability is less than 1 thousandth

• **very high** - probability is more than 50 percent

The impact of a risk is categorized as follows:

• **low** - probability is between 1 thousandth and 1 percent

• **high** - probability is between 10 percent and 50 percent

• **medium** - probability is between 1 percent and 10 percent

maintainability.

<span id="page-75-1"></span>**13.1 Risks**

satisfied

satisfied

<span id="page-75-2"></span>**13.1.1 Risk Assessment**

This chapter lists and rates risks associated with the overall architecture of the AU-TOSAR Adaptive Platform in Section [13.1.](#page-75-1) These risks usually might cause that some of the quality attributes of the AUTOSAR Adaptive Platform are not (fully) meat. Section [13.2](#page-76-1) lists technical debt of the AUTOSAR Adaptive Platform that may impact its

This document categorizes risks according to their severity. The severity is a function of the probability and the impact of a risk. The probabilities are categorized as follows:

• **very low** - at most one quality scenario will take additional significant effort to be

• **low** - more than one quality scenario will take additional significant effort to be

**Probability**

• **medium** - at most one quality scenario is not satisfied with small gaps

• **very high** - more than one quality scenario is not satisfied with big gaps

**Impact** very low low medium high very high very low low (1) low (2) low (3) medium (4) medium (5) low low (2) medium (4) medium (6) high (8) high (10) medium low (3) medium (6) high (9) high (12) high (15) high medium (4) high (8) high (12) extreme (16) extreme (20) very high medium (5) high (10) high (15) extreme (20) extreme (25)

**Table 13.1: Risk Severity Matrix**

76 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

• **high** - at most one quality scenario is not satisfied with big gaps

<span id="page-75-3"></span>The final severity of a risk is then calculated according to table [13.1.](#page-75-3)

Architecture

<span id="page-76-0"></span>**13.1.2 Risk List**

<span id="page-76-1"></span>**13.2 Technical Debt**

No architectural risks were identified yet.

No technical debt has been identified yet.

77 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

Architecture

<span id="page-77-0"></span>[1] ISO 42010:2011 – Systems and software engineering – Architecture description

[https://resources.sei.cmu.edu/asset\\_files/TechnicalReport/2000\\_005\\_001](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<span id="page-77-7"></span><span id="page-77-6"></span>[7] Agile Software Development: Principles, Patterns, and Practices

<http://www.opengroup.org/austin/papers/wp-apis.txt>

[8] Guide to the Software Engineering Body of Knowledge, Version 3.0

<span id="page-77-10"></span>[11] Specification of SW-C End-to-End Communication Protection Library

78 of 78 Document ID 982: AUTOSAR\_EXP\_SWArchitecture

<span id="page-77-1"></span>[2] Explanation of Adaptive Platform Software Architectural Decisions

AUTOSAR\_EXP\_SWArchitecturalDecisions

<span id="page-77-4"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-77-5"></span>[6] ATAMSM: Method for Architecture Evaluation

**References**

<span id="page-77-2"></span>[3] Glossary

<http://www.iso.org>

<span id="page-77-3"></span>[4] Main Requirements

[\\_13706.pdf](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<www.swebok.org>

<span id="page-77-9"></span>[10] Specification of Manifest

<span id="page-77-8"></span>[9] API standards for Open Systems

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_General

AUTOSAR\_TR\_Glossary

Architecture