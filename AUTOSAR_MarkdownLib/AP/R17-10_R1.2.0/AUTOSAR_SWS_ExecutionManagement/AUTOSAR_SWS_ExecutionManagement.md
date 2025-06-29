• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Resource limitation and deterministic

Management

execution

• Initial release

**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 721

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 75

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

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

2 of 75

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements tracing](#page-10-0) 11

[7 Functional specification](#page-12-0) 13

[7.1 Technical Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Application](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Adaptive Application](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Executable](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Process](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.5 Application Manifest](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.6 Machine Manifest](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.7 Manifest format](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Execution Management Responsibilities](#page-16-0) . . . . . . . . . . . . . . . . . 17 [7.3 Platform Lifecycle Management](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Application Lifecycle Management](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [7.4.1 Process States](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4.2 Startup and shutdown](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.3 Startup sequence](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.3.1 Application dependency](#page-20-0) . . . . . . . . . . . . . . . . 21

[7.5 State Management](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.1 Overview](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.2 Application State](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.3 Machine State](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.3.1 Startup](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.3.2 Shutdown](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.3.3 Restart](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.4 Function Group State](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[4.1 Known limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Other dependencies](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related standards and norms](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 What is Execution Management?](#page-5-1) . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-5-2) . . . . . . . . . . . . 6

**Table of Contents**

3 of 75

[7.5.5 State Management Architecture](#page-30-0) . . . . . . . . . . . . . . . . 31 [7.5.5.1 State Manager](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31 [7.5.5.2 State Interaction](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.5.6 State Change](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.6 Application Recovery Actions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.6.1 Overview](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.6.2 Recovery Actions Interfaces](#page-38-2) . . . . . . . . . . . . . . . . . . 39 [7.6.3 Integrated in the Execution Management](#page-39-0) . . . . . . . . . . . 40 [7.7 Resources and Deterministic Execution](#page-39-1) . . . . . . . . . . . . . . . . . 40 [7.7.1 Introduction](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.7.1.1 Resource Configuration](#page-40-1) . . . . . . . . . . . . . . . . 41 [7.7.1.2 Resource Monitoring](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [7.7.1.3 Deterministic Execution](#page-42-0) . . . . . . . . . . . . . . . . 43 [7.7.2 Resource configuration and monitoring](#page-45-0) . . . . . . . . . . . . 46 [7.7.2.1 CPU usage](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46 [7.7.2.2 Memory Budget and Monitoring](#page-46-0) . . . . . . . . . . . . 47

[7.8 Deterministic Redundant Execution](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [7.8.1 Redundant Execution Overview](#page-48-1) . . . . . . . . . . . . . . . . 49 [7.8.2 Redundant Execution Example](#page-50-0) . . . . . . . . . . . . . . . . . 51 [7.8.3 Redundant Execution Details](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [7.9 Handling of Application Manifest](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [7.9.1 Overview](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.9.2 Application Dependency](#page-55-2) . . . . . . . . . . . . . . . . . . . . 56 [7.9.3 Application Arguments](#page-55-3) . . . . . . . . . . . . . . . . . . . . . 56 [7.9.4 Machine State and Function Group State](#page-56-0) . . . . . . . . . . . 57 [7.9.5 Scheduling Policy](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.9.6 Scheduling Priority](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.9.7 Application Binary Name](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58

[8 API specification](#page-58-0) 59

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4 of 75

[8.1 Type definitions](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.1 ApplicationState](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.2 ApplicationReturnType](#page-58-3) . . . . . . . . . . . . . . . . . . . . . 59 [8.1.3 StateReturnType](#page-58-4) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.4 RecoveryActionReturnType](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.1.5 ResetCause](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2 Class definitions](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.1 ApplicationClient class](#page-60-1) . . . . . . . . . . . . . . . . . . . . . 61 [8.2.1.1 ApplicationClient::ApplicationClient](#page-60-2) . . . . . . . . . . 61 [8.2.1.2 ApplicationClient::~ApplicationClient](#page-61-0) . . . . . . . . . 62 [8.2.1.3 ApplicationClient::ReportApplicationState](#page-61-1) . . . . . . 62 [8.2.1.4 ApplicationClient::SetLastResetCause](#page-61-2) . . . . . . . . 62 [8.2.1.5 ApplicationClient::GetLastResetCause](#page-62-0) . . . . . . . . 63 [8.2.2 StateClient class](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.2.2.1 StateClient::StateClient](#page-63-0) . . . . . . . . . . . . . . . . 64 [8.2.2.2 StateClient::~StateClient](#page-63-1) . . . . . . . . . . . . . . . . 64

[8.2.2.3 StateClient::GetState](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.2.2.4 StateClient::SetState](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.2.3 RecoveryActionClient class](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [8.2.3.1 RecoveryActionClient::RecoveryActionClient](#page-67-1) . . . . 68 [8.2.3.2 RecoveryActionClient::~RecoveryActionClient](#page-67-2) . . . . 68 [8.2.3.3 RecoveryActionClient::RestartProcess](#page-68-0) . . . . . . . . 69 [8.2.3.4 RecoveryActionClient::OverrideState](#page-68-1) . . . . . . . . . 69

[9 Service Interfaces](#page-69-0) 70

[A Not applicable requirements](#page-71-0) 72

[B Mentioned Class Tables](#page-71-1) 72

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

5 of 75

[9.1 Service Type definitions](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.1.1 State\\_StatusType](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.2 State Management Interface](#page-69-3) . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.2.1 Methods](#page-69-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.2.2 Events](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

<span id="page-5-0"></span>**1 Introduction and functional overview**

ming Interface (*API*) of the [Execution Management](#page-6-1) is specified.

<span id="page-5-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

in this document to ensure proper startup of the system.

mation on the Communication Management.

al cluster within the Adaptive Platform.

<span id="page-5-1"></span>**1.1 What is Execution Management?**

Platform.

6 of 75

plications is called ARA.

This document is the software specification of the [Execution Management](#page-6-1) function-

[Execution Management](#page-6-1) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of Applications. [Ex](#page-6-1)[ecution Management](#page-6-1) works in conjunction with the Operating System to perform run-time scheduling of Applications. This document describes how these concepts are realized within the Adaptive Platform. Furthermore, the Application Program-

[Execution Management](#page-6-1) is responsible for the startup and shutdown of Applications based on Manifest information. The usage of [Execution Management](#page-6-1) is limited to the Adaptive Platform, however the latter is usually not exclusively used within a single AUTOSAR System. The vehicle is also equipped with a number of E-CUs developed on the *AUTOSAR Classic Platform* and the system design for the entire vehicle will therefore have to cover both ECUs built using that as well as the Adaptive

The [Execution Management](#page-6-1) is a functional cluster contained in the Adaptive Platform Foundation. The set of programming interfaces to the Adaptive Ap-

[Execution Management](#page-6-1), in common with other Applications is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-6-1) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and Adaptive Applications. The launching order must be given to the [Execution Management](#page-6-1) according to the specification defined

The Adaptive AUTOSAR Services are provided via the Communication Management functional cluster of the Adaptive Platform Foundation. In order to use the Adaptive AUTOSAR Services, the functional clusters in the Foundation must be properly initialized beforehand. Refer to the respective specifications regarding more infor-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

**Term Description**

<span id="page-6-1"></span>Execution Management

<span id="page-6-5"></span>State Manager

<span id="page-6-2"></span>Machine State

7 of 75

<span id="page-6-3"></span>Function Group State

All technical terms used throughout this document – except the ones listed here – can be found in the official [\[1,](#page-7-4) AUTOSAR glossary] or [\[2,](#page-7-5) TPS Manifest Specification].

Process A process is a loaded instance of an Executable to be executed

<span id="page-6-4"></span>Application Dependency Dependencies between Executable instances can be config-

ured to define a sequence for starting and terminating them.

The element of the Adaptive Platform responsible for the ordered startup and shutdown of the Adaptive Platform and

The element of the [Execution Management](#page-6-1) defining modes of operation for Adaptive Platform. It allows flexible definition of functions which are active on the platform at any given time. Architecture and functionality of State Management are still under dicussion. A consolidated description will follow in a later release.

The element of the State Management which characterize the current status of the machine. It defines a set of active Applications for any certain situation. The set of [Machine State](#page-6-2)s is machine specific and it will be deployed in the Machine Manifest. [Machine State](#page-6-2)s are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-level process-

The element of the State Management which characterize the current status of functionally coherent user-level Applications. The set of Function Groups and their [Function Group S](#page-6-3)[tate](#page-6-3)s is machine specific and it will be deployed in the Machine

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are reproducible, assuming a given initial internal state.

on a Machine.

the Applications.

es.

Manifest.

Full Determinism Combination of Time and Data Determinism.

a given deadline.

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

**Table 2.1: Technical Terms**

— AUTOSAR CONFIDENTIAL —

<span id="page-7-0"></span>**3 Related documentation**

The main documents that serve as input for the specification of the [Execution Man-](#page-6-1)

<span id="page-7-9"></span>[6] Standard for Information Technology–Portable Operating System Interface

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-7"></span>[4] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

AUTOSAR\_TR\_AdaptiveMethodology

(POSIX(R)) Base Specifications, Issue 7

<span id="page-7-2"></span>**3.2 Related standards and norms**

<span id="page-7-3"></span>**3.3 Related specification**

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-7-8"></span>[5] Methodology for Adaptive Platform

<span id="page-7-6"></span>[3] Requirements on Operating System Interface AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-7-5"></span>[2] Specification of Manifest

[agement](#page-6-1) are:

<span id="page-7-4"></span>[1] Glossary

See chapter [3.1.](#page-7-1)

See chapter [3.1.](#page-7-1)

8 of 75

<span id="page-8-0"></span>**4 Constraints and assumptions**

Adaptive Platform will evolve future releases.

evolve in future releases of the Adaptive Platform.

• Error handling and timeout is not finished and will be expanded.

erties and formal requirements (see [7.7](#page-39-1) and [7.8\)](#page-48-0).

• ECU/VM reset needs more clarification.

inclusion in a future release of this document.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

9 of 75

This chapter lists known limitations of [Execution Management](#page-6-1) and their relation to this release of the Adaptive Platform. The intent is to not only provide a specification of the current state of [Execution Management](#page-6-1) but also an indication how the

The following functionality is mentioned within this document but is not fully specified

• Appendix [A](#page-71-0) details requirements from [Execution Management](#page-6-1) Requirement Specification that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-6-1) will

• Resource limitation and deterministic execution will be expanded with more prop-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-8-1"></span>**4.1 Known limitations**

in this release:

<span id="page-9-0"></span>**5 Dependencies to other modules**

The [Execution Management](#page-6-1) functional cluster is dependent on the Operating System Interface [\[3\]](#page-7-6). The OSI is used by [Execution Management](#page-6-1) to control specific aspects of Application execution. E.g. to set scheduling parameters or to execute

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-1"></span>**5.1 Platform dependencies**

**Operating System Interface**

<span id="page-9-2"></span>**5.2 Other dependencies**

Currently, there are no other library dependencies.

an Application.

10 of 75

[\[SWS\\_EM\\_01014\]](#page-56-2) [\[SWS\\_EM\\_01015\]](#page-57-2) [\[SWS\\_EM\\_01039\]](#page-57-3) [\[SWS\\_EM\\_01040\]](#page-57-4) [\[SWS\\_EM\\_01041\]](#page-56-3) [\[SWS\\_EM\\_01042\]](#page-56-4)

[\[SWS\\_EM\\_01043\]](#page-56-5)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_01201\]](#page-48-2)

[\[SWS\\_EM\\_01030\]](#page-16-2)

[\[SWS\\_EM\\_01005\]](#page-17-2)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01012\]](#page-18-1) [\[SWS\\_EM\\_01033\]](#page-56-6)

[\[SWS\\_EM\\_01017\]](#page-57-5) [\[SWS\\_EM\\_01050\]](#page-18-2)

[\[SWS\\_EM\\_01016\]](#page-38-3) [\[SWS\\_EM\\_01018\]](#page-38-4) [\[SWS\\_EM\\_01061\]](#page-38-5) [\[SWS\\_EM\\_01062\]](#page-38-6)

<span id="page-10-0"></span>**6 Requirements tracing**

<span id="page-10-7"></span>**[RS\_EM\_00002]** The Execution Management

<span id="page-10-8"></span>**[RS\_EM\_00003]** The Execution Management

<span id="page-10-9"></span>**[RS\_EM\_00004]** The Execution Management

<span id="page-10-10"></span>**[RS\_EM\_00005]** The Execution Management

<span id="page-10-11"></span>**[RS\_EM\_00006]** The Execution Management

<span id="page-10-12"></span>**[RS\_EM\_00007]** The Execution Management

<span id="page-10-6"></span>**[RS\_EM\_00008]** The Execution Management

<span id="page-10-1"></span>**[RS\_EM\_00009]** Only Execution Management

<span id="page-10-4"></span>**[RS\_EM\_00010]** The Execution Management

<span id="page-10-2"></span>**[RS\_EM\_00011]** Execution Managemen shall

<span id="page-10-3"></span>**[RS\_EM\_00012]** Application Manifes shall

11 of 75

<span id="page-10-5"></span>**[RS\_EM\_00013]** Execution Management shall

actions

instances

Executables

instance

The following tables reference the requirements specified in [\[4\]](#page-7-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

shall set-up one process for the execution of each Executable

shall support the checking of the integrity of Executables at startup of Executable.

shall support the authentication and authorization of Executables

shall support the configuration of

shall support the supervision of available and required OS resource budgets for Executables and groups of Executables during installation

at startup of Executable

OS resource budgets for Executable and groups of

shall support allocation of dedicated resources for the Executable (e.g GPU)

shall support the binding of Executable threads to a

shall start Executables

of Executables

specified set of processor cores.

shall support multiple instances

support self-initiated graceful shutdown of Executable

support unique identification of

support configurable recovery

— AUTOSAR CONFIDENTIAL —

Executable instances

**Requirement Description Satisfied by**

[\[SWS\\_EM\\_01000\]](#page-19-1) [\[SWS\\_EM\\_01001\]](#page-22-0) [\[SWS\\_EM\\_01050\]](#page-18-2) [\[SWS\\_EM\\_01051\]](#page-18-3)

[\[SWS\\_EM\\_01013\]](#page-56-7) [\[SWS\\_EM\\_01023\]](#page-25-2) [\[SWS\\_EM\\_01024\]](#page-25-3) [\[SWS\\_EM\\_01025\]](#page-26-1) [\[SWS\\_EM\\_01026\]](#page-34-1) [\[SWS\\_EM\\_01028\]](#page-34-2) [\[SWS\\_EM\\_01032\]](#page-24-1) [\[SWS\\_EM\\_01034\]](#page-34-3) [\[SWS\\_EM\\_01035\]](#page-26-2) [\[SWS\\_EM\\_01036\]](#page-25-4) [\[SWS\\_EM\\_01037\]](#page-25-5) [\[SWS\\_EM\\_01056\]](#page-30-2) [\[SWS\\_EM\\_01058\]](#page-26-3) [\[SWS\\_EM\\_01059\]](#page-26-4) [\[SWS\\_EM\\_01060\]](#page-35-0) [\[SWS\\_EM\\_01107\]](#page-29-0) [\[SWS\\_EM\\_01108\]](#page-29-1) [\[SWS\\_EM\\_01109\]](#page-29-2) [\[SWS\\_EM\\_01110\]](#page-29-3) [\[SWS\\_EM\\_01111\]](#page-29-4) [\[SWS\\_EM\\_01112\]](#page-29-5) [\[SWS\\_EM\\_02005\]](#page-59-2) [\[SWS\\_EM\\_02006\]](#page-63-2) [\[SWS\\_EM\\_02007\]](#page-63-3) [\[SWS\\_EM\\_02008\]](#page-64-1) [\[SWS\\_EM\\_02031\]](#page-24-2) [\[SWS\\_EM\\_02044\]](#page-64-2) [\[SWS\\_EM\\_02047\]](#page-64-3) [\[SWS\\_EM\\_02048\]](#page-64-4) [\[SWS\\_EM\\_02049\]](#page-65-1) [\[SWS\\_EM\\_02050\]](#page-65-2) [\[SWS\\_EM\\_02051\]](#page-65-3) [\[SWS\\_EM\\_02054\]](#page-65-4) [\[SWS\\_EM\\_02055\]](#page-66-0) [\[SWS\\_EM\\_02056\]](#page-66-1) [\[SWS\\_EM\\_02057\]](#page-66-2) [\[SWS\\_EM\\_02070\]](#page-58-5) [\[SWS\\_EM\\_02072\]](#page-64-5) [\[SWS\\_EM\\_02073\]](#page-64-6) [\[SWS\\_EM\\_02074\]](#page-65-5)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_NA\]](#page-71-2)

[\[SWS\\_EM\\_02075\]](#page-65-6)

[\[SWS\\_EM\\_02043\]](#page-62-3)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01002\]](#page-17-3) [\[SWS\\_EM\\_01003\]](#page-17-4) [\[SWS\\_EM\\_01004\]](#page-17-5) [\[SWS\\_EM\\_01005\]](#page-17-2) [\[SWS\\_EM\\_01006\]](#page-17-6) [\[SWS\\_EM\\_01053\]](#page-23-3) [\[SWS\\_EM\\_01055\]](#page-24-3) [\[SWS\\_EM\\_02000\]](#page-58-6) [\[SWS\\_EM\\_02001\]](#page-60-3) [\[SWS\\_EM\\_02002\]](#page-61-3) [\[SWS\\_EM\\_02003\]](#page-61-4) [\[SWS\\_EM\\_02030\]](#page-61-5) [\[SWS\\_EM\\_02031\]](#page-24-2) [\[SWS\\_EM\\_02071\]](#page-60-4)

[\[SWS\\_EM\\_02041\]](#page-60-5) [\[SWS\\_EM\\_02042\]](#page-62-2)

**Requirement Description Satisfied by**

do a system-wide coordination

shall provide functions to the Executable for configuring external trigger conditions for its

shall provide functions to the Executable for configuring cyclic

triggering of its activities

shall provide functions to support redundant execution of

shall support the ordered startup and shutdown of Executables

shall provide State Management

<span id="page-11-4"></span>**[RS\_EM\_00050]** The Execution Managemen shall

of activities

activities

<span id="page-11-6"></span>**[RS\_EM\_00052]** The Execution Management

<span id="page-11-7"></span>**[RS\_EM\_00053]** The Execution Management

<span id="page-11-1"></span>**[RS\_EM\_00100]** The Execution Management

<span id="page-11-2"></span>**[RS\_EM\_00101]** The Execution Management

<span id="page-11-0"></span>**[RS\_EM\_00103]** Execution Management shall

<span id="page-11-3"></span>**[RS\_EM\_00110]** Execution Management shall

12 of 75

management

support application lifecycle

support diagnostic reset cause

— AUTOSAR CONFIDENTIAL —

Executables

functionality

<span id="page-11-5"></span>**[RS\_EM\_00051]** The Execution Management

<span id="page-12-0"></span>**7 Functional specification**

This chapter presents a short summary of the relationship between Application,

Applications are developed to resolve a set of coherent functional requirements. An Application consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration end execution (e.g. a formal model description based on the AUTOSAR meta model,

Applications can be located on user level above the middleware or can implement functional clusters of the Adaptive Platform (located on the level of the middle-

Applications might use all mechanisms and APIs provided by the operating system and other functional clusters of the Adaptive Platform, which in general restricts

All Applications, including Adaptive Applications (see below), are treated the

An Adaptive Application is a specific type of Application. The implementation of an Adaptive Application fully complies with the AUTOSAR specification, i.e. it is restricted to use APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different Adaptive Platforms.

Adaptive Applications are always located above the middleware. To allow portability and reuse, user level Applications should be Adaptive Applications

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-12-1"></span>**7.1 Technical Overview**

Executable, and [Process](#page-72-0).

ware), see [TPS\_MANI\_01009] in [\[2\]](#page-7-5).

same by [Execution Management](#page-6-1).

<span id="page-12-3"></span>**7.1.2 Adaptive Application**

whenever technically possible.

13 of 75

Figure [7.1](#page-13-1) shows the different types of Applications.

portability to other Adaptive Platforms.

<span id="page-12-2"></span>**7.1.1 Application**

test cases).

fully AUTOSAR compliant

Adaptive Application

platform/ machine

typical functional cluster Application

<span id="page-13-0"></span>**7.1.3 Executable**

Development and Integration

Deployment and Removal

14 of 75

implemented in one or more Executables.

tion time.

chine.

nary.

Execution Process started as instance of the bi-

The lifecycle of Executables usually consists of:

OS/hardware specific implementation

plications need to be agreed on beforehand. For details see [\[5\]](#page-7-8).

**Process Step Software Meta Information**

Linked, configured and calibrated binary for deployment onto the target Machine. The binary might contain code which was generated at integra-

Binary installed on the target Ma-

<span id="page-13-1"></span>**Figure 7.1: Types of Applications**

An Adaptive Application is the result of functional development and is the unit of delivery for Machine specific configuration and integration. Some contracts (e.g. concerning used libraries) and Service Interfaces to interact with other Adaptive Ap-

An Executable is a software unit which is part of an Application. It has exactly one entry point (main function), see [SWS\_OSI\_01300]. An Application can be

**Table 7.1: Executable Lifecycle**

— AUTOSAR CONFIDENTIAL —

user level

non portable, e.g. hardware-dependent user Application

AUTOSAR AP Release 17-10

portable Adaptive Application

reusable platform Application

Application Manifest, see [7.1.5](#page-15-0) and [\[2\]](#page-7-5), and Service Instance Manifest (not used by

Processed Manifests, stored in a platform-specific format which is efficiently readable at Machine startup.

The Execution Management uses contents of the Processed Manifests to start up and configure each pro-

Execution Management).

cess individually.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Executables which belong to the same Adaptive Application might need to be deployed to different Machines, e.g. to one high performance Machine and one high

<span id="page-14-1"></span>**Figure 7.2: Executable Lifecycle from deployment to execution**

**Remark:** Throughout this document, on execution level the term Application refers to one Executable of this Application, i.e. whenever mechanism on the Machine or contents of the Application Manifest are described, there is no distinction between Application and Executable, because the Application component

A Process is a started instance of an Executable. For details on how [Execution](#page-6-1)

**Remark:** In this release of this document it is assumed, that processes are selfcontained, i.e. that they take care of controlling thread creation and scheduling by calling APIs from within the code. [Execution Management](#page-6-1) only starts and terminates the processes and while the processes are running, [Execution Management](#page-6-1) only interacts with the processes by using State Management mechanisms (see [7.5\)](#page-23-0).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

model is flattened into independent Executables after deployment.

[Management](#page-6-1) starts and stops Processes see [7.4.](#page-17-0)

Figure [7.2](#page-14-1) shows the lifecycle of an Executable from deployment to execution.

safety Machine.

<span id="page-14-0"></span>**7.1.4 Process**

15 of 75

The Application Manifest consists of parts of the Application design information which is provided by the application developer in an application description, and additional machine-specific information which is added at integration time. For details on the Application Manifest contents see chapter [7.9.](#page-55-0) A formal specification can

An Application Manifest is created together with a Service Instance Manifest (not used by Execution Management) at integration time and deployed onto a Machine together with the Executable it is attached to. It describes in a standardized way the machine-specific configuration of Process properties (startup parameters,

Each instance of an Executable binary, i.e. each started process, is individually configurable, with the option to use a different configuration set per [Machine](#page-6-2) [State](#page-6-2) or per [Function Group State](#page-6-3) (see [7.5](#page-23-0) and [TPS\_MANI\_01012], [TP-S\_MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059], [TP-

The Machine Manifest is also created at integration time for a specific Machine and is deployed like Application Manifests whenever its contents change. The Machine Manifest holds all configuration information which cannot be assigned to a specific Executable, i.e. which is not already covered by an Application Man-

The contents of a Machine Manifest includes the configuration of Machine properties and features (resources, safety, security, etc.), e.g. configured [Machine S](#page-6-2)[tate](#page-6-2)s and [Function Group State](#page-6-3)s, resource groups, access right groups, scheduler configuration, SOME/IP configuration, memory segmentation. For details see [\[2\]](#page-7-5).

The Application Manifests and the Machine Manifest can be transformed into a platform-specific format (called Processed Manifest), which is efficiently readable at Machine startup. The format transformation can be done either off board at integration time or at deployment time, or on the Machine (by SW Configuration Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-15-0"></span>**7.1.5 Application Manifest**

resource group assignment, priorities etc.).

S\_MANI\_01017] and [TPS\_MANI\_01041]).

ifest or a Service Instance Manifest.

<span id="page-15-1"></span>**7.1.6 Machine Manifest**

<span id="page-15-2"></span>**7.1.7 Manifest format**

agement) at installation time.

16 of 75

be found in [\[2\]](#page-7-5).

<span id="page-16-0"></span>**7.2 Execution Management Responsibilities**

Manifest and Application Manifests.

and "listen" for incoming service requests.

<span id="page-16-1"></span>**7.3 Platform Lifecycle Management**

stages of the Adaptive Platform including:

ployed Application Executables.

[TPS\_MANI\_01041].

ifests.

<span id="page-16-2"></span>17 of 75

1. **Platform Lifecycle Management**

and deployed Applications.

[Execution Management](#page-6-1) is responsible for all aspects of Adaptive Platform ex-

[Execution Management](#page-6-1) is started as part of the Adaptive Platform startup phase and is responsible for the initialization of the Adaptive Platform

During execution, [Execution Management](#page-6-1) monitors the Adaptive Platform and, when required, the ordered shutdown of the Adaptive Platform.

The [Execution Management](#page-6-1) determines when, and possibly in which order, to start or stop the deployed Applications, based on information in the Machine

Depending on the [Machine State](#page-6-2) or on a [Function Group State](#page-6-3), deployed Applications are started during Adaptive Platform startup or later, however it is not expected that all will begin active work immediately since many Applications will provide services to other Applications and therefore wait

The [Execution Management](#page-6-1) derives an ordering for startup/shutdown within the State Management framework, based on declared Application dependencies. The dependencies are described in the Application Manifests, see

The [Execution Management](#page-6-1) is **not** responsible for run-time scheduling of Applications since this is the responsibility of the Operating System. However the [Execu](#page-6-1)[tion Management](#page-6-1) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling based on information extracted by the [Execution Management](#page-6-1) from the Machine Manifest and Application Man-

The [Execution Management](#page-6-1) controls the ordered startup and shutdown of the Adaptive Platform. The Platform Lifecycle Management characterize different

**Platform startup** – the Execution Manager as part of [Execution Managemen-](#page-6-1)

— AUTOSAR CONFIDENTIAL —

[t](#page-6-1) is started as the "init" process by the Operating System and then takes over responsibility for subsequent initialization of the Adaptive Platform and de-

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

2. **Application Lifecycle Management** – the [Execution Management](#page-6-1) is responsible for the ordered startup and shutdown of the deployed Applications.

ecution management and Application execution management including:

**[SWS\_EM\_01030] Start of Application execution** d [Execution Manage](#page-6-1)[ment](#page-6-1) shall be solely responsible for initiating execution of Applications. c

Note that [\[SWS\\_EM\\_01030\]](#page-16-2) is exclusive; once the Execution Manager is running no other element of Adaptive Platform initiates Application execu-

monitoring, also in conjunction with the Platform Health Management. Par-

the Adaptive Platform based on the dependencies, with the exception that

**Platform monitoring** – the [Execution Management](#page-6-1) can perform Application

**Platform shutdown** – the Execution Manager performs the ordered shutdown of

already terminated Applications do not represent an error in the order.

From the execution stand point, *Process States* characterize the lifecycle of any Application Executable. Note that each instance (i.e. process) of an Application

<span id="page-17-3"></span>**[SWS\_EM\_01002] Idle Process State** d The **Idle** Process State shall be the Process state prior to creation of the Applications process and resource allocation. c

**[SWS\_EM\_01003] Starting Process State** d The **Starting** Process State shall apply when the Application's process has been created and resources have been allo-

<span id="page-17-5"></span>**[SWS\_EM\_01004] Running Process State** d The **Running** Process State shall apply to an Applications process after it has been scheduled and it has reported

<span id="page-17-2"></span>**[SWS\_EM\_01005] Terminating Process State** d The **Terminating** Process State shall apply either after an Applications process has received the termination indication from the Execution Manager or after it has decided to self-terminate and

The termination indication uses the ReportApplicationState API (see Sec-

On entering the **Terminating** Process State the Applications process performs persistent storage of the working data, frees all Applications process internal re-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Executable is independent and therefore has its own *Process State*.

Running State to the Execution Manager. c*[\(RS\\_EM\\_00103\)](#page-11-0)*

informed the Execution Manager. c*[\(RS\\_EM\\_00103,](#page-11-0) [RS\\_EM\\_00011\)](#page-10-2)*

<span id="page-17-0"></span>**7.4 Application Lifecycle Management**

ticular design aspects of resource monitoring are shown in chapter [7.7.](#page-39-1)

*[\(RS\\_EM\\_00009\)](#page-10-1)*

tion.

<span id="page-17-1"></span>**7.4.1 Process States**

<span id="page-17-4"></span>*[\(RS\\_EM\\_00103\)](#page-11-0)*

tion [8.2.1.3\)](#page-61-1).

18 of 75

<span id="page-17-6"></span>sources, and exits.

cated. c*[\(RS\\_EM\\_00103\)](#page-11-0)*

**[SWS\_EM\_01006] Terminated Process State** d The **Terminated** Process State shall apply after the Applications process has been terminated and the process resources have been freed. For that, Execution Manager shall observe the exit status of all Applications processes, with the POSIX waitpid() command. From the resource allocation stand point, **Terminated** state is similar to the **Idle** state as there is no process running and no resources are allocated anymore. From the execution stand point, **Terminated** state is different from the **Idle** state since it tells that the Applications process has already been executed and terminated. This is relevant for one shot Applications Processes which are supposed to run only once. Once they have reached their **Terminated** state, they shall stay in that state and never go back in any other state. E.g. System Initialization Applications process is supposed to run

Schedule **Running** Terminate **Terminating**

**Figure 7.3: Process Lifecycle**

<span id="page-18-2"></span>**[SWS\_EM\_01050] Start dependent Application Executables** d The [Execution](#page-6-1) [Management](#page-6-1) shall respect [Application Dependency](#page-6-4)s and start any Application Executables in this list first. In case no dependency is specified between two Application Executables, they can be started in an arbitrary order. c

**[SWS\_EM\_01051] Shutdown Application Executables** d The [Execution Man](#page-6-1)[agement](#page-6-1) shall respect [Application Dependency](#page-6-4)s and shutdown dependent Application Executables before the Application Executable that was initially

**[SWS\_EM\_01012] Application Argument Passing** d The [Execution Management](#page-6-1) shall provide argument passing for a [Process](#page-72-0) containing one or more [ModeDepen-](#page-72-1)

At the initiation of startup of a [Process](#page-72-0), the aggregated [StartupOption](#page-73-1)s of the [S](#page-73-2)[tartupConfig](#page-73-2) referenced by the [ModeDependentStartupConfig](#page-72-1) shall be passed to the call of the exec-family based POSIX interface to start the [Process](#page-72-0) by the Op-

[dentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDependentStartupConfig](#page-73-0).

• for arg\_0, the name of the Application Executable shall be passed

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• for each aggregated [StartupOption](#page-73-1), starting with n = 1:

only once before any other application execution. c*[\(RS\\_EM\\_00103\)](#page-11-0)*

**Starting** process created, resources allocated

Execute

<span id="page-18-0"></span>**7.4.2 Startup and shutdown**

<span id="page-18-3"></span>*[\(RS\\_EM\\_00012,](#page-10-3) [RS\\_EM\\_00100\)](#page-11-1)*

<span id="page-18-1"></span>requested to be shutdown. c*[\(RS\\_EM\\_00100\)](#page-11-1)*

erating System, with the following behavior:

**Idle** (Application Manifest references FG1:State2)

19 of 75

AUTOSAR AP Release 17-10

**Terminated** process resources freed

**–** for a [StartupOption](#page-73-1) with [StartupOption](#page-73-1).[optionKind](#page-73-3) = [commandLi-](#page-71-3)

**–** for a [StartupOption](#page-73-1) with [StartupOption](#page-73-1).[optionKind](#page-73-3) = [commandLi-](#page-71-4)

**–** for a [StartupOption](#page-73-1) with [StartupOption](#page-73-1).[optionKind](#page-73-3) = [command-](#page-71-5)

∗ When multiplicity of [StartupOption](#page-73-1).[optionArgument](#page-73-4) = 1:

When the Machine is started, the OS will be initialized first and then Execution

s and platform-level Applications of the Adaptive Platform Foundation are then launched by [Execution Management](#page-6-1). After the Adaptive Platform Foundation is up and running, [Execution Management](#page-6-1) continues to launch user-level

**[SWS\_EM\_01000] Startup order** d The startup order of the platform-level Applications is determined by the [Execution Management](#page-6-1), based on Machine Manifest and Application Manifest information. c*[\(RS\\_EM\\_00100\)](#page-11-1)* Please see Sec-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

arg\_n = '-' + [StartupOption](#page-73-1).[optionName](#page-74-0) + ' ' + [StartupOp-](#page-73-1)

arg\_n = '--' + [StartupOption](#page-73-1).[optionName](#page-74-0) + '=' + [StartupOp-](#page-73-1)

∗ When multiplicity of [StartupOption](#page-73-1).[optionArgument](#page-73-4) = 1:

arg\_n = '-' + [StartupOption](#page-73-1).[optionName](#page-74-0)

arg\_n = '--' + [StartupOption](#page-73-1).[optionName](#page-74-0)

[neSimpleForm](#page-71-3): arg\_n = [StartupOption](#page-73-1).[optionArgument](#page-73-4)

[neShortForm](#page-71-4):

∗ otherwise:

[LineLongForm](#page-71-5):

∗ otherwise:

**–** n = n + 1

<span id="page-19-0"></span>**7.4.3 Startup sequence**

<span id="page-19-2"></span><sup>1</sup>Typically the *init* process

c*[\(RS\\_EM\\_00010\)](#page-10-4)*

<span id="page-19-1"></span>Applications.

tion [7.9.1.](#page-55-1)

20 of 75

[tion](#page-73-1).[optionArgument](#page-73-4)

[tion](#page-73-1).[optionArgument](#page-73-4)

Manager is launched as one of the OS's initial processes[1](#page-19-2)

Figure [7.4](#page-20-1) shows the overall startup sequence.

AUTOSAR AP Release 17-10

. Other functional cluster-

OS boot

OS starts the Execution Management

The Execution Management reads the processed manifests and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

Processes of Application Executables are instantiated based on the startup order.

<span id="page-20-1"></span>**Figure 7.4: Startup sequence**

The [Execution Management](#page-6-1) provides support to the Adaptive Platform for ordered startup and shutdown of Applications. This ensures that Applications are started before dependent Applications use the services that they provide and, likewise, that Applications are shutdown only when their provided services are no longer required. In this release, this only applies to platform-level Applications at

The startup dependencies, see [TPS\_MANI\_01041], are configured in the Application Manifests, which is created at integration time based on information provided

User-level applications use service discovery mechanisms of the Communication Management and should not depend on startup dependencies. Which Executable instances are running depends on the current [Machine State](#page-6-2) and on the current [Function Group State](#page-6-3)s, see [7.5.](#page-23-0) The integrator must ensure that all service dependencies are mapped to State Management configuration, i.e. that all dependent

In real life, specifying a simple dependency to an Application might not be sufficient to ensure that the depending service is actually provided. Since some Applications shall reach a certain *Application State* to be able to offer their services to other Applications, the dependency information shall also refer to *Application State* of the Application specified as dependency. With that in mind, the dependency information may be represented as a pair like: <Application>.<ApplicationState>.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

For more details regarding the *Application States* refer to Section [7.5.2.](#page-23-2)

<span id="page-20-0"></span>**7.4.3.1 Application dependency**

by the Application developer.

21 of 75

machine startup and shutdown, see [constr\_1484] in [\[2\]](#page-7-5).

Executable instances are running when needed.

The following dependency use-cases have been identified:

Application B's Application Manifest.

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

<span id="page-21-0"></span>[7.1.](#page-21-0)

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-21-1"></span>found in Listing [7.2](#page-21-1)

**REF>**

**<PROCESS>**

22 of 75

section of Application B's Application Manifest.

• In case Application B has a simple dependency on Application A, the *Running Application State* of Application A is specified in the dependency

• In case Application B depends on One-Shot Application A, the *Terminated Application State* of Application A is specified in the dependency section of

Version information within the Application Manifest is required since a consuming Executable and its required services might not be compatible with all versions of the producing Executable and its provided services. An example for the definition of the version information attached to several Executables could be found in Listing

**Listing 7.1: Example for Executable versions**

An example for the definition of the Executable dependency information could be

**Listing 7.2: Example for Executable dependency**

**<EXECUTABLE-REF DEST=**"EXECUTABLE"**>**/Executables/SensorFusion**</EXECUTABLE-**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVR/

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVL/ ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/Diag/

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

StartupConfigSet\_AA/SensorFusion\_Startup**</STARTUP-CONFIG-REF>**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

Processes are only started by the Execution Manager if they reference a requested [Machine State](#page-6-2) or [Function Group State](#page-6-3), but not because of configured Execution Dependencies. Execution Dependencies are only used to control a startup or

<span id="page-22-0"></span>**[SWS\_EM\_01001] Execution Dependency error** d If an Execution Dependency is configured in a [ModeDependentStartupConfig](#page-72-1) of a starting or already running process which references a process that is not already in the *Running Application State* or being started at a [Machine State](#page-6-2) or [Function Group State](#page-6-3) transition (simple dependency), or that is not in the *Terminated Application State* (One-Shot Application dependency), or if two or more Applications have mutual dependencies, this shall

Example: Let's assume we have a process "A" that depends on the *Running Application State* of a process "B". At a [Machine State](#page-6-2) transition, process "A" shall be started, because it references the new [Machine State](#page-6-2). However, process "B" does not reference that [Machine State](#page-6-2), so it is not started. Due to the Execution Depen-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

terminate sequence at state transitions or at machine startup/shutdown.

be considered to be a configuration error. c*[\(RS\\_EM\\_00100\)](#page-11-1)*

ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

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

23 of 75

**TARGET-MODE-DECLARATION-REF>**

**TARGET-MODE-DECLARATION-REF>**

**TARGET-MODE-DECLARATION-REF>**

dency between the two processes, process "A" would never start running in the new [Machine State](#page-6-2) because it waits forever for process "B", which shall be considered a

State Management provides a mechanism to define the state of the operation for an Adaptive Platform. The Application Manifest allows definition in which states the Application Executable instances have to run (see [\[2\]](#page-7-5)). State Management grants full control over the set of Applications to be executed and ensures that Applications are only executed (and hence resources allocated) when actually

Process States are managed by an [Execution Management](#page-6-1) internal state ma-

An example for the interaction between these states will be shown in section [7.5.5.2.](#page-33-0)

The *Application State* characterizes the internal lifecycle of any instance of an Application Executable. The states are defined by the [ApplicationState](#page-58-7) enumera-

**Figure 7.5: Application States**

— AUTOSAR CONFIDENTIAL —

**Running** perform main functionality

Terminate

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Terminating** store data, free resources, exit

Four different states are relevant for [Execution Management](#page-6-1):

configuration error.

<span id="page-23-1"></span>**7.5.1 Overview**

needed.

tion.

<span id="page-23-3"></span>24 of 75

<span id="page-23-0"></span>**7.5 State Management**

• Application State, see [7.5.2](#page-23-2)

• Machine State, see [7.5.3](#page-24-0)

• Function Group State, see [7.5.4](#page-27-0)

chine. For details see Section [7.4.1.](#page-17-1)

**Initializing** application data initialization

• Process State

<span id="page-23-2"></span>**7.5.2 Application State**

create process allocate resources

**[SWS\_EM\_01053] Application State Running** d Once the initialization of an Application Executable instance is complete, it shall switch to the Running state by

• The switch from the Running state to Terminating shall be initiated by the POSIX Signal SIGTERM or by any Application internal functionality causing

• On Reception of that Signal, the Application Executable instance shall switch to the Terminating state and update it's state to the [kTerminating](#page-58-9)

• During the Terminating state, the Application shall free internally used re-

• When the Terminating state finishes, the Application Executable in-

<span id="page-24-2"></span>**[SWS\_EM\_02031] Application State Reporting** d An Application Executable instance shall report its state to the [Execution Management](#page-6-1) using the [Applica](#page-61-6)[tionClient::ReportApplicationState](#page-61-6) interface. It has to be reported immedi-

Requesting and reaching a [Machine State](#page-6-2) is, besides using [Function Group S](#page-6-3)[tate](#page-6-3)s (see [7.5.4\)](#page-27-0), one way to define the current set of running Application Executable instances. It is significantly influenced by vehicle-wide events and modes.

Each Application can declare in its Application Manifest in which [Machine](#page-6-2)

There are several mandatory machine states specified in this document that have to be present on each machine. Additional [Machine State](#page-6-2)s can be defined on a machine

**[SWS\_EM\_01032] Machine States** d A [ModeDeclaration](#page-72-2) for each required [Ma](#page-6-2)[chine State](#page-6-2) has to be defined in the Machine Manifest. The Execution Manager shall obtain the [Machine State](#page-6-2)s from the Machine Manifest. c

The [Machine State](#page-6-2)s are determined and requested by the [State Manager](#page-6-5), see

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ately after it has been changed. c*[\(RS\\_EM\\_00101,](#page-11-2) [RS\\_EM\\_00103\)](#page-11-0)*

setting the state to [kRunning](#page-58-8). c*[\(RS\\_EM\\_00103\)](#page-11-0)*

this state change.

enumeration value.

stance shall exit.

sources.

c*[\(RS\\_EM\\_00103\)](#page-11-0)*

<span id="page-24-0"></span>**7.5.3 Machine State**

[State](#page-6-2)s it has to be active.

*[\(RS\\_EM\\_00101\)](#page-11-2)*

25 of 75

<span id="page-24-1"></span>specific basis and are therefore not standardized.

[7.5.5.1.](#page-30-1) For details on state change management see [7.5.6.](#page-34-0)

<span id="page-24-3"></span>**[SWS\_EM\_01055] Application State Termination** d

<span id="page-25-2"></span>**[SWS\_EM\_01023] Machine State Startup** d The Startup [Machine State](#page-6-2) shall be the first state to be active after the startup of Execution Manager. Therefore, a [ModeDeclaration](#page-72-2) for the Startup has to be defined in the Machine Manifest.

<span id="page-25-5"></span>**[SWS\_EM\_01037] Machine State Startup behavior** d The following behavior apply

• For startup of Applications, the startup requirements of section [7.4](#page-17-0) apply.

• The Execution Manager shall wait for all started Applications until their

• If that is the case, the Execution Manager shall notify the [State Manager](#page-6-5)

• The Execution Manager shall not change the [Machine State](#page-6-2) by itself until

<span id="page-25-3"></span>**[SWS\_EM\_01024] Machine State Shutdown** d The Shutdown [Machine State](#page-6-2) shall be active after the Shutdown [Machine State](#page-6-2) is requested by the [State Man](#page-6-5)[ager](#page-6-5). Therefore, a [ModeDeclaration](#page-72-2) for the Shutdown has to be defined in the

<span id="page-25-4"></span>**[SWS\_EM\_01036] Machine State Shutdown behavior** d The following behavior apply

• All Applications, including the platform-level Applications, that have a Process State different than Idle or Terminated shall be shutdown.

• For shutdown of Applications, the shutdown requirements of section [7.4](#page-17-0) ap-

• When Process State of all Applications is Idle or Terminated, all Applications configured for Shutdown shall be started. Applications configured for Shutdown are based on the reference from the Applications [Pro](#page-72-0)[cess](#page-72-0)es to the [ModeDependentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDe-](#page-73-0)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• All platform-level Applications configured for Startup shall be started. Applications configured for Startup are based on the reference from the Applications [Process](#page-72-0)es to the [ModeDependentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDependentStartupConfig](#page-73-0) with the instanceRef to the [Mod](#page-72-2)[eDeclaration](#page-72-2) in the role [ModeDependentStartupConfig](#page-72-1).[machineMode](#page-72-3)

<span id="page-25-0"></span>**7.5.3.1 Startup**

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-25-1"></span>**7.5.3.2 Shutdown**

ply.

26 of 75

Machine Manifest. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

for the Shutdown [Machine State](#page-6-2):

for the Startup [Machine State](#page-6-2):

that belongs to the Startup [Machine State](#page-6-2).

Application State Running is reported.

a new state is requested by the [State Manager](#page-6-5).

that the Startup [Machine State](#page-6-2) is ready to be changed.

[pendentStartupConfig](#page-73-0) with the instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDependentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to the

<span id="page-26-3"></span>**[SWS\_EM\_01058] Shutdown of the Operating System** d There shall be at least one Application consisting of at least one [Process](#page-72-0) that has a [ModeDepen](#page-72-1)[dentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDependentStartupConfig](#page-73-0) with the instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDependentStartupCon](#page-72-1)[fig](#page-72-1).[machineMode](#page-72-3) that belongs to the Shutdown [Machine State](#page-6-2). This Application shall contain the actual mechanism(s) to initiate shutdown of the Operating

<span id="page-26-1"></span>**[SWS\_EM\_01025] Machine State Restart** d The Restart [Machine State](#page-6-2) shall be active after the Restart [Machine State](#page-6-2) is requested by the [State Manager](#page-6-5). Therefore, a [ModeDeclaration](#page-72-2) for the Restart has to be defined in the Machine

<span id="page-26-2"></span>**[SWS\_EM\_01035] Machine State Restart behavior** d The following behavior applies

• All Applications, including the platform-level Applications, that have a Process State different than Idle or Terminated shall be shutdown.

• For shutdown of Applications, the shutdown requirements of Section [7.4](#page-17-0) ap-

• When Process State of all Applications is Idle or Terminated, all Applications configured for Restart shall be started. Applications configured for Restart are based on the reference from the Applications [Pro](#page-72-0)[cess](#page-72-0)es to the [ModeDependentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDe](#page-73-0)[pendentStartupConfig](#page-73-0) with the instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDependentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to the

<span id="page-26-4"></span>**[SWS\_EM\_01059] Restart of the Operating System** d There shall be at least one Application consisting of at least one [Process](#page-72-0) that has a [ModeDepen](#page-72-1)[dentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDependentStartupConfig](#page-73-0) with the instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDependentStartupCon](#page-72-1)[fig](#page-72-1).[machineMode](#page-72-3) that belongs to the Restart [Machine State](#page-6-2). This Application shall contain the actual mechanism(s) to initiate restart of the Operating System.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Shutdown [Machine State](#page-6-2).

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-26-0"></span>**7.5.3.3 Restart**

ply.

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

27 of 75

System. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

Manifest. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

for the Restart [Machine State](#page-6-2):

Restart [Machine State](#page-6-2).

If more than one group of functionally coherent Applications is installed on the same machine, the [Machine State](#page-6-2) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine State](#page-6-2)s would be required in this

To support this use case, [Function Group State](#page-6-3)s can be configured in addition to [Machine State](#page-6-2)s. Other use cases where starting and terminating individual groups

In general, [Machine State](#page-6-2)s are used to control machine lifecycle (startup/shutdown/restart), platform level processes, and other infrastructure, while [Function](#page-6-3) [Group State](#page-6-3)s individually control groups of functionally coherent user level Appli-

Figure [7.6](#page-28-0) shows an example state change sequence where several processes reference [Machine State](#page-6-2)s and [Function Group State](#page-6-3)s of two Function Groups **FG1** and **FG2**. For simplicity, only the three static Process States Idle, Running, and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

case to cover all possible combinations of active functional clusters.

of processes might be necessary include diagnostics and error recovery.

<span id="page-27-0"></span>**7.5.4 Function Group State**

cation processes.

28 of 75

Terminated are shown for each process.

<span id="page-28-0"></span>**Figure 7.6: State dependent process control**

i.e. it terminates after executing once.

ured, as described in [7.4.3.1](#page-20-0)

29 of 75

• Process **A** references the [Machine State](#page-6-2) Startup. It is a one shot process,

• Process **B** references [Machine State](#page-6-2)s Startup and Running. It depends on the termination of Process **A**, i.e. an Application Dependency has been config-

• Process **C** references [Machine State](#page-6-2) Running only. It terminates when [Ma-](#page-6-2)

• Process **E** references FG1:Running and FG2:Running. Because it references states of different Function Groups, it must use the same startup configuration

([StartupConfig](#page-73-2)) in all states to avoid sequence dependent behaviour.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[chine State](#page-6-2) Diagnostics is requested by the [State Manager](#page-6-5).

• Process **D** references [Function Group State](#page-6-3) FG1:Running only.

• Process **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the state

System design and integration must ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all processes which

The [Function Group State](#page-6-3)s are determined and requested by the [State Man-](#page-6-5)

<span id="page-29-0"></span>**[SWS\_EM\_01107] Function Group name** d A unique name for each Function Group has to be defined in the Machine Manifest. The Execution Manager shall obtain the name of the Function Group from the Machine Manifest to set-

<span id="page-29-1"></span>**[SWS\_EM\_01108] Function Group State** d A [ModeDeclaration](#page-72-2) for each required [Function Group State](#page-6-3) has to be defined in the Machine Manifest. Each [Function Group State](#page-6-3) must be assignable to a specific Function Group. The Execution Manager shall obtain the [Function Group State](#page-6-3)s from the Ma-

<span id="page-29-2"></span>**[SWS\_EM\_01109] State References** d Each instance of an Application Executable shall reference in its Application Manifest one or more [Function](#page-6-3) [Group State](#page-6-3)s of the same or of different Function Groups and/or one or several [Machine State](#page-6-2)s. c*[\(RS\\_EM\\_00101\)](#page-11-2)* In the event of a misconfigured system, the Execution Manager shall not start an instance which does not reference at least

**[SWS\_EM\_01110] Off States** d Each Function Group has an Off State which shall be used as default [Function Group State](#page-6-3), if no other state is requested.

<span id="page-29-4"></span>**[SWS\_EM\_01111] No reference to Off State** d The Off [Function Group State](#page-6-3)s

<span id="page-29-5"></span>**[SWS\_EM\_01112] StartupConfig** d Application Executable instances reference in their Application Manifest the states in which they want to be executed. A state can be a [Function Group State](#page-6-3) or a [Machine State](#page-6-2). If an Application Executable instance references [Function Group State](#page-6-3)s which belong to more than one Function Group, or if it references both [Machine State](#page-6-2)s and [Func](#page-6-3)[tion Group State](#page-6-3)s, then only one startup configuration ([StartupConfig](#page-73-2)) shall

This restriction prevents undefined behaviour, because if an Application Executable instance references states of different Function Groups, which can be active simultaneously, the used startup configurations would depend on the sequence of the referenced [Function Group State](#page-6-3)s, if different startup configurations were used. Process **E** in Figure [7.6](#page-28-0) is an example for such an Application Executable

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

shall not be referenced in any Application Manifest. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

be configured, which is then valid for all referenced states. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

transition and starts again, using a different startup configuration.

[ager](#page-6-5), see [7.5.5.1.](#page-30-1) For details on state change management see [7.5.6.](#page-34-0)

up the Function Group specific state management. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

reference simultaneously active States must be considered.

chine Manifest. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-29-3"></span>one State.

instance.

30 of 75

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

If different startup configurations are needed for different Function Groups, then one or more instances of the same Application Executable can be configured

The Execution Manager provides operative mechanisms and interfaces to control the actual set of running Applications, depending on the current [Machine State](#page-6-2) and [Function Group State](#page-6-3)s. The decision of State changes is fully given to the

The [State Manager](#page-6-5) is here the central point where all Applications refer to, for retrieving the current and requesting new [Machine State](#page-6-2)s and [Function Group](#page-6-3)

The [State Manager](#page-6-5) arbitrates [Machine State](#page-6-2) and [Function Group State](#page-6-3)

The [State Manager](#page-6-5) functionality is highly system dependent and OEM specific, and AUTOSAR decided against specifying functionality like the Classic Platforms B-

However, AUTOSAR specifies some interfaces of the [State Manager](#page-6-5), so all application which might request states (see above) are portable between machines with different [State Manager](#page-6-5) implementations. Also, all [State Manager](#page-6-5) implementations shall use the StateClient API, so the same [State Manager](#page-6-5) can be reused

**[SWS\_EM\_01056] State Manager** d Each unconfigured Adaptive Platform (unconfigured meaning that the platform contains the functional clusters of the Adaptive Platform Foundation and the Adaptive Platform Services, but is not yet configured as a Machine, i.e. as an instance of the Adaptive Platform) shall contain an Application, called [State Manager](#page-6-5), that provides a standardized ara::com StateManager interface, so all applications can request and retrieve [Machine State](#page-6-2)s and [Function Group State](#page-6-3)s, and that uses the [StateClient::GetState](#page-64-7) and [StateClient::SetState](#page-65-7) APIs to set and get [Machine State](#page-6-2)s and [Function](#page-6-3) [Group State](#page-6-3)s from the Execution Manager. State requests and inquieries are routed through this default [State Manager](#page-6-5) without any arbitration. It is expected, that this default [State Manager](#page-6-5) will be completely replaced by an OEM specific so-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• a vehicle state manager (possibly located on a different ECU)

• error management, e.g. the Platform Health Manager

per Function Group.

<span id="page-30-1"></span>**7.5.5.1 State Manager**

[State](#page-6-3)s.

[State Manager](#page-6-5) Application.

• dedicated applications

swM for the Adaptive Platform.

• diagnostics

<span id="page-30-2"></span>on different platforms.

31 of 75

change request, which are possibly issued by

<span id="page-30-0"></span>**7.5.5 State Management Architecture**

lution on configured machines, providing and using the same and possibly additional interfaces. The OEM specific [State Manager](#page-6-5) can be a user-level Application. c

• All users of the ara::com StateManager interface are technically portable between

• Using the ara::com StateManager interface over the network (e.g. by a central

• The OEM specific [State Manager](#page-6-5) implementation can arbitrate all state

• If application deliveries use different names for Function Groups or [Func](#page-6-3)[tion Group State](#page-6-3)s, the names can be mapped accordingly in the OEM specific [State Manager](#page-6-5) before issuing state change requests to the Execution Manager, or when delivering state information back to applications. This way, the application implementation does not need to be adapted for each system environment. Manifest contents can be adapted accordingly at integration time.

An overview of the interaction of the [State Manager](#page-6-5), the Execution Manager and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

different machines without changing the implementation.

change requests in any required way.

Applications is shown in Figure [7.7.](#page-32-0)

vehicle manager) is possible due to standardized interfaces.

*[\(RS\\_EM\\_00101\)](#page-11-2)*

Therefore,

32 of 75

<span id="page-32-0"></span>**Figure 7.7: State Manager Architecture**

Additional interfaces, e.g. to the Platform Health Manager, are not shown in this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

figure.

33 of 75

Figure [7.8](#page-33-1) shows a simplified example for the interaction between different states. One can see the state transitions of a Function Group and the Process and Application States of one application process which references one state of this Function Group, ignoring possible delays and dependencies if several processes are involved. The interaction is identical if the application process references a [Machine State](#page-6-2)

<span id="page-33-1"></span>**Figure 7.8: Interaction between states**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-33-0"></span>**7.5.5.2 State Interaction**

34 of 75

instead of a [Function Group State](#page-6-3).

<span id="page-34-1"></span>**[SWS\_EM\_01026] State change** d The [State Manager](#page-6-5) can request to change one or several [Function Group State](#page-6-3)s and/or the [Machine State](#page-6-2) from the Execution Manager via the [StateClient::SetState](#page-65-7) API. The state change request shall lead to state transitions and hereof a state change to the requested [Machine](#page-6-2)

[Machine State](#page-6-2) and [Function Group State](#page-6-3) changes can be requested individually or in parallel by the [State Manager](#page-6-5). However, the following restriction applies to avoid undefined behaviour while the state transitions are performed by the Execution

**[SWS\_EM\_01034] Deny State change request** d The Execution Manager shall deny State change requests, that are received before all previously requested [Ma](#page-6-2)[chine State](#page-6-2) and/or [Function Group State](#page-6-3) transitions are completed. If a request is denied, the Execution Manager shall return an error code to the requester.

<span id="page-34-2"></span>**[SWS\_EM\_01028] GetState API** d The Execution Manager shall provide the interface [StateClient::GetState](#page-64-7) to retrieve the current [Machine State](#page-6-2) or a [Func-](#page-6-3)

means that an instance of an Application Executable (i.e. a *Process*) has in its Application Manifest an aggregation from the Executables [Process](#page-72-0) containing a [ModeDependentStartupConfig](#page-72-1) in the role [Process](#page-72-0).[modeDependentStar](#page-73-0)[tupConfig](#page-73-0) with an instanceRef to a [ModeDeclaration](#page-72-2) in the role [ModeDepen-](#page-72-1)

*CurrentStates* is the collection of the [Function Group State](#page-6-3)s of all configured Function Groups and the [Machine State](#page-6-2) at the time before one or several paral-

*RequestedStates* is the collection of the [Function Group State](#page-6-3)s of all configured Function Groups and the [Machine State](#page-6-2) at the time when one or several parallel

A *SingleReferenceProcess* references in its Application Manifest either [Ma](#page-6-2)[chine State](#page-6-2)s or states of one Function Group only. In Figure [7.6](#page-28-0) this would

A *MultiReferenceProcess* references in its Application Manifest more than one type of states, e.g. [Machine State](#page-6-2)s and [Function Group State](#page-6-3)s, or states of more than one Function Group. In Figure [7.6](#page-28-0) this would apply to process **E**. As

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[dentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to that *State*.

A *State* can be a [Machine State](#page-6-2) or a [Function Group State](#page-6-3).

[State](#page-6-2) and/or [Function Group State](#page-6-3)s. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-34-0"></span>**7.5.6 State Change**

<span id="page-34-3"></span>Manager:

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

[tion Group State](#page-6-3). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

In the following requirement, the term

"the *Process* references a *State*"

lel State Transitions start.

35 of 75

State Transitions are finished.

apply to all processes except process **E**.

stated in [\[SWS\\_EM\\_01112\]](#page-29-5), different startup configurations are not permitted in this

• has a Process State different than [Idle or Terminated]

• has different aggregated [StartupOption](#page-73-1)s in the role [StartupConfig](#page-73-2).[s](#page-73-5)[tartupOption](#page-73-5), referenced by the [ModeDependentStartupConfig](#page-72-1)s in

**–** with an instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDepen](#page-72-1)[dentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to the referenced

**–** with an instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDepen](#page-72-1)[dentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to the referenced

the role [ModeDependentStartupConfig](#page-72-1).[startupConfig](#page-72-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-35-0"></span>case.

[

and

and

and

and

*CurrentState*

*RequestedState*.

For each *MultiReferenceProcess*, that

• references at least one of the *CurrentStates*

• references none of the *RequestedStates*

and

] or [

],

[

36 of 75

and

and

**[SWS\_EM\_01060] State change behavior** d

1. For each *SingleReferenceProcess*, that

• references exactly one of the *CurrentStates*

• references none of the *RequestedStates*

• references exactly one of the *CurrentStates*

• references exactly one of the *RequestedStates*

and

of section [7.4](#page-17-0) apply.

the [Execution Management](#page-6-1):

appropriate recovery actions.

parameter in the Application Manifest.

• references none of the *CurrentStates*

• references exactly one of the *RequestedStates*

• references exactly one of the *CurrentStates*

• references exactly one of the *RequestedStates*

• has a Process State that is [Idle or Terminated]

3. For each *SingleReferenceProcess*, that

],

[

and

and

and

and

*CurrentState*

] or [

37 of 75

• has a Process State different than [Idle or Terminated]

the Executable [Process](#page-72-0) shall be shutdown. For shutdown the requirements

• The Platform Health Manager is notified about the timeout to initiate

• The timeout condition is reported back to the [State Manager](#page-6-5) (as initiator of the state change) to notify that the state change cannot be fulfilled.

The default value of the Application termination timeout shall be defined by the system integrator in the Machine Manifest. This value may be overwritten for individual application by defining the Application termination timeout

• has different aggregated [StartupOption](#page-73-1)s in the role [StartupConfig](#page-73-2).[s](#page-73-5)[tartupOption](#page-73-5), referenced by the [ModeDependentStartupConfig](#page-72-1)s in

**–** with an instanceRef to the [ModeDeclaration](#page-72-2) in the role [ModeDepen](#page-72-1)[dentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to the referenced

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the role [ModeDependentStartupConfig](#page-72-1).[startupConfig](#page-72-4)

— AUTOSAR CONFIDENTIAL —

2. Wait until Process State of all affected Processes is Idle or Terminated. The Execution Manager shall monitor the time required by the applications to terminate. In case of a timeout the following set of actions shall be performed by

**–** and with an instanceRef to the [ModeDeclaration](#page-72-2) in the role [Mod](#page-72-1)[eDependentStartupConfig](#page-72-1).[machineMode](#page-72-3) that belongs to the ref-

and

],

[

],

apply.

change.

c*[\(RS\\_EM\\_00101\)](#page-11-2)*

38 of 75

and

and

Running state.

[cution Management](#page-6-1):

appropriate recovery actions.

the Application Manifest.

and

erenced *RequestedState*.

• references none of the *CurrentStates*

• references at least one of the *RequestedStates*

• has a Process State that is [Idle or Terminated]

the Executable shall be started. For startup the requirements of section [7.4](#page-17-0)

4. Wait until Process State of all affected Processes is Running. The Execution Manager shall monitor the time required by the Processes to reach the

5. In case the applications report the Running state within the defined timeout interval, a confirmation of the state change shall be sent to the initiator of the state

6. In case of a timeout the following set of actions shall be performed by the [Exe-](#page-6-1)

• The Platform Health Manager is notified about the timeout to initiate

• The timeout condition is reported back to the [State Manager](#page-6-5) (as initiator of the state change) to notify that the state change cannot be fulfilled.

The default value of the Application startupt timeout shall be defined by the system integrator in the Machine Manifest. This value may be overwritten for individual application by defining the Application startup timeout parameter in

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

For each *MultiReferenceProcess*, that

<span id="page-38-0"></span>**7.6 Application Recovery Actions**

The [Execution Management](#page-6-1) is responsible for the state dependent management of Application start/stop, so it has to have the special right to start and stop Applications. The Platform Health Management monitors Applications and could trigger a Recovery Action in case any Application behaves not within the

The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the

<span id="page-38-3"></span>**[SWS\_EM\_01016] RestartProcess API** d The [Execution Management](#page-6-1) shall provide functional cluster internal interfaces to restart a specific [Process](#page-72-0) on the request

<span id="page-38-6"></span>**[SWS\_EM\_01062] RestartProcess behaviour** d The [Execution Management](#page-6-1) shall restart a specific [Process](#page-72-0) on the request from the Platform Health Management with the exact same [startupConfig](#page-72-4) of the [modeDependentStartupConfig](#page-73-0) that

<span id="page-38-4"></span>**[SWS\_EM\_01018] OverrideState API** d The [Execution Management](#page-6-1) shall provide functional cluster internal interfaces to force the [Execution Management](#page-6-1) to switch to specific [Function Group State](#page-6-3)s and/or to a specific [Machine State](#page-6-2)

<span id="page-38-5"></span>**[SWS\_EM\_01061] OverrideState API interrupt** dA call of the OverrideState API shall stop any currently "ongoing" state change and process the "override" state change.c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

on the request from the Platform Health Management. c*[\(RS\\_EM\\_00013\)](#page-10-5)*

An example for this API is [RecoveryActionClient::OverrideState](#page-68-3).

An example for this API is [RecoveryActionClient::RestartProcess](#page-68-2).

from the Platform Health Management. c*[\(RS\\_EM\\_00013\)](#page-10-5)*

belongs to the to be restarted [Process](#page-72-0). c*[\(RS\\_EM\\_00013\)](#page-10-5)*

<span id="page-38-1"></span>**7.6.1 Overview**

specified parameters.

*[\(RS\\_EM\\_00013\)](#page-10-5)*

39 of 75

Application Manifest.

<span id="page-38-2"></span>**7.6.2 Recovery Actions Interfaces**

<span id="page-39-0"></span>**7.6.3 Integrated in the Execution Management**

**Figure 7.9: Adaptive Platform - Recovery Action Architecture**

This chapter deals with configuration and monitoring of resources and how this relates

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-39-1"></span>**7.7 Resources and Deterministic Execution**

to deterministic execution.

40 of 75

Adaptive Platform cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly depends on the used Operating System. Also, some mechanisms that could be standardized will not yet be

In this section we give an overview on resource assignment to instances of Application

Other resources like persistent storage or I/O usage are also be relevant, but will not be evaluated further in this document, which focuses on Execution Management.

The Application developer should know how much memory (RAM) and computing resources the Executable instances need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the pre-integration stage of the Application Manifest) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific task, e.g.

However, the exact requirements may depend on the specific use case, e.g.

In general, we need to distinguish between two resource demand values:

its Running state and perform its basic functionality.

exceeded at any time, otherwise an error can be assumed.

— AUTOSAR CONFIDENTIAL —

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

**–** Minimum resources, which need to be guaranteed so the process can reach

**–** Maximum resources, which might be temporarily needed and shall not be

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-40-0"></span>**7.7.1 Introduction**

defined in this release.

• CPU time

• Integrator

41 of 75

<span id="page-40-1"></span>**7.7.1.1 Resource Configuration**

• Application Developer

Executables, i.e. processes. The main resources are:

• RAM (e.g. for code, data, thread stacks, heap)

The following stakeholders are involved in resource management:

cycle time, will usually also be configured here.

might vary within a range.

to be considered here.

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the processes to be configured. The integrator must assign available resources to the applications which can be active at the same time, which is closely related to State Management configuration, see section [7.5.](#page-23-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running processes, assuming they are actually used by the processes, several steps have

**–** Assignment of resource criticality to processes, depending on safety and functional requirements and on the need for Deterministic Execution (see

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of processes with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical processes might not. For details see section

**–** If the summarized maximum RAM needs of all processes, which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical processes cannot just be removed without compromising the process. However, it must be ensured that processes with high criticality have ready access to their maximum resources at any time, while lower criticality processes need

to share the remaining resources. For details see [7.7.2.2.](#page-46-0)

In this release, Adaptive Platform provides means to configure "ResourceGroups". One or several processes can be assigned to one of the configured Resource-Groups. Each Adaptive Application must be assigned to one ResourceGroup.

As far as technically possible, the resources which are actually used by a process should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.7.2.1.](#page-45-1) For RAM monitoring see [7.7.2.2.](#page-46-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) with are

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

to be considered:

[7.7.1.3\)](#page-42-0).

[7.7.2.1.](#page-45-1)

For details see [7.7.2.](#page-45-0)

42 of 75

<span id="page-41-0"></span>**7.7.1.2 Resource Monitoring**

provided by Platform Health Management.

Resource monitoring can serve several purposes, e.g.

group of processes.

• Detection of misbehaviour of the monitored process to initiate appropriate recovery actions, like process restart or state change, to maintain the provided

• Protection of other parts of the system by isolating the erroneous processes from

• The resource limit violation or deadline miss is considered a failure and recovery actions may need to be initiated. Therefore the specific violation gets reported to the Platform Health Management, which then starts recovery actions which have been configured beforehand. This will be the standard option for deterministic

• For processes without hard deadlines, resource violations sometimes can be mitigated without dedicated error recovery actions, e.g. by interrupting execution

• If the OS provides a way to limit resource consumption of a process or a group of processes by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed processes. When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in Adap-

In real-time systems, deterministic execution means in general, that for a given set of input data a calculation always produces consistent output within a bounded time, i.e.

In our case the term "calculation" can apply to execution of a thread, a process, or a group of processes. The calculation can be event-driven or cyclic, i.e. time-driven.

Determinism must be distinguished from other non-functional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines the behavior in the absence of

• Time Determinism: The results of the calculation are guaranteed to be available

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

We can distinguish between different types of determinism:

For processes which are attempting to exceed their configured maximum resource

functionality and guarantee functional safety.

unaffected ones to avoid resource shortage.

subsystems (see [7.7.1.3\)](#page-42-0).

tive Platform.

the behavior is reproducible.

errors.

43 of 75

<span id="page-42-0"></span>**7.7.1.3 Deterministic Execution**

before a given deadline.

and continue at a later point in time.

needs (see [7.7.1.1\)](#page-40-1), one of the following alternatives is valid:

• Data Determinism: The results only depend on the input data and are repro-

Deterministic behavior is in particular important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

This list exemplifies some expected use cases of the Adaptive Platform where

• High Performance Computing (HPC) demands can only be met by non

• Most likely no such microprocessor available for ASIL above B, at least for the

• Additional system-level safety mechanisms required to support ASIL C / D functions, e.g. software lockstep concepts. Please find more on software lockstep in

• Fully-deterministic processing must be supported for software lockstep concepts

• To meet HPC demands, highly predictable and reliable multi-threading must be

• Deterministic processing is important for integration/modeling/simulation

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve Time Determinism, sufficient and guaranteed resources (computing time, memory, service response times etc.) must be assigned to the soft-

The resources must be guaranteed at any time. Best-effort processes can request guaranteed minimum resources for base functionality, and additionally can have maximum resources specified for monitoring. If Time Determinism is requested, minimum

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this must be treated as an error and recovery actions must be initiated because the deterministic behavior is broken. In non deterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can be toler-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and maximum resources are identical and must be guaranteed at any time.

ated and mitigated without dedicated error management.

• Safety goals for Highly Automated Driving (HAD) systems up to ASIL D

automotive-grade, e.g. consumer electronics (CE), microprocessors

ducible, assuming a given initial internal state.

depends on the system and on the safety goals.

such determinism is required:

[7.7.1.3.2](#page-44-0)

supported

44 of 75

<span id="page-43-0"></span>**7.7.1.3.1 Time Determinism**

ware entities that perform the calculation.

parts relevant to the design

• Full Determinism: Combination of Time and Data Determinism.

Fully-Deterministic behavior requires in addition Data Determinism (see below), how-

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results are always exactly the

A common approach to verify Data determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent ; Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

In this release we restrict ourselves on supporting Full Deterministic behaviour within one process. Determinism in a cluster of processes on one or even several machines needs extensions of the Communication Management, which have not been discussed

Non-deterministic behavior can have many reasons, for example insufficient resources, accessing data which can be changed by other parts of the system at random times while the calculation is running, or process internal parallel execution on multiple cores, where parallel threads read or write the same data. The order in which the threads access such data will affect the result, which makes it non-deterministic ("race condition").

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculation, sporadic unrelated events, race conditions, etc., i.e. it always produces the same result

• The deterministic subsystem shows the same behaviour on each platform which satisfies the performance and resource needs in each environment of unrelated

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

To provide full determinism for a subsystem has the following advantages:

applications. This includes development and simulation platforms.

same, assuming the same initial internal state. More on this in section [7.8.](#page-48-0)

ever in many use cases Time Determinism is sufficient.

<span id="page-44-0"></span>**7.7.1.3.2 Data Determinism**

requiring the use of extra hardware.

**7.7.1.3.3 Full Determinism**

and specified yet.

within a given time.

45 of 75

Determinism must be guaranteed.

• Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem

• Execution of the deterministic subsystem can be replicated and results can be

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a process by its threads. However, several mechanisms may be available to restrict or configure the scope of execution of these threads. These

• Core affinity, restricting a given thread to one or a set of cores in the system

• Scheduling policy, restricting a given thread and possibly threads inheriting the attributes, to compete in a certain way for CPU time (e.g. SCHED\_RR or

• Scheduling group, restricting a thread to share CPU time with other threads in

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. Note that while the aim is to limit CPU time for a process,

Currently available POSIX-compliant Operating Systems offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to be configured individually, depending on the chosen OS. Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the Adaptive Platform to enforce a particular scheduling

• Selection of an OS which can support the expected use cases for this platform,

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

is deployed on and don't need to be repeated.

compared, e.g. for software lockstep concepts.

<span id="page-45-0"></span>**7.7.2 Resource configuration and monitoring**

maximum resource needs are guaranteed.

<span id="page-45-1"></span>**7.7.2.1 CPU usage**

mechanisms include:

SCHED\_FIFO)

the same group.

46 of 75

scheduling policies apply to threads.

strategy for an entire process, but only for its first thread.

The following elements can influence process and thread scheduling:

e.g. regarding isolation, performance, and determinism.

• Configuration of ResourceGroups in the Machine Manifest

• POSIX API calls and using C++ libraries from within the Application source

• Application Executable instance specific configuration at integration time in Ap-

• [Execution Management](#page-6-1) converts the execution requirements of the processes, as configured in the manifests, into a vendor-specific OS configuration.

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as error, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for deterministic and best-effort subsystems. In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture where monitoring is a voluntary, configured

To render a function, a process requires the availability of some amount of memory for its usage (mainly code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and provide them to other processes when the memory is no longer used. While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a range of memory that was previously unused must now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the process under scope, to make it available to other processes. This is

The [Execution Management](#page-6-1) should ensure that the entire memory range that deterministic Applications may be using is available at the start and for the whole

In order to provide sufficient memory at the beginning of the execution of an Adaptive

• Memory quota (used for mapping new threads or creating kernel resources)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Application, the following properties need to be defined for each Application:

Applications not configured to be deterministic may be mapped on-demand.

• Whether the Application should be fully mapped at startup

code.

property.

47 of 75

plication Manifests.

<span id="page-46-0"></span>**7.7.2.2 Memory Budget and Monitoring**

detrimental to an overall system determinism.

• Process heap (used for malloc())

duration of the respective Application execution.

In order to further control resource usage, the following properties are also configurable

Note that while the [Execution Management](#page-6-1) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the Applica-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

for the first thread of the process:

• Stack size

48 of 75

• Scheduling policy (SCHED\_RR, SCHED\_FIFO)

tion itself to properly configure secondary threads.

<span id="page-48-0"></span>**7.8 Deterministic Redundant Execution**

<span id="page-48-1"></span>**7.8.1 Redundant Execution Overview**

**–** appropriate scheduling policies

action in case of violation

• Support for recurring (e.g. cyclic) execution

Details on wait\_for\_next\_activation() see below.

execution with sufficient isolation:

we need:

cause failures.

*[\(RS\\_EM\\_00008\)](#page-10-6)*

• Data Determinism

49 of 75

solutions.

releases.

As stated in [7.7.1.3,](#page-42-0) some typical future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specifiy mechanisms which support deterministic multithreading to build high performance software lockstep

Formal API definitions and configuration parameters will be provided in a later release. Also, the concept of redundant execution might be extended in general in upcomming

The Adaptive Platform needs to provide some mechanisms to support redundant

To ensure that execution of a given execution unit is finished at a given deadline

**–** deadline monitoring, execution budget monitoring and appropriate recovery

<span id="page-48-2"></span>• Disjoint core assignment (pinning) of redundant processes to reduce common

**[SWS\_EM\_01201] Core Binding** d [Execution Management](#page-6-1) shall consider assignment of one or several cores to to be used for execution of the threads of an Executable instance (or alternatively exclusion of one or several cores) as configured in the Application Manifest, see [TPS\_MANI\_03148]. c

For redundant execution, execution behaviour and its budget (activation timing, computing time, computing resources) must be explicitly visible for [Execution](#page-6-1) [Management](#page-6-1). The activation behavior can be realized by the [Execution Man](#page-6-1)[agement](#page-6-1) together with the Communication Management as required by the safety concept and specified in the manifests. [Execution Management](#page-6-1) shall provide an API to support recurring execution (wait\_for\_next\_activation()

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Real-Time Execution (Time Determinism), see [7.7.1.3.1](#page-43-0)

**–** multithreading to meet high performance demand

For each execution of a given execution unit the calculated results only depend on the input data and its initial internal state, and are reproducible, i.e. the same input data always produce the same output data. In case of restart of one of a set of redundant execution units, e.g. for error recovery, the internal states (i.e. internal memory) need to be resynchronized. To do so, both redundant execution

Remark: common HAD algorithms use particle filters which require random numbers! Therefore random number seeds need to be considered part of the input

For Data Determinism, parallel "worker" threads within a process should satisfy

**–** no locks and synchronization points except common joins for all worker

Other, more complex solutions might be possible, but they increase com-

**–** worker threads can be executed in parallel or sequentially in any order be-

For the cyclic behaviour of the worker threads, the [Execution Manage](#page-6-1)[ment](#page-6-1) uses a deterministic and unique pseudo random number concept. "Deterministic" means, that the provided random numbers are identical for

[Execution Management](#page-6-1) must return deterministic timestamps that represent the moment in time when the current cycle was activated and when the next cycle will be activated. Subsequent calls inside a cycle will always return the same value. The timestamps are identical for processes which

[Execution Management](#page-6-1) shall provide an API to access a deterministic threadpool, including "deterministic" input data (e.g. pseudo random number generator, timestamps) to be used within the process execution cycle, including the worker threads. If the number of required parallel worker threads exceeds the number of threads in the deterministic thread-pool (number to be fixed at integration time), [Execution Management](#page-6-1) can use the threads of the pool several times sequen-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tially, which shall be transparent to the user of the thread-pool.

**–** no exchange of data between worker threads (no communication)

units, i.e. processes, might need to be re-initialized.

plexity, reduce utilization, and are error-prone.

tween common joins (unrestricted interleaving)

**–** Deterministic pseudo random number generators

processes which are executed redundantly.

**–** Deterministic timestamps

are executed redundantly.

50 of 75

data.

• Support for multithreading

**–** avoid race conditions

certain properties:

threads.

The thread-pool is triggered by the main-thread of the process in a sequential order. There is no parallelism between the main-thread and the thread-pool.

A more generic thread-pool as part of a C++ library might be specified later as

Figure [7.10](#page-51-1) shows an example for a possible lockstep architecture. Within a process,

Execution is triggered from outside the process by the [Execution Management](#page-6-1), depending on received data or events. Details on how to configure services that will

The workload can be deployed to independent parallel threads, which are not allowed to exchange any information while they are running, i.e. they don't access data which can be altered by other threads to avoid race conditions. The threads can physically run in parallel or sequentially in any order. [Execution Management](#page-6-1) will provide additional input like random numbers and timestamps. At the end of the execution

A second, redundant process gets the same input data and produces (in the absence of errors) the same result, due to full deterministic execution. An independent infrastructure, which will for now not be specified by AUTOSAR, provides the same input data for the redundant processes, triggers execution, and compares the results to detect failures (e.g. transient core errors due to radiation) in one of the redundant processes. This infrastructure layer can span over multiple hardware instances. Therefore, the infrastructure middleware will have to provide abstraction of the application deployment

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

part of the Operating System Interface.

<span id="page-50-0"></span>**7.8.2 Redundant Execution Example**

all input data is available when execution starts.

cycle, the process waits for the next activation.

on the actual hardware.

51 of 75

trigger the execution will be provided in a later release.

<span id="page-51-1"></span>**Figure 7.10: Redundant Execution**

[Execution Management](#page-6-1) provides an API for synchronized start of the redundant execution, and a deterministic thread-pool, including synchronized random number

**–** middleware consistence (deterministic data consistency guaranteed on cy-

**–** deterministic worker thread-pool with deterministic pseudo random genera-

**–** The thread-pool is modeled as part of the [Execution Management](#page-6-1) to guarantee the deterministic behavior that includes the incorporation in the "wait\_for\_next\_activation()"-cycle were the seeds for the pseudo random

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

Please note that content of this chapter is preliminary and subject to change.

generation and timestamps.

<span id="page-51-0"></span>**7.8.3 Redundant Execution Details**

API extension: Cyclic behaviour and worker threads:

**–** cyclic deterministic timing

generation are provided.

cle activation)

tion

52 of 75

• A thread-pool class (DeterministicSubset) provides:

**–** The implementation and size of the thread-pool is hidden from the user. The

Integrator decides about the size and the implementation.

timer events. Details are not in the scope of AUTOSAR).

<sup>1</sup> CycleCmd wait\_for\_next\_activation();

cally by the class-library.

container);

• Cycle timestamps

value.

53 of 75

same value.

<sup>2</sup> public:

• Example worker thread runnable:

value\_type, MyWorker1> {

be guaranteed to be deterministically consistent.

This processes all workload using the worker threads.

<sup>1</sup> ARATimeStamp get\_next\_activation\_time();

container\_element, WorkerThread &t) {

<sup>1</sup> typedef [ARA timeformat (tbd)] ARATimeStamp; <sup>2</sup> ARATimeStamp get\_current\_activation\_time();

<sup>1</sup> enum CycleCmd { RUN , INIT, SERVICEDISCOVERY, ABORT};

may initiate a service discovery so that in total it is deterministic

<sup>1</sup> DeterministicSubset &deterministc\_subset = DeterministicSubset:: get\_cyclic\_behaviour\_and\_workerthreads(int max\_thread\_cnt);

• Cyclic deterministic timing is achieved by an [Execution Management](#page-6-1) controlled main loop which is triggered from the outside via Communication Management (e.g. by external units, events generated due to the arrival of data or a

To be deterministic, the Application may not do service discovery on its own. The [Execution Management](#page-6-1) together with Communication Management

this blocks and returns when the next cycle is activated by the [Execution Man](#page-6-1)[agement](#page-6-1). All input data as received via Communication Management must

• The deterministic thread-pool is used to process container elements, where each container represents a job to be computed. (e.g. based on POSIX threads.) The deterministic-distribution of the elements to individual workers is done automati-

<sup>1</sup> void workers\_run\_on\_container(Worker myrunable\_obj, Container &

This returns the timestamp that represents the moment in time when the current cycle was activated. Subsequent calls inside a cycle will always return the same

This returns the timestamp that represents the moment in time when the next cycle will be activated. Subsequent calls inside a cycle will always return the

<sup>1</sup> class MyWorker1 : public WorkerrunableBase<myContainer::

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<sup>3</sup> void worker\_runable(myContainer::value\_type &

int random\_number = t.random(); // get a unique and

int random(); // returns a deterministic pseudo-random

// the runtime triggers an INIT to the of the APP, e.g. after

} else if (DeterministicSubset::CycleCmd::SERVICEDISCOVERY ==

// the runtime is triggering service discovery, e.g. if a new

if (do\_update()) { // do all updates

do\_something\_with\_data(l\_topic, l\_samples, test\_container);

// do something with the data and e.g. prepare container for

deterministc\_subset.workers\_run\_on\_container(mw1, test\_container

// process all container-elements using the workers. This will

**–** There must not be any interaction between worker threads (e.g. no

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

l\_skeleton.m\_myEvent.Send(l\_topic); // deliver data

auto l\_samples = l\_proxy->m\_myEvent.Get(); // get data

 while (DeterministicSubset::CycleCmd::ABORT != (cyc\_cmd = deterministc\_subset.wait\_for\_next\_activation())) { if (DeterministicSubset::CycleCmd::INIT == cyc\_cmd) {

do\_servicediscovery(); // Discover new services

do\_servicediscovery(); // Discover new services

auto l\_topic = l\_skeleton.m\_myEvent.Allocate();

MyWorker1 mw1; // get the worker runnable

return when all elements are processed

Semaphores/Mutexes, no locking/blocking)

service is available or has disappeared

deterministic pseudo-random number

number that is unique for each worker

// this waits for the next trigger from EM

 } };

• Worker-thread object:

 ... };

• Example:

SOTA do\_init();

}

...

);

...

 } }

54 of 75

cyc\_cmd) {

// prepare delivery

parallel processing

• Worker-thread guidelines

Worker-threads must be deterministic

class WorkerThread {

Rationale: locking/blocking makes process runtime in-deterministic. Worker threads are meant for utilisation of runtime. If synchronization is needed an

**–** The result of the concurrent processing with worker threads must be deter-

∗ Alternative 1:The processing of an individual worker thread must not be

∗ Alternative 2: It must be guaranteed that, regardless of the scheduling

Rationale: Timing between individual threads is not guaranteed. The

of the threads, all results, are invariant of the timing/scheduling

**–** Individual worker threads must not access data that is influenced by other

Rationale: concurrent influencing of the same data will result in indetermi-

Operating System is scheduling threads individually.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

explicit join of all worker threads is necessary.

influenced by any other worker thread

ministic

workers.

55 of 75

nate results

<span id="page-55-0"></span>**7.9 Handling of Application Manifest**

The Application Manifest is created at integration time by the system integrator. It contains information provided by the Application developer, which has been adapted to the Machine-specific environment, and additional attributes and other mod-

An Application Manifest includes all information needed for deployment and installation of Application Executables onto an Adaptive Platform and execution of its instances (i.e. processes). The [Execution Management](#page-6-1) is responsible for parsing the content of the Application Manifests to perform integrity checks over the available data, to determine [Machine State](#page-6-2), [Function Group State](#page-6-3)s and startup dependencies, and to configure the Operating System accordingly at startup of

For more information regarding the Application Manifest specification please

To perform its necessary actions, the [Execution Management](#page-6-1) imposes a number of requirements on the content of the Application Manifest. This section serves as

The required dependency information is provided by the Application developer. It is adapted to the specific Machine environment at integration time and made available

The [Execution Management](#page-6-1) parses the information and uses it to build the startup sequence to ensure that the required antecedent Executable instances have reached a certain *Application State* before starting a dependent Executable in-

The set of static arguments required by an Application Executable can either be provided by the Application developer or specified at integration time. The integrator then makes the arguments available in the Application Manifest for use by [Execution Management](#page-6-1) when starting the Application Executable process.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-55-1"></span>**7.9.1 Overview**

el elements.

see [\[2\]](#page-7-5).

stance.

56 of 75

the Executable instances.

a reference for those requirements.

<span id="page-55-2"></span>**7.9.2 Application Dependency**

in the Application Manifest.

<span id="page-55-3"></span>**7.9.3 Application Arguments**

<span id="page-56-0"></span>**7.9.4 Machine State and Function Group State**

*[\(RS\\_EM\\_00101\)](#page-11-2)*

*[\(RS\\_EM\\_00010\)](#page-10-4)*

*[\(RS\\_EM\\_00002\)](#page-10-7)*

<span id="page-56-1"></span>**7.9.5 Scheduling Policy**

*[\(RS\\_EM\\_00002\)](#page-10-7)*

*[\(RS\\_EM\\_00002\)](#page-10-7)*

57 of 75

<span id="page-56-6"></span>valid.

<span id="page-56-7"></span>**[SWS\_EM\_01013] Machine State and Function Group State** d The [Execution](#page-6-1) [Management](#page-6-1) shall support the execution of specific instances of Application Executables depending on the current [Machine State](#page-6-2) and [Function Group](#page-6-3) [State](#page-6-3)s, based on information provided in the Application Manifests. c

Each instance of an Application Executable is assigned to one or several startup configurations ([StartupConfig](#page-73-2)), which each can define the startup behaviour in one or several [Machine State](#page-6-2)s and/or [Function Group State](#page-6-3)s. For details see [\[2\]](#page-7-5). By parsing this information from the Application Manifests, [Execution Man](#page-6-1)[agement](#page-6-1) can determine which processes need to be launched if a specific [Machine](#page-6-2) [State](#page-6-2) or [Function Group State](#page-6-3) is entered, and which startup parameters are

**[SWS\_EM\_01033] Application start-up configuration** d To enable an Application Executable to be launched in multiple [Machine State](#page-6-2)s, [Execution Man](#page-6-1)[agement](#page-6-1) shall be able to configure the Application start-up on every [Machine](#page-6-2) [State](#page-6-2) change based on information provided in the Application Manifest. c

<span id="page-56-2"></span>**[SWS\_EM\_01014] Scheduling policy** d [Execution Management](#page-6-1) shall support the configuration of the scheduling policy when lauching an instance of an Application Executable, based on information provided by the Application Manifest. c

For the detailed definitions of these policies, refer to [\[6\]](#page-7-9). Note, SCHED\_OTHER shall be treated as non-realtime scheduling policy, and actual behavior of the policy is implementation specific. It must not be assumed that the scheduling behavior is compatible between different Adaptive Platform implementations, except that it is a

• **[SWS\_EM\_01041] Scheduling FIFO** d The [Execution Management](#page-6-1) shall be able to configure FIFO scheduling using policy SCHED\_FIFO. c*[\(RS\\_EM\\_00002\)](#page-10-7)*

<span id="page-56-4"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin** d The [Execution Managemen](#page-6-1)[t](#page-6-1) shall be able to configure round-robin scheduling using policy SCHED\_RR. c

<span id="page-56-5"></span>• **[SWS\_EM\_01043] Scheduling Other** d The [Execution Management](#page-6-1) shall be able to configure non real-time scheduling using policy SCHED\_OTHER. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-56-3"></span>non-realtime scheduling policy in a given implementation.

<span id="page-57-2"></span>**[SWS\_EM\_01015] Scheduling priority** d [Execution Management](#page-6-1) shall support the configuration of a scheduling priority when lauching an instance of an Application Executable, based on information provided by the Application Manifest. c

The available priority range and actual meaning of the scheduling priority depends on

**[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR** d For SCHED\_FIFO ([\[SWS\\_EM\\_01041\]](#page-56-3)) and SCHED\_RR ([\[SWS\\_EM\\_01042\]](#page-56-4)), an integer between 1 (lowest priority) and 32 (highest priority) shall be used. c*[\(RS\\_EM\\_00002\)](#page-10-7)*

<span id="page-57-4"></span>**[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER** d For the non realtime policy SCHED\_OTHER ([\[SWS\\_EM\\_01043\]](#page-56-5)) the scheduling priority shall always be

<span id="page-57-5"></span>**[SWS\_EM\_01017] Application Binary Name** d The [Execution Management](#page-6-1) shall obtain the name of the Application Executable from the Application Mani-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-57-0"></span>**7.9.6 Scheduling Priority**

<span id="page-57-3"></span>the selected scheduling policy.

zero. c*[\(RS\\_EM\\_00002\)](#page-10-7)*

fest. c*[\(RS\\_EM\\_00012\)](#page-10-3)*

58 of 75

<span id="page-57-1"></span>**7.9.7 Application Binary Name**

*[\(RS\\_EM\\_00002\)](#page-10-7)*

<span id="page-58-0"></span>**8 API specification**

<span id="page-58-10"></span>*Name:* ApplicationState

}; **Header file:** application\_client.hpp

<span id="page-58-3"></span>**8.1.2 ApplicationReturnType**

}; **Header file:** application\_client.hpp

<span id="page-58-4"></span>**8.1.3 StateReturnType**

59 of 75

<span id="page-58-13"></span>*Name:* StateReturnType

*Type:* Scoped Enumeration of uint8\_t

<span id="page-58-11"></span>*Name:* ApplicationReturnType

*Type:* Scoped Enumeration of uint8\_t

kRunning = 0, kTerminating = 1

ation [ApplicationState](#page-58-7).c*[\(RS\\_EM\\_00103\)](#page-11-0)*

*Type:* Scoped Enumeration of uint8\_t

kSuccess = 0, kGeneralError = 1

*Range:* kRunning 0 --

*Range:* kSuccess 0 --

*Syntax:* enum class ApplicationReturnType : uint8\_t {

*Description:* Defines the error codes for ApplicationClient operations.

*Range:* kSuccess 0 --

enumeration [ApplicationReturnType](#page-58-12).c*[\(RS\\_EM\\_00101\)](#page-11-2)*

*Syntax:* enum class ApplicationState : uint8\_t {

*Description:* Defines the states of an Application (see [7.5.2\)](#page-23-2).

<span id="page-58-9"></span><span id="page-58-8"></span><span id="page-58-7"></span>kTerminating 1 --

<span id="page-58-12"></span>**Table 8.1: ApplicationState**

<span id="page-58-6"></span>**[SWS\_EM\_02000] ApplicationState Enumeration** d[Table](#page-58-10) [8.1](#page-58-10) describes the enumer-

<span id="page-58-16"></span><span id="page-58-15"></span>kGeneralError 1 --

**Table 8.2: ApplicationReturnType**

<span id="page-58-5"></span>**[SWS\_EM\_02070] ApplicationReturnType Enumeration** d[Table](#page-58-11) [8.2](#page-58-11) describes the

<span id="page-58-18"></span><span id="page-58-17"></span>kBusy 1 - kGeneralError 2 --

— AUTOSAR CONFIDENTIAL —

<span id="page-58-19"></span><span id="page-58-14"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-58-1"></span>**8.1 Type definitions**

<span id="page-58-2"></span>**8.1.1 ApplicationState**

*Syntax:* enum class StateReturnType : uint8\_t {

*Description:* Defines the error codes for [Machine State](#page-6-2) operations.

*Range:* kSuccess 0 --

*Syntax:* enum class RecoveryActionReturnType : uint8\_t {

[Table](#page-59-3) [8.4](#page-59-3) describes the enumeration [RecoveryActionReturnType](#page-59-4).

*Description:* Defines the error codes for Recovery Action operations.

<span id="page-59-4"></span>**Table 8.3: StateReturnType**

<span id="page-59-2"></span>**[SWS\_EM\_02005] StateReturnType Enumeration** d[Table](#page-58-13) [8.3](#page-58-13) describes the enumer-

<span id="page-59-8"></span><span id="page-59-7"></span>kGeneralError 1 --

**Table 8.4: RecoveryActionReturnType**

*Range:* kHardReset 0 This value identifies a "hard reset" condition which

battery).

— AUTOSAR CONFIDENTIAL —

kSoftReset 1 This value identifies a "soft reset" condition, which

kKeyOffOnreset 2 This value identifies a condition similar to the driver

<span id="page-59-6"></span>simulates the power-on / start-up sequence typically performed after a server has been

causes the server to immediately restart the

application program if applicable.

previously disconnected from its power supply (i.e.

turning the ignition key off and back on. This reset condition should simulate a key-off-on sequence (i.e. interrupting the switched power supply).

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kSuccess = 0, kBusy = 1,

ation [StateReturnType](#page-58-14).c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-59-3"></span>*Name:* RecoveryActionReturnType *Type:* Scoped Enumeration of uint8\_t

> kSuccess = 0, kGeneralError = 1

*Type:* Scoped Enumeration of uint8\_t

<span id="page-59-0"></span>**8.1.4 RecoveryActionReturnType**

}; **Header file:** not specified

<span id="page-59-1"></span>**8.1.5 ResetCause**

60 of 75

<span id="page-59-5"></span>*Name:* ResetCause

}; **Header file:** state\_client.hpp

kGeneralError = 2

ignition powered but battery powered only.

<span id="page-60-6"></span>In case the underlying IPC mechanism fails.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Management](#page-6-1)s communication channel (e.g. POSIX FIFO) for reporting the application state. Each Application shall create an instance of

ready for wake-up (battery powered)

Therefore a shutdown forces the sleep mode rather than a power off. Sleep means power off but still

kRapidPowerShutdown 3 This subfunction applies to ECUs which are not

**Table 8.5: ResetCause**

<span id="page-60-5"></span>**[SWS\_EM\_02041] ResetCause Enumeration** d[Table](#page-59-5) [8.5](#page-59-5) describes the enumeration

The Application State API provides the functionality for an Application to report its

**[SWS\_EM\_02001]** d The ApplicationClient class shall be declared in the

<span id="page-60-4"></span>**[SWS\_EM\_02071]** d An application shall not create more than a single instance of the

*Description:* Creates an instance of [ApplicationClient](#page-60-6) which opens the [Execution](#page-6-1)

**Table 8.6: ApplicationClient::ApplicationClient**

— AUTOSAR CONFIDENTIAL —

this class to report its state.

*Syntax:* enum class ResetCause : uint8\_t {

*Description:* Defines the reset cause used by diagnostic services.

application\_client.hpp header file. c*[\(RS\\_EM\\_00103\)](#page-11-0)*

kHardReset = 0, kSoftReset = 1, kKeyOffOnreset = 2, kRapidPowerShutdown = 3

}; **Header file:** application\_client.hpp

[ResetCause](#page-59-6).c*[\(RS\\_EM\\_00110\)](#page-11-3)*

<span id="page-60-1"></span>**8.2.1 ApplicationClient class**

<span id="page-60-3"></span>state to the [Execution Management](#page-6-1).

ApplicationClient class. c*[\(RS\\_EM\\_00103\)](#page-11-0)*

<span id="page-60-2"></span>**8.2.1.1 ApplicationClient::ApplicationClient**

*Syntax:* ApplicationClient();

**Exceptions:** Implementation specific

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

61 of 75

<span id="page-60-7"></span>*Service name:* ApplicationClient::ApplicationClient

<span id="page-60-0"></span>**8.2 Class definitions**

<span id="page-61-5"></span>**[SWS\_EM\_02030] ApplicationClient::ApplicationClient API** d[Table](#page-60-7) [8.6](#page-60-7) describes

the interface [ApplicationClient::ApplicationClient](#page-60-6).c*[\(RS\\_EM\\_00103\)](#page-11-0)*

*Description:* ~ApplicationClient deletes the ApplicationClient instance.

*Syntax:* ApplicationReturnType ReportApplicationState(

<span id="page-61-6"></span>ApplicationState state

**Parameters (in):** state Value of the Applications state

**Return value:** [kSuccess](#page-58-15) Retrieval operation succeeded. [kGeneralError](#page-58-16) GeneralError

*Description:* Interface for an Application to report the state to [Execution Man-](#page-6-1)

**Table 8.8: ApplicationClient::ReportApplicationState**

<span id="page-61-4"></span>**[SWS\_EM\_02003] ApplicationClient::ReportApplicationState API** d[Table](#page-61-9) [8.8](#page-61-9) describes the interface [ApplicationClient::ReportApplicationState](#page-61-6).c

— AUTOSAR CONFIDENTIAL —

<span id="page-61-11"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-61-8"></span>**Table 8.7: ApplicationClient::~ApplicationClient**

<span id="page-61-3"></span>**[SWS\_EM\_02002] ApplicationClient::~ApplicationClient API** d[Table](#page-61-7) [8.7](#page-61-7) describes the interface [ApplicationClient::~ApplicationClient](#page-61-8).c*[\(RS\\_EM\\_00103\)](#page-11-0)*

<span id="page-61-0"></span>**8.2.1.2 ApplicationClient::~ApplicationClient**

*Syntax:* ~ApplicationClient();

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

<span id="page-61-7"></span>*Service name:* ApplicationClient::~ApplicationClient

<span id="page-61-1"></span>**8.2.1.3 ApplicationClient::ReportApplicationState**

);

[agement](#page-6-1).

<span id="page-61-2"></span>**8.2.1.4 ApplicationClient::SetLastResetCause**

<span id="page-61-10"></span>*Service name:* ApplicationClient::SetLastResetCause

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

*[\(RS\\_EM\\_00103\)](#page-11-0)*

62 of 75

<span id="page-61-9"></span>*Service name:* ApplicationClient::ReportApplicationState

*Syntax:* ApplicationReturnType SetLastResetCause(

ResetCause cause

**Return value:** [kSuccess](#page-58-15) Set operation succeeded.

*Description:* Interface for an application set the last request cause.

*Syntax:* ApplicationReturnType GetLastResetCause(

**Return value:** [kSuccess](#page-58-15) Retrieval operation succeeded. [kGeneralError](#page-58-16) GeneralError

*Description:* Interface for an application retrieve the last request cause.

**Table 8.10: ApplicationClient::GetLastResetCause**

<span id="page-62-3"></span>**[SWS\_EM\_02043] ApplicationClient::GetLastResetCause API** d[Table](#page-62-4) [8.10](#page-62-4) describes the interface [ApplicationClient::GetLastResetCause](#page-62-5).c

The StateClient class provides the functionality for an Application to request a [Machine State](#page-6-2) or a [Function Group State](#page-6-3) switch or to retrieve the current [Machine State](#page-6-2) or a [Function Group State](#page-6-3) from [Execution Management](#page-6-1).

The Application responsible for managing and controlling the states, State Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-62-5"></span>ResetCause& cause

**Parameters (out):** cause The reset cause.

[kGeneralError](#page-58-16) GeneralError

**Table 8.9: ApplicationClient::SetLastResetCause**

<span id="page-62-2"></span>**[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API** d[Table](#page-61-10) [8.9](#page-61-10) describes

the interface [ApplicationClient::SetLastResetCause](#page-61-11).c*[\(RS\\_EM\\_00110\)](#page-11-3)*

**Parameters (in):** cause The reset cause.

<span id="page-62-0"></span>**8.2.1.5 ApplicationClient::GetLastResetCause**

);

<span id="page-62-4"></span>*Service name:* ApplicationClient::GetLastResetCause

);

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None

**Exceptions:** None

<span id="page-62-1"></span>**8.2.2 StateClient class**

agement has to instantiate this class.

*[\(RS\\_EM\\_00110\)](#page-11-3)*

63 of 75

<span id="page-63-4"></span>In case the underlying IPC mechanism fails.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[agement](#page-6-1)s communication channel (e.g. POSIX FIFO) for retrieving or requesting [Machine State](#page-6-2)s and/or [Function Group State](#page-6-3)s from/-

When State Management becomes an own functional cluster instead of a user-level application, the APIs [StateClient::GetState](#page-64-7) and [StateClient::SetState](#page-65-7) are platform internal APIs not exposed to user-level applications. Therefore they are shown as examples how an implementation could look like. It shall then not be necessary that a functional cluster implementation has to implement it exactly as defined in this spec-

**[SWS\_EM\_02006]** d The StateClient class shall be declared in the

*Description:* Creates an instance of [StateClient](#page-63-4) which opens the [Execution Man-](#page-6-1)

**Table 8.11: StateClient::StateClient**

<span id="page-63-3"></span>**[SWS\_EM\_02007] StateClient::StateClient API** d[Table](#page-63-5) [8.11](#page-63-5) describes the interface

<span id="page-63-7"></span>**Table 8.12: StateClient::~StateClient**

— AUTOSAR CONFIDENTIAL —

to [Execution Management](#page-6-1).

*Description:* ~StateClient deletes the StateClient instance.

**Note on Platform internal APIs:**

<span id="page-63-0"></span>**8.2.2.1 StateClient::StateClient**

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

<span id="page-63-5"></span>*Service name:* StateClient::StateClient *Syntax:* StateClient();

**Exceptions:** Implementation specific

<span id="page-63-1"></span>**8.2.2.2 StateClient::~StateClient**

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

64 of 75

[StateClient::StateClient](#page-63-4).c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-63-6"></span>*Service name:* StateClient::~StateClient *Syntax:* ~StateClient();

state\_client.hpp header file. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-63-2"></span>ification.

<span id="page-64-8"></span><span id="page-64-7"></span>chineState" to retrieve the current [Machine S-](#page-6-2)

[tate](#page-6-3) of the given Function Group or the current [Machine State](#page-6-2) of the given string "MachineState" for the [functionGroup](#page-64-8) argument. Empty string if

return value is different to [kSuccess](#page-58-17).

[kBusy](#page-58-18) [Execution Management](#page-6-1) is busy and cannot re-

<span id="page-64-1"></span>**[SWS\_EM\_02008] StateClient::~StateClient API** d[Table](#page-63-6) [8.12](#page-63-6) describes the interface

**Parameters (in):** functionGroup Name of the Function Group or the string "Ma-

[tate](#page-6-2).

**Parameters (out):** state String containing the current [Function Group S-](#page-6-3)

spond.

*Description:* Retrieve the current State of a Function Group or [Machine State](#page-6-2)

**Table 8.13: StateClient::GetState**

<span id="page-64-3"></span>**[SWS\_EM\_02047] StateClient::GetState API** d[Table](#page-64-9) [8.13](#page-64-9) describes the interface [S-](#page-64-7)

<span id="page-64-5"></span>**[SWS\_EM\_02072] Retrieving Machine State** d When the value of the [function-](#page-64-8)[Group](#page-64-8) argument is "MachineState", the API [StateClient::GetState](#page-64-7) shall return

<span id="page-64-2"></span>**[SWS\_EM\_02044] Machine State change in progress** d When [Execution Man](#page-6-1)[agement](#page-6-1) performs a [Machine State](#page-6-2) change and the requested value of the parameter [functionGroup](#page-64-8) argument is "MachineState", the API [StateClien-](#page-64-7)

<span id="page-64-6"></span>**[SWS\_EM\_02073] Retrieving Function Group State** d When the value of the [functionGroup](#page-64-8) argument is different from "MachineState", the API [StateClien](#page-64-7)[t::GetState](#page-64-7) shall return the current state of the given Function Group within the

<span id="page-64-4"></span>**[SWS\_EM\_02048] Function Group State change in progress** d When [Execution](#page-6-1) [Management](#page-6-1) performs a [Function Group State](#page-6-3) change that is being requested

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[StateClient::~StateClient](#page-63-7).c*[\(RS\\_EM\\_00101\)](#page-11-2)*

*Syntax:* StateReturnType GetState(

std::string functionGroup,

**Return value:** [kSuccess](#page-58-17) Retrieval operation succeeded.

[kGeneralError](#page-58-19) GeneralError

from the [Execution Management](#page-6-1).

the current [Machine State](#page-6-2) within the [state](#page-64-10) argument.c*[\(RS\\_EM\\_00101\)](#page-11-2)*

std::string &state

<span id="page-64-0"></span>**8.2.2.3 StateClient::GetState**

**Sync/Async:** Sync

**Parameters (inout):** None

**Exceptions:** None

<span id="page-64-9"></span>*Service name:* StateClient::GetState

<span id="page-64-10"></span>);

[tateClient::GetState](#page-64-7).c*[\(RS\\_EM\\_00101\)](#page-11-2)*

[t::GetState](#page-64-7) shall return [kBusy](#page-58-18). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

[state](#page-64-10) argument.c*[\(RS\\_EM\\_00101\)](#page-11-2)*

65 of 75

with the same Function Group as requested with parameter [functionGroup](#page-64-8), the

<span id="page-65-1"></span>**[SWS\_EM\_02049] State change failed** d When a [Function Group State](#page-6-3) change or [Machine State](#page-6-2) change failed in the [Execution Management](#page-6-1), the API [State-](#page-64-7)

<span id="page-65-2"></span>**[SWS\_EM\_02050] State change successful** d When the [Execution Management](#page-6-1) successfully processed the request and is able to return the current [Function Group](#page-6-3) [State](#page-6-3) or [Machine State](#page-6-2), the API [StateClient::GetState](#page-64-7) shall return [kSuc-](#page-58-17)

**Parameters (in):** functionGroup Requested Function Group or the string "Ma-

to set.

spond.

*Description:* Requests a new [Function Group State](#page-6-3) or [Machine State](#page-6-2) at the

**Table 8.14: StateClient::SetState**

<span id="page-65-4"></span>**[SWS\_EM\_02054] StateClient::SetState API** d[Table](#page-65-8) [8.14](#page-65-8) describes the interface [S-](#page-65-7)

<span id="page-65-5"></span>**[SWS\_EM\_02074] Setting Machine State** d When the value of the [functionGroup](#page-65-9) argument is "MachineState", the API [StateClient::SetState](#page-65-7) shall set the [Ma-](#page-6-2)

<span id="page-65-3"></span>**[SWS\_EM\_02051] Machine State change in progress** d When [Execution Man](#page-6-1)[agement](#page-6-1) performs a [Machine State](#page-6-2) change and the requested value of the parameter [functionGroup](#page-65-9) argument is "MachineState", the API [StateClien-](#page-65-7)

<span id="page-65-6"></span>**[SWS\_EM\_02075] Setting Function Group State** d When the value of the [func](#page-65-9)[tionGroup](#page-65-9) argument is different from "MachineState", the API [StateClien-](#page-65-7)

— AUTOSAR CONFIDENTIAL —

[chine State](#page-6-2) to the value given by the [state](#page-65-10) argument.c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-65-9"></span><span id="page-65-7"></span>chineState" to request a [Machine State](#page-6-2).

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-65-10"></span>state State of the Function Group or [Machine State](#page-6-2)

[kBusy](#page-58-18) [Execution Management](#page-6-1) is busy and cannot re-

API [StateClient::GetState](#page-64-7) shall return [kBusy](#page-58-18). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

[Client::GetState](#page-64-7) shall return [kGeneralError](#page-58-19). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

std::string functionGroup,

std::string state

**Return value:** [kSuccess](#page-58-17) Set operation succeeded.

[Execution Management](#page-6-1).

[kGeneralError](#page-58-19) GeneralError

[cess](#page-58-17). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-65-0"></span>**8.2.2.4 StateClient::SetState**

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

66 of 75

<span id="page-65-8"></span>*Service name:* StateClient::SetState

);

[tateClient::SetState](#page-65-7).c*[\(RS\\_EM\\_00101\)](#page-11-2)*

[t::SetState](#page-65-7) shall return [kBusy](#page-58-18). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

*Syntax:* StateReturnType SetState(

[t::SetState](#page-65-7) shall set the state of the given Function Group to the value given

<span id="page-66-0"></span>**[SWS\_EM\_02055] Function Group State change in progress** d When [Execution](#page-6-1) [Management](#page-6-1) performs [Function Group State](#page-6-3) change that is being requested with the same Function Group as requested with parameter [functionGroup](#page-65-9), the

<span id="page-66-1"></span>**[SWS\_EM\_02056] State change failed** d The API [StateClient::SetState](#page-65-7) shall return [kGeneralError](#page-58-19) when other or unspecified errors occur. c*[\(RS\\_EM\\_00101\)](#page-11-2)*

<span id="page-66-2"></span>**[SWS\_EM\_02057] State change successful** d When [Execution Management](#page-6-1) succeeds with the [Function Group State](#page-6-3) or [Machine State](#page-6-2) change request, the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

API [StateClient::SetState](#page-65-7) shall return [kBusy](#page-58-18). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

API [StateClient::SetState](#page-65-7) shall return [kSuccess](#page-58-17). c*[\(RS\\_EM\\_00101\)](#page-11-2)*

by the [state](#page-65-10) argument.c*[\(RS\\_EM\\_00101\)](#page-11-2)*

67 of 75

<span id="page-67-3"></span>In case the underlying IPC mechanism fails.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tion Management](#page-6-1)s communication channel (e.g. POSIX FIFO) to a restart a Process or to force a switch to a specific [Machine State](#page-6-2) /

<span id="page-67-0"></span>**8.2.3 RecoveryActionClient class**

[State](#page-6-2) / [Function Group State](#page-6-3).

specification.

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

68 of 75

Recovery Actions, has to instantiate this class.

<span id="page-67-1"></span>**8.2.3.1 RecoveryActionClient::RecoveryActionClient**

*Syntax:* RecoveryActionClient();

**Exceptions:** Implementation specific

*Service name:* RecoveryActionClient::RecoveryActionClient

[Function Group State](#page-6-3).

<span id="page-67-2"></span>**8.2.3.2 RecoveryActionClient::~RecoveryActionClient**

*Syntax:* ~RecoveryActionClient();

*Service name:* RecoveryActionClient::~RecoveryActionClient

The RecoveryActionClient class provides the functionality for the Platform Health Management to restart a Process or to force a switch to a specific [Machine](#page-6-2)

The Platform Health Management responsible for managing and controlling the

**Note on Platform internal APIs:** The APIs [RecoveryActionClien](#page-68-2)[t::RestartProcess](#page-68-2) and [RecoveryActionClient::OverrideState](#page-68-3) are platform internal APIs not exposed to user-level applications. Therefore they are shown as examples how an implementation could look like. It shall not be necessary that a functional cluster implementation has to implement it exactly as defined in this

*Description:* Creates an instance of [RecoveryActionClient](#page-67-3) which opens the [Execu-](#page-6-1)

**Table 8.15: RecoveryActionClient::RecoveryActionClient**

*Description:* ~RecoveryActionClient deletes the RecoveryActionClient instance.

**Table 8.16: RecoveryActionClient::~RecoveryActionClient**

— AUTOSAR CONFIDENTIAL —

<span id="page-68-0"></span>**8.2.3.3 RecoveryActionClient::RestartProcess**

);

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

69 of 75

*Service name:* RecoveryActionClient::RestartProcess

cess restart.

*Service name:* RecoveryActionClient::OverrideState

<span id="page-68-1"></span>**8.2.3.4 RecoveryActionClient::OverrideState**

);

<span id="page-68-2"></span>pid\_t processId

*Syntax:* RecoveryActionReturnType RestartProcess(

**Return value:** [kSuccess](#page-59-7) Retrieval operation succeeded. [kGeneralError](#page-59-8) GeneralError

*Syntax:* RecoveryActionReturnType OverrideState( std::string functionGroup,

**Parameters (in):** functionGroup Requested Function Group.

**Return value:** [kSuccess](#page-59-7) Retrieval operation succeeded. [kGeneralError](#page-59-8) GeneralError

<span id="page-68-3"></span>std::string state

**Parameters (in):** processId ID of the Process that shall be restarted.

*Description:* Interface for the Platform Health Management to request a Pro-

**Table 8.17: RecoveryActionClient::RestartProcess**

state State of the Function Group to set.

should be delayed until this application report Running State.

[chine State](#page-6-2) or a [Function Group State](#page-6-3). Please note that a termination request that may be required to be send to an application,

*Description:* Interface for the Platform Health Management to override a [Ma-](#page-6-2)

**Table 8.18: RecoveryActionClient::OverrideState**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

This chapter lists all provided and required service interfaces of the Execution Man-

*Description* This data structure contains the [Function Group State](#page-6-3) or [Machine](#page-6-2)

*Description* Requests a new [Function Group State](#page-6-3) or [Machine State](#page-6-2).

— AUTOSAR CONFIDENTIAL —

*Name Type Description* FunctionGroup std::string Name of the

State std::string String containing the

<span id="page-69-0"></span>**9 Service Interfaces**

<span id="page-69-1"></span>**9.1 Service Type definitions**

*Name* State\_StatusType

<span id="page-69-3"></span>**9.2 State Management Interface**

*Name* RequestState

*Parameters* FunctionGroup

[State](#page-6-2) information.

<span id="page-69-2"></span>**9.1.1 State\_StatusType**

*Kind* Struct

agement.

*Members*

<span id="page-69-4"></span>**9.2.1 Methods**

70 of 75

AUTOSAR AP Release 17-10

Function Group or

"MachineState" in case of a [Machine](#page-6-2)

current [Function](#page-6-3) [Group State](#page-6-3) of the given Function Group or the current [Machine State](#page-6-2).

the string

[State](#page-6-2).

*Description* Requested Function

[State](#page-6-2).

*Type* std::string

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Direction* IN

Group or the string "MachineState" to request a [Machine](#page-6-2)

*Description* New requested state of

*Description* Name of the Function

*Description* String containing the

[State](#page-6-2).

*Type* std::string

*Type* std::string

*Type* std::string

*Direction* OUT

changes. This event is triggered whenever a [Function Group](#page-6-3)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Direction* IN

*Direction* IN

*Description* Retrieves the current state of a Function Group or [Machine State](#page-6-2).

This service interface provides a notification event triggered by a state change.

*Description* Notification about [Function Group State](#page-6-3) or [Machine State](#page-6-2)

— AUTOSAR CONFIDENTIAL —

[State](#page-6-3) or [Machine State](#page-6-2) change happens.

State

*Name* GetState

<span id="page-70-0"></span>**9.2.2 Events**

71 of 75

*Parameters* FunctionGroup

State

*Name* StateChangeEvent

*Type* State\_StatusType

AUTOSAR AP Release 17-10

the Function Group or [Machine State](#page-6-2).

Group or the string "MachineState" to retrieve the current [Machine State](#page-6-2).

current [Function](#page-6-3) [Group State](#page-6-3) of the given Function Group or the current [Machine](#page-6-2)

<span id="page-71-0"></span>**A Not applicable requirements**

<span id="page-71-1"></span>**B Mentioned Class Tables**

*Enumeration* **CommandLineOptionKindEnum**

<span id="page-71-6"></span>command line.

Example:

Example:

-v 1.0 -h

--help

--version=1.0

*Literal Description*

<span id="page-71-5"></span>command LineLong Form

<span id="page-71-4"></span>command LineShort Form

<span id="page-71-3"></span>command LineSimple Form

72 of 75

**Tags:** atp.Status=draft

Long form of command line option.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

value is passed to the program.

**Tags:** atp.EnumerationValue=2

Short form of command line option.

*[RS\\_EM\\_00053\)](#page-11-7)*

<span id="page-71-2"></span>**[SWS\_EM\_NA]** d These requirements are not applicable as they are not within the scope of the 2017-10 release. c*[\(RS\\_EM\\_00003,](#page-10-8) [RS\\_EM\\_00004,](#page-10-9) [RS\\_EM\\_00005,](#page-10-10) [RS\\_EM\\_00006,](#page-10-11) [RS\\_EM\\_00007,](#page-10-12) [RS\\_EM\\_00050,](#page-11-4) [RS\\_EM\\_00051,](#page-11-5) [RS\\_EM\\_00052,](#page-11-6)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This enum defines the different styles how the command line option appear in the

In this case the command line option does not have any formal structure. Just the

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Table B.1: CommandLineOptionKindEnum**

— AUTOSAR CONFIDENTIAL —

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

generating the source code representation of this

*Class* **ModeDeclaration**

<span id="page-72-2"></span>in the meta-model.

*Class* **ModeDependentStartupConfig**

collection of machine states.

**Tags:** atp.Status=draft

ExecutionDepe

[ModeDeclaratio](#page-72-2)

[ModeDeclaratio](#page-72-2)

ndency

[n](#page-72-2)

[n](#page-72-2)

*Class* **Process**

*Attribute Type Mul. Kind Note*

*Base* ARObject

executionD ependency

functionGr oup

<span id="page-72-3"></span>machineM ode

<span id="page-72-4"></span>startupCon

fig

73 of 75

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

MultilanguageReferrable, Referrable

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Identifiable,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Table B.2: ModeDeclaration**

*Note* This meta-class defines the startup configuration for the process depending on a

started.

<span id="page-72-1"></span>ModeDeclaration.

\* aggr This attribute defines that all processes that are

launched and shall reach a certain

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[StartupConfig](#page-73-2) 1 ref Reference to a reusable startup configuration with startup parameters.

<span id="page-72-0"></span>**Table B.3: ModeDependentStartupConfig**

*Note* This meta-class provides information required to execute the referenced executable.

*Base* ARElement, ARObject, AtpClassifier, CollectableElement, Identifiable, Multilanguage

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft; atp.recommendedPackage=Processes

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

Referrable, PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

\* iref This represent the applicable functionGroup.

\* iref This represent the applicable machineMode.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

referenced via the ExecutionDependency shall be

ApplicationState before the referencing process is

0..1 aggr Set of ApplicationStates (Modes) that are defined

for the process.

process.

executable Executable 0..1 ref Reference to executable that is executed in the

<span id="page-73-2"></span>**Table B.4: Process**

ResourceGroup 1 ref Reference to applicable resource groups.

application.

Integer 0..1 attr This is the scheduling priority requested by the application itself.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Note* This meta-class represents a reusable startup configuration for processes..

[StartupOption](#page-73-1) \* aggr Applicable startup options

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

<span id="page-73-1"></span>**Table B.5: StartupConfig**

*Note* This meta-class represents a single startup option consisting of option name and an

String 0..1 attr This attribute defines option value.

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

\* aggr Applicable startup configurations.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 attr This attribute represents the ability to define the

1 attr This attribute specifies the style how the command line options appear in the command line.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

scheduling policy for the initial thread of the

application ModeMach

<span id="page-73-0"></span>modeDepe ndentStart upConfig

resourceGr

scheduling Policy

scheduling Priority

<span id="page-73-5"></span>startupOpti

on

oup

ModeDeclaratio nGroupPrototyp

[ModeDependen](#page-72-1) [tStartupConfig](#page-72-1)

**Tags:** atp.Status=draft

SchedulingPolic yKindEnum

optional argument.

[ptionKindEnum](#page-71-6)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

e

*Class* **StartupConfig**

*Class* **StartupOption**

*Base* ARObject

<span id="page-73-3"></span>optionKind [CommandLineO](#page-71-6)

<span id="page-73-4"></span>optionArgu ment

74 of 75

ine

String 0..1 attr This attribute defines option name.

**Table B.6: StartupOption**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-74-0"></span>optionNam

e

75 of 75