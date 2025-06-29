**Document Title** Methodology for Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 709

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 91

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Design of service oriented

• Design of signal oriented

• Deployment by means of [SoftwareCluster](#page-87-0)

erIndependentInstanceId

• Initial release

communication between CP and AP

communication between CP and AP

• Removed concept of TransportLay-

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

2 of 91

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Use Cases for the Adaptive Platform](#page-12-0) 13

[2.1 Overall View](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Purpose](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.2 Description](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.2.1 Domains of Development](#page-12-4) . . . . . . . . . . . . . . . 13 [2.1.2.2 Fundamental Activities](#page-13-0) . . . . . . . . . . . . . . . . . 14 [2.1.2.3 Workflow](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21

[2.2 Architecture and Design](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.1 Develop a Service Interface Description](#page-23-1) . . . . . . . . . . . . 24 [2.2.1.1 Purpose](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.1.2 Description](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . 24 [2.2.1.3 Workflow](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25

[2.2.2 Design communication between](#page-25-0) Classic Platform and

[2.2.2.1 Design service oriented communication between](#page-25-1)

[2.2.2.2 Design signal oriented communication between](#page-28-0)

[2.3 Software Development](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.3.1 Develop Adaptive Application Software](#page-31-1) . . . . . . . . . . . . 32 [2.3.1.1 Purpose](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.3.1.2 Description](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . 32 [2.3.1.3 Workflow](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [2.3.2 Develop Platform-level Application Software](#page-34-0) . . . . . . . . . 35 [2.3.2.1 Purpose](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.3.2.2 Description](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [2.3.2.3 Workflow](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36

[2.4 Integration and Deployment](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [2.4.1 Integrate Software](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [2.4.1.1 Purpose](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [2.4.1.2 Description](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . 37 [2.4.1.3 Workflow](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [2.4.2 Define and Configure Machine](#page-40-0) . . . . . . . . . . . . . . . . . 41 [2.4.2.1 Describe Platform](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [2.4.2.2 Configure Machine](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [2.4.3 Create Application Manifest](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [2.4.3.1 Purpose](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . 44

— AUTOSAR CONFIDENTIAL —

[Adaptive Platform](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26

Classic Platform and [Adaptive Platform](#page-25-1) . 26

Classic Platform and [Adaptive Platform](#page-28-0) . 29

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[1.1 Objective and Scope](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Document Outline](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Document Conventions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Methodology Concepts](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.5 Requirements Traceability](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

3 of 91

[2.4.3.2 Description](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . 44 [2.4.3.3 Workflow](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [2.4.4 Define and Configure Service Instances](#page-45-0) . . . . . . . . . . . . 46 [2.4.4.1 Purpose](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [2.4.4.2 Description](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [2.4.4.3 Workflow](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [2.4.5 Set up the Machine](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [2.4.5.1 Purpose](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.4.5.2 Description](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . 50 [2.4.5.3 Workflow](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . . 50 2.4.6 Create [SoftwareCluster](#page-50-0) . . . . . . . . . . . . . . . . . . . 51

[2.4.6.1 Purpose](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.6.2 Description](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.6.3 Workflow](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.7 Deploy Software](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [2.4.7.1 Purpose](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [2.4.7.2 Description](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . 52 [2.4.7.3 Workflow](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . 53

[3 Adaptive Methodology Library](#page-53-0) 54

[3.1 Service Interface](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [3.1.1 Tasks](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [3.1.1.1 Provide Data Types for Adaptive Platform](#page-53-3) . . . . . . 54 [3.1.1.2 Define Service Interfaces](#page-53-4) . . . . . . . . . . . . . . . 54 [3.1.1.3 Aggregate Service Interfaces](#page-54-0) . . . . . . . . . . . . . 55 [3.1.2 Work Products](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [3.1.2.1 AUTOSAR AP Standard Package](#page-54-2) . . . . . . . . . . . 55 [3.1.2.2 AP Data Types](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [3.1.2.3 Service Interface Description](#page-55-1) . . . . . . . . . . . . . 56 [3.1.2.4 Service Interface Mapping](#page-57-0) . . . . . . . . . . . . . . . 58

[3.2 Communication Mapping](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.2.1 Tasks](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.2.1.1 Map Method](#page-57-3) . . . . . . . . . . . . . . . . . . . . . . . 58 [3.2.1.2 Map Event](#page-57-4) . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.2.1.3 Map Field](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [3.2.1.4 Map Fire and Forget](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [3.2.1.5 Map SignalBasedMethod to ISignalTriggerings](#page-58-2) . . . 59 [3.2.1.6 Map SignalBasedEvent to ISignalTriggerings](#page-59-0) . . . . 60 [3.2.1.7 Map SignalBasedField to ISignalTriggerings](#page-59-1) . . . . . 60 [3.2.1.8 Map ServiceInstance to PortPrototype](#page-59-2) . . . . . . . . 60 [3.2.2 Work Products](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [3.2.2.1 Client Server Interface Description](#page-60-1) . . . . . . . . . . 61 [3.2.2.2 Sender Receiver Interface Description](#page-60-2) . . . . . . . . 61 [3.2.2.3 Trigger Interface Description](#page-60-3) . . . . . . . . . . . . . . 61

[3.2.2.4 Service Interface Mapping for Service Oriented](#page-61-0)

— AUTOSAR CONFIDENTIAL —

4 of 91

[Communication](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62

[3.2.2.5 System Description](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [3.2.2.6 Signal to Service Mapping](#page-63-0) . . . . . . . . . . . . . . . 64

[3.3 Adaptive Application](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [3.3.1 Tasks](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [3.3.1.1 Generate Header Files for Service Interfaces](#page-64-1) . . . . 65 [3.3.1.2 Design Software Component for Adaptive Platform](#page-64-2) . 65 [3.3.1.3 Implement Software Component Functionality](#page-64-3) . . . . 65 [3.3.1.4 Compile Software Component](#page-65-0) . . . . . . . . . . . . . 66 [3.3.1.5 Develop Main Function](#page-66-0) . . . . . . . . . . . . . . . . . 67 [3.3.1.6 Configure Serialization for Adaptive Platform](#page-66-1) . . . . 67 [3.3.1.7 Generate Serialization Code for Adaptive Platform](#page-66-2) . 67 [3.3.1.8 Implement Service Proxies and Skeletons](#page-67-0) . . . . . . 68 [3.3.1.9 Build Executable Application](#page-67-1) . . . . . . . . . . . . . . 68 [3.3.2 Work Products](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [3.3.2.1 Header Files for Service Interfaces](#page-68-1) . . . . . . . . . . 69 [3.3.2.2 Software Component Description for Adaptive Platform](#page-68-2) 69 [3.3.2.3 Build Chain Configuration](#page-69-0) . . . . . . . . . . . . . . . 70 [3.3.2.4 Software Component Source Code](#page-69-1) . . . . . . . . . . 70 [3.3.2.5 Software Component Object Code](#page-70-0) . . . . . . . . . . 71 [3.3.2.6 Serialization Configuration for Adaptive Platform](#page-70-1) . . 71 [3.3.2.7 Serialization Source Code](#page-71-0) . . . . . . . . . . . . . . . 72 [3.3.2.8 Implemented Service Proxies and Skeletons](#page-71-1) . . . . 72 [3.3.2.9 Main Function](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [3.3.2.10 Executable Application](#page-72-1) . . . . . . . . . . . . . . . . . 73

[3.4 Platform and Machine](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [3.4.1 Tasks](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [3.4.1.1 Configure Network Connections of Machine](#page-73-2) . . . . . 74 [3.4.1.2 Configure Service Discovery Message Exchange](#page-73-3) . . 74 [3.4.1.3 Define ECU Description](#page-74-0) . . . . . . . . . . . . . . . . 75 [3.4.1.4 Describe Available HW Resources](#page-74-1) . . . . . . . . . . 75 [3.4.1.5 Define Machine States](#page-75-0) . . . . . . . . . . . . . . . . . 76 [3.4.1.6 Configure OS for Adaptive Platform](#page-75-1) . . . . . . . . . . 76 [3.4.2 Work Products](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [3.4.2.1 Middleware Library Header Files](#page-75-3) . . . . . . . . . . . 76 [3.4.2.2 Middleware Libraries](#page-76-0) . . . . . . . . . . . . . . . . . . 77 [3.4.2.3 ECU Resources Description](#page-76-1) . . . . . . . . . . . . . . 77 [3.4.2.4 Configured Adaptive ECU](#page-77-0) . . . . . . . . . . . . . . . 78 [3.4.2.5 Machine Manifest](#page-77-1) . . . . . . . . . . . . . . . . . . . . 78 [3.4.2.6 Platform Object Code](#page-78-0) . . . . . . . . . . . . . . . . . 79 [3.4.2.7 Operating System for Adaptive Platform](#page-79-0) . . . . . . . 80

[3.5 Application Manifest](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [3.5.1 Tasks](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [3.5.1.1 Define Process](#page-80-1) . . . . . . . . . . . . . . . . . . . . . 81 [3.5.1.2 Define Startup Configuration](#page-80-2) . . . . . . . . . . . . . 81 [3.5.1.3 Define Execution Dependencies](#page-80-3) . . . . . . . . . . . 81 [3.5.2 Work Products](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

5 of 91

[3.5.2.1 Application Manifest](#page-81-1) . . . . . . . . . . . . . . . . . . 82 [3.5.2.2 Process](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [3.5.2.3 Mode-dependent Startup Configuration](#page-82-1) . . . . . . . 83

[3.6 Service Instance](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [3.6.1 Tasks](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [3.6.1.1 Configure Service Interface Deployment](#page-83-2) . . . . . . . 84 [3.6.1.2 Define and Configure Service Instance](#page-83-3) . . . . . . . . 84 [3.6.1.3 Define SOME/IP timing](#page-84-0) . . . . . . . . . . . . . . . . 85 [3.6.1.4 Map Service Instance to Port Prototype](#page-84-1) . . . . . . . 85 [3.6.1.5 Map Service Instance to Machine](#page-85-0) . . . . . . . . . . . 86 [3.6.2 Work Products](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [3.6.2.1 Service Interface Deployment Configuration](#page-85-2) . . . . . 86 [3.6.2.2 Service Instance Configuration](#page-86-0) . . . . . . . . . . . . 87 [3.6.2.3 Service Instance Manifest](#page-86-1) . . . . . . . . . . . . . . . 87

[3.7 Deployment](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [3.7.1 Work Products](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [3.7.1.1 SoftwareCluster](#page-87-3) . . . . . . . . . . . . . . . . . . . . . 88

[A Change History](#page-89-0) 90

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

6 of 91

[A.1 Change History for AP 17-10](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . 90 [A.1.1 Added Specification Items in AP 17-10](#page-89-2) . . . . . . . . . . . . 90 [A.1.2 Changed Specification Items in AP 17-10](#page-89-3) . . . . . . . . . . . 90 [A.1.3 Deleted Specification Items in AP 17-10](#page-89-4) . . . . . . . . . . . . 90 [A.2 Change History for AP 17-03](#page-89-5) . . . . . . . . . . . . . . . . . . . . . . . 90 [A.2.1 Added Specification Items in AP 17-03](#page-89-6) . . . . . . . . . . . . 90 [A.2.2 Changed Specification Items in AP 17-03](#page-90-0) . . . . . . . . . . . 91 [A.2.3 Deleted Specification Items in AP 17-03](#page-90-1) . . . . . . . . . . . . 91

**Bibliography**

<span id="page-6-0"></span>[1] Methodology

AUTOSAR\_TR\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-6"></span>[7] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-6-3"></span>[4] Software Process Engineering Meta-Model Specification

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-6-1"></span>[2] Requirements on Methodology AUTOSAR\_RS\_Methodology

<span id="page-6-4"></span>[5] Software Component Template

<span id="page-6-5"></span>[6] Specification of Manifest

7 of 91

<span id="page-6-2"></span>[3] Standardization Template

<span id="page-7-0"></span>**1 Introduction**

introduced new concepts.

synonym for ECU.

8 of 91

<span id="page-7-1"></span>**1.1 Objective and Scope**

steps, called the AUTOSAR methodology.

The corresponding requirements are defined in [\[2\]](#page-6-1).

differ from the concepts of the AUTOSAR Classic Platform.

<span id="page-7-2"></span>subject of a separate document (foundation document) later.

carried out. c*[\(RS\\_METH\\_00006,](#page-9-1) [RS\\_METH\\_00020,](#page-9-2) [RS\\_METH\\_00056\)](#page-9-3)*

AUTOSAR requires a common technical approach for at least the major development

The methodology for the AUTOSAR Classic Platform is given by [\[1\]](#page-6-0), whereas this

The present expansion was necessary, because the AUTOSAR Adaptive Platform has

In contrast to the AUTOSAR Classic Platform, instances of Adaptive Applications, for example, are executed within the context of processes, entities managed by the operating system. If permitted by the configuration of the operating system, processes may be added to or removed from the list of executables and may be started, executed or stopped, if available, at any time during the life cycle of a machine. As a consequence, the way of configuration (by the means of Manifests) or when and how software packages are deployed (e.g., by software updates over-the-air) clearly

Moreover, the term machine has been newly introduced with the AUTOSAR Adaptive Platform. A machine is quasi a virtualized ECU, an entity where software can be deployed to. In this spirit, one real ECU could run several machines, even though the methodology will not detail this. In the simplest case the term machine may only be a

Although the list is not complete, aforementioned aspects may serve as sufficient mo-

Despite all the differences, there are also many commonalities, such as the description of the system features, like topologies or hardware capabilities. This document, however, will rather focus on the specifics of the AUTOSAR Adaptive platform, in order to avoid duplications. The specification of the common aspects of both platforms may be

**[TR\_AMETH\_00100] Scope of the Methodology for the AUTOSAR Adaptive Platform** d The methodology for the AUTOSAR Adaptive Platform describes main aspects (use-cases, tasks, work products, ...) necessary to build an Adaptive AUTOSAR system and how they relate to each other. However, the methodology does neither provide a complete process description, nor does it stipulate a precise order of activities. Iterations of activities are possible, but it is not described how and when iterations shall be

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tivation to provide a separate methodology for the AUTOSAR Adaptive Platform.

document defines the methodology for the AUTOSAR Adaptive Platform.

This document will follow the policies of the AUTOSAR Classic Platform, i.e., the way

Thus, the outline of this document follows roughly its counterpart of the AUTOSAR

The rest of this section documents the policies utilized and the requirements traceability

Section [2](#page-12-0) describes the major use cases for the development of a system implementing an AUTOSAR Adaptive Platform. Note that the description of the life cycle of a

Section [3](#page-53-0) lists and describes all tasks and work products, which are used in the

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. ECU. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g.

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

The concepts of the methodology for the Adaptive Platform are identical with the concepts of the methodology for the Classic Platform. Hence, we will only mention the

**[TR\_AMETH\_00101] Definition of tasks, work products and use cases** d The methodology describes typical use cases by means of activitys, entities to aggregate tasks and their corresponding work products. Tasks are defined as reusable elements: input information (e.g., stored within particular work products) is processed in order to generate new work products. This document describes use cas-

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-8-4"></span>es in Section [2,](#page-12-0) tasks and work products in Section [3.](#page-53-0) c*[\(RS\\_METH\\_00018\)](#page-9-4)*

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[3\]](#page-6-2)).

<span id="page-8-3"></span>main principles here. Please refer to section 1.5 in [\[1\]](#page-6-0) for further details.

Software Package is not included in the AUTOSAR methodology.

how to model use-cases, how to structure the document and the way to specify.

<span id="page-8-0"></span>**1.2 Document Outline**

descriptions of the use cases in section [2.](#page-12-0)

<span id="page-8-1"></span>**1.3 Document Conventions**

<span id="page-8-2"></span>**1.4 Methodology Concepts**

Classic Platform:

map.

lowing.

ECUs.

9 of 91

> [\[TR\\_AMETH\\_00016\]](#page-36-4) [\[TR\\_AMETH\\_00100\]](#page-7-2)

> [\[TR\\_AMETH\\_00013\]](#page-31-4)

[\[TR\\_AMETH\\_00101\]](#page-8-3) [\[TR\\_AMETH\\_00102\]](#page-8-4) [\[TR\\_AMETH\\_00200\]](#page-12-5)

[\[TR\\_AMETH\\_00100\]](#page-7-2)

[\[TR\\_AMETH\\_00001\]](#page-15-0) [\[TR\\_AMETH\\_00002\]](#page-17-0) [\[TR\\_AMETH\\_00200\]](#page-12-5) [\[TR\\_AMETH\\_00201\]](#page-13-1) [\[TR\\_AMETH\\_00202\]](#page-14-0) [\[TR\\_AMETH\\_00205\]](#page-18-0)

[\[TR\\_AMETH\\_00019\]](#page-40-2) [\[TR\\_AMETH\\_00020\]](#page-35-2) [\[TR\\_AMETH\\_00034\]](#page-40-3) [\[TR\\_AMETH\\_00035\]](#page-35-3) [\[TR\\_AMETH\\_00204\]](#page-16-0)

[\[TR\\_AMETH\\_00013\]](#page-31-4) [\[TR\\_AMETH\\_00018\]](#page-36-5)

[\[TR\\_AMETH\\_00100\]](#page-7-2)

[\[TR\\_AMETH\\_00012\]](#page-31-5) [\[TR\\_AMETH\\_00013\]](#page-31-4) [\[TR\\_AMETH\\_00016\]](#page-36-4) [\[TR\\_AMETH\\_00018\]](#page-36-5)

[\[TR\\_AMETH\\_00014\]](#page-31-6) [\[TR\\_AMETH\\_00015\]](#page-31-7) [\[TR\\_AMETH\\_00016\]](#page-36-4) [\[TR\\_AMETH\\_00024\]](#page-43-3)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**[TR\_AMETH\_00102] Types and kinds of work products** d Work products are either artifacts and deliverables and can be of the kind AUTOSAR XML, source

The definitions and the figures are made according to the Software Process Engineering Meta-Model Specification (SPEM) [\[4\]](#page-6-3). The symbols are those used by the

The following table references the requirements specified in the corresponding require-

**Requirement Description Satisfied by**

how to build an AUTOSAR

independent of programming

different levels of abstractions

round-trip engineering

top-down and bottom-up

incorporate the usage of industry standard tools

shall not be bound to a particular

activities that reference tools

different views on the SW-C structure by OEMs and suppliers

— AUTOSAR CONFIDENTIAL —

<span id="page-9-1"></span>**[RS\_METH\_00006]** The methodology shall explain

<span id="page-9-8"></span>**[RS\_METH\_00015]** The methodology shall be

<span id="page-9-4"></span>**[RS\_METH\_00018]** The methodology shall be

<span id="page-9-2"></span>**[RS\_METH\_00020]** The methodology shall support

<span id="page-9-5"></span>**[RS\_METH\_00032]** The methodology shall support

<span id="page-9-6"></span>**[RS\_METH\_00041]** The methodology shall support

<span id="page-9-9"></span>**[RS\_METH\_00042]** The methodology shall

<span id="page-9-3"></span>**[RS\_METH\_00056]** The AUTOSAR methodology

<span id="page-9-7"></span>**[RS\_METH\_00066]** The methodology shall allow

<span id="page-9-10"></span>**[RS\_METH\_00077]** The methodology shall support

approaches

life-cycle model

system

languages

modular

code, object code, executable, text or custom. c*[\(RS\\_METH\\_00018\)](#page-9-4)*

Enterprise Architect modeling tool.

ments document [\[2\]](#page-6-1).

10 of 91

<span id="page-9-0"></span>**1.5 Requirements Traceability**

> [\[TR\\_AMETH\\_00029\]](#page-46-1) [\[TR\\_AMETH\\_00033\]](#page-46-2) [\[TR\\_AMETH\\_00203\]](#page-14-1)

> [\[TR\\_AMETH\\_00203\]](#page-14-1)

[\[TR\\_AMETH\\_00027\]](#page-46-3) [\[TR\\_AMETH\\_00028\]](#page-46-4)

[\[TR\\_AMETH\\_00001\]](#page-15-0) [\[TR\\_AMETH\\_00007\]](#page-23-4) [\[TR\\_AMETH\\_00008\]](#page-23-5) [\[TR\\_AMETH\\_00009\]](#page-23-6)

[\[TR\\_AMETH\\_00002\]](#page-17-0) [\[TR\\_AMETH\\_00010\]](#page-31-8) [\[TR\\_AMETH\\_00011\]](#page-31-9) [\[TR\\_AMETH\\_00012\]](#page-31-5) [\[TR\\_AMETH\\_00013\]](#page-31-4) [\[TR\\_AMETH\\_00014\]](#page-31-6) [\[TR\\_AMETH\\_00015\]](#page-31-7) [\[TR\\_AMETH\\_00018\]](#page-36-5) [\[TR\\_AMETH\\_00205\]](#page-18-0) [\[TR\\_AMETH\\_00207\]](#page-15-1) [\[TR\\_AMETH\\_00208\]](#page-26-0) [\[TR\\_AMETH\\_00209\]](#page-28-1) [\[TR\\_AMETH\\_00210\]](#page-28-2)

[\[TR\\_AMETH\\_00003\]](#page-19-0) [\[TR\\_AMETH\\_00004\]](#page-19-1) [\[TR\\_AMETH\\_00005\]](#page-19-2) [\[TR\\_AMETH\\_00021\]](#page-41-1) [\[TR\\_AMETH\\_00022\]](#page-41-2) [\[TR\\_AMETH\\_00023\]](#page-41-3) [\[TR\\_AMETH\\_00024\]](#page-43-3) [\[TR\\_AMETH\\_00025\]](#page-43-4) [\[TR\\_AMETH\\_00026\]](#page-44-1) [\[TR\\_AMETH\\_00027\]](#page-46-3) [\[TR\\_AMETH\\_00028\]](#page-46-4) [\[TR\\_AMETH\\_00029\]](#page-46-1) [\[TR\\_AMETH\\_00033\]](#page-46-2)

[\[TR\\_AMETH\\_00003\]](#page-19-0) [\[TR\\_AMETH\\_00021\]](#page-41-1) [\[TR\\_AMETH\\_00022\]](#page-41-2) [\[TR\\_AMETH\\_00023\]](#page-41-3) [\[TR\\_AMETH\\_00031\]](#page-49-4)

[\[TR\\_AMETH\\_00006\]](#page-19-3) [\[TR\\_AMETH\\_00031\]](#page-49-4) [\[TR\\_AMETH\\_00032\]](#page-51-3) [\[TR\\_AMETH\\_00206\]](#page-50-4)

[\[TR\\_AMETH\\_00005\]](#page-19-2) [\[TR\\_AMETH\\_00027\]](#page-46-3) [\[TR\\_AMETH\\_00028\]](#page-46-4) [\[TR\\_AMETH\\_00029\]](#page-46-1) [\[TR\\_AMETH\\_00033\]](#page-46-2)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-10-0"></span>**[RS\_METH\_00078]** The methodology shall explain

<span id="page-10-1"></span>**[RS\_METH\_00079]** The methodology shall explain

<span id="page-10-8"></span>**[RS\_METH\_00084]** The AUTOSAR methodology

<span id="page-10-2"></span>**[RS\_METH\_00201]** The methodology shall explain

<span id="page-10-3"></span>**[RS\_METH\_00202]** The methodology shall explain

<span id="page-10-5"></span>**[RS\_METH\_00203]** The methodology shall explain

<span id="page-10-4"></span>**[RS\_METH\_00204]** The methodology shall describe

<span id="page-10-7"></span>**[RS\_METH\_00205]** The methodology shall describe

<span id="page-10-6"></span>**[RS\_METH\_00206]** The methodology shall explain

11 of 91

supplier

system

Application

the typical usage of different views on the system of the OEM

the typical usage of different views on the system of the

shall relate templates to a distributed development process

how to design the services of a

how to develop an Adaptive

the high-level usage of the Manifest Specification

how to configure a machine for

how to deploy software on the

how to configure the instances

— AUTOSAR CONFIDENTIAL —

of services of a system

the Adaptive Platform

Adaptive Platform

> [\[TR\\_AMETH\\_00017\]](#page-36-6) [\[TR\\_AMETH\\_00019\]](#page-40-2) [\[TR\\_AMETH\\_00020\]](#page-35-2) [\[TR\\_AMETH\\_00034\]](#page-40-3) [\[TR\\_AMETH\\_00035\]](#page-35-3)

<span id="page-11-0"></span>**[RS\_METH\_00207]** The methodology shall explain

12 of 91

Platform

how to develop Platform Software for the Adaptive

— AUTOSAR CONFIDENTIAL —

<span id="page-12-0"></span>**2 Use Cases for the Adaptive Platform**

AUTOSAR Adaptive Platform.

<span id="page-12-1"></span>**2.1 Overall View**

<span id="page-12-2"></span>**2.1.1 Purpose**

<span id="page-12-3"></span>**2.1.2 Description**

particular aspects.

• Analysis

• System

13 of 91

*concerns* and *abstraction*.

<span id="page-12-4"></span>**2.1.2.1 Domains of Development**

This section describes the main use cases for building a system based on the

Each section consists of subsections for the overall purpose of the use case, the de-

This section provides an overview of the design and development steps to build a system based on the AUTOSAR Adaptive Platform. The main activities of the overall development are depicted in Figure [2.6.](#page-20-1) An overview of the workflow including relevant work products is given in Figure [2.7.](#page-22-0) A brief description of these main steps is given below in Section [2.1.2.](#page-12-3) For a detailed description please refer to the relevant sections.

It is good practice to decompose the development of complex systems into different work phases, for example analysis, design, implementation and the like. Each work phase will thereby linked to a different level of abstraction. Moreover, each stakeholder of this development will need a distinct view on the system in order to emphasize on its

Thus, all this needs somehow be represented by the methodology, too. In this respect, the methodology of the AUTOSAR Classic Platform is structured into so-called domains of development [\[1\]](#page-6-0), which is in some way a mix of the concepts *separation of*

<span id="page-12-5"></span>**[TR\_AMETH\_00200] Domains of development utilized for the methodology of the AUTOSAR Adaptive Platform** d The methodology of the Adaptive Platform shall be

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The methodology of the AUTOSAR Adaptive Platform will follow this approach.

structured by the following domains of development:

• Architecture and Design

• Software Development

scription in terms of specifications, and the modeled workflow according to [\[4\]](#page-6-3).

• Integration and Deployment

Analysis tasks are often necessary for the purpose of preparing later decisions. One line of inquiry may be to identify and investigate timing critical event chains between sensors and actuators of a vehicle function in order to comply with the required timing

Although the present version does not, later versions of this document will specify

<span id="page-13-2"></span>**Figure 2.1: From the Function Architecture to a Common Software Architecture**

<span id="page-13-1"></span>**[TR\_AMETH\_00201] Develop a Function Architecture** d An engineer, e.g., an E/E architect, may evaluate features and requirements necessary for a specific E/E vehicle project in order to form an appropriate Function Architecture during the activity

The Function Architecture is composed of a number of function networks. A function network consists of a set of function blocks with their interfaces and corresponding interconnections. One functionality is encapsulated within one function block. Therefore, a particular function network represents all functionality that is needed to execute a particular feature (vehicle function). Note, that function blocks may be realized

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

c*[\(RS\\_METH\\_00018,](#page-9-4) [RS\\_METH\\_00032\)](#page-9-5)*

<span id="page-13-0"></span>**2.1.2.2 Fundamental Activities**

corresponding use-cases/activities.

**2.1.2.2.2 Architecture and Design**

Develop a Function Architecture.

in software or hardware or as a mix of both.

14 of 91

**2.1.2.2.1 Analysis**

behavior.

The result of this activity, i.e., the Function Architecture can be specified by

<span id="page-14-0"></span>**[TR\_AMETH\_00202] Develop a Common Software Architecture** d Another engineer, e.g., a software architect, could take the Function Architecture as one input to deduce a corresponding Common Software Architecture while executing

The Common Software Architecture provides a dedicated view of all software entities and their communication relation within the E/E vehicle system. In this light, the Common Software Architecture comprises both types, AUTOSAR software components of the Classic Platform as well as those entities that form later an Adaptive Application Software deployed to an Adaptive Platform-based machine. It is important to stress this, because not only software components of the same platform type communicate among each other. There is also a service oriented communication possible between software components or entities that belong to different platform

The communication entry and exit points of components are ports typed by a particular interface definition. In case of the Adaptive Platform, interfaces are expressed as Service Interfaces. In this respect, typed ports are means to instantiate specific

Figure [2.1](#page-13-2) shows that a functionality may be implemented by one or more software components, by software components which are finally be mapped either to a machine running an AUTOSAR Adaptive Platform (gray boxes, named AApl for Adaptive Appli-

The term *component* may also include the term *compositions of components*. An Adaptive Application Software may also be subdivided into more fine-

The result of this activity, i.e., the Common Software Architecture can be speci-

<span id="page-14-2"></span>**Figure 2.2: Views of subsystems enable to emphasize on relevant aspects**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

means of the Abstract System Description.

an activity Develop a Common Software Architecture.

This activity is optional. c*[\(RS\\_METH\\_00032\)](#page-9-5)*

types.

<span id="page-14-1"></span>15 of 91

interface definitions.

granular components.

cation) or to a Classic Platform ECU.

fied by means of the System Description.

This activity is optional. c*[\(RS\\_METH\\_00032\)](#page-9-5)*

> Design signal oriented communication between Classic and Adaptive Platform

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Design communication between Classic and Adaptive Platform

**[TR\_AMETH\_00203] Provide views of subsystems** d A subsystem is a reduced part

Figure [2.2](#page-14-2) shows two possible views on subsystems deduced from the Common Software Architecture. It is absolutely feasible, for example, to generate a pure VFB

Latter could contain all those software entities which communicate at least to one other Adaptive Application Software. It may be usable to develop the interfaces for communication between software components/entities which belong to different platforms,

<span id="page-15-0"></span>**[TR\_AMETH\_00001] Develop Service Interfaces** d During this activity, services for service-oriented communication are specified, i.e., particular events, methods and fields per interface. It may be done independently of any assignation to specific software components or any instantiation. In this respect it may be seen as a preparation

This use case is elaborated in section [2.2.1.](#page-23-1) c*[\(RS\\_METH\\_00201,](#page-10-2) [RS\\_METH\\_00032\)](#page-9-5)*

<span id="page-15-1"></span>**[TR\_AMETH\_00207] Design communication between Classic Platform ECUs and Adaptive Platform machines** d Adaptive Applications communicate in a service oriented manner. However, a typical vehicle will also be equipped with ECUs developed for the Classical Platform. Thus, it is very likely that ECUs of

In case that the Classic Platform ECU implements SOME/IP they can communicate in service oriented way. However, in order to describe this kind of communication a mapping between the elements of the ServiceInterface and the corresponding elements of the respective PortInterface of the Classic Platform needs to be

If the counterpart on a Classic Platform ECU, however, communicates only in a signal-based way, a Signal-to-Servicetranslation is needed. This use case is

«nesting» «nesting»

**Figure 2.3: Design Communication between Classic Platform and Adaptive Platform**

— AUTOSAR CONFIDENTIAL —

of the overall technical system and emphasizes on relevant aspects of it.

AUTOSAR Adaptive Platform or AUTOSAR Classic Platform.

step towards the development of Adaptive Application Software entities.

view or a view on a mixed Adaptive/Classic Platform subsystem.

This activity is optional. c*[\(RS\\_METH\\_00078,](#page-10-0) [RS\\_METH\\_00079\)](#page-10-1)*

different types need to communicate.

Design service oriented communication between Classic and Adaptive Platform

16 of 91

specified. This use case is elaborated in section [2.2.2.1.](#page-25-1)

elaborated in section [2.2.2.2.](#page-28-0) c*[\(RS\\_METH\\_00202\)](#page-10-3)*

*Activity* **Design communication between Classic and Adaptive Platform** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Higher level activity that encloses all activities which are necessary to

*Brief Description* Design communication between CP and AP

*Relation Type Related Element Mul. Note*

[Platform](#page-27-0)

[Platform](#page-29-0)

Aggregates [Design service ori-](#page-27-0)

Aggregates [Design signal ori-](#page-29-0)

**2.1.2.2.3 System**

<span id="page-16-0"></span>also valid here (see Figure [2.4\)](#page-17-1).

of machines to ECUs.

c*[\(RS\\_METH\\_00041\)](#page-9-6)*

17 of 91

**[TR\_AMETH\_00204] Develop the System** d

Adaptive Platform.

[ented communica](#page-27-0)[tion between Clas](#page-27-0)[sic and Adaptive](#page-27-0)

[ented communica](#page-29-0)[tion between Clas](#page-29-0)[sic and Adaptive](#page-29-0)

Platform::Architecture and Design::Communication

<span id="page-16-1"></span>1

1

**Table 2.1: Design communication between Classic and Adaptive Platform**

Like for the CP methodology [\[1\]](#page-6-0), this development domain will cover activities which refine the Common Software Architecture into a system defined by specific ECUs or machines. In this respect, the main activities/issues specified there will in principle

The subsequent specifications of the Classic Platform methodology shall also be ap-

• *Development of the System (TR\_METH\_01046)* and *(Develop) the overall system (TR\_METH\_01048)*, which talk about the refinement of the VFB by the definition of a topology of ECUs and networks and the deployment of software components onto ECUs, with the extensions necessary for the Common Software Architecture and the additions to specify machines and the corresponding mapping

• *Two phase development approach (TR\_METH\_01047)* and *Interaction between organizations (TR\_METH\_01049)*, which structures the collaboration between d-

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

plicable for the Adaptive Platform (by following their general meanings):

ifferent parties, like between OEMs and their suppliers.

design communication between a Classic Platform (ECU) and a

<span id="page-17-1"></span>**Figure 2.4: System development: ECUs, machines, communication networks, mapping**

<span id="page-17-0"></span>**[TR\_AMETH\_00002] Develop the software for AdaptiveAutosarApplications** d Once the service interfaces have been defined, software for AdaptiveAutosarApplications of category application-level and platform-level can be developed. The development may include several sub-activities like analysis, design, implementation

The most important artifacts of this activity are either source-code or object-code files, depending on whether or not the developer knows the [Build Chain Configura-](#page-69-2)

Sections [2.3.1](#page-31-1) and [2.3.2](#page-34-0) will refine the necessary activities associated with the development of application-level and platform-level software. c*[\(RS\\_METH\\_00202,](#page-10-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[tion](#page-69-2) beforehand. The artifacts are handed over to an integrator.

**of software entities to ECUs or machines**

**2.1.2.2.4 Software Development**

or test.

18 of 91

*[RS\\_METH\\_00032\)](#page-9-5)*

<span id="page-18-1"></span>Develop Platform-level Application Software

Applications with category application-level as well as platform-level.

Develop Adaptive Software

«nesting» «nesting»

**Figure 2.5: Develop Adaptive Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

1

1

**Table 2.2: Develop Adaptive Software**

The term *Integration of software* (on the Adaptive Platform) refers to all activities that are necessary to make designated software run on a specific machine, determined by its hardware, connected networks, its operating system and (some) Functional Clusters , in order to satisfy all requirements. To start the integration, at least the operating system (kernel and some basic operating system functionality) needs to be

<span id="page-18-0"></span>**[TR\_AMETH\_00205] Integrate Software to form AdaptiveAutosarApplications** d An integrator will either take source-code or object-code files delivered by the software development and will bind them together in order to form the actual executables of an AdaptiveAutosarApplication for a specific machine and notably

Note, that an AdaptiveAutosarApplication may consist of several executables.

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* This higher level activity encloses the development of Adaptive

Develop Adaptive Application Software

*Activity* **Develop Adaptive Software**

*Brief Description* Develop Adaptive Software

Aggregates [Develop Adap-](#page-32-1)

Aggregates [Develop Platform-](#page-35-4)

**2.1.2.2.5 Integration and Deployment**

ported for the dedicated machine.

its application binary interface (ABI).

19 of 91

*Relation Type Related Element Mul. Note*

[Software](#page-32-1)

[Software](#page-35-4)

[tive Application](#page-32-1)

[level Application](#page-35-4)

This activity does not include instantiation, i.e., the binding of actual executables of an AdaptiveAutosarApplication to the context of processes (at least one per

Thus, the output of this activity are one or more executables of an AdaptiveAu-

Section [2.4.1](#page-36-1) will refine the necessary activities associated with the integration of soft-

**[TR\_AMETH\_00003] Configuration of the machine** d Independent of the definition of the service interfaces and the development of the software, the machine can be defined and configured. The machine's network connections will be configured and a specific designated IP multicast address and port number is given for service discovery message exchange. The available hardware resources for the machine will be described. In addition, the OS will be configured. All these configuration aspects are contained in the [Machine Manifest](#page-78-1). For details see Section [2.4.2.](#page-40-0) c*[\(RS\\_METH\\_00204,](#page-10-4)*

**[TR\_AMETH\_00004] Creation of the [Application Manifest](#page-81-2)** d Executables of an AdaptiveAutosarApplication are instantiated by means of the [Application](#page-81-2) [Manifest](#page-81-2). Instantiation here means to bind the executables to the context of specific processes of the operating system. Each process may start with a different start-up configuration depending on a machine mode. Further on, the [Application Mani-](#page-81-2)

The creation of the [Application Manifest](#page-81-2) is detailed in Section [2.4.3.](#page-43-0) c

**[TR\_AMETH\_00005] Configuration of the service instances** d During this activity, the service instances are configured, notably the binding of the service interfaces to a chosen transport layer, whether a specific service instance is either provided or required and the mapping to a dedicated machine. The configurations of the service

<span id="page-19-3"></span>**[TR\_AMETH\_00006] Deployment of the application software** d Application software is deployed by means of [SoftwareCluster](#page-87-0)s.The deployed application software obviously need to be aligned, i.e., integrated, for the particular machines in the field.

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The details are given in Section [2.4.4](#page-45-0) c*[\(RS\\_METH\\_00206,](#page-10-6) [RS\\_METH\\_00203\)](#page-10-5)*

tosarApplication, which may be input for the instantiation.

<span id="page-19-0"></span>ware. c*[\(RS\\_METH\\_00202,](#page-10-3) [RS\\_METH\\_00032\)](#page-9-5)*

[fest](#page-81-2) may also define dependencies of processes.

instance are manifested in the [Service Instance Manifest](#page-87-4).

For details see Section [2.4.6](#page-50-0) and [2.4.7.](#page-51-0) c*[\(RS\\_METH\\_00205\)](#page-10-7)*

executable).

<span id="page-19-1"></span>*[RS\\_METH\\_00203\)](#page-10-5)*

<span id="page-19-2"></span>*[\(RS\\_METH\\_00203\)](#page-10-5)*

20 of 91

Deploy SoftwareCluster

Create SoftwareCluster

Set Up Machine

Define and Configure Service

Instances

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

«nesting»

«nesting»

Create Application Manifest

«nesting»

«nesting»

Adaptive Methodology Overview

Define and configure machine

**Figure 2.6: Adaptive Methodology Overview: Overall Structure**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Adaptive Methodology Overview

1

1

1

1

1

1

1

1

— AUTOSAR CONFIDENTIAL —

*Brief Description* High-level view of the adaptive AUTOSAR methodology

*Description* This Process Pattern contains the typical activities to develop an Adaptive AUTOSAR system.

«nesting»

<span id="page-20-0"></span>**2.1.2.3 Workflow**

Develop a Service Interface

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Description

Develop Adaptive Software

Design communication between Classic and Adaptive Platform

Integrate Software

<span id="page-20-1"></span>Select OS Distribution

*Process Pattern* **Adaptive Methodology Overview**

*Relation Type Related Element Mul. Note*

[Manifest](#page-44-2)

[Cluster](#page-51-4)

[stances](#page-47-1)

[Cluster](#page-52-1)

[Software](#page-18-1)

[Software](#page-35-4)

[ure machine](#page-42-0)

[figure Service In-](#page-47-1)

[nication between](#page-16-1) [Classic and Adap](#page-16-1)[tive Platform](#page-16-1)

[level Application](#page-35-4)

Aggregates [Create Application](#page-44-2)

Aggregates [Create Software](#page-51-4)

Aggregates [Define and Con-](#page-47-1)

Aggregates [Define and config-](#page-42-0)

Aggregates [Deploy Software](#page-52-1)

Aggregates [Design commu-](#page-16-1)

Aggregates [Develop Adaptive](#page-18-1)

Aggregates [Develop Platform-](#page-35-4)

21 of 91

*Relation Type Related Element Mul. Note*

[tion](#page-24-1)

[tion](#page-41-4)

Aggregates [Integrate Software](#page-37-1) 1 Aggregates [Select OS Distribu-](#page-41-4)

Aggregates [Set Up Machine](#page-49-5) 1

22 of 91

[Interface Descrip-](#page-24-1)

1

1

**Table 2.3: Adaptive Methodology Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Aggregates [Develop a Service](#page-24-1)

Machine Manifest

1

 «output» 1

1

1

«input»

Define and configure machine

Define and Configure Service Instances

0..\*

«input»

«input»

SoftwareCluster

Service Instance Manifest

 «output» 1..\*

0..\* «input»

Set Up Machine

«input»

«output»

1

23 of 91

Operating System for Adaptive Platform

1 «input»

Select OS Distribution

> «output» 1

> > 1

«input»

Configured Adaptive ECU Application Manifest

 «output» 1

> 1 «input»

<span id="page-22-0"></span>**Figure 2.7: Adaptive Methodology Overview: Workflow**

— AUTOSAR CONFIDENTIAL —

Create Application Manifest

 «output» 1..\*

> 0..\* «input»

Develop a Service Interface Description

 «output» 1..\*

0..\*

«input»

1

0..1

Autosar AP Standard Package

0..1 «input»

> Service Interface Description

1..\* «input»

«input»

Develop Adaptive Application Software

> «output» 1..\*

«input»

Executable Application

 «output» 1

1

«input»

0..\*

«input»

Integrate Software

0..\* «input» Software Component Object Code

0..\*

«input»

Develop Platform-level Application Software

> «output» 1..\*

Platform Object Code

Deploy SoftwareCluster

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Create SoftwareCluster

<span id="page-23-0"></span>**2.2 Architecture and Design**

<span id="page-23-2"></span>**2.2.1.1 Purpose**

<span id="page-23-3"></span>**2.2.1.2 Description**

<span id="page-23-6"></span>*[\(RS\\_METH\\_00201\)](#page-10-2)*

24 of 91

<span id="page-23-1"></span>**2.2.1 Develop a Service Interface Description**

Figure [2.8.](#page-24-2) The workflow is depicted in Figure [2.9.](#page-25-2)

tors, strings and maps can be defined. c*[\(RS\\_METH\\_00201\)](#page-10-2)*

<span id="page-23-5"></span>tensions for the Adaptive Platform, see [\[5\]](#page-6-4) and [\[6\]](#page-6-5).

based communication. c*[\(RS\\_METH\\_00201\)](#page-10-2)*

This use case gives an outline of the definition of the services in a system, independent of any instantiation. All relevant tasks and deliverables for this use case are given in

<span id="page-23-4"></span>**[TR\_AMETH\_00007] Definition of data types for the Adaptive Platform** d Data types for the Adaptive Platform can be defined based on standardized data types from AUTOSAR. As on the Classic Platform, data types are defined on different levels of abstractions: application data types, implementation data types and base types. Most concepts and data types can be taken over from the Classic Platform. However, in order to cope with the C++ programming language, for the Adaptive Platform also vec-

For more information on data types as specified for the Classic Platform and the ex-

**[TR\_AMETH\_00008] Definition of service interfaces for the Adaptive Platform** d All service interfaces, which are used in a system, need to be defined. Service interfaces aggregate elements as events, methods and fields. They are the basis for the header file generation. Therefore, it is also possible to define namespaces within a service interface, which has a direct influence on the generated code. c

**[TR\_AMETH\_00009] Aggregating service interfaces for reducing the bus load** d Optionally, service interfaces can be aggregated to more coarse-grained service interfaces by defining a service interface mapping or a service interface element mapping respectively. This results in an update of the [Service Interface Description](#page-56-0). The newly defined coarse-grained service interfaces are then used for the network-

— AUTOSAR CONFIDENTIAL —

Service Interface Description

Service Interface Mapping

Develop a Service Interface Description

«nesting»

<span id="page-24-2"></span>Define Service Interfaces

**Figure 2.8: Develop a Service Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Service Interface Definition

*Description* This activity describes the definition of the service interfaces,

the network-based communication.

1

1

1

**Table 2.4: Develop a Service Interface Description**

— AUTOSAR CONFIDENTIAL —

<span id="page-24-1"></span>Aggregate Service Interfaces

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

[dard Package](#page-55-2)

[Description](#page-56-0)

[Mapping](#page-57-5)

[Interfaces](#page-54-3)

[terfaces](#page-54-4)

[form](#page-53-5)

[s for Adaptive Plat-](#page-53-5)

Consumes [Autosar AP Stan-](#page-55-2)

Produces [Service Interface](#page-56-0)

Produces [Service Interface](#page-57-5)

Aggregates [Aggregate Service](#page-54-3)

Aggregates [Define Service In-](#page-54-4)

Aggregates [Provide Data Type-](#page-53-5)

25 of 91

*Brief Description* Define all service interfaces used in the system

«input»

Platform

Autosar AP Standard Package

0..1

<span id="page-24-0"></span>**2.2.1.3 Workflow**

Autosar AP Standard Package

> Provide Data Types for Adaptive Platform

AP Data Types

«output» 0..\*

0..\* «input»

«output»

«output»

<span id="page-25-2"></span>**Figure 2.9: Workflow for defining Service Interfaces**

<span id="page-25-0"></span>**2.2.2 Design communication between Classic Platform and Adaptive**

<span id="page-25-1"></span>**2.2.2.1 Design service oriented communication between Classic Platform**

This use case covers the activities necessary to design service oriented communication between applications of a Classic Platform ECU and those of an Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The respective deliverables, activities and tasks are depicted in Figure [2.10.](#page-26-1)

0..\*

1..\*

Define Service Interfaces

1..\* «input»

 «output» 1..\*

0..1 «input»

Aggregate Service Interfaces

**Platform**

**2.2.2.1.1 Purpose**

26 of 91

**and Adaptive Platform**

Platform machine via SOME/IP.

Service Interface Description

Service Interface Mapping

> Service Interface Mapping for Service Oriented Communication

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-26-0"></span>**[TR\_AMETH\_00208] Map a single ServiceInterface to PortInterface elements** d The main objective of this activity is to map a single ServiceInterface to PortInterface

• to map method(s), i.e., to map a ClientServerOperation located in a ClientServer-

• to map event(s), i.e., to map a VariableDataPrototype located in a Sender-

• to map field(s), i.e., to map operations located in ClientServerOperations to getter and setter methods of a ServiceInterface and to map a VariableDataPrototype of

• to map "Fire and Forget", i.e., to map a "Fireand Forget" method located in a ServiceInterface to a VariableDataPrototype in a SenderReceiverInterface or to

> Design service oriented communication between Classic and Adaptive Platform

> > «nesting»

**Figure 2.10: Design service oriented communication**

— AUTOSAR CONFIDENTIAL —

0..\*

0..\*

«nesting»

0..\*

1

<span id="page-26-1"></span>Map Method Map Event Map Field Map Fire and Forget

«nesting»

«output» 1..\*

«nesting»

a SenderReceiverInterface to the field notifier of the ServiceInterface.

Interface to a method located in a ServiceInterface.

a trigger of a TrigerInterface.

Service Interface Description

Client Server Interface Description

«input»

«input»

«input»

«input»

Trigger Interface Description

Sender Receiver Interface

Description

27 of 91

ReceiverInterface to an event located in a ServiceInterface.

**2.2.2.1.2 Description**

elements, in detail:

c*[\(RS\\_METH\\_00202\)](#page-10-3)*

**2.2.2.1.3 Workflow**

*Activity* **Design service oriented communication between Classic and**

*Brief Description* Design service oriented communication between CPand AP

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* The background of this activity is the request to enable service oriented

Platform::Architecture and Design::Communication

different types of Classic Platform PortInterfaces like SenderReceiverInterfaces, ClientServiceInterfaces or

communication between applications of a Classic Platform (CP) ECU and those of an Adaptive Platform (AP) machine via SOME/IP.

In order to describe the communication over SOME/IP between the CP ECU and a AP machine, this activity describes the mapping of the elements of the PortInterfaces of the Classical Platform to the elements of a single ServiceInterface of the Apdaptive Platform.

The mapping description serves currently only for documentation.

1 The descriptions of Client Server

ServiceInterface or to map a

1 The descriptions of Sender Receiver Interfaces of CP are used to map a VariableDataPrototype to an Event in a

ServiceInterface or to map a

1 Description of the Service Interface which communicates to CP in a service-oriented manner

1..\* An InterfaceMapping results from the design of service-oriented

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 The descriptions of Trigger Interfaces are used to map a Fire&Forget Method that is located in ServiceInterface to a Trigger

communication between CP and AP

ServiceInterface to a VariableDataPrototype in a SenderReceiverInterface

in a TriggerInterface

ServiceInterface

Interfaces of CP are used to map a ClientServerOperation to a method in a

ClientServerOperation (representing getter or setter methods) to a field in a

VariableDataPrototype to the notifier of a Field of a ServiceInterface or to map a Fire&Forget Method that is located in a

Unfortunately, the AUTOSAR Classic Platform does not support ServiceInterfaces. Thus, a SOME/IP service may be composed of

<span id="page-27-0"></span>**Adaptive Platform**

TriggerInterfaces.

[face Description](#page-60-4)

[Interface Descrip-](#page-60-5)

*Relation Type Related Element Mul. Note*

[tion](#page-60-5)

[Description](#page-56-0)

[Description](#page-61-2)

[face Mapping for](#page-61-3) [Service Oriented](#page-61-3) [Communication](#page-61-3)

— AUTOSAR CONFIDENTIAL —

Consumes [Client Server Inter-](#page-60-4)

Consumes [Sender Receiver](#page-60-5)

Consumes [Service Interface](#page-56-0)

Consumes [Trigger Interface](#page-61-2)

Produces [Service Inter-](#page-61-3)

28 of 91

Aggregates [Map Event](#page-58-3) 1 Aggregates [Map Field](#page-58-4) 1

*Relation Type Related Element Mul. Note*

1

**Table 2.5: Design service oriented communication between Classic and Adaptive Plat-**

<span id="page-28-0"></span>**2.2.2.2 Design signal oriented communication between Classic Platform**

This use case comprises activities to specify a signal oriented communication between Classic Platform and Adaptive Platform applications, if there is no service

The associated elements, i.e, deliverables, activities and tasks and their relations are

<span id="page-28-1"></span>**[TR\_AMETH\_00209] Define a signal-based ServiceInterface** d As a prerequisite for the mapping of ServiceInterface elements to ISignalTriggerings, the definition of a SignalBasedServiceInterface is needed. It specifies the configuration settings for a ServiceInterface from which the content will be transmitted in the signal-based way over a communication medium and therefore provides the ability to bind a ServiceInterface to

Details are provided by the specifications TPS\_MANI\_03120, TPS\_MANI\_03121, TPS\_MANI\_03122 and TPS\_MANI\_03123 of the ManifestSpecification [\[6\]](#page-6-5). c

**[TR\_AMETH\_00210] Map signals to services** d In a second step, the mapping of ServiceInstance elements of a specific AdaptivePlatformServiceInstance defined in the

• to map SignalBasedMethod to ISignalTriggerings, according to TP-

• to map SignalBasedEvent to ISignalTriggerings, according to TPS\_MANI\_03124

• to map SignalBasedField to ISignalTriggerings, according to TPS\_MANI\_03126

• to map a ServiceInstance to a PortPrototype, according to TPS\_MANI\_03000 of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

— AUTOSAR CONFIDENTIAL —

a signal-based communication protocol like CAN or FlexRay.

context of a process to ISignalTriggerings is described, in detail:

S\_MANI\_03125 of the ManifestSpecification [\[6\]](#page-6-5)

of the ManifestSpecification [\[6\]](#page-6-5)

of the ManifestSpecification [\[6\]](#page-6-5)

the ManifestSpecification [\[6\]](#page-6-5)

[get](#page-58-5)

Aggregates [Map Fire and For-](#page-58-5)

**form**

**2.2.2.2.1 Purpose**

depicted in Figure [2.11.](#page-29-1)

**2.2.2.2.2 Description**

<span id="page-28-2"></span>*[\(RS\\_METH\\_00202\)](#page-10-3)*

29 of 91

oriented communication possible.

Aggregates [Map Method](#page-57-6) 1

**and Adaptive Platform**

Signal to Service Mapping

Map ServiceInstance to PortPrototype

Map Signals to Services

1..\*

Map SignalBasedMethod to ISignalTriggerings

c*[\(RS\\_METH\\_00202\)](#page-10-3)*

**2.2.2.2.3 Workflow**

Service Interface Description

Define a signal-based ServiceInterface (SignalBasedServiceInterface)

System Description

Design signal oriented communication between Classic and Adaptive Platform

> <span id="page-29-0"></span>Map SignalBasedField to ISignalTriggerings

**Figure 2.11: Design signal oriented communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Usually, Adaptive Applications communicate between each other in a

configuration of the translation application.

— AUTOSAR CONFIDENTIAL —

a service oriented way via SOME/IP.

Platform::Architecture and Design::Communication

service oriented manner. There is even an option that applications deployed to an Adaptive Platform and Classic Platform communicate in

If the counterpart on a Classic Platform ECU, however, communicates only in a signal-based way, a Signal-to-Service translation is needed.

This activity encompasses the description of the mapping of signals to elements of a particular ServiceInterface. It will be the base for the

> 1 Description of the Service Interface which communicates to CP in a

1 The System Description based on the System Template on the AUTOSAR classic platform is used; it contains a communication matrix description with

1..\* A signal-to-service mapping results from the design of signal-oriented

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

communication between CP and AP

signal-oriented manner

Pdus and ISignals

*Activity* **Design signal oriented communication between Classic and**

*Brief Description* Design signal oriented communication between CP and AP

«nesting»

 «nesting» «nesting» «nesting» «nesting»

«output»

<span id="page-29-1"></span>Map SignalBasedEvent to ISignalTriggerings

**Adaptive Platform**

*Relation Type Related Element Mul. Note*

[tion](#page-62-0)

[Mapping](#page-63-2)

[Description](#page-56-0)

Consumes [Service Interface](#page-56-0)

Consumes [System Descrip-](#page-62-0)

Produces [Signal to Service](#page-63-2)

30 of 91

«input» 1

«input»

«nesting»

1

*Relation Type Related Element Mul. Note*

[Services](#page-30-1)

[based Service](#page-30-0) [Interface \(Signal](#page-30-0) [BasedService](#page-30-0) [Interface\)](#page-30-0)

1

<span id="page-30-1"></span>1

**Table 2.6: Design signal oriented communication between Classic and Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Describe the mapping of ServiceInstance elements of a specific

SignalBasedServiceInterface.

[stance to Port](#page-59-3)

[Event to ISignal](#page-59-4)

[Field to ISignal](#page-59-5)

[Method to ISignal](#page-59-6)

Platform::Architecture and Design::Communication

1

1

1

<span id="page-30-0"></span>1

**Table 2.7: Map Signals to Services**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Express that a ServiceInterface will be transmitted via a signal-based communication protocol like CAN or FlexRay.

**Table 2.8: Define a signal-based ServiceInterface (SignalBasedServiceInterface)**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform::Architecture and Design::Communication

**(SignalBasedServiceInterface)**

ISignalTriggerings. The prerequisite is the definition of the

AdaptivePlatformServiceInstance defined in the context of a process to

Aggregates [Define a signal-](#page-30-0)

Aggregates [Map Signals to](#page-30-1)

*Activity* **Map Signals to Services**

*Brief Description* Map Signals to Services

Aggregates [Map ServiceIn-](#page-59-3)

Aggregates [Map SignalBased](#page-59-4)

Aggregates [Map SignalBased](#page-59-5)

Aggregates [Map SignalBased](#page-59-6)

*Relation Type Related Element Mul. Note*

[Prototype](#page-59-3)

[Triggerings](#page-59-4)

[Triggerings](#page-59-5)

[Triggerings](#page-59-6)

*Activity* **Define a signal-based ServiceInterface**

*Brief Description* Define SignalBasedServiceInterface

*Relation Type Related Element Mul. Note*

31 of 91

<span id="page-31-0"></span>**2.3 Software Development**

<span id="page-31-2"></span>**2.3.1.1 Purpose**

<span id="page-31-3"></span>**2.3.1.2 Description**

c*[\(RS\\_METH\\_00202\)](#page-10-3)*

[2.13.](#page-34-2)

nents.

32 of 91

<span id="page-31-1"></span>**2.3.1 Develop Adaptive Application Software**

for the development of the software component.

<span id="page-31-7"></span>the integrator. c*[\(RS\\_METH\\_00202,](#page-10-3) [RS\\_METH\\_00077\)](#page-9-10)*

This section explains how to develop application-level software for the Adaptive Platform. First, the design of the software components is described. Based on this description, the functionality can be implemented. An overview of all relevant tasks for this use case is given in Figure [2.12.](#page-32-2) The artifact-based workflow is depicted in Figure

<span id="page-31-8"></span>**[TR\_AMETH\_00010] Application-level Software** d An Adaptive Application of category application-level is a collection of executables. The executables themselves can

<span id="page-31-9"></span>**[TR\_AMETH\_00011] Design of the software components** d Based on the service interfaces, the development of adaptive application software starts with the design of the software components. The software components can have an hierarchical structure. For all software components it is defined if service interfaces are required or provided. This behavior is designed by using the corresponding ports for the software compo-

<span id="page-31-5"></span>**[TR\_AMETH\_00012] Generation of the header files for service interface** d In parallel, the header files for the service interfaces are generated. This step is independent of the design of the software component and therefore its ports. Instead, the header files are generated for all service interfaces and afterwards, the relevant ones are used

The generation includes the generation of service proxies and skeletons, which need to be implemented for a specific platform. c*[\(RS\\_METH\\_00202,](#page-10-3) [RS\\_METH\\_00066\)](#page-9-7)*

<span id="page-31-4"></span>**[TR\_AMETH\_00013] Implementation and compilation of software components** d The generated header files are the basis for the implementation of the core functionality of a software component. Two typical use cases for the development exist that depend on the fact if the [Build Chain Configuration](#page-69-2) is known or not known and therefore if source code or object code is delivered by the application developer. c

**[TR\_AMETH\_00014] Development with knowledge of the [Build Chain Con](#page-69-2)[figuration](#page-69-2)** d In this approach, the integrator hands over the [Build Chain Con](#page-69-2)[figuration](#page-69-2) to the software developer beforehand. The software developer can build his software component against this build chain and can deliver object code back to

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-31-6"></span>*[\(RS\\_METH\\_00202,](#page-10-3) [RS\\_METH\\_00015,](#page-9-8) [RS\\_METH\\_00066,](#page-9-7) [RS\\_METH\\_00042\)](#page-9-9)*

be derived from several software components. c*[\(RS\\_METH\\_00202\)](#page-10-3)*

> Software Component Object Code

Software Component Description for Adaptive

Platform

Main Function

1

«output» 1..\*

**[TR\_AMETH\_00015] Development without knowledge of the [Build Chain Con](#page-69-2)[figuration](#page-69-2)** d For this use case, the application developer is not aware of the [Build Chain Configuration](#page-69-2) and needs to deliver source code to the integrator. The integrator then takes over the compilation of the the software component.

Develop Adaptive Application

Implement Software Component Functionality

**Figure 2.12: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application *Brief Description* Design and development of software components for Adaptive Platform *Description* Develop an Adaptive Application with category application-level. In this

Produces [Main Function](#page-72-2) 1 One main function per executable is

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

Develop Software Components

«nesting»

«output»

«output»

1..\*

<span id="page-32-1"></span>Develop Main Function

activity, Adaptive Application Software in terms of Software Component Object Code for the Adaptive Platform is developed. In addition, the main function for the executable is developed. The integration of these is done in the proceeding step. The software component description is needed as deliverable for a later mapping of service instances to port

software

produced

1..\* Service Interfaces are the basis for the development of adaptive application

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Software

Design Software Component for Adaptive Platform

«nesting»

«input»

<span id="page-32-2"></span>Generate Header Files for Service Interfaces

*Activity* **Develop Adaptive Application Software**

prototypes. *Relation Type Related Element Mul. Note*

[Description](#page-56-0)

Consumes [Service Interface](#page-56-0)

33 of 91

«nesting»

c*[\(RS\\_METH\\_00202,](#page-10-3) [RS\\_METH\\_00077\)](#page-9-10)*

<span id="page-32-0"></span>**2.3.1.3 Workflow**

Service Interface Description

1..\*

1..\* Output of component model for the software components

1..\* Compiled software components

*Relation Type Related Element Mul. Note*

[form](#page-69-3)

[nent Description](#page-69-3) [for Adaptive Plat-](#page-69-3)

[nent Object Code](#page-70-2)

[Component for](#page-64-4) [Adaptive Platform](#page-64-4)

[Components](#page-33-0)

*Activity* **Develop Software Components**

*Relation Type Related Element Mul. Note*

[Function](#page-66-3)

[Interfaces](#page-64-5)

[Files for Service](#page-64-5)

[ware Component](#page-65-1) [Functionality](#page-65-1)

Aggregates [Develop Main](#page-66-3)

Aggregates [Generate Header](#page-64-5)

Aggregates [Implement Soft-](#page-65-1)

34 of 91

1

<span id="page-33-0"></span>1

**Table 2.9: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

> implemented and compiled. After the header files for the service interfaces are generated, the functionality can be implemented. For each executable, a main function needs to be implemented, which

defines the internal communication and scheduling.

1

1

1

**Table 2.10: Develop Software Components**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Implement the core functionality of one executable application *Description* In this activity, the software components for one executable are

Produces [Software Compo-](#page-69-3)

Produces [Software Compo-](#page-70-2)

Aggregates [Design Software](#page-64-4)

Aggregates [Develop Software](#page-33-0)

> Generate Header Files for Service Interfaces

Header Files for Service Interfaces

0..\*

«input»

«output»

1..\*

1..\*

«input»

 «output» 1

Compile Software Component

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

Build Chain Configuration

Middleware Library Header Files

1

Software Component Object Code

Service Interface Description

1..\* «input»

1..\*

1..\*

Design Software Component for Adaptive

«input»

Software Component Description for Adaptive

«input»

Platform

 «output» 1

1..\*

«input»

Platform

Implement Software Component Functionality

1

«input»

**Figure 2.13: Workflow for developing application-level software for the Adaptive Platfor-**

This section explains how to develop platform-level software for the Adaptive Platform.

— AUTOSAR CONFIDENTIAL —

Software Component Source Code

<span id="page-34-0"></span>**2.3.2 Develop Platform-level Application Software**

The artifact workflow is depicted in Figure [2.14.](#page-35-5)

 «output» 1

1..\*

«input»

<span id="page-34-2"></span>Main Function

<span id="page-34-1"></span>**2.3.2.1 Purpose**

35 of 91

**m**

«output»

1

Develop Main Function

> Platform Object Code

«output»

applications are platform modules, which consist of an executable and are deployed together with an Application Manifest onto the machine

executable

(in contrast to e.g. the OS). This activity also includes the implementation of the corresponding main function.

«output» 1..\*

<span id="page-35-4"></span>Main Function

0..1 In case standardized service interfaces are used for platform-level applications

0..\* Library header files needed for compiling the platform-level applications

1..\* Object code of platform module

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1

<span id="page-35-3"></span>**[TR\_AMETH\_00035] Platform-level Software** d An Adaptive Application of category platform-level is a collection of executables. The executable may consist of software components if these are based on standardized service interfaces, but may also be directly implemented without a software component model. c*[\(RS\\_METH\\_00207,](#page-11-0)*

**[TR\_AMETH\_00020] Development of [Platform Object Code](#page-79-2)** d The platform modules, which consist of an executable, need to be developed. Similar as applicationlevel software, they are later instantiated in terms of an Application Manifest and then deployed on the machine. For each executable the corresponding main function needs

> Develop Platform-level Application Software

**Figure 2.14: Develop Platform-level Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

*Description* Develop an Adaptive Application with category platform-level. These

*Brief Description* Develop an Adaptive Application with category platform-level

Produces [Main Function](#page-72-2) 1 Main function for platform-level

**Table 2.11: Develop Platform-level Application Software**

— AUTOSAR CONFIDENTIAL —

to be developed as well. c*[\(RS\\_METH\\_00207,](#page-11-0) [RS\\_METH\\_00041\)](#page-9-6)*

«input»

«input»

*Activity* **Develop Platform-level Application Software**

<span id="page-35-0"></span>**2.3.2.2 Description**

<span id="page-35-2"></span>*[RS\\_METH\\_00041\)](#page-9-6)*

<span id="page-35-1"></span>**2.3.2.3 Workflow**

Autosar AP Standard Package

> Middleware Library Header Files

0..1

<span id="page-35-5"></span>0..\*

*Relation Type Related Element Mul. Note*

[Code](#page-79-2)

[dard Package](#page-55-2)

[Header Files](#page-75-4)

Consumes [Autosar AP Stan-](#page-55-2)

Consumes [Middleware Library](#page-75-4)

Produces [Platform Object](#page-79-2)

36 of 91

<span id="page-36-0"></span>**2.4 Integration and Deployment**

After the implementation and compilation of the software, it needs to be integrated into one executable. Since the executable also contains platform-specific aspects, this process step also describes other activities as e.g. the development of the serialization

<span id="page-36-4"></span>**[TR\_AMETH\_00016] Development of serialization properties** d It needs to be described how the data in the service interfaces shall be serialized for the transport on the network. In particular, this is important for the communication over SOME/IP between

For the service interfaces, the properties of the serialization will be defined. For SOME/IP, this includes the alignment, the configuration of length fields that are added in front of arrays or structures, etc. Based on this [Serialization Configuration](#page-71-2), the serialization code can be generated. The serialization is developed for a dedicated

<span id="page-36-6"></span>**[TR\_AMETH\_00017] Implementation of service proxies and skeletons** d The service proxies and skeletons, which are contained in the [Header Files for Service](#page-68-3) [Interfaces](#page-68-3) and used within the software components, need to be implemented. For this implementation, the serialization of data needs to be known. c*[\(RS\\_METH\\_00207\)](#page-11-0)*

<span id="page-36-5"></span>**[TR\_AMETH\_00018] Building the [Executable Application](#page-72-3)** d The [Executable](#page-72-3) [Application](#page-72-3) can be built based on application-level [Software Component Ob](#page-70-2)[ject Code](#page-70-2) or platform-level [Platform Object Code](#page-79-2) together with the respective [Main Function](#page-72-2). Additionally, the [Serialization Source Code](#page-71-3) and all necessary libraries and implementations are linked to one [Executable Application](#page-72-3). c

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*[\(RS\\_METH\\_00202,](#page-10-3) [RS\\_METH\\_00066,](#page-9-7) [RS\\_METH\\_00042\)](#page-9-9)*

Adaptive Platform. c*[\(RS\\_METH\\_00006,](#page-9-1) [RS\\_METH\\_00077,](#page-9-10) [RS\\_METH\\_00066\)](#page-9-7)*

for a specific platform and the implementation of the proxies and skeletons.

<span id="page-36-1"></span>**2.4.1 Integrate Software**

<span id="page-36-2"></span>**2.4.1.1 Purpose**

<span id="page-36-3"></span>**2.4.1.2 Description**

37 of 91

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

<span id="page-37-1"></span>Skeletons

**Figure 2.15: Integrate the software components**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

and skeletons and necessary middleware libraries.

Serialization for Adaptive Platform

Platform::Integrate Software

*Description* In this activity, the compiled software and one main function are

Consumes [Main Function](#page-72-2) 1 One main function per executable

— AUTOSAR CONFIDENTIAL —

«input»

«input»

«input»

«input»

Generate Serialization Code for Adaptive Platform

«output»

Build Executable

1

<span id="page-37-0"></span>**2.4.1.3 Workflow**

Header Files for Service Interfaces

0..\*

Software Component Object Code

Main Function

Build Chain Configuration

1

0..\*

1

*Activity* **Integrate Software**

Consumes [Build Chain Con-](#page-69-2)

Consumes [Header Files for](#page-68-3)

Consumes [Platform Object](#page-79-2)

Consumes [Service Interface](#page-56-0)

Consumes [Software Compo-](#page-70-2)

38 of 91

*Brief Description* Integrate software to one executable

Application. *Relation Type Related Element Mul. Note*

[figuration](#page-69-2)

[Code](#page-79-2)

[Description](#page-56-0)

[nent Object Code](#page-70-2)

[Service Interfaces](#page-68-3)

Service Interface Description

«input»

0..\*

1 Software is integrated into one executable application

1

1

1

1

**Table 2.12: Integrate Software**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[cation](#page-72-3)

[Application](#page-67-2)

[Platform](#page-66-4)

[tons](#page-67-3)

[ization for Adaptive](#page-66-4)

[ization Code for](#page-66-5) [Adaptive Platform](#page-66-5)

[Proxies and Skele-](#page-67-3)

Produces [Executable Appli-](#page-72-3)

Aggregates [Build Executable](#page-67-2)

Aggregates [Configure Serial-](#page-66-4)

Aggregates [Generate Serial-](#page-66-5)

Aggregates [Implement Service](#page-67-3)

39 of 91

Service Interface Description

1..\*

«input»

Serialization Configuration

«input»

1..\*

0..1

Configure Serialization for Adaptive Platform

«input»

Implement Service Proxies and

1..\*

«input»

 «output» 1..\*

Skeletons

 «output» 1..\*

Implemented Proxies and Skeletons

0..\*

1

Generate Serialization Code for Adaptive Platform

Serialization Source Code

1

«output»

«input»

«input»

«input»

«input»

**Figure 2.16: Workflow for integrating the software**

— AUTOSAR CONFIDENTIAL —

0..1

«input»

Middleware Libraries

0..\*

Main Function

1

Build Chain Configuration

40 of 91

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

<span id="page-40-0"></span>**2.4.2 Define and Configure Machine**

<span id="page-40-1"></span>**2.4.2.1 Describe Platform**

ation in terms of a machine yet.

**2.4.2.1.1 Purpose**

**2.4.2.1.2 Description**

**2.4.2.1.3 Workflow**

41 of 91

i.e. the Adaptive Platform itself needs to be set up.

Manifest. c*[\(RS\\_METH\\_00207,](#page-11-0) [RS\\_METH\\_00041\)](#page-9-6)*

Select OS Distribution

The machine is an instance of the AUTOSAR Adaptive Platform. Before all necessary activities for configuring the machine can be described, the basis for this configuration,

This first step covers the tasks for describing the platform, independent of the instanti-

<span id="page-40-2"></span>**[TR\_AMETH\_00019] Description of the Adaptive Platform** d As a first step, the underlying hardware for the Adaptive Platform can be described. The description of all hardware elements like processing units, memory, sensors and actuators, pins is given in the [ECU Resources Description](#page-76-2). c*[\(RS\\_METH\\_00207,](#page-11-0) [RS\\_METH\\_00041\)](#page-9-6)*

<span id="page-40-3"></span>**[TR\_AMETH\_00034] Selecting the [Operating System for Adaptive Plat](#page-79-3)[form](#page-79-3)** d For the platform, the operating system needs to be selected and assembled. The workflow for the platform modules as the OS is different to the workflow of platformlevel applications (see section [2.3.2\)](#page-34-0), which will be instantiated with an Application

«output»

Operating System for Adaptive

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform

1

**Figure 2.17: Select the OS Distribution**

— AUTOSAR CONFIDENTIAL —

ECU resources can be specified based on the ECU Resource Template [\[7\]](#page-6-6).

*Activity* **Select OS Distribution**

Produces [Operating System](#page-79-3)

<span id="page-41-0"></span>**2.4.2.2 Configure Machine**

**2.4.2.2.1 Purpose**

described in Figure [2.19.](#page-43-5)

**2.4.2.2.2 Description**

42 of 91

*Brief Description* Select and assemble an operating system

[for Adaptive Plat-](#page-79-3)

*Relation Type Related Element Mul. Note*

[form](#page-79-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

**Table 2.13: Select OS Distribution**

The machine describes the computing resource on which the Adaptive AUTOSAR Software Stack is executed. This use case describes all definition and configuration activities for the machine independent of the deployment information of applications or service instances. All produced content will be part of the [Machine Manifest](#page-78-1). The overview of inputs, outputs and all tasks is given in Figure [2.18.](#page-42-1) The workflow is

<span id="page-41-1"></span>**[TR\_AMETH\_00021] Configuration of network communication for machine** d For the communication on the network, the machine's network connections need to be configured. In more detail, IPv4 or IPv6 addresses are defined. Additionally, in order to exchange service discovery messages with SOME/IP, a specifically designated IP multicast address and a UDP Port is specified. c*[\(RS\\_METH\\_00204,](#page-10-4) [RS\\_METH\\_00203\)](#page-10-5)*

<span id="page-41-2"></span>**[TR\_AMETH\_00022] Definition of machine states and resources** d A machine can have several machine states, in which certain processes will be activated or deactivated. These states need to be defined and can then be used for the startup configuration

Optionally, based on the [ECU Resources Description](#page-76-2) the available hardware resources for the machine can be described. c*[\(RS\\_METH\\_00204,](#page-10-4) [RS\\_METH\\_00203\)](#page-10-5)*

<span id="page-41-3"></span>**[TR\_AMETH\_00023] Configuration of the operating system** d The configuration of the operating system is defined via the AdaptiveModuleInstantiation meta class. For a specific instantiation of the operating system, resource groups as well as the supported

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

timer granularity can be defined. c*[\(RS\\_METH\\_00204,](#page-10-4) [RS\\_METH\\_00203\)](#page-10-5)*

of a process, which might depend on the machine states.

*Description* Select an operating system and assemble it. The workflow for the

<span id="page-41-4"></span>Platform::Define and Configure Machine::Develop Platform Software

platform modules as the OS is different to the workflow of platform-level applications, which will be instantiated with an Application Manifest.

1 Selected OS distribution

Machine Manifest

Configure OS for Adaptive

1 All resources which are available for the

configuration settings for one machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-42-0"></span>Define Machine States

«nesting»

«output»

«nesting»

Platform

1

**2.4.2.2.3 Workflow**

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

[form](#page-79-3)

[Machine](#page-73-4)

[Description](#page-76-2)

[for Adaptive Plat-](#page-79-3)

[Connections of](#page-73-4)

[Adaptive Platform](#page-75-5)

[Discovery Mes](#page-73-5)[sage Exchange](#page-73-5)

Consumes [ECU Resources](#page-76-2)

Consumes [Operating System](#page-79-3)

Aggregates [Configure Network](#page-73-4)

Aggregates [Configure OS for](#page-75-5)

Aggregates [Configure Service](#page-73-5)

43 of 91

«nesting»

<span id="page-42-1"></span>Describe Available HW Resources

Platform::Define and Configure Machine::Machine Configuration

do not depend on deployment information of applications or service instances. This includes the configuration for the communication on the network based on service discovery, the description of all machine states and the available resources as well as dedicated configuration of

ECU

1 OS to be configured

«nesting»

**Figure 2.18: Define and Configure Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Brief Description* Configuration of the machine independent of deployment information of

*Description* The activity describes tasks for the configuration of the machine, which

Produces [Machine Manifest](#page-78-1) 1 The machine manifest describes all the

1

1

1

— AUTOSAR CONFIDENTIAL —

applications or service instances

Define and configure machine

Machine Manifest

0..1

*Relation Type Related Element Mul. Note*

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

**Table 2.14: Define and configure machine**

[tates](#page-75-6)

[HW Resources](#page-74-2)

Operating System for Adaptive

1

«input»

**Figure 2.19: Workflow for defining and configuring an machine**

This use case defines all tasks, which are necessary in order to instantiate the [Exe](#page-72-3)[cutable Application](#page-72-3). For on overview see Figure [2.20.](#page-44-3) The workflow is given in

<span id="page-43-3"></span>**[TR\_AMETH\_00024] Instantiation of [Executable Application](#page-72-3)** d Define the instantiation of an [Executable Application](#page-72-3) on a specific machine in terms of a process. One executable can be instantiated several times and in different ways, e.g. varying in the definition of the startup behavior. This results in several processes. c

— AUTOSAR CONFIDENTIAL —

ECU Resources Description

«input»

1..\* 1

«output»

<span id="page-43-5"></span>Platform

Aggregates [Define Machine S-](#page-75-6)

Aggregates [Describe Available](#page-74-2)

Define ECU Description

<span id="page-43-0"></span>**2.4.3 Create Application Manifest**

<span id="page-43-4"></span>*[\(RS\\_METH\\_00203,](#page-10-5) [RS\\_METH\\_00077\)](#page-9-10)*

<span id="page-43-1"></span>**2.4.3.1 Purpose**

<span id="page-43-2"></span>**2.4.3.2 Description**

Figure [2.21.](#page-45-2)

44 of 91

**[TR\_AMETH\_00025] Definition of startup behavior of a process** d For each process the startup behavior can be defined depending on a machine state. Therefore, the process might have a different startup behavior in one machine state compared to a second machine state. This behavior can e.g. vary in terms of the scheduling priority

<span id="page-44-1"></span>**[TR\_AMETH\_00026] Definition of [Application Manifest](#page-81-2)** d The [Application](#page-81-2) [Manifest](#page-81-2) aggregates the process and its startup configuration. Therefore, one [Ap-](#page-81-2)

Create Application Manifest

«output»

Machine Manifest

1 «input»

«nesting»

**Figure 2.20: Create an Application Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

Platform::Application Manifest

*Description* In this activity, the processes are defined. One executable can be

Consumes [Machine Manifest](#page-78-1) 1 Instantiation is defined on one specific

1

— AUTOSAR CONFIDENTIAL —

*Brief Description* Instantiation-specific configuration of executable

dependencies.

[Dependencies](#page-81-3)

*Relation Type Related Element Mul. Note*

[cation](#page-72-3)

[fest](#page-81-2)

Consumes [Executable Appli-](#page-72-3)

Produces [Application Mani-](#page-81-2)

Aggregates [Define Execution](#page-81-3)

45 of 91

<span id="page-44-3"></span>Define Startup Configuration Define Execution Dependencies

instantiated several times, which results in multiple processes for one executable. One Application Manifest is defined per process and contains all its attributes including startup configuration and execution

several times

machine

executable

1 One executable can be instantiated

1..\* One application manifest per instantiated

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-44-2"></span>«nesting»

1..\*

Application Manifest

or the execution dependencies to other processes. c*[\(RS\\_METH\\_00203\)](#page-10-5)*

[plication Manifest](#page-81-2) is defined per process. c*[\(RS\\_METH\\_00203\)](#page-10-5)*

<span id="page-44-0"></span>**2.4.3.3 Workflow**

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

[Configuration](#page-80-5)

1

Define Process

1

1

Executable Application

<span id="page-45-2"></span>Mode-dependent Startup Configuration

**Figure 2.21: Workflow for defining a Process**

This use case describes the definition and configuration of service instances in the system. For an overview of all tasks see Figure [2.22.](#page-47-2) For the workflow see Figure [2.23.](#page-48-0)

— AUTOSAR CONFIDENTIAL —

1..\*

Process

1

1 «input»

 «output» 1..\*

1 «input»

Machine Manifest

«output»

The outcome of this activity is the [Service Instance Manifest](#page-87-4).

«input»

1..\*

**Table 2.15: Create Application Manifest**

Aggregates [Define Process](#page-80-4) 1 Aggregates [Define Startup](#page-80-5)

> Define Startup Configuration

<span id="page-45-0"></span>**2.4.4 Define and Configure Service Instances**

<span id="page-45-1"></span>**2.4.4.1 Purpose**

46 of 91

<span id="page-46-3"></span>**[TR\_AMETH\_00027] Configuration of Service Interface Deployment** d The system responsible needs to define how the service interfaces shall be deployed. In particular, for each used transport layer, the binding of the service interface to this transport layer

For SOME/IP deployment, an ID for each service interface is defined. This ID needs to be unique in the system. Additionally, methodId, eventId as well as event groups are

<span id="page-46-4"></span>**[TR\_AMETH\_00028] Configuration of Service Instances** d Afterwards, the system responsible defines instances of the deployed service interfaces and decides whether the service instance is provided or consumed. In order to set up the service-oriented communication, the search or offer criteria for all service instances are described. c

<span id="page-46-1"></span>**[TR\_AMETH\_00029] Mapping of Service Instances to Machine** d The service instances will be deployed to the Adaptive Platform instance that will execute the service instance via the ServiceInstanceToMachineMapping. For SOME/IP, the TP and IP configuration for the client and the server are described. c*[\(RS\\_METH\\_00206,](#page-10-6)*

**[TR\_AMETH\_00033] Mapping of Service Instances to Port Prototypes** d In addition, the service instances need to be mapped to their representation in the application (i.e., port prototypes) via the ServiceInstanceToPortPrototypeMapping. This mapping is necessary in order to ensure a unique relationship between locally used service instances within the application and global service instances on the network (e.g. SOME/IP service instances). c*[\(RS\\_METH\\_00206,](#page-10-6) [RS\\_METH\\_00203,](#page-10-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

defined. c*[\(RS\\_METH\\_00206,](#page-10-6) [RS\\_METH\\_00203,](#page-10-5) [RS\\_METH\\_00084\)](#page-10-8)*

*[\(RS\\_METH\\_00206,](#page-10-6) [RS\\_METH\\_00203,](#page-10-5) [RS\\_METH\\_00084\)](#page-10-8)*

<span id="page-46-2"></span>*[RS\\_METH\\_00203,](#page-10-5) [RS\\_METH\\_00078\)](#page-10-0)*

<span id="page-46-0"></span>**2.4.4.2 Description**

needs to be given.

*[RS\\_METH\\_00078\)](#page-10-0)*

47 of 91

Service Instance Manifest

Map Service Instance to Machine

<span id="page-47-1"></span>Map Service Instance to Port Prototype

1 Deployment of service interfaces needs

1..\* Contains all configuration settings for the service instance on a specific machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Used to map the service instances to ports of a software component

Define and Configure Service Instances

Machine Manifest

«input»

1

«input»

«input»

Configure Service Interface Deployment

*Activity* **Define and Configure Service Instances**

*Relation Type Related Element Mul. Note*

[form](#page-69-3)

[Manifest](#page-87-4)

[Timing](#page-84-2)

[Description](#page-56-0)

[nent Description](#page-69-3) [for Adaptive Plat-](#page-69-3)

[vice Interface](#page-83-4) [Deployment](#page-83-4)

Consumes [Service Interface](#page-56-0)

Consumes [Software Compo-](#page-69-3)

Produces [Service Instance](#page-87-4)

Aggregates [Configure Ser-](#page-83-4)

Aggregates [Define SOME/IP](#page-84-2)

48 of 91

Service Interface Description

1

1

Software Component Description for Adaptive

Platform

<span id="page-47-2"></span>Define and Configure Service Instance

**Figure 2.22: Define and Configure Service Instances**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Service Instance Definition *Brief Description* Configuration of service interface deployment and service instances *Description* This activity describes two main steps. The first step describes the

instances are defined and configured.

Consumes [Machine Manifest](#page-78-1) 1 Service instances will be mapped to

1

1

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

Define SOME/IP Timing

configuration of the service interfaces for the used network layer, independent of any instantiation. In the second step, the service

machine

to be configured

«nesting»

«output»

«nesting»

1..\*

«nesting»

<span id="page-47-0"></span>**2.4.4.3 Workflow**

*Relation Type Related Element Mul. Note*

[stance](#page-84-3)

[totype](#page-85-4)

[figure Service In-](#page-84-3)

[stance to Machine](#page-85-3)

[stance to Port Pro-](#page-85-4)

1

1

1

 «output» 1

> 1 «input»

 «output» 1..\*

1 «input»

> Define and Configure Service Instance

Service Instance Configuration

«input»

«output»

«input» <sup>1</sup>

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Service Interface Deployment Configuration

Configure Service Interface Deployment

Service Interface Description

Define SOME/IP Timing

1

1

«input»

Service Instance Manifest

«output»

1

1

<span id="page-48-0"></span>**Figure 2.23: Workflow for defining and configuring service instances**

— AUTOSAR CONFIDENTIAL —

1

Map Service Instance to Port Prototype

«input»

«output»

Map Service Instance to Machine

Machine Manifest

1

**Table 2.16: Define and Configure Service Instances**

Aggregates [Define and Con-](#page-84-3)

Aggregates [Map Service In-](#page-85-3)

Aggregates [Map Service In-](#page-85-4)

Software Component Description for Adaptive

1

«input»

Platform

49 of 91

This activity describes how a machine is set up so that software can be deployed on it.

<span id="page-49-4"></span>**[TR\_AMETH\_00031] Setting up the machine** d The [Operating System for](#page-79-3) [Adaptive Platform](#page-79-3) has been selected for a specific Adaptive Platform type. The instantiation of an Adaptive Platform results in a machine. The necessary configuration settings for this instantiation is given in the [Machine Manifest](#page-78-1). In this step, the machine will be set up based on the configuration settings and the OS will be installed on the machine. This step is still independent of any application-level or platform-level software. These applications can be uploaded at a later point in time. c*[\(RS\\_METH\\_00205,](#page-10-7)*

<span id="page-49-5"></span>**Figure 2.24: Set up machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Configure and install the OS on the machine. The configuration

Consumes [Machine Manifest](#page-78-1) 1 Containing all configuration settings for

— AUTOSAR CONFIDENTIAL —

Platform::Define and Configure Machine::Setup Machine

connections as well as machine states are set up.

<span id="page-49-6"></span>Set Up Machine Configured

settings are given by the Machine Manifest. In addition, the network

the machine

1 OS to be installed on machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«output»

Adaptive ECU

1

<span id="page-49-0"></span>**2.4.5 Set up the Machine**

The overview and workflow is depicted in Figure [2.24.](#page-49-6)

<span id="page-49-1"></span>**2.4.5.1 Purpose**

<span id="page-49-2"></span>**2.4.5.2 Description**

*[RS\\_METH\\_00204\)](#page-10-4)*

<span id="page-49-3"></span>**2.4.5.3 Workflow**

Machine Manifest

Operating System for Adaptive Platform

*Activity* **Set Up Machine**

Consumes [Operating System](#page-79-3)

50 of 91

1

1

«input»

*Brief Description* Set up the machine based on the machine manifest

[for Adaptive Plat-](#page-79-3)

*Relation Type Related Element Mul. Note*

[form](#page-79-3)

«input»

1 Machine is configured and software can

now be deployed

*Relation Type Related Element Mul. Note*

[tive ECU](#page-77-2)

This use case comprises activities to specify a [SoftwareCluster](#page-87-0).

The respective inputs and the output deliverable are depicted in Figure [2.25.](#page-50-5)

Note, that the definition of [SoftwareCluster](#page-87-0) is work-in-progress and therefore sub-

<span id="page-50-4"></span>**[TR\_AMETH\_00206] Create [SoftwareCluster](#page-87-0)** d A SoftwareCluster is the

The SoftwareCluster may be empty in extreme cases. For its main usecases, however, a [SoftwareCluster](#page-87-0) may contain AdaptiveAutosarApplication(s), [Application Manifest](#page-81-2)(s), [Service Instance Manifest](#page-87-4)(s), the [Ma-](#page-78-1)

«output»

**Figure 2.25: Create SoftwareCluster**

— AUTOSAR CONFIDENTIAL —

SoftwareCluster

1 1

«input»

<span id="page-50-5"></span>Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Deploy SoftwareCluster

"atomic" entity (container) for deployment as well as for automotive diagnosis.

Create SoftwareCluster

[chine Manifest](#page-78-1) and other artifacts. c*[\(RS\\_METH\\_00205\)](#page-10-7)*

In this respect, [SoftwareCluster](#page-87-0)s need to be identifiable by a unique number.

**Table 2.17: Set Up Machine**

Produces [Configured Adap-](#page-77-2)

<span id="page-50-0"></span>**2.4.6 Create [SoftwareCluster](#page-87-0)**

<span id="page-50-1"></span>**2.4.6.1 Purpose**

ject to change.

<span id="page-50-2"></span>**2.4.6.2 Description**

<span id="page-50-3"></span>**2.4.6.3 Workflow**

Service Instance Manifest

Application Manifest

0..\* «input»

«input»

«input»

«input»

Executable Application

0..\*

0..\*

0..\*

Configured Adaptive ECU

51 of 91

*Activity* **Create SoftwareCluster**

*Brief Description* Create a SoftwareCluster

Consumes [Application Mani-](#page-81-2)

Consumes [Configured Adap-](#page-77-2)

Consumes [Executable Appli-](#page-72-3)

Consumes [Service Instance](#page-87-4)

<span id="page-51-0"></span>**2.4.7 Deploy Software**

This is shown in Figure [2.26.](#page-52-2)

<span id="page-51-1"></span>**2.4.7.1 Purpose**

specific machine.

<span id="page-51-2"></span>**2.4.7.2 Description**

52 of 91

*Relation Type Related Element Mul. Note*

[fest](#page-81-2)

[tive ECU](#page-77-2)

[cation](#page-72-3)

[Manifest](#page-87-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This activity describes the creation of a SoftwareCluster, i.e., to bind

Produces [SoftwareCluster](#page-87-0) 1 SoftwareCluster as atomic entity for

**Table 2.18: Create SoftwareCluster**

Once the a particular [SoftwareCluster](#page-87-0) has been created, it can be deployed to a

<span id="page-51-3"></span>**[TR\_AMETH\_00032] Deploying the SoftwareCluster** d Dedicated [SoftwareClus](#page-87-0)[ter](#page-87-0)s are deployed to dedicated machines in the field (vehicle). c*[\(RS\\_METH\\_00205\)](#page-10-7)*

— AUTOSAR CONFIDENTIAL —

Note, that this use case is work-in-progress and therefore subject to change.

"atomic" entities in case of automotive diagnosis.

artifacts that belong together in an unique and identifiable container.

SoftwareCluster are used to deploy software to machines as well as

deployed

0..\* Several processes can be deployed

0..\* SW package will be deployed on one configured adaptive ECU

0..\* Executables of deployed processes

0..\* Several service instances can be

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

deployment defined

<span id="page-51-4"></span>Platform::Deployment

Deploy SoftwareCluster

SoftwareCluster

1 1

<span id="page-52-1"></span>SoftwareCluster

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

Create SoftwareCluster

Platform::Deployment

*Brief Description* Deployment of software to a machine

deployed. *Relation Type Related Element Mul. Note*

«output»

<span id="page-52-2"></span>**Figure 2.26: Deployment of a SoftwareCluster**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* In this activity, application software by means of SoftwareClusters are

Consumes [SoftwareCluster](#page-87-0) 1 Deploy software on machine by means of

**Table 2.19: Deploy SoftwareCluster**

— AUTOSAR CONFIDENTIAL —

<span id="page-52-0"></span>**2.4.7.3 Workflow**

Service Instance Manifest

Application Manifest

0..\* «input»

«input»

*Activity* **Deploy SoftwareCluster**

«input»

«input»

Executable Application

0..\*

0..\*

0..\*

Configured Adaptive ECU

53 of 91

<span id="page-53-0"></span>**3 Adaptive Methodology Library**

of service interfaces for the Adaptive Platform.

<span id="page-53-3"></span>**3.1.1.1 Provide Data Types for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[dard Package](#page-55-2)

Consumes [Autosar AP Stan-](#page-55-2)

<span id="page-53-4"></span>**3.1.1.2 Define Service Interfaces**

54 of 91

*Task Definition* **Provide Data Types for Adaptive Platform**

modeling the use cases in section [2.](#page-12-0)

<span id="page-53-1"></span>**3.1 Service Interface**

<span id="page-53-2"></span>**3.1.1 Tasks**

The Adaptive Methodology Library lists all work products and tasks that are used for

This chapter contains the definition of work products and tasks used for the definition

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Define a set of AP data types for a specific project, which are not

*Description* Select or define a set of data types, which are required for the Adaptive

Produces [AP Data Types](#page-55-3) 1..\* Defined AP Data Types for a specific

**Table 3.1: Provide Data Types for Adaptive Platform**

— AUTOSAR CONFIDENTIAL —

Platform Instance, but which are not already defined by AUTOSAR. Standardized data types can be used as input in order to copy and refine them. Already existing data types can be reused. The AP Data Types are used for specifying DataElements in service interfaces. The focus is on the definition application data types and implementation

project.

project

<span id="page-53-5"></span>0..1 Use standardized elements (e.g. data types, compu methods) to create the corresponding elements of the specific

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

data types and the necessary data type mapping sets.

already defined by Autosar.

*Task Definition* **Define Service Interfaces**

Produces [Service Interface](#page-56-0)

<span id="page-54-0"></span>**3.1.1.3 Aggregate Service Interfaces**

<span id="page-54-4"></span>generation.

defined. *Relation Type Related Element Mul. Note*

[Description](#page-56-0)

*Task Definition* **Aggregate Service Interfaces**

interfaces.

*Relation Type Related Element Mul. Note*

[Description](#page-56-0)

[Description](#page-56-0)

[Mapping](#page-57-5)

Consumes [Service Interface](#page-56-0)

Produces [Service Interface](#page-56-0)

Produces [Service Interface](#page-57-5)

<span id="page-54-2"></span>**3.1.2.1 AUTOSAR AP Standard Package**

<span id="page-54-1"></span>**3.1.2 Work Products**

55 of 91

element mapping.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Define the service interfaces that are used for the header file

*Description* Define service interfaces by defining events, methods and fields.

Consumes [AP Data Types](#page-55-3) 1..\* Used for specifying DataElements in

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

<span id="page-54-3"></span>1..\* Collection of all service interfaces

<span id="page-55-2"></span>0..1 In case standardized service interfaces are used for platform-level applications

0..1 Optional input for defining data types and service interfaces for the adaptive

0..1 Use standardized elements (e.g. data types, compu methods) to create the corresponding elements of the specific

1..\* Defined AP Data Types for a specific

1..\* Used for specifying DataElements in

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

service interfaces

*Deliverable* **Autosar AP Standard Package**

*Kind* AUTOSAR XML

Consumed by [Develop Platform-](#page-35-4)

Consumed by [Develop a Service](#page-24-1)

Consumed by [Provide Data Type-](#page-53-5)

*Artifact* **AP Data Types**

*Kind* AUTOSAR XML

Produced by [Provide Data Type-](#page-53-5)

Consumed by [Define Service In-](#page-54-4)

<span id="page-55-1"></span>**3.1.2.3 Service Interface Description**

56 of 91

<span id="page-55-0"></span>**3.1.2.2 AP Data Types**

Platform.

*Relation Type Related Element Mul. Note*

[Software](#page-35-4)

[tion](#page-24-1)

[form](#page-53-5)

[level Application](#page-35-4)

[Interface Descrip-](#page-24-1)

[s for Adaptive Plat-](#page-53-5)

*Brief Description* Definition of data types for the Adaptive Platform

[s for Adaptive Plat-](#page-53-5)

*Relation Type Related Element Mul. Note*

[form](#page-53-5)

[terfaces](#page-54-4)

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

<span id="page-55-3"></span>not already defined by AUTOSAR. The AP Data Types are used for

project

*Deliverable* **Service Interface Description**

*Relation Type Related Element Mul. Note*

[terfaces](#page-54-4)

[Interfaces](#page-54-3)

[stances](#page-47-1)

[Platform](#page-27-0)

[Platform](#page-29-0)

[Software](#page-32-1)

[Interfaces](#page-64-5)

[Platform](#page-66-4)

[Interfaces](#page-54-3)

[tion](#page-24-1)

[Interface Descrip-](#page-24-1)

[vice Interface](#page-83-4) [Deployment](#page-83-4)

[figure Service In-](#page-47-1)

[ented communica](#page-27-0)[tion between Clas](#page-27-0)[sic and Adaptive](#page-27-0)

[ented communica](#page-29-0)[tion between Clas](#page-29-0)[sic and Adaptive](#page-29-0)

[Component for](#page-64-4) [Adaptive Platform](#page-64-4)

[tive Application](#page-32-1)

[Files for Service](#page-64-5)

[ization Code for](#page-66-5) [Adaptive Platform](#page-66-5)

[ization for Adaptive](#page-66-4)

Consumed by [Integrate Software](#page-37-1) 0..\* Needed for defining the serialization

— AUTOSAR CONFIDENTIAL —

*Kind* AUTOSAR XML

Produced by [Define Service In-](#page-54-4)

Produced by [Develop a Service](#page-24-1)

Produced by [Aggregate Service](#page-54-3)

Consumed by [Configure Ser-](#page-83-4)

Consumed by [Define and Con-](#page-47-1)

Consumed by [Design service ori-](#page-27-0)

Consumed by [Design signal ori-](#page-29-0)

Consumed by [Design Software](#page-64-4)

Consumed by [Develop Adap-](#page-32-1)

Consumed by [Generate Header](#page-64-5)

Consumed by [Generate Serial-](#page-66-5)

Consumed by [Configure Serial-](#page-66-4)

Consumed by [Aggregate Service](#page-54-3)

57 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

> events, methods and fields and are the basis for the generation of header files for a software component. In addition, the namespace

> > <span id="page-56-0"></span>1..\* Collection of all service interfaces

0..\* Coarse-grained service interfaces

1 Deployment is configured for each

1 Deployment of service interfaces needs

1 Description of the Service Interface which communicates to CP in a service-oriented manner

1 Description of the Service Interface which communicates to CP in a

signal-oriented manner

1..\* All service interfaces that shall be

software

generated.

1..\* Service Interfaces are the basis for the development of adaptive application

1..\* For all service interfaces header files are

1..\* Service interfaces that are implemented

0..1 Optional if you only configure default values for the serialization

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Fine-grained service interfaces

by the software components are needed for generating the serialization code

implemented by the software component

communication

service interface

to be configured

1..\* All service interfaces, which are used for

used for the header file generation can be defined.

*Brief Description* Collection of service interfaces with events, methods and fields. *Description* Collection of service interfaces. Service interfaces can consist of

*Relation Type Related Element Mul. Note*

*Deliverable* **Service Interface Mapping**

<span id="page-57-5"></span>interface.

*Relation Type Related Element Mul. Note*

[tion](#page-24-1)

*Relation Type Related Element Mul. Note*

[Interfaces](#page-54-3)

[Interface Descrip-](#page-24-1)

<span id="page-57-0"></span>**3.1.2.4 Service Interface Mapping**

*Kind* AUTOSAR XML

Produced by [Aggregate Service](#page-54-3)

Produced by [Develop a Service](#page-24-1)

<span id="page-57-1"></span>**3.2 Communication Mapping**

*Task Definition* **Map Method**

*Brief Description* Map Method

<span id="page-57-2"></span>**3.2.1 Tasks**

<span id="page-57-3"></span>**3.2.1.1 Map Method**

<span id="page-57-4"></span>**3.2.1.2 Map Event**

58 of 91

**Table 3.6: Service Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products *Brief Description* Mapping from fine-grained service interfaces to coarse-grained service

*Description* The service interface mapping maps the fine-grained service interfaces to the coarse-grained service interfaces.

mapping of the elements of interfaces.

**Table 3.7: Service Interface Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map a ClientServerOperation located in a ClientServerInterface to a method located in a ServiceInterface.

**Table 3.8: Map Method**

— AUTOSAR CONFIDENTIAL —

In case of an element mapping, this work product contains the

0..\* Mapping between fine-grained service and coarse-grained service interfaces

interfaces are defined by a service

0..\* Optionally, coarse-grained service

interface mapping

<span id="page-57-6"></span>Platform::Architecture and Design::Communication Mapping::Tasks

see TPS\_MANI\_03111 of AUTOSAR\_TPS\_ManifestSpecification

*Task Definition* **Map Event**

*Brief Description* Map Event

*Task Definition* **Map Field**

*Brief Description* Map Field

<span id="page-58-1"></span>**3.2.1.4 Map Fire and Forget**

59 of 91

*Task Definition* **Map Fire and Forget**

*Brief Description* Map Fire and Forget

<span id="page-58-0"></span>**3.2.1.3 Map Field**

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map a VariableDataPrototype located in a SenderReceiverInterface to an event located in a ServiceInterface.

**Table 3.9: Map Event**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map operations located in ClientServerOperations to getter and setter

<span id="page-58-5"></span>**Table 3.10: Map Field**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

**Table 3.11: Map Fire and Forget**

— AUTOSAR CONFIDENTIAL —

*Description* Map a Fire&Forget method located in a ServiceInterface to a

TrigerInterface.

*Relation Type Related Element Mul. Note*

<span id="page-58-2"></span>**3.2.1.5 Map SignalBasedMethod to ISignalTriggerings**

<span id="page-58-3"></span>Platform::Architecture and Design::Communication Mapping::Tasks

see TPS\_MANI\_03112 of of AUTOSAR\_TPS\_ManifestSpecification

<span id="page-58-4"></span>Platform::Architecture and Design::Communication Mapping::Tasks

methods of a ServiceInterface. Map a VariableDataPrototype of a SenderReceiverInterface to the field notifier of the ServiceInterface.

see TPS\_MANI\_03113 of AUTOSAR\_TPS\_ManifestSpecification

Platform::Architecture and Design::Communication Mapping::Tasks

see TPS\_MANI\_03115 of AUTOSAR\_TPS\_ManifestSpecification

VariableDataPrototype in a SenderReceiverInterface or to a trigger of a

*Task Definition* **Map SignalBasedMethod to ISignalTriggerings**

*Brief Description* Map SignalBasedMethod to ISignalTriggerings

*Task Definition* **Map SignalBasedEvent to ISignalTriggerings**

*Brief Description* Map SignalBasedEvent to ISignalTriggerings

*Relation Type Related Element Mul. Note*

<span id="page-59-0"></span>**3.2.1.6 Map SignalBasedEvent to ISignalTriggerings**

*Relation Type Related Element Mul. Note*

<span id="page-59-1"></span>**3.2.1.7 Map SignalBasedField to ISignalTriggerings**

*Relation Type Related Element Mul. Note*

<span id="page-59-2"></span>**3.2.1.8 Map ServiceInstance to PortPrototype**

*Task Definition* **Map SignalBasedField to ISignalTriggerings**

*Brief Description* Map SignalBasedField to ISignalTriggerings

*Task Definition* **Map ServiceInstance to PortPrototype**

*Brief Description* Map ServiceInstance to PortPrototype

*Relation Type Related Element Mul. Note*

60 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03125 of of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.12: Map SignalBasedMethod to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03124 of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.13: Map SignalBasedEvent to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03126 of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.14: Map SignalBasedField to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03000 of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.15: Map ServiceInstance to PortPrototype**

— AUTOSAR CONFIDENTIAL —

<span id="page-59-6"></span>Platform::Architecture and Design::Communication Mapping::Tasks

<span id="page-59-4"></span>Platform::Architecture and Design::Communication Mapping::Tasks

<span id="page-59-5"></span>Platform::Architecture and Design::Communication Mapping::Tasks

<span id="page-59-3"></span>Platform::Architecture and Design::Communication Mapping::Tasks

<span id="page-60-0"></span>**3.2.2 Work Products**

<span id="page-60-1"></span>**3.2.2.1 Client Server Interface Description**

*Kind* AUTOSAR XML

Consumed by [Design service ori-](#page-27-0)

*Deliverable* **Client Server Interface Description**

Products *Brief Description* Client Server Interface Description

*Relation Type Related Element Mul. Note*

[Platform](#page-27-0)

*Deliverable* **Sender Receiver Interface Description**

Products *Brief Description* Sender Receiver Interface Description

*Relation Type Related Element Mul. Note*

[Platform](#page-27-0)

<span id="page-60-2"></span>**3.2.2.2 Sender Receiver Interface Description**

*Kind* AUTOSAR XML

<span id="page-60-3"></span>**3.2.2.3 Trigger Interface Description**

61 of 91

Consumed by [Design service ori-](#page-27-0)

the Classic Platform.

[ented communica](#page-27-0)[tion between Clas](#page-27-0)[sic and Adaptive](#page-27-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents the particular description of a ClientServerInterface of

**Table 3.16: Client Server Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents a particular description of a SenderReceiverInterface

**Table 3.17: Sender Receiver Interface Description**

— AUTOSAR CONFIDENTIAL —

of the Classic Platform.

[ented communica](#page-27-0)[tion between Clas](#page-27-0)[sic and Adaptive](#page-27-0)

Platform::Architecture and Design::Communication Mapping::Work

<span id="page-60-4"></span>1 The descriptions of Client Server

ServiceInterface or to map a

1 The descriptions of Sender Receiver Interfaces of CP are used to map a VariableDataPrototype to an Event in a

ServiceInterface or to map a

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ServiceInterface to a VariableDataPrototype in a SenderReceiverInterface

VariableDataPrototype to the notifier of a Field of a ServiceInterface or to map a Fire&Forget Method that is located in a

<span id="page-60-5"></span>ServiceInterface

Platform::Architecture and Design::Communication Mapping::Work

Interfaces of CP are used to map a ClientServerOperation to a method in a

ClientServerOperation (representing getter or setter methods) to a field in a

<span id="page-61-2"></span>1 The descriptions of Trigger Interfaces are used to map a Fire&Forget Method that is located in ServiceInterface to a Trigger

1..\* An InterfaceMapping results from the design of service-oriented

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

communication between CP and AP

<span id="page-61-3"></span>in a TriggerInterface

*Deliverable* **Trigger Interface Description**

*Brief Description* Trigger Interface Description

*Kind* AUTOSAR XML

*Kind* AUTOSAR XML

<span id="page-61-1"></span>**3.2.2.5 System Description**

62 of 91

Produced by [Design service ori-](#page-27-0)

Consumed by [Design service ori-](#page-27-0)

Products

*Relation Type Related Element Mul. Note*

[Platform](#page-27-0)

Products

*Relation Type Related Element Mul. Note*

[Platform](#page-27-0)

TriggerInterfaces.

[ented communica](#page-27-0)[tion between Clas](#page-27-0)[sic and Adaptive](#page-27-0)

Classic Platform.

[ented communica](#page-27-0)[tion between Clas](#page-27-0)[sic and Adaptive](#page-27-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents the particular description of the Trigger Interface of the

**Table 3.18: Trigger Interface Description**

*Deliverable* **Service Interface Mapping for Service Oriented Communication** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Collection of mappings of elements of AP-based ServiceInterfaces to

**Table 3.19: Service Interface Mapping for Service Oriented Communication**

— AUTOSAR CONFIDENTIAL —

elements of corresponding elements of CP-based SenderReceiverInterfaces, ClientServerInterfaces and

<span id="page-61-0"></span>**3.2.2.4 Service Interface Mapping for Service Oriented Communication**

*Brief Description* Collection of mappings for service oriented communication

Platform::Architecture and Design::Communication Mapping::Work

Platform::Architecture and Design::Communication Mapping::Work

*Deliverable* **System Description**

*Kind* Delivered

Aggregates System Descrip-

Aggregates Mapping of Soft-

Aggregates Mapping of Soft-

Aggregates Rapid Prototyping

Aggregates Communication

Aggregates Evaluated Variant

Aggregates Postbuild Variant

Aggregates System Constant

63 of 91

Aggregates Topology 0..1 Aggregates Alias Name Set 0..\*

Aggregates Data Mapping 0..\*

Aggregates Predefined Variant 0..\*

Aggregates Communication

*Relation Type Related Element Mul. Note*

Layers

to ECUs

Scenario

Matrix

Set

Set

Value Set

tion Root Element

ware Components

ware Components to Implementations

*Brief Description* Partial Extract of a System

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Generic deliverable for defining a System. It is used in different roles

selection and an Evaluated Variant Set.

*Extended by* Abstract System Description, System Configuration Description,

system description with the system category

In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps, e.g. when defining a subsystem from a complete system or later for the single ECUs. If such variation points are present, the System Description may optionally include PredefinedVariants in order to predefine variants for later

Please note that this generic deliverable does not correspond to the

"SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]). The system

represented by the deliverable "System Configuration Description".

This deliverable is equivalent to a description of a system with any category. In the System Template Specification "system description" is

description with the category "SYSTEM\_DESCRIPTION" is

the most frequently used term for this kind of artifact.

System Constraint Description, System Extract

1

0..1

0..1

0..1

0..1

0..\*

0..\*

0..\*

0..\*

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

— AUTOSAR CONFIDENTIAL —

<span id="page-62-0"></span>Work products

within the methodology.

1 The System Description based on the System Template on the AUTOSAR classic platform is used; it contains a communication matrix description with

0..1 Needed for definition of alias names with system, system extract or ECU scope, depending of the role of the System

1..\* A signal-to-service mapping results from the design of signal-oriented

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

communication between CP and AP

Pdus and ISignals

Description.

Platform::Architecture and Design::Communication Mapping::Work

*Relation Type Related Element Mul. Note*

Group

Time Variant

View Mapping

[Platform](#page-29-0)

Names

Variants

Products

*Relation Type Related Element Mul. Note*

[Platform](#page-29-0)

*Deliverable* **Signal to Service Mapping**

Safety Information

[ented communica](#page-29-0)[tion between Clas](#page-29-0)[sic and Adaptive](#page-29-0) 0..\*

1

2

1

<span id="page-63-2"></span>0..\*

**Table 3.20: System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Collection of mappings of ServiceInstances to ISignalTriggerings.

**Table 3.21: Signal to Service Mapping**

This chapter contains the definition of work products and tasks used for the defintion

— AUTOSAR CONFIDENTIAL —

*Brief Description* Collection of mappings for signal oriented communication

[ented communica](#page-29-0)[tion between Clas](#page-29-0)[sic and Adaptive](#page-29-0)

Aggregates System Signal 0..\*

Aggregates System Timing 0..\*

Aggregates System Signal

In/out Select Design

Consumed by Define System

Consumed by Define System

Consumed by [Design signal ori-](#page-29-0)

Consumed by Define Alias

Consumed by Define System

<span id="page-63-0"></span>**3.2.2.6 Signal to Service Mapping**

*Kind* AUTOSAR XML

<span id="page-63-1"></span>**3.3 Adaptive Application**

64 of 91

Produced by [Design signal ori-](#page-29-0)

of service interfaces for the Adaptive Platform.

<span id="page-64-0"></span>**3.3.1 Tasks**

<span id="page-64-1"></span>**3.3.1.1 Generate Header Files for Service Interfaces**

*Task Definition* **Generate Header Files for Service Interfaces**

be implemented.

[Service Interfaces](#page-68-3)

<span id="page-64-2"></span>**3.3.1.2 Design Software Component for Adaptive Platform**

interfaces.

*Relation Type Related Element Mul. Note*

[form](#page-69-3)

<span id="page-64-3"></span>**3.3.1.3 Implement Software Component Functionality**

[Description](#page-56-0)

[nent Description](#page-69-3) [for Adaptive Plat-](#page-69-3)

Consumes [Service Interface](#page-56-0)

Produces [Software Compo-](#page-69-3)

65 of 91

*Task Definition* **Design Software Component for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[Description](#page-56-0)

Consumes [Service Interface](#page-56-0)

Produces [Header Files for](#page-68-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Generate header files for service interfaces with proxies and skeletons *Description* Header files are generated based on service interfaces. Therefore, the

**Table 3.22: Generate Header Files for Service Interfaces**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Design a software component with ports that implement service

*Description* A software component is defined with its ports. Each port implements a

**Table 3.23: Design Software Component for Adaptive Platform**

— AUTOSAR CONFIDENTIAL —

header files are generated regardless of the usage of services by a specific software component. For each service interface one proxy header file and one skeleton header file is generated. The generation contains the header files for the implementation of the software

component as well as the service proxies and skeletons, which need to

<span id="page-64-5"></span>generated.

<span id="page-64-4"></span>generated.

service interface. If a software component requires a service interface, an RPort is used. If it provides a service interface, an PPort is used. A hierarchy of software components is described by a composition.

1..\* All service interfaces that shall be

1 Software component model with the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

implemented by the software component

ports that implement service interfaces

1..\* For all service interfaces header files are

1..\* One proxy header file and one skeleton header file per service interface are

*Task Definition* **Implement Software Component Functionality**

described. *Relation Type Related Element Mul. Note*

[form](#page-69-3)

*Task Definition* **Compile Software Component**

[Service Interfaces](#page-68-3)

[nent Description](#page-69-3) [for Adaptive Plat-](#page-69-3)

[nent Source Code](#page-70-3)

service interfaces.

to the integrator.

[nent Source Code](#page-70-3)

[Service Interfaces](#page-68-3)

[nent Object Code](#page-70-2)

[Header Files](#page-75-4)

*Relation Type Related Element Mul. Note*

[figuration](#page-69-2)

Consumes [Build Chain Con-](#page-69-2)

Consumes [Software Compo-](#page-70-3)

Consumes [Header Files for](#page-68-3)

Consumes [Middleware Library](#page-75-4)

Produces [Software Compo-](#page-70-2)

66 of 91

Consumes [Header Files for](#page-68-3)

Consumes [Software Compo-](#page-69-3)

Produces [Software Compo-](#page-70-3)

<span id="page-65-0"></span>**3.3.1.4 Compile Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

**Table 3.24: Implement Software Component Functionality**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Compile the software component in order to produce object code. *Description* Compile the software component together with the header files for

given beforehand to the application developer.

**Table 3.25: Compile Software Component**

— AUTOSAR CONFIDENTIAL —

implemented. This can be done independently of the main function of the executable, where the scheduling local to the executable is

component

component.

<span id="page-65-2"></span>component

This task can be performed by the application developer in case software component object code shall be delivered. In this case, the used compiler and compiler settings need to be agreed on between application developer and integrator. This Build Chain Configuration is

On the other hand, this task can be performed by the integrator. In this case, the application developer has delivered the source code directly

component

for compilation

after compilation

1 Settings used for compiling the software

1 Source code of the software component

0..\* Library header files needed for compiling

1 Object code of the software component

1..\* Used header files of the software component for compilation

the software components

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-65-1"></span>1..\* Proxy and skeleton header files are the basis for implementing the software

1..\* The software component model as input for the implementation of the software

1 The source code of the software

*Brief Description* Implement the core functionality of the software component. *Description* In this task, the core functionality of the software component is

<span id="page-66-0"></span>**3.3.1.5 Develop Main Function**

*Task Definition* **Develop Main Function**

Consumes [Software Compo-](#page-70-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* For one executable, which can contain several software components,

components inside the executable.

Produces [Main Function](#page-72-2) 1 One main function per executable

**Table 3.26: Develop Main Function**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* Define the properties of the serialization, i.e. how the data in the

**Table 3.27: Configure Serialization for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* Generate the serialization code based on the configuration settings.

— AUTOSAR CONFIDENTIAL —

one main function is developed. The main function defines the control

service interfaces shall be serialized for the transport on SOME/IP. The alignment, session handling, size of length indicator and endianness

<span id="page-66-5"></span>interfaces

0..1 Optional if you only configure default values for the serialization

1..\* Serialization properties for the service

1..\* Configuration settings are the basis for generating the serialization code.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-66-3"></span>1..\* Scheduling and communication of

<span id="page-66-4"></span>executable is defined

several software components within one

flow of the executable including the scheduling of the software

*Brief Description* Develop the main function for one executable.

[nent Source Code](#page-70-3)

*Task Definition* **Configure Serialization for Adaptive Platform**

needs to be defined.

*Brief Description* Define serialization properties for the Adaptive Platform

*Relation Type Related Element Mul. Note*

<span id="page-66-1"></span>**3.3.1.6 Configure Serialization for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[Description](#page-56-0)

[figuration](#page-71-2)

<span id="page-66-2"></span>**3.3.1.7 Generate Serialization Code for Adaptive Platform**

*Task Definition* **Generate Serialization Code for Adaptive Platform**

*Brief Description* Generate serialization code for service interfaces.

*Relation Type Related Element Mul. Note*

[figuration](#page-71-2)

Consumes [Service Interface](#page-56-0)

Produces [Serialization Con-](#page-71-2)

Consumes [Serialization Con-](#page-71-2)

67 of 91

1..\* Service interfaces that are implemented

1 Source code for the serialization can be

<span id="page-67-3"></span>generated

calls that are used for service-oriented communication, are

implemented. The implementation is based on the serialization settings

skeletons

code and necessary middleware libraries. Together with the main

skeletons

1..\* Header files contain proxies and skeletons to be implemented

1..\* Serialization of data is needed for implementing service proxies and

<span id="page-67-2"></span>1..\* Implementation of service proxies and skeletons given as source code

1 Settings for the compiler and linker

0..\* Source code of service proxies and

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Libraries needed to build the executable

0..1 Serialization for the executable

by the software components are needed for generating the serialization code

*Relation Type Related Element Mul. Note*

<span id="page-67-0"></span>**3.3.1.8 Implement Service Proxies and Skeletons**

[Description](#page-56-0)

[Source Code](#page-71-3)

*Task Definition* **Implement Service Proxies and Skeletons**

for the platform.

[Service Interfaces](#page-68-3)

[ies and Skeletons](#page-71-4)

*Relation Type Related Element Mul. Note*

[figuration](#page-71-2)

Consumes [Header Files for](#page-68-3)

Consumes [Serialization Con-](#page-71-2)

Produces [Implemented Prox-](#page-71-4)

<span id="page-67-1"></span>**3.3.1.9 Build Executable Application**

Consumes [Build Chain Con-](#page-69-2)

Consumes [Implemented Prox-](#page-71-4)

Consumes [Middleware Li-](#page-76-3)

Consumes [Serialization](#page-71-3)

68 of 91

*Task Definition* **Build Executable Application**

*Relation Type Related Element Mul. Note*

[figuration](#page-69-2)

[braries](#page-76-3)

[Source Code](#page-71-3)

[ies and Skeletons](#page-71-4)

**Table 3.28: Generate Serialization Code for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Implement service proxies and skeletons for an Adaptive Platform *Description* Service proxies and skeletons for an Adaptive Platform, i.e. the method

**Table 3.29: Implement Service Proxies and Skeletons**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Build executable application based on several software components. *Description* The software components are linked together with the serialization

function, the executable application is build.

— AUTOSAR CONFIDENTIAL —

Consumes [Main Function](#page-72-2) 1 One main function per executable

Consumes [Service Interface](#page-56-0)

Produces [Serialization](#page-71-3)

0..\* Platform modules to be linked together to

0..\* Software component to be linked together to one executable

one executable

<span id="page-68-3"></span>1 One executable is built

• proxy header files for service discovery and method invocation

• skeleton header files for method calls and event publishing

The header files are the basis for implementing the functionality of a

generated.

component

1..\* One proxy header file and one skeleton header file per service interface are

1..\* Proxy and skeleton header files are the basis for implementing the software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* Used header files of the software component for compilation

1..\* Header files contain proxies and skeletons to be implemented

*Relation Type Related Element Mul. Note*

[Code](#page-79-2)

[cation](#page-72-3)

*Deliverable* **Header Files for Service Interfaces**

*Brief Description* Header files generated for service interfaces

software component.

[Files for Service](#page-64-5)

[Proxies and Skele-](#page-67-3)

[ware Component](#page-65-1) [Functionality](#page-65-1)

<span id="page-68-2"></span>**3.3.2.2 Software Component Description for Adaptive Platform**

Consumed by [Integrate Software](#page-37-1) 0..\* Proxies and skeletons to be implemented

**Table 3.31: Header Files for Service Interfaces**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[tons](#page-67-3)

[Interfaces](#page-64-5)

[Component](#page-65-2)

[nent Object Code](#page-70-2)

**Table 3.30: Build Executable Application**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The generated header files of service interfaces consist of

Platform::Adaptive Application::Work Products

as well as event subscription and reception

Consumes [Platform Object](#page-79-2)

Consumes [Software Compo-](#page-70-2)

Produces [Executable Appli-](#page-72-3)

<span id="page-68-1"></span>**3.3.2.1 Header Files for Service Interfaces**

*Kind* Source Code

Produced by [Generate Header](#page-64-5)

Consumed by [Compile Software](#page-65-2)

Consumed by [Implement Service](#page-67-3)

Consumed by [Implement Soft-](#page-65-1)

69 of 91

<span id="page-68-0"></span>**3.3.2 Work Products**

*Deliverable* **Software Component Description for Adaptive Platform**

*Brief Description* Description of a software component for the Adaptive Platform

composition.

[Component for](#page-64-4) [Adaptive Platform](#page-64-4)

[tive Application](#page-32-1)

[figure Service In-](#page-47-1)

[stance to Port Pro-](#page-85-4)

[ware Component](#page-65-1) [Functionality](#page-65-1)

**Table 3.32: Software Component Description for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Used compiler and compiler settings for building the executable

Consumed by [Integrate Software](#page-37-1) 1 Needed for linking all artifacts

Platform::Adaptive Application::Work Products

settings. These settings are platform implementation specific.

component

*Description* The Build Chain Configuration contains the used compiler and compiler

**Table 3.33: Build Chain Configuration**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Software](#page-32-1)

[stances](#page-47-1)

[totype](#page-85-4)

*Kind* AUTOSAR XML

Produced by [Design Software](#page-64-4)

Produced by [Develop Adap-](#page-32-1)

Consumed by [Define and Con-](#page-47-1)

Consumed by [Map Service In-](#page-85-4)

Consumed by [Implement Soft-](#page-65-1)

<span id="page-69-0"></span>**3.3.2.3 Build Chain Configuration**

*Kind* Text

70 of 91

*Deliverable* **Build Chain Configuration**

*Relation Type Related Element Mul. Note*

[Application](#page-67-2)

[Component](#page-65-2)

Consumed by [Build Executable](#page-67-2)

Consumed by [Compile Software](#page-65-2)

<span id="page-69-1"></span>**3.3.2.4 Software Component Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of a software component for the Adaptive Platform with all

Platform::Adaptive Application::Work Products

its ports. A RPort is used, if the software component requires a service interface. A PPort is used, if the software component provides a service interface. A software component can also be of type

1 Software component model with the

1..\* Output of component model for the software components

1 Used to map the service instances to ports of a software component

1..\* The software component model as input for the implementation of the software

1 Settings for the compiler and linker

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Settings used for compiling the software

1 In case the service instances are mapped to ports of a software

component

<span id="page-69-2"></span>component.

<span id="page-69-3"></span>ports that implement service interfaces

*Deliverable* **Software Component Source Code**

*Relation Type Related Element Mul. Note*

*Kind* Source Code

Produced by [Implement Soft-](#page-65-1)

Consumed by [Compile Software](#page-65-2)

Consumed by [Develop Main](#page-66-3)

<span id="page-70-0"></span>**3.3.2.5 Software Component Object Code**

*Kind* Object Code

Produced by [Compile Software](#page-65-2)

Produced by [Develop Adap-](#page-32-1)

Consumed by [Build Executable](#page-67-2)

71 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This deliverable contains the source code of the core functionality of a

**Table 3.34: Software Component Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Compiled software component source code. Since these software

Consumed by [Integrate Software](#page-37-1) 0..\* Object code for application-level

**Table 3.35: Software Component Object Code**

— AUTOSAR CONFIDENTIAL —

Platform::Adaptive Application::Work Products

components belong to application-level executables, their implementation is restricted to use the standardized ara API.

*Brief Description* Source code of the core functionality of a software component

code will be delivered directly.

software component.

[ware Component](#page-65-1) [Functionality](#page-65-1)

[Component](#page-65-2)

[Function](#page-66-3)

*Deliverable* **Software Component Object Code**

*Brief Description* Object code of one software component

*Relation Type Related Element Mul. Note*

[Component](#page-65-2)

[Software](#page-32-1)

[Application](#page-67-2)

<span id="page-70-1"></span>**3.3.2.6 Serialization Configuration for Adaptive Platform**

[tive Application](#page-32-1)

<span id="page-70-3"></span>Platform::Adaptive Application::Work Products

software component. The deliverable includes documentation of the

In case the integrator is completely responsible for the compilation of the software components and the build of the executable, the source

component

for compilation

1 The source code of the software

1..\* Scheduling and communication of

<span id="page-70-2"></span>executable is defined

1 Source code of the software component

1 Object code of the software component

after compilation

executable

1..\* Compiled software components

0..\* Software component to be linked together to one executable

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

several software components within one

*Deliverable* **Serialization Configuration**

*Relation Type Related Element Mul. Note*

[Platform](#page-66-4)

[tons](#page-67-3)

*Artifact* **Serialization Source Code**

*Brief Description* Serialization of data

Produced by [Generate Serial-](#page-66-5)

Consumed by [Build Executable](#page-67-2)

*Kind* Source Code

72 of 91

*Kind* Source Code

*Kind* AUTOSAR XML

Produced by [Configure Serial-](#page-66-4)

Consumed by [Generate Serial-](#page-66-5)

Consumed by [Implement Service](#page-67-3)

<span id="page-71-0"></span>**3.3.2.7 Serialization Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

**Table 3.36: Serialization Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

**Table 3.37: Serialization Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Implemented source code for the service proxies and skeletons.

Platform::Adaptive Application::Work Products

— AUTOSAR CONFIDENTIAL —

Platform::Adaptive Application::Work Products

*Brief Description* Configuration of serialization of the data in the service interface *Description* Settings necessary for the serialization of the data in the service

put in front of an array.

[ization for Adaptive](#page-66-4)

[ization Code for](#page-66-5) [Adaptive Platform](#page-66-5)

[Proxies and Skele-](#page-67-3)

*Description* Source code for serializing data with SOME/IP.

[ization Code for](#page-66-5) [Adaptive Platform](#page-66-5)

*Relation Type Related Element Mul. Note*

[Application](#page-67-2)

<span id="page-71-1"></span>**3.3.2.8 Implemented Service Proxies and Skeletons**

*Artifact* **Implemented Proxies and Skeletons**

*Relation Type Related Element Mul. Note*

*Brief Description* Implemented service proxies and skeletons

Platform::Adaptive Application::Work Products

interfaces. For SOME/IP, this is e.g. the length of length fields that is

interfaces

<span id="page-71-3"></span>skeletons

generated

<span id="page-71-2"></span>1..\* Serialization properties for the service

1..\* Configuration settings are the basis for generating the serialization code.

1 Source code for the serialization can be

<span id="page-71-4"></span>0..1 Serialization for the executable

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* Serialization of data is needed for implementing service proxies and

1..\* Implementation of service proxies and skeletons given as source code

0..\* Source code of service proxies and

1 One main function per executable is

1 One main function per executable

1 One main function per executable

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Main function for platform-level

skeletons

control flow of the executable including the scheduling of the software

produced

executable

hierarchy of software components. The software components contain

Several executables can be packaged into an Adaptive AUTOSAR Application. They can be of category application-level or platform-level.

*Relation Type Related Element Mul. Note*

[tons](#page-67-3)

[Application](#page-67-2)

*Brief Description* Main function of executable application

*Relation Type Related Element Mul. Note*

[Software](#page-32-1)

[Function](#page-66-3)

[Software](#page-35-4)

[Application](#page-67-2)

[tive Application](#page-32-1)

[level Application](#page-35-4)

[Proxies and Skele-](#page-67-3)

**Table 3.38: Implemented Proxies and Skeletons**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This artifact is the main function for one executable. It contains the

components inside the executable.

Consumed by [Integrate Software](#page-37-1) 1 One main function per executable

<span id="page-72-3"></span>**Table 3.39: Main Function**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The executable application, or just executable, can contain an arbitrary

— AUTOSAR CONFIDENTIAL —

*Brief Description* Executable application containing several software components

the functionality of the executable.

Platform::Adaptive Application::Work Products

<span id="page-72-2"></span>Platform::Adaptive Application::Work Products

Produced by [Implement Service](#page-67-3)

Consumed by [Build Executable](#page-67-2)

*Deliverable* **Main Function**

*Kind* Source Code

Produced by [Develop Adap-](#page-32-1)

Produced by [Develop Main](#page-66-3)

Produced by [Develop Platform-](#page-35-4)

Consumed by [Build Executable](#page-67-2)

*Deliverable* **Executable Application**

*Relation Type Related Element Mul. Note*

<span id="page-72-1"></span>**3.3.2.10 Executable Application**

*Kind* Executable

73 of 91

<span id="page-72-0"></span>**3.3.2.9 Main Function**

1 One executable is built

several times

of contracting. All network endpoints with corresponding IP address

<span id="page-73-5"></span><span id="page-73-4"></span>connections of machine

service discovery message exchange

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable application

1 One executable can be instantiated

0..\* Executables of deployed processes

*Relation Type Related Element Mul. Note*

[Application](#page-67-2)

[Manifest](#page-44-2)

[Cluster](#page-51-4)

<span id="page-73-2"></span>**3.4.1.1 Configure Network Connections of Machine**

*Task Definition* **Configure Network Connections of Machine**

are specified.

<span id="page-73-3"></span>**3.4.1.2 Configure Service Discovery Message Exchange**

*Task Definition* **Configure Service Discovery Message Exchange**

message exchange

*Relation Type Related Element Mul. Note*

messages are exchanged.

*Relation Type Related Element Mul. Note*

Produced by [Integrate Software](#page-37-1) 1 Software is integrated into one

Consumed by [Define Process](#page-80-4) 1 Executable to be instantiated

**Table 3.40: Executable Application**

This chapter contains the definition of work products and tasks, which are used for the

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks *Brief Description* Definition of all network endpoints with corresponding IP address. *Description* Define all network connections of a machine and their configuration out

Produces [Machine Manifest](#page-78-1) 0..1 Configuration settings of network

**Table 3.41: Configure Network Connections of Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks *Brief Description* Definition of ports and multicast IP addresses for service discovery

*Description* Define ports and multicast IP address over which the service discovery

— AUTOSAR CONFIDENTIAL —

Produces [Machine Manifest](#page-78-1) 0..1 Configuration settings of machine for

Produced by [Build Executable](#page-67-2)

Consumed by [Create Application](#page-44-2)

Consumed by [Create Software](#page-51-4)

<span id="page-73-0"></span>**3.4 Platform and Machine**

<span id="page-73-1"></span>**3.4.1 Tasks**

74 of 91

definition and configuration of a machine.

*Relation Type Related Element Mul. Note*

The reference to the performing role is given in [\[1\]](#page-6-0).

Tasks *Brief Description* Define a particular ECU's resources.

*Relation Type Related Element Mul. Note*

[Description](#page-76-2)

*Task Definition* **Describe Available HW Resources**

machine. *Relation Type Related Element Mul. Note*

[Description](#page-76-2)

Performed by System Engineer 1 Produces [ECU Resources](#page-76-2)

<span id="page-74-1"></span>**3.4.1.4 Describe Available HW Resources**

Consumes [ECU Resources](#page-76-2)

75 of 91

*Task Definition* **Define ECU Description**

<span id="page-74-0"></span>**3.4.1.3 Define ECU Description**

**Table 3.42: Configure Service Discovery Message Exchange**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define a particular ECU's resources by describing Hardware Elements,

PinGroups, connections between HW Pins.

**Table 3.43: Define ECU Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

Produces [Machine Manifest](#page-78-1) 0..1 Available hardware resources of machine

**Table 3.44: Describe Available HW Resources**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Description of available hardware resources for the machine *Description* Optional step for describing available hardware resources for the

1..\*

<span id="page-74-3"></span>pins, connections.The HW Elements are the main describing elements of an ECU,e.g processing units, memory, peripherals, sensors and actuators. HW Elements have a unique name and can be identified within the ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means, a hierarchical description of HW Elements can be created. HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HWPins are arranged. The detailed description can be done using the HW Pins.HW Connections are used to describe connection on several levels:connections between HW Elements, connections between HW

> <span id="page-74-2"></span>1 Definition of available HW resources for the machine based on the description of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

the ECU

<span id="page-75-0"></span>**3.4.1.5 Define Machine States**

*Task Definition* **Define Machine States**

<span id="page-75-1"></span>**3.4.1.6 Configure OS for Adaptive Platform**

*Brief Description* Define additional states of the machine

*Relation Type Related Element Mul. Note*

*Task Definition* **Configure OS for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[form](#page-79-3)

*Artifact* **Middleware Library Header Files**

*Brief Description* Header files of middleware libraries

*Relation Type Related Element Mul. Note*

development.

[Component](#page-65-2)

[Software](#page-35-4)

[level Application](#page-35-4)

Consumes [Operating System](#page-79-3)

<span id="page-75-3"></span>**3.4.2.1 Middleware Library Header Files**

*Kind* Source Code

Consumed by [Compile Software](#page-65-2)

Consumed by [Develop Platform-](#page-35-4)

<span id="page-75-2"></span>**3.4.2 Work Products**

76 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Define states of the machine. These states can later be used for

process per machine state.

Produces [Machine Manifest](#page-78-1) 0..1 States defined for the machine

**Table 3.45: Define Machine States**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Configure the operating system, e.g. the resource groups and the timer

**Table 3.46: Configure OS for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* Header files of middleware libraries, which are needed for application

— AUTOSAR CONFIDENTIAL —

*Brief Description* Configuration of the platform and the platform modules

granularity can be defined.

Produces [Machine Manifest](#page-78-1) 0..1 Configuration settings of OS

[for Adaptive Plat-](#page-79-3)

<span id="page-75-6"></span>defining a startup configuration and execution dependencies for a

<span id="page-75-5"></span>1 OS to be configured

<span id="page-75-4"></span>0..\* Library header files needed for compiling

0..\* Library header files needed for compiling the platform-level applications

the software components

<span id="page-76-3"></span><span id="page-76-2"></span>0..\* Libraries needed to build the executable

1 All resources which are available for the

1 Definition of available HW resources for the machine based on the description of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

*Artifact* **ECU Resources Description**

*Relation Type Related Element Mul. Note*

Description

[ure machine](#page-42-0)

[HW Resources](#page-74-2)

[scription](#page-74-3)

Topology

faces

[Application](#page-67-2)

The references to other tasks and work products are given in [\[1\]](#page-6-0).

Work products *Brief Description* Definition of the resources available on an ECU.

<span id="page-76-0"></span>**3.4.2.2 Middleware Libraries**

*Kind* Object Code

Consumed by [Build Executable](#page-67-2)

<span id="page-76-1"></span>**3.4.2.3 ECU Resources Description**

*Kind* AUTOSAR XML

Aggregated by Complete ECU

Produced by [Define ECU De-](#page-74-3)

Consumed by [Define and config-](#page-42-0)

Consumed by [Describe Available](#page-74-2)

Consumed by Define System

Consumed by Define BSW Inter-

77 of 91

*Artifact* **Middleware Libraries**

**Table 3.47: Middleware Library Header Files**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products *Brief Description* Middleware libraries that are needed in order to build the executable *Description* Object code of middleware libraries. These are linked together with

**Table 3.48: Middleware Libraries**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Definition of the resources available on an ECU. It mainly contains a

represented as a set of HwDescriptionEntity -s

1

1..\*

1..\*

0..1

— AUTOSAR CONFIDENTIAL —

ECU

the ECU

other object code in order to build an Executable Application.

description of hardware elements (like physical memory sections or peripherals, pins, hardware connections) which need to be referred by a software component or a basic software description. The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself. In the XML it is

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

0..1 Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mul. Note*

ponent

ecutable

Module

sources

nent Resources

Driver Component

sor or Actuator

Component

Abstraction Com-

0..1

0..1

0..1

0..\*

0..\*

**Table 3.49: ECU Resources Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This work product is a configured Adaptive Platform instance, i.e. a

Produced by [Set Up Machine](#page-49-5) 1 Machine is configured and software can

**Table 3.50: Configured Adaptive ECU**

— AUTOSAR CONFIDENTIAL —

<span id="page-77-2"></span>Platform::Machine Configuration::Work Products

configured machine, where software can be deployed on. The configuration settings are based on the Machine Manifest.

now be deployed

0..\* SW package will be deployed on one configured adaptive ECU

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Consumed by Define ECU

Consumed by Generate ECU Ex-

Consumed by Implement a BSW

Consumed by Measure Compo-

Consumed by Measure Re-

Consumed by Define Complex

Consumed by Define VFB Sen-

<span id="page-77-0"></span>**3.4.2.4 Configured Adaptive ECU**

*Kind* Custom

<span id="page-77-1"></span>**3.4.2.5 Machine Manifest**

78 of 91

Consumed by [Create Software](#page-51-4)

Use meta model element HwElement 1

*Deliverable* **Configured Adaptive ECU**

*Brief Description* Configured Adaptive Platform instance

*Relation Type Related Element Mul. Note*

[Cluster](#page-51-4)

Consumed by Extend Topology 0..1

1 The machine manifest describes all the configuration settings for one machine

0..1 Configuration settings of network connections of machine

0..1 Configuration settings of machine for

service discovery message exchange

0..1 Available hardware resources of machine

1 Instantiation is defined on one specific

1 Execution dependencies are defined per

1 Startup configuration is defined per machine mode given in the Machine

1 Service instances will be mapped to

1 Description of machine that the service instances shall be mapped to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1 Configuration settings of OS

0..1 States defined for the machine

machine

Manifest

machine

the machine

machine mode.

*Deliverable* **Machine Manifest**

*Kind* AUTOSAR XML

Produced by [Define and config-](#page-42-0)

Produced by [Configure Network](#page-73-4)

Produced by [Configure OS for](#page-75-5)

Produced by [Configure Service](#page-73-5)

Produced by [Define Machine S-](#page-75-6)

Produced by [Describe Available](#page-74-2)

Consumed by [Create Application](#page-44-2)

Consumed by [Define Execution](#page-81-3)

Consumed by [Define Startup](#page-80-5)

Consumed by [Define and Con-](#page-47-1)

Consumed by [Map Service In-](#page-85-3)

<span id="page-78-0"></span>**3.4.2.6 Platform Object Code**

79 of 91

*Brief Description* Configuration of the machine

*Relation Type Related Element Mul. Note*

[ure machine](#page-42-0)

[Machine](#page-73-4)

[tates](#page-75-6)

[Manifest](#page-44-2)

[stances](#page-47-1)

[Connections of](#page-73-4)

[Adaptive Platform](#page-75-5)

[Discovery Mes](#page-73-5)[sage Exchange](#page-73-5)

[HW Resources](#page-74-2)

[Dependencies](#page-81-3)

[Configuration](#page-80-5)

[figure Service In-](#page-47-1)

[stance to Machine](#page-85-3)

Consumed by [Set Up Machine](#page-49-5) 1 Containing all configuration settings for

**Table 3.51: Machine Manifest**

— AUTOSAR CONFIDENTIAL —

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of deployment content for the configuration of the machine,

<span id="page-78-1"></span>Platform::Machine Configuration::Work Products

independent of any service instances or applications.

*Deliverable* **Platform Object Code**

*Kind* Object Code

Produced by [Develop Platform-](#page-35-4)

Consumed by [Build Executable](#page-67-2)

*Kind* Source Code

Produced by [Select OS Distribu-](#page-41-4)

Consumed by [Configure OS for](#page-75-5)

Consumed by [Define and config-](#page-42-0)

<span id="page-79-1"></span>**3.5 Application Manifest**

creating the application manifest.

80 of 91

*Brief Description* Object code of platform-level software

*Relation Type Related Element Mul. Note*

[Software](#page-35-4)

[Application](#page-67-2)

*Deliverable* **Operating System for Adaptive Platform**

*Brief Description* Operating System for the Adaptive Platform

[Adaptive Platform](#page-75-5)

Consumed by [Set Up Machine](#page-49-5) 1 OS to be installed on machine

**Table 3.53: Operating System for Adaptive Platform**

This chapter contains the definition of work products and tasks, which are used for

— AUTOSAR CONFIDENTIAL —

[ure machine](#page-42-0)

*Relation Type Related Element Mul. Note*

[tion](#page-41-4)

<span id="page-79-0"></span>**3.4.2.7 Operating System for Adaptive Platform**

[level Application](#page-35-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* This is the object code of platform modules. It might be based on

build the executable application.

Consumed by [Integrate Software](#page-37-1) 0..\* Object code for platform-level executable

**Table 3.52: Platform Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* The operating system for the Adaptive Platform is a platform module,

for configuring and setting up the machine.

<span id="page-79-2"></span>standardized service interfaces, as e.g. for the Adaptive Diagnostic Manager, where part of the platform module has been implemented in terms of a software component. Alternatively, the implementation is not based on software components and hence pure platform object code (as e.g. Execution Management). A main function is needed in order to

1..\* Object code of platform module

<span id="page-79-3"></span>one executable

which does not have an Application Manifest and therefore does not follow the workflow of platform-level applications. The OS is the basis

1 Selected OS distribution

1 OS to be configured

1 OS to be configured

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Platform modules to be linked together to

<span id="page-80-0"></span>**3.5.1 Tasks**

<span id="page-80-1"></span>**3.5.1.1 Define Process**

*Task Definition* **Define Process**

Consumes [Executable Appli-](#page-72-3)

<span id="page-80-2"></span>**3.5.1.2 Define Startup Configuration**

Produces [Mode-dependent](#page-82-3)

<span id="page-80-3"></span>**3.5.1.3 Define Execution Dependencies**

81 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Application Manifest::Tasks

Produces [Process](#page-82-2) 1..\* Different instantiation of executables can

**Table 3.54: Define Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Application Manifest::Tasks

*Description* Define the startup configuration for one process per machine mode.

Consumes [Process](#page-82-2) 1 Startup configuration to be defined for

**Table 3.55: Define Startup Configuration**

— AUTOSAR CONFIDENTIAL —

Consumes [Machine Manifest](#page-78-1) 1 Startup configuration is defined per

<span id="page-80-4"></span>instantiated several times (e.g. with different startup parameters)

1 Executable to be instantiated

<span id="page-80-5"></span>result in different processes.

machine mode given in the Machine

1..\* Startup configuration of a process for

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Manifest

process

each mode

*Brief Description* Define a process as an instantiation of an executable

*Relation Type Related Element Mul. Note*

[cation](#page-72-3)

*Task Definition* **Define Startup Configuration**

*Relation Type Related Element Mul. Note*

[tion](#page-82-3)

*Brief Description* Define the startup configuration for one process

[Startup Configura-](#page-82-3)

*Description* Define the instantiation of executables. An executable can be

resulting in different processes.

*Task Definition* **Define Execution Dependencies**

*Relation Type Related Element Mul. Note*

[tion](#page-82-3)

Produces [Mode-dependent](#page-82-3)

<span id="page-81-0"></span>**3.5.2 Work Products**

<span id="page-81-1"></span>**3.5.2.1 Application Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Application Manifest::Tasks

*Description* Define the execution dependencies for one process to other processes

be launched before this process is started.

Consumes [Machine Manifest](#page-78-1) 1 Execution dependencies are defined per

Consumes [Process](#page-82-2) 1 Execution dependencies defined for one

**Table 3.56: Define Execution Dependencies**

Application Manifest

«nesting» «nesting»

**Figure 3.1: Structure of Deliverable [Application Manifest](#page-81-2)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

Platform::Application Manifest::Work Products

*Description* The application manifest defines the process with all its properties. It is

— AUTOSAR CONFIDENTIAL —

per machine mode. Referencing other processes means that they shall

<span id="page-81-3"></span>machine mode.

1..\* Execution dependencies of a process for

process

<span id="page-81-2"></span>Mode-dependent Startup Configuration

defined for a specific machine by referencing its modes in the startup configuration. One application manifest is defined per process.

1 For each process the startup

Application Manifest

configuration can be defined in the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

each mode

*Brief Description* Define execution dependencies to other processes

[Startup Configura-](#page-82-3)

Process

*Brief Description* Definition of a process and all its properties

[Startup Configura-](#page-82-3)

*Relation Type Related Element Mul. Note*

[tion](#page-82-3)

*Deliverable* **Application Manifest**

*Kind* AUTOSAR XML

Aggregates [Mode-dependent](#page-82-3)

82 of 91

Application Manifest

executable

references an executable. It is the unit of deployment on the AUTOSAR

process

<span id="page-82-3"></span>process

each mode

each mode

1..\* One application manifest per instantiated

0..\* Several processes can be deployed

result in different processes.

1 Execution dependencies defined for one

1 Startup configuration to be defined for

1..\* Execution dependencies of a process for

1..\* Startup configuration of a process for

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[Manifest](#page-44-2)

[Cluster](#page-51-4)

*Brief Description* Instantiation of an executable

*Relation Type Related Element Mul. Note*

[Dependencies](#page-81-3)

[Configuration](#page-80-5)

*Artifact* **Mode-dependent Startup Configuration**

Produced by [Create Application](#page-44-2)

Consumed by [Create Software](#page-51-4)

*Artifact* **Process**

*Kind* AUTOSAR XML

Consumed by [Define Execution](#page-81-3)

Consumed by [Define Startup](#page-80-5)

*Kind* AUTOSAR XML

Produced by [Define Execution](#page-81-3)

Produced by [Define Startup](#page-80-5)

83 of 91

<span id="page-82-1"></span>**3.5.2.3 Mode-dependent Startup Configuration**

*Brief Description* Startup configuration of a process

mode.

*Relation Type Related Element Mul. Note*

[Dependencies](#page-81-3)

[Configuration](#page-80-5)

<span id="page-82-0"></span>**3.5.2.2 Process**

Aggregates [Process](#page-82-2) 1 The process is defined via the

**Table 3.57: Application Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The process is the top-level element of the Application Manifest and

Produced by [Define Process](#page-80-4) 1..\* Different instantiation of executables can

**Table 3.58: Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Startup configuration for one process and depending on the machine

**Table 3.59: Mode-dependent Startup Configuration**

— AUTOSAR CONFIDENTIAL —

Platform::Application Manifest::Work Products

<span id="page-82-2"></span>Platform::Application Manifest::Work Products

adaptive platform and refers to a POSIX process.

This chapter contains the definition of work products and tasks necessary for instanti-

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

> <span id="page-83-4"></span>configure the binding of a service interface to this transport layer. For all elements of the service interface, i.e., events, methods and fields,

For SOME/IP, an identifier for the service interface is defined. This ID needs to be uniquely defined system-wide and is send as service ID in SOME/IP service discovery messages. In addition, message IDs and SOME/IP event groups for a logical grouping of events are defined. The IDs for messages and event groups need to be uniquely defined in

The User Defined service interface deployment can e.g. be used

The responsibility of the configuration of service interface deployment

service interface

1 Deployment is configured for each

1 Configuration of binding of a service interface to a transport layer

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

the context of the enclosing SomeipServiceInterface.

*Brief Description* Configure the binding of a Service Interface to a transport layer *Description* Define the transport layer (e.g. SOME/IP or User Defined) and

the deployment is configured.

machine local IPC communication.

lies with the system responsible.

**Table 3.60: Configure Service Interface Deployment**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Description](#page-56-0)

[face Deployment](#page-86-2) [Configuration](#page-86-2)

Consumes [Service Interface](#page-56-0)

Produces [Service Inter-](#page-86-2)

<span id="page-83-3"></span>**3.6.1.2 Define and Configure Service Instance**

<span id="page-83-0"></span>**3.6 Service Instance**

<span id="page-83-2"></span>**3.6.1.1 Configure Service Interface Deployment**

*Task Definition* **Configure Service Interface Deployment**

ating the services.

<span id="page-83-1"></span>**3.6.1 Tasks**

84 of 91

*Task Definition* **Define and Configure Service Instance**

integrator. *Relation Type Related Element Mul. Note*

> [face Deployment](#page-86-2) [Configuration](#page-86-2)

**Table 3.61: Define and Configure Service Instance**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

(SomeipSdServerServiceInstanceConfig,

(SomeipSdClientServiceInstanceConfig,

**Table 3.62: Define SOME/IP Timing**

— AUTOSAR CONFIDENTIAL —

SomeipSdServerEventTimingConfig) and the client

only necessary if communication via SOME/IP is used.

*Brief Description* Define the timing for SOME/IP for the server and the client

[Configuration](#page-86-3)

Consumes [Service Inter-](#page-86-2)

Produces [Service Instance](#page-86-3)

*Task Definition* **Define SOME/IP Timing**

*Description* Define SOME/IP timing for the server

*Relation Type Related Element Mul. Note*

[Configuration](#page-86-3)

[Manifest](#page-87-4)

<span id="page-84-1"></span>**3.6.1.4 Map Service Instance to Port Prototype**

Consumes [Service Instance](#page-86-3)

Produces [Service Instance](#page-87-4)

85 of 91

<span id="page-84-0"></span>**3.6.1.3 Define SOME/IP timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks *Brief Description* Define the service instances and configure their search or offer criteria *Description* Define service instances. A service interface can be instantiated

> <span id="page-84-3"></span>several times for different purposes resulting in several service instances. There can be provided service instances (server) if the functionality of a service interface is provided, and there can be required service instances (client) in case a service is required.

Configure search criteria for required service instances and offer criteria for provided service instances. For search criteria in SOME/IP, the required service instance IDs and required service interface version needs to be defined. Also, required event groups can be specified. For offer criteria in SOME/IP, the provided service instance IDs need to defined. The instance IDs need to be defined system-wide.

The responsibility of the configuration of service instances has the

defined

<span id="page-84-2"></span>defined

SomeipSdClientEventGroupTimingConfig). This task is optional and

defined

1 Timing for service instances to be

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Timing for service instances contributes to Service Instance Manifest

1 Instances of service interfaces to be

1..\* Service instances and their configuration

<span id="page-85-4"></span>1 Service instances to be mapped to port

1 Mapping contributes to Service Instance

1 In case the service instances are mapped to ports of a software

*Task Definition* **Map Service Instance to Port Prototype**

instances). *Relation Type Related Element Mul. Note*

[Configuration](#page-86-3)

[form](#page-69-3)

[Manifest](#page-87-4)

*Task Definition* **Map Service Instance to Machine**

defined. *Relation Type Related Element Mul. Note*

[Configuration](#page-86-3)

[Manifest](#page-87-4)

<span id="page-85-2"></span>**3.6.2.1 Service Interface Deployment Configuration**

*Brief Description* Define mapping of service instance to machine

[nent Description](#page-69-3) [for Adaptive Plat-](#page-69-3)

Consumes [Service Instance](#page-86-3)

Consumes [Software Compo-](#page-69-3)

Produces [Service Instance](#page-87-4)

<span id="page-85-0"></span>**3.6.1.5 Map Service Instance to Machine**

Consumes [Service Instance](#page-86-3)

Produces [Service Instance](#page-87-4)

<span id="page-85-1"></span>**3.6.2 Work Products**

86 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

**Table 3.63: Map Service Instance to Port Prototype**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

*Description* Map service instance to a machine via a communication connector

Consumes [Machine Manifest](#page-78-1) 1 Description of machine that the service

**Table 3.64: Map Service Instance to Machine**

— AUTOSAR CONFIDENTIAL —

ServiceInstanceToPortPrototypeMapping. This mapping is needed in order to ensure a unique relationship between all local service instances within the application (represented by software component ports) and the service instances on the network (e.g. SOME/IP service

prototypes

component

<span id="page-85-3"></span>Manifest

using the ServiceInstanceToMachineMapping. This allows to configure the communication without any assumptions on the applications. For SOME/IP, IP and TP configuration for the client and the server are

machine

Manifest

instances shall be mapped to

1 Service instances to be mapped to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Mapping contributes to Service Instance

*Brief Description* Define mapping of service instance to a port prototype

*Description* Map service instance to a software component port using the

<span id="page-86-2"></span>1 Configuration of binding of a service interface to a transport layer

1 Instances of service interfaces to be

1..\* Service instances and their configuration

1 Timing for service instances to be

1 Service instances to be mapped to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Service instances to be mapped to port

*Deliverable* **Service Interface Deployment Configuration**

*Brief Description* Deployment configuration for a service interface

[vice Interface](#page-83-4) [Deployment](#page-83-4)

[figure Service In-](#page-84-3)

*Brief Description* Definition and configuration of the service instances

[figure Service In-](#page-84-3)

[stance to Machine](#page-85-3)

[stance to Port Pro-](#page-85-4)

**Table 3.66: Service Instance Configuration**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[stance](#page-84-3)

*Artifact* **Service Instance Configuration**

specified.

*Relation Type Related Element Mul. Note*

[stance](#page-84-3)

[Timing](#page-84-2)

[totype](#page-85-4)

*Kind* AUTOSAR XML

Produced by [Configure Ser-](#page-83-4)

Consumed by [Define and Con-](#page-84-3)

<span id="page-86-0"></span>**3.6.2.2 Service Instance Configuration**

*Kind* AUTOSAR XML

Produced by [Define and Con-](#page-84-3)

Consumed by [Define SOME/IP](#page-84-2)

Consumed by [Map Service In-](#page-85-3)

Consumed by [Map Service In-](#page-85-4)

<span id="page-86-1"></span>**3.6.2.3 Service Instance Manifest**

87 of 91

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of deployment configuration with respect to a transport

message IDs and event groups are defined.

**Table 3.65: Service Interface Deployment Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Required as well as provided service instances are defined and

Platform::Service Instance Manifest::Work Products

configured. For the configuration, the search criteria for required service instances and offer criteria for provided service instances are

defined

defined

machine

prototypes

Platform::Service Instance Manifest::Work Products

layer for a service interface. For SOME/IP, service interface ID,

<span id="page-86-3"></span>defined

1 Timing for service instances contributes to Service Instance Manifest

1 Mapping contributes to Service Instance

1 Mapping contributes to Service Instance

1..\* Contains all configuration settings for the service instance on a specific machine

0..\* Several service instances can be

*Deliverable* **Service Instance Manifest**

*Relation Type Related Element Mul. Note*

[Timing](#page-84-2)

[totype](#page-85-4)

[stances](#page-47-1)

[Cluster](#page-51-4)

*Kind* AUTOSAR XML

Produced by [Define SOME/IP](#page-84-2)

Produced by [Map Service In-](#page-85-3)

Produced by [Map Service In-](#page-85-4)

Produced by [Define and Con-](#page-47-1)

Consumed by [Create Software](#page-51-4)

<span id="page-87-1"></span>**3.7 Deployment**

the Software Package.

<span id="page-87-2"></span>**3.7.1 Work Products**

<span id="page-87-3"></span>**3.7.1.1 SoftwareCluster**

*Deliverable* **SoftwareCluster**

*Kind* Custom

88 of 91

*Relation Type Related Element Mul. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Definition of a service instance with its configuration for the service

**Table 3.67: Service Instance Manifest**

This chapter contains the definition of work products and tasks necessary for deploying

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

are identifiable by a unique number.

*Description* A SoftwareCluster is a container and the "atomic" entity for deployment

cases, however, a SoftwareCluster may contain

— AUTOSAR CONFIDENTIAL —

*Brief Description* Atomic container to deploy software artifacts to a machine

component ports is specified.

*Brief Description* Definition and configuration of a service instance

[stance to Machine](#page-85-3)

[stance to Port Pro-](#page-85-4)

[figure Service In-](#page-47-1)

<span id="page-87-4"></span>Platform::Service Instance Manifest::Work Products

discovery. The mapping of the service instances to the machine is defined. Optionally, the mapping of service instances to the software

Manifest

Manifest

deployed

<span id="page-87-0"></span>as well as for automotive diagnosis. In this respect, SoftwareClusters

The SoftwareCluster may be empty in extreme cases. For its main use-

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AdaptiveAutosarApplication(s), Application Manifest(s), Service Instance Manifest(s), theMachine Manifest and other artifacts.

1 SoftwareCluster as atomic entity for

1 Deploy software on machine by means of

deployment defined

SoftwareCluster

*Relation Type Related Element Mul. Note*

[Cluster](#page-51-4)

[Cluster](#page-52-1)

**Table 3.68: SoftwareCluster**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Produced by [Create Software](#page-51-4)

Consumed by [Deploy Software](#page-52-1)

89 of 91

<span id="page-89-0"></span>**A Change History**

**Number Heading**

**Number Heading**

**Number Heading**

90 of 91

<span id="page-89-1"></span>**A.1 Change History for AP 17-10**

<span id="page-89-2"></span>**A.1.1 Added Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00203\]](#page-14-1) Provide views of subsystems

machines

<span id="page-89-3"></span>**A.1.2 Changed Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00001\]](#page-15-0) Description of the services in a system

[\[TR\\_AMETH\\_00006\]](#page-19-3) Deployment of the application software [\[TR\\_AMETH\\_00032\]](#page-51-3) Deploying the Software Package

[\[TR\\_AMETH\\_00209\]](#page-28-1) Define a signal-based ServiceInterface

[\[TR\\_AMETH\\_00204\]](#page-16-0) Develop the System

[\[TR\\_AMETH\\_00206\]](#page-50-4) Create SoftwareCluster

[\[TR\\_AMETH\\_00210\]](#page-28-2) Map signals to services

[\[TR\\_AMETH\\_00102\]](#page-8-4) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-17-0) Development of the software

<span id="page-89-4"></span>**A.1.3 Deleted Specification Items in AP 17-10**

<span id="page-89-5"></span>**A.2 Change History for AP 17-03**

<span id="page-89-6"></span>**A.2.1 Added Specification Items in AP 17-03**

tive Platform [\[TR\\_AMETH\\_00201\]](#page-13-1) Develop a Function Architecture

[\[TR\\_AMETH\\_00202\]](#page-14-0) Develop a Common Software Architecture

[\[TR\\_AMETH\\_00205\]](#page-18-0) Integrate Software to form AdaptiveAutosarApplications

[\[TR\\_AMETH\\_00208\]](#page-26-0) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00100\]](#page-7-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-8-3) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00033\]](#page-46-2) Mapping of Service Instances to Port Prototypes

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00200\]](#page-12-5) Domains of development utilized for the methodology of the AUTOSAR Adap-

[\[TR\\_AMETH\\_00207\]](#page-15-1) Design communication between Classic Platform ECUs and Adaptive Platform

**Table A.1: Added specification items in AP 17-10**

**Table A.2: Changed specification items in AP 17-10**

**Table A.3: Deleted specification items in AP 17-10**

— AUTOSAR CONFIDENTIAL —

**Number Heading**

[\[TR\\_AMETH\\_00102\]](#page-8-4) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-17-0) Development of the software [\[TR\\_AMETH\\_00003\]](#page-19-0) Configuration of the machine

[\[TR\\_AMETH\\_00010\]](#page-31-8) Application-level Software

[\[TR\\_AMETH\\_00011\]](#page-31-9) Design of the software components

[\[TR\\_AMETH\\_00016\]](#page-36-4) Development of serialization properties

[\[TR\\_AMETH\\_00022\]](#page-41-2) Definition of machine states and resources [\[TR\\_AMETH\\_00023\]](#page-41-3) Configuration of the operating system

[\[TR\\_AMETH\\_00028\]](#page-46-4) Configuration of Service Instances [\[TR\\_AMETH\\_00029\]](#page-46-1) Deployment of Service Instances

[\[TR\\_AMETH\\_00032\]](#page-51-3) Deploying the Software Package

<span id="page-90-0"></span>**A.2.2 Changed Specification Items in AP 17-03**

<span id="page-90-1"></span>**A.2.3 Deleted Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00031\]](#page-49-4) Setting up the machine

[\[TR\\_AMETH\\_00035\]](#page-35-3) Platform-level Software

N/A

N/A

91 of 91

[\[TR\\_AMETH\\_00024\]](#page-43-3) Instantiation of [Executable Application](#page-72-3) [\[TR\\_AMETH\\_00025\]](#page-43-4) Defintion of startup behavior of a process [\[TR\\_AMETH\\_00026\]](#page-44-1) Defintion of [Application Manifest](#page-81-2) [\[TR\\_AMETH\\_00027\]](#page-46-3) Configuration of Service Interface Deployment

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00033\]](#page-46-2) Mapping of Service Instances to Application Endpoints

[\[TR\\_AMETH\\_00034\]](#page-40-3) Selecting the [Operating System for Adaptive Platform](#page-79-3)

**Table A.4: Added specification items in AP 17-03**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00100\]](#page-7-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-8-3) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00001\]](#page-15-0) Description of the services in a system

[\[TR\\_AMETH\\_00004\]](#page-19-1) Creation of the [Application Manifest](#page-81-2) [\[TR\\_AMETH\\_00005\]](#page-19-2) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-19-3) Deployment of the application software

[\[TR\\_AMETH\\_00007\]](#page-23-4) Definition of data types for the Adaptive Platform

[\[TR\\_AMETH\\_00012\]](#page-31-5) Generation of the header files for service interface [\[TR\\_AMETH\\_00013\]](#page-31-4) Implementation and compilation of software components

[\[TR\\_AMETH\\_00017\]](#page-36-6) Implementation of service proxies and skeletons [\[TR\\_AMETH\\_00018\]](#page-36-5) Building the [Executable Application](#page-72-3) [\[TR\\_AMETH\\_00019\]](#page-40-2) Description of the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-35-2) Development of Platform Software

[\[TR\\_AMETH\\_00021\]](#page-41-1) Configuration of network communication for machine

[\[TR\\_AMETH\\_00008\]](#page-23-5) Definition of service interfaces for the Adaptive Platform [\[TR\\_AMETH\\_00009\]](#page-23-6) Aggregating service interfaces for reducing the bus load

[\[TR\\_AMETH\\_00014\]](#page-31-6) Development with knowledge of the [Build Chain Configuration](#page-69-2) [\[TR\\_AMETH\\_00015\]](#page-31-7) Development without knowledge of the [Build Chain Configuration](#page-69-2)