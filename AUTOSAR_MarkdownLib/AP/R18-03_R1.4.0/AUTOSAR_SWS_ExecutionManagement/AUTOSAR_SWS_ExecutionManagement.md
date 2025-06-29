**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 721

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 91

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Deterministic Execution • Resource Limitation • State Management

Management

execution

• Initial release

• Fault Tolerance elaboration

• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Resource limitation and deterministic

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 91

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[7.1 Technical Overview](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Terms](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Application](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.3 Adaptive Application](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.4 Executable](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.5 Process](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.6 Application Manifest](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.7 Machine Manifest](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.8 Manifest format](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Execution Management Responsibilities](#page-19-0) . . . . . . . . . . . . . . . . . 20 [7.3 Process Lifecycle Management](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Process States](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.2 Startup and Shutdown](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2.1 Ordering](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2.2 Arguments](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.3 Startup Sequence](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.3.1 Execution Dependency](#page-24-0) . . . . . . . . . . . . . . . . . 25

[7.4 State Management](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.1 Overview](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.2 Application State](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.3 Machine State](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[4.1 Known limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Platform dependencies](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Operating System Interface](#page-10-2) . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Persistency](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Other dependencies](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Related standards and norms](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Related specification](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 What is Execution Management?](#page-5-1) . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-5-2) . . . . . . . . . . . . 6

**Table of Contents**

3 of 91

[7.4.3.1 Startup](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.3.2 Shutdown](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.3.3 Restart](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.4 Function Group State](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.5 State Management Architecture](#page-36-0) . . . . . . . . . . . . . . . . 37 [7.4.5.1 State Management](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.4.5.2 State Interaction](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.4.6 State Change](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.4.7 State Information](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5 Application Recovery Actions](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.1 Overview](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.2 Recovery Actions](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.2.1 Restart Process](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [7.5.2.2 Override State](#page-46-1) . . . . . . . . . . . . . . . . . . . . . 47

[7.6 Deterministic Execution](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.6.1 Determinism](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.6.1.1 Time Determinism](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [7.6.1.2 Data Determinism](#page-48-1) . . . . . . . . . . . . . . . . . . . 49 [7.6.1.3 Full Determinism](#page-48-2) . . . . . . . . . . . . . . . . . . . . 49 [7.6.2 Redundant Deterministic Execution](#page-49-0) . . . . . . . . . . . . . . 50 [7.6.3 Cyclic Deterministic Execution](#page-52-0) . . . . . . . . . . . . . . . . . 53 [7.6.3.1 Control of Cyclic Execution](#page-53-0) . . . . . . . . . . . . . . 54 [7.6.3.2 Worker Pool](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6.3.3 Random Numbers](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [7.6.3.4 Time Stamps](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [7.6.3.5 Real-Time Resources](#page-56-0) . . . . . . . . . . . . . . . . . 57

[7.6.3.6 Guidelines for implementation of deterministic user](#page-59-0)

[7.7 Resource Limitation](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.7.1 Resource Configuration](#page-61-1) . . . . . . . . . . . . . . . . . . . . . 62 [7.7.2 Resource Monitoring](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . 64 [7.7.3 Application-level Resource configuration](#page-64-0) . . . . . . . . . . . 65 [7.7.3.1 CPU Usage](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . 65 [7.7.3.2 Core Affinity](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . 65 [7.7.3.3 Scheduling Policy](#page-64-3) . . . . . . . . . . . . . . . . . . . . 65 [7.7.3.4 Memory Budget and Monitoring](#page-65-0) . . . . . . . . . . . . 66

[7.8 Fault Tolerance](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.8.1 Introduction](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.8.2 Scope](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.8.3 Threat Model](#page-67-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.9 Handling of Application Manifest](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [7.9.1 Overview](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.9.2 Execution Dependency](#page-69-2) . . . . . . . . . . . . . . . . . . . . . 70 [7.9.3 Application Arguments](#page-69-3) . . . . . . . . . . . . . . . . . . . . . 70 [7.9.4 Machine State and Function Group State](#page-69-4) . . . . . . . . . . . 70

— AUTOSAR CONFIDENTIAL —

4 of 91

[7.6.3.7 Implementation of Worker Pool users](#page-59-1) . . . . . . . . . 60

[process](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[7.9.5 Scheduling Policy](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.9.6 Scheduling Priority](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.9.7 Application Binary Name](#page-71-0) . . . . . . . . . . . . . . . . . . . . 72

[8 API specification](#page-72-0) 73

[9 Service Interfaces](#page-80-0) 81

[A Not applicable requirements](#page-82-0) 83

[B Mentioned Class Tables](#page-82-1) 83

[C Interfaces to other Functional Clusters \(informative\)](#page-86-0) 87

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

5 of 91

[C.1 Overview](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [C.2 Interface Tables](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [C.2.1 State Transition Request](#page-87-1) . . . . . . . . . . . . . . . . . . . . 88 [C.2.2 State Override Request](#page-88-0) . . . . . . . . . . . . . . . . . . . . . 89 [C.2.3 Provide State Information](#page-89-0) . . . . . . . . . . . . . . . . . . . . 90 [C.2.4 Process Restart Request](#page-89-1) . . . . . . . . . . . . . . . . . . . . 90

[9.1 Service Type definitions](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.1 StateStatusType](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.2 State Management Interface](#page-80-3) . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.2.1 Methods](#page-80-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.2.2 Events](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82

[8.1 Type definitions](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.1.1 ApplicationState](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.1.2 ApplicationReturnType](#page-72-3) . . . . . . . . . . . . . . . . . . . . . 73 [8.1.3 ActivationReturnType](#page-72-4) . . . . . . . . . . . . . . . . . . . . . . 73 [8.1.4 ActivationTimeStampReturnType](#page-73-0) . . . . . . . . . . . . . . . . 74 [8.2 Class definitions](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.2.1 ApplicationClient class](#page-73-2) . . . . . . . . . . . . . . . . . . . . . 74 [8.2.1.1 ApplicationClient::ApplicationClient](#page-74-0) . . . . . . . . . . 75 [8.2.1.2 ApplicationClient::~ApplicationClient](#page-74-1) . . . . . . . . . 75 [8.2.1.3 ApplicationClient::ReportApplicationState](#page-74-2) . . . . . . 75 [8.2.2 DeterministicClient class](#page-75-0) . . . . . . . . . . . . . . . . . . . . 76 [8.2.2.1 DeterministicClient::DeterministicClient](#page-75-1) . . . . . . . 76 [8.2.2.2 DeterministicClient::~DeterministicClient](#page-75-2) . . . . . . . 76 [8.2.2.3 DeterministicClient::WaitForNextActivation](#page-76-0) . . . . . . 77 [8.2.2.4 DeterministicClient::RunWorkerPool](#page-76-1) . . . . . . . . . 77 [8.2.2.5 DeterministicClient::GetRandom](#page-77-0) . . . . . . . . . . . 78 [8.2.2.6 DeterministicClient::GetActivationTime](#page-78-0) . . . . . . . . 79 [8.2.2.7 DeterministicClient::GetNextActivationTime](#page-78-1) . . . . . 79

<span id="page-5-0"></span>**1 Introduction and functional overview**

tional cluster within the Adaptive Platform Foundation.

System to perform run-time scheduling of Applications.

<span id="page-5-1"></span>**1.1 What is Execution Management?**

face (*API*). The inter-functional cluster API is described in Appendix [C.](#page-86-0)

Adaptive Platform.

tive Platform.

6 of 91

in Appendix [C](#page-86-0) which is not part of ARA.

This document is the software specification of the [Execution Management](#page-7-1) func-

[Execution Management](#page-7-1) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of Applications. [Execution Management](#page-7-1) works with, and configures, the Operating

Chapter [7](#page-13-0) describes how [Execution Management](#page-7-1) concepts are realized within the

Chapter [8](#page-72-0) documents the [Execution Management](#page-7-1) Application Programming Inter-

[Execution Management](#page-7-1) is the functional cluster within the Adaptive Platform Foundation that is responsible for platform initialization and the startup and shutdown of Applications. It performs these tasks using information contained within one or

The [Execution Management](#page-7-1) functional cluster is part of the Adaptive Platform. However, the Adaptive Platform is usually not exclusively used within a single AUTOSAR System as the vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform*. The System design for the entire vehicle will therefore cover both ECUs built using that as well as Machines using the Adap-

The set of programming interfaces to the Adaptive Applications is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include those of [Execution Management](#page-7-1) specified in Chapter [8.](#page-72-0) Note that APIs accessed by Adaptive Platform applications use the inter-functional cluster API is described

[Execution Management](#page-7-1), in common with other Applications is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-7-1) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and Adaptive Applications. The launching order is derived by [Execution Management](#page-7-1) according to the specification defined in this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

more Manifest files such as when and how Executables should be started.

<span id="page-5-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

document to ensure proper startup of the Adaptive Platform.

The Adaptive AUTOSAR Services are provided via mechanisms provided by the Communication Management functional cluster [\[1\]](#page-8-4) of the Adaptive Platform Foundation. In order to use the Adaptive AUTOSAR Services, the functional clusters in the Foundation must be properly initialized beforehand. Please refer to the respective

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

specifications regarding more information on Communication Management.

7 of 91

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

**Term Description**

<span id="page-7-1"></span>Execution Management

<span id="page-7-2"></span>State Management

<span id="page-7-3"></span>Machine State

8 of 91

<span id="page-7-4"></span>Function Group State

All technical terms used throughout this document – except the ones listed here – can

Process A process is a loaded instance of an Executable to be executed

<span id="page-7-5"></span>Execution Dependency Dependencies between Executable instances can be config-

ured to define a sequence for starting and terminating them.

The element of the Adaptive Platform responsible for the ordered startup and shutdown of the Adaptive Platform and

The element of the [Execution Management](#page-7-1) defining modes of operation for Adaptive Platform. It allows flexible definition of functions which are active on the platform at any given time. Architecture and functionality of State Management are still under dicussion. State Management will be covered by a new functional

The element of the [State Management](#page-7-2) which characterize the current status of the machine. It defines a set of active Applications for any certain situation. The set of [Machine](#page-7-3) [States](#page-7-3) is machine specific and it will be deployed in the Machine Manifest. [Machine States](#page-7-3) are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-

The element of [State Management](#page-7-2) that characterizes the current status of a set of (functionally coherent) user-level Applications. The set of Function Groups and their [Function](#page-7-4) [Group States](#page-7-4) is machine specific and are deployed as part of

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are reproducible, assuming a given initial internal state.

be found in the official [\[2\]](#page-8-5) AUTOSAR Glossary or [\[3\]](#page-8-6) TPS Manifest Specification.

on a Machine.

the Applications.

cluster in a later release.

the Machine Manifest. Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

**Table 2.1: Technical Terms**

— AUTOSAR CONFIDENTIAL —

level processes.

a given deadline.

Full Determinism Combination of Time and Data Determinism.

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-4"></span>[1] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-8-7"></span>[4] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

<span id="page-8-8"></span>[5] Requirements on Operating System Interface AUTOSAR\_RS\_OperatingSystemInterface

AUTOSAR\_SWS\_CommunicationManagement

The main documents that serve as input for the specification of the [Execution Man-](#page-7-1)

<span id="page-8-11"></span>[8] Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, 'Basic Concepts and Taxonomy of Dependable and Secure Computing', IEEE Transactions on Dependable and Secure Computing, Vol. 1, No. 1, January-March 2004

<span id="page-8-12"></span>[9] Standard for Information Technology–Portable Operating System Interface

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-8-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-8-9"></span>[6] Requirements on Persistency AUTOSAR\_RS\_Persistency

<span id="page-8-10"></span>[7] Methodology for Adaptive Platform

AUTOSAR\_TR\_AdaptiveMethodology

(POSIX(R)) Base Specifications, Issue 7

<span id="page-8-2"></span>**3.2 Related standards and norms**

<span id="page-8-3"></span>**3.3 Related specification**

See chapter [3.1.](#page-8-1)

See chapter [3.1.](#page-8-1)

9 of 91

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-8-6"></span>[3] Specification of Manifest

[agement](#page-7-1) are:

<span id="page-8-5"></span>[2] Glossary

<span id="page-9-0"></span>**4 Constraints and assumptions**

requirements in the next release.

This chapter lists known limitations of [Execution Management](#page-7-1) and their relation to this release of the Adaptive Platform with the intent to provide an indication how [Execution Management](#page-7-1) within the context of the Adaptive Platform will evolve

The following functionality is mentioned within this document but is not fully specified

**Section [7.8](#page-67-0) Fault Tolerance** – this section is incomplete and the topics of error handling within [Execution Management](#page-7-1) will be expanded in a future release.

**Section [7.4.5.1](#page-36-1) State Management** – This section will be removed as soon as a ded-

Appendix [A](#page-82-0) details requirements from [Execution Management](#page-7-1) Requirement Specification [\[4\]](#page-8-7) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-7-1) will evolve in future re-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

icated State Management specification document is available.

• Application authentication and authorization ([\[RS\\_EM\\_00004\]](#page-11-2).

The following functionality is not specified in this release:

• Application integrity management ([\[RS\\_EM\\_00003\]](#page-11-1).

• ECU/VM reset interface ([\[RS\\_EM\\_00110\]](#page-12-0)).

• Container Support.

leases of the Adaptive Platform.

inclusion in a future release of this document.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

10 of 91

these sections have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal

**Section [7.6](#page-47-0) Deterministic Execution and Section [7.7](#page-61-0) Resource Limitation** –

<span id="page-9-1"></span>**4.1 Known limitations**

in future releases.

in this release:

<span id="page-10-0"></span>**5 Dependencies to other modules**

scheduling parameters or to execute an Application.

Currently, there are no other library dependencies.

[Execution Management](#page-7-1) is dependent on the Operating System Interface [\[5\]](#page-8-8). The OSI is used to control specific aspects of Application execution, for example, to set

[Execution Management](#page-7-1) is dependent on the Persistency [\[6\]](#page-8-9) functional cluster. Per-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

sistency is used to access persistent storage and Manifest information.

<span id="page-10-1"></span>**5.1 Platform dependencies**

<span id="page-10-2"></span>**5.1.1 Operating System Interface**

<span id="page-10-4"></span>**5.2 Other dependencies**

<span id="page-10-3"></span>**5.1.2 Persistency**

11 of 91

[\[SWS\\_EM\\_01014\]](#page-70-2) [\[SWS\\_EM\\_01015\]](#page-70-3) [\[SWS\\_EM\\_01039\]](#page-70-4) [\[SWS\\_EM\\_01040\]](#page-70-5) [\[SWS\\_EM\\_01041\]](#page-70-6) [\[SWS\\_EM\\_01042\]](#page-70-7)

[\[SWS\\_EM\\_02102\]](#page-62-0) [\[SWS\\_EM\\_02103\]](#page-63-1) [\[SWS\\_EM\\_02106\]](#page-65-1) [\[SWS\\_EM\\_02107\]](#page-66-0) [\[SWS\\_EM\\_02108\]](#page-66-1) [\[SWS\\_EM\\_02109\]](#page-66-2)

[\[SWS\\_EM\\_01030\]](#page-19-1) [\[SWS\\_EM\\_01033\]](#page-70-9)

[\[SWS\\_EM\\_01012\]](#page-22-1) [\[SWS\\_EM\\_01072\]](#page-22-2) [\[SWS\\_EM\\_01073\]](#page-22-3) [\[SWS\\_EM\\_01074\]](#page-22-4) [\[SWS\\_EM\\_01075\]](#page-23-1) [\[SWS\\_EM\\_01076\]](#page-23-2)

[\[SWS\\_EM\\_01016\]](#page-46-2) [\[SWS\\_EM\\_01018\]](#page-46-3) [\[SWS\\_EM\\_01061\]](#page-46-4) [\[SWS\\_EM\\_01062\]](#page-46-5) [\[SWS\\_EM\\_01063\]](#page-46-6) [\[SWS\\_EM\\_01064\]](#page-46-7)

[\[SWS\\_EM\\_01301\]](#page-53-1) [\[SWS\\_EM\\_01302\]](#page-53-2) [\[SWS\\_EM\\_02201\]](#page-73-3) [\[SWS\\_EM\\_02210\]](#page-75-3) [\[SWS\\_EM\\_02211\]](#page-75-4) [\[SWS\\_EM\\_02215\]](#page-76-2)

[\[SWS\\_EM\\_01043\]](#page-70-8)

[\[SWS\\_EM\\_NA\]](#page-82-2)

[\[SWS\\_EM\\_NA\]](#page-82-2)

[\[SWS\\_EM\\_02104\]](#page-64-4)

[\[SWS\\_EM\\_01077\]](#page-23-3)

[\[SWS\\_EM\\_01005\]](#page-20-2)

[\[SWS\\_EM\\_NA\]](#page-82-2)

[\[SWS\\_EM\\_NA\]](#page-82-2)

[\[SWS\\_EM\\_02216\]](#page-76-3)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-11-0"></span>**6 Requirements tracing**

The following tables reference the requirements specified in [\[4\]](#page-8-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

set-up one process for the execution of each Executable

support the checking of the integrity of Executables at startup of Executable.

support the authentication and authorization of Executables at

support the configuration of OS resource budgets for Executable and groups of Executables

specified set of processor cores.

support multiple instances of

support self-initiated graceful shutdown of Executable

support configurable recovery

perform system-wide coordination of Processes

provide functions to the Executable for configuring external trigger conditions for its

provide functions to the

triggering of its activities

Executable for configuring cyclic

— AUTOSAR CONFIDENTIAL —

startup of Executable

support the binding of Executable threads to a

shall start Executables

<span id="page-11-8"></span>**[RS\_EM\_00002]** [Execution Management](#page-7-1) shall

instance

<span id="page-11-1"></span>**[RS\_EM\_00003]** [Execution Management](#page-7-1) shall

<span id="page-11-2"></span>**[RS\_EM\_00004]** [Execution Management](#page-7-1) shall

<span id="page-11-9"></span>**[RS\_EM\_00005]** [Execution Management](#page-7-1) shall

<span id="page-11-10"></span>**[RS\_EM\_00008]** [Execution Management](#page-7-1) shall

<span id="page-11-3"></span>**[RS\_EM\_00009]** Only [Execution Management](#page-7-1)

<span id="page-11-5"></span>**[RS\_EM\_00010]** [Execution Management](#page-7-1) shall

<span id="page-11-4"></span>**[RS\_EM\_00011]** [Execution Management](#page-7-1) shall

instances

<span id="page-11-6"></span>**[RS\_EM\_00013]** [Execution Management](#page-7-1) shall

actions

<span id="page-11-11"></span>**[RS\_EM\_00050]** [Execution Management](#page-7-1) shall

<span id="page-11-12"></span>**[RS\_EM\_00051]** [Execution Management](#page-7-1) shall

activities

<span id="page-11-7"></span>**[RS\_EM\_00052]** [Execution Management](#page-7-1) shall

12 of 91

Executables

[\[SWS\\_EM\\_01305\]](#page-54-1) [\[SWS\\_EM\\_01308\]](#page-55-2) [\[SWS\\_EM\\_01310\]](#page-55-3) [\[SWS\\_EM\\_01311\]](#page-55-4) [\[SWS\\_EM\\_01312\]](#page-56-1) [\[SWS\\_EM\\_01313\]](#page-56-2) [\[SWS\\_EM\\_02202\]](#page-73-4) [\[SWS\\_EM\\_02210\]](#page-75-3) [\[SWS\\_EM\\_02211\]](#page-75-4) [\[SWS\\_EM\\_02215\]](#page-76-2) [\[SWS\\_EM\\_02220\]](#page-77-1) [\[SWS\\_EM\\_02225\]](#page-77-2) [\[SWS\\_EM\\_02230\]](#page-78-2) [\[SWS\\_EM\\_02235\]](#page-79-0)

[\[SWS\\_EM\\_01000\]](#page-23-4) [\[SWS\\_EM\\_01001\]](#page-26-0) [\[SWS\\_EM\\_01050\]](#page-21-2) [\[SWS\\_EM\\_01051\]](#page-21-3)

[\[SWS\\_EM\\_01013\]](#page-69-5) [\[SWS\\_EM\\_01023\]](#page-31-1) [\[SWS\\_EM\\_01024\]](#page-32-2) [\[SWS\\_EM\\_01025\]](#page-32-3) [\[SWS\\_EM\\_01026\]](#page-40-1) [\[SWS\\_EM\\_01028\]](#page-43-1) [\[SWS\\_EM\\_01032\]](#page-29-1) [\[SWS\\_EM\\_01033\]](#page-70-9) [\[SWS\\_EM\\_01034\]](#page-40-2) [\[SWS\\_EM\\_01035\]](#page-32-4) [\[SWS\\_EM\\_01036\]](#page-32-5) [\[SWS\\_EM\\_01037\]](#page-31-2) [\[SWS\\_EM\\_01044\]](#page-29-2) [\[SWS\\_EM\\_01058\]](#page-32-6) [\[SWS\\_EM\\_01059\]](#page-33-1) [\[SWS\\_EM\\_01060\]](#page-41-0) [\[SWS\\_EM\\_01065\]](#page-42-0) [\[SWS\\_EM\\_01066\]](#page-42-1) [\[SWS\\_EM\\_01067\]](#page-43-2) [\[SWS\\_EM\\_01068\]](#page-43-3) [\[SWS\\_EM\\_01107\]](#page-35-0) [\[SWS\\_EM\\_01108\]](#page-35-1) [\[SWS\\_EM\\_01109\]](#page-35-2) [\[SWS\\_EM\\_01110\]](#page-35-3) [\[SWS\\_EM\\_01111\]](#page-35-4) [\[SWS\\_EM\\_02044\]](#page-44-0) [\[SWS\\_EM\\_02049\]](#page-44-1) [\[SWS\\_EM\\_02050\]](#page-44-2) [\[SWS\\_EM\\_02056\]](#page-40-3) [\[SWS\\_EM\\_02057\]](#page-40-4) [\[SWS\\_EM\\_02058\]](#page-40-5) [\[SWS\\_EM\\_02070\]](#page-72-5)

[\[SWS\\_EM\\_01002\]](#page-20-3) [\[SWS\\_EM\\_01003\]](#page-20-4) [\[SWS\\_EM\\_01004\]](#page-20-5) [\[SWS\\_EM\\_01005\]](#page-20-2) [\[SWS\\_EM\\_01006\]](#page-20-6) [\[SWS\\_EM\\_01053\]](#page-28-3) [\[SWS\\_EM\\_01055\]](#page-28-4) [\[SWS\\_EM\\_01069\]](#page-20-7) [\[SWS\\_EM\\_01070\]](#page-29-3) [\[SWS\\_EM\\_01071\]](#page-29-4) [\[SWS\\_EM\\_02000\]](#page-72-6) [\[SWS\\_EM\\_02001\]](#page-73-5) [\[SWS\\_EM\\_02002\]](#page-74-3) [\[SWS\\_EM\\_02003\]](#page-75-5)

[\[SWS\\_EM\\_02030\]](#page-74-4)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_NA\]](#page-82-2)

**Requirement Description Satisfied by**

provide functions to support deterministic redundant execution of Executables

support the ordered startup and shutdown of Executables

support [State Management](#page-7-2)

<span id="page-12-4"></span>**[RS\_EM\_00053]** [Execution Management](#page-7-1) shall

<span id="page-12-2"></span>**[RS\_EM\_00100]** [Execution Management](#page-7-1) shall

<span id="page-12-3"></span>**[RS\_EM\_00101]** [Execution Management](#page-7-1) shall

<span id="page-12-1"></span>**[RS\_EM\_00103]** [Execution Management](#page-7-1) shall

<span id="page-12-0"></span>**[RS\_EM\_00110]** [Execution Management](#page-7-1) shall

13 of 91

management

support Process lifecycle

support diagnostic reset cause

— AUTOSAR CONFIDENTIAL —

functionality

<span id="page-13-0"></span>**7 Functional specification**

including the start of Applications.

will always produce the same output.

realized within [Execution Management](#page-7-1).

execution of the Application.

transitions and startup / shutdown sequences.

Applications.

Process.

state management.

during integration.

tion.

14 of 91

[Execution Management](#page-7-1) is a functional cluster contained in the Adaptive Platform Foundation. [Execution Management](#page-7-1) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-7-1) works in conjunction with the Operating System. In particular, [Execution Management](#page-7-1) is responsible for configuring the Operating System to

• Section [7.1](#page-14-0) presents an introduction to key terms within [Execution Manage](#page-7-1)[ment](#page-7-1) focusing on the relationship between Application, Executable, and

• Section [7.2](#page-19-0) covers the core [Execution Management](#page-7-1) run-time responsibilities

• Section [7.3](#page-20-0) describes the lifecycle of Applications including Process state

• Section [7.4](#page-28-0) covers several topics related to State Management within [Execu](#page-7-1)[tion Management](#page-7-1) including Machine, Application and Function Group

• Section [7.5](#page-45-0) describes how Application error recovery actions are specified

• Section [7.6](#page-47-0) documents support provided by [Execution Management](#page-7-1) *Deterministic* execution such that given the same input and internal state, a calculation

• Section [7.7](#page-61-0) describes how [Execution Management](#page-7-1) supports resource management including the limitation of usage of CPU and memory by an Applica-

• Section [7.8](#page-67-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

• Section [7.9](#page-69-0) covers development and deployment of Application specific information within the Manifest used by [Execution Management](#page-7-1) to control

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of Applications.

This chapter describes the functional behaviour of [Execution Management](#page-7-1).

This chapter presents a short summary of the relationship between Application,

Before discussing the concepts of Application, Executable, and Process it is useful to present an overview of the terms so that the more detailed dicussions have

**Application** – An implementation that resolves a set of coherent functional require-

**Executable** – Part of an Application. It consists of executable code (with exactly

**Process** – Process (which technically is a POSIX process) is a started instance of

**Application Manifest** – An Application Manifest is created at integration time

**Machine Manifest** – The Machine Manifest holds all configuration information

Applications are developed to resolve a set of coherent functional requirements. An Application consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration end execution (e.g. a formal model description based on the AUTOSAR meta model,

Applications can be located on user level above the middleware or can implement functional clusters of the Adaptive Platform (located on the level of the middle-

In general, an Application, whether user-level or platform-level, are treated the same by [Execution Management](#page-7-1) and can use all mechanisms and APIs provided by the Operating System and other functional clusters of the Adaptive Platform.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

which cannot be assigned to a specific Executable or Process.

and deployed onto a Machine together with the Executable to which it is attached. It supports the integration of the Executable code and describes the configuration properties (startup parameters, resource group assignment etc.) of

of delivery for Machine specific configuration and integration.

of which can be deployed to different Machines.

each Process, i.e. started instance of that Executable.

ments and is the result of functional development. An Application is the unit

one entry point) created at integation time that can be deployed and installed on a Machine. An Application may consist of one or more Executables, each

<span id="page-14-0"></span>**7.1 Technical Overview**

Executable, and Process.

<span id="page-14-1"></span>**7.1.1 Terms**

the required context.

an Executable.

<span id="page-14-2"></span>**7.1.2 Application**

test cases, etc.).

15 of 91

ware), see [TPS\_MANI\_01009] in [\[3\]](#page-8-6).

However in doing so it potentially restricts its portability to other implementations of the

An Adaptive Application is a specific type of Application. The implementation of an Adaptive Application fully complies with the AUTOSAR specification, i.e. it is restricted to the use of APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different implementations of

Adaptive Applications are always located above the middleware. To allow portability and reuse, user level Applications should be Adaptive Applications

> fully AUTOSAR compliant

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Adaptive Application

Adaptive Platforms.

<span id="page-15-0"></span>**7.1.3 Adaptive Application**

the Adaptive Platform.

whenever technically possible.

platform/ machine

typical functional cluster Application

16 of 91

user level

non portable, e.g. hardware-dependent user Application

Figure [7.1](#page-15-1) shows the different types of Applications.

OS/hardware specific implementation

Applications need to be agreed on beforehand. For details see [\[7\]](#page-8-10).

<span id="page-15-1"></span>**Figure 7.1: Types of Applications**

An Adaptive Application is the result of functional development and is the unit of delivery for Machine specific configuration and integration. Some contracts (e.g. concerning used libraries) and Service Interfaces to interact with other Adaptive

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

portable Adaptive Application

reusable platform Application

Application Manifest, see [7.1.6](#page-17-1) and [\[3\]](#page-8-6), and Service Instance Manifest (not used by

Processed Manifests, stored in a platform-specific format which is efficiently readable at Machine startup.

The Execution Management uses contents of the Processed Manifests to start up and configure each Pro-

Software Package

Application Manifest

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Update and Configuration Management deployment, authentication, installation

Service Instance Manifest

> offboard machine

Execution Management).

cess individually.

installed executable

executable

data base

application manifest processed manifests

An Executable is a software unit which is part of an Application. It has exactly one entry point (main function) [SWS\_OSI\_01300]. An Application can be imple-

**Table 7.1: Executable Lifecycle**

Executables which belong to the same Adaptive Application might need to be deployed to different Machines, e.g. to one high performance Machine and one high

Figure [7.2](#page-16-1) shows the lifecycle of an Executable from deployment to execution.

design, development, integration

(binary) Machine

Execution Management startup, configure OS, shutdown, …

**Figure 7.2: Executable Lifecycle from deployment to execution**

— AUTOSAR CONFIDENTIAL —

API

mented in one or more Executables [TPS\_MANI\_01008].

**Process Step Software Meta Information**

Linked, configured and calibrated binary for deployment onto the target Machine. The binary might contain code which was generated at integra-

Binary installed on the target Machine. Previous version (if any) re-

The lifecycle of Executables usually consists of:

tion time.

moved.

binary.

application process

Manifest

process (loaded executable instance)

<span id="page-16-1"></span>OS

API

Execution Process started as instance of the

<span id="page-16-0"></span>**7.1.4 Executable**

Development and Integration

Deployment and Removal

safety Machine.

functional cluster

function cluster

API

API

API

other functional clusters

17 of 91

A Process is a started instance of an Executable. On the Adaptive Platform, a Process technically is a POSIX process. For details on how [Execution Manage-](#page-7-1)

**Remark:** In this release of this document it is mostly assumed that Processes are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-7-1) [Management](#page-7-1) only starts and terminates the Processes and while the Processes are running, [Execution Management](#page-7-1) only interacts with the Processes by providing [State Management](#page-7-2) mechanisms (see [7.4\)](#page-28-0) or APIs to support Deterministic

An Application Manifest is created together with a Service Instance Manifest (not used by Execution Management) at integration time and deployed onto a Machine together with the Executable it is attached to. It supports the integration of the Executable code and describes in a standardized way the machine-specific configuration of Process properties (startup parameters, resource group assignment,

The Application Manifest consists of parts of the Application design information which is provided by the application developer in an application description, and additional machine-specific information which is added at integration time. For details on the Application Manifest contents see Section [7.9.](#page-69-0) A formal specification can

Each instance of an Executable binary, i.e. each started Process, is individually configurable, with the option to use a different configuration set per [Machine](#page-7-3) [State](#page-7-3) or per [Function Group State](#page-7-4) (see Section [7.4](#page-28-0) and [TPS\_MANI\_01012], [TPS\_MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059],

The Machine Manifest is also created at integration time for a specific Machine and is deployed like Application Manifests whenever its contents change. The Machine Manifest holds all configuration information which cannot be assigned to a specific Executable or its instances (the Processes), i.e. which is not already covered by an Application Manifest or a Service Instance Manifest.

The contents of a Machine Manifest includes the configuration of Machine properties and features (resources, safety, security, etc.), e.g. configured [Machine States](#page-7-3)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-17-0"></span>**7.1.5 Process**

Execution (see [7.6.3\)](#page-52-0).

priorities etc.).

be found in [\[3\]](#page-8-6).

18 of 91

<span id="page-17-2"></span>**7.1.7 Machine Manifest**

<span id="page-17-1"></span>**7.1.6 Application Manifest**

[ment](#page-7-1) starts and stops Processes see [7.3.](#page-20-0)

[TPS\_MANI\_01017] and [TPS\_MANI\_01041]).

and [Function Group States](#page-7-4), resource groups, access right groups, scheduler configuration, SOME/IP configuration, memory segmentation. For details see [\[3\]](#page-8-6).

The Application Manifests and the Machine Manifest can be transformed into a platform-specific format (called Processed Manifest), which is efficiently readable at Machine startup. The format transformation can be done either off board at integration time or at deployment time, or on the Machine (by Update and Configura-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-18-0"></span>**7.1.8 Manifest format**

19 of 91

tion Management) at installation time.

<span id="page-19-0"></span>**7.2 Execution Management Responsibilities**

phase and is responsible for starting and terminating Processes.

<span id="page-19-1"></span>in the Machine Manifest and Application Manifests.

Application.

requests.

20 of 91

cation Manifests.

[Execution Management](#page-7-1) is responsible for all aspects of Process execution management. A Process is a loaded instance of an Executable, which is part of an

[Execution Management](#page-7-1) is started as part of the Adaptive Platform startup

[Execution Management](#page-7-1) determines when, and possibly in which order, to start or stop Processes, i.e. instances of the deployed Executables, based on information

**[SWS\_EM\_01030] Start of Process execution** d [Execution Management](#page-7-1) shall be

Depending on the [Machine State](#page-7-3) or on a [Function Group State](#page-7-4), deployed Executables are started during Adaptive Platform startup or later, however it is not expected that all will begin active work immediately since many Processes will provide services to other Processes and therefore wait and "listen" for incoming service

[Execution Management](#page-7-1) derives an ordering for startup/shutdown of deployed Executables within the contect of machine and/or function group state changes based on declared [Execution Dependencies](#page-7-5) [\[SWS\\_EM\\_01050\]](#page-21-2). The dependencies are

[Execution Management](#page-7-1) is **not** responsible for run-time scheduling of Processes since this is the responsibility of the Operating System. However, [Execution Man](#page-7-1)[agement](#page-7-1) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-7-1) from the Machine Manifest and Appli-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

solely responsible for initiating execution of Processes. c*[\(RS\\_EM\\_00009\)](#page-11-3)*

described in the Application Manifests, see [TPS\_MANI\_01041].

<span id="page-20-0"></span>**7.3 Process Lifecycle Management**

<span id="page-20-3"></span>dent and therefore has its own *Process State*.

[tion Management](#page-7-1). c*[\(RS\\_EM\\_00103\)](#page-12-1)*

[Management](#page-7-1). c*[\(RS\\_EM\\_00103,](#page-12-1) [RS\\_EM\\_00011\)](#page-11-4)*

<span id="page-20-6"></span>sistent data, free all used Process internal resources and exit.

From the execution point of view, *Process States* characterize the lifecycle of any Process, i.e. of each instance of an Executable. Note that each Process is indepen-

**[SWS\_EM\_01002] Idle Process State** d The **Idle** Process State shall be the Process State prior to creation of the Process and to resource allocation. c*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-20-4"></span>**[SWS\_EM\_01003] Starting Process State** d The **Starting** Process State shall apply when the Process has been created and resources have been allocated. c

**[SWS\_EM\_01004] Running Process State** d The **Running** Process State shall apply to a Process after it has been scheduled and it has reported [kRunning](#page-72-7) to [Execu-](#page-7-1)

<span id="page-20-2"></span>**[SWS\_EM\_01005] Terminating Process State** d The [kTerminating](#page-72-8) Process State shall apply either after a Process has received the termination indication from [Execu](#page-7-1)[tion Management](#page-7-1), or after it has decided to self-terminate and informed [Execution](#page-7-1)

The [kTerminating](#page-72-8) and [kRunning](#page-72-7) Process State indications from Application to [Execution Management](#page-7-1) use the ReportApplicationState API (see Sec-

On entering the [kTerminating](#page-72-8) Process State, the Process is expected to save per-

**[SWS\_EM\_01006] Terminated Process State** d The **Terminated** Process State shall apply after the Process has terminated and the Process resources have been freed.

For [\[SWS\\_EM\\_01006\]](#page-20-6), [Execution Management](#page-7-1) observes the exit status of all Processes. The mechanism is implementation dependent but could, for example, use the

From the resource allocation point of view, the **Terminated** Process State is similar to the **Idle** Process State – there is no Process running and no resources are allocated. However from the execution point of view, the **Terminated** Process State is different from **Idle** as it tells [Execution Management](#page-7-1) that the Process has already been executed, terminated and can no longer run. This is relevant for one shot Processes which are supposed to run and terminate on their own as once they have reached their **Terminated** Process State they are to return to the **Idle** Process State without any

**[SWS\_EM\_01069] One-shot Process State** d After a one-shot Process has terminated, [Execution Management](#page-7-1) shall immediately set its Process State to Idle. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-20-1"></span>**7.3.1 Process States**

<span id="page-20-5"></span>*[\(RS\\_EM\\_00103\)](#page-12-1)*

tion [8.2.1.3\)](#page-74-2).

c*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-20-7"></span>external trigger.

*[\(RS\\_EM\\_00103\)](#page-12-1)*

21 of 91

POSIX waitpid() command.

Schedule **Running** Terminate **Terminating**

**Figure 7.3: Process Lifecycle**

[Execution Management](#page-7-1) can derive an ordering for the startup and shutdown of Processes within the [State Management](#page-7-2) framework based on the declared [Exe](#page-7-5)[cution Dependencies](#page-7-5). An [Execution Dependency](#page-7-5) defines the provider of service(s) required by a Process before that Process can provide its own services. Hence [Execution Management](#page-7-1) ensures the dependent Processes are in the state defined by the [Execution Dependency](#page-7-5) before the Process with the dependency is

[Execution Dependencies](#page-7-5) are described in the Application Manifests

Consider a Process, DataLogger, which has an [Execution Dependency](#page-7-5) on another Process, Storage. For startup this means DataLogger has a [Execution De](#page-7-5)[pendency](#page-7-5) on Storage so the latter must be started by [Execution Management](#page-7-1) be-

<span id="page-21-2"></span>**[SWS\_EM\_01050] Start Dependent Processes** d During startup, [Execution Man](#page-7-1)[agement](#page-7-1) shall respect [Execution Dependencies](#page-7-5) by ensuring that any Processes upon which the Process to be started depends have reached the requested

The same [Execution Dependencies](#page-7-5) used to define the startup order are also used to define the shutdown order. However the situation is reversed as [Execution Man](#page-7-1)[agement](#page-7-1) must ensure that dependent processes are shutdown **after** the process to

**[SWS\_EM\_01051] Shutdown Processes** d During shutdown, [Execution Manage](#page-7-1)[ment](#page-7-1) shall respect [Execution Dependencies](#page-7-5) by ensuring that any Processes

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-21-3"></span>ensure that the services required remain available until no longer required.

fore DataLogger so that DataLogger can store its data.

state before starting the Process. c*[\(RS\\_EM\\_00100\)](#page-12-2)*

**Idle** Execute

<span id="page-21-0"></span>**7.3.2 Startup and Shutdown**

<span id="page-21-1"></span>**7.3.2.1 Ordering**

[TPS\_MANI\_01041].

started.

**Example 7.1**

22 of 91

**Starting** process created, resources allocated

AUTOSAR AP Release 18-03

**Terminated** process resources freed

upon which the Process to be shutdown depends are not terminated before shutting

Consider the same Process, DataLogger, as above which has an [Execution](#page-7-5) [Dependency](#page-7-5) on another Process, Storage. For shutdown the [Execution De](#page-7-5)[pendency](#page-7-5) indicates [Execution Management](#page-7-1) must only shutdown Storage after

Note that [\[SWS\\_EM\\_01051\]](#page-21-3) merely requires [Execution Management](#page-7-1) to not terminate the dependent process(s) before shutting down a process. it is not an error if the

If no [Execution Dependencies](#page-7-5) are specified between two Processes then no

[Execution Management](#page-7-1) provides argument passing for a Process containing one or more [ModeDependentStartupConfig](#page-84-0) in the role [Process](#page-84-1).[modeDepen](#page-85-0)[dentStartupConfig](#page-85-0). This permits different Processes to be started with different

**[SWS\_EM\_01012] Application Argument Passing** d At the initiation of startup of a Process, the aggregated [StartupOption](#page-86-2)s of the [StartupConfig](#page-86-3) referenced by the [ModeDependentStartupConfig](#page-84-0) shall be passed to the call of the execfamily based POSIX interface to start the Process by the Operating System based on [\[SWS\\_EM\\_01072\]](#page-22-2), [\[SWS\\_EM\\_01073\]](#page-22-3), [\[SWS\\_EM\\_01074\]](#page-22-4), [\[SWS\\_EM\\_01075\]](#page-23-1),

The first argument on the command-line passed by [Execution Management](#page-7-1) is the

**[SWS\_EM\_01072] Application Argument Zero** d Argument 0 shall be set to name of

[Execution Management](#page-7-1) supports simple arguments that take no value. All simple arguments begin with a single dash (-) which is not include in the [StartupOp-](#page-86-2)

**[SWS\_EM\_01073] Simple Arguments** d For each aggregated [StartupOption](#page-86-2) at position n with [StartupOption](#page-86-2).[optionKind](#page-86-5) = [commandLineSimpleForm](#page-82-3) the nth

[Execution Management](#page-7-1) supports short form arguments which are typically single characters. All short form arguments begin with a single dash (-) which is not included

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

argument shall be [StartupOption](#page-86-2)[.optionArgument.](#page-86-6) c*[\(RS\\_EM\\_00010\)](#page-11-5)*

down the Process. c*[\(RS\\_EM\\_00100\)](#page-12-2)*

DataLogger so the latter can flush its data during shutdown.

[\[SWS\\_EM\\_01076\]](#page-23-2) and [\[SWS\\_EM\\_01077\]](#page-23-3). c*[\(RS\\_EM\\_00010\)](#page-11-5)*

Process has self-terminated so is not be available to be terminated.

order is imposed and they can be started or shutdown in an arbitrary order.

**Example 7.2**

<span id="page-22-0"></span>**7.3.2.2 Arguments**

<span id="page-22-2"></span>name of the Executable.

<span id="page-22-3"></span>[tion](#page-86-2).[optionName](#page-86-4).

23 of 91

the Executable. c*[\(RS\\_EM\\_00010\)](#page-11-5)*

<span id="page-22-4"></span>in the [StartupOption](#page-86-2).[optionName](#page-86-4).

<span id="page-22-1"></span>arguments.

**[SWS\_EM\_01074] Short form arguments with option value** d For each aggregated [StartupOption](#page-86-2) at position n with [StartupOption](#page-86-2).[optionKind](#page-86-5) = [commandLi](#page-82-4)[neShortForm](#page-82-4) and with multiplicity of [StartupOption](#page-86-2).[optionArgument](#page-86-6) = 1 the nth argument shall be '-' + [StartupOption](#page-86-2).[optionName](#page-86-4) + ' ' + [StartupOp-](#page-86-2)

<span id="page-23-1"></span>**[SWS\_EM\_01075] Short form Arguments without option value** d For each aggregated [StartupOption](#page-86-2) at position n with [StartupOption](#page-86-2).[optionKind](#page-86-5) = [comman](#page-82-4)[dLineShortForm](#page-82-4) and with multiplicity of [StartupOption](#page-86-2).[optionArgument](#page-86-6) = 0 the nth argument shall be '-' + [StartupOption](#page-86-2).[optionName](#page-86-4) c*[\(RS\\_EM\\_00010\)](#page-11-5)*

[Execution Management](#page-7-1) supports long form arguments which are typically more meaningful to the user than short-form arguments. To distinguish long form arguments from short form the former begin with a double dash (--) which is not included in the

**[SWS\_EM\_01076] Long form Arguments with option value** d For each aggregated [StartupOption](#page-86-2) at position n with [StartupOption](#page-86-2).[optionKind](#page-86-5) = [commandLine-](#page-82-5)[LongForm](#page-82-5) and with multiplicity of [StartupOption](#page-86-2).[optionArgument](#page-86-6) = 1 the nth argument shall be '--' + [StartupOption](#page-86-2).[optionName](#page-86-4) + '=' + [StartupOption](#page-86-2).[op-](#page-86-6)

<span id="page-23-3"></span>**[SWS\_EM\_01077] Long form Arguments without option value** d For each aggregated [StartupOption](#page-86-2) at position n with [StartupOption](#page-86-2).[optionKind](#page-86-5) = [comman](#page-82-5)[dLineLongForm](#page-82-5) and with multiplicity of [StartupOption](#page-86-2).[optionArgument](#page-86-6) = 0 the

When the Machine is started, the OS will be initialized first and then [Execution](#page-7-1)

clusters and platform-level Applications of the Adaptive Platform Foundation are then launched by [Execution Management](#page-7-1). After the Adaptive Platform Foundation is up and running, [Execution Management](#page-7-1) continues to launch

Please note that an Application consists of one or more Executables. Therefore to launch an Application, [Execution Management](#page-7-1) starts Processes as

**[SWS\_EM\_01000] Startup order** d The startup order of the platform-level Processes is determined by [Execution Management](#page-7-1), based on Machine Manifest and Ap-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

nth argument shall be '--' + [StartupOption](#page-86-2).[optionName](#page-86-4) c*[\(RS\\_EM\\_00010\)](#page-11-5)*

[Management](#page-7-1) is launched as one of the OS's initial Processes[1](#page-23-5)

plication Manifest information. c*[\(RS\\_EM\\_00100\)](#page-12-2)*

Figure [7.4](#page-24-1) shows the overall startup sequence.

[tion](#page-86-2).[optionArgument](#page-86-6) c*[\(RS\\_EM\\_00010\)](#page-11-5)*

<span id="page-23-2"></span>[StartupOption](#page-86-2).[optionName](#page-86-4).

[tionArgument](#page-86-6) c*[\(RS\\_EM\\_00010\)](#page-11-5)*

<span id="page-23-0"></span>**7.3.3 Startup Sequence**

user-level Applications.

Please see Section [7.9.1.](#page-69-1)

<span id="page-23-5"></span><sup>1</sup>Typically the *init* process

24 of 91

<span id="page-23-4"></span>instances of each Executable.

AUTOSAR AP Release 18-03

. Other functional

OS boot

OS starts the Execution Management

The Execution Management reads the processed manifests and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

Processes of Application Executables are instantiated based on the startup order.

<span id="page-24-1"></span>**Figure 7.4: Startup sequence**

[Execution Management](#page-7-1) provides support to the Adaptive Platform for ordered startup and shutdown of Applications. This ensures that Applications are started before dependent Applications use the services that they provide and, likewise, that Applications are shutdown only when their provided services are no longer required. In this release, this only applies to platform-level Applications at

The [Execution Dependencies](#page-7-5), see [TPS\_MANI\_01041], are configured in the Application Manifests, which are created at integration time based on information

User-level Applications use service discovery mechanisms of the Communication Management and should not rely on [Execution Dependencies](#page-7-5). Which Processes are running depends on the current [Machine State](#page-7-3) and on the current [Function Group States](#page-7-4), see [7.4.](#page-28-0) The integrator must ensure that all service dependencies are mapped to State Management configuration, i.e. that all dependent

In real life, specifying a simple dependency to a Process might not be sufficient to ensure that the depending service is actually provided. Since some Processes shall reach a certain *Application State* (see [7.4.2\)](#page-28-2) to be able to offer their services to other Processes, the dependency information shall also refer to *Application State* of the Process specified as dependency. With that in mind, the dependency information may be represented as a pair like: <Process>.<ApplicationState>. For more

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-24-0"></span>**7.3.3.1 Execution Dependency**

machine startup and shutdown, see [constr\_1484] in [\[3\]](#page-8-6).

details regarding the *Application States* refer to Section [7.4.2.](#page-28-2)

provided by the Application developer.

Processes are running when needed.

25 of 91

The following dependency use-cases have been identified:

B's Application Manifest.

Application Manifest.

**<SHORT-NAME>**Executables**</SHORT-NAME>**

**<VERSION>**1.0.3**</VERSION>**

**<VERSION>**1.0.4**</VERSION>**

**<VERSION>**1.0.2**</VERSION>**

**<SHORT-NAME>**Diag**</SHORT-NAME> <VERSION>**1.0.0**</VERSION>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

**<MODE-DEPENDENT-STARTUP-CONFIGS> <MODE-DEPENDENT-STARTUP-CONFIG> <EXECUTION-DEPENDENCYS> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**<SHORT-NAME>**RadarSensorVR**</SHORT-NAME>**

**<SHORT-NAME>**RadarSensorVL**</SHORT-NAME>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

<span id="page-25-0"></span>Listing [7.1.](#page-25-0)

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-25-1"></span>Listing [7.2](#page-25-1)

**<PROCESS>**

26 of 91

**REF>**

• In case Process B has a simple dependency on Process A, the *Running Application State* of Process A is specified in the dependency section of Process

• In case Process B depends on One-Shot Process A, the *Terminated Application State* of Process A is specified in the dependency section of Process B's

Version information within the Application Manifest is required since a consuming Executable and its required services might not be compatible with all versions of the producing Executable and its provided services. This also applies to the Processes which are instantiated from these Executables. An example for the definition of the version information attached to several Executables can be found in

**Listing 7.1: Example for Executable versions**

An example for the definition of the Process dependency information can be found in

**Listing 7.2: Example for Executable dependency**

**<EXECUTABLE-REF DEST=**"EXECUTABLE"**>**/Executables/SensorFusion**</EXECUTABLE-**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVR/ ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVL/ ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/Diag/

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

StartupConfigSet\_AA/SensorFusion\_Startup**</STARTUP-CONFIG-REF>**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

Processes are only started by [Execution Management](#page-7-1) if they reference a requested [Machine State](#page-7-3) or [Function Group State](#page-7-4), but not because of configured [Execution Dependencies](#page-7-5). [Execution Dependencies](#page-7-5) are only used to control a startup or terminate sequence at state transitions or at machine startup/shut-

**[SWS\_EM\_01001] Execution Dependency error** d If an [Execution Dependency](#page-7-5) is configured in a [ModeDependentStartupConfig](#page-84-0) of a starting or already running Process which references a Process that is not already in the *Running Application State* or being started at a [Machine State](#page-7-3) or [Function Group State](#page-7-4) transition (simple dependency), or that is not in the *Terminated Application State* (One-Shot Application dependency), or if two or more Processes have mutual dependencies, this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

**PROTOTYPE-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**PROTOTYPE-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**PROTOTYPE-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> </EXECUTION-DEPENDENCYS>**

**</MODE-DEPENDENT-STARTUP-CONFIG> </MODE-DEPENDENT-STARTUP-CONFIGS>**

**</PROCESS>**

<span id="page-26-0"></span>down.

**Example 7.3**

27 of 91

**TARGET-MODE-DECLARATION-REF>**

**TARGET-MODE-DECLARATION-REF>**

**TARGET-MODE-DECLARATION-REF>**

shall be considered to be a configuration error. c*[\(RS\\_EM\\_00100\)](#page-12-2)*

Assume Process "A" depends on the *Running Application State* of a Process "B". At a [Machine State](#page-7-3) transition, Process "A" shall be started, because it references the new [Machine State](#page-7-3). However, Process "B" does not reference that [Machine](#page-7-3) [State](#page-7-3), so it is not started. Due to the [Execution Dependency](#page-7-5) between the two Processes, Process "A" would never start running in the new [Machine State](#page-7-3) because it waits forever for Process "B", which shall be considered a configuration error.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

28 of 91

[State Management](#page-7-2) provides a mechanism to define the operational state of an Adaptive Platform. The Application Manifest allows to define in which states the Processes have to run (see [\[3\]](#page-8-6)). As mentioned before, a Process is an instance of an Executable, which is part of an Application. [State Manage](#page-7-2)[ment](#page-7-2) grants full control over the set of Applications to be executed and ensures that Processes are only executed (and hence resources allocated) when actually

Process States are managed by an [Execution Management](#page-7-1) internal state ma-

An example for the interaction between these states will be shown in section [7.4.5.2.](#page-39-0)

The *Application State* characterizes the internal lifecycle of any Process. The states

**Figure 7.5: Application States**

<span id="page-28-3"></span>**[SWS\_EM\_01053] Application State Running** d [Execution Management](#page-7-1) shall consider Process initialization complete when the state [kRunning](#page-72-7) is reported. c

Please note that Service Discovery can introduce non-deterministic delays and thus is advised to be done after reporting [kRunning](#page-72-7) state thus the Process may not

— AUTOSAR CONFIDENTIAL —

<span id="page-28-4"></span>have completed all its initialization when the [kRunning](#page-72-7) state is reported.

**Running** perform main functionality

Terminate

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Four different states are relevant for [Execution Management](#page-7-1):

<span id="page-28-0"></span>**7.4 State Management**

• Application State, see [7.4.2](#page-28-2)

• Machine State, see [7.4.3](#page-29-0)

• Function Group State, see [7.4.4](#page-33-0)

chine. For details see Section [7.3.1.](#page-20-1)

are defined by the [ApplicationState](#page-72-9) enumeration.

**Initializing** application data initialization

• Process State

<span id="page-28-2"></span>**7.4.2 Application State**

create process allocate resources

*[\(RS\\_EM\\_00103\)](#page-12-1)*

29 of 91

<span id="page-28-1"></span>**7.4.1 Overview**

needed.

AUTOSAR AP Release 18-03

**Terminating** store data, free resources, exit

**[SWS\_EM\_01055] Initiation of Process termination** d [Execution Management](#page-7-1) shall initiate termination by sending the SIGTERM signal to a Process. c

Note that from the perspective of [Execution Management](#page-7-1), requirement [\[SWS\\_EM\\_01055\]](#page-28-4) only requests the initiation of the steps necessary for termination. On receipt of SIGTERM, a Process acknowledges the request (by reporting the new state to [Execution Management](#page-7-1) using the [Application-](#page-74-5)[Client::ReportApplicationState](#page-74-5) interface) and then commences the actual

**[SWS\_EM\_01070] Acknowledgement of termination request** d On reception of SIGTERM, the Process shall acknowledge the state change request by reporting

<span id="page-29-4"></span>**[SWS\_EM\_01071] Initiation of Process self-termination** d A Process shall initiate self-termination by reporting the [kTerminating](#page-72-8) state to [Execution Management](#page-7-1).

During the Terminating state, the Process is expected to free internally used resources. The Process indicates completion of the Terminating state by simply exiting (with an appropriate exit code). [Execution Management](#page-7-1) as the parent process can detect termination of the child process and take the appropriate platform-specific actions. For details on the response to "fault" error-codes, e.g. a non-zero exit code,

Requesting and reaching a [Machine State](#page-7-3) is, besides using [Function Group](#page-7-4) [States](#page-7-4) (see [7.4.4\)](#page-33-0), one way to define the current set of running Processes. It is

Each Application can declare in its Application Manifest in which [Machine](#page-7-3)

There are several mandatory [Machine States](#page-7-3) specified in this document ([\[SWS\\_EM\\_01023\]](#page-31-1), [\[SWS\\_EM\\_01024\]](#page-32-2) and [\[SWS\\_EM\\_01025\]](#page-32-3)) that have to be present on each machine. Additional [Machine States](#page-7-3) can be defined on a machine

A [ModeDeclaration](#page-83-0) for each required [Machine State](#page-7-3) has to be defined in the

**[SWS\_EM\_01032] Machine States Obtainment** d [Execution Management](#page-7-1) shall

<span id="page-29-2"></span>**[SWS\_EM\_01044] Machine States Identification** d The API specification shall use

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

obtain the [Machine States](#page-7-3) from the Machine Manifest. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

the [shortName](#page-85-1) for identification of the [Machine State](#page-7-3). c*[\(RS\\_EM\\_00101\)](#page-12-3)*

[kTerminating](#page-72-8) to [Execution Management](#page-7-1). c*[\(RS\\_EM\\_00103\)](#page-12-1)*

will be defined in Section [7.8](#page-67-0) in a future release of this document.

significantly influenced by vehicle-wide events and modes.

specific basis and are therefore not standardized.

<span id="page-29-1"></span>Machine Manifest [TPS\_MANI\_03066].

*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-29-3"></span>termination.

c*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-29-0"></span>**7.4.3 Machine State**

[States](#page-7-3) it has to be running.

30 of 91

The [Machine States](#page-7-3) are determined and requested by the [State Management](#page-7-2) functional cluster, see [7.4.5.1.](#page-36-1) For details on state change management see [7.4.6.](#page-40-0)

The start-up sequence from initial state Startup to the point where [State Man](#page-7-2)[agement](#page-7-2), SM, requests the initial running machine state Driving is illustrated in Fig-

CreateProcess(SM)

ReportApplicationState(kRunning)

kSuccess

SetState("MachineState", Driving)

kSuccess

<span id="page-30-0"></span>**Figure 7.6: Start-up Sequence – from Startup to initial running state Driving**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.7.](#page-31-3) Here, on receipt of the state change request, [Execution Management](#page-7-1) terminates running Processes and then starts Processes active in the new state before

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ApplicationClient::

**OS EM**

main()

All Platform Applications

confirming the state change to [State Management](#page-7-2).

**loop**

**Execution Management**

Startup to Initial Driving State

ure [7.6.](#page-30-0)

31 of 91

AUTOSAR AP Release 18-03

**SM**

**App1**

**EM SM**

SetState("MachineState",StateXYZ)

WaitForTermination(App1)

**loop** Shutdown

**loop** Startup

<span id="page-31-0"></span>**7.4.3.1 Startup**

<span id="page-31-2"></span>*[\(RS\\_EM\\_00101\)](#page-12-3)*

32 of 91

for the Startup [Machine State](#page-7-3):

belongs to the Startup [Machine State](#page-7-3).

plication State Running is reported.

**Execution Management**

Transition to Machine State <<StateXYZ>>

kSuccess

SIGTERM ApplicationClient::ReportApplicationState(kTerminating)

ApplicationClient::ReportApplicationState(kRunning)

CreateProcess(App2)

kSuccess

<span id="page-31-3"></span>**Figure 7.7: State Change Sequence – Transition to machine state StateXYZ**

<span id="page-31-1"></span>**[SWS\_EM\_01023] Machine State Startup** d The Startup [Machine State](#page-7-3) shall be the first state to be active after the startup of [Execution Management](#page-7-1). c

**[SWS\_EM\_01037] Machine State Startup behavior** d The following behavior applies

• For startup of Processes, the startup requirements of section [7.3](#page-20-0) apply.

• All Processes of platform-level Applications configured for Startup shall be started. Processes configured for Startup are based on the reference from the [Processes](#page-84-1) to the [ModeDependentStartupConfig](#page-84-0) in the role [Pro](#page-84-1)[cess](#page-84-1).[modeDependentStartupConfig](#page-85-0) with the instanceRef to the [ModeDec](#page-83-0)[laration](#page-83-0) in the role [ModeDependentStartupConfig](#page-84-0).[machineMode](#page-84-2) that

• [Execution Management](#page-7-1) shall wait for all started Processes until their Ap-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR AP Release 18-03

**App2**

• If that is the case, [Execution Management](#page-7-1) shall notify [State Management](#page-7-2)

• [Execution Management](#page-7-1) shall not change the [Machine State](#page-7-3) by itself until

<span id="page-32-2"></span>**[SWS\_EM\_01024] Machine State Shutdown** d The Shutdown [Machine State](#page-7-3) shall be active after the Shutdown [Machine State](#page-7-3) is requested by [State Man-](#page-7-2)

<span id="page-32-5"></span>**[SWS\_EM\_01036] Machine State Shutdown behavior** d The following behavior ap-

• All Processes, including those of platform-level Applications, that have a Process State different than Idle or Terminated shall be shutdown.

• For shutdown of Processes, the shutdown requirements of section [7.3](#page-20-0) apply.

<span id="page-32-6"></span>**[SWS\_EM\_01058] Shutdown of the Operating System** d There shall be at least one Application consisting of at least one Process that has a [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0) in the role [Process](#page-84-1).[modeDependentStartupConfig](#page-85-0) with the instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDependentStartupCon](#page-84-0)[fig](#page-84-0).[machineMode](#page-84-2) that belongs to the Shutdown [Machine State](#page-7-3). This Application shall contain the actual mechanism(s) to initiate shutdown of the Operating

<span id="page-32-3"></span>**[SWS\_EM\_01025] Machine State Restart** d The Restart [Machine State](#page-7-3) shall be active after the Restart [Machine State](#page-7-3) is requested by [State Management](#page-7-2). c

**[SWS\_EM\_01035] Machine State Restart behavior** d The following behavior applies

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• When Process State of all Processes is Idle or Terminated, all Processes configured for Shutdown shall be started. Processes configured for Shutdown are based on the reference from the [Processes](#page-84-1) to the [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0) in the role [Process](#page-84-1).[modeDependentStartupCon](#page-85-0)[fig](#page-85-0) with the instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0).[machineMode](#page-84-2) that belongs to the Shutdown [Machine](#page-7-3)

that the Startup [Machine State](#page-7-3) is ready to be changed.

a new state is requested by [State Management](#page-7-2).

c*[\(RS\\_EM\\_00101\)](#page-12-3)*

<span id="page-32-0"></span>**7.4.3.2 Shutdown**

[State](#page-7-3).

c*[\(RS\\_EM\\_00101\)](#page-12-3)*

<span id="page-32-1"></span>**7.4.3.3 Restart**

<span id="page-32-4"></span>*[\(RS\\_EM\\_00101\)](#page-12-3)*

33 of 91

System. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

for the Restart [Machine State](#page-7-3):

[agement](#page-7-2). c*[\(RS\\_EM\\_00101\)](#page-12-3)*

plies for the Shutdown [Machine State](#page-7-3):

• All Processes, including those of platform-level Applications, that have a Process State different than Idle or Terminated shall be shutdown.

• For shutdown of Processes, the shutdown requirements of Section [7.3](#page-20-0) apply.

<span id="page-33-1"></span>**[SWS\_EM\_01059] Restart of the Operating System** d There shall be at least one Application consisting of at least one Process that has a [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0) in the role [Process](#page-84-1).[modeDependentStartupConfig](#page-85-0) with the instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDependentStartupCon](#page-84-0)[fig](#page-84-0).[machineMode](#page-84-2) that belongs to the Restart [Machine State](#page-7-3). This Application shall contain the actual mechanism(s) to initiate restart of the Operating System.

If more than one group of functionally coherent Applications is installed on the same machine, the [Machine State](#page-7-3) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine States](#page-7-3) would be required in this

To support this use case, [Function Group States](#page-7-4) can be configured in addition to [Machine States](#page-7-3). Other use cases where starting and terminating individual groups

In general, [Machine States](#page-7-3) are used to control machine lifecycle (startup/shutdown/restart) and Processes of platform level Applications while [Function](#page-7-4) [Group States](#page-7-4) individually control Processes which belong to groups of function-

Figure [7.8](#page-34-0) shows an example state change sequence where several Processes reference [Machine States](#page-7-3) and [Function Group States](#page-7-4) of two Function Groups **FG1** and **FG2**. For simplicity, only the three static Process States Idle, Running, and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

case to cover all possible combinations of active functional clusters.

of Processes might be necessary include diagnostics and error recovery.

[State](#page-7-3).

c*[\(RS\\_EM\\_00101\)](#page-12-3)*

c*[\(RS\\_EM\\_00101\)](#page-12-3)*

34 of 91

<span id="page-33-0"></span>**7.4.4 Function Group State**

ally coherent user level Applications.

Terminated are shown for each process.

• When Process State of all Processes is Idle or Terminated, all Processes configured for Restart shall be started. Processes configured for Restart are based on the reference from the [Processes](#page-84-1) to the [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0) in the role [Process](#page-84-1).[modeDependentStartupCon](#page-85-0)[fig](#page-85-0) with the instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0).[machineMode](#page-84-2) that belongs to the Restart [Machine](#page-7-3)

state

FG1:Off

FG2:Off FG2:Diag

different StartupOptions

<span id="page-34-0"></span>**Figure 7.8: State dependent process control**

• Process **A** references the [Machine State](#page-7-3) Startup. It is a one shot Pro-

• Process **B** references [Machine States](#page-7-3) Startup and Running. It depends on the termination of Process **A**, i.e. an [Execution Dependency](#page-7-5) has been

• Process **C** references [Machine State](#page-7-3) Running only. It terminates when [Ma-](#page-7-3)

• Process **E** references FG1:Running and FG2:Running. Because it references states of different Function Groups, it must use the same startup configuration ([StartupConfig](#page-86-3)) in all states to avoid sequence dependent be-

— AUTOSAR CONFIDENTIAL —

[chine State](#page-7-3) Diagnostics is requested by [State Management](#page-7-2).

• Process **D** references [Function Group State](#page-7-4) FG1:Running only.

F

FG2:Running

E

FG2:Fallback

reference

process transition

FG2: Off

Machine State Startup Running Diagnostics Shutdown

C

FG1:Off FG1:Running

cess, i.e. it terminates after executing once.

configured, as described in [7.3.3.1](#page-24-0)

D

A B

one shot

dependency

Function Group 1

Function Group 2

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

haviour.

35 of 91

State

State

A

B

C

D

E

F

AUTOSAR AP Release 18-03

FG2:Off

t

Process State

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Process **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

state transition and starts again, using a different startup configuration.

reference simultaneously active states must be considered.

of the [Function Group State](#page-7-4). c*[\(RS\\_EM\\_00101\)](#page-12-3)*

not reference at least one state. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

other state is requested. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

which is then valid for all referenced states.

example for such a Process.

For details see [\[3\]](#page-8-6).

36 of 91

<span id="page-35-0"></span>[7.4.6.](#page-40-0)

System design and integration must ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all Processes which

The [Function Group States](#page-7-4) are determined and requested by the [State Man](#page-7-2)[agement](#page-7-2) functional cluster, see [7.4.5.1.](#page-36-1) For details on state change management see

**[SWS\_EM\_01107] Function Group name** d A unique name for each Function Group has to be defined in the Machine Manifest. [Execution Management](#page-7-1) shall obtain the name of the Function Group from the Machine Manifest to set-

<span id="page-35-1"></span>**[SWS\_EM\_01108] Function Group State** d A [ModeDeclaration](#page-83-0) for each required [Function Group State](#page-7-4) has to be defined in the Machine Manifest. Each [Function Group State](#page-7-4) must be assignable to a specific Function Group. [Ex](#page-7-1)[ecution Management](#page-7-1) shall obtain the [Function Group States](#page-7-4) from the Machine Manifest. The API specification shall use the [shortName](#page-85-1) for identification

<span id="page-35-2"></span>**[SWS\_EM\_01109] State References** d Each Process references in its Application Manifest one or more [Function Group States](#page-7-4) of the same or of different Function Groups and/or one or several [Machine States](#page-7-3). In the event of a misconfigured system, [Execution Management](#page-7-1) shall not start an instance which does

<span id="page-35-3"></span>**[SWS\_EM\_01110] Off States** d Each Function Group has an Off State which shall be used by [Execution Management](#page-7-1) as default [Function Group State](#page-7-4), if no

<span id="page-35-4"></span>**[SWS\_EM\_01111] No reference to Off State** d The Off [Function Group States](#page-7-4)

Processes reference in their Application Manifest the states in which they want to be executed. A state can be a [Function Group State](#page-7-4) or a [Machine State](#page-7-3).

If a Process references [Function Group States](#page-7-4) which belong to more than one Function Group, or if it references both [Machine States](#page-7-3) and [Function Group](#page-7-4) [States](#page-7-4), then only one startup configuration ([StartupConfig](#page-86-3)) shall be configured,

This restriction prevents undefined behaviour, because if a Process references states of different Function Groups, which can be active simultaneously, the used startup configurations would depend on the sequence of the referenced [Function Group](#page-7-4) [States](#page-7-4), if different startup configurations were used. Process **E** in Figure [7.8](#page-34-0) is an

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

shall not be referenced in any Application Manifest. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

up the Function Group specific state management. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

If different startup configurations are needed for different Function Groups, then one or more instances of the same Executable can be configured per Function

The arbitrary state change sequence as shown in Figure [7.7](#page-31-3) also applies to state changes of a Function Group - just replace "MachineState" by "Function-Group". On receipt of the state change request, [Execution Management](#page-7-1) terminates no longer needed Processes and then starts Processes active in the new [Function Group State](#page-7-4) before confirming the state change to [State Manage-](#page-7-2)

Remark: The contents of this section is preliminary. This section will be removed as

[State Management](#page-7-2) is the functional cluster which is responsible for determining the current set of active [Machine State](#page-7-3) and [Function Group States](#page-7-4), and for initiating State transitions by requesting them from [Execution Management](#page-7-1). [Execution](#page-7-1) [Management](#page-7-1) performs the State transitions and controls the actual set of running Pro-

[State Management](#page-7-2) is the central point where new [Machine States](#page-7-3) and [Func](#page-7-4)[tion Group States](#page-7-4) can be requested and where the requests are arbitrated, including coordination of contradicting requests from different sources. Additional data

• Platform Health Management to trigger error recovery, e.g. to activate fallback

• Update and Configuration Management to switch the system into states where

• authorized applications, e.g. a vehicle state manager which might be located in a

• Network Management to coordinate required functionality and network state

State Change requests can be issued by other Functional Clusters via Inter Functional Cluster (IFC) Interfaces, or ara::com service interfaces can be used to interact with

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

soon as a dedicated [State Management](#page-7-2) specification document is available.

Group.

[ment](#page-7-2).

<span id="page-36-0"></span>**7.4.5 State Management Architecture**

cesses, depending on the current States.

The State change requests can be issued by:

and events might need to be considered for arbitration.

software or configuration can be updated

different machine or on a different ECU

• Diagnostics, to switch the system into diagnostic states

<span id="page-36-1"></span>**7.4.5.1 State Management**

functionality

[State Management](#page-7-2).

37 of 91

Since [State Management](#page-7-2) functionality is critical, access from other Functional Clusters or Applications must be secured, e.g. by IAM (Identity and Access Management). [State Management](#page-7-2) is monitored and supervised by Platform Health Management.

[State Management](#page-7-2) provides interfaces to request information about current states.

[State Management](#page-7-2) functionality is highly project specific, and AUTOSAR decided against specifying functionality like the Classic Platforms BswM for the Adaptive Platform. It is planned to only specify IFC interfaces and a set of basic service interfaces, and to encapsulate the actual arbitration logic into project specific code (e.g. a library), which can be plugged into the [State Management](#page-7-2) framework and has standardized interfaces between framework and arbitration logic, so the code can be reused on dif-

The arbitration logic code might be individually developed or (partly) generated, based on standardized configuration parameters. These and other design decisions are still

An overview of the interaction of [State Management](#page-7-2), [Execution Management](#page-7-1)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

under discussion, and details will be provided at a later point in time.

and Applications is shown in Figure [7.9.](#page-38-0)

ferent platforms.

38 of 91

<span id="page-38-0"></span>**Figure 7.9: State Management Architecture**

Additional interfaces, e.g. to Platform Health Management, are not shown in this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

figure.

39 of 91

Figure [7.10](#page-39-1) shows a simplified example for the interaction between different types of states. One can see the state transitions of a Function Group and the Process and Application States of one Process which references one state of this Function Group, ignoring possible delays and dependencies if several Processes were involved. The interaction is identical if the Process references a [Machine State](#page-7-3)

**Arbitration of input data (e.g. state requests, events) to determine current target states**

vehicle management, error management, diagnostics, authorized applications, etc.

ara::com

\*SetState\*(FG1, State2) return \*SetState\*(FG1, State3) (success)

State Transition State Transition

<span id="page-39-0"></span>**7.4.5.2 State Interaction**

Process State

allocate resources

Start()

40 of 91

FG1 State

**FG1:State1** initial state of Function Group "FG1" (example)

**Idle** (Application Manifest references FG1:State2)

Execute

schedule

instead of a [Function Group State](#page-7-4).

**Execution Management**

**State Management**

**Starting** process created, resources allocated

*State Transitions managed by EM*

*Process Lifecycle managed by EM*

**Application Process**

ReportApplicationState

create process Terminate

(Running)

Schedule

**Running** perform main functionality

<span id="page-39-1"></span>**Figure 7.10: Interaction between states**

— AUTOSAR CONFIDENTIAL —

**Running**

Terminate()

**Terminating** store data, free resources, exit

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ReportApplicationState (Terminating)

Terminate **Terminating**

*optional*

**FG1:State2 FG1:State3**

Application State

**Initializing** application data initialization AUTOSAR AP Release 18-03

**Terminated** process resources freed

return (success)

"waitpid" process terminated

confirm

trigger

[State Management](#page-7-2) can request to change one or several [Function Group](#page-7-4) [States](#page-7-4) and/or the [Machine State](#page-7-3) from [Execution Management](#page-7-1) by passing pairs of <Function Group><requested State> as parameters, with [Machine State](#page-7-3)

**[SWS\_EM\_01026] State Change** d A state change request by [State Management](#page-7-2) shall lead to immediate state transitions and hereof a state change to the requested

[State Management](#page-7-2) can request multiple [Machine State](#page-7-3) and [Function Group](#page-7-4) [State](#page-7-4) changes sequentially by issuing several individual state change requests, or atomically within the same state change request, which leads to multiple coherent state changes. However, the following restriction applies to avoid undefined behaviour while

<span id="page-40-2"></span>**[SWS\_EM\_01034] Deny State Change Request** d [Execution Management](#page-7-1) shall deny state change requests, that are received before all previously requested [Machine](#page-7-3) [State](#page-7-3) and/or [Function Group State](#page-7-4) transitions are completed. If a request is denied, [Execution Management](#page-7-1) shall return an error code to the requester of the

<span id="page-40-5"></span>**[SWS\_EM\_02058] State Transition Timeout** d If a timeout is detected when stopping or starting Processes at a state transition, [Execution Management](#page-7-1) shall return an

This implies that the state change request blocks until the state transitions are com-

**[SWS\_EM\_02056] State Change Failed** d [Execution Management](#page-7-1) shall return an error code to the requester of the state changes when other or unspecified errors occur

<span id="page-40-4"></span>**[SWS\_EM\_02057] State Change Successful** d When [Execution Management](#page-7-1) succeeds with the requested state transitions, a success code shall be returned to

A table that summarized the requirements of this section can be found in Appendix

means that a [Process](#page-84-1) has in its Application Manifest an aggregation from the [Process](#page-84-1) containing a [ModeDependentStartupConfig](#page-84-0) in the role [Process](#page-84-1).[mod](#page-85-0)[eDependentStartupConfig](#page-85-0) with an instanceRef to a [ModeDeclaration](#page-83-0) in the role [ModeDependentStartupConfig](#page-84-0).[machineMode](#page-84-2) or in the role [ModeDepen-](#page-84-0)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[dentStartupConfig](#page-84-0).[functionGroupMode](#page-84-3) that belongs to that *State*.

[Machine State](#page-7-3) and/or [Function Group States](#page-7-4). c*[\(RS\\_EM\\_00101\)](#page-12-3)*

the state transitions are performed by [Execution Management](#page-7-1):

error code to the requester of the state changes c*[\(RS\\_EM\\_00101\)](#page-12-3)*

<span id="page-40-0"></span>**7.4.6 State Change**

<span id="page-40-1"></span>being treated like any [Function Group State](#page-7-4).

state transition. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

<span id="page-40-3"></span>pleted or until an error is detected.

[C.2.1.](#page-87-1)

41 of 91

at a state transition. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

In the following requirements, the term

"the *Process* references a *State*"

the requester of the state changes. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

A *State* can be a [Machine State](#page-7-3) or a [Function Group State](#page-7-4) dependent on the

*CurrentStates* is the collection of the [Function Group States](#page-7-4) of all configured Function Groups and the [Machine State](#page-7-3) at the point in time before one or sev-

*RequestedStates* is the collection of the [Function Group States](#page-7-4) of all configured Function Groups and the [Machine State](#page-7-3) at the point in time when all ongoing state transitions are finished. (Remember that new state change requests are rejected

A *SingleReferenceProcess* references in its Application Manifest either [Ma](#page-7-3)[chine States](#page-7-3) or states of one Function Group only. In Figure [7.8](#page-34-0) this would

A *MultiReferenceProcess* references in its Application Manifest more than one type of states, e.g. [Machine States](#page-7-3) and [Function Group States](#page-7-4), or states of more than one Function Group. In Figure [7.8](#page-34-0) this would apply to Process **E**. As explained in section [7.4.4,](#page-33-0) different startup configurations are not permitted in this case.

On a state change [Execution Management](#page-7-1) is required to shutdown no longer active Processes ([\[SWS\\_EM\\_01060\]](#page-41-0)). For shutdown the requirements of Section [7.3](#page-20-0) apply.

• has different aggregated [StartupOption](#page-86-2)s in the role [StartupConfig](#page-86-3).[star](#page-86-7)[tupOption](#page-86-7), referenced by the [ModeDependentStartupConfig](#page-84-0)s in the role

**–** with an instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0).[machineMode](#page-84-2) or [ModeDependentStartupCon](#page-84-0)[fig](#page-84-0).[functionGroupMode](#page-84-3) that belongs to the referenced *CurrentState*,

**–** with an instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0).[machineMode](#page-84-2) or [ModeDependentStartupCon](#page-84-0)[fig](#page-84-0).[functionGroupMode](#page-84-3) that belongs to the referenced *RequestedState*.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

used reference to a [ModeDeclaration](#page-83-0).

until this point in time, see [\[SWS\\_EM\\_01034\]](#page-40-2))

apply to all Processes except Process **E**.

For each *SingleReferenceProcess*, that

and

and, for each *MultiReferenceProcess*, that

or

42 of 91

<span id="page-41-0"></span>**[SWS\_EM\_01060] Shutdown state change behavior** d

• references exactly one of the *CurrentStates*, and

• references exactly one of the *CurrentStates*, and

• references exactly one of the *RequestedStates*, and

[ModeDependentStartupConfig](#page-84-0).[startupConfig](#page-84-4)

• has a Process State different than [Idle or Terminated]

• references none of the *RequestedStates*, and

eral parallel state transitions start.

• references at least one of the *CurrentStates*, and

in the Application Manifest, see [TPS\_MANI\_03150].

• has a Process State different than [Idle or Terminated]

**[SWS\_EM\_01065] Shutdown state timeout monitoring behavior** d

[Execution Management](#page-7-1) monitors the time required by the Processes to terminate. The default value of the Process termination timeout is defined by the system integrator in the Machine Manifest, see [TPS\_MANI\_03151]. This value may be overwritten for individual Processes by defining the Process termination timeout parameter

[Execution Management](#page-7-1) waits until the Process State of all affected Processes

[Execution Management](#page-7-1) shall monitor the time required by the Processes to terminate – that is the Process State of the Process is Idle or Terminated. In case of a timeout ([TPS\_MANI\_03151]) the following set of actions shall be performed

• Platform Health Management is notified about the timeout to initiate appro-

• The timeout condition is reported back to the requester of the State transition to notify that the State change request cannot be fulfilled, see [\[SWS\\_EM\\_02058\]](#page-40-5).

On a state change [Execution Management](#page-7-1) is required to start Processes active in the new state. For startup the requirements of section [7.3](#page-20-0) apply ([\[SWS\\_EM\\_01066\]](#page-42-1)).

• has different aggregated [StartupOption](#page-86-2)s in the role [StartupConfig](#page-86-3).[star](#page-86-7)[tupOption](#page-86-7), referenced by the [ModeDependentStartupConfig](#page-84-0)s in the role

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• references none of the *RequestedStates*, and

the Process shall be shutdown. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

<span id="page-42-0"></span>is Idle or Terminated.

by [Execution Management](#page-7-1):

c*[\(RS\\_EM\\_00101\)](#page-12-3)*

or

43 of 91

priate recovery actions.

<span id="page-42-1"></span>**[SWS\_EM\_01066] Start state change behavior** d

• references none of the *CurrentStates*, and

• references exactly one of the *RequestedStates*, and

• references exactly one of the *CurrentStates*, and

• references exactly one of the *RequestedStates*, and

[ModeDependentStartupConfig](#page-84-0).[startupConfig](#page-84-4)

• has a Process State that is [Idle or Terminated]

For each *SingleReferenceProcess*, that

**–** with an instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0).[machineMode](#page-84-2) or [ModeDependentStartupCon](#page-84-0)[fig](#page-84-0).[functionGroupMode](#page-84-3) that belongs to the referenced *CurrentState*,

**–** and with an instanceRef to the [ModeDeclaration](#page-83-0) in the role [ModeDepen](#page-84-0)[dentStartupConfig](#page-84-0).[machineMode](#page-84-2) or [ModeDependentStartupCon](#page-84-0)[fig](#page-84-0).[functionGroupMode](#page-84-3) that belongs to the referenced *RequestedState*.

[Execution Management](#page-7-1) monitors the time required by the Processes to start. The default value of the Process start-up timeout is defined by the system integrator in the

[Execution Management](#page-7-1) waits until the Process State of all affected Processes

[Execution Management](#page-7-1) shall monitor the time required by the Processes to reach the Running state. For definition of the Process start-up timeout parameters in the

**[SWS\_EM\_01067] Confirm State Changes** d In case the Processes report the Running state within the defined timeout interval ([TPS\_MANI\_03146]), [Execution](#page-7-1) [Management](#page-7-1) shall send a confirmation of the state change to the initiator of the state

<span id="page-43-3"></span>**[SWS\_EM\_01068] Report start-up timeout** d In case of a timeout the following set of

• Platform Health Management is notified about the timeout to initiate appro-

• The timeout condition is reported back to the requester of the State transition to notify that the State change request cannot be fulfilled, see [\[SWS\\_EM\\_02058\]](#page-40-5).

<span id="page-43-1"></span>**[SWS\_EM\_01028] Get State Information** d [Execution Management](#page-7-1) shall provide an interface to retrieve the current [Machine State](#page-7-3) or a [Function Group State](#page-7-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and

is Running.

change. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

c*[\(RS\\_EM\\_00101\)](#page-12-3)*

44 of 91

<span id="page-43-0"></span>**7.4.7 State Information**

priate recovery actions.

and, for each *MultiReferenceProcess*, that

• references none of the *CurrentStates*, and

the Process shall be started. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

Machine Manifest, see [TPS\_MANI\_03149].

<span id="page-43-2"></span>Application Manifest see [TPS\_MANI\_03149].

actions shall be performed by [Execution Management](#page-7-1):

• references at least one of the *RequestedStates*, and

• has a Process State that is [Idle or Terminated]

by passing a Function Group identifier as parameter, with "MachineState" being treated

As well as potentially returning the requested state information the interface to retrieve the current [Machine State](#page-7-3) or a [Function Group State](#page-7-4) also returns information on whether or not the requested information can be provided. The possible responses

<span id="page-44-0"></span>**[SWS\_EM\_02044] State Change in Progress** d If [Execution Management](#page-7-1) performs a state change of the [Machine State](#page-7-3) or [Function Group State](#page-7-4) for which state information is requested, [Execution Management](#page-7-1) shall return to the requester of the state information that it's busy and cannot provide a current state. c

<span id="page-44-1"></span>**[SWS\_EM\_02049] State Change Failed** d If the last state change of the [Function](#page-7-4) [Group State](#page-7-4) or of the [Machine State](#page-7-3), for which state information is requested, failed, then [Execution Management](#page-7-1) shall return an error code to the requester of

<span id="page-44-2"></span>**[SWS\_EM\_02050] State Information Success** d If [Execution Management](#page-7-1) can successfully provide the requested state information, [Execution Management](#page-7-1) shall return a success code to the requester of the state information. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

A table that summarized the requirements of this chapter can be found in Appendix

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are specified by [\[SWS\\_EM\\_02044\]](#page-44-0), [\[SWS\\_EM\\_02049\]](#page-44-1) and [\[SWS\\_EM\\_02050\]](#page-44-2).

like any Function Group. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

the state information. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

*[\(RS\\_EM\\_00101\)](#page-12-3)*

[C.2.3.](#page-89-0)

45 of 91

<span id="page-45-0"></span>**7.5 Application Recovery Actions**

[Execution Management](#page-7-1) is responsible for the state dependent management of Process start/stop, so it has to have the special right to start and stop Processes.

The Platform Health Management monitors Processes and could trigger a Recovery Action in case any Process behaves not within the specified parameters.

The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the

**Figure 7.11: Adaptive Platform - Recovery Action Architecture**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-45-1"></span>**7.5.1 Overview**

Application Manifest.

<span id="page-45-2"></span>**7.5.2 Recovery Actions**

46 of 91

<span id="page-46-2"></span>**[SWS\_EM\_01016] Restart Process** d [Execution Management](#page-7-1) shall provide an inter functional cluster interface to restart a specific Process on the request from the

<span id="page-46-5"></span>**[SWS\_EM\_01062] Restart Process Behavior** d [Execution Management](#page-7-1) shall restart a specific Process on the request from the Platform Health Management with the exact same [startupConfig](#page-84-4) of the [modeDependentStartupConfig](#page-85-0) that

<span id="page-46-6"></span>**[SWS\_EM\_01063] Process Restart Failed** d [Execution Management](#page-7-1) shall return an error code to the requester of the Process restart when the Process restart could

<span id="page-46-7"></span>**[SWS\_EM\_01064] Process Restart Successful** d When [Execution Management](#page-7-1) succeeds with restarting the Process, a success code shall be returned to the re-

<span id="page-46-3"></span>**[SWS\_EM\_01018] Override State** d [Execution Management](#page-7-1) shall provide an inter functional cluster interface to force [Execution Management](#page-7-1) to switch to specific [Function Group States](#page-7-4) and/or to a specific [Machine State](#page-7-3) on the request from

**[SWS\_EM\_01061] Override State Interrupt** d An Override State request shall stop any currently "ongoing" state transition and process the "override" state changes. c

Please note that [\[SWS\\_EM\\_02056\]](#page-40-3), [\[SWS\\_EM\\_02057\]](#page-40-4) and [\[SWS\\_EM\\_02058\]](#page-40-5) also

[Machine State](#page-7-3) and [Function Group State](#page-7-4) changes can be requested individu-

The rules for state transitions as described in [\[SWS\\_EM\\_01060\]](#page-41-0), [\[SWS\\_EM\\_01065\]](#page-42-0), [\[SWS\\_EM\\_01066\]](#page-42-1), [\[SWS\\_EM\\_01067\]](#page-43-2), and [\[SWS\\_EM\\_01068\]](#page-43-3) also apply for Override State requests. Please note that a termination request that may be required to be send to a Process, should be delayed until this Process reports its Running Application

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-46-0"></span>**7.5.2.1 Restart Process**

<span id="page-46-1"></span>**7.5.2.2 Override State**

*[\(RS\\_EM\\_00013\)](#page-11-6)*

State.

47 of 91

apply for Override State requests.

Platform Health Management. c*[\(RS\\_EM\\_00013\)](#page-11-6)*

belongs to the to be restarted Process. c*[\(RS\\_EM\\_00013\)](#page-11-6)*

not be finished successfully. c*[\(RS\\_EM\\_00013\)](#page-11-6)*

quester of the Process restart. c*[\(RS\\_EM\\_00013\)](#page-11-6)*

<span id="page-46-4"></span>the Platform Health Management. c*[\(RS\\_EM\\_00013\)](#page-11-6)*

ally or in parallel by the Platform Health Management.

<span id="page-47-0"></span>**7.6 Deterministic Execution**

event-driven or cyclic; i.e. time-driven.

the behavior in the absence of errors.

given deadline (a point in time).

ways produces the same output.

depends on the system and on the safety goals.

calculation. For details see [7.6.2.](#page-49-0)

In real-time systems, deterministic execution often means, that a calculation of a given set of input data always produces a consistent output within a bounded time, i.e. the

In the context of [Execution Management](#page-7-1), the term "calculation" can apply to execution of a thread, a Process, or a group of Processes. The calculation can be

It is also worthwile to note that determinism must be distinguished from other nonfunctional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines

There are multiple elements in determinism and here we distinguish them as follows:

• Time Determinism: The output of the calculation is always produced before a

• Data Determinism: Given the same input and internal state, the calculation al-

• Full Determinism: Combination of Time and Data Determinism as defined above.

In particular, deterministic behavior is important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

Expected use cases of the Adaptive Platform where such determinism is required

• Software Lockstep: To execute ASIL C/D applications with high computing performance demands, specific measures, such as software lockstep are required, due to high transient hardware error rates of high performance microprocessors. Software lockstep is a technique where the calculation is done redundantly through two different execution paths and the results are compared. To make the redundant calculations comparable, software lockstep requires a fully deterministic

• Reuse of verified software: The deterministic subsystem shows the same behavior on different platforms which satisfy the performance and resource needs of the subsystem, regardless of other differences in each environment, such as existence of unrelated applications. Examples include the different development and simulation platforms. Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem is deployed on and don't need to be repeated.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-47-1"></span>**7.6.1 Determinism**

behavior is reproducible.

include:

48 of 91

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve this, sufficient and guaranteed computing resources (processor time, memory, service response times etc.) must be assigned to the software entities that perform the calculation. For more information on resources see

Non-deterministic "best-effort" Processes can request guaranteed minimum resources for basic functionality, and additionally can have maximum resources specified for monitoring. However, if Time Determinism is requested, the resources must be

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this must be treated as an error and recovery actions must be initiated. In nondeterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can be tolerated and mitigated without dedicated error

Fully-Deterministic behavior additionally requires Data Determinism, however in many

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results always need to be exactly

A common approach to verify Data Determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent. Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

guaranteed at any time, i.e. minimum and maximum resources are identical.

<span id="page-48-0"></span>**7.6.1.1 Time Determinism**

chapter [7.7.](#page-61-0)

management.

cases Time Determinism is sufficient.

the same, assuming the same initial internal state.

requiring the use of dedicated hardware.

<span id="page-48-1"></span>**7.6.1.2 Data Determinism**

<span id="page-48-2"></span>**7.6.1.3 Full Determinism**

49 of 91

Determinism must be guaranteed.

Currently, only Full Deterministic behavior of one Process is specified. Determinism of a cluster of Processes on one or even several machines needs extensions of the

Non-deterministic behavior may arise from different reasons; for example insufficient computing resources, uncoordinated access of data, potentially by multiple threads running on multiple processor cores. The order in which the threads access such data

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load, sporadic unrelated events, race

As explained in [7.6.1,](#page-47-1) future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specify mechanisms which support deterministic multithread execution to support high performance software lockstep so-

• Safety goals for Highly Automated Driving (HAD) systems can be up to ASIL D.

• High Performance Computing (HPC) demands can only be met by non automotive-grade, e.g. consumer electronics (CE), microprocessors, which have high transient hardware error rates compared to automotive-grade microcontrollers. Most likely no such microprocessor is available for ASIL above B, at

• To deal with high error rates, ASIL C/D HAD applications require specific measures, in particular software lockstep, where execution is done redundantly

• To make these redundant calculations comparable, software lockstep requires a fully deterministic calculation which must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculations, sporadic unrelated events, race conditions, deviating random numbers etc., i.e. for the same input and initial conditions it always pro-

• To meet HPC demands, highly predictable and reliable multi-threading must be

Figure [7.12](#page-50-0) shows a simplified example for a possible software lockstep architecture.

Two redundant Processes, which run in an internal cycle, get in each cycle the same input data via regular interfaces of the Communication Management and produce

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

(in the absence of errors) the same results, due to full deterministic execution.

through two different paths and the result is compared to detect errors.

Communication Management, which have not been specified yet.

will affect the result, which makes it non-deterministic ("race condition").

<span id="page-49-0"></span>**7.6.2 Redundant Deterministic Execution**

lutions. Here are some additional rationales behind it:

least for the parts relevant to the design.

duces the same result within a given time.

supported

50 of 91

conditions, etc.

[Execution Management](#page-7-1) provides DeterministicClient APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers. In case of software lockstep, the DeterministicClient interacts with an optional software lockstep framework to ensure identical behavior of the redundantly executed Processes. DeterministicClient interacts with Communication Manage-

For each execution cycle, the software lockstep framework synchronizes input data in cooperation with Communication Management, makes sure that random numbers and activation time stamps are identical for the redundantly executed Processes, synchronizes triggering of execution, and compares the output to detect failures (e.g. transient processor core or memory errors due to radiation) in one of the redundant Processes. This infrastructure layer can span over multiple hardware instances and

Details of the software lockstep framework are out of scope of the Adaptive Platform specification. The interaction with DeterministicClient and Communication Management depends on hardware architecture and specific platform design and is a USP of

user process

input data output data

synchronization with activation cycle

**DeterministicClient**

**software lockstep framework synchronize input and redundant execution, compare output**

<span id="page-50-0"></span>**redundant** user process

**Figure 7.12: Software Lockstep in a typical data flow processing**

In case of restart of one of the Processes as an error recovery due to detected errors in the result comparison, the internal states (i.e. internal memory) need to be resynchronized. To do so, both redundant Processes might need to be re-initialized or even

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**DeterministicClient**

synchronization with activation cycle

platform providers; so this can only be partly specified in later releases.

**Communication Management** 

**Communication Management**

Figure [7.13](#page-51-0) zooms into one of the redundantly executed Processes.

ment to synchronize data handling with cycle activation.

is implementation specific.

details not yet specified

restarted.

51 of 91

data flow

user process producing data

AUTOSAR AP Release 18-03

user process consuming data

RunWorkerPool()

worker

GetActivationTime() GetNextActivationTime()

workers joining

The Adaptive Platform needs to provide some library functions to support redundant deterministic execution with sufficient isolation. The library functions (Determinis-

> no interaction

worker

Register worker

worker

worker

GetRandom()

RunWorkerPool()

**DeterministicClient provide activation cycle control, worker pool, random numbers, activation time**

access input data synchronization with publish output data

activation cycle

**Communication Management service registration and discovery, provide stable input data, receive output data**

<span id="page-51-0"></span>**Figure 7.13: Cyclic Deterministic Execution**

Cyclic Process behavior is controlled by a wait point API. The API returns a code to control the process mode (register services/ service discovery/ init/ run/ terminate). The execution is triggered by the DeterministicClient, depending on a defined period or on received events. Within a Process, all input data is available via ara::com (pollingbased access only) when execution starts and stable over one execution cycle. For

The workload can be deployed to a worker pool API, which allows deterministic parallel execution of application functions (workers), which are not allowed to exchange any information while they are running, i.e. they don't access data which can be altered by other workers to avoid race conditions. The workers can physically run in parallel or

Additional DeterministicClient APIs provide random numbers and activiation time stamps. Common HAD algorithms use particle filters which require random numbers. The random numbers are assigned to specific workers to allow deterministic redundant execution. The activation time stamps don't change until the Process reaches its next wait point. For deterministic redundant execution, random number seeds and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

time stamps need to be synchronized. For details see [7.6.3.3](#page-55-0) and [7.6.3.4.](#page-55-1)

ara::com ara::com

details not yet specified

ticClient) run in the context of the user Process.

WaitForNextActivation()

details see [7.6.3.1.](#page-53-0)

52 of 91

sequentially in any order. For details see [7.6.3.2.](#page-54-0)

Terminate

Run

Service Discovery Init

Services

**user process**

At the end of the execution cycle, the Process returns to the wait point and waits for

The APIs of DeterministicClient are standardized and provide abstraction of the application deployment on the actual hardware. The implementation is vendor specific and needs to be configured at integration time individually for each Process which uses it.

Different variants of the DeterministicClient might work in a software lockstep environ-

**Figure 7.14: Deterministic Execution Interface**

This section describes the APIs shown in Figure [7.13,](#page-51-0) and how they need to be used by a Process to execute deterministically, so the Process can be transparently inte-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-52-0"></span>**7.6.3 Cyclic Deterministic Execution**

grated into a software lockstep environment.

53 of 91

ment or stand-alone, to support cyclic execution and deterministic worker pools.

the next activation.

<span id="page-53-0"></span>**7.6.3.1 Control of Cyclic Execution**

triggered via two distinct mechanisms.

Platform specification.

period.

[Management](#page-7-1).

54 of 91

again to wait for the next activation. c*[\(RS\\_EM\\_00052\)](#page-11-7)*

Discovery", "Init", "Run", and "Terminate". c*[\(RS\\_EM\\_00052\)](#page-11-7)*

the only occasion for performing service registering).

• Terminate: The Process terminates.

must be the only occasion for performing service discovery).

• Init: The Process initializes its internal data structures (once).

• Run: The Process performs one cycle of its normal cyclic execution.

This cyclic behavior can be used in a software lockstep environment to initialize and trigger execution of redundant Processes and compare the results after a cycle has finished. For redundant execution, the execution behavior and its budget (activation timing, computing time, computing resources) must be explicitly visible for [Execution](#page-7-1)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Execution Management](#page-7-1) provides an API to trigger and control recurring, i.e. cyclic execution of the main thread code within a Process. A return value controls the

<span id="page-53-1"></span>**[SWS\_EM\_01301] Cyclic Execution** d [Execution Management](#page-7-1) shall provide a blocking wait point API [DeterministicClient::WaitForNextActivation](#page-76-4). The Process executes one cycle when the wait point API returns and then calls the API

The activation behavior can be realized by [Execution Management](#page-7-1) together with the Communication Management as required by the safety concept. Execution is

• Periodic activation means that [Deterministic-](#page-76-4)[Client::WaitForNextActivation](#page-76-4) returns periodically based on a defined

• Event-triggered activation means that [Deterministic-](#page-76-4)[Client::WaitForNextActivation](#page-76-4) returns based on the communicationevent-triggers that are configured for the Process from the outside via Communication Management, e.g. by external units, events generated due to the arrival of data or timer events. Details are out of scope of the Adaptive

<span id="page-53-2"></span>**[SWS\_EM\_01302] Cyclic Execution Control** d [Deterministic-](#page-76-4)[Client::WaitForNextActivation](#page-76-4) shall return a code to control the execution mode of the calling Process. Possible modes are "Register Services", "Service

The return codes are used to synchronize the behavior of the Processes in case of redundant execution. The Processes return to [Deterministic-](#page-76-4)

• Register Services: The Process registers communication services (this must be

• Service Discovery: The Process does communication service discovery (this

[Client::WaitForNextActivation](#page-76-4) after each of the usual sequential steps

internal lifecycle (e.g. init, run, terminate) of the Process, see Figure [7.13.](#page-51-0)

[Execution Management](#page-7-1) together with Communication Management initiate service discovery so that in total the behavior is deterministic. Optionally, e.g. if necessary for a software lockstep implementation, all input data as received via Communication Management must be available when a cycle starts and guaranteed to be determinis-

<span id="page-54-1"></span>**[SWS\_EM\_01305] Worker Pool** d [Execution Management](#page-7-1) shall provide a blocking API [DeterministicClient::RunWorkerPool](#page-76-5) to run a deterministic worker pool

The worker pool is triggered by the main-thread of the Process in a sequential order. DeterministicClient::RunWorkerPool is blocking and therefore there is no parallelism between the main-thread and the worker pool. The user Process is not allowed to create threads on its own by using normal POSIX mechanisms to avoid the risk of

The implementation and size of the worker pool is hidden from the user. The Integrator decides about the size (a configuration parameter "NumberOfWorkers" will be added in the next release of the Adaptive Platform specification) and the implementation.

If the number of required workers exceeds the number of threads in the deterministic worker pool, [Execution Management](#page-7-1) can use the threads of the pool several times sequentially (with unrestricted interleaving), which shall be transparent to the user of

To achieve Data Determinism, the parallel workers within a Process need to satisfy certain implementation properties, e.g. no exchange of data is allowed between the workers. For details see section [7.6.3.6.](#page-59-0) Other, more complex solutions which allow interaction between the workers would be possible, but they increase complexity, reduce utilization and transparency, and are error-prone regarding the deterministic behavior.

The worker pool runs within the Process context of the caller of this API. It is designed as part of [Execution Management](#page-7-1) to guarantee the deterministic behavior by incorporating it in the [DeterministicClient::WaitForNextActivation](#page-76-4)-cycle, where also the seeds for the pseudo random generation are provided (see [7.6.3.3\)](#page-55-0).

[DeterministicClient::RunWorkerPool](#page-76-5) registers a "worker" runnable object, along with its parameter object. The parameter contains a set of objects, which are processed in parallel by the same runnable object invoked from multiple workers in the pool. This means, the deterministic worker pool is used to process a set of container elements, which are the parameters to the worker. Each element in the container represents a job to be computed. (e.g. based on POSIX threads.) The deterministic distribution of the elements to individual workers is done by using the container iterator.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Configuration details (e.g. activation period) will be provided in a later release.

to be used within the Process execution cycle. c*[\(RS\\_EM\\_00053\)](#page-12-4)*

tically consistent.

<span id="page-54-0"></span>**7.6.3.2 Worker Pool**

the thread-pool.

55 of 91

inducing indeterministic behavior.

An example for the implementation of a "worker" runnable object can be found in sec-

The aim is to abstract the data processing as far as possible, irrespective of the actual number of available parallel execution paths. Example: a task with N similar subtasks (e.g. N Kalman-filters). The task is assigned to the worker pool and the worker pool processes it using a given worker-runable-object (here the worker-runable-object would

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (workers) could add unnecessary complexity and can lead to extremely heterogeneous runtime utilization, as each worker may have different computing time. This would complicate the planning of resource

<span id="page-55-2"></span>**[SWS\_EM\_01308] Random Numbers** d [Execution Management](#page-7-1) shall provide an API [DeterministicClient::GetRandom](#page-77-3) which provides "Deterministic" random numbers. 'Deterministic" means, that the provided random numbers are identical for Processes which are executed redundantly, including within workers being processed

The random numbers are assigned to specific workers to allow deterministic redundant

For the cyclic behavior of the workers, [Execution Management](#page-7-1) uses a deterministic

The deterministic user Process might need timing information while cyclically (see [7.6.3.1\)](#page-53-0) processing its input data. The used time value may have an influence on the calculated results. Therefore, [Execution Management](#page-7-1) returns deterministic timestamps that represent the points in time when the current cycle was activated and when the next cycle will be activated, if this value is known. The timestamps must be identical for Processes which are executed redundantly, e.g. in a lockstep environment (see

**[SWS\_EM\_01310] Get Activation Time** d [Execution Management](#page-7-1) shall provide an API [DeterministicClient::GetActivationTime](#page-78-3) which provides a deterministic timestamp that represents the point in time when the current cycle was activated by [DeterministicClient::WaitForNextActivation](#page-76-4) (see [\[SWS\\_EM\\_01301\]](#page-53-1)). Deterministic means, that the timestamps are identical for Processes which are executed redundantly. Subsequent calls within a cycle shall always return the same value.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

deployment, which is necessary for black-box integration.

by a worker pool (see [\[SWS\\_EM\\_01305\]](#page-54-1)). c*[\(RS\\_EM\\_00053\)](#page-12-4)*

and unique pseudo random number concept.

tion [7.6.3.7](#page-59-1)

execution.

<span id="page-55-3"></span>[7.6.2\)](#page-49-0).

56 of 91

<span id="page-55-4"></span>c*[\(RS\\_EM\\_00053\)](#page-12-4)*

<span id="page-55-1"></span>**7.6.3.4 Time Stamps**

be e. g. the Kalman-filter).

<span id="page-55-0"></span>**7.6.3.3 Random Numbers**

**[SWS\_EM\_01311] Activation Time Unknown** d In case no previous call of [Deter](#page-76-4)[ministicClient::WaitForNextActivation](#page-76-4) with return value kRun has occured when calling [DeterministicClient::GetActivationTime](#page-78-3), [Execution Man-](#page-7-1)

<span id="page-56-1"></span>**[SWS\_EM\_01312] Get Next Activation Time** d [Execution Management](#page-7-1) shall provide an API [DeterministicClient::GetNextActivationTime](#page-78-4) which provides a deterministic timestamp that represents the point in time when the next cycle will be activated by [DeterministicClient::WaitForNextActivation](#page-76-4) (see [\[SWS\\_EM\\_01301\]](#page-53-1)). Deterministic means, that the timestamps are identical for Processes which are executed redundantly. Subsequent calls within a cycle shall always

<span id="page-56-2"></span>**[SWS\_EM\_01313] Next Activation Time Unknown** d In case the next activation time is not known when calling [DeterministicClient::GetNextActivationTime](#page-78-4), e.g. because of non-equidistant cycle timing, [Execution Management](#page-7-1) shall return

To ensure Time Determinism (see [7.6.1.1\)](#page-48-0), i.e. to make sure that a cyclic deterministic execution within a Process (see [7.6.3.1\)](#page-53-0) is finished at a given deadline we need:

• The integrator needs to assign appropriate resources to the Process.

now out of scope of the Adaptive Platform specification.

• [Execution Management](#page-7-1) supports deterministic multithreading to meet high

• The integrator needs to assign appropriate scheduling policies. Details and options other than standard POSIX scheduling policies (see [\[SWS\\_EM\\_01014\]](#page-70-2)) heavily depend on the used Operating System, are vendor specific, and are for

• The integrator needs to configure deadline monitoring, possibly execution budget monitoring, and appropriate recovery actions in case of violations. For more

To make sure that all Processes which use the DeterministicClient APIs get enough computing resources and can finish their cycle in time, it is in particular important to know when the worker pool ([DeterministicClient::RunWorkerPool](#page-76-5)) is needed within a cycle. Also, a good computing resource utilization can only be achieved if usage of the workers (i.e. of available cores) can be distributed evenly over time. If the application code is known to the integrator, it should not be a problem to analyze the behavior and configure the system accordingly. However, if third party "black box" applications are delivered for integration, their resource demands need to be described in a standardized way, so the integrator has a rough idea about the distribution of resource consumption within a [DeterministicClient::WaitForNextActivation](#page-76-4)-cycle.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[agement](#page-7-1) shall return kNotAvailable. c*[\(RS\\_EM\\_00053\)](#page-12-4)*

return the same value. c*[\(RS\\_EM\\_00053\)](#page-12-4)*

kNotAvailable. c*[\(RS\\_EM\\_00053\)](#page-12-4)*

performance demand, see [7.6.3.2](#page-54-0)

details on resources see [7.7.](#page-61-0)

57 of 91

<span id="page-56-0"></span>**7.6.3.5 Real-Time Resources**

To describe budget needs, we use a normalized value *#Instructions* to specifiy runtime

*#Instructions* does not reflext the actual number of code instructions, but allows the

The following parameters are relevant for describing the computing time budget needs of a Process which uses [DeterministicClient::RunWorkerPool](#page-76-5). They will be

This is the normalized runtime consumption on the target system within one cycle, assuming the "worst-case" runtime where the workers would be executed

The most workers which can be used in parallel to speed up calculation, assum-

Defines how much faster the calculations within one cycle can be finished if *Num-*

This is the normalized sequential runtime at the beginning of the cycle (which mostly cannot be parallelized), before the main usage of the worker pool starts.

This is the normalized sequential runtime at the end of the cycle (which mostly

cannot be parallelized), after the main usage of the worker pool has ended.

The Process uses the worker pool mainly in the middle of the cycle. The first 100 (normalized) instructions are mostly sequential, the next 275 instructions have a benefit when using the worker pool, and the last 125 instructions are mostly sequential again.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The average speedup, over the complete 500 instructions is 1.3.

formally specified in the next release of the Adaptive Platform specification.

ing enough physical worker cores were available on the machine.

• *Speedup* = sequental runtime / parallelized runtime

*berOfWorkers* are physically available.

• *SequentialInstructionsBegin* [#Instructions]

• *SequentialInstructionsEnd* [#Instructions]

• *NumberOfInstructions* = 500

• *NumberOfWorkers* = 2

• *Speedup* = 1.3

consumption on the target system.

sequentially.

**Examples**

**Example 7.4**

58 of 91

• *NumberOfWorkers*

description of comparative resource needs.

• *NumberOfInstructions* [#Instructions]

*#Instructions* = runtime in sec \* clock frequency / 1sec

end of cycle

thread

• *SequentialInstructionsBegin* = 100

• *SequentialInstructionsEnd* = 125

main thread

100

• *NumberOfInstructions* = 200

• *SequentialInstructionsBegin* = 200

• *SequentialInstructionsEnd* = 0

• *NumberOfInstructions* = 200

• *NumberOfWorkers* = 3

• *NumberOfWorkers* = 2

0 375 500

0 200

The Process fully utilizes the worker pool throughout the cycle.

**Figure 7.16: No benefit from worker pool**

— AUTOSAR CONFIDENTIAL —

main thread

workers main

**Figure 7.15: Worker pool used in middle of cycle**

The Process runs sequentially throughout most of the cycle and does not benefit in using the worker pool, i.e. the overhead of using the worker pool compensates the

begin of cycle

**Example 7.5**

parallelization gain.

• *Speedup* = 1

begin of cycle

**Example 7.6**

59 of 91

AUTOSAR AP Release 18-03

#Instructions

#Instructions

end of cycle

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

end of cycle

• *Speedup* = 2.9

begin of cycle

• *SequentialInstructionsBegin* = 0

• *SequentialInstructionsEnd* = 0

0 200

<span id="page-59-0"></span>**7.6.3.6 Guidelines for implementation of deterministic user process**

data will result in indeterminate results.

join of all workers is necessary.

<span id="page-59-1"></span>**7.6.3.7 Implementation of Worker Pool users**

Example of a worker-runnable:

in time.

60 of 91

no Semaphores/Mutexes, no locking/blocking).

mechanisms to avoid the risk of inducing indeterministic behavior.

**Figure 7.17: Full utilization of worker pool**

If the worker pool (see [7.6.3.2\)](#page-54-0) is used, the container elements, i.e. the jobs to be computed, need to satisfy certain implementation rules to ensure Data Determinism.

• No exchange of data between workers, i.e. no communication. Individual workers must not access data that is influenced by other workers to avoid race conditions.

Rationale: Timing between individual workers is not guaranteed. The Operating System is scheduling threads individually. Concurrent influencing of the same

• No locks and synchronization points except common joins for all workers. (e.g.

Rationale: locking/blocking makes Process runtime in-deterministic. Workers are used to increase utilisation of runtime. If synchronization is needed, an explicit

The user Process is not allowed to create threads on its own by using normal POSIX

To ensure deterministic behavior, only a "deterministic subset" of all available POSIX PSE51 APIs and ara::com mechanisms are allowed to be used in a deterministic user Process. A detailed list of such APIs and mechanisms will be provided at a later point

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

workers

AUTOSAR AP Release 18-03

#Instructions

class MyWorker1

{

public:

{

 } };

{

61 of 91

 ... };

Worker-thread object:

value\_type, MyWorker1>

: public DeterministicClient::WorkerrunableBase<myContainer::

// Get a unique and deterministic pseudo-random number}

DeterministicClient::WorkerThread& t)

uint64\_t random\_number = t.GetRandom();

// returns a deterministic pseudo-random number}

class DeterministicClient::WorkerThread

// which is unique for each worker}

uint64\_t GetRandom();

**void** worker\_runable(myContainer::value\_type& container\_element,

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Despite the correct behavior of a particular Adaptive Application in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [\[RS\\_EM\\_00002\]](#page-11-8). As Adaptive Platform also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key property to maintain.

However, Adaptive Platform cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly depends on the

In addition, it is important to consider that [Execution Management](#page-7-1) is only responsible for the correct configuration of the Machine. However, enforcing the associated restrictions is usually done by either the Operating System or another Applica-

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to Processes. The re-

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the Processes need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the preintegration stage of the Application Manifest) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific task, e.g.

However, the exact requirements may depend on the specific use case, e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-61-0"></span>**7.7 Resource Limitation**

used Operating System.

tion like the Persistency service.

<span id="page-61-1"></span>**7.7.1 Resource Configuration**

out of scope for this specification.

• Application Developer

62 of 91

• CPU time

sources considered in this specification are:

• RAM (e.g. for code, data, thread stacks, heap)

Running state and perform its basic functionality.

cycle time, will usually also be configured here.

ceeded at any time, otherwise an error can be assumed.

The following stakeholders are involved in resource management:

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the Processes to be configured. The integrator must assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-7-2) configuration, see section [7.4.](#page-28-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running Processes, assuming they are actually used by the Processes, several steps

**–** Assignment of resource criticality to Processes, depending on safety and

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of Processes with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical Processes might not. For details see section

**–** If the summarized maximum RAM needs of all Processes, which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical Processes cannot just be removed without compromising the Process. However, it must be ensured that Processes with high criticality have ready access to their maximum resources at any time, while lower criticality Processes need to share the remaining resources. For details see [7.7.3.4.](#page-65-0)

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a ResourceGroup. It may have several properties configured to enable restricting Applications running in the group. Subsequently, each Process must belong to a ResourceGroup, clarifying how the Application will be

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

might vary within a range.

to be considered here.

have to be considered:

[7.7.3.1.](#page-64-1)

<span id="page-62-0"></span>constrained at the system level.

63 of 91

functional requirements.

group of Processes.

context.

• Integrator

**[SWS\_EM\_02102] Memory control** d [Execution Management](#page-7-1) shall configure the maximum amount of RAM available globally for all Processes belonging to each ResourceGroup when defined in the configuration, before loading a Process from this

If a ResourceGroup does not have a configured RAM limit, then the Processes are

<span id="page-63-1"></span>**[SWS\_EM\_02103] CPU usage control** d [Execution Management](#page-7-1) shall configure the maximum amount of CPU time available globally for all Processes belonging to each ResourceGroup when defined in the configuration, before loading a Process

If ResourceGroup does not have a configured CPU usage limit, then the Processes

As far as technically possible, the resources which are actually used by a Process should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.7.3.1.](#page-64-1) For RAM monitoring see [7.7.3.4.](#page-65-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

• Detection of misbehavior of the monitored Process to initiate appropriate recovery actions, like Process restart or state change, to maintain the provided

• Protection of other parts of the system by isolating the erroneous Processes

• The resource limit violation or deadline miss is considered a failure and recovery actions may need to be initiated. Therefore the specific violation gets reported to the Platform Health Management, which then starts recovery actions which have been configured beforehand. This will be the standard option for deterministic

• For Processes without hard deadlines, resource violations sometimes can be mitigated without dedicated error recovery actions, e.g. by interrupting execution

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

For Processes which are attempting to exceed their configured maximum resource

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

ResourceGroup. c*[\(RS\\_EM\\_00005\)](#page-11-9)*

<span id="page-63-0"></span>**7.7.2 Resource Monitoring**

only bound by their implicit memory limit.

from this ResourceGroup. c*[\(RS\\_EM\\_00005\)](#page-11-9)*

are provided by Platform Health Management.

subsystems (see [7.6.1\)](#page-47-1).

64 of 91

and continue at a later point in time.

Resource monitoring can serve several purposes, e.g.

functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

needs (see [7.7.1\)](#page-61-1), one of the following alternatives is valid:

• If the OS provides a way to limit resource consumption of a Process or a group of Processes by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed Processes. When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in Adap-

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a Process by its threads. Generally speaking, Operating Systems use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

<span id="page-64-4"></span>**[SWS\_EM\_02104] Core affinity** d [Execution Management](#page-7-1) shall configure the Core affinity of the Process initial thread restricting it to a sub-set of cores in the system. c

Requirement [\[SWS\\_EM\\_02104\]](#page-64-4) permits the initial thread (the "main" thread of the Process) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the Operating System the sub-set could be a single core. If the Operating System does not support binding to specific cores then the only supported sub-set is

Currently available POSIX-compliant Operating Systems offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tive Platform.

<span id="page-64-1"></span>**7.7.3.1 CPU Usage**

<span id="page-64-2"></span>**7.7.3.2 Core Affinity**

the entire set of cores.

65 of 91

<span id="page-64-3"></span>**7.7.3.3 Scheduling Policy**

*[\(RS\\_EM\\_00008\)](#page-11-10)*

<span id="page-64-0"></span>**7.7.3 Application-level Resource configuration**

can be configured by [Execution Management](#page-7-1).

be configured individually, depending on the chosen OS.

maximum resource needs are guaranteed.

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the Adaptive Platform to enforce a particular scheduling strategy for an entire Process, but only

Refer to requirement [\[SWS\\_EM\\_01014\]](#page-70-2) regarding Sheduling Policy configuration by

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. While the aim is to limit CPU time for a Process, schedul-

Note that while [Execution Management](#page-7-1) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the Process itself

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as error, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

To guarantee Full Determinism for the entire system, it is important to ensure Freedom

**[SWS\_EM\_02106] ResourceGroup assignment** d [Execution Management](#page-7-1) shall configure the Process according to its ResourceGroup membership. c

To render a function, a Process requires the availability of some amount of memory for its usage (mainly code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of Processes cannot adversely affect the behavior of other Processes.

<span id="page-65-1"></span>from Interference, which the ResourceGroup contribute to ensure.

provide them to other Processes when the memory is no longer used.

for its first thread.

*[\(RS\\_EM\\_00005\)](#page-11-9)*

66 of 91

[Execution Management](#page-7-1).

ing policies apply to threads.

to properly configure secondary threads.

deterministic and best-effort subsystems.

<span id="page-65-0"></span>**7.7.3.4 Memory Budget and Monitoring**

where monitoring is a voluntary, configured property.

**7.7.3.3.1 Resource Management**

While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a range of memory that was previously unused must now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the Process under scope, to make it available to

[Execution Management](#page-7-1) should ensure that the entire memory range that deterministic Processes may be using is available at the start and for the whole duration of the

In order to provide sufficient memory at the beginning of the execution of a Process,

<span id="page-66-0"></span>**[SWS\_EM\_02107] Maximum heap** d [Execution Management](#page-7-1) shall configure the

Heap memory is used for dynamic memory allocation inside a Process e.g. through

**[SWS\_EM\_02108] Maximum system memory usage** d [Execution Manage](#page-7-1)[ment](#page-7-1) shall configure the Maximum system memory usage of the Process. c

System memory can be used to create extra resources like file handles or semaphores,

<span id="page-66-2"></span>**[SWS\_EM\_02109] Process pre-mapping** d [Execution Management](#page-7-1) shall premap a Process if required by the corresponding Application Manifest. c

Fully pre-mapping a Process ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This helps providing Time Determinism during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be corrupted and part

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

other Processes. This is detrimental to an overall system determinism.

Applications not configured to be deterministic may be mapped on-demand.

some properties may need to be defined for each Process.

Maximum heap usage for the Process. c*[\(RS\\_EM\\_00005\)](#page-11-9)*

respective Process execution.

<span id="page-66-1"></span>malloc()/free() and new/delete.

as well as creating new threads.

of the Process may not be loadable anymore.

*[\(RS\\_EM\\_00005\)](#page-11-9)*

*[\(RS\\_EM\\_00005\)](#page-11-9)*

67 of 91

The method of coping with faults within a large-scale software system is termed fault

This section provides context to the application of fault tolerance concepts with respect to Execution Management and perspective on how this contributes in overall plat-

Platform-wide Service Oriented Architecture fault tolerance aspects are outside the

Execution Management has a crucial influence on overall system behavior of the

The effect of erroneous functionality, within Execution Management can have very different severity depending on operational mode and fault type. For example, a fault identified by Execution Management may have a local effect, influencing an inde-

It is therefore necessary to not only specify correct behavior but also to introduce alter-

Such mechanisms address a broad spectrum of concerns that emerge during Ma-

The Adaptive Platform architecture is composed of two levels; Application and Platform Instance. The Application level constitutes cooperative Applications intended to saticfy overal system's needs and objectives and represents a service level in vehicle context. The Platform Instance level as a reusable asset providing basic capabilities and platform level services. Fault tolerance within Execution

The main threats which leading to incorrect behavior of software - whether Application or Platform Instance - is the presence of systematic defects or faults i.e. those incorporated during design phase and remaining dormant untill deployment. Other sources of faults include physical faults, e.g. random hardware failures, that

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

pendent process only, or may become a root cause for a Machine wide failures.

The model adopted for Execution Management is outlined in [\[8\]](#page-8-11).

scope of this document and are not further addressed.

<span id="page-67-0"></span>**7.8 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

<span id="page-67-1"></span>**7.8.1 Introduction**

tolerance.

<span id="page-67-2"></span>**7.8.2 Scope**

Adaptive Platform.

<span id="page-67-3"></span>**7.8.3 Threat Model**

68 of 91

native behavior in case of deviations.

chine and Process Life Cycle Management.

Management is therefore required to handle both levels.

might influence resource allocation and correct execution, and interraction faults which

**Figure 7.18: General Fault Tolerance scheme.**

From the perspective of Execution Management, fault activation occures when resulting Function Group State or combination of such is requested. Due to the different nature of faults, these can lead to various types of deviations from expected functional behavior and finally result in erroneous system functionality either in terms

In general, the implementation of fault tolerance mechanism is based on two consistent steps - Error Detection and subsequent Error Recovery. The major focus of Error Detection during Design Phase activities and thus the focus of Fault Tolerance in this specification is on the analysis of potential Failure Modes and the consequent error detection mechanisms that should later be incorporated into the

In contrast, Error Recovery consists of actions that should be taken in order to restore the system's state where the system can once again perform correct service delivery. Binding of Error Detection and Recovery Actions should be a subject

**Remark:**The remainder of this section is the subject for elaboration for the next release of this specification. Provision for fault-tolerance mechanisms will consider possible faults, how they can lead to errors within Execution Management and the mecha-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

can be a source for incorrect state transition requests.

of correct computational results or timing response.

nisms that must be introduced to ensure error detection.

of platform wide fault tolerance model.

implementation.

69 of 91

<span id="page-69-0"></span>**7.9 Handling of Application Manifest**

The Application Manifest is created at design time by the Application Developer.

The Application Manifest specifies the deployment related information of an [Ex](#page-83-1)[ecutable](#page-83-1) running on the Adaptive Platform. An Application Manifest is bundled with the actual executable code in order to support the integration of the exe-

For more information regarding the Application Manifest specification please

To perform its necessary actions, [Execution Management](#page-7-1) imposes a number of requirements on the content of the Application Manifest. This section serves as

The required dependency information is provided by the Application developer. It is adapted to the specific Machine environment at integration time and made available

[Execution Management](#page-7-1) parses the information and uses it to build the startup sequence to ensure that the required antecedent [Process](#page-84-1)es have reached a certain

The set of static arguments required by a [Process](#page-84-1) can either be provided by the Application developer or specified at integration time. The integrator then makes the arguments available in the Application Manifest for use by [Execution Man-](#page-7-1)

<span id="page-69-5"></span>**[SWS\_EM\_01013] Machine State and Function Group State** d [Execution Man](#page-7-1)[agement](#page-7-1) shall support the execution of specific [Process](#page-84-1)es depending on the current [Machine State](#page-7-3) and [Function Group States](#page-7-4), based on information provided in

Each [Process](#page-84-1) is assigned to one or several startup configurations ([StartupCon](#page-86-3)[fig](#page-86-3)), which each can define the startup behaviour in one or several [Machine States](#page-7-3) and/or [Function Group States](#page-7-4). For details see [\[3\]](#page-8-6). By parsing this informa-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Application State* before starting a dependent [Process](#page-84-1) [\[SWS\\_EM\\_01050\]](#page-21-2).

[agement](#page-7-1) when starting the [Process](#page-84-1) [\[SWS\\_EM\\_01012\]](#page-22-1).

<span id="page-69-4"></span>**7.9.4 Machine State and Function Group State**

the Application Manifests. c*[\(RS\\_EM\\_00101\)](#page-12-3)*

<span id="page-69-1"></span>**7.9.1 Overview**

see [\[3\]](#page-8-6).

70 of 91

cutable code onto the Machine.

a reference for those requirements.

<span id="page-69-2"></span>**7.9.2 Execution Dependency**

in the Application Manifest.

<span id="page-69-3"></span>**7.9.3 Application Arguments**

tion from the Application Manifests, [Execution Management](#page-7-1) can determine which [Process](#page-84-1)es need to be launched if a specific [Machine State](#page-7-3) or [Function](#page-7-4)

**[SWS\_EM\_01033] Application start-up configuration** d To enable a [Process](#page-84-1) to be launched in multiple [Machine States](#page-7-3) or [Function Group States](#page-7-4), [Execu](#page-7-1)[tion Management](#page-7-1) shall be able to configure the [Process](#page-84-1) start-up on every [Ma](#page-7-3)[chine State](#page-7-3) or [Function Group State](#page-7-4) change based on information provided

<span id="page-70-2"></span>**[SWS\_EM\_01014] Scheduling policy** d [Execution Management](#page-7-1) shall support the configuration of the scheduling policy when lauching a [Process](#page-84-1), based on information

For the detailed definitions of these policies, refer to [\[9\]](#page-8-12). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It must not be assumed that the scheduling behavior is compatible between different Adaptive Platform implementations, except that it is a non real-

• **[SWS\_EM\_01041] Scheduling FIFO** d [Execution Management](#page-7-1) shall be able to configure FIFO scheduling using policy SCHED\_FIFO. c*[\(RS\\_EM\\_00002\)](#page-11-8)*

<span id="page-70-7"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin** d [Execution Management](#page-7-1) shall be able to configure round-robin scheduling using policy SCHED\_RR. c

<span id="page-70-8"></span>• **[SWS\_EM\_01043] Scheduling Other** d [Execution Management](#page-7-1) shall be able to configure non real-time scheduling using policy SCHED\_OTHER. c

<span id="page-70-3"></span>**[SWS\_EM\_01015] Scheduling priority** d [Execution Management](#page-7-1) shall support the configuration of a scheduling priority when lauching a [Process](#page-84-1), based on information

The available priority range and actual meaning of the scheduling priority depends on

<span id="page-70-5"></span>**[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR** d For SCHED\_FIFO ([\[SWS\\_EM\\_01041\]](#page-70-6)) and SCHED\_RR ([\[SWS\\_EM\\_01042\]](#page-70-7)), an integer between 1 (lowest priority) and 32 (highest priority) shall be used. c*[\(RS\\_EM\\_00002\)](#page-11-8)*

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-70-9"></span>[Group State](#page-7-4) is entered, and which startup parameters are valid.

in the Application Manifest. c*[\(RS\\_EM\\_00009,](#page-11-3) [RS\\_EM\\_00101\)](#page-12-3)*

provided by the Application Manifest. c*[\(RS\\_EM\\_00002\)](#page-11-8)*

provided by the Application Manifest. c*[\(RS\\_EM\\_00002\)](#page-11-8)*

<span id="page-70-6"></span>time scheduling policy in a given implementation.

<span id="page-70-0"></span>**7.9.5 Scheduling Policy**

*[\(RS\\_EM\\_00002\)](#page-11-8)*

*[\(RS\\_EM\\_00002\)](#page-11-8)*

<span id="page-70-1"></span>**7.9.6 Scheduling Priority**

<span id="page-70-4"></span>the selected scheduling policy.

71 of 91

**[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER** d For the non realtime policy SCHED\_OTHER ([\[SWS\\_EM\\_01043\]](#page-70-8)) the scheduling priority shall always be

The Application binary name (the name of the [Executable](#page-83-1)) is included within the Application Manifest [TPS\_MANI\_01011]. Execution management can use

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the name to locate the Executable prior to starting the Process.

zero. c*[\(RS\\_EM\\_00002\)](#page-11-8)*

72 of 91

<span id="page-71-0"></span>**7.9.7 Application Binary Name**

<span id="page-72-0"></span>**8 API specification**

<span id="page-72-10"></span>*Name:* ApplicationState

}; **Header file:** application\_client.h

<span id="page-72-3"></span>**8.1.2 ApplicationReturnType**

}; **Header file:** application\_client.h

<span id="page-72-4"></span>**8.1.3 ActivationReturnType**

73 of 91

<span id="page-72-13"></span>*Name:* ActivationReturnType

*Type:* Scoped Enumeration of uint8\_t

<span id="page-72-11"></span>*Name:* ApplicationReturnType

*Type:* Scoped Enumeration of uint8\_t

kRunning = 0, kTerminating = 1

ation [ApplicationState](#page-72-9).c*[\(RS\\_EM\\_00103\)](#page-12-1)*

*Type:* Scoped Enumeration of uint8\_t

kSuccess = 0, kGeneralError = 1

*Range:* kRunning 0 --

*Range:* kSuccess 0 --

*Syntax:* enum class ApplicationReturnType : uint8\_t {

*Description:* Defines the error codes for ApplicationClient operations.

*Range:* kRegisterServices 0 --

enumeration [ApplicationReturnType](#page-72-12).c*[\(RS\\_EM\\_00101\)](#page-12-3)*

*Syntax:* enum class ApplicationState : uint8\_t {

*Description:* Defines the states of an Application (see [7.4.2\)](#page-28-2).

<span id="page-72-9"></span><span id="page-72-8"></span><span id="page-72-7"></span>kTerminating 1 --

<span id="page-72-12"></span>**Table 8.1: ApplicationState**

<span id="page-72-6"></span>**[SWS\_EM\_02000] ApplicationState Enumeration** d[Table](#page-72-10) [8.1](#page-72-10) describes the enumer-

<span id="page-72-16"></span><span id="page-72-15"></span>kGeneralError 1 --

**Table 8.2: ApplicationReturnType**

<span id="page-72-5"></span>**[SWS\_EM\_02070] ApplicationReturnType Enumeration** d[Table](#page-72-11) [8.2](#page-72-11) describes the

kServiceDiscovery 1 - kInit 2 --

— AUTOSAR CONFIDENTIAL —

<span id="page-72-14"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-72-1"></span>**8.1 Type definitions**

<span id="page-72-2"></span>**8.1.1 ApplicationState**

kRun 3 - kTerminate 4 --

<span id="page-73-7"></span>**Table 8.3: ActivationReturnType**

<span id="page-73-3"></span>**[SWS\_EM\_02201] ActivationReturnType Enumeration** d[Table](#page-72-13) [8.3](#page-72-13) describes the

kNotAvailable 1 --

**Table 8.4: ActivationTimeStampReturnType**

<span id="page-73-4"></span>**[SWS\_EM\_02202] ActivationTimeStampReturnType Enumeration** d[Table](#page-73-6) [8.4](#page-73-6) describes the enumeration [ActivationTimeStampReturnType](#page-73-7).c*[\(RS\\_EM\\_00053\)](#page-12-4)*

The Application State API provides the functionality for an Application to report its

**[SWS\_EM\_02001]** d The ApplicationClient class shall be declared in the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Syntax:* enum class ActivationReturnType : uint8\_t {

*Description:* Defines the return codes for WaitForNextActivation operations.

*Range:* kSuccess 0 --

*Description:* Defines the return codes for "get activation timestamp" operations.

*Syntax:* enum class ActivationTimeStampReturnType : uint8\_t {

enumeration [ActivationReturnType](#page-72-14).c*[\(RS\\_EM\\_00052\)](#page-11-7)*

kRegisterServices = 0, kServiceDiscovery = 1,

kInit = 2, kRun = 3, kTerminate = 4

<span id="page-73-0"></span>**8.1.4 ActivationTimeStampReturnType**

kSuccess = 0, kNotAvailable = 1

}; **Header file:** deterministic\_client.h

<span id="page-73-1"></span>**8.2 Class definitions**

74 of 91

<span id="page-73-2"></span>**8.2.1 ApplicationClient class**

<span id="page-73-5"></span>state to the [Execution Management](#page-7-1).

application\_client.h header file. c*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-73-6"></span>*Name:* ActivationTimeStampReturnType *Type:* Scoped Enumeration of uint8\_t

}; **Header file:** deterministic\_client.h

<span id="page-74-6"></span>In case the underlying IPC mechanism fails.

[agements](#page-7-1) communication channel (e.g. POSIX FIFO) for reporting the application state. Each Application shall create an instance of this

*Description:* Constructor for [ApplicationClient](#page-74-6) which opens the [Execution Man-](#page-7-1)

<span id="page-74-9"></span>**Table 8.5: ApplicationClient::ApplicationClient**

<span id="page-74-4"></span>**[SWS\_EM\_02030] ApplicationClient::ApplicationClient API** d[Table](#page-74-7) [8.5](#page-74-7) describes

**Table 8.6: ApplicationClient::~ApplicationClient**

<span id="page-74-3"></span>**[SWS\_EM\_02002] ApplicationClient::~ApplicationClient API** d[Table](#page-74-8) [8.6](#page-74-8) describes the interface [ApplicationClient::~ApplicationClient](#page-74-9).c*[\(RS\\_EM\\_00103\)](#page-12-1)*

— AUTOSAR CONFIDENTIAL —

<span id="page-74-5"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the interface [ApplicationClient::ApplicationClient](#page-74-6).c*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-74-0"></span>**8.2.1.1 ApplicationClient::ApplicationClient**

*Syntax:* ApplicationClient();

**Exceptions:** Implementation specific

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

<span id="page-74-7"></span>*Service name:* ApplicationClient::ApplicationClient

class to report its state.

<span id="page-74-1"></span>**8.2.1.2 ApplicationClient::~ApplicationClient**

*Syntax:* ~ApplicationClient();

*Description:* Destructor for ApplicationClient.

<span id="page-74-2"></span>**8.2.1.3 ApplicationClient::ReportApplicationState**

);

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

75 of 91

<span id="page-74-10"></span>*Service name:* ApplicationClient::ReportApplicationState

*Syntax:* ApplicationReturnType ReportApplicationState(

**Parameters (in):** state Value of the Applications state

ApplicationState state

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

<span id="page-74-8"></span>*Service name:* ApplicationClient::~ApplicationClient

**Return value:** [kSuccess](#page-72-15) Retrieval operation succeeded. [kGeneralError](#page-72-16) GeneralError

[agement](#page-7-1).

for cyclic deterministic execution has to instantiate this class.

<span id="page-75-1"></span>**8.2.2.1 DeterministicClient::DeterministicClient**

*Syntax:* DeterministicClient();

**Exceptions:** Implementation specific

*[\(RS\\_EM\\_00052,](#page-11-7) [RS\\_EM\\_00053\)](#page-12-4)*

<span id="page-75-8"></span>76 of 91

<span id="page-75-7"></span>*Service name:* DeterministicClient::DeterministicClient

and time stamps.

<span id="page-75-2"></span>**8.2.2.2 DeterministicClient::~DeterministicClient**

*Description:* Interface for an Application to report the state to [Execution Man-](#page-7-1)

**Table 8.7: ApplicationClient::ReportApplicationState**

<span id="page-75-5"></span>**[SWS\_EM\_02003] ApplicationClient::ReportApplicationState API** d[Table](#page-74-10) [8.7](#page-74-10) describes the interface [ApplicationClient::ReportApplicationState](#page-74-5).c

The DeterministicClient class provides the functionality for an Application to run a cyclic deterministic execution, see [7.6.3.](#page-52-0) Each [Process](#page-84-1) which needs support

<span id="page-75-3"></span>**[SWS\_EM\_02210]** d The DeterministicClient class shall be declared in the

*Description:* Constructor for [DeterministicClient](#page-75-6) which opens the [Execution Man-](#page-7-1)

**Table 8.8: DeterministicClient::DeterministicClient**

<span id="page-75-4"></span>**[SWS\_EM\_02211] DeterministicClient::DeterministicClient API** d[Table](#page-75-7) [8.8](#page-75-7) describes the interface [DeterministicClient::DeterministicClient](#page-75-6).c

— AUTOSAR CONFIDENTIAL —

<span id="page-75-6"></span>In case the underlying IPC mechanism fails.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[agements](#page-7-1) communication channel (e.g. POSIX FIFO) to access a wait point for cyclic execution, a worker pool, deterministic random numbers

deterministic\_client.h header file. c*[\(RS\\_EM\\_00052,](#page-11-7) [RS\\_EM\\_00053\)](#page-12-4)*

**Exceptions:** None

<span id="page-75-0"></span>**8.2.2 DeterministicClient class**

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

*[\(RS\\_EM\\_00103\)](#page-12-1)*

<span id="page-76-4"></span>(this must be the only occasion for performing ser-

covery (this must be the only occasion for per-

<span id="page-76-5"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Service name:* DeterministicClient::~DeterministicClient

*Syntax:* ~DeterministicClient();

*Description:* Destructor for DeterministicClient.

<span id="page-76-0"></span>**8.2.2.3 DeterministicClient::WaitForNextActivation**

<span id="page-76-7"></span>*Service name:* DeterministicClient::WaitForNextActivation

*Syntax:* ActivationReturnType WaitForNextActivation ();

<span id="page-76-6"></span>**Table 8.9: DeterministicClient::~DeterministicClient**

<span id="page-76-2"></span>**[SWS\_EM\_02215] DeterministicClient::~DeterministicClient API** d[Table](#page-75-8) [8.9](#page-75-8) describes the interface [DeterministicClient::~DeterministicClient](#page-76-6).c

**Return value:** kRegisterServices application shall register communication services

kTerminate application shall terminate

**Table 8.10: DeterministicClient::WaitForNextActivation**

<span id="page-76-3"></span>**[SWS\_EM\_02216] DeterministicClient::WaitForNextActivation API** d[Table](#page-76-7) [8.10](#page-76-7) describes the interface [DeterministicClient::WaitForNextActivation](#page-76-4).c

— AUTOSAR CONFIDENTIAL —

*Description:* Blocks and returns with a process control value when the next activation

is triggered by the Runtime.

<span id="page-76-1"></span>**8.2.2.4 DeterministicClient::RunWorkerPool**

<span id="page-76-8"></span>*Service name:* DeterministicClient::RunWorkerPool

vice registering). kServiceDiscovery application shall do communication service dis-

tures (once).

kRun application shall perform its normal operation.

forming service discovery). kInit application shall initialize its internal data struc-

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

*[\(RS\\_EM\\_00052,](#page-11-7) [RS\\_EM\\_00053\)](#page-12-4)*

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

*[\(RS\\_EM\\_00052\)](#page-11-7)*

77 of 91

Runnable (...), which will be called on every con-

*Syntax:* void RunWorkerPool (

);

<span id="page-77-0"></span>**8.2.2.5 DeterministicClient::GetRandom**

<span id="page-77-4"></span>*Service name:* DeterministicClient::GetRandom *Syntax:* uint64\_t GetRandom ();

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None **Return value:** void **Exceptions:** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

78 of 91

Worker &runnableObj, Container &container

iteration scheme is used.

**Parameters (in):** runnableObj Object that provides a method called worker-

*Description:* Uses a worker pool to call a method Worker::workerRunnable (...) for

**Table 8.11: DeterministicClient::RunWorkerPool**

<span id="page-77-1"></span>**[SWS\_EM\_02220] DeterministicClient::RunWorkerPool API** d[Table](#page-76-8) [8.11](#page-76-8) describes

**Return value:** uint64\_t 64 bit uniform distributed pseudo random number

*Description:* This returns "Deterministic" random numbers. 'Deterministic" means,

used within redundantly executed Processes.

**Table 8.12: DeterministicClient::GetRandom**

<span id="page-77-2"></span>**[SWS\_EM\_02225] DeterministicClient::GetRandom API** d[Table](#page-77-4) [8.12](#page-77-4) describes the

— AUTOSAR CONFIDENTIAL —

interface [DeterministicClient::GetRandom](#page-77-3).c*[\(RS\\_EM\\_00053\)](#page-12-4)*

<span id="page-77-3"></span>that the returned random numbers are identical within redundant [Deter](#page-76-4)[ministicClient::WaitForNextActivation](#page-76-4)() cycles, which are

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the interface [DeterministicClient::RunWorkerPool](#page-76-5).c*[\(RS\\_EM\\_00053\)](#page-12-4)*

tainer element

terface with - begin() - end() - operator\*() - operator++

container C++ container which supports a standard iterator in-

every element of the container. The sequential iteration is guaranteed by using the container++ operator. The API guarantees that no other

<span id="page-78-0"></span>**8.2.2.6 DeterministicClient::GetActivationTime**

time\_point

Processes.

<span id="page-78-1"></span>**8.2.2.7 DeterministicClient::GetNextActivationTime**

(TimeStamp);

time\_point

cesses.

<span id="page-78-6"></span>*Service name:* DeterministicClient::GetNextActivationTime

<Synchronized Time Base, Duration>&

**Return value:** kSuccess Operation successful

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** std::chrono::

**Exceptions:** None

*[\(RS\\_EM\\_00053\)](#page-12-4)*

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** std::chrono::

**Exceptions:** None

79 of 91

<span id="page-78-5"></span>*Service name:* DeterministicClient::GetActivationTime

(TimeStamp);

<Synchronized Time Base, Duration>&

**Return value:** kSuccess Operation successful

*Syntax:* ActivationTimeStampReturnType GetActivationTime

<span id="page-78-3"></span>current activation time

turn value kRun

*Description:* This provides the timestamp that represents the point in

**Table 8.13: DeterministicClient::GetActivationTime**

<span id="page-78-2"></span>**[SWS\_EM\_02230] DeterministicClient::GetActivationTime API** d[Table](#page-78-5) [8.13](#page-78-5) describes the interface [DeterministicClient::GetActivationTime](#page-78-3).c

*Syntax:* ActivationTimeStampReturnType GetNextActivationTime

kNotAvailable Next activation time unknown

*Description:* This provides the timestamp that represents the point in time

**Table 8.14: DeterministicClient::GetNextActivationTime**

— AUTOSAR CONFIDENTIAL —

<span id="page-78-4"></span>next activation time

when the next activation will be triggered by [Deterministic-](#page-76-4)[Client::WaitForNextActivation](#page-76-4)() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be provided within redundantly executed Pro-

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kNotAvailable No previous call of WaitForNextActivation with re-

time when the activation was triggered by [Deterministic-](#page-76-4)[Client::WaitForNextActivation](#page-76-4)() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be provided within redundantly executed

<span id="page-79-0"></span>**[SWS\_EM\_02235] DeterministicClient::GetNextActivationTime API** d[Table](#page-78-6) [8.14](#page-78-6) describes the interface [DeterministicClient::GetNextActivationTime](#page-78-4).c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[\(RS\\_EM\\_00053\)](#page-12-4)*

80 of 91

This chapter lists all provided and required service interfaces of the Execution Man-

*Description* This data structure contains the [Function Group State](#page-7-4) or [Machine](#page-7-3)

*Description* Requests a new [Function Group State](#page-7-4) or [Machine State](#page-7-3).

— AUTOSAR CONFIDENTIAL —

*Name Type Description* functionGroup std::string Name of the

state std::string String containing the

<span id="page-80-0"></span>**9 Service Interfaces**

<span id="page-80-1"></span>**9.1 Service Type definitions**

*Name* StateStatusType

<span id="page-80-3"></span>**9.2 State Management Interface**

*Name* RequestState

*Parameters* functionGroup

[State](#page-7-3) information.

<span id="page-80-2"></span>**9.1.1 StateStatusType**

*Kind* Struct

agement.

*Members*

<span id="page-80-4"></span>**9.2.1 Methods**

81 of 91

AUTOSAR AP Release 18-03

Function Group or

"MachineState" in case of a [Machine](#page-7-3)

current [Function](#page-7-4) [Group State](#page-7-4) of the given Function Group or the current [Machine State](#page-7-3).

the string

[State](#page-7-3).

*Description* Requested Function

[State](#page-7-3).

*Type* const std::string&

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Direction* IN

Group or the string "MachineState" to request a [Machine](#page-7-3)

*Description* New requested state of

*Description* Name of the Function

*Type* const std::string&

*Description* String containing the

[State](#page-7-3).

*Type* const std::string&

*Direction* IN

*Direction* IN

*Type* std::string

*Direction* OUT

changes. This event is triggered whenever a [Function Group](#page-7-4)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Description* Retrieves the current state of a Function Group or [Machine State](#page-7-3).

This service interface provides a notification event triggered by a state change.

*Description* Notification about [Function Group State](#page-7-4) or [Machine State](#page-7-3)

— AUTOSAR CONFIDENTIAL —

[State](#page-7-4) or [Machine State](#page-7-3) change happens.

state

*Name* GetState

<span id="page-81-0"></span>**9.2.2 Events**

82 of 91

*Parameters* functionGroup

state

*Name* StateChangeEvent

*Type* StateStatusType

AUTOSAR AP Release 18-03

the Function Group or [Machine State](#page-7-3).

Group or the string "MachineState" to retrieve the current [Machine State](#page-7-3).

current [Function](#page-7-4) [Group State](#page-7-4) of the given Function Group or the current [Machine](#page-7-3)

<span id="page-82-0"></span>**A Not applicable requirements**

*[RS\\_EM\\_00051,](#page-11-12) [RS\\_EM\\_00110\)](#page-12-0)*

<span id="page-82-1"></span>**B Mentioned Class Tables**

*Enumeration* **CommandLineOptionKindEnum**

<span id="page-82-6"></span>command line.

Example:

Example:

-v 1.0 -h

--help

--version=1.0

*Literal Description*

<span id="page-82-5"></span>command LineLong Form

<span id="page-82-4"></span>command LineShort Form

<span id="page-82-3"></span>command LineSimple Form

83 of 91

**Tags:** atp.Status=draft

Long form of command line option.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

value is passed to the program.

**Tags:** atp.EnumerationValue=2

Short form of command line option.

<span id="page-82-2"></span>**[SWS\_EM\_NA]** d These requirements are not applicable as they are not within the scope of this release. c*[\(RS\\_EM\\_00003,](#page-11-1) [RS\\_EM\\_00004,](#page-11-2) [RS\\_EM\\_00050,](#page-11-11)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This enum defines the different styles how the command line option appear in the

In this case the command line option does not have any formal structure. Just the

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Table B.1: CommandLineOptionKindEnum**

— AUTOSAR CONFIDENTIAL —

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

0..1 attr This attribute describes the buildType of a module and/or platform implementation.

0..1 aggr This represents the root SwCompositionPrototype

contrast to a direct reference of a

0..1 ref Reference to a set of serialization properties that are defined for ServiceInterfaces of the

resolution (TimeValue of one tick) that is required

of the Executable. This aggregation is required (in

generating the source code representation of this

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

SwComponentType) in order to support the definition of instanceRefs in Executable context.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

TimeValue 0..1 attr This attribute describes the minimum timer

by the Executable.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Executable.

<span id="page-83-0"></span>**Table B.2: Executable**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

**Tags:** atp.ManifestKind=ApplicationManifest,MachineManifest *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Table B.3: ModeDeclaration**

— AUTOSAR CONFIDENTIAL —

ModeDeclaration.

**Tags:** atp.Status=draft; atp.recommendedPackage=Executables *Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *Multilanguage*

*Note* This meta-class represents an executable program.

*Attribute Type Mul. Kind Note*

RootSwCompo nentPrototype

Transformation PropsToServic eInterfaceElem entMappingSet

*Class* **ModeDeclaration**

in the meta-model.

*Attribute Type Mul. Kind Note*

<span id="page-83-1"></span>*Referrable*, *PackageableElement*, *[Referrable](#page-85-2)*

version String 0..1 attr Version of the executable.

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*MultilanguageReferrable*, *[Referrable](#page-85-2)*

*Class* **Executable**

buildType BuildTypeEnu m

minimumTi merGranula

rootSwCom ponentProto

transformati onPropsMa ppingSet

rity

type

84 of 91

<span id="page-84-0"></span>\* aggr This attribute defines that all processes that are

launched and shall reach a certain

\* iref This represent the applicable functionGroupMode.

\* iref This represent the applicable machineMode.

1 ref Reference to an applicable resource group.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[StartupConfig](#page-86-3) 1 ref Reference to a reusable startup configuration with startup parameters.

<span id="page-84-1"></span>**Table B.4: ModeDependentStartupConfig**

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *Multilanguage*

design ProcessDesign 0..1 ref This reference represents the identification of the

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

for the process.

**Tags:** atp.Status=draft

owns the reference.

**Tags:** atp.Status=draft

0..1 aggr Set of ApplicationStates (Modes) that are defined

design-time representation for the Process that

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

*Referrable*, *PackageableElement*, *[Referrable](#page-85-2)*

referenced via the ExecutionDependency shall be

ApplicationState before the referencing process is

*Class* **ModeDependentStartupConfig**

*Base ARObject*

executionD ependency

<span id="page-84-3"></span>functionGro upMode

<span id="page-84-2"></span>machineMo

resourceGr

<span id="page-84-4"></span>startupConfi

application ModeMachi

ne

85 of 91

de

oup

g

collection of machine states.

*Attribute Type Mul. Kind Note*

ExecutionDepe

[ModeDeclarati](#page-83-0)

[ModeDeclarati](#page-83-0)

ResourceGrou

Package=Processes

*Attribute Type Mul. Kind Note*

ModeDeclarati onGroupProtot

ype

ndency

[on](#page-83-0)

[on](#page-83-0)

p

*Class* **Process**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

*Note* This meta-class defines the startup configuration for the process depending on a

started.

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft

executable [Executable](#page-83-1) 0..1 ref Reference to executable that is executed in the

logTraceDef aultLogLeve

logTraceFil ePath

logTraceLo gMode

logTracePro cessDesc

logTracePro cessId

<span id="page-85-0"></span>modeDepen dentStartup Config

LogTraceDefa ultLogLevelEn

LogTraceLogM odeEnum

[ModeDepende](#page-84-0) [ntStartupConfi](#page-84-0)

[g](#page-84-0)

*Base ARObject*

shortName Fragment

86 of 91

*Class Referrable* **(abstract)**

namespace borders).

*Attribute Type Mul. Kind Note*

ShortNameFra

gment

um

l

process.

UriString 0..1 attr This attribute defines the destination file to which

String 0..1 attr This attribute identifies the process in the log and

\* aggr Applicable startup configurations.

**Tags:** atp.Status=draft

String 0..1 attr This attribute can be used to describe the

<span id="page-85-2"></span>**Table B.5: Process**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClient

<span id="page-85-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table B.6: Referrable**

— AUTOSAR CONFIDENTIAL —

DebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, EventHandler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *Multilanguage*

ServerEntry, BswVariableAccess, CouplingPortTrafficClassAssignment, Diagnostic

*Referrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

0..1 attr This attribute allows to set the initial log reporting

the logging information is passed.

messages provided by the process.

0..1 attr This attribute defines the destination of log

message in more detail.

trace message (ApplicationId).

level for a logTraceProcessId (ApplicationId).

logTraceProcessId that is used in the log and trace

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

0..1 attr This attribute represents the ability to define the

1 attr This attribute specifies the style how the command line options appear in the command line.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

application.

Integer 0..1 attr This is the scheduling priority requested by the application itself.

**Tags:** atp.Status=draft

scheduling policy for the initial thread of the

*Class* **StartupConfig**

*Class* **StartupOption**

*Base ARObject*

<span id="page-86-1"></span>**C.1 Overview**

87 of 91

<span id="page-86-5"></span>optionKind [CommandLine](#page-82-6)

[m](#page-82-6)

<span id="page-86-6"></span>optionArgu ment

schedulingP

schedulingP riority

<span id="page-86-7"></span>startupOptio

olicy

n

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-85-2)*

*Attribute Type Mul. Kind Note*

SchedulingPoli cyKindEnum

optional argument.

[OptionKindEnu](#page-82-6)

*Attribute Type Mul. Kind Note*

might depend e.g. on the used Operating System.

*Note* This meta-class represents a reusable startup configuration for processes..

<span id="page-86-3"></span>**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft

[StartupOption](#page-86-2) \* aggr Applicable startup options

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

<span id="page-86-4"></span>optionName String 0..1 attr This attribute defines option name.

<span id="page-86-2"></span>**Table B.7: StartupConfig**

*Note* This meta-class represents a single startup option consisting of option name and an

String 0..1 attr This attribute defines option value.

**Table B.8: StartupOption**

<span id="page-86-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-72-0) and [9\)](#page-80-0) can also be used for interaction between Functional Clusters.

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

**Figure C.1: Interfaces between Functional Clusters**

— AUTOSAR CONFIDENTIAL —

Name Description Requirements

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-87-0"></span>**C.2 Interface Tables**

<span id="page-87-1"></span>**C.2.1 State Transition Request**

*Name proposal* \*SetState\*

88 of 91

*Intended users* State Management

provider. Additional interfaces, parameters and return values can be added.

The state change request shall lead to one or several state transitions and hereof state changes to the requested Machine State and/or Function Group States

fined in Machine Manifest) or "MachineState" to request a Machine

Group or Machine State. States are defined in the Machine Mani-

1..\* pairs of <Function Group><State> can be requested

State change requests, that are received before all previously requested Machine State and/or Function Group State transitions

general error [\[SWS\\_EM\\_02056\]](#page-40-3)

Name Description Requirements

The state change request shall immediately lead to one or several state transitions and hereof state changes to the requested Machine State and/or Function Group States

fined in Machine Manifest) or "MachineState" to request a Machine

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Timeout detected at state transition [\[SWS\\_EM\\_02058\]](#page-40-5)

**Functionality** Requests a change of

**Parameters (inout)** None **Parameters (out)** None

Function Group States and/or Machine States

Execution Management is busy and cannot accept request

State change request could not be finished in

Function Group States and/or Machine States and stops any currently "ongoing" state

**Parameters (in)** Function Group Identifier of Function Group (as de-

time

<span id="page-88-0"></span>**C.2.2 State Override Request**

*Name proposal* \*OverrideState\* **Functionality** Requests a change of

89 of 91

*Intended users* Platform Health Man-

agement

changes

**Parameters (in)** Function Group Identifier of Function Group (as de-

State.

fest.

State Requested state of the Function

atomically.

**Return value** Operation succeeded [\[SWS\\_EM\\_02057\]](#page-40-4)

**Table C.1: State Transition Request**

State.

— AUTOSAR CONFIDENTIAL —

are completed

AUTOSAR AP Release 18-03

[\[SWS\\_EM\\_01026\]](#page-40-1) [\[SWS\\_EM\\_01060\]](#page-41-0) [\[SWS\\_EM\\_01065\]](#page-42-0) [\[SWS\\_EM\\_01066\]](#page-42-1) [\[SWS\\_EM\\_01067\]](#page-43-2) [\[SWS\\_EM\\_01068\]](#page-43-3)

[\[SWS\\_EM\\_01107\]](#page-35-0)

[\[SWS\\_EM\\_01032\]](#page-29-1) [\[SWS\\_EM\\_01108\]](#page-35-1)

[\[SWS\\_EM\\_01034\]](#page-40-2)

[\[SWS\\_EM\\_01018\]](#page-46-3) [\[SWS\\_EM\\_01061\]](#page-46-4)

[\[SWS\\_EM\\_01107\]](#page-35-0)

Timeout detected at state transition [\[SWS\\_EM\\_02058\]](#page-40-5)

State Requested state of the Function

atomically.

**Return value** Operation succeeded [\[SWS\\_EM\\_02057\]](#page-40-4)

**Table C.2: State Override Request**

State change request could not be finished in

Platform Health Man-

Execution Management is busy and cannot provide requested information

**Parameters (in)** Function Group Identifier of Function Group (as de-

**Parameters (out)** State Current Function Group State of

agement

current state

time

<span id="page-89-0"></span>**C.2.3 Provide State Information**

*Intended users* State Management

**Functionality** Get information about

*Name proposal* \*GetState\*

**Parameters (inout)** None

<span id="page-89-1"></span>**C.2.4 Process Restart Request**

90 of 91

fest.

**Parameters (inout)** None **Parameters (out)** None Group or Machine State. States are defined in the Machine Mani-

1..\* pairs of <Function Group><State> can be requested

general error [\[SWS\\_EM\\_02056\]](#page-40-3)

Name Description Requirements

tion Group State.

was not successful.

State.

**Return value** Operation succeeded [\[SWS\\_EM\\_02050\]](#page-44-2)

general error A state transition of the requested

failed

**Table C.3: Provide State Information**

— AUTOSAR CONFIDENTIAL —

The Execution Management provides an interface to retrieve the current Machine State or a Func-

fined in Machine Manifest) or "MachineState" to request a Machine

the given Function Group or the current Machine State of the given Function Group name "MachineState". Empty if retrieval operation

Execution Management performs a State transition of the requested Function Group or Machine State

Function Group or Machine State

Name Description Requirements

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR AP Release 18-03

[\[SWS\\_EM\\_01032\]](#page-29-1) [\[SWS\\_EM\\_01108\]](#page-35-1)

[\[SWS\\_EM\\_01028\]](#page-43-1)

[\[SWS\\_EM\\_01107\]](#page-35-0)

[\[SWS\\_EM\\_01032\]](#page-29-1) [\[SWS\\_EM\\_01108\]](#page-35-1)

[\[SWS\\_EM\\_02044\]](#page-44-0)

[\[SWS\\_EM\\_02049\]](#page-44-1)

Restart a specific process on the request from the Platform Health

general error process could not be restarted [\[SWS\\_EM\\_01063\]](#page-46-6)

Management.

be restarted.

**Return value** Operation succeeded [\[SWS\\_EM\\_01064\]](#page-46-7)

**Table C.4: Process Restart Request**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Parameters (in)** process identifier Unique identifier of the process to

*Intended users* Platform Health Man-

*Name proposal* \*RestartProcess\* **Functionality** Request to restart a

**Parameters (inout)** None **Parameters (out)** None

91 of 91

agement

process

AUTOSAR AP Release 18-03

[\[SWS\\_EM\\_01016\]](#page-46-2) [\[SWS\\_EM\\_01062\]](#page-46-5)

[\[SWS\\_EM\\_01016\]](#page-46-2)