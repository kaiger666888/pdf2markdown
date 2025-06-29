**Document Title** Methodology for Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 709

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 71

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 71

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 Use Cases for the Adaptive Platform](#page-11-0) 12

[2.1 Overall View](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1 Purpose](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.2 Description](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.3 Workflow](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2 Develop a Service Interface Description](#page-15-0) . . . . . . . . . . . . . . . . . 16 [2.2.1 Purpose](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.2 Description](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.3 Workflow](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.3 Develop and Integrate Software](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [2.3.1 Develop Adaptive Application Software](#page-17-1) . . . . . . . . . . . . 18 [2.3.1.1 Purpose](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.3.1.2 Description](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [2.3.1.3 Workflow](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [2.3.2 Develop Platform-level Application Software](#page-21-0) . . . . . . . . . 22 [2.3.2.1 Purpose](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.3.2.2 Description](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [2.3.2.3 Workflow](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.3.3 Integrate Software](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.3.3.1 Purpose](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.3.3.2 Description](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24 [2.3.3.3 Workflow](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25

[2.4 Define and Configure Machine](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [2.4.1 Describe Platform](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [2.4.1.1 Purpose](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [2.4.1.2 Description](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . 28 [2.4.1.3 Workflow](#page-27-4) . . . . . . . . . . . . . . . . . . . . . . . . 28 [2.4.2 Configure Machine](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [2.4.2.1 Purpose](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [2.4.2.2 Description](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [2.4.2.3 Workflow](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30

[2.5 Create Application Manifest](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [2.5.1 Purpose](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [2.5.2 Description](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [2.5.3 Workflow](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.6 Define and Configure Service Instances](#page-32-0) . . . . . . . . . . . . . . . . . 33 [2.6.1 Purpose](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [2.6.2 Description](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[1.1 Methodology for the Classic Platform](#page-6-1) . . . . . . . . . . . . . . . . . . . 7 [1.2 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Methodology Concepts](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 71

[2.6.3 Workflow](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.7 Deploy Software Package on Machine](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [2.7.1 Set up the Machine](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [2.7.1.1 Purpose](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [2.7.1.2 Description](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . 37 [2.7.1.3 Workflow](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . . 37 [2.7.2 Deploy Software Package](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [2.7.2.1 Purpose](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [2.7.2.2 Description](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [2.7.2.3 Workflow](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39

[3 Adaptive Methodology Library](#page-39-0) 40

[3.1 Service Interface](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.1.1 Tasks](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.1.1.1 Provide Data Types for Adaptive Platform](#page-39-3) . . . . . . 40 [3.1.1.2 Define Service Interfaces](#page-39-4) . . . . . . . . . . . . . . . 40 [3.1.1.3 Aggregate Service Interfaces](#page-40-0) . . . . . . . . . . . . . 41 [3.1.2 Work Products](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.1.2.1 AUTOSAR AP Standard Package](#page-40-2) . . . . . . . . . . . 41 [3.1.2.2 AP Data Types](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [3.1.2.3 Service Interface Description](#page-41-1) . . . . . . . . . . . . . 42 [3.1.2.4 Service Interface Mapping](#page-42-0) . . . . . . . . . . . . . . . 43

[3.2 Adaptive Application](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.2.1 Tasks](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.2.1.1 Generate Header Files for Service Interfaces](#page-43-2) . . . . 44 [3.2.1.2 Design Software Component for Adaptive Platform](#page-44-0) . 45 [3.2.1.3 Implement Software Component Functionality](#page-44-1) . . . . 45 [3.2.1.4 Compile Software Component](#page-45-0) . . . . . . . . . . . . . 46 [3.2.1.5 Develop Main Function](#page-45-1) . . . . . . . . . . . . . . . . . 46 [3.2.1.6 Configure Serialization for Adaptive Platform](#page-46-0) . . . . 47 [3.2.1.7 Generate Serialization Code for Adaptive Platform](#page-46-1) . 47 [3.2.1.8 Implement Service Proxies and Skeletons](#page-46-2) . . . . . . 47 [3.2.1.9 Build Executable Application](#page-47-0) . . . . . . . . . . . . . . 48 [3.2.2 Work Products](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [3.2.2.1 Header Files for Service Interfaces](#page-47-2) . . . . . . . . . . 48 [3.2.2.2 Software Component Description for Adaptive Platform](#page-48-0) 49 [3.2.2.3 Transport Layer Independent Instance ID List](#page-49-0) . . . . 50 [3.2.2.4 Build Chain Configuration](#page-49-1) . . . . . . . . . . . . . . . 50 [3.2.2.5 Software Component Source Code](#page-50-0) . . . . . . . . . . 51 [3.2.2.6 Software Component Object Code](#page-50-1) . . . . . . . . . . 51 [3.2.2.7 Serialization Configuration for Adaptive Platform](#page-51-0) . . 52 [3.2.2.8 Serialization Source Code](#page-51-1) . . . . . . . . . . . . . . . 52 [3.2.2.9 Implemented Service Proxies and Skeletons](#page-52-0) . . . . 53 [3.2.2.10 Main Function](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . 53 [3.2.2.11 Executable Application](#page-53-0) . . . . . . . . . . . . . . . . . 54

[3.3 Platform and Machine](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

— AUTOSAR CONFIDENTIAL —

4 of 71

[3.3.1 Tasks](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [3.3.1.1 Configure Network Connections of Machine](#page-53-3) . . . . . 54 [3.3.1.2 Configure Service Discovery Message Exchange](#page-54-0) . . 55 [3.3.1.3 Define ECU Description](#page-54-1) . . . . . . . . . . . . . . . . 55 [3.3.1.4 Describe Available HW Resources](#page-55-0) . . . . . . . . . . 56 [3.3.1.5 Define Machine States](#page-55-1) . . . . . . . . . . . . . . . . . 56 [3.3.1.6 Configure OS for Adaptive Platform](#page-56-0) . . . . . . . . . . 57 [3.3.2 Work Products](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [3.3.2.1 Middleware Library Header Files](#page-56-2) . . . . . . . . . . . 57 [3.3.2.2 Middleware Libraries](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [3.3.2.3 ECU Resources Description](#page-57-1) . . . . . . . . . . . . . . 58 [3.3.2.4 Configured Adaptive ECU](#page-58-0) . . . . . . . . . . . . . . . 59 [3.3.2.5 Machine Manifest](#page-58-1) . . . . . . . . . . . . . . . . . . . . 59 [3.3.2.6 Platform Object Code](#page-59-0) . . . . . . . . . . . . . . . . . 60 [3.3.2.7 Operating System for Adaptive Platform](#page-60-0) . . . . . . . 61

[3.4 Application Manifest](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [3.4.1 Tasks](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [3.4.1.1 Define Process](#page-60-3) . . . . . . . . . . . . . . . . . . . . . 61 [3.4.1.2 Define Startup Configuration](#page-61-0) . . . . . . . . . . . . . 62 [3.4.1.3 Define Execution Dependencies](#page-61-1) . . . . . . . . . . . 62 [3.4.2 Work Products](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [3.4.2.1 Application Manifest](#page-62-1) . . . . . . . . . . . . . . . . . . 63 [3.4.2.2 Process](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [3.4.2.3 Mode-dependent Startup Configuration](#page-63-0) . . . . . . . 64

[3.5 Service Instance](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [3.5.1 Tasks](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [3.5.1.1 Configure Service Interface Deployment](#page-63-3) . . . . . . . 64 [3.5.1.2 Define and Configure Service Instance](#page-64-0) . . . . . . . . 65 [3.5.1.3 Define SOME/IP timing](#page-65-0) . . . . . . . . . . . . . . . . 66 [3.5.1.4 Map Service Instance to Application Endpoint](#page-65-1) . . . . 66 [3.5.1.5 Map Service Instance to Machine](#page-66-0) . . . . . . . . . . . 67 [3.5.2 Work Products](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [3.5.2.1 Service Interface Deployment Configuration](#page-66-2) . . . . . 67 [3.5.2.2 Service Instance Configuration](#page-67-0) . . . . . . . . . . . . 68 [3.5.2.3 Service Instance Manifest](#page-67-1) . . . . . . . . . . . . . . . 68

[3.6 Deployment](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [3.6.1 Work Products](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [3.6.1.1 Deployed SW Package on Machine](#page-68-2) . . . . . . . . . . 69

[A Change History](#page-69-0) 70

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

5 of 71

[A.1 Change History for AP 17-03](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [A.1.1 Added Specification Items in AP 17-03](#page-69-2) . . . . . . . . . . . . 70 [A.1.2 Changed Specification Items in AP 17-03](#page-69-3) . . . . . . . . . . . 70 [A.1.3 Deleted Specification Items in AP 17-03](#page-70-0) . . . . . . . . . . . . 71

**Bibliography**

<span id="page-5-0"></span>[1] Methodology

AUTOSAR\_TR\_Methodology

<span id="page-5-3"></span>[4] Requirements on Methodology AUTOSAR\_RS\_Methodology

<span id="page-5-4"></span>[5] Software Component Template

<span id="page-5-5"></span>[6] Specification of Manifest

6 of 71

AUTOSAR\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-5-2"></span>[3] Software Process Engineering Meta-Model Specification

AUTOSAR\_TPS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-5-6"></span>[7] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-5-1"></span>[2] Standardization Template

AUTOSAR requires a common technical approach for some steps of the development, called the AUTOSAR methodology. The methodology for the AUTOSAR Classic Platform is given in [\[1\]](#page-5-0). The AUTOSAR Adaptive Platform requires a new development approach, which is based on the newly introduced concepts. This document defines the methodology for the AUTOSAR Adaptive Platform and describes the major steps of the development. Section [1.1](#page-6-1) gives a short overview of the methodology for the

Section [2](#page-11-0) describes the major use cases for the development of a system with an AUTOSAR Adaptive Platform. Please note, the description of the lifecycle of a Software Package is not included in the AUTOSAR methodology. Currently, the methodology is restricted to use cases of the development, i.e. it stops as soon as the Software

Section [3](#page-39-0) lists and describes all tasks and work products, which are used in the de-

The methodology for the Classic Platform is based on several domains of development,

The first major step is the development of the Virtual Functional Bus, or VFB. The VFB is an abstraction of the communication between all the software components that a system contains. After this first step, which is independent of any ECUs or networks, the VFB is refined. The scope and configuration of the overall system is defined, by defining a topology of ECUs and networks and deploying the software components to these. For each ECU, the related information is extracted in terms of

In parallel to the system design, the software components are developed based on the

In addition, the BSW can be developed. This activity can also be executed in parallel

The integration process of the delivered software in terms of Delivered Atomic

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

external interfaces of the VFB, and are delivered to be integrated on the ECUs.

the ECU Extract and forms the basis for the ECU configuration.

AUTOSAR Classic Platform and summarizes why a new approach is needed.

Package is developed and deployed onto an AUTOSAR Adaptive Platform.

<span id="page-6-0"></span>**1 Introduction**

scriptions of the use cases in section [2.](#page-11-0)

• Virtual Functional Bus

• Software Component

to system and software development.

• Basic Software

see [\[1\]](#page-5-0) for details:

• System

• ECU

7 of 71

<span id="page-6-1"></span>**1.1 Methodology for the Classic Platform**

SW-Cs, the BSW and the ECU Extract is depicted in Figure [1.1.](#page-7-1)

<span id="page-7-1"></span>**Figure 1.1: Integrate Software for one Classic Platform ECU**

The step *Generate BSW and RTE* includes the activity of configuring the RTE and

Whenever the deployment of a software component to the ECU changes, e.g. because they have been moved to another ECU or an additional software component shall be deployed, this configuration and generation step must be repeated. This mainly motivates why a new approach for AUTOSAR is necessary: it shall be possible to download software on an ECU without configuring and generating BSW and RTE again and again. This requires an approach, which decouples the ECU configuration from the

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. ECU. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g.

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[2\]](#page-5-1)).

BSW for a specific ECU.

lowing.

ECUs.

8 of 71

software components to be deployed.

<span id="page-7-0"></span>**1.2 Document Conventions**

<span id="page-8-0"></span>**1.3 Methodology Concepts**

c*[\(RS\\_METH\\_00018\)](#page-8-4)*

Architect modeling tool.

ments document [\[4\]](#page-5-3).

9 of 71

<span id="page-8-1"></span>**1.4 Requirements Traceability**

The concepts of the methodology for the Adaptive Platform are identical with the concepts of the methodology for the Classic Platform. Hence, we will only list the main

• **[TR\_AMETH\_00100] Scope of the Methodology for the Adaptive Platform** d The methodology for the Adaptive Platform is not a complete process decription, but rather shows how several aspects of building an Adaptive AUTOSAR system are brought together. It does not prescribe a precise order of activities. Iterations of activities are possible, but it is not described how and when iterations shall be

<span id="page-8-6"></span>• **[TR\_AMETH\_00101] Definition of tasks, work products and use cases** d The methodology defines tasks, in which work products are produced, as reusable elements. Tasks and work products are described in section [3.](#page-39-0) In addition, the methodology describes typical use cases in terms of activities for organizing the

<span id="page-8-7"></span>• **[TR\_AMETH\_00102] Types of work products** d There are two types of work products: Artifact and Deliverable. Work products can be of the kind AUTOSAR XML, Source Code, Object Code, Executable, Text or Custom.

• The definitions and the figures are made according to the Software Process Engineering Meta-Model Specification [\[3\]](#page-5-2). The symbols are taken from the Enterprise

The following table references the requirements specified in the corresponding require-

— AUTOSAR CONFIDENTIAL —

[\[TR\\_AMETH\\_00016\]](#page-23-3) [\[TR\\_AMETH\\_00100\]](#page-8-5)

[\[TR\\_AMETH\\_00013\]](#page-18-1)

[\[TR\\_AMETH\\_00102\]](#page-8-7)

[\[TR\\_AMETH\\_00100\]](#page-8-5)

[\[TR\\_AMETH\\_00001\]](#page-11-4) [\[TR\\_AMETH\\_00002\]](#page-11-5)

[\[TR\\_AMETH\\_00019\]](#page-27-5) [\[TR\\_AMETH\\_00020\]](#page-22-2) [\[TR\\_AMETH\\_00034\]](#page-27-6) [\[TR\\_AMETH\\_00035\]](#page-22-3)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

carried out. c*[\(RS\\_METH\\_00006,](#page-8-2) [RS\\_METH\\_00020,](#page-8-3) [RS\\_METH\\_00056\)](#page-9-0)*

tasks and work products in section [2.](#page-11-0) c*[\(RS\\_METH\\_00018\)](#page-8-4)*

**Requirement Description Satisfied by**

Autosar system is built

independent of programming

<span id="page-8-4"></span>**[RS\_METH\_00018]** Methodology shall be modular [\[TR\\_AMETH\\_00101\]](#page-8-6)

the different levels of

Bottom/Up Approach

<span id="page-8-2"></span>**[RS\_METH\_00006]** Methodology shall explain how

language

iterations

abstractions

<span id="page-8-9"></span>**[RS\_METH\_00015]** Methodology shall be

<span id="page-8-3"></span>**[RS\_METH\_00020]** Methodology shall support

<span id="page-8-10"></span>**[RS\_METH\_00041]** Methodology shall support

<span id="page-8-8"></span>**[RS\_METH\_00032]** The methodology shall respect

<span id="page-8-5"></span>principles here and refer to section 1.5 in [\[1\]](#page-5-0) for further details.

> [\[TR\\_AMETH\\_00013\]](#page-18-1) [\[TR\\_AMETH\\_00018\]](#page-23-4)

> [\[TR\\_AMETH\\_00100\]](#page-8-5)

[\[TR\\_AMETH\\_00012\]](#page-18-2) [\[TR\\_AMETH\\_00013\]](#page-18-1) [\[TR\\_AMETH\\_00016\]](#page-23-3) [\[TR\\_AMETH\\_00018\]](#page-23-4)

[\[TR\\_AMETH\\_00014\]](#page-18-3) [\[TR\\_AMETH\\_00015\]](#page-18-4) [\[TR\\_AMETH\\_00016\]](#page-23-3) [\[TR\\_AMETH\\_00024\]](#page-30-3) [\[TR\\_AMETH\\_00030\]](#page-33-1)

[\[TR\\_AMETH\\_00029\]](#page-33-2) [\[TR\\_AMETH\\_00030\]](#page-33-1) [\[TR\\_AMETH\\_00033\]](#page-33-3)

[\[TR\\_AMETH\\_00030\]](#page-33-1)

[\[TR\\_AMETH\\_00027\]](#page-33-4) [\[TR\\_AMETH\\_00028\]](#page-33-5)

[\[TR\\_AMETH\\_00001\]](#page-11-4) [\[TR\\_AMETH\\_00007\]](#page-15-3) [\[TR\\_AMETH\\_00008\]](#page-15-4) [\[TR\\_AMETH\\_00009\]](#page-15-5)

[\[TR\\_AMETH\\_00002\]](#page-11-5) [\[TR\\_AMETH\\_00010\]](#page-18-5) [\[TR\\_AMETH\\_00011\]](#page-18-6) [\[TR\\_AMETH\\_00012\]](#page-18-2) [\[TR\\_AMETH\\_00013\]](#page-18-1) [\[TR\\_AMETH\\_00014\]](#page-18-3) [\[TR\\_AMETH\\_00015\]](#page-18-4) [\[TR\\_AMETH\\_00018\]](#page-23-4)

[\[TR\\_AMETH\\_00003\]](#page-11-6) [\[TR\\_AMETH\\_00004\]](#page-11-7) [\[TR\\_AMETH\\_00005\]](#page-12-1) [\[TR\\_AMETH\\_00021\]](#page-28-3) [\[TR\\_AMETH\\_00022\]](#page-28-4) [\[TR\\_AMETH\\_00023\]](#page-28-5) [\[TR\\_AMETH\\_00024\]](#page-30-3) [\[TR\\_AMETH\\_00025\]](#page-30-4) [\[TR\\_AMETH\\_00026\]](#page-31-1) [\[TR\\_AMETH\\_00027\]](#page-33-4) [\[TR\\_AMETH\\_00028\]](#page-33-5) [\[TR\\_AMETH\\_00029\]](#page-33-2) [\[TR\\_AMETH\\_00030\]](#page-33-1) [\[TR\\_AMETH\\_00033\]](#page-33-3)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-9-5"></span>**[RS\_METH\_00042]** Methodology shall incorporate

<span id="page-9-0"></span>**[RS\_METH\_00056]** AUTOSAR methodology shall

<span id="page-9-4"></span>**[RS\_METH\_00066]** Methodology shall support

<span id="page-9-6"></span>**[RS\_METH\_00077]** Methodology shall explain the

<span id="page-9-8"></span>**[RS\_METH\_00078]** Methodology shall explain the

<span id="page-9-9"></span>**[RS\_METH\_00079]** Methodology shall explain the

<span id="page-9-7"></span>**[RS\_METH\_00084]** AUTOSAR methodology shall

<span id="page-9-1"></span>**[RS\_METH\_00201]** Methodology shall explain how

<span id="page-9-2"></span>**[RS\_METH\_00202]** Methodology shall explain how

<span id="page-9-3"></span>**[RS\_METH\_00203]** Methodology shall explain the

10 of 71

system

Application

Specification

tools

lifecycle model

the usage of industry standard

not be bound to a particular

activities that reference tools

typical interaction between OEMs and suppliers

typical usage of different views on the system of the OEM

typical usage of different views on the system of the Supplier

relate templates to a distributed

high-level usage of the Manifest

— AUTOSAR CONFIDENTIAL —

development process

to design the services of a

to develop an Adaptive

> [\[TR\\_AMETH\\_00003\]](#page-11-6) [\[TR\\_AMETH\\_00021\]](#page-28-3) [\[TR\\_AMETH\\_00022\]](#page-28-4) [\[TR\\_AMETH\\_00023\]](#page-28-5) [\[TR\\_AMETH\\_00031\]](#page-36-5)

> [\[TR\\_AMETH\\_00006\]](#page-12-2) [\[TR\\_AMETH\\_00031\]](#page-36-5) [\[TR\\_AMETH\\_00032\]](#page-37-3)

> [\[TR\\_AMETH\\_00005\]](#page-12-1) [\[TR\\_AMETH\\_00027\]](#page-33-4) [\[TR\\_AMETH\\_00028\]](#page-33-5) [\[TR\\_AMETH\\_00029\]](#page-33-2) [\[TR\\_AMETH\\_00030\]](#page-33-1) [\[TR\\_AMETH\\_00033\]](#page-33-3)

> [\[TR\\_AMETH\\_00017\]](#page-23-5) [\[TR\\_AMETH\\_00019\]](#page-27-5) [\[TR\\_AMETH\\_00020\]](#page-22-2) [\[TR\\_AMETH\\_00034\]](#page-27-6) [\[TR\\_AMETH\\_00035\]](#page-22-3)

<span id="page-10-0"></span>**[RS\_METH\_00204]** Methodology shall describe how

<span id="page-10-2"></span>**[RS\_METH\_00205]** Methodology shall describe how

<span id="page-10-1"></span>**[RS\_METH\_00206]** Methodology shall explain how

<span id="page-10-3"></span>**[RS\_METH\_00207]** Methodology shall explain how

11 of 71

to configure a machine for the

to deploy software on the

to configure the instances of

to develop Platform Software for

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Adaptive Platform

Adaptive Platform

services of a system

the Adaptive Platform

<span id="page-11-0"></span>**2 Use Cases for the Adaptive Platform**

<span id="page-11-1"></span>**2.1 Overall View**

<span id="page-11-2"></span>**2.1.1 Purpose**

<span id="page-11-3"></span>**2.1.2 Description**

<span id="page-11-5"></span>*[RS\\_METH\\_00032\)](#page-8-8)*

<span id="page-11-7"></span>*[RS\\_METH\\_00203\)](#page-9-3)*

12 of 71

<span id="page-11-6"></span>*[\(RS\\_METH\\_00202,](#page-9-2) [RS\\_METH\\_00032\)](#page-8-8)*

This section describes the main use cases for building a system based on the AUTOSAR Adaptive Platform. Section [2.1](#page-11-1) gives an overall brief description of the main development steps. These steps are elaborated in detail in section [2.2](#page-15-0) to section [2.7.](#page-36-0)

Each section consists of subsections for the overall purpose of the use case, the de-

This section provides an overview of the design and development steps to build a system based on the AUTOSAR Adaptive Platform. The main activities of the overall development are depicted in Figure [2.1.](#page-12-3) An overview of the workflow including relevant work products is given in Figure [2.2.](#page-14-0) A brief description of these main steps is given below in section [2.1.2.](#page-11-3) For a detailed description please refer to the relevant sections.

<span id="page-11-4"></span>**[TR\_AMETH\_00001] Description of the services in a system** d The development starts with the definition of the service interfaces. Service interfaces can consist of events, methods and fields. Therefore, in this step the services for service-oriented communication are defined without being instantiated and assigned to any applications or machines yet. This use case is elaborated in section [2.2.](#page-15-0) c*[\(RS\\_METH\\_00201,](#page-9-1)*

**[TR\_AMETH\_00002] Development of the software** d After the service interfaces have been defined, application-level or platform-level software can be developed. An AdaptiveAutosarApplication is the unit for software delivery and can consist of several executables. In this development step, the executables are designed and developed. This is still independent of the actual instantiation of the executables as processes. The development of application-level and platform-level software is given in section [2.3.](#page-17-0) c

**[TR\_AMETH\_00003] Configuration of the machine** d Independent of the definition of the service interfaces and the development of the software, the machine can be defined and configured. The machine's network connections will be configured and a specific designated IP multicast address and port number is given for service discovery message exchange. The available hardware resources for the machine will be described. In addition, the OS will be configured. All these configuration aspects are contained in the [Machine Manifest](#page-58-2). For details see section [2.4.](#page-27-0) c*[\(RS\\_METH\\_00204,](#page-10-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

scription in terms of specifications, and the modeled workflow according to [\[3\]](#page-5-2).

Define and Configure Service

Set Up Machine

Deploy SW Package

Instances

Create Application Manifest

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

«nesting»

Define and configure machine

«nesting»

«nesting»

**[TR\_AMETH\_00004] Creation of the [Application Manifest](#page-62-3)** d After the executables have been developed, they can be instantiated and processes can be defined respectively. For each process, dependent of the machine mode a startup configuration as well as execution dependencies to other processes can be defined. The process and corresponding startup configuration is contained in the [Application](#page-62-3) [Manifest](#page-62-3). The creation of the [Application Manifest](#page-62-3) is detailed in section [2.5.](#page-30-0) c

**[TR\_AMETH\_00005] Configuration of the service instances** d Based on the service interfaces, the binding of the service interface to the chosen transport layer is described. Afterwards, the required and provided service instances will be defined, configured, and mapped to a specific machine. With this information, the [Ser](#page-67-2)[vice Instance Manifest](#page-67-2) will be set up. The details are given in section [2.6](#page-32-0) c

<span id="page-12-2"></span>**[TR\_AMETH\_00006] Deployment of the application software** d The basis for deployment is given by a SW package, which can consist of several service instance manifests, several application manifests and the executables. After the machine is set up, the SW package can be deployed. For details see section [2.7.](#page-36-0) c*[\(RS\\_METH\\_00205\)](#page-10-2)*

Adaptive Methodology Overview

«nesting» «nesting»

**Figure 2.1: Adaptive Methodology Overview: Overall Structure**

— AUTOSAR CONFIDENTIAL —

<span id="page-12-1"></span>*[\(RS\\_METH\\_00203\)](#page-9-3)*

<span id="page-12-0"></span>**2.1.3 Workflow**

*[\(RS\\_METH\\_00206,](#page-10-1) [RS\\_METH\\_00203\)](#page-9-3)*

Develop a Service Interface

Develop Platform-level Application Software

<span id="page-12-3"></span>Integrate Software

«nesting»

«nesting»

«nesting»

«nesting»

Select OS Distribution

Description

Develop Adaptive Application Software

13 of 71

*Process Pattern* **Adaptive Methodology Overview**

*Relation Type Related Element Mul. Note*

[Manifest](#page-31-2)

[stances](#page-34-1)

[age](#page-38-1)

[Software](#page-19-1)

[Software](#page-22-4)

[tion](#page-16-1)

[tion](#page-28-6)

Aggregates [Integrate Software](#page-24-1) 1 Aggregates [Select OS Distribu-](#page-28-6)

Aggregates [Set Up Machine](#page-37-4) 1

14 of 71

[ure machine](#page-29-1)

[figure Service In-](#page-34-1)

[tive Application](#page-19-1)

[level Application](#page-22-4)

[Interface Descrip-](#page-16-1)

Aggregates [Create Application](#page-31-2)

Aggregates [Define and Con-](#page-34-1)

Aggregates [Define and config-](#page-29-1)

Aggregates [Deploy SW Pack-](#page-38-1)

Aggregates [Develop Adap-](#page-19-1)

Aggregates [Develop Platform-](#page-22-4)

Aggregates [Develop a Service](#page-16-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Adaptive Methodology Overview

1

1

1

1

1

1

1

1

**Table 2.1: Adaptive Methodology Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* High-level view of the adaptive AUTOSAR methodology

*Description* This Process Pattern contains the typical activities to develop an Adaptive AUTOSAR system.

Machine Manifest

1

1

«input»

 «output» 1

1

Define and configure machine

Define and Configure Service Instances

«input»

0..\*

«input»

«input»

Service Instance Manifest

«output»

Set Up Machine

«input»

Operating System for Adaptive Platform

1 «input»

1..\*

 «output» 1..\*

«input»

«output»

1

15 of 71

Select OS Distribution

> Configured Adaptive ECU

1

Application Manifest

<span id="page-14-0"></span>Deployed SW Package on Machine

**Figure 2.2: Adaptive Methodology Overview: Workflow**

— AUTOSAR CONFIDENTIAL —

 «output» 1

Create Application Manifest

1..\* 1

 «output» 1..\*

> 0..\* «input»

«input»

1

Develop a Service Interface Description

 «output» 1..\*

0..\*

0..1

Autosar AP Standard Package

0..1 «input»

> Service Interface Description

> > «input»

1..\* «input» Develop Adaptive Application Software

> «output» 1..\*

> > 0..\* «input»

«input»

Executable Application

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

 «output» 1

-

Software Component Object Code

0..\*

«input»

Integrate Software

 

Platform Object Code

Develop Platform-level Application Software

> «output» 1..\*

Deploy SW Package

«input»

0..\*

«input»

<span id="page-15-0"></span>**2.2 Develop a Service Interface Description**

tors, strings and maps can be defined. c*[\(RS\\_METH\\_00201\)](#page-9-1)*

<span id="page-15-4"></span>tensions for the Adaptive Platform, see [\[5\]](#page-5-4) and [\[6\]](#page-5-5).

based communication. c*[\(RS\\_METH\\_00201\)](#page-9-1)*

Figure [2.3.](#page-16-2) The workflow is depicted in Figure [2.4.](#page-17-3)

This use case gives an outline of the definition of the services in a system, independent of any instantiation. All relevant tasks and deliverables for this use case are given in

<span id="page-15-3"></span>**[TR\_AMETH\_00007] Definition of data types for the Adaptive Platform** d Data types for the Adaptive Platform can be defined based on standardized data types from AUTOSAR. As on the Classic Platform, data types are defined on different levels of abstractions: application data types, implementation data types and base types. Most concepts and data types can be taken over from the Classic Platform. However, in order to cope with the C++ programming language, for the Adaptive Platform also vec-

For more information on data types as specified for the Classic Platform and the ex-

**[TR\_AMETH\_00008] Definition of service interfaces for the Adaptive Platform** d All service interfaces, which are used in a system, need to be defined. Service interfaces aggregate elements as events, methods and fields. They are the basis for the header file generation. Therefore, it is also possible to define namespaces within a service interface, which has a direct influence on the generated code. c

<span id="page-15-5"></span>**[TR\_AMETH\_00009] Aggregating service interfaces for reducing the bus load** d Optionally, service interfaces can be aggregated to more coarse-grained service interfaces by defining a service interface mapping or a service interface element mapping respectively. This results in an update of the [Service Interface Description](#page-42-1). The newly defined coarse-grained service interfaces are then used for the network-

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-15-1"></span>**2.2.1 Purpose**

<span id="page-15-2"></span>**2.2.2 Description**

*[\(RS\\_METH\\_00201\)](#page-9-1)*

16 of 71

Service Interface Description

Service Interface Mapping

Develop a Service Interface Description

«nesting»

<span id="page-16-2"></span>Define Service Interfaces

**Figure 2.3: Develop a Service Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Service Interface Definition

*Description* This activity describes the definition of the service interfaces,

the network-based communication.

1

1

1

**Table 2.2: Develop a Service Interface Description**

— AUTOSAR CONFIDENTIAL —

<span id="page-16-1"></span>Aggregate Service Interfaces

aggregating events, methods and fields, including the definition of data types. In addition, coarse-grained service interfaces can be defined for

platform

communication

interface mapping

0..1 Optional input for defining data types and service interfaces for the adaptive

1..\* All service interfaces, which are used for

interfaces are defined by a service

0..\* Optionally, coarse-grained service

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«output»

«output» 1..\*

0..\*

«nesting»

Provide Data Types for Adaptive

«nesting»

*Activity* **Develop a Service Interface Description**

*Relation Type Related Element Mul. Note*

[dard Package](#page-41-2)

[Description](#page-42-1)

[Mapping](#page-43-3)

[Interfaces](#page-40-3)

[terfaces](#page-40-4)

[Platform](#page-39-5)

[Types for Adaptive](#page-39-5)

Consumes [Autosar AP Stan-](#page-41-2)

Produces [Service Interface](#page-42-1)

Produces [Service Interface](#page-43-3)

Aggregates [Aggregate Service](#page-40-3)

Aggregates [Define Service In-](#page-40-4)

Aggregates [Provide Data](#page-39-5)

17 of 71

*Brief Description* Define all service interfaces used in the system

«input»

Platform

Autosar AP Standard Package

0..1

<span id="page-16-0"></span>**2.2.3 Workflow**

Autosar AP Standard Package

> Provide Data Types for Adaptive Platform

AP Data Types

«output» 0..\*

0..\* «input»

«output»

«output»

<span id="page-17-3"></span>**Figure 2.4: Workflow for defining Service Interfaces**

This section describes several aspects: developing application-level or platform-level

This section explains how to develop application-level software for the Adaptive Platform. First, the design of the software components is described. Based on this description, the functionality can be implemented. An overview of all relevant tasks for this use case is given in Figure [2.5.](#page-19-2) The artifact-based workflow is depicted in Figure [2.6.](#page-21-2)

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\*

1..\*

Define Service Interfaces

1..\* «input»

 «output» 1..\*

0..1 «input»

Aggregate Service Interfaces

<span id="page-17-0"></span>**2.3 Develop and Integrate Software**

<span id="page-17-1"></span>**2.3.1 Develop Adaptive Application Software**

<span id="page-17-2"></span>**2.3.1.1 Purpose**

18 of 71

software and then integrating the object code to executables.

Service Interface Description

Service Interface Mapping

<span id="page-18-5"></span>**[TR\_AMETH\_00010] Application-level Software** d An Adaptive Application of category application-level is a collection of executables. The executables themselves can consist of several software components. Therefore, an Adaptive Application is the de-

<span id="page-18-6"></span>**[TR\_AMETH\_00011] Design of the software components** d Based on the service interfaces, the development of adaptive application software starts with the design of the software components. The software components can have an hierarchical structure. For all software components it is defined if service interfaces are required or provided. This behavior is designed by using the corresponding ports for the software compo-

This step is optional. The development can also directly start with the implementation

<span id="page-18-2"></span>**[TR\_AMETH\_00012] Generation of the header files for service interface** d In parallel, the header files for the service interfaces are generated. This step is independent of the design of the software component and therefore its ports. Instead, the header files are generated for all service interfaces and afterwards, the relevant ones are used

The generation includes the generation of service proxies and skeletons, which need to be implemented for a specific platform. c*[\(RS\\_METH\\_00202,](#page-9-2) [RS\\_METH\\_00066\)](#page-9-4)*

<span id="page-18-1"></span>**[TR\_AMETH\_00013] Implementation and compilation of software components** d The generated header files are the basis for the implementation of the core functionality of a software component. Two typical use cases for the development exist that depend on the fact if the [Build Chain Configuration](#page-50-2) is known or not known and therefore if source code or object code is delivered by the application developer. c

**[TR\_AMETH\_00014] Development with knowledge of the [Build Chain Con](#page-50-2)[figuration](#page-50-2)** d In this approach, the integrator hands over the [Build Chain Con](#page-50-2)[figuration](#page-50-2) to the software developer beforehand. The software developer can build his software component against this build chain and can deliver object code back to

<span id="page-18-4"></span>**[TR\_AMETH\_00015] Development without knowledge of the [Build Chain Con](#page-50-2)[figuration](#page-50-2)** d For this use case, the application developer is not aware of the [Build Chain Configuration](#page-50-2) and needs to deliver source code to the integrator. The integrator then takes over the compilation of the the software component.

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-18-3"></span>*[\(RS\\_METH\\_00202,](#page-9-2) [RS\\_METH\\_00015,](#page-8-9) [RS\\_METH\\_00066,](#page-9-4) [RS\\_METH\\_00042\)](#page-9-5)*

livered package from the application developer. c*[\(RS\\_METH\\_00202\)](#page-9-2)*

based on the header files. c*[\(RS\\_METH\\_00202\)](#page-9-2)*

for the development of the software component.

the integrator. c*[\(RS\\_METH\\_00202,](#page-9-2) [RS\\_METH\\_00077\)](#page-9-6)*

c*[\(RS\\_METH\\_00202,](#page-9-2) [RS\\_METH\\_00077\)](#page-9-6)*

<span id="page-18-0"></span>**2.3.1.2 Description**

nents.

19 of 71

> Software Component Object Code

Software Component Description for Adaptive

Platform

Main Function

1

0..\*

Transport Layer Independent Instance ID List

<span id="page-19-0"></span>**2.3.1.3 Workflow**

Service Interface Description

1..\*

Develop Adaptive Application

Implement Software Component Functionality

**Figure 2.5: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application *Brief Description* Design and development of software components for Adaptive Platform *Description* Develop an Adaptive Application with category application-level. In this

Produces [Main Function](#page-52-2) 1 One main function per executable is

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

Develop Software Components

«nesting»

«output»

«output»

«output»

0..\*

«output» 1..\*

<span id="page-19-1"></span>Develop Main Function

activity, Adaptive Application Software in terms of Software Component Object Code for the Adaptive Platform is developed. In addition, the main function for the executable is developed. The integration of these

instances to the application endpoints, either the ports of the software component or the Transport Layer Independent Instance IDs, which

software

produced

1..\* Service Interfaces are the basis for the development of adaptive application

0..\* Optional output of component model for

the software components

1..\* Compiled software components

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

is done in the proceeding step. For a later mapping of service

represent these endpoints, are needed as deliverables.

Software

Design Software Component for Adaptive Platform

«nesting»

«input»

<span id="page-19-2"></span>Generate Header Files for Service Interfaces

*Activity* **Develop Adaptive Application Software**

*Relation Type Related Element Mul. Note*

[form](#page-48-1)

[Description](#page-42-1)

[nent Description](#page-48-1) [for Adaptive Plat-](#page-48-1)

[nent Object Code](#page-51-2)

Consumes [Service Interface](#page-42-1)

Produces [Software Compo-](#page-48-1)

Produces [Software Compo-](#page-51-2)

20 of 71

«nesting»

0..\* Optional output but needed if software component model is not delivered

*Relation Type Related Element Mul. Note*

[Independent In](#page-49-2)[stance ID List](#page-49-2)

[Component for](#page-44-2) [Adaptive Platform](#page-44-2)

[Components](#page-20-0)

*Activity* **Develop Software Components**

*Relation Type Related Element Mul. Note*

[Function](#page-45-2)

[Interfaces](#page-43-4)

[Files for Service](#page-43-4)

[ware Component](#page-44-3) [Functionality](#page-44-3)

Aggregates [Develop Main](#page-45-2)

Aggregates [Generate Header](#page-43-4)

Aggregates [Implement Soft-](#page-44-3)

21 of 71

1

<span id="page-20-0"></span>1

**Table 2.3: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

> implemented and compiled. After the header files for the service interfaces are generated, the functionality can be implemented. For each executable, a main function needs to be implemented, which

defines the internal communication and scheduling.

1

1

1

**Table 2.4: Develop Software Components**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Implement the core functionality of one executable application *Description* In this activity, the software components for one executable are

Produces [Transport Layer](#page-49-2)

Aggregates [Design Software](#page-44-2)

Aggregates [Develop Software](#page-20-0)

> Generate Header Files for Service Interfaces

Header Files for Service Interfaces

1..\*

1..\*

«output»

1..\*

«input»

Compile Software Component

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

0..\*

«input»

Header Files

1

Build Chain Configuration

Software Component Object Code

 «output» 1

Service Interface Description

1..\* «input»

1..\*

Design Software Component for Adaptive

«input»

Software Component Description for Adaptive

«input»

Instance ID List Middleware Library

«input»

**Figure 2.6: Workflow for developing application-level software for the Adaptive Platform**

This section explains how to develop platform-level software for the Adaptive Platform.

— AUTOSAR CONFIDENTIAL —

Platform

Platform

Implement Software Component Functionality

1

Software Component Source Code

 «output» 1

0..1

 «output» 1

«input»

1..\*

<span id="page-21-0"></span>**2.3.2 Develop Platform-level Application Software**

The artifact workflow is depicted in Figure [2.7.](#page-22-5)

«output»

«input»

<span id="page-21-2"></span>Main Function

<span id="page-21-1"></span>**2.3.2.1 Purpose**

22 of 71

«output»

1

Develop Main Function

Transport Layer Independent

0..1

> Platform Object Code

«output»

applications are platform modules, which consist of an executable and are deployed together with an Application Manifest onto the machine

executable

(in contrast to e.g. the OS). This activity also includes the implementation of the corresponding main function.

«output» 1..\*

<span id="page-22-4"></span>Main Function

0..1 In case standardized service interfaces are used for platform-level applications

0..\* Library header files needed for compiling the platform-level applications

1..\* Object code of platform module

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1

<span id="page-22-3"></span>**[TR\_AMETH\_00035] Platform-level Software** d An Adaptive Application of category platform-level is a collection of executables. The executable may consist of software components if these are based on standardized service interfaces, but may also be directly implemented without a software component model. c*[\(RS\\_METH\\_00207,](#page-10-3)*

**[TR\_AMETH\_00020] Development of [Platform Object Code](#page-59-1)** d The platform modules, which consist of an executable, need to be developed. Similar as applicationlevel software, they are later instantiated in terms of an Application Manifest and then deployed on the machine. For each executable the corresponding main function needs

> Develop Platform-level Application Software

**Figure 2.7: Develop Platform-level Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

*Description* Develop an Adaptive Application with category platform-level. These

*Brief Description* Develop an Adaptive Application with category platform-level

Produces [Main Function](#page-52-2) 1 Main function for platform-level

**Table 2.5: Develop Platform-level Application Software**

— AUTOSAR CONFIDENTIAL —

to be developed as well. c*[\(RS\\_METH\\_00207,](#page-10-3) [RS\\_METH\\_00041\)](#page-8-10)*

«input»

«input»

*Activity* **Develop Platform-level Application Software**

<span id="page-22-0"></span>**2.3.2.2 Description**

<span id="page-22-2"></span>*[RS\\_METH\\_00041\)](#page-8-10)*

<span id="page-22-1"></span>**2.3.2.3 Workflow**

Autosar AP Standard Package

> Middleware Library Header Files

0..1

<span id="page-22-5"></span>0..\*

*Relation Type Related Element Mul. Note*

[Code](#page-59-1)

[dard Package](#page-41-2)

[Header Files](#page-56-3)

Consumes [Autosar AP Stan-](#page-41-2)

Consumes [Middleware Library](#page-56-3)

Produces [Platform Object](#page-59-1)

23 of 71

After the implementation and compilation of the software, it needs to be integrated into one executable. Since the executable also contains platform-specific aspects, this process step also describes other activities as e.g. the development of the serialization

<span id="page-23-3"></span>**[TR\_AMETH\_00016] Development of serialization properties** d It needs to be described how the data in the service interfaces shall be serialized for the transport on the network. In particular, this is important for the communication over SOME/IP between

For the service interfaces, the properties of the serialization will be defined. For SOME/IP, this includes the alignment, the configuration of length fields that are added in front of arrays or structures, etc. Based on this [Serialization Configuration](#page-51-3), the serialization code can be generated. The serialization is developed for a dedicated

<span id="page-23-5"></span>**[TR\_AMETH\_00017] Implementation of service proxies and skeletons** d The service proxies and skeletons, which are contained in the [Header Files for Service](#page-48-2) [Interfaces](#page-48-2) and used within the software components, need to be implemented. For this implementation, the serialization of data needs to be known. c*[\(RS\\_METH\\_00207\)](#page-10-3)*

<span id="page-23-4"></span>**[TR\_AMETH\_00018] Building the [Executable Application](#page-53-4)** d The [Executable](#page-53-4) [Application](#page-53-4) can be built based on application-level [Software Component Ob](#page-51-2)[ject Code](#page-51-2) or platform-level [Platform Object Code](#page-59-1) together with the respective [Main Function](#page-52-2). Additionally, the [Serialization Source Code](#page-52-3) and all necessary libraries and implementations are linked to one [Executable Application](#page-53-4). c

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*[\(RS\\_METH\\_00202,](#page-9-2) [RS\\_METH\\_00066,](#page-9-4) [RS\\_METH\\_00042\)](#page-9-5)*

Adaptive Platform. c*[\(RS\\_METH\\_00006,](#page-8-2) [RS\\_METH\\_00077,](#page-9-6) [RS\\_METH\\_00066\)](#page-9-4)*

for a specific platform and the implementation of the proxies and skeletons.

<span id="page-23-0"></span>**2.3.3 Integrate Software**

<span id="page-23-1"></span>**2.3.3.1 Purpose**

<span id="page-23-2"></span>**2.3.3.2 Description**

24 of 71

Classic and Adaptive Platform.

Executable Application

Integrate Software

 «nesting» «nesting» «nesting»

Platform Object Code

0..\*

«input»

Application Configure

integrated into one executable. For this step, several other artifacts may be necessary, as the serialization code, the implemented proxies

Several executables can later be packaged into an Adaptive AUTOSAR

1 Needed for linking all artifacts

0..\* Proxies and skeletons to be implemented

0..\* Object code for platform-level executable

0..\* Needed for defining the serialization

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Object code for application-level

executable

Implement Service Proxies and

«nesting»

<span id="page-24-1"></span>Skeletons

**Figure 2.8: Integrate the software components**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

and skeletons and necessary middleware libraries.

Serialization for Adaptive Platform

Platform::Integrate Software

*Description* In this activity, the compiled software and one main function are

Consumes [Main Function](#page-52-2) 1 One main function per executable

— AUTOSAR CONFIDENTIAL —

«input»

«input»

«input»

«input»

Generate Serialization Code for Adaptive Platform

«output»

Build Executable

1

<span id="page-24-0"></span>**2.3.3.3 Workflow**

Header Files for Service Interfaces

0..\*

Software Component Object Code

Main Function

Build Chain Configuration

1

0..\*

1

*Activity* **Integrate Software**

Consumes [Build Chain Con-](#page-50-2)

Consumes [Header Files for](#page-48-2)

Consumes [Platform Object](#page-59-1)

Consumes [Service Interface](#page-42-1)

Consumes [Software Compo-](#page-51-2)

25 of 71

*Brief Description* Integrate software to one executable

Application. *Relation Type Related Element Mul. Note*

[figuration](#page-50-2)

[Code](#page-59-1)

[Description](#page-42-1)

[nent Object Code](#page-51-2)

[Service Interfaces](#page-48-2)

Service Interface Description

«input»

0..\*

1 Software is integrated into one executable application

1

1

1

1

**Table 2.6: Integrate Software**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[cation](#page-53-4)

[Application](#page-47-3)

[Platform](#page-46-3)

[tons](#page-46-5)

[ization for Adaptive](#page-46-3)

[ization Code for](#page-46-4) [Adaptive Platform](#page-46-4)

[Proxies and Skele-](#page-46-5)

Produces [Executable Appli-](#page-53-4)

Aggregates [Build Executable](#page-47-3)

Aggregates [Configure Serial-](#page-46-3)

Aggregates [Generate Serial-](#page-46-4)

Aggregates [Implement Service](#page-46-5)

26 of 71

Service Interface Description

1..\*

«input»

Serialization Configuration

«input»

0..1

1..\*

1..\*

«input»

 «output» 1..\* Configure Serialization for Adaptive Platform

«input»

Implement Service Proxies and

Skeletons

 «output» 1..\*

Implemented Proxies and Skeletons

1

0..\*

Generate Serialization Code for Adaptive Platform

Serialization Source Code

0..1

«input»

«input»

«input»

**Figure 2.9: Workflow for integrating the software**

— AUTOSAR CONFIDENTIAL —

«input»

«input»

1

«output»

Middleware Libraries

0..\*

Main Function

1

Build Chain Configuration

27 of 71

Build Executable Application

0..\*

«input»

Software Component Object Code

0..\*

«input»

«output»

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform Object Code

1

Executable Application

Header Files for Service Interfaces 1..\* «input»

<span id="page-27-0"></span>**2.4 Define and Configure Machine**

<span id="page-27-1"></span>**2.4.1 Describe Platform**

ation in terms of a machine yet.

<span id="page-27-2"></span>**2.4.1.1 Purpose**

<span id="page-27-3"></span>**2.4.1.2 Description**

<span id="page-27-4"></span>**2.4.1.3 Workflow**

28 of 71

i.e. the Adaptive Platform itself needs to be set up.

Manifest. c*[\(RS\\_METH\\_00207,](#page-10-3) [RS\\_METH\\_00041\)](#page-8-10)*

Select OS Distribution

The machine is an instance of the AUTOSAR Adaptive Platform. Before all necessary activities for configuring the machine can be described, the basis for this configuration,

This first step covers the tasks for describing the platform, independent of the instanti-

<span id="page-27-5"></span>**[TR\_AMETH\_00019] Description of the Adaptive Platform** d As a first step, the underlying hardware for the Adaptive Platform can be described. The description of all hardware elements like processing units, memory, sensors and actuators, pins is given in the [ECU Resources Description](#page-57-2). c*[\(RS\\_METH\\_00207,](#page-10-3) [RS\\_METH\\_00041\)](#page-8-10)*

**[TR\_AMETH\_00034] Selecting the [Operating System for Adaptive Plat](#page-60-4)[form](#page-60-4)** d For the platform, the operating system needs to be selected and assembled. The workflow for the platform modules as the OS is different to the workflow of platformlevel applications (see section [2.3.2\)](#page-21-0), which will be instantiated with an Application

«output»

Operating System for Adaptive

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform

1..\*

**Figure 2.10: Select the OS Distribution**

— AUTOSAR CONFIDENTIAL —

<span id="page-27-6"></span>ECU resources can be specified based on the ECU Resource Template [\[7\]](#page-5-6).

*Activity* **Select OS Distribution**

Produces [Operating System](#page-60-4)

<span id="page-28-0"></span>**2.4.2 Configure Machine**

described in Figure [2.12.](#page-30-5)

<span id="page-28-2"></span>**2.4.2.2 Description**

29 of 71

<span id="page-28-1"></span>**2.4.2.1 Purpose**

*Brief Description* Select and assemble an operating system

[for Adaptive Plat-](#page-60-4)

*Relation Type Related Element Mul. Note*

[form](#page-60-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

**Table 2.7: Select OS Distribution**

The machine describes the computing resource on which the Adaptive AUTOSAR Software Stack is executed. This use case describes all definition and configuration activities for the machine independent of the deployment information of applications or service instances. All produced content will be part of the [Machine Manifest](#page-58-2). The overview of inputs, outputs and all tasks is given in Figure [2.11.](#page-29-2) The workflow is

<span id="page-28-3"></span>**[TR\_AMETH\_00021] Configuration of network communication for machine** d For the communication on the network, the machine's network connections need to be configured. In more detail, IPv4 or IPv6 addresses are defined. Additionally, in order to exchange service discovery messages with SOME/IP, a specifically designated IP multicast address and a UDP Port is specified. c*[\(RS\\_METH\\_00204,](#page-10-0) [RS\\_METH\\_00203\)](#page-9-3)*

<span id="page-28-4"></span>**[TR\_AMETH\_00022] Definition of machine states and resources** d A machine can have several machine states, in which certain processes will be activated or deactivated. These states need to be defined and can then be used for the startup configu-

Optionally, based on the [ECU Resources Description](#page-57-2) the available hardware resources for the machine can be described. c*[\(RS\\_METH\\_00204,](#page-10-0) [RS\\_METH\\_00203\)](#page-9-3)*

<span id="page-28-5"></span>**[TR\_AMETH\_00023] Configuration of the operating system** d The configuration of the operating system is defined via the AdaptiveModuleInstantiation meta class. For a specific instantiation of the operating system, resource groups as well as the supported

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

timer granularity can be defined. c*[\(RS\\_METH\\_00204,](#page-10-0) [RS\\_METH\\_00203\)](#page-9-3)*

ration of a process, which might depend on the machine states.

*Description* Select an operating system and assemble it. The workflow for the

<span id="page-28-6"></span>Platform::Define and Configure Machine::Develop Platform Software

platform modules as the OS is different to the workflow of platform-level applications, which will be instantiated with an Application Manifest.

1..\* Selected OS distribution

Machine Manifest

Configure OS for Adaptive

1 All resources which are available for the

configuration settings for one machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-29-1"></span>Define Machine States

«nesting»

«output»

«nesting»

Platform

1

<span id="page-29-0"></span>**2.4.2.3 Workflow**

Configure Network Connections of Machine

ECU Resources Description

Operating System for Adaptive

1

1

«input»

«input»

«nesting»

Platform

Configure Service Discovery Message Exchange

*Activity* **Define and configure machine**

the OS. *Relation Type Related Element Mul. Note*

[form](#page-60-4)

[Machine](#page-54-2)

[Description](#page-57-2)

[for Adaptive Plat-](#page-60-4)

[Connections of](#page-54-2)

[Adaptive Platform](#page-56-4)

[Discovery Mes](#page-54-3)[sage Exchange](#page-54-3)

Consumes [ECU Resources](#page-57-2)

Consumes [Operating System](#page-60-4)

Aggregates [Configure Network](#page-54-2)

Aggregates [Configure OS for](#page-56-4)

Aggregates [Configure Service](#page-54-3)

30 of 71

«nesting»

<span id="page-29-2"></span>Describe Available HW Resources

Platform::Define and Configure Machine::Machine Configuration

do not depend on deployment information of applications or service instances. This includes the configuration for the communication on the network based on service discovery, the description of all machine states and the available resources as well as dedicated configuration of

ECU

1 OS to be configured

«nesting»

**Figure 2.11: Define and Configure Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Brief Description* Configuration of the machine independent of deployment information of

*Description* The activity describes tasks for the configuration of the machine, which

Produces [Machine Manifest](#page-58-2) 1 The machine manifest describes all the

1

1

1

— AUTOSAR CONFIDENTIAL —

applications or service instances

Define and configure machine

Machine Manifest

0..1

*Relation Type Related Element Mul. Note*

[States](#page-56-5)

[HW Resources](#page-55-2)

Operating System for Adaptive

1

«input»

**Figure 2.12: Workflow for defining and configuring an machine**

This use case defines all tasks, which are necessary in order to instantiate the [Exe](#page-53-4)[cutable Application](#page-53-4). For on overview see Figure [2.13.](#page-31-3) The workflow is given in

<span id="page-30-3"></span>**[TR\_AMETH\_00024] Instantiation of [Executable Application](#page-53-4)** d Define the instantiation of an [Executable Application](#page-53-4) on a specific machine in terms of a process. One executable can be instantiated several times and in different ways, e.g. varying in the definition of the startup behavior. This results in several processes. c

— AUTOSAR CONFIDENTIAL —

ECU Resources Description

«input»

1..\* 1

«output»

<span id="page-30-5"></span>Platform

<span id="page-30-0"></span>**2.5 Create Application Manifest**

<span id="page-30-4"></span>*[\(RS\\_METH\\_00203,](#page-9-3) [RS\\_METH\\_00077\)](#page-9-6)*

<span id="page-30-1"></span>**2.5.1 Purpose**

Figure [2.14.](#page-32-2)

31 of 71

<span id="page-30-2"></span>**2.5.2 Description**

1

1

Configure Network Connections of Machine

Configure Service Discovery Message Exchange

Describe Available HW Resources

«output»

«output»

«output»

«output»

0..1 «output» 0..1

0..1

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1

Configure OS for Adaptive Platform

Define Machine States

**Table 2.8: Define and configure machine**

Aggregates [Define Machine](#page-56-5)

Aggregates [Describe Available](#page-55-2)

Define ECU Description

**[TR\_AMETH\_00025] Definition of startup behavior of a process** d For each process the startup behavior can be defined depending on a machine state. Therefore, the process might have a different startup behavior in one machine state compared to a second machine state. This behavior can e.g. vary in terms of the scheduling priority

<span id="page-31-1"></span>**[TR\_AMETH\_00026] Definition of [Application Manifest](#page-62-3)** d The [Application](#page-62-3) [Manifest](#page-62-3) aggregates the process and its startup configuration. Therefore, one [Ap-](#page-62-3)

Create Application Manifest

«output»

Machine Manifest

1 «input»

«nesting»

**Figure 2.13: Create an Application Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

Platform::Application Manifest

*Description* In this activity, the processes are defined. One executable can be

Consumes [Machine Manifest](#page-58-2) 1 Instantiation is defined on one specific

1

— AUTOSAR CONFIDENTIAL —

*Brief Description* Instantiation-specific configuration of executable

dependencies.

[Dependencies](#page-61-2)

*Relation Type Related Element Mul. Note*

[cation](#page-53-4)

[fest](#page-62-3)

Consumes [Executable Appli-](#page-53-4)

Produces [Application Mani-](#page-62-3)

Aggregates [Define Execution](#page-61-2)

32 of 71

<span id="page-31-3"></span>Define Startup Configuration Define Execution Dependencies

instantiated several times, which results in multiple processes for one executable. One Application Manifest is defined per process and contains all its attributes including startup configuration and execution

several times

machine

executable

1 One executable can be instantiated

1..\* One application manifest per instantiated

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-31-2"></span>«nesting»

1..\*

Application Manifest

or the execution dependencies to other processes. c*[\(RS\\_METH\\_00203\)](#page-9-3)*

[plication Manifest](#page-62-3) is defined per process. c*[\(RS\\_METH\\_00203\)](#page-9-3)*

<span id="page-31-0"></span>**2.5.3 Workflow**

Executable Application

1

*Activity* **Create Application Manifest**

«input»

«nesting»

Define Process

> Define Execution Dependencies

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«output»

«input»

«input»

*Relation Type Related Element Mul. Note*

[Configuration](#page-61-3)

1

Define Process

1

1

Executable Application

<span id="page-32-2"></span>Mode-dependent Startup Configuration

**Figure 2.14: Workflow for defining a Process**

This use case describes the definition and configuration of service instances in the system. For an overview of all tasks see Figure [2.15.](#page-34-2) For the workflow see Figure [2.16.](#page-35-0)

— AUTOSAR CONFIDENTIAL —

1..\*

Process

1

1 «input»

 «output» 1..\*

1 «input»

Machine Manifest

«output»

«input»

1..\*

**Table 2.9: Create Application Manifest**

Aggregates [Define Process](#page-60-5) 1 Aggregates [Define Startup](#page-61-3)

> Define Startup Configuration

<span id="page-32-0"></span>**2.6 Define and Configure Service Instances**

The outcome of this activity is the [Service Instance Manifest](#page-67-2).

<span id="page-32-1"></span>**2.6.1 Purpose**

33 of 71

<span id="page-33-4"></span>**[TR\_AMETH\_00027] Configuration of Service Interface Deployment** d The system responsible needs to define how the service interfaces shall be deployed. In particular, for each used transport layer, the binding of the service interface to this transport layer

For SOME/IP deployment, an ID for each service interface is defined. This ID needs to be unique in the system. Additionally, methodId, eventId as well as event groups are

<span id="page-33-5"></span>**[TR\_AMETH\_00028] Configuration of Service Instances** d Afterwards, the system responsible defines instances of the deployed service interfaces and decides whether the service instance is provided or consumed. In order to set up the service-oriented communication, the search or offer criteria for all service instances are described. c

<span id="page-33-2"></span>**[TR\_AMETH\_00029] Mapping of Service Instances to Machine** d The service instances will be deployed to the Adaptive Platform instance that will execute the service instance via the ServiceInstanceToMachineMapping. For SOME/IP, the TP and IP configuration for the client and the server are described. c*[\(RS\\_METH\\_00206,](#page-10-1)*

**[TR\_AMETH\_00033] Mapping of Service Instances to Application Endpoints** d In addition, the service instances need to be mapped to their representation in the application via the ServiceInstanceToApplicationEndpointMapping. The ApplicationEndpoint is either represented by the port of the software component or by a transport layer independent instance ID. This mapping is necessary in order to ensure a unique relationship between locally used service instances within the application and global service instances on the network (e.g. SOME/IP service instances). c*[\(RS\\_METH\\_00206,](#page-10-1)*

**[TR\_AMETH\_00030] Machine-driven and model-driven approach** d There are two possibilities for mapping the service instances on the network to the application endpoints. This is either done with the representation of application endpoints by the ports of a software component or with the representation by transport layer independent in-

In the first approach, the ports in the software component model represent the locally used instances of service interfaces. However, the usage of such a software component model and therefore the [Software Component Description for Adap](#page-48-1)[tive Platform](#page-48-1) is optional. In the machine-driven approach on the other hand, there is no representation of locally used service instances by a software component model and hence transport layer independent instance IDs are used. c*[\(RS\\_METH\\_00206,](#page-10-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*[RS\\_METH\\_00203,](#page-9-3) [RS\\_METH\\_00077,](#page-9-6) [RS\\_METH\\_00078,](#page-9-8) [RS\\_METH\\_00079\)](#page-9-9)*

defined. c*[\(RS\\_METH\\_00206,](#page-10-1) [RS\\_METH\\_00203,](#page-9-3) [RS\\_METH\\_00084\)](#page-9-7)*

*[\(RS\\_METH\\_00206,](#page-10-1) [RS\\_METH\\_00203,](#page-9-3) [RS\\_METH\\_00084\)](#page-9-7)*

<span id="page-33-3"></span>*[RS\\_METH\\_00203,](#page-9-3) [RS\\_METH\\_00078\)](#page-9-8)*

<span id="page-33-1"></span>*[RS\\_METH\\_00203,](#page-9-3) [RS\\_METH\\_00078\)](#page-9-8)*

stance IDs.

34 of 71

<span id="page-33-0"></span>**2.6.2 Description**

needs to be given.

Service Instance Manifest

Map Service Instance to Machine

<span id="page-34-1"></span>Map Service Instance to Application Endpoint

1 Deployment of service interfaces needs

0..1 Used in case the service instances are mapped to ports of a software

0..1 Used in case the service instances are

1..\* Contains all configuration settings for the service instance on a specific machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

mapped to transport layer independent

Define and Configure Service Instances

«nesting» «nesting»

**Figure 2.15: Define and Configure Service Instances**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Service Instance Definition *Brief Description* Configuration of service interface deployment and service instances *Description* This activity describes two main steps. The first step describes the

instances are defined and configured.

Consumes [Machine Manifest](#page-58-2) 1 Service instances will be mapped to

«nesting» «nesting»

Machine Manifest

«input»

«input»

0..1

1

«input»

*Activity* **Define and Configure Service Instances**

*Relation Type Related Element Mul. Note*

[form](#page-48-1)

[Manifest](#page-67-2)

[Description](#page-42-1)

[nent Description](#page-48-1) [for Adaptive Plat-](#page-48-1)

[Independent In](#page-49-2)[stance ID List](#page-49-2)

[vice Interface](#page-64-1) [Deployment](#page-64-1)

Consumes [Service Interface](#page-42-1)

Consumes [Software Compo-](#page-48-1)

Consumes [Transport Layer](#page-49-2)

Produces [Service Instance](#page-67-2)

Aggregates [Configure Ser-](#page-64-1)

35 of 71

«input»

Configure Service Interface Deployment

Service Interface Description

1

0..1

Transport Layer Independent Instance ID

List

Software Component Description for Adaptive

Platform

<span id="page-34-2"></span>Define and Configure Service Instance

Define SOME/IP Timing

configuration of the service interfaces for the used network layer, independent of any instantiation. In the second step, the service

machine

component

instance IDs

1

— AUTOSAR CONFIDENTIAL —

to be configured

«nesting»

«output»

1..\*

<span id="page-34-0"></span>**2.6.3 Workflow**

*Relation Type Related Element Mul. Note*

[Timing](#page-65-2)

[stance](#page-64-2)

[figure Service In-](#page-64-2)

[stance to Applica](#page-65-3)[tion Endpoint](#page-65-3)

[stance to Machine](#page-66-3)

1

1

1

1

 «output» 1

1 «input»

1 «input»

 «output» 1..\* Define and Configure Service Instance

Service Instance Configuration

«input»

«output»

Service Interface Deployment Configuration

Configure Service Interface Deployment

Service Interface Description

Define SOME/IP Timing

1

1 «input»

1

Service Instance Manifest

«output»

1

1

<span id="page-35-0"></span>**Figure 2.16: Workflow for defining and configuring service instances**

— AUTOSAR CONFIDENTIAL —

1

Map Service Instance to Application Endpoint

«output»

«input»

Map Service Instance to Machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Machine Manifest

1

«input»

**Table 2.10: Define and Configure Service Instances**

Aggregates [Define SOME/IP](#page-65-2)

Aggregates [Define and Con-](#page-64-2)

Aggregates [Map Service In-](#page-65-3)

Aggregates [Map Service In-](#page-66-3)

Software Component Description for Adaptive

Transport Layer Independent Instance ID List

0..1 «input»

0..1

«input»

Platform

36 of 71

<span id="page-36-0"></span>**2.7 Deploy Software Package on Machine**

The overview and workflow is depicted in Figure [2.17.](#page-36-6)

<span id="page-36-1"></span>**2.7.1 Set up the Machine**

<span id="page-36-2"></span>**2.7.1.1 Purpose**

<span id="page-36-3"></span>**2.7.1.2 Description**

*[RS\\_METH\\_00204\)](#page-10-0)*

<span id="page-36-4"></span>**2.7.1.3 Workflow**

37 of 71

Machine Manifest

Operating System for Adaptive Platform

1..\*

1

«input»

«input»

to be set up. Afterwards, the software package can be deployed.

For deploying a software package on the machine, as a first step the machine needs

This activity describes how a machine is set up so that software can be deployed on it.

<span id="page-36-5"></span>**[TR\_AMETH\_00031] Setting up the machine** d The [Operating System for](#page-60-4) [Adaptive Platform](#page-60-4) has been selected for a specific Adaptive Platform type. The instantiation of an Adaptive Platform results in a machine. The necessary configuration settings for this instantiation is given in the [Machine Manifest](#page-58-2). In this step, the machine will be set up based on the configuration settings and the OS will be installed on the machine. This step is still independent of any application-level or platform-level software. These applications can be uploaded at a later point in time. c*[\(RS\\_METH\\_00205,](#page-10-2)*

**Figure 2.17: Set up machine**

— AUTOSAR CONFIDENTIAL —

<span id="page-36-6"></span>Set Up Machine Configured

«output»

Adaptive ECU

1

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Activity* **Set Up Machine**

Consumes [Operating System](#page-60-4)

Produces [Configured Adap-](#page-58-3)

described below and shown in Figure [2.18.](#page-38-2)

<span id="page-37-0"></span>**2.7.2 Deploy Software Package**

<span id="page-37-1"></span>**2.7.2.1 Purpose**

<span id="page-37-2"></span>**2.7.2.2 Description**

*[\(RS\\_METH\\_00205\)](#page-10-2)*

38 of 71

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Configure and install the OS on the machine. The configuration

Consumes [Machine Manifest](#page-58-2) 1 Containing all configuration settings for

**Table 2.11: Set Up Machine**

Once the Adaptive ECU is configured, software can be deployed on it. This step is

<span id="page-37-3"></span>**[TR\_AMETH\_00032] Deploying the Software Package** d After the setup of the machine, software can finally be deployed. The software package to be uploaded contains executable applications and their instantiation and properties given by the [Ap](#page-62-3)[plication Manifest](#page-62-3), as well as all service instances and their configuration. c

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Set up the machine based on the machine manifest

[for Adaptive Plat-](#page-60-4)

*Relation Type Related Element Mul. Note*

[form](#page-60-4)

[tive ECU](#page-58-3)

<span id="page-37-4"></span>Platform::Define and Configure Machine::Setup Machine

connections as well as machine states are set up.

settings are given by the Machine Manifest. In addition, the network

the machine

now be deployed

1..\* OS to be installed on machine

1 Machine is configured and software can

Deploy SW Package

«output»

applications, an application manifest for each process and the service instance manifest, will be deployed on the Configured Adaptive ECU.

deployed

0..\* Several processes can be deployed

0..\* Executables of deployed processes

0..\* Several service instances can be

1 Deployed software on machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 SW package will be deployed on one configured adaptive ECU

<span id="page-38-2"></span><span id="page-38-1"></span>Configured Adaptive ECU

**Figure 2.18: Deployment of a Software Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* In this activity, the software package, which consists of the executable

**Table 2.12: Deploy SW Package**

— AUTOSAR CONFIDENTIAL —

«input»

«input»

1

Platform::Deployment

*Brief Description* Deployment of software on machine

*Relation Type Related Element Mul. Note*

[fest](#page-62-3)

[tive ECU](#page-58-3)

[cation](#page-53-4)

[chine](#page-68-3)

[Manifest](#page-67-2)

[Package on Ma-](#page-68-3)

«input»

«input»

Deployed SW Package on Machine

1

<span id="page-38-0"></span>**2.7.2.3 Workflow**

Service Instance Manifest

Application Manifest

Executable Application

0..\*

*Activity* **Deploy SW Package**

Consumes [Application Mani-](#page-62-3)

Consumes [Configured Adap-](#page-58-3)

Consumes [Executable Appli-](#page-53-4)

Consumes [Service Instance](#page-67-2)

Produces [Deployed SW](#page-68-3)

39 of 71

0..\*

0..\*

<span id="page-39-0"></span>**3 Adaptive Methodology Library**

of service interfaces for the Adaptive Platform.

<span id="page-39-3"></span>**3.1.1.1 Provide Data Types for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[dard Package](#page-41-2)

Consumes [Autosar AP Stan-](#page-41-2)

<span id="page-39-4"></span>**3.1.1.2 Define Service Interfaces**

40 of 71

*Task Definition* **Provide Data Types for Adaptive Platform**

modeling the use cases in section [2.](#page-11-0)

<span id="page-39-1"></span>**3.1 Service Interface**

<span id="page-39-2"></span>**3.1.1 Tasks**

The Adaptive Methodology Library lists all work products and tasks that are used for

This chapter contains the definition of work products and tasks used for the definition

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Define a set of AP data types for a specific project, which are not

*Description* Select or define a set of data types, which are required for the Adaptive

Produces [AP Data Types](#page-41-3) 1..\* Defined AP Data Types for a specific

**Table 3.1: Provide Data Types for Adaptive Platform**

— AUTOSAR CONFIDENTIAL —

Platform Instance, but which are not already defined by AUTOSAR. Standardized data types can be used as input in order to copy and refine them. Already existing data types can be reused. The AP Data Types are used for specifying DataElements in service interfaces. The focus is on the definition application data types and implementation

project.

project

<span id="page-39-5"></span>0..1 Use standardized elements (e.g. data types, compu methods) to create the corresponding elements of the specific

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

data types and the necessary data type mapping sets.

already defined by Autosar.

*Task Definition* **Define Service Interfaces**

Produces [Service Interface](#page-42-1)

<span id="page-40-0"></span>**3.1.1.3 Aggregate Service Interfaces**

<span id="page-40-4"></span>generation.

defined. *Relation Type Related Element Mul. Note*

[Description](#page-42-1)

*Task Definition* **Aggregate Service Interfaces**

interfaces.

*Relation Type Related Element Mul. Note*

[Description](#page-42-1)

[Description](#page-42-1)

[Mapping](#page-43-3)

Consumes [Service Interface](#page-42-1)

Produces [Service Interface](#page-42-1)

Produces [Service Interface](#page-43-3)

<span id="page-40-2"></span>**3.1.2.1 AUTOSAR AP Standard Package**

<span id="page-40-1"></span>**3.1.2 Work Products**

41 of 71

element mapping.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Define the service interfaces that are used for the header file

*Description* Define service interfaces by defining events, methods and fields.

Consumes [AP Data Types](#page-41-3) 1..\* Used for specifying DataElements in

**Table 3.2: Define Service Interfaces**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Aggregate service interfaces to a coarse-grained service interface. *Description* In this optional task, it is possible to define coarse-grained service

**Table 3.3: Aggregate Service Interfaces**

— AUTOSAR CONFIDENTIAL —

Additionally, a namespace for the header file generation can be

service interfaces

interfaces, which are used for network communication with the help of a service interface mapping. The service interface mapping maps the

Alternatively, if the service interface mapping would result in a name clash due to equal names of some elements of the service interfaces, then the elements can be mapped by using the service interface

0..\* Fine-grained service interfaces

0..\* Coarse-grained service interfaces

0..\* Mapping between fine-grained service and coarse-grained service interfaces

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

fine-grained service interfaces to the coarse-grained service

<span id="page-40-3"></span>1..\* Collection of all service interfaces

<span id="page-41-2"></span>0..1 In case standardized service interfaces are used for platform-level applications

0..1 Optional input for defining data types and service interfaces for the adaptive

0..1 Use standardized elements (e.g. data types, compu methods) to create the corresponding elements of the specific

1..\* Defined AP Data Types for a specific

1..\* Used for specifying DataElements in

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

service interfaces

*Deliverable* **Autosar AP Standard Package**

*Kind* AUTOSAR XML

Consumed by [Develop Platform-](#page-22-4)

Consumed by [Develop a Service](#page-16-1)

Consumed by [Provide Data](#page-39-5)

*Artifact* **AP Data Types**

*Kind* AUTOSAR XML

Produced by [Provide Data](#page-39-5)

Consumed by [Define Service In-](#page-40-4)

<span id="page-41-1"></span>**3.1.2.3 Service Interface Description**

42 of 71

<span id="page-41-0"></span>**3.1.2.2 AP Data Types**

Platform.

*Relation Type Related Element Mul. Note*

[Software](#page-22-4)

[Platform](#page-39-5)

[tion](#page-16-1)

[level Application](#page-22-4)

[Interface Descrip-](#page-16-1)

[Types for Adaptive](#page-39-5)

*Brief Description* Definition of data types for the Adaptive Platform

[Types for Adaptive](#page-39-5)

*Relation Type Related Element Mul. Note*

[Platform](#page-39-5)

[terfaces](#page-40-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

*Brief Description* Package with standardized AUTOSAR elements for the Adaptive

*Description* Package with standardized AUTOSAR elements (e.g. data types,

**Table 3.4: Autosar AP Standard Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

*Description* Data types, which are required for the Adaptive Platform Instance and

**Table 3.5: AP Data Types**

— AUTOSAR CONFIDENTIAL —

specifying DataElements in service interfaces.

service interfaces) for the Adaptive Platform. This deliverable is released by AUTOSAR and is read only within the methodology.

platform

project.

<span id="page-41-3"></span>not already defined by AUTOSAR. The AP Data Types are used for

project

*Deliverable* **Service Interface Description**

*Relation Type Related Element Mul. Note*

[terfaces](#page-40-4)

[Interfaces](#page-40-3)

[stances](#page-34-1)

[Software](#page-19-1)

[Interfaces](#page-43-4)

[Platform](#page-46-3)

[Interfaces](#page-40-3)

[tion](#page-16-1)

[Interface Descrip-](#page-16-1)

[vice Interface](#page-64-1) [Deployment](#page-64-1)

[figure Service In-](#page-34-1)

[Component for](#page-44-2) [Adaptive Platform](#page-44-2)

[tive Application](#page-19-1)

[Files for Service](#page-43-4)

[ization Code for](#page-46-4) [Adaptive Platform](#page-46-4)

[ization for Adaptive](#page-46-3)

Consumed by [Integrate Software](#page-24-1) 0..\* Needed for defining the serialization

**Table 3.6: Service Interface Description**

— AUTOSAR CONFIDENTIAL —

*Kind* AUTOSAR XML

Produced by [Define Service In-](#page-40-4)

Produced by [Develop a Service](#page-16-1)

Produced by [Aggregate Service](#page-40-3)

Consumed by [Configure Ser-](#page-64-1)

Consumed by [Define and Con-](#page-34-1)

Consumed by [Design Software](#page-44-2)

Consumed by [Develop Adap-](#page-19-1)

Consumed by [Generate Header](#page-43-4)

Consumed by [Generate Serial-](#page-46-4)

Consumed by [Configure Serial-](#page-46-3)

Consumed by [Aggregate Service](#page-40-3)

<span id="page-42-0"></span>**3.1.2.4 Service Interface Mapping**

43 of 71

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

> events, methods and fields and are the basis for the generation of header files for a software component. In addition, the namespace

> > <span id="page-42-1"></span>1..\* Collection of all service interfaces

0..\* Coarse-grained service interfaces

1 Deployment is configured for each

1..\* All service interfaces that shall be

1..\* Service Interfaces are the basis for the development of adaptive application

1..\* For all service interfaces header files are

1..\* Service interfaces that are implemented

0..1 Optional if you only configure default values for the serialization

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Fine-grained service interfaces

by the software components are needed for generating the serialization code

1 Deployment of service interfaces needs

implemented by the software component

communication

service interface

to be configured

software

generated.

1..\* All service interfaces, which are used for

used for the header file generation can be defined.

*Brief Description* Collection of service interfaces with events, methods and fields. *Description* Collection of service interfaces. Service interfaces can consist of

0..\* Mapping between fine-grained service and coarse-grained service interfaces

interfaces are defined by a service

0..\* Optionally, coarse-grained service

interface mapping

*Deliverable* **Service Interface Mapping**

*Kind* AUTOSAR XML

Produced by [Aggregate Service](#page-40-3)

Produced by [Develop a Service](#page-16-1)

of service interfaces for the Adaptive Platform.

<span id="page-43-2"></span>**3.2.1.1 Generate Header Files for Service Interfaces**

*Task Definition* **Generate Header Files for Service Interfaces**

be implemented.

[Service Interfaces](#page-48-2)

*Relation Type Related Element Mul. Note*

[Description](#page-42-1)

Consumes [Service Interface](#page-42-1)

Produces [Header Files for](#page-48-2)

<span id="page-43-0"></span>**3.2 Adaptive Application**

<span id="page-43-1"></span>**3.2.1 Tasks**

44 of 71

<span id="page-43-3"></span>interface.

*Relation Type Related Element Mul. Note*

[tion](#page-16-1)

[Interfaces](#page-40-3)

[Interface Descrip-](#page-16-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products *Brief Description* Mapping from fine-grained service interfaces to coarse-grained service

*Description* The service interface mapping maps the fine-grained service interfaces to the coarse-grained service interfaces.

mapping of the elements of interfaces.

**Table 3.7: Service Interface Mapping**

This chapter contains the definition of work products and tasks used for the defintion

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Generate header files for service interfaces with proxies and skeletons *Description* Header files are generated based on service interfaces. Therefore, the

**Table 3.8: Generate Header Files for Service Interfaces**

— AUTOSAR CONFIDENTIAL —

header files are generated regardless of the usage of services by a specific software component. For each service interface one proxy header file and one skeleton header file is generated. The generation contains the header files for the implementation of the software

component as well as the service proxies and skeletons, which need to

<span id="page-43-4"></span>generated.

generated.

1..\* For all service interfaces header files are

1..\* One proxy header file and one skeleton header file per service interface are

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

In case of an element mapping, this work product contains the

<span id="page-44-0"></span>**3.2.1.2 Design Software Component for Adaptive Platform**

interfaces.

*Relation Type Related Element Mul. Note*

[form](#page-48-1)

<span id="page-44-1"></span>**3.2.1.3 Implement Software Component Functionality**

described.

*Relation Type Related Element Mul. Note*

[form](#page-48-1)

[Service Interfaces](#page-48-2)

[nent Description](#page-48-1) [for Adaptive Plat-](#page-48-1)

[nent Source Code](#page-50-3)

[Independent In](#page-49-2)[stance ID List](#page-49-2)

Consumes [Header Files for](#page-48-2)

Consumes [Software Compo-](#page-48-1)

Produces [Software Compo-](#page-50-3)

Produces [Transport Layer](#page-49-2)

45 of 71

[Description](#page-42-1)

[nent Description](#page-48-1) [for Adaptive Plat-](#page-48-1)

*Task Definition* **Implement Software Component Functionality**

Consumes [Service Interface](#page-42-1)

Produces [Software Compo-](#page-48-1)

*Task Definition* **Design Software Component for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Design a software component with ports that implement service

*Description* A software component is defined with its ports. Each port implements a

**Table 3.9: Design Software Component for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Brief Description* Implement the core functionality of the software component. *Description* In this task, the core functionality of the software component is

service interface. If a software component requires a service interface, an RPort is used. If it provides a service interface, an PPort is used. A hierarchy of software components is described by a composition.

implemented. This can be done independently of the main function of the executable, where the scheduling local to the executable is

In case a Software Component Description exists, the Transport Layer Independent Instance ID is given by the port names. Otherwise, all Transport Layer Independent Instance IDs need to be defined.

component

model.

used.

**Table 3.10: Implement Software Component Functionality**

— AUTOSAR CONFIDENTIAL —

component

1..\* Proxy and skeleton header files are the basis for implementing the software

0..1 Optional input since implementation of the software component can be independent of software component

> Independent Instance IDs in case no Software Component Description is

1 The source code of the software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1 Definition of Transport Layer

1..\* All service interfaces that shall be

1 Software component model with the

<span id="page-44-2"></span>implemented by the software component

<span id="page-44-3"></span>ports that implement service interfaces

<span id="page-45-0"></span>**3.2.1.4 Compile Software Component**

*Task Definition* **Compile Software Component**

<span id="page-45-3"></span>service interfaces.

to the integrator.

[nent Source Code](#page-50-3)

[Service Interfaces](#page-48-2)

[nent Object Code](#page-51-2)

*Brief Description* Develop the main function for one executable.

[nent Source Code](#page-50-3)

*Relation Type Related Element Mul. Note*

[Header Files](#page-56-3)

*Relation Type Related Element Mul. Note*

[figuration](#page-50-2)

Consumes [Build Chain Con-](#page-50-2)

Consumes [Software Compo-](#page-50-3)

Consumes [Header Files for](#page-48-2)

Consumes [Middleware Library](#page-56-3)

Produces [Software Compo-](#page-51-2)

*Task Definition* **Develop Main Function**

Consumes [Software Compo-](#page-50-3)

46 of 71

<span id="page-45-1"></span>**3.2.1.5 Develop Main Function**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Compile the software component in order to produce object code. *Description* Compile the software component together with the header files for

given beforehand to the application developer.

**Table 3.11: Compile Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* For one executable, which can contain several software components,

components inside the executable.

Produces [Main Function](#page-52-2) 1 One main function per executable

**Table 3.12: Develop Main Function**

— AUTOSAR CONFIDENTIAL —

This task can be performed by the application developer in case software component object code shall be delivered. In this case, the used compiler and compiler settings need to be agreed on between application developer and integrator. This Build Chain Configuration is

On the other hand, this task can be performed by the integrator. In this case, the application developer has delivered the source code directly

component

for compilation

<span id="page-45-2"></span>after compilation

one main function is developed. The main function defines the control

1..\* Scheduling and communication of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable is defined

several software components within one

flow of the executable including the scheduling of the software

1 Settings used for compiling the software

1 Source code of the software component

0..\* Library header files needed for compiling

1 Object code of the software component

1..\* Used header files of the software component for compilation

the software components

<span id="page-46-0"></span>**3.2.1.6 Configure Serialization for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[Description](#page-42-1)

[figuration](#page-51-3)

<span id="page-46-1"></span>**3.2.1.7 Generate Serialization Code for Adaptive Platform**

*Task Definition* **Generate Serialization Code for Adaptive Platform**

*Brief Description* Generate serialization code for service interfaces.

*Relation Type Related Element Mul. Note*

[figuration](#page-51-3)

[Description](#page-42-1)

[Source Code](#page-52-3)

*Task Definition* **Implement Service Proxies and Skeletons**

for the platform.

*Relation Type Related Element Mul. Note*

<span id="page-46-2"></span>**3.2.1.8 Implement Service Proxies and Skeletons**

Consumes [Service Interface](#page-42-1)

Produces [Serialization Con-](#page-51-3)

Consumes [Serialization Con-](#page-51-3)

Consumes [Service Interface](#page-42-1)

Produces [Serialization](#page-52-3)

47 of 71

*Task Definition* **Configure Serialization for Adaptive Platform**

needs to be defined.

*Brief Description* Define serialization properties for the Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* Define the properties of the serialization, i.e. how the data in the

**Table 3.13: Configure Serialization for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* Generate the serialization code based on the configuration settings.

**Table 3.14: Generate Serialization Code for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Implement service proxies and skeletons for an Adaptive Platform *Description* Service proxies and skeletons for an Adaptive Platform, i.e. the method

— AUTOSAR CONFIDENTIAL —

service interfaces shall be serialized for the transport on SOME/IP. The alignment, session handling, size of length indicator and endianness

<span id="page-46-4"></span>interfaces

<span id="page-46-5"></span>generated

calls that are used for service-oriented communication, are

implemented. The implementation is based on the serialization settings

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-46-3"></span>0..1 Optional if you only configure default values for the serialization

1..\* Serialization properties for the service

1..\* Configuration settings are the basis for generating the serialization code.

1..\* Service interfaces that are implemented

1 Source code for the serialization can be

by the software components are needed for generating the serialization code

1..\* Header files contain proxies and skeletons to be implemented

1..\* Serialization of data is needed for implementing service proxies and

<span id="page-47-3"></span>1..\* Implementation of service proxies and skeletons given as source code

1 Settings for the compiler and linker

0..\* Source code of service proxies and

0..\* Software component to be linked together to one executable

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Libraries needed to build the executable

0..\* Platform modules to be linked together to

0..1 Serialization for the executable

skeletons

code and necessary middleware libraries. Together with the main

skeletons

one executable

1 One executable is built

*Relation Type Related Element Mul. Note*

[figuration](#page-51-3)

[Service Interfaces](#page-48-2)

[ies and Skeletons](#page-52-4)

**Table 3.15: Implement Service Proxies and Skeletons**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Build executable application based on several software components. *Description* The software components are linked together with the serialization

function, the executable application is build.

Consumes [Main Function](#page-52-2) 1 One main function per executable

**Table 3.16: Build Executable Application**

— AUTOSAR CONFIDENTIAL —

Consumes [Header Files for](#page-48-2)

Consumes [Serialization Con-](#page-51-3)

Produces [Implemented Prox-](#page-52-4)

<span id="page-47-0"></span>**3.2.1.9 Build Executable Application**

Consumes [Build Chain Con-](#page-50-2)

Consumes [Implemented Prox-](#page-52-4)

Consumes [Middleware Li-](#page-57-3)

Consumes [Platform Object](#page-59-1)

Consumes [Software Compo-](#page-51-2)

Produces [Executable Appli-](#page-53-4)

<span id="page-47-2"></span>**3.2.2.1 Header Files for Service Interfaces**

<span id="page-47-1"></span>**3.2.2 Work Products**

48 of 71

Consumes [Serialization](#page-52-3)

*Task Definition* **Build Executable Application**

*Relation Type Related Element Mul. Note*

[figuration](#page-50-2)

[braries](#page-57-3)

[Code](#page-59-1)

[cation](#page-53-4)

[Source Code](#page-52-3)

[ies and Skeletons](#page-52-4)

[nent Object Code](#page-51-2)

*Deliverable* **Header Files for Service Interfaces**

*Brief Description* Header files generated for service interfaces

software component.

[Files for Service](#page-43-4)

[Proxies and Skele-](#page-46-5)

[ware Component](#page-44-3) [Functionality](#page-44-3)

<span id="page-48-0"></span>**3.2.2.2 Software Component Description for Adaptive Platform**

composition.

[Component for](#page-44-2) [Adaptive Platform](#page-44-2)

[tive Application](#page-19-1)

*Relation Type Related Element Mul. Note*

[Software](#page-19-1)

*Deliverable* **Software Component Description for Adaptive Platform**

*Brief Description* Description of a software component for the Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of a software component for the Adaptive Platform with all

— AUTOSAR CONFIDENTIAL —

Platform::Adaptive Application::Work Products

Consumed by [Integrate Software](#page-24-1) 0..\* Proxies and skeletons to be implemented

**Table 3.17: Header Files for Service Interfaces**

*Relation Type Related Element Mul. Note*

[tons](#page-46-5)

[Interfaces](#page-43-4)

[Component](#page-45-3)

*Kind* Source Code

Produced by [Generate Header](#page-43-4)

Consumed by [Compile Software](#page-45-3)

Consumed by [Implement Service](#page-46-5)

Consumed by [Implement Soft-](#page-44-3)

*Kind* AUTOSAR XML

Produced by [Design Software](#page-44-2)

Produced by [Develop Adap-](#page-19-1)

49 of 71

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

<span id="page-48-2"></span>as well as event reception

*Description* The generated header files of service interfaces consist of

Platform::Adaptive Application::Work Products

• proxy header files for service discovery and method subscription

1..\* One proxy header file and one skeleton header file per service interface are

1..\* Proxy and skeleton header files are the basis for implementing the software

1..\* Used header files of the software component for compilation

1..\* Header files contain proxies and skeletons to be implemented

• skeleton header files for method calls and event publishing

The header files are the basis for implementing the functionality of a

generated.

<span id="page-48-1"></span>component

its ports. A RPort is used, if the software component requires a service interface. A PPort is used, if the software component provides a service interface. A software component can also be of type

1 Software component model with the

0..\* Optional output of component model for

the software components

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ports that implement service interfaces

0..1 Used in case the service instances are mapped to ports of a software

0..1 Optional input since implementation of the software component can be independent of software component

0..1 In case the service instances are mapped to ports of a software

component

model.

component and independent of the used transport layer. This work product also contains a reference to the service interface. The Transport Layer Independent Instance IDs need to be mapped to the transport layer dependent instance IDs (e.g. SOME/IP Instance IDs)

used.

instance IDs

instance IDs

0..1 Definition of Transport Layer

Independent Instance IDs in case no Software Component Description is

0..\* Optional output but needed if software component model is not delivered

0..1 Used in case the service instances are

0..1 In case the service instances are

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

mapped to transport layer independent

mapped to transport layer independent

<span id="page-49-2"></span>component

*Relation Type Related Element Mul. Note*

[stances](#page-34-1)

<span id="page-49-0"></span>**3.2.2.3 Transport Layer Independent Instance ID List**

later.

*Relation Type Related Element Mul. Note*

[Software](#page-19-1)

[stances](#page-34-1)

[ware Component](#page-44-3) [Functionality](#page-44-3)

[tive Application](#page-19-1)

[figure Service In-](#page-34-1)

[stance to Applica](#page-65-3)[tion Endpoint](#page-65-3)

**Table 3.19: Transport Layer Independent Instance ID List**

— AUTOSAR CONFIDENTIAL —

*Kind* AUTOSAR XML

Produced by [Implement Soft-](#page-44-3)

Produced by [Develop Adap-](#page-19-1)

Consumed by [Define and Con-](#page-34-1)

Consumed by [Map Service In-](#page-65-3)

<span id="page-49-1"></span>**3.2.2.4 Build Chain Configuration**

50 of 71

[figure Service In-](#page-34-1)

[ware Component](#page-44-3) [Functionality](#page-44-3)

[stance to Applica](#page-65-3)[tion Endpoint](#page-65-3)

*Deliverable* **Transport Layer Independent Instance ID List**

**Table 3.18: Software Component Description for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* List of transport layer independent instance Ids that are used locally

*Description* List of Instance IDs, which are defined and used local for the software

within a software component.

Platform::Adaptive Application::Work Products

Consumed by [Define and Con-](#page-34-1)

Consumed by [Implement Soft-](#page-44-3)

Consumed by [Map Service In-](#page-65-3)

<span id="page-50-2"></span>1 Settings for the compiler and linker

1 Settings used for compiling the software

*Deliverable* **Build Chain Configuration**

*Relation Type Related Element Mul. Note*

[Application](#page-47-3)

[Component](#page-45-3)

*Deliverable* **Software Component Source Code**

*Relation Type Related Element Mul. Note*

Consumed by [Build Executable](#page-47-3)

Consumed by [Compile Software](#page-45-3)

<span id="page-50-0"></span>**3.2.2.5 Software Component Source Code**

*Kind* Source Code

Produced by [Implement Soft-](#page-44-3)

Consumed by [Compile Software](#page-45-3)

Consumed by [Develop Main](#page-45-2)

<span id="page-50-1"></span>**3.2.2.6 Software Component Object Code**

51 of 71

*Kind* Text

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Used compiler and compiler settings for building the executable

Consumed by [Integrate Software](#page-24-1) 1 Needed for linking all artifacts

Platform::Adaptive Application::Work Products

settings. These settings are platform implementation specific.

<span id="page-50-3"></span>component

software component. The deliverable includes documentation of the

In case the integrator is completely responsible for the compilation of the software components and the build of the executable, the source

component

for compilation

1 The source code of the software

1..\* Scheduling and communication of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable is defined

1 Source code of the software component

several software components within one

*Description* The Build Chain Configuration contains the used compiler and compiler

**Table 3.20: Build Chain Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This deliverable contains the source code of the core functionality of a

**Table 3.21: Software Component Source Code**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Source code of the core functionality of a software component

code will be delivered directly.

software component.

[ware Component](#page-44-3) [Functionality](#page-44-3)

[Component](#page-45-3)

[Function](#page-45-2)

Platform::Adaptive Application::Work Products

<span id="page-51-2"></span>1 Object code of the software component

*Deliverable* **Software Component Object Code**

*Brief Description* Object code of one software component

*Relation Type Related Element Mul. Note*

[Component](#page-45-3)

[Software](#page-19-1)

[Application](#page-47-3)

<span id="page-51-0"></span>**3.2.2.7 Serialization Configuration for Adaptive Platform**

*Deliverable* **Serialization Configuration**

*Relation Type Related Element Mul. Note*

[Platform](#page-46-3)

[tons](#page-46-5)

*Kind* AUTOSAR XML

Produced by [Configure Serial-](#page-46-3)

Consumed by [Generate Serial-](#page-46-4)

Consumed by [Implement Service](#page-46-5)

<span id="page-51-1"></span>**3.2.2.8 Serialization Source Code**

52 of 71

[tive Application](#page-19-1)

*Kind* Object Code

Produced by [Compile Software](#page-45-3)

Produced by [Develop Adap-](#page-19-1)

Consumed by [Build Executable](#page-47-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Compiled software component source code. Since these software

Consumed by [Integrate Software](#page-24-1) 0..\* Object code for application-level

**Table 3.22: Software Component Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

**Table 3.23: Serialization Configuration**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Configuration of serialization of the data in the service interface *Description* Settings necessary for the serialization of the data in the service

put in front of an array.

[ization for Adaptive](#page-46-3)

[ization Code for](#page-46-4) [Adaptive Platform](#page-46-4)

[Proxies and Skele-](#page-46-5)

Platform::Adaptive Application::Work Products

Platform::Adaptive Application::Work Products

components belong to application-level executables, their

implementation is restricted to use the standardized ara::com API.

after compilation

<span id="page-51-3"></span>executable

interfaces. For SOME/IP, this is e.g. the length of length fields that is

interfaces

skeletons

1..\* Serialization properties for the service

1..\* Configuration settings are the basis for generating the serialization code.

1..\* Serialization of data is needed for implementing service proxies and

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* Compiled software components

0..\* Software component to be linked together to one executable

<span id="page-52-3"></span>1 Source code for the serialization can be

1..\* Implementation of service proxies and skeletons given as source code

0..\* Source code of service proxies and

1 One main function per executable is

1 One main function per executable

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

skeletons

control flow of the executable including the scheduling of the software

produced

<span id="page-52-4"></span>0..1 Serialization for the executable

generated

*Artifact* **Serialization Source Code**

*Description* Source code for serializing data with SOME/IP.

[ization Code for](#page-46-4) [Adaptive Platform](#page-46-4)

*Relation Type Related Element Mul. Note*

[Application](#page-47-3)

<span id="page-52-0"></span>**3.2.2.9 Implemented Service Proxies and Skeletons**

*Artifact* **Implemented Proxies and Skeletons**

*Relation Type Related Element Mul. Note*

[tons](#page-46-5)

[Application](#page-47-3)

*Brief Description* Main function of executable application

*Relation Type Related Element Mul. Note*

[Software](#page-19-1)

[Function](#page-45-2)

[tive Application](#page-19-1)

*Brief Description* Implemented service proxies and skeletons

[Proxies and Skele-](#page-46-5)

*Brief Description* Serialization of data

Produced by [Generate Serial-](#page-46-4)

Consumed by [Build Executable](#page-47-3)

*Kind* Source Code

Produced by [Implement Service](#page-46-5)

Consumed by [Build Executable](#page-47-3)

*Deliverable* **Main Function**

*Kind* Source Code

Produced by [Develop Adap-](#page-19-1)

Produced by [Develop Main](#page-45-2)

<span id="page-52-1"></span>**3.2.2.10 Main Function**

53 of 71

*Kind* Source Code

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

**Table 3.24: Serialization Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Implemented source code for the service proxies and skeletons.

**Table 3.25: Implemented Proxies and Skeletons**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This artifact is the main function for one executable. It contains the

— AUTOSAR CONFIDENTIAL —

components inside the executable.

<span id="page-52-2"></span>Platform::Adaptive Application::Work Products

Platform::Adaptive Application::Work Products

Platform::Adaptive Application::Work Products

1 Main function for platform-level

1 One main function per executable

executable

hierarchy of software components. The software components contain

Several executables can be packaged into an Adaptive AUTOSAR Application. They can be of category application-level or platform-level.

1 One executable is built

several times

executable application

1 One executable can be instantiated

0..\* Executables of deployed processes

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[Software](#page-22-4)

[Application](#page-47-3)

[level Application](#page-22-4)

Consumed by [Integrate Software](#page-24-1) 1 One main function per executable

<span id="page-53-4"></span>**Table 3.26: Main Function**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The executable application, or just executable, can contain an arbitrary

*Brief Description* Executable application containing several software components

the functionality of the executable.

Produced by [Integrate Software](#page-24-1) 1 Software is integrated into one

Consumed by [Define Process](#page-60-5) 1 Executable to be instantiated

**Table 3.27: Executable Application**

This chapter contains the definition of work products and tasks, which are used for the

— AUTOSAR CONFIDENTIAL —

Platform::Adaptive Application::Work Products

Produced by [Develop Platform-](#page-22-4)

Consumed by [Build Executable](#page-47-3)

*Deliverable* **Executable Application**

*Relation Type Related Element Mul. Note*

[Application](#page-47-3)

[Manifest](#page-31-2)

[age](#page-38-1)

<span id="page-53-3"></span>**3.3.1.1 Configure Network Connections of Machine**

<span id="page-53-0"></span>**3.2.2.11 Executable Application**

*Kind* Executable

Produced by [Build Executable](#page-47-3)

Consumed by [Create Application](#page-31-2)

Consumed by [Deploy SW Pack-](#page-38-1)

<span id="page-53-1"></span>**3.3 Platform and Machine**

<span id="page-53-2"></span>**3.3.1 Tasks**

54 of 71

definition and configuration of a machine.

*Task Definition* **Configure Network Connections of Machine**

are specified.

<span id="page-54-0"></span>**3.3.1.2 Configure Service Discovery Message Exchange**

*Task Definition* **Configure Service Discovery Message Exchange**

message exchange

*Relation Type Related Element Mul. Note*

The reference to the performing role is given in [\[1\]](#page-5-0).

<span id="page-54-1"></span>**3.3.1.3 Define ECU Description**

55 of 71

messages are exchanged.

*Relation Type Related Element Mul. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks *Brief Description* Definition of all network endpoints with corresponding IP address. *Description* Define all network connections of a machine and their configuration out

Produces [Machine Manifest](#page-58-2) 0..1 Configuration settings of network

**Table 3.28: Configure Network Connections of Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks *Brief Description* Definition of ports and multicast IP addresses for service discovery

*Description* Define ports and multicast IP address over which the service discovery

Produces [Machine Manifest](#page-58-2) 0..1 Configuration settings of machine for

**Table 3.29: Configure Service Discovery Message Exchange**

— AUTOSAR CONFIDENTIAL —

of contracting. All network endpoints with corresponding IP address

<span id="page-54-3"></span><span id="page-54-2"></span>connections of machine

service discovery message exchange

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-55-2"></span>1 Definition of available HW resources for the machine based on the description of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

the ECU

*Task Definition* **Define ECU Description**

Tasks *Brief Description* Define a particular ECU's resources.

*Relation Type Related Element Mul. Note*

[Description](#page-57-2)

*Task Definition* **Describe Available HW Resources**

machine. *Relation Type Related Element Mul. Note*

[Description](#page-57-2)

Performed by System Engineer 1 Produces [ECU Resources](#page-57-2)

<span id="page-55-0"></span>**3.3.1.4 Describe Available HW Resources**

Consumes [ECU Resources](#page-57-2)

<span id="page-55-1"></span>**3.3.1.5 Define Machine States**

56 of 71

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define a particular ECU's resources by describing Hardware Elements,

PinGroups, connections between HW Pins.

**Table 3.30: Define ECU Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

Produces [Machine Manifest](#page-58-2) 0..1 Available hardware resources of machine

**Table 3.31: Describe Available HW Resources**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Description of available hardware resources for the machine *Description* Optional step for describing available hardware resources for the

1..\*

<span id="page-55-3"></span>pins, connections.The HW Elements are the main describing elements of an ECU,e.g processing units, memory, peripherals, sensors and actuators. HW Elements have a unique name and can be identified within the ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means, a hierarchical description of HW Elements can be created. HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HWPins are arranged. The detailed description can be done using the HW Pins.HW Connections are used to describe connection on several levels:connections between HW Elements, connections between HW

*Task Definition* **Define Machine States**

<span id="page-56-0"></span>**3.3.1.6 Configure OS for Adaptive Platform**

*Brief Description* Define additional states of the machine

*Relation Type Related Element Mul. Note*

*Task Definition* **Configure OS for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[form](#page-60-4)

*Artifact* **Middleware Library Header Files**

*Brief Description* Header files of middleware libraries

*Relation Type Related Element Mul. Note*

development.

[Component](#page-45-3)

[Software](#page-22-4)

[level Application](#page-22-4)

Consumes [Operating System](#page-60-4)

<span id="page-56-2"></span>**3.3.2.1 Middleware Library Header Files**

*Kind* Source Code

Consumed by [Compile Software](#page-45-3)

Consumed by [Develop Platform-](#page-22-4)

<span id="page-56-1"></span>**3.3.2 Work Products**

57 of 71

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Define states of the machine. These states can later be used for

process per machine state.

Produces [Machine Manifest](#page-58-2) 0..1 States defined for the machine

**Table 3.32: Define Machine States**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Configure the operating system, e.g. the resource groups and the timer

**Table 3.33: Configure OS for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* Header files of middleware libraries, which are needed for application

**Table 3.34: Middleware Library Header Files**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Configuration of the platform and the platform modules

granularity can be defined.

Produces [Machine Manifest](#page-58-2) 0..1 Configuration settings of OS

[for Adaptive Plat-](#page-60-4)

<span id="page-56-5"></span>defining a startup configuration and execution dependencies for a

<span id="page-56-4"></span>1 OS to be configured

<span id="page-56-3"></span>0..\* Library header files needed for compiling

0..\* Library header files needed for compiling the platform-level applications

the software components

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-57-3"></span><span id="page-57-2"></span>0..\* Libraries needed to build the executable

1 All resources which are available for the

1 Definition of available HW resources for the machine based on the description of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-57-0"></span>**3.3.2.2 Middleware Libraries**

*Kind* Object Code

Consumed by [Build Executable](#page-47-3)

<span id="page-57-1"></span>**3.3.2.3 ECU Resources Description**

*Kind* AUTOSAR XML

Aggregated by Complete ECU

Produced by [Define ECU De-](#page-55-3)

Consumed by [Define and config-](#page-29-1)

Consumed by [Describe Available](#page-55-2)

Consumed by Define System

Consumed by Define BSW Inter-

Consumed by Define ECU

58 of 71

Consumed by Extend Topology 0..1

*Artifact* **Middleware Libraries**

*Relation Type Related Element Mul. Note*

*Artifact* **ECU Resources Description**

*Relation Type Related Element Mul. Note*

Description

[ure machine](#page-29-1)

[HW Resources](#page-55-2)

Abstraction Com-

[scription](#page-55-3)

Topology

faces

ponent

[Application](#page-47-3)

The references to other tasks and work products are given in [\[1\]](#page-5-0).

Work products *Brief Description* Definition of the resources available on an ECU.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products *Brief Description* Middleware libraries that are needed in order to build the executable *Description* Object code of middleware libraries. These are linked together with

**Table 3.35: Middleware Libraries**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Definition of the resources available on an ECU. It mainly contains a

represented as a set of HwDescriptionEntity -s

1

1..\*

1..\*

0..1

0..1

— AUTOSAR CONFIDENTIAL —

ECU

the ECU

other object code in order to build an Executable Application.

description of hardware elements (like physical memory sections or peripherals, pins, hardware connections) which need to be referred by a software component or a basic software description. The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself. In the XML it is

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

0..1 Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mul. Note*

ecutable

Module

sources

nent Resources

Driver Component

sor or Actuator

Component

0..1

0..1

0..\*

0..\*

**Table 3.36: ECU Resources Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This work product is a configured Adaptive Platform instance, i.e. a

Produced by [Set Up Machine](#page-37-4) 1 Machine is configured and software can

**Table 3.37: Configured Adaptive ECU**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of deployment content for the configuration of the machine,

— AUTOSAR CONFIDENTIAL —

<span id="page-58-2"></span>Platform::Machine Configuration::Work Products

independent of any service instances or applications.

<span id="page-58-3"></span>Platform::Machine Configuration::Work Products

configured machine, where software can be deployed on. The configuration settings are based on the Machine Manifest.

now be deployed

1 SW package will be deployed on one configured adaptive ECU

1 The machine manifest describes all the configuration settings for one machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Consumed by Generate ECU Ex-

Consumed by Implement a BSW

Consumed by Measure Compo-

Consumed by Measure Re-

Consumed by Define Complex

Consumed by Define VFB Sen-

<span id="page-58-0"></span>**3.3.2.4 Configured Adaptive ECU**

*Kind* Custom

<span id="page-58-1"></span>**3.3.2.5 Machine Manifest**

59 of 71

Consumed by [Deploy SW Pack-](#page-38-1)

*Deliverable* **Machine Manifest**

*Kind* AUTOSAR XML

Produced by [Define and config-](#page-29-1)

*Brief Description* Configuration of the machine

*Relation Type Related Element Mul. Note*

[ure machine](#page-29-1)

Use meta model element HwElement 1

*Deliverable* **Configured Adaptive ECU**

*Brief Description* Configured Adaptive Platform instance

*Relation Type Related Element Mul. Note*

[age](#page-38-1)

0..1 Configuration settings of network connections of machine

0..1 Configuration settings of machine for

service discovery message exchange

0..1 Available hardware resources of machine

1 Instantiation is defined on one specific

1 Execution dependencies are defined per

1 Startup configuration is defined per machine mode given in the Machine

1 Service instances will be mapped to

1 Description of machine that the service instances shall be mapped to

0..1 Configuration settings of OS

0..1 States defined for the machine

machine

Manifest

machine

<span id="page-59-1"></span>the machine

standardized service interfaces, as e.g. for the Adaptive Diagnostic Manager, where part of the platform module has been implemented in terms of a software component. Alternatively, the implementation is not based on software components and hence pure platform object code (as e.g. Execution Management). A main function is needed in order to

1..\* Object code of platform module

one executable

0..\* Platform modules to be linked together to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

machine mode.

*Relation Type Related Element Mul. Note*

[Machine](#page-54-2)

[States](#page-56-5)

[Manifest](#page-31-2)

[stances](#page-34-1)

*Brief Description* Object code of platform-level software

*Relation Type Related Element Mul. Note*

[Software](#page-22-4)

[Application](#page-47-3)

[level Application](#page-22-4)

[Connections of](#page-54-2)

[Adaptive Platform](#page-56-4)

[Discovery Mes](#page-54-3)[sage Exchange](#page-54-3)

[HW Resources](#page-55-2)

[Dependencies](#page-61-2)

[Configuration](#page-61-3)

[figure Service In-](#page-34-1)

[stance to Machine](#page-66-3)

Consumed by [Set Up Machine](#page-37-4) 1 Containing all configuration settings for

**Table 3.38: Machine Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* This is the object code of platform modules. It might be based on

build the executable application.

Consumed by [Integrate Software](#page-24-1) 0..\* Object code for platform-level executable

— AUTOSAR CONFIDENTIAL —

Produced by [Configure Network](#page-54-2)

Produced by [Configure OS for](#page-56-4)

Produced by [Configure Service](#page-54-3)

Produced by [Define Machine](#page-56-5)

Produced by [Describe Available](#page-55-2)

Consumed by [Create Application](#page-31-2)

Consumed by [Define Execution](#page-61-2)

Consumed by [Define Startup](#page-61-3)

Consumed by [Define and Con-](#page-34-1)

Consumed by [Map Service In-](#page-66-3)

*Deliverable* **Platform Object Code**

<span id="page-59-0"></span>**3.3.2.6 Platform Object Code**

*Kind* Object Code

60 of 71

Produced by [Develop Platform-](#page-22-4)

Consumed by [Build Executable](#page-47-3)

*Relation Type Related Element Mul. Note*

<span id="page-60-0"></span>**3.3.2.7 Operating System for Adaptive Platform**

*Kind* Source Code

Produced by [Select OS Distribu-](#page-28-6)

Consumed by [Configure OS for](#page-56-4)

Consumed by [Define and config-](#page-29-1)

<span id="page-60-1"></span>**3.4 Application Manifest**

creating the application manifest.

*Task Definition* **Define Process**

Consumes [Executable Appli-](#page-53-4)

<span id="page-60-3"></span>**3.4.1.1 Define Process**

<span id="page-60-2"></span>**3.4.1 Tasks**

61 of 71

*Deliverable* **Operating System for Adaptive Platform**

*Brief Description* Operating System for the Adaptive Platform

[Adaptive Platform](#page-56-4)

Consumed by [Set Up Machine](#page-37-4) 1..\* OS to be installed on machine

**Table 3.40: Operating System for Adaptive Platform**

This chapter contains the definition of work products and tasks, which are used for

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Application Manifest::Tasks

Produces [Process](#page-63-4) 1..\* Different instantiation of executables can

— AUTOSAR CONFIDENTIAL —

<span id="page-60-5"></span>instantiated several times (e.g. with different startup parameters)

1 Executable to be instantiated

result in different processes.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Define a process as an instantiation of an executable

*Relation Type Related Element Mul. Note*

[cation](#page-53-4)

*Description* Define the instantiation of executables. An executable can be

resulting in different processes.

[ure machine](#page-29-1)

*Relation Type Related Element Mul. Note*

[tion](#page-28-6)

**Table 3.39: Platform Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* The operating system for the Adaptive Platform is a platform module,

for configuring and setting up the machine.

which does not have an Application Manifest and therefore does not follow the workflow of platform-level applications. The OS is the basis

<span id="page-60-4"></span>1..\* Selected OS distribution

1 OS to be configured

1 OS to be configured

<span id="page-61-3"></span>machine mode given in the Machine

1..\* Startup configuration of a process for

Manifest

process

<span id="page-61-2"></span>each mode

per machine mode. Referencing other processes means that they shall

machine mode.

1..\* Execution dependencies of a process for

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

process

each mode

*Relation Type Related Element Mul. Note*

*Task Definition* **Define Startup Configuration**

*Relation Type Related Element Mul. Note*

[tion](#page-63-5)

*Task Definition* **Define Execution Dependencies**

*Relation Type Related Element Mul. Note*

[tion](#page-63-5)

*Brief Description* Define the startup configuration for one process

[Startup Configura-](#page-63-5)

*Brief Description* Define execution dependencies to other processes

[Startup Configura-](#page-63-5)

<span id="page-61-0"></span>**3.4.1.2 Define Startup Configuration**

Produces [Mode-dependent](#page-63-5)

<span id="page-61-1"></span>**3.4.1.3 Define Execution Dependencies**

Produces [Mode-dependent](#page-63-5)

62 of 71

**Table 3.41: Define Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Application Manifest::Tasks

*Description* Define the startup configuration for one process per machine mode.

Consumes [Process](#page-63-4) 1 Startup configuration to be defined for

**Table 3.42: Define Startup Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Application Manifest::Tasks

*Description* Define the execution dependencies for one process to other processes

be launched before this process is started.

Consumes [Machine Manifest](#page-58-2) 1 Execution dependencies are defined per

Consumes [Process](#page-63-4) 1 Execution dependencies defined for one

**Table 3.43: Define Execution Dependencies**

— AUTOSAR CONFIDENTIAL —

Consumes [Machine Manifest](#page-58-2) 1 Startup configuration is defined per

<span id="page-62-0"></span>**3.4.2 Work Products**

<span id="page-62-1"></span>**3.4.2.1 Application Manifest**

Application Manifest

«nesting» «nesting»

**Figure 3.1: Structure of Deliverable [Application Manifest](#page-62-3)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

Platform::Application Manifest::Work Products

*Description* The application manifest defines the process with all its properties. It is

**Table 3.44: Application Manifest**

— AUTOSAR CONFIDENTIAL —

Process

*Brief Description* Definition of a process and all its properties

[Startup Configura-](#page-63-5)

Aggregates [Process](#page-63-4) 1 The process is defined via the

*Relation Type Related Element Mul. Note*

[tion](#page-63-5)

[Manifest](#page-31-2)

[age](#page-38-1)

*Deliverable* **Application Manifest**

*Kind* AUTOSAR XML

Aggregates [Mode-dependent](#page-63-5)

Produced by [Create Application](#page-31-2)

Consumed by [Deploy SW Pack-](#page-38-1)

<span id="page-62-2"></span>**3.4.2.2 Process**

63 of 71

<span id="page-62-3"></span>Mode-dependent Startup Configuration

defined for a specific machine by referencing its modes in the startup configuration. One application manifest is defined per process.

1 For each process the startup

Application Manifest

Application Manifest

executable

configuration can be defined in the

1..\* One application manifest per instantiated

0..\* Several processes can be deployed

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Artifact* **Process**

*Kind* AUTOSAR XML

Consumed by [Define Execution](#page-61-2)

Consumed by [Define Startup](#page-61-3)

*Kind* AUTOSAR XML

Produced by [Define Execution](#page-61-2)

Produced by [Define Startup](#page-61-3)

<span id="page-63-1"></span>**3.5 Service Instance**

ating the services.

<span id="page-63-2"></span>**3.5.1 Tasks**

64 of 71

<span id="page-63-0"></span>**3.4.2.3 Mode-dependent Startup Configuration**

*Brief Description* Startup configuration of a process

mode.

*Relation Type Related Element Mul. Note*

<span id="page-63-3"></span>**3.5.1.1 Configure Service Interface Deployment**

[Dependencies](#page-61-2)

[Configuration](#page-61-3)

*Brief Description* Instantiation of an executable

*Relation Type Related Element Mul. Note*

[Dependencies](#page-61-2)

[Configuration](#page-61-3)

*Artifact* **Mode-dependent Startup Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The process is the top-level element of the Application Manifest and

Produced by [Define Process](#page-60-5) 1..\* Different instantiation of executables can

**Table 3.45: Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Startup configuration for one process and depending on the machine

**Table 3.46: Mode-dependent Startup Configuration**

This chapter contains the definition of work products and tasks necessary for instanti-

— AUTOSAR CONFIDENTIAL —

Platform::Application Manifest::Work Products

<span id="page-63-4"></span>Platform::Application Manifest::Work Products

adaptive platform and refers to a POSIX process.

references an executable. It is the unit of deployment on the AUTOSAR

process

<span id="page-63-5"></span>process

each mode

each mode

result in different processes.

1 Execution dependencies defined for one

1 Startup configuration to be defined for

1..\* Execution dependencies of a process for

1..\* Startup configuration of a process for

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Configure Service Interface Deployment**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

> <span id="page-64-1"></span>configure the binding of a service interface to this transport layer. For all elements of the service interface, i.e., events, methods and fields,

For SOME/IP, an identifier for the service interface is defined. This ID needs to be uniquely defined system-wide and is send as service ID in SOME/IP service discovery messages. In addition, message IDs and SOME/IP event groups for a logical grouping of events are defined. The IDs for messages and event groups need to be uniquely defined in

The User Defined service interface deployment can e.g. be used

several times for different purposes resulting in several service instances. There can be provided service instances (server) if the functionality of a service interface is provided, and there can be required service instances (client) in case a service is required.

Configure search criteria for required service instances and offer criteria for provided service instances. For search criteria in SOME/IP, the required service instance IDs and required service interface version needs to be defined. Also, required event groups can be specified. For offer criteria in SOME/IP, the provided service instance IDs need to defined. The instance IDs need to be defined system-wide.

The responsibility of the configuration of service instances has the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The responsibility of the configuration of service interface deployment

<span id="page-64-2"></span>service interface

1 Deployment is configured for each

1 Configuration of binding of a service interface to a transport layer

the context of the enclosing SomeipServiceInterface.

*Brief Description* Configure the binding of a Service Interface to a transport layer *Description* Define the transport layer (e.g. SOME/IP or User Defined) and

the deployment is configured.

machine local IPC communication.

lies with the system responsible.

**Table 3.47: Configure Service Interface Deployment**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks *Brief Description* Define the service instances and configure their search or offer criteria *Description* Define service instances. A service interface can be instantiated

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Description](#page-42-1)

*Task Definition* **Define and Configure Service Instance**

integrator. *Relation Type Related Element Mul. Note*

65 of 71

[face Deployment](#page-66-4) [Configuration](#page-66-4)

Consumes [Service Interface](#page-42-1)

Produces [Service Inter-](#page-66-4)

<span id="page-64-0"></span>**3.5.1.2 Define and Configure Service Instance**

1 Instances of service interfaces to be

1..\* Service instances and their configuration

defined

<span id="page-65-2"></span>defined

SomeipSdClientEventGroupTimingConfig). This task is optional and

<span id="page-65-3"></span>defined

ServiceInstanceToApplicationEndpointMapping. This mapping is needed in order to ensure a unique relationship between all local service instances within the application (represented by software component ports or transport layer independent instance ID) and the service instances on the network (e.g. SOME/IP service instances).

1 Timing for service instances to be

1 Service instances to be mapped to

0..1 In case the service instances are mapped to ports of a software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

application endpoints

component

1 Timing for service instances contributes to Service Instance Manifest

*Relation Type Related Element Mul. Note*

[face Deployment](#page-66-4) [Configuration](#page-66-4)

**Table 3.48: Define and Configure Service Instance**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

(SomeipSdServerServiceInstanceConfig,

(SomeipSdClientServiceInstanceConfig,

**Table 3.49: Define SOME/IP Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

*Description* Map service instance to a software component port or Transport Layer Independent Instance ID, using the

— AUTOSAR CONFIDENTIAL —

*Brief Description* Define mapping of service instance to the application endpoint

SomeipSdServerEventTimingConfig) and the client

only necessary if communication via SOME/IP is used.

*Brief Description* Define the timing for SOME/IP for the server and the client

[Configuration](#page-67-3)

Consumes [Service Inter-](#page-66-4)

Produces [Service Instance](#page-67-3)

*Task Definition* **Define SOME/IP Timing**

*Description* Define SOME/IP timing for the server

*Relation Type Related Element Mul. Note*

[Configuration](#page-67-3)

[Manifest](#page-67-2)

<span id="page-65-1"></span>**3.5.1.4 Map Service Instance to Application Endpoint**

*Relation Type Related Element Mul. Note*

[form](#page-48-1)

[Configuration](#page-67-3)

[nent Description](#page-48-1) [for Adaptive Plat-](#page-48-1)

Consumes [Service Instance](#page-67-3)

Consumes [Software Compo-](#page-48-1)

66 of 71

*Task Definition* **Map Service Instance to Application Endpoint**

Consumes [Service Instance](#page-67-3)

Produces [Service Instance](#page-67-2)

<span id="page-65-0"></span>**3.5.1.3 Define SOME/IP timing**

mapped to transport layer independent

1 Mapping contributes to Service Instance

0..1 In case the service instances are

instance IDs

<span id="page-66-3"></span>Manifest

using the ServiceInstanceToMachineMapping. This allows to configure the communication without any assumptions on the applications. For SOME/IP, IP and TP configuration for the client and the server are

machine

<span id="page-66-4"></span>Manifest

instances shall be mapped to

1 Service instances to be mapped to

1 Configuration of binding of a service interface to a transport layer

1 Instances of service interfaces to be

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Mapping contributes to Service Instance

*Relation Type Related Element Mul. Note*

[Manifest](#page-67-2)

*Task Definition* **Map Service Instance to Machine**

defined. *Relation Type Related Element Mul. Note*

[Configuration](#page-67-3)

[Manifest](#page-67-2)

<span id="page-66-2"></span>**3.5.2.1 Service Interface Deployment Configuration**

*Relation Type Related Element Mul. Note*

[stance](#page-64-2)

*Deliverable* **Service Interface Deployment Configuration**

*Brief Description* Deployment configuration for a service interface

[vice Interface](#page-64-1) [Deployment](#page-64-1)

[figure Service In-](#page-64-2)

*Brief Description* Define mapping of service instance to machine

[Independent In](#page-49-2)[stance ID List](#page-49-2)

**Table 3.50: Map Service Instance to Application Endpoint**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

*Description* Map service instance to a machine via a communication connector

Consumes [Machine Manifest](#page-58-2) 1 Description of machine that the service

**Table 3.51: Map Service Instance to Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of deployment configuration with respect to a transport

message IDs and event groups are defined.

— AUTOSAR CONFIDENTIAL —

Platform::Service Instance Manifest::Work Products

layer for a service interface. For SOME/IP, service interface ID,

defined

Consumes [Transport Layer](#page-49-2)

Produces [Service Instance](#page-67-2)

<span id="page-66-0"></span>**3.5.1.5 Map Service Instance to Machine**

Consumes [Service Instance](#page-67-3)

Produces [Service Instance](#page-67-2)

*Kind* AUTOSAR XML

Produced by [Configure Ser-](#page-64-1)

Consumed by [Define and Con-](#page-64-2)

<span id="page-66-1"></span>**3.5.2 Work Products**

67 of 71

*Relation Type Related Element Mul. Note*

*Artifact* **Service Instance Configuration**

specified.

*Relation Type Related Element Mul. Note*

[stance](#page-64-2)

[Timing](#page-65-2)

<span id="page-67-0"></span>**3.5.2.2 Service Instance Configuration**

*Kind* AUTOSAR XML

Produced by [Define and Con-](#page-64-2)

Consumed by [Define SOME/IP](#page-65-2)

Consumed by [Map Service In-](#page-65-3)

Consumed by [Map Service In-](#page-66-3)

*Deliverable* **Service Instance Manifest**

*Relation Type Related Element Mul. Note*

[Timing](#page-65-2)

<span id="page-67-1"></span>**3.5.2.3 Service Instance Manifest**

*Kind* AUTOSAR XML

Produced by [Define SOME/IP](#page-65-2)

Produced by [Map Service In-](#page-65-3)

Produced by [Map Service In-](#page-66-3)

68 of 71

**Table 3.52: Service Interface Deployment Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Required as well as provided service instances are defined and

*Brief Description* Definition and configuration of the service instances

[figure Service In-](#page-64-2)

[stance to Applica](#page-65-3)[tion Endpoint](#page-65-3)

[stance to Machine](#page-66-3)

*Brief Description* Definition and configuration of a service instance

[stance to Applica](#page-65-3)[tion Endpoint](#page-65-3)

[stance to Machine](#page-66-3)

**Table 3.53: Service Instance Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Definition of a service instance with its configuration for the service

— AUTOSAR CONFIDENTIAL —

component ports is specified.

Platform::Service Instance Manifest::Work Products

Platform::Service Instance Manifest::Work Products

configured. For the configuration, the search criteria for required service instances and offer criteria for provided service instances are

defined

defined

<span id="page-67-2"></span>machine

discovery. The mapping of the service instances to the machine is defined. Optionally, the mapping of service instances to the software

Manifest

Manifest

<span id="page-67-3"></span>1..\* Service instances and their configuration

1 Timing for service instances to be

1 Service instances to be mapped to

1 Service instances to be mapped to

1 Timing for service instances contributes to Service Instance Manifest

1 Mapping contributes to Service Instance

1 Mapping contributes to Service Instance

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

application endpoints

1..\* Contains all configuration settings for the service instance on a specific machine

0..\* Several service instances can be

deployed

*Relation Type Related Element Mul. Note*

[stances](#page-34-1)

[age](#page-38-1)

[figure Service In-](#page-34-1)

**Table 3.54: Service Instance Manifest**

This chapter contains the definition of work products and tasks necessary for deploying

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* The SW package is the smallest unit for deployment onto a machine,

**Table 3.55: Deployed SW Package on Machine**

— AUTOSAR CONFIDENTIAL —

i.e. an Adaptive Platform instance. It may contain full or partial

update of an implementation or one of the manifests.

implementation content of one or more Adaptive Applications in terms of executable applications with corresponding Application Manifests and Service Instance Manifests. However, it might also only contain an

<span id="page-68-3"></span>1 Deployed software on machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Produced by [Define and Con-](#page-34-1)

Consumed by [Deploy SW Pack-](#page-38-1)

<span id="page-68-2"></span>**3.6.1.1 Deployed SW Package on Machine**

*Deliverable* **Deployed SW Package on Machine**

*Brief Description* Software deployed on a machine

*Relation Type Related Element Mul. Note*

[age](#page-38-1)

<span id="page-68-0"></span>**3.6 Deployment**

the Software Package.

<span id="page-68-1"></span>**3.6.1 Work Products**

*Kind* Custom

69 of 71

Produced by [Deploy SW Pack-](#page-38-1)

<span id="page-69-0"></span>**A Change History**

**Number Heading**

<span id="page-69-1"></span>**A.1 Change History for AP 17-03**

[\[TR\\_AMETH\\_00102\]](#page-8-7) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-11-5) Development of the software [\[TR\\_AMETH\\_00003\]](#page-11-6) Configuration of the machine

[\[TR\\_AMETH\\_00010\]](#page-18-5) Application-level Software

[\[TR\\_AMETH\\_00011\]](#page-18-6) Design of the software components

[\[TR\\_AMETH\\_00016\]](#page-23-3) Development of serialization properties

[\[TR\\_AMETH\\_00022\]](#page-28-4) Definition of machine states and resources [\[TR\\_AMETH\\_00023\]](#page-28-5) Configuration of the operating system

[\[TR\\_AMETH\\_00028\]](#page-33-5) Configuration of Service Instances [\[TR\\_AMETH\\_00029\]](#page-33-2) Deployment of Service Instances

[\[TR\\_AMETH\\_00032\]](#page-37-3) Deploying the Software Package

<span id="page-69-3"></span>**A.1.2 Changed Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00031\]](#page-36-5) Setting up the machine

[\[TR\\_AMETH\\_00035\]](#page-22-3) Platform-level Software

N/A

70 of 71

[\[TR\\_AMETH\\_00024\]](#page-30-3) Instantiation of [Executable Application](#page-53-4) [\[TR\\_AMETH\\_00025\]](#page-30-4) Defintion of startup behavior of a process [\[TR\\_AMETH\\_00026\]](#page-31-1) Defintion of [Application Manifest](#page-62-3) [\[TR\\_AMETH\\_00027\]](#page-33-4) Configuration of Service Interface Deployment

[\[TR\\_AMETH\\_00030\]](#page-33-1) Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00033\]](#page-33-3) Mapping of Service Instances to Application Endpoints

[\[TR\\_AMETH\\_00034\]](#page-27-6) Selecting the [Operating System for Adaptive Platform](#page-60-4)

**Table A.1: Added specification items in AP 17-03**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-69-2"></span>**A.1.1 Added Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00001\]](#page-11-4) Description of the services in a system

[\[TR\\_AMETH\\_00004\]](#page-11-7) Creation of the [Application Manifest](#page-62-3) [\[TR\\_AMETH\\_00005\]](#page-12-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-12-2) Deployment of the application software

[\[TR\\_AMETH\\_00007\]](#page-15-3) Definition of data types for the Adaptive Platform

[\[TR\\_AMETH\\_00012\]](#page-18-2) Generation of the header files for service interface [\[TR\\_AMETH\\_00013\]](#page-18-1) Implementation and compilation of software components

[\[TR\\_AMETH\\_00017\]](#page-23-5) Implementation of service proxies and skeletons [\[TR\\_AMETH\\_00018\]](#page-23-4) Building the [Executable Application](#page-53-4) [\[TR\\_AMETH\\_00019\]](#page-27-5) Description of the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-22-2) Development of Platform Software

[\[TR\\_AMETH\\_00021\]](#page-28-3) Configuration of network communication for machine

[\[TR\\_AMETH\\_00008\]](#page-15-4) Definition of service interfaces for the Adaptive Platform [\[TR\\_AMETH\\_00009\]](#page-15-5) Aggregating service interfaces for reducing the bus load

[\[TR\\_AMETH\\_00014\]](#page-18-3) Development with knowledge of the [Build Chain Configuration](#page-50-2) [\[TR\\_AMETH\\_00015\]](#page-18-4) Development without knowledge of the [Build Chain Configuration](#page-50-2)

[\[TR\\_AMETH\\_00100\]](#page-8-5) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-8-6) Definition of tasks, work products and use cases

<span id="page-70-0"></span>**A.1.3 Deleted Specification Items in AP 17-03**

N/A

71 of 71

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology