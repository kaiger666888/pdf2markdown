• Refinement of State Management

• Updated Process lifecycle to clarify Process and Execution States • Updated Application Recovery

• Document structure modified to

reflect current template

• Deterministic Execution • Resource Limitation • State Management

• Fault Tolerance elaboration

• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Resource limitation and deterministic

• Refinement of Deterministic

semantics

Execution

Actions

Management

execution

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 721

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 105

Management

**Document Change History**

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

2 of 105

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other functional clusters](#page-13-0) 14

[6 Requirements tracing](#page-14-0) 15

[7 Functional specification](#page-17-0) 18

[6.1 Not applicable requirements](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17

[7.1 Technical Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Terms](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Application](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3 Adaptive Application](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.4 Executable](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.5 Process](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.6 Execution Manifest](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.7 Machine Manifest](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.8 Manifest Format](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Execution Management Responsibilities](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.3 Process Lifecycle Management](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 Execution State](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2 Process States](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.3 Startup and Shutdown](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3.1 Ordering](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3.2 Arguments](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.3.3 Environment Variables](#page-29-0) . . . . . . . . . . . . . . . . . 30 [7.3.4 Startup Sequence](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.4.1 Execution Dependency](#page-31-0) . . . . . . . . . . . . . . . . . 32

[7.4 State Management](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.4.1 Overview](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

[3.1 Input Documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related Standards and Norms](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Applicability to Car Domains](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Platform Dependencies](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Operating System Interface](#page-13-2) . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Persistency](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.3 Dependencies on Platform Health Management](#page-13-4) . . . . . . . 14 [5.2 Other Dependencies](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 What is Execution Management?](#page-6-1) . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-6-2) . . . . . . . . . . . . 7

**Table of Contents**

3 of 105

[7.4.2 Machine State](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.4.2.1 Startup](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.4.2.2 Shutdown](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.2.3 Restart](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.4.3 Function Group State](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . 40 [7.4.4 State Interaction](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.4.5 State Transition](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.6 State Information](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5 Application Recovery Actions](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.5.1 Overview](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.5.2 Process State Information](#page-50-2) . . . . . . . . . . . . . . . . . . . 51 [7.5.2.1 Get Process States Information](#page-50-3) . . . . . . . . . . . . 51 [7.5.2.2 Process State Transition Event](#page-51-0) . . . . . . . . . . . . 52 [7.5.3 Recovery Actions](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.5.3.1 Process Restart](#page-51-2) . . . . . . . . . . . . . . . . . . . . 52 [7.5.3.2 Enter Safe State](#page-51-3) . . . . . . . . . . . . . . . . . . . . 52

[7.6 Deterministic Execution](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.1 Determinism](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.1.1 Time Determinism](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [7.6.1.2 Data Determinism](#page-54-1) . . . . . . . . . . . . . . . . . . . 55 [7.6.1.3 Full Determinism](#page-54-2) . . . . . . . . . . . . . . . . . . . . 55 [7.6.2 Redundant Deterministic Execution](#page-55-0) . . . . . . . . . . . . . . 56 [7.6.3 Cyclic Deterministic Execution](#page-58-0) . . . . . . . . . . . . . . . . . 59 [7.6.3.1 Control of Cyclic Execution](#page-59-0) . . . . . . . . . . . . . . 60 [7.6.3.2 Worker Pool](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . 62 [7.6.3.3 Random Numbers](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [7.6.3.4 Time Stamps](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [7.6.3.5 Real-Time Resources](#page-64-0) . . . . . . . . . . . . . . . . . 65

[7.7 Resource Limitation](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.7.1 Resource Configuration](#page-68-1) . . . . . . . . . . . . . . . . . . . . . 69 [7.7.2 Resource Monitoring](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . 71 [7.7.3 Application-level Resource configuration](#page-71-0) . . . . . . . . . . . 72 [7.7.3.1 CPU Usage](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . 72 [7.7.3.2 Core Affinity](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . 72 [7.7.3.3 Scheduling](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [7.7.3.4 Memory Budget and Monitoring](#page-73-0) . . . . . . . . . . . . 74

[7.8 Fault Tolerance](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.8.1 Introduction](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.8.2 Scope](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.8.3 Threat Model](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[8 API specification](#page-77-0) 78

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4 of 105

[8.1 Type Definitions](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.1.1 ExecutionState](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.1.2 ExecutionReturnType](#page-77-3) . . . . . . . . . . . . . . . . . . . . . . 78 [8.1.3 ActivationReturnType](#page-77-4) . . . . . . . . . . . . . . . . . . . . . . 78

[8.1.4 ActivationTimeStampReturnType](#page-78-0) . . . . . . . . . . . . . . . . 79 [8.2 Class Definitions](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2.1 ExecutionClient class](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . 79 [8.2.1.1 ExecutionClient::ExecutionClient](#page-79-0) . . . . . . . . . . . 80 [8.2.1.2 ExecutionClient::~ExecutionClient](#page-79-1) . . . . . . . . . . 80 [8.2.1.3 ExecutionClient::ReportExecutionState](#page-79-2) . . . . . . . . 80 [8.2.2 DeterministicClient class](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [8.2.2.1 DeterministicClient::DeterministicClient](#page-80-1) . . . . . . . 81 [8.2.2.2 DeterministicClient::~DeterministicClient](#page-81-0) . . . . . . . 82 [8.2.2.3 DeterministicClient::WaitForNextActivation](#page-81-1) . . . . . . 82 [8.2.2.4 DeterministicClient::RunWorkerPool](#page-81-2) . . . . . . . . . 82 [8.2.2.5 DeterministicClient::GetRandom](#page-82-0) . . . . . . . . . . . 83 [8.2.2.6 DeterministicClient::GetActivationTime](#page-82-1) . . . . . . . . 83 [8.2.2.7 DeterministicClient::GetNextActivationTime](#page-83-0) . . . . . 84

[9 Service Interfaces](#page-84-0) 85

[A Mentioned Manifest Elements](#page-85-0) 86

[B Interfaces to other Functional Clusters \(informative\)](#page-91-0) 92

[C History of Constraints and Specification Items](#page-95-0) 96

[to AUTOSAR Release 17-10](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . 96 [C.1.1 Added Traceables in 17-10](#page-95-2) . . . . . . . . . . . . . . . . . . . 96 [C.1.2 Changed Traceables in 17-10](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [C.1.3 Deleted Traceables in 17-10](#page-98-0) . . . . . . . . . . . . . . . . . . 99 [C.1.4 Added Constraints in 17-10](#page-98-1) . . . . . . . . . . . . . . . . . . . 99 [C.1.5 Changed Constraints in 17-10](#page-98-2) . . . . . . . . . . . . . . . . . 99 [C.1.6 Deleted Constraints in 17-10](#page-98-3) . . . . . . . . . . . . . . . . . . 99

[to AUTOSAR Release 18-03](#page-98-4) . . . . . . . . . . . . . . . . . . . . . . . . 99 [C.2.1 Added Traceables in 18-03](#page-98-5) . . . . . . . . . . . . . . . . . . . 99 [C.2.2 Changed Traceables in 18-03](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [C.2.3 Deleted Traceables in 18-03](#page-101-0) . . . . . . . . . . . . . . . . . . 102 [C.2.4 Added Constraints in 18-03](#page-102-0) . . . . . . . . . . . . . . . . . . . 103 [C.2.5 Changed Constraints in 18-03](#page-102-1) . . . . . . . . . . . . . . . . . 103 [C.2.6 Deleted Constraints in 18-03](#page-102-2) . . . . . . . . . . . . . . . . . . 103

[to AUTOSAR Release 18-10](#page-102-3) . . . . . . . . . . . . . . . . . . . . . . . . 103

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[C.1 Constraint and Specification Item History of this document according](#page-95-1)

[C.2 Constraint and Specification Item History of this document according](#page-98-4)

[C.3 Constraint and Specification Item History of this document according](#page-102-3)

— AUTOSAR CONFIDENTIAL —

5 of 105

[B.1 Overview](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [B.2 Interface Tables](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [B.2.1 State Transition Request](#page-92-1) . . . . . . . . . . . . . . . . . . . . 93 [B.2.2 Provide State Information](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [B.2.3 Get Process States Information](#page-93-1) . . . . . . . . . . . . . . . . 94 [B.2.4 Enter Safe State Request](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [B.2.5 Process Restart Request](#page-94-1) . . . . . . . . . . . . . . . . . . . . 95

[C.3.1 Added Traceables in 18-10](#page-102-4) . . . . . . . . . . . . . . . . . . . 103 [C.3.2 Changed Traceables in 18-10](#page-103-0) . . . . . . . . . . . . . . . . . . 104 [C.3.3 Deleted Traceables in 18-10](#page-104-0) . . . . . . . . . . . . . . . . . . 105 [C.3.4 Added Constraints in 18-10](#page-104-1) . . . . . . . . . . . . . . . . . . . 105 [C.3.5 Changed Constraints in 18-10](#page-104-2) . . . . . . . . . . . . . . . . . 105 [C.3.6 Deleted Constraints in 18-10](#page-104-3) . . . . . . . . . . . . . . . . . . 105

This chapter lists known limitations of [Execution Management](#page-8-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-9-0) with the intent to provide an indication how [Execution Management](#page-8-1) within the context of the [AUTOSAR Adaptive](#page-9-0)

The following functionality is mentioned within this document but is not fully specified

**Section [7.7](#page-68-0) Resource Limitation and Section [7.8](#page-75-0) Fault Tolerance** – these sec-

Section [6.1](#page-16-0) details requirements from [Execution Management](#page-8-1) Requirement Specification [\[1\]](#page-10-2) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-8-1) will evolve in future re-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tions have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal requirements in

**Known Limitations**

the next release.

in this release:

6 of 105

[Platform](#page-9-0) will evolve in future releases.

The following functionality is not specified in this release:

leases of the [AUTOSAR Adaptive Platform](#page-9-0).

inclusion in a future release of this document.

• Support of a [Trusted Platform](#page-9-1) ([\[RS\\_EM\\_00014\]](#page-15-0)).

<span id="page-6-0"></span>**1 Introduction and functional overview**

tional cluster within the [Adaptive Platform Foundation](#page-9-2).

[System](#page-8-2) to perform run-time scheduling of [Applications](#page-9-3).

<span id="page-6-1"></span>**1.1 What is Execution Management?**

[AUTOSAR Adaptive Platform](#page-9-0) [Machines](#page-9-7).

[AUTOSAR Adaptive Platform](#page-9-0).

started.

7 of 105

This document is the software specification of the [Execution Management](#page-8-1) func-

[Execution Management](#page-8-1) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of [Appli](#page-9-3)[cations](#page-9-3). [Execution Management](#page-8-1) works with, and configures, the [Operating](#page-8-2)

Chapter [7](#page-17-0) describes how [Execution Management](#page-8-1) concepts are realized within the

Chapter [8](#page-77-0) documents the [Execution Management](#page-8-1) Application Programming Inter-

[Execution Management](#page-8-1) is the functional cluster within the [Adaptive Platform](#page-9-2) [Foundation](#page-9-2) that is responsible for platform initialization and the startup and shutdown of [Adaptive Applications](#page-9-4). It performs these tasks using information contained within one or more [Manifest](#page-9-5) files such as when and how [Executables](#page-9-6) should be

The [Execution Management](#page-8-1) functional cluster is part of the [AUTOSAR Adaptive](#page-9-0) [Platform](#page-9-0). However, the [AUTOSAR Adaptive Platform](#page-9-0) is usually not exclusively used within a single AUTOSAR System as the vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform*. The System design for the entire vehicle will therefore cover both *AUTOSAR Classic Platform* ECUs as well as

The set of programming interfaces to the [Adaptive Applications](#page-9-4) is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include those of [Execution Management](#page-8-1) specified in Chapter [8.](#page-77-0) Note that interfaces which are exclusively accessed within the [AUTOSAR Adaptive Platform](#page-9-0) are defined as inter-functional cluster (IFC) interfaces (see Appendix [B\)](#page-91-0), which are not part of ARA.

[Execution Management](#page-8-1), in common with other [Applications](#page-9-3) is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-8-1) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and user-level [Applications](#page-9-3). The launching order is derived by [Execution Management](#page-8-1) according to the specification defined in this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

document to ensure proper startup of the [AUTOSAR Adaptive Platform](#page-9-0).

<span id="page-6-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

face (*API*). Inter-functional cluster (IFC) interfaces are described in Appendix [B.](#page-91-0)

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-8-3) functional cluster [\[2\]](#page-10-3) of the [Adaptive Platform](#page-9-2) [Foundation](#page-9-2). In order to use the Adaptive AUTOSAR Services, the functional clusters in the [Adaptive Platform Foundation](#page-9-2) must be properly initialized beforehand. Please refer to the respective specifications regarding more information on [Communi-](#page-8-3)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cation Management](#page-8-3).

8 of 105

A [Process](#page-8-4) is a loaded instance of an [Executable](#page-9-6) to be executed on a [Machine](#page-9-7). This document also uses the term process without emphasis to refer to the POSIX concept of a running pro-

A type of [Process](#page-8-4) that self initiate termination procedure, please note that for a standard [Process](#page-8-4) this procedure is initiated by

ured to define a sequence for starting and terminating them.

[tive Platform](#page-9-0) and the [Applications](#page-9-3).

are active on the platform at any given time.

control [Processes](#page-8-4) of user level [Applications](#page-9-3).

predefined states (Startup/Shutdown/Restart).

are reproducible, assuming a given initial internal state.

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-9-4) running in the group.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The element of the [AUTOSAR Adaptive Platform](#page-9-0) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-9-0)

The element of [AUTOSAR Adaptive Platform](#page-9-0) defining modes of operation. It allows flexible definition of functions which

A [Function Group](#page-8-5) is a set of coherent [Processes](#page-8-4), which need to be controlled consistently. Depending on the state of the [Function Group](#page-8-5), [Processes](#page-8-4) are started or terminated. [Processes](#page-8-4) can belong to more than one [Function Group](#page-8-5). "MachineState" is a [Function Group](#page-8-5) with a predefined name, which is mainly used to control [Machine](#page-9-7) lifecycle and [Processes](#page-8-4) of platform level [Applications](#page-9-3). Other [Function](#page-8-5) [Groups](#page-8-5) are sort of general purpose tools used (for example) to

The state of a [Function Group](#page-8-5) (except "MachineState"). It defines a set of active [Applications](#page-9-3) for any certain situation. The set of [Function Groups](#page-8-5) and their states is machine specific and is deployed as part of the [Machine Manifest](#page-8-6).

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

indicated by ' ' in the requirement text.

<span id="page-8-4"></span>Process

<span id="page-8-12"></span>Self-terminating Process

<span id="page-8-1"></span>Execution Management

<span id="page-8-7"></span>State Management

<span id="page-8-5"></span>Function Group

<span id="page-8-10"></span>Function Group State

9 of 105

**Term Description**

All technical terms used throughout this document – except the ones listed here – can

Certain requirements necessitate the specification of mandatory whitespace. This is

<span id="page-8-11"></span>[Execution Management](#page-8-1). Execution Dependency Dependencies between [Executable](#page-9-6) instances can be config-

<span id="page-8-9"></span>Machine State The state of [Function Group](#page-8-5) "MachineState" with some

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

<span id="page-8-3"></span>Communication Management <sup>A</sup> [Functional Cluster](#page-9-8) within the [Adaptive Platform](#page-9-2)

<span id="page-8-8"></span>Execution Manifest [Manifest](#page-9-5) file to configure execution of an [Adaptive Appli-](#page-9-4)

<span id="page-8-2"></span>Operating System Software responsible for managing [Processes](#page-8-4) on a [Machine](#page-9-7)

<span id="page-8-13"></span>ResourceGroup Configuration element to enable restrictions on resources uses

— AUTOSAR CONFIDENTIAL —

a given deadline.

Full Determinism Combination of Time and Data Determinism.

<span id="page-8-6"></span>[cation](#page-9-4). Machine Manifest [Manifest](#page-9-5) file to configure a [Machine](#page-9-7).

[Foundation](#page-9-2)

be found in the official [\[3\]](#page-10-4) AUTOSAR Glossary or [\[4\]](#page-10-5) TPS Manifest Specification.

cess.

[Adaptive Application](#page-9-4) interface to [Execution Manage](#page-8-1)[ment](#page-8-1) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

ExecutionClient [Adaptive Application](#page-9-4) interface to [Execution Manage-](#page-8-1)

<span id="page-9-15"></span>Platform Health Management <sup>A</sup> [Functional Cluster](#page-9-8) within the [Adaptive Platform](#page-9-2)

<span id="page-9-16"></span>Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-9-4)[cation](#page-9-4) error recovery.

<span id="page-9-11"></span>Service Instance Manifest [Manifest](#page-9-5) file to configure [Service](#page-9-9) usage of an [Adaptive](#page-9-4)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[3\]](#page-10-4) AUTOSAR Glossary or [\[4\]](#page-10-5) TPS Manifest Specification – they are repeated here for

<span id="page-9-12"></span><span id="page-9-10"></span>**Table 2.2: Glossary-defined Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[ment](#page-8-1).

<span id="page-9-13"></span>Process State Lifecycle state of a [Process](#page-8-4)

[Foundation](#page-9-2)

[Application](#page-9-4).

<span id="page-9-17"></span>DeterministicClient

<span id="page-9-1"></span>Trusted Platform

tracing purposes.

10 of 105

**Term Description**

<span id="page-9-14"></span><span id="page-9-9"></span><span id="page-9-8"></span><span id="page-9-7"></span><span id="page-9-6"></span><span id="page-9-5"></span><span id="page-9-4"></span><span id="page-9-3"></span><span id="page-9-2"></span><span id="page-9-0"></span>Adaptive Application see [\[3\]](#page-10-4) AUTOSAR Glossary Application see [\[3\]](#page-10-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[3\]](#page-10-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[3\]](#page-10-4) AUTOSAR Glossary Adaptive Platform Services see [\[3\]](#page-10-4) AUTOSAR Glossary Manifest see [\[3\]](#page-10-4) AUTOSAR Glossary Executable see [\[3\]](#page-10-4) AUTOSAR Glossary Functional Cluster see [\[3\]](#page-10-4) AUTOSAR Glossary Machine see [\[3\]](#page-10-4) AUTOSAR Glossary Service see [\[3\]](#page-10-4) AUTOSAR Glossary Service Interface see [\[3\]](#page-10-4) AUTOSAR Glossary Service Discovery see [\[3\]](#page-10-4) AUTOSAR Glossary

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-2"></span>[1] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-10-8"></span>[7] Specification of Persistency

AUTOSAR\_SWS\_Persistency

<span id="page-10-10"></span>[9] Methodology for Adaptive Platform

<span id="page-10-11"></span>[10] Specification of State Management

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_SWS\_StateManagement

<span id="page-10-12"></span>[11] Guidelines for using Adaptive Platform interfaces

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-10-13"></span>[12] Standard for Information Technology–Portable Operating System Interface

<span id="page-10-14"></span>[13] Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, 'Basic Concepts and Taxonomy of Dependable and Secure Computing', IEEE Transactions on Dependable and Secure Computing, Vol. 1, No. 1, January-March 2004

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-10-5"></span>[4] Specification of Manifest

<span id="page-10-3"></span>[2] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-6"></span>[5] General Specification of Adaptive Platform

<span id="page-10-7"></span>[6] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-10-9"></span>[8] Specification of Platform Health Management for Adaptive Platform

AUTOSAR\_SWS\_CommunicationManagement

The main documents that serve as input for the specification of the [Execution Man-](#page-8-1)

<span id="page-10-1"></span>**3.1 Input Documents**

[agement](#page-8-1) are:

<span id="page-10-4"></span>[3] Glossary

11 of 105

<span id="page-11-0"></span>**3.2 Related Standards and Norms**

12 of 105

AUTOSAR provides a general specification [\[5\]](#page-10-6) which is also applicable for [Execution](#page-8-1) [Management](#page-8-1). The specification SWS General shall be considered as additional and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

required specification for implementation of [Execution Management](#page-8-1).

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-1"></span>**4.1 Applicability to Car Domains**

No restrictions to applicability.

13 of 105

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-13-0"></span>**5 Dependencies to other functional clusters**

[Execution Management](#page-8-1) is dependent on the Operating System Interface [\[6\]](#page-10-7). The OSI is used to control specific aspects of [Application](#page-9-3) execution, for example, to set

[Execution Management](#page-8-1) is dependent on the Persistency [\[7\]](#page-10-8) functional cluster. Per-

[Execution Management](#page-8-1) is dependent on the Platform Health Management [\[8\]](#page-10-9) functional cluster. The Platform Health Management Interfaces are used by [Execution](#page-8-1)

[Execution Management](#page-8-1) may dependent on the Operating System beyond the Operating System Interface [\[6\]](#page-10-7), e.g to control the core affinity of processes (refer [7.7.3.2\)](#page-71-2).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-13-1"></span>**5.1 Platform Dependencies**

<span id="page-13-2"></span>**5.1.1 Operating System Interface**

<span id="page-13-3"></span>**5.1.2 Persistency**

scheduling parameters or to execute an [Application](#page-9-3).

<span id="page-13-4"></span>**5.1.3 Dependencies on Platform Health Management**

[Management](#page-8-1) for notifying a state change of a [Process](#page-8-4).

sistency is used to access persistent storage.

<span id="page-13-5"></span>**5.2 Other Dependencies**

14 of 105

[\[SWS\\_EM\\_02246\]](#page-29-1) [\[SWS\\_EM\\_02247\]](#page-29-2) [\[SWS\\_EM\\_02248\]](#page-29-3) [\[SWS\\_EM\\_02249\]](#page-29-4)

[\[SWS\\_EM\\_01000\]](#page-30-1) [\[SWS\\_EM\\_01001\]](#page-33-0) [\[SWS\\_EM\\_01002\]](#page-25-1) [\[SWS\\_EM\\_01003\]](#page-25-2) [\[SWS\\_EM\\_01004\]](#page-25-3) [\[SWS\\_EM\\_01005\]](#page-25-4) [\[SWS\\_EM\\_01006\]](#page-26-2) [\[SWS\\_EM\\_01012\]](#page-28-1) [\[SWS\\_EM\\_01013\]](#page-41-0) [\[SWS\\_EM\\_01014\]](#page-72-1) [\[SWS\\_EM\\_01015\]](#page-72-2) [\[SWS\\_EM\\_01016\]](#page-51-4) [\[SWS\\_EM\\_01018\]](#page-51-5) [\[SWS\\_EM\\_01023\]](#page-37-1) [\[SWS\\_EM\\_01024\]](#page-38-1) [\[SWS\\_EM\\_01025\]](#page-39-2) [\[SWS\\_EM\\_01026\]](#page-43-1) [\[SWS\\_EM\\_01028\]](#page-49-1) [\[SWS\\_EM\\_01030\]](#page-23-1) [\[SWS\\_EM\\_01032\]](#page-36-0) [\[SWS\\_EM\\_01033\]](#page-41-1) [\[SWS\\_EM\\_01034\]](#page-44-0) [\[SWS\\_EM\\_01041\]](#page-72-3) [\[SWS\\_EM\\_01042\]](#page-72-4) [\[SWS\\_EM\\_01043\]](#page-72-5) [\[SWS\\_EM\\_01050\]](#page-27-0) [\[SWS\\_EM\\_01051\]](#page-27-1) [\[SWS\\_EM\\_01053\]](#page-24-2) [\[SWS\\_EM\\_01055\]](#page-24-3) [\[SWS\\_EM\\_01060\]](#page-46-0) [\[SWS\\_EM\\_01061\]](#page-51-6) [\[SWS\\_EM\\_01062\]](#page-51-7) [\[SWS\\_EM\\_01063\]](#page-51-8) [\[SWS\\_EM\\_01064\]](#page-51-9) [\[SWS\\_EM\\_01065\]](#page-47-0) [\[SWS\\_EM\\_01066\]](#page-47-1) [\[SWS\\_EM\\_01067\]](#page-48-0) [\[SWS\\_EM\\_01068\]](#page-47-2) [\[SWS\\_EM\\_01070\]](#page-24-4) [\[SWS\\_EM\\_01071\]](#page-24-5) [\[SWS\\_EM\\_01072\]](#page-28-2) [\[SWS\\_EM\\_01073\]](#page-28-3) [\[SWS\\_EM\\_01074\]](#page-28-4) [\[SWS\\_EM\\_01075\]](#page-28-5) [\[SWS\\_EM\\_01076\]](#page-29-5) [\[SWS\\_EM\\_01077\]](#page-29-6) [\[SWS\\_EM\\_01107\]](#page-41-2) [\[SWS\\_EM\\_01109\]](#page-41-3) [\[SWS\\_EM\\_01110\]](#page-42-1) [\[SWS\\_EM\\_01301\]](#page-59-1) [\[SWS\\_EM\\_01302\]](#page-59-2) [\[SWS\\_EM\\_01303\]](#page-60-0) [\[SWS\\_EM\\_01304\]](#page-60-1) [\[SWS\\_EM\\_01305\]](#page-61-1) [\[SWS\\_EM\\_01306\]](#page-61-2) [\[SWS\\_EM\\_01308\]](#page-63-2) [\[SWS\\_EM\\_01310\]](#page-63-3) [\[SWS\\_EM\\_01311\]](#page-64-1) [\[SWS\\_EM\\_01312\]](#page-64-2) [\[SWS\\_EM\\_01313\]](#page-64-3) [\[SWS\\_EM\\_01351\]](#page-60-2) [\[SWS\\_EM\\_01352\]](#page-60-3) [\[SWS\\_EM\\_01353\]](#page-61-3) [\[SWS\\_EM\\_01400\]](#page-33-1) [\[SWS\\_EM\\_02044\]](#page-49-2) [\[SWS\\_EM\\_02049\]](#page-49-3) [\[SWS\\_EM\\_02050\]](#page-49-4) [\[SWS\\_EM\\_02056\]](#page-44-1) [\[SWS\\_EM\\_02057\]](#page-44-2) [\[SWS\\_EM\\_02058\]](#page-44-3) [\[SWS\\_EM\\_02076\]](#page-50-4) [\[SWS\\_EM\\_02077\]](#page-51-10)

<span id="page-14-0"></span>**6 Requirements tracing**

<span id="page-14-4"></span><span id="page-14-2"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-14-3"></span>**[RS\_AP\_00131]** Use of verbal forms to express

15 of 105

environment.

requirement levels.

The following tables reference the requirements specified in [\[1\]](#page-10-2) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ment this means that this requirement is not fulfilled by this document.

<span id="page-14-1"></span>**Requirement Description Satisfied by [RS\_AP\_00115]** Namespaces. [\[SWS\\_EM\\_NA\]](#page-16-1) **[RS\_AP\_00124]** Variable names. [\[SWS\\_EM\\_NA\]](#page-16-1)

> shall represent a rich and modern programming

[\[SWS\\_EM\\_02102\]](#page-70-1) [\[SWS\\_EM\\_02103\]](#page-70-2) [\[SWS\\_EM\\_02104\]](#page-71-3) [\[SWS\\_EM\\_02106\]](#page-73-1) [\[SWS\\_EM\\_02107\]](#page-73-2) [\[SWS\\_EM\\_02108\]](#page-74-0) [\[SWS\\_EM\\_02109\]](#page-74-1) [\[SWS\\_EM\\_02241\]](#page-37-2) [\[SWS\\_EM\\_02242\]](#page-37-3) [\[SWS\\_EM\\_02243\]](#page-25-5) [\[SWS\\_EM\\_02244\]](#page-25-6) [\[SWS\\_EM\\_02245\]](#page-48-1) [\[SWS\\_EM\\_02246\]](#page-29-1) [\[SWS\\_EM\\_02247\]](#page-29-2) [\[SWS\\_EM\\_02248\]](#page-29-3) [\[SWS\\_EM\\_02249\]](#page-29-4) [\[SWS\\_EM\\_02250\]](#page-37-4) [\[SWS\\_EM\\_02251\]](#page-46-1) [\[SWS\\_EM\\_02252\]](#page-47-3) [\[SWS\\_EM\\_02253\]](#page-47-4) [\[SWS\\_EM\\_02254\]](#page-41-4) [\[SWS\\_EM\\_02255\]](#page-47-5)

[\[SWS\\_EM\\_01014\]](#page-72-1) [\[SWS\\_EM\\_01015\]](#page-72-2) [\[SWS\\_EM\\_01041\]](#page-72-3) [\[SWS\\_EM\\_01042\]](#page-72-4)

[\[SWS\\_EM\\_02102\]](#page-70-1) [\[SWS\\_EM\\_02103\]](#page-70-2) [\[SWS\\_EM\\_02106\]](#page-73-1) [\[SWS\\_EM\\_02107\]](#page-73-2) [\[SWS\\_EM\\_02108\]](#page-74-0) [\[SWS\\_EM\\_02109\]](#page-74-1)

[\[SWS\\_EM\\_01030\]](#page-23-1) [\[SWS\\_EM\\_01033\]](#page-41-1)

[\[SWS\\_EM\\_01012\]](#page-28-1) [\[SWS\\_EM\\_01072\]](#page-28-2) [\[SWS\\_EM\\_01073\]](#page-28-3) [\[SWS\\_EM\\_01074\]](#page-28-4) [\[SWS\\_EM\\_01075\]](#page-28-5) [\[SWS\\_EM\\_01076\]](#page-29-5) [\[SWS\\_EM\\_01077\]](#page-29-6) [\[SWS\\_EM\\_02246\]](#page-29-1) [\[SWS\\_EM\\_02247\]](#page-29-2) [\[SWS\\_EM\\_02248\]](#page-29-3)

[\[SWS\\_EM\\_01016\]](#page-51-4) [\[SWS\\_EM\\_01018\]](#page-51-5) [\[SWS\\_EM\\_01061\]](#page-51-6) [\[SWS\\_EM\\_01062\]](#page-51-7) [\[SWS\\_EM\\_01063\]](#page-51-8) [\[SWS\\_EM\\_01064\]](#page-51-9) [\[SWS\\_EM\\_02076\]](#page-50-4) [\[SWS\\_EM\\_02077\]](#page-51-10)

[\[SWS\\_EM\\_01301\]](#page-59-1) [\[SWS\\_EM\\_01302\]](#page-59-2) [\[SWS\\_EM\\_01303\]](#page-60-0) [\[SWS\\_EM\\_01304\]](#page-60-1) [\[SWS\\_EM\\_01351\]](#page-60-2) [\[SWS\\_EM\\_01352\]](#page-60-3) [\[SWS\\_EM\\_01353\]](#page-61-3) [\[SWS\\_EM\\_02201\]](#page-77-5) [\[SWS\\_EM\\_02210\]](#page-80-2) [\[SWS\\_EM\\_02211\]](#page-80-3) [\[SWS\\_EM\\_02215\]](#page-81-3) [\[SWS\\_EM\\_02216\]](#page-81-4)

[\[SWS\\_EM\\_02256\]](#page-47-6)

[\[SWS\\_EM\\_01043\]](#page-72-5)

[\[SWS\\_EM\\_02104\]](#page-71-3)

[\[SWS\\_EM\\_02249\]](#page-29-4)

[\[SWS\\_EM\\_01005\]](#page-25-4)

[\[SWS\\_EM\\_NA\]](#page-16-1)

[\[SWS\\_EM\\_NA\]](#page-16-1)

[\[SWS\\_EM\\_NA\]](#page-16-1)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Requirement Description Satisfied by**

<span id="page-15-3"></span>**[RS\_AP\_00132]** Usage of noexcept keyword. [\[SWS\\_EM\\_NA\]](#page-16-1)

set-up one process for the execution of each [Process](#page-8-4) .

support the configuration of OS resource budgets for [Process](#page-8-4) and groups of [Processes](#page-8-4) .

support the binding of all threads of a given Process to a specified

set of processor cores.

shall start [Processes](#page-8-4) .

support multiple instances of

support self-initiated graceful shutdown of [Processes](#page-8-4) .

support configurable recovery

support a Trusted Platform.

provide APIs to the [Process](#page-8-4) for configuring external trigger conditions for its activities.

provide APIs to the [Process](#page-8-4) for configuring cyclic triggering of its

— AUTOSAR CONFIDENTIAL —

perform [Machine](#page-9-7) -wide coordination of [Processes](#page-8-4) .

<span id="page-15-9"></span>**[RS\_EM\_00002]** [Execution Management](#page-8-1) shall

<span id="page-15-10"></span>**[RS\_EM\_00005]** [Execution Management](#page-8-1) shall

<span id="page-15-11"></span>**[RS\_EM\_00008]** [Execution Management](#page-8-1) shall

<span id="page-15-4"></span>**[RS\_EM\_00009]** Only [Execution Management](#page-8-1)

<span id="page-15-6"></span>**[RS\_EM\_00010]** [Execution Management](#page-8-1) shall

<span id="page-15-5"></span>**[RS\_EM\_00011]** [Execution Management](#page-8-1) shall

<span id="page-15-7"></span>**[RS\_EM\_00013]** [Execution Management](#page-8-1) shall

actions.

<span id="page-15-0"></span>**[RS\_EM\_00014]** [Execution Management](#page-8-1) shall

<span id="page-15-1"></span>**[RS\_EM\_00050]** [Execution Management](#page-8-1) shall

<span id="page-15-2"></span>**[RS\_EM\_00051]** [Execution Management](#page-8-1) shall

<span id="page-15-8"></span>**[RS\_EM\_00052]** [Execution Management](#page-8-1) shall

activities.

16 of 105

[Executables](#page-9-6) .

[\[SWS\\_EM\\_01305\]](#page-61-1) [\[SWS\\_EM\\_01306\]](#page-61-2) [\[SWS\\_EM\\_01308\]](#page-63-2) [\[SWS\\_EM\\_01310\]](#page-63-3) [\[SWS\\_EM\\_01311\]](#page-64-1) [\[SWS\\_EM\\_01312\]](#page-64-2) [\[SWS\\_EM\\_01313\]](#page-64-3) [\[SWS\\_EM\\_02202\]](#page-78-3) [\[SWS\\_EM\\_02211\]](#page-80-3) [\[SWS\\_EM\\_02215\]](#page-81-3) [\[SWS\\_EM\\_02220\]](#page-81-5) [\[SWS\\_EM\\_02225\]](#page-82-2) [\[SWS\\_EM\\_02230\]](#page-82-3) [\[SWS\\_EM\\_02235\]](#page-83-1)

[\[SWS\\_EM\\_01000\]](#page-30-1) [\[SWS\\_EM\\_01001\]](#page-33-0) [\[SWS\\_EM\\_01050\]](#page-27-0) [\[SWS\\_EM\\_01051\]](#page-27-1)

[\[SWS\\_EM\\_01013\]](#page-41-0) [\[SWS\\_EM\\_01023\]](#page-37-1) [\[SWS\\_EM\\_01024\]](#page-38-1) [\[SWS\\_EM\\_01025\]](#page-39-2) [\[SWS\\_EM\\_01026\]](#page-43-1) [\[SWS\\_EM\\_01028\]](#page-49-1) [\[SWS\\_EM\\_01032\]](#page-36-0) [\[SWS\\_EM\\_01033\]](#page-41-1) [\[SWS\\_EM\\_01034\]](#page-44-0) [\[SWS\\_EM\\_01060\]](#page-46-0) [\[SWS\\_EM\\_01065\]](#page-47-0) [\[SWS\\_EM\\_01066\]](#page-47-1) [\[SWS\\_EM\\_01067\]](#page-48-0) [\[SWS\\_EM\\_01068\]](#page-47-2) [\[SWS\\_EM\\_01107\]](#page-41-2) [\[SWS\\_EM\\_01109\]](#page-41-3) [\[SWS\\_EM\\_01110\]](#page-42-1) [\[SWS\\_EM\\_02044\]](#page-49-2) [\[SWS\\_EM\\_02049\]](#page-49-3) [\[SWS\\_EM\\_02050\]](#page-49-4) [\[SWS\\_EM\\_02056\]](#page-44-1) [\[SWS\\_EM\\_02057\]](#page-44-2) [\[SWS\\_EM\\_02058\]](#page-44-3) [\[SWS\\_EM\\_02070\]](#page-77-6) [\[SWS\\_EM\\_02241\]](#page-37-2) [\[SWS\\_EM\\_02242\]](#page-37-3) [\[SWS\\_EM\\_02245\]](#page-48-1) [\[SWS\\_EM\\_02250\]](#page-37-4) [\[SWS\\_EM\\_02251\]](#page-46-1) [\[SWS\\_EM\\_02252\]](#page-47-3) [\[SWS\\_EM\\_02253\]](#page-47-4) [\[SWS\\_EM\\_02254\]](#page-41-4) [\[SWS\\_EM\\_02255\]](#page-47-5) [\[SWS\\_EM\\_02256\]](#page-47-6)

[\[SWS\\_EM\\_01002\]](#page-25-1) [\[SWS\\_EM\\_01003\]](#page-25-2) [\[SWS\\_EM\\_01004\]](#page-25-3) [\[SWS\\_EM\\_01005\]](#page-25-4) [\[SWS\\_EM\\_01006\]](#page-26-2) [\[SWS\\_EM\\_01053\]](#page-24-2) [\[SWS\\_EM\\_01055\]](#page-24-3) [\[SWS\\_EM\\_01070\]](#page-24-4) [\[SWS\\_EM\\_01071\]](#page-24-5) [\[SWS\\_EM\\_02000\]](#page-77-7) [\[SWS\\_EM\\_02001\]](#page-78-4) [\[SWS\\_EM\\_02002\]](#page-79-3) [\[SWS\\_EM\\_02003\]](#page-79-4) [\[SWS\\_EM\\_02030\]](#page-79-5) [\[SWS\\_EM\\_02243\]](#page-25-5) [\[SWS\\_EM\\_02244\]](#page-25-6)

[\[SWS\\_EM\\_NA\]](#page-16-1)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01400\]](#page-33-1)

**Requirement Description Satisfied by**

provide APIs to the [Process](#page-8-4) to support deterministic redundant execution of [Processes](#page-8-4) .

support the ordered startup and shutdown of [Processes](#page-8-4) .

support [State Management](#page-8-7)

<span id="page-16-7"></span>**[RS\_EM\_00053]** [Execution Management](#page-8-1) shall

<span id="page-16-5"></span>**[RS\_EM\_00100]** [Execution Management](#page-8-1) shall

<span id="page-16-6"></span>**[RS\_EM\_00101]** [Execution Management](#page-8-1) shall

<span id="page-16-4"></span>**[RS\_EM\_00103]** [Execution Management](#page-8-1) shall

<span id="page-16-2"></span>**[RS\_EM\_00111]** [Execution Management](#page-8-1) shall

runtime.

<span id="page-16-0"></span>**6.1 Not applicable requirements**

17 of 105

assist identification of

[Processes](#page-8-4) during [Machine](#page-9-7)

<span id="page-16-3"></span>**[RS\_EM\_NA]** [\[SWS\\_EM\\_NA\]](#page-16-1)

<span id="page-16-1"></span>**[SWS\_EM\_NA]**{DRAFT} d These requirements are not applicable as they are not within the scope of this release. c*[\(RS\\_EM\\_00014,](#page-15-0) [RS\\_EM\\_00050,](#page-15-1) [RS\\_EM\\_00051,](#page-15-2)*

— AUTOSAR CONFIDENTIAL —

*[RS\\_AP\\_00115,](#page-14-1) [RS\\_AP\\_00124,](#page-14-2) [RS\\_AP\\_00132,](#page-15-3) [RS\\_EM\\_00111,](#page-16-2) [RS\\_EM\\_NA\)](#page-16-3)*

management.

support [Process](#page-8-4) lifecycle

functionality.

<span id="page-17-0"></span>**7 Functional specification**

including the start of [Applications](#page-9-3).

will always produce the same output.

realized within [Execution Management](#page-8-1).

transitions and startup / shutdown sequences.

[Applications](#page-9-3).

[Process](#page-8-4).

management.

[tion](#page-9-3).

18 of 105

during integration.

<span id="page-17-1"></span>**7.1 Technical Overview**

[Executable](#page-9-6), and [Process](#page-8-4).

[Execution Management](#page-8-1) is a functional cluster contained in the [Adaptive Plat](#page-9-2)[form Foundation](#page-9-2). [Execution Management](#page-8-1) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-8-1) works in conjunction with the Operating System. In particular, [Execution Management](#page-8-1) is responsible for configuring the Operating System to

• Section [7.1](#page-17-1) presents an introduction to key terms within [Execution Manage](#page-8-1)[ment](#page-8-1) focusing on the relationship between [Application](#page-9-3), [Executable](#page-9-6), and

• Section [7.2](#page-23-0) covers the core [Execution Management](#page-8-1) run-time responsibilities

• Section [7.3](#page-24-0) describes the lifecycle of [Applications](#page-9-3) including [Process](#page-8-4) state

• Section [7.4](#page-35-0) covers several topics related to State Management within [Execu](#page-8-1)[tion Management](#page-8-1) including execution, [Machine](#page-9-7) and [Function Group](#page-8-5) state

• Section [7.5](#page-50-0) describes how [Application](#page-9-3) error recovery actions are specified

• Section [7.6](#page-53-0) documents support provided by [Execution Management](#page-8-1) *Deterministic* execution such that given the same input and internal state, a calculation

• Section [7.7](#page-68-0) describes how [Execution Management](#page-8-1) supports resource management including the limitation of usage of CPU and memory by an [Applica-](#page-9-3)

• Section [7.8](#page-75-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

This chapter presents a short summary of the relationship between [Application](#page-9-3),

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of [Applications](#page-9-3).

This chapter describes the functional behavior of [Execution Management](#page-8-1).

Before discussing the concepts of [Application](#page-9-3), [Executable](#page-9-6), and [Process](#page-8-4) it is useful to present an overview of the terms so that the more detailed dicussions have

**Application** – An implementation that resolves a set of coherent functional require-

**Executable** – Part of an [Application](#page-9-3). It consists of executable code (with exactly

**Process** – A [Process](#page-8-4) represents a started instance of an [Executable](#page-9-6). At run-time [Execution Management](#page-8-1) implements a [Process](#page-8-4) using an OS process.

**Execution Manifest** – An [Execution Manifest](#page-8-8) is created at integration time and

**Machine Manifest** – The [Machine Manifest](#page-8-6) holds all configuration information

[Applications](#page-9-3) are developed to resolve a set of coherent functional requirements. An [Application](#page-9-3) consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration and execution (e.g. a formal model description based on the AUTOSAR meta model,

[Applications](#page-9-3) can be located on user level above the middleware or can implement functional clusters of the [AUTOSAR Adaptive Platform](#page-9-0) (located on the level of the

In general, an [Application](#page-9-3), whether user-level or platform-level, is treated the same by [Execution Management](#page-8-1) and can use all mechanisms and APIs provided by the Operating System and other functional clusters of the [AUTOSAR Adaptive Plat](#page-9-0)[form](#page-9-0). However in doing so it potentially restricts its portability to other implementations

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

which cannot be assigned to a specific [Executable](#page-9-6) or [Process](#page-8-4).

deployed onto a [Machine](#page-9-7) together with the [Executable](#page-9-6) to which it is attached. It supports the integration of the [Executable](#page-9-6) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

of delivery for [Machine](#page-9-7) specific configuration and integration.

of which can be deployed to different [Machines](#page-9-7).

[Process](#page-8-4), i.e. started instance of that [Executable](#page-9-6).

ments and is the result of functional development. An [Application](#page-9-3) is the unit

one entry point) created at integation time that can be deployed and installed on a [Machine](#page-9-7). An [Application](#page-9-3) may consist of one or more [Executables](#page-9-6), each

<span id="page-18-0"></span>**7.1.1 Terms**

the required context.

<span id="page-18-1"></span>**7.1.2 Application**

test cases, etc.).

19 of 105

middleware), see [TPS\_MANI\_01009] in [\[4\]](#page-10-5).

of the [AUTOSAR Adaptive Platforms](#page-9-0).

An [Adaptive Application](#page-9-4) is a specific type of [Application](#page-9-3). The implementation of an [Adaptive Application](#page-9-4) fully complies with the AUTOSAR specification, i.e. it is restricted to the use of APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different implementations of

[Adaptive Applications](#page-9-4) are always located above the middleware. To allow portability and reuse, user level [Applications](#page-9-3) should be [Adaptive Applications](#page-9-4)

> fully AUTOSAR compliant

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Adaptive Application

<span id="page-19-0"></span>**7.1.3 Adaptive Application**

whenever technically possible.

platform/ machine

typical functional cluster Application

<span id="page-19-1"></span>**7.1.4 Executable**

20 of 105

user level

non portable, e.g. hardware-dependent user Application

the [AUTOSAR Adaptive Platform](#page-9-0).

Figure [7.1](#page-19-2) shows the different types of Applications.

OS/hardware specific implementation

[Applications](#page-9-4) need to be agreed on beforehand. For details see [\[9\]](#page-10-10).

**Process Step Software Meta Information**

mented in one or more [Executables](#page-9-6) [TPS\_MANI\_01008].

The lifecycle of [Executables](#page-9-6) usually consists of:

<span id="page-19-2"></span>**Figure 7.1: Types of Applications**

An [Adaptive Application](#page-9-4) is the result of functional development and is the unit of delivery for [Machine](#page-9-7) specific configuration and integration. Some contracts (e.g. concerning used libraries) and [Service Interfaces](#page-9-10) to interact with other [Adaptive](#page-9-4)

An [Executable](#page-9-6) is a software unit which is part of an [Application](#page-9-3). It has exactly one entry point (main function) [SWS\_OSI\_01300]. An [Application](#page-9-3) can be imple-

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 19-03

portable Adaptive Application

reusable platform Application

[Execution Manifest](#page-8-8), see [7.1.6](#page-21-1) and [\[4\]](#page-10-5), and [Service Instance](#page-9-11) [Manifest](#page-9-11) (not used by Execution

Processed Manifests, stored in a platform-specific format which is efficiently readable at [Machine](#page-9-7) startup.

The Execution Management uses contents of the Processed Manifests to start up and configure each [Pro-](#page-8-4)

Software Package

Execution Manifest

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Update and Configuration Management deployment, authentication, installation

Service Instance Manifest

> offboard machine

Management).

[cess](#page-8-4) individually.

installed executable

executable

data base

application manifest processed manifests

Development and Integration

Deployment and Removal

safety [Machine](#page-9-7).

functional cluster

function cluster

API

API

API

other functional clusters

21 of 105

Linked, configured and calibrated binary for deployment onto the target [Machine](#page-9-7). The binary might contain code which was generated at integra-

Binary installed on the target [Ma](#page-9-7)[chine](#page-9-7). Previous version (if any) re-

**Table 7.1: [Executable](#page-9-6) Lifecycle**

[Executables](#page-9-6) which belong to the same [Adaptive Application](#page-9-4) might need to be deployed to different [Machines](#page-9-7), e.g. to one high performance [Machine](#page-9-7) and one high

Figure [7.2](#page-20-0) shows the lifecycle of an [Executable](#page-9-6) from deployment to execution.

design, development, integration

(binary) Machine

Execution Management startup, configure OS, shutdown, …

**Figure 7.2: Executable Lifecycle from deployment to execution**

— AUTOSAR CONFIDENTIAL —

API

tion time.

moved.

binary.

application process

Manifest

process (loaded executable instance)

<span id="page-20-0"></span>OS

API

Execution [Process](#page-8-4) started as instance of the

A [Process](#page-8-4) is a started instance of an [Executable](#page-9-6). On the [AUTOSAR Adaptive](#page-9-0) [Platform](#page-9-0), a [Process](#page-8-4) technically is a POSIX process. For details on how [Execu-](#page-8-1)

[Execution Management](#page-8-1) treats all [Executables](#page-9-6) and the derived [Processes](#page-8-4) the

**Remark:** In this release of this document it is mostly assumed that [Processes](#page-8-4) are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-8-1) [Management](#page-8-1) only starts and terminates the [Processes](#page-8-4) and while the [Processes](#page-8-4) are running, [Execution Management](#page-8-1) only interacts with the [Processes](#page-8-4) by providing [State Management](#page-8-7) mechanisms (see [7.4\)](#page-35-0) or APIs to support Deterministic

An [Execution Manifest](#page-8-8) is created together with a [Service Instance Mani](#page-9-11)[fest](#page-9-11) (not used by Execution Management) at design time and deployed onto a [Ma-](#page-9-7)

The [Execution Manifest](#page-8-8) specifies the deployment related information of an [Ex](#page-86-0)[ecutable](#page-86-0) and describes in a standardized way the machine-specific configuration of [Process](#page-8-4) properties (startup parameters, resource group assignment, scheduling pri-

The [Execution Manifest](#page-8-8) is bundled with the actual executable code in order to

Each instance of an [Executable](#page-9-6) binary, i.e. each started [Process](#page-8-4), is individually configurable, with the option to use a different configuration set per [Machine](#page-8-9) [State](#page-8-9) or per [Function Group State](#page-8-10) (see Section [7.4](#page-35-0) and [TPS\_MANI\_01012], [TPS\_MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059],

To perform its necessary actions, [Execution Management](#page-8-1) imposes a number of

For more information regarding the [Execution Manifest](#page-8-8) specification please see

The [Machine Manifest](#page-8-6) is also created at integration time for a specific [Machine](#page-9-7) and is deployed like [Execution Manifests](#page-8-8) whenever its contents change. The

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tion Management](#page-8-1) starts and stops [Processes](#page-8-4) see [7.3.](#page-24-0)

same way, independent of [Application](#page-9-3) boundaries.

[chine](#page-9-7) together with the [Executable](#page-9-6) it is attached to.

[TPS\_MANI\_01017] and [TPS\_MANI\_01041]).

support the deployment of the executable code onto the [Machine](#page-9-7).

requirements on the content of the [Execution Manifest](#page-8-8).

<span id="page-21-0"></span>**7.1.5 Process**

Execution (see [7.6.3\)](#page-58-0).

orities etc.).

[\[4\]](#page-10-5).

22 of 105

<span id="page-21-2"></span>**7.1.7 Machine Manifest**

<span id="page-21-1"></span>**7.1.6 Execution Manifest**

[Machine Manifest](#page-8-6) holds all configuration information which cannot be assigned to a specific [Executable](#page-9-6) or its instances (the [Processes](#page-8-4)), i.e. which is not already

The contents of a [Machine Manifest](#page-8-6) includes the configuration of [Machine](#page-9-7) properties and features (resources, safety, security, etc.), e.g. configured [Machine States](#page-8-9) and [Function Group States](#page-8-10), resource groups, access right groups, scheduler configuration, SOME/IP configuration, memory segmentation. For details see [\[4\]](#page-10-5).

The [Execution Manifests](#page-8-8) and the [Machine Manifest](#page-8-6) can be transformed from the original standardized ARXML into a platform-specific format (called Processed Manifest), which is efficiently readable at [Machine](#page-9-7) startup. The format transformation can be done either off board at integration time or at deployment time, or on the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Machine](#page-9-7) (by Update and Configuration Management) at installation time.

covered by an [Execution Manifest](#page-8-8) or a [Service Instance Manifest](#page-9-11).

<span id="page-22-0"></span>**7.1.8 Manifest Format**

23 of 105

<span id="page-23-0"></span>**7.2 Execution Management Responsibilities**

<span id="page-23-1"></span>in the [Machine Manifest](#page-8-6) and [Execution Manifests](#page-8-8).

start other [Processes](#page-8-4). c*[\(RS\\_EM\\_00009,](#page-15-4) [RS\\_AP\\_00131\)](#page-14-3)*

[Application](#page-9-3).

for incoming service requests.

and [Execution Manifests](#page-8-8).

24 of 105

[Execution Management](#page-8-1) is responsible for all aspects of [Process](#page-8-4) execution management. A [Process](#page-8-4) is a loaded instance of an [Executable](#page-9-6), which is part of an

[Execution Management](#page-8-1) is started as part of the [AUTOSAR Adaptive Platform](#page-9-0)

[Execution Management](#page-8-1) determines when, and possibly in which order, to start or stop [Processes](#page-8-4), i.e. instances of the deployed [Executables](#page-9-6), based on information

**[SWS\_EM\_01030]**{DRAFT} **Start of Process execution** d [Execution Manage](#page-8-1)[ment](#page-8-1) shall initiate execution of a [Process](#page-8-4) in such a way that the [Process](#page-8-4) cannot

Depending on the [Machine State](#page-8-9) or on any other [Function Group State](#page-8-10), deployed [Executables](#page-9-6) are started during [AUTOSAR Adaptive Platform](#page-9-0) startup or later, however it is not expected that all will begin active work immediately since many [Processes](#page-8-4) will provide services to other [Processes](#page-8-4) and therefore wait and "listen"

[Execution Management](#page-8-1) derives an ordering for startup/shutdown of deployed [Exe](#page-9-6)[cutables](#page-9-6) within the context of Machine and/or Function Group State changes based on declared [Execution Dependencies](#page-8-11) [\[SWS\\_EM\\_01050\]](#page-27-0). The dependencies are

[Execution Management](#page-8-1) is **not** responsible for run-time scheduling of [Processes](#page-8-4) since this is the responsibility of the Operating System [RS\_OSI\_01003]. However, [Ex](#page-8-1)[ecution Management](#page-8-1) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-8-1) from the [Machine Manifest](#page-8-6)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

described in the [Execution Manifests](#page-8-8), see [TPS\_MANI\_01041].

startup phase and is responsible for starting and terminating [Processes](#page-8-4).

Terminate

<span id="page-24-0"></span>**7.3 Process Lifecycle Management**

*Execution States* characterizes the internal lifecycle of a [Process](#page-8-4). In other words, they describe it from the point of view of a [Process](#page-8-4) that is executed. The states visible to

<span id="page-24-6"></span>**Figure 7.3: Execution States**

<span id="page-24-2"></span>**[SWS\_EM\_01053]**{DRAFT} **Execution State Running** d [Execution Management](#page-8-1) shall consider [Process](#page-8-4) initialization complete when the state kRunning is reported.

Please note that [Service Discovery](#page-9-12) can introduce non-deterministic delays and thus is advised to be done after reporting kRunning state. This implies that the [Pro](#page-8-4)[cess](#page-8-4) may not have completed all its initialization when the kRunning state is reported by the [Process](#page-8-4), using the ExecutionClient::ReportExecutionState

**[SWS\_EM\_01055]**{DRAFT} **Initiation of Process termination** d [Execution Man](#page-8-1)[agement](#page-8-1) shall initiate [Process](#page-8-4) termination by sending the SIGTERM signal to the

Note that from the perspective of [Execution Management](#page-8-1), requirement [\[SWS\\_EM\\_01055\]](#page-24-3) only requests the initiation of the steps necessary for termination. On receipt of SIGTERM, a [Process](#page-8-4) acknowledges the request (by reporting the new state to [Execution Management](#page-8-1) using the Execution-Client::ReportExecutionState interface) and then commences the actual

**[SWS\_EM\_01070]**{DRAFT} **Acknowledgement of termination request** d On reception of SIGTERM, the [Process](#page-8-4) shall acknowledge the state change request by reporting kTerminating to [Execution Management](#page-8-1). c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-24-5"></span>**[SWS\_EM\_01071]**{DRAFT} **Initiation of Process self-termination** d A [Process](#page-8-4) shall initiate self-termination by reporting the kTerminating state to [Execution](#page-8-1)

During the Terminating state, the [Process](#page-8-4) is expected to save persistent data and free all internally used resources. The [Process](#page-8-4) indicates completion of the Termi-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Running** perform main functionality

the [Process](#page-8-4) are defined by the ExecutionState enumeration.

**Initializing** application data initialization

<span id="page-24-1"></span>**7.3.1 Execution State**

create process allocate resources

<span id="page-24-3"></span>interface.

<span id="page-24-4"></span>termination.

25 of 105

c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

[Process](#page-8-4). c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

[Management](#page-8-1). c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

nating state by simply exiting (with an appropriate exit code).

AUTOSAR AP Release 19-03

**Terminating** store data, free resources, exit

[Execution Management](#page-8-1) does not require an explicit notification of actual [Process](#page-8-4) termination by the process itself as this would introduce a race condition. Instead, [Execution Management](#page-8-1) as the parent [Process](#page-8-4) can detect termination of the child [Process](#page-8-4) and take the appropriate platform-specific actions such as processing execution dependencies that rely on the Terminated state and thus ensure that there is

Details on the response to "fault" error-codes, e.g. a non-zero exit code, will be defined

Correct *Execution State* reporting performed by [Processes](#page-8-4) is a part of consistent

**[SWS\_EM\_02243]**{DRAFT} **Handling Execution State Running** d After [Process](#page-8-4) creation, [Execution Management](#page-8-1) shall ignore duplicate *Execution State* Running

<span id="page-25-6"></span>**[SWS\_EM\_02244]**{DRAFT} **Handling Execution State Terminating** d After initiation of [Process](#page-8-4) termination, [Execution Management](#page-8-1) shall ignore duplicate *Execution State* Terminating reports and inconsistent backward *Execution State* Running transition reports triggered by a specific [Process](#page-8-4). c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

*Process States* characterize the lifecycle of a [Process](#page-8-4) from the point of view of [Ex](#page-8-1)[ecution Management](#page-8-1). In other words, they represent [Execution Management](#page-8-1) internal tracking of the *Execution States* (see Section [7.3.1\)](#page-24-1). Note that each [Process](#page-8-4)

**[SWS\_EM\_01002]**{DRAFT} **Idle Process State** d The **Idle** Process State shall be the Process State prior to creation of the [Process](#page-8-4) and to resource allocation. c

**[SWS\_EM\_01003]**{DRAFT} **Starting Process State** d The **Starting** Process State shall apply when the [Process](#page-8-4) has been created and resources have been allocated.

**[SWS\_EM\_01004]**{DRAFT} **Running Process State** d The **Running** Process State shall apply to a [Process](#page-8-4) after it has been scheduled and it has reported kRunning Execution State to [Execution Management](#page-8-1). c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-25-4"></span>**[SWS\_EM\_01005]**{DRAFT} **Terminating Process State** d The **Terminating** Process State shall apply either from [Execution Management](#page-8-1) sending SIGTERM signal to the [Process](#page-8-4), or after the [Process](#page-8-4) has decided to self-terminate and informed [Execution Management](#page-8-1) by reporting kTerminating Execution State. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

reports triggered by a specific [Process](#page-8-4). c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

no overlap between these [Processes](#page-8-4) when both are running.

in Section [7.8](#page-75-0) in a future release of this document.

<span id="page-25-1"></span>is independent and therefore has its own *Process State*.

*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_EM\\_00011,](#page-15-5) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-25-5"></span>behavior of [Execution Management](#page-8-1).

<span id="page-25-0"></span>**7.3.2 Process States**

<span id="page-25-2"></span>*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-25-3"></span>c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

26 of 105

The kTerminating and kRunning Execution State indications from [Process](#page-8-4) to [Execution Management](#page-8-1) use the ExecutionClient::ReportExecutionState

**[SWS\_EM\_01006]**{DRAFT} **Terminated Process State** d The **Terminated** Process State shall apply after the [Process](#page-8-4) has terminated and the [Process](#page-8-4) resources have

For [\[SWS\\_EM\\_01006\]](#page-26-2), [Execution Management](#page-8-1) observes the exit status of all [Pro](#page-8-4)[cesses](#page-8-4). The mechanism is implementation dependent but could, for example, use the

From the resource allocation point of view, the **Terminated** Process State is similar to the **Idle** Process State – there is no [Process](#page-8-4) running and no resources are allocated. However from the execution point of view, the **Terminated** Process State is different from **Idle** as it tells [Execution Management](#page-8-1) that the [Process](#page-8-4) has already been executed, terminated and can be now restarted (if needed) as specified in

**Figure 7.4: Process Lifecycle**

[Execution Management](#page-8-1) can derive an ordering for the startup and shutdown of [Processes](#page-8-4) within [State Management](#page-8-7) framework based on the declared [Execu-](#page-8-11)

An [Execution Dependency](#page-8-11) defines the provider of functionality required by a [Pro](#page-8-4)[cess](#page-8-4) necessary for that [Process](#page-8-4) to provide its own functionality. [Execution Man](#page-8-1)[agement](#page-8-1) ensures the dependent [Processes](#page-8-4) are in the state defined by the [Execu-](#page-8-11)

When considering dependencies on [Services](#page-9-9) it is tempting to use [Execution De](#page-8-11)[pendencies](#page-8-11). However general [Service Discovery](#page-9-12) is a better mechanism as services can go ON or OFF at any time and the [Processes](#page-8-4) are expected to cope with this situation. Please note this doesn't mean that [Execution Dependencies](#page-8-11) can't

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tion Dependency](#page-8-11) before the [Process](#page-8-4) defining the dependency is started.

Schedule **Running** Terminate **Terminating**

<span id="page-26-2"></span>API (see Section [8.2.1.3\)](#page-79-2).

POSIX waitpid() API.

[\[SWS\\_EM\\_01066\]](#page-47-1).

**Idle** Execute

<span id="page-26-0"></span>**7.3.3 Startup and Shutdown**

be used to reduce service discovery delays.

<span id="page-26-1"></span>**7.3.3.1 Ordering**

27 of 105

[tion Dependencies](#page-8-11).

been freed. c*[\(RS\\_EM\\_00103,](#page-16-4) [RS\\_AP\\_00131\)](#page-14-3)*

**Starting** process created, resources allocated

AUTOSAR AP Release 19-03

**Terminated** process resources freed

[Execution Dependencies](#page-8-11) are described in the [Execution Manifests](#page-8-8)

Consider a [Process](#page-8-4), DataLogger, which has an [Execution Dependency](#page-8-11) on another [Process](#page-8-4), Storage. For startup this means DataLogger has a [Execution De](#page-8-11)[pendency](#page-8-11) on Storage so the latter is required to be started by [Execution Manage-](#page-8-1)

<span id="page-27-0"></span>**[SWS\_EM\_01050]**{DRAFT} **Start Dependent Processes** d During startup, [Exe](#page-8-1)[cution Management](#page-8-1) shall respect [Execution Dependencies](#page-8-11) by ensuring that any [Processes](#page-8-4) upon which the [Process](#page-8-4) to be started depends have reached the requested [Process State](#page-9-13) before starting the [Process](#page-8-4). c*[\(RS\\_EM\\_00100,](#page-16-5)*

The same [Execution Dependencies](#page-8-11) used to define the startup order are also used to define the shutdown order. However the situation is reversed as [Execution Man](#page-8-1)[agement](#page-8-1) is required to ensure that dependent processes are shutdown **after** the process to ensure that the services required remain available until no longer required.

<span id="page-27-1"></span>**[SWS\_EM\_01051]**{DRAFT} **Shutdown Processes** d During shutdown, [Execution](#page-8-1) [Management](#page-8-1) shall respect [Execution Dependencies](#page-8-11) by ensuring that any [Pro](#page-8-4)[cesses](#page-8-4) upon which the [Process](#page-8-4) to be shutdown depends are not terminated before

Consider the same [Process](#page-8-4), DataLogger, as above which has an [Execution De](#page-8-11)[pendency](#page-8-11) on another [Process](#page-8-4), Storage. For shutdown the [Execution Depen](#page-8-11)[dency](#page-8-11) indicates [Execution Management](#page-8-1) is required to only shutdown Storage after

Note that [\[SWS\\_EM\\_01051\]](#page-27-1) merely requires [Execution Management](#page-8-1) to not terminate the dependent process(s) before shutting down a process. It is not an error if the

If no [Execution Dependencies](#page-8-11) are specified between two [Processes](#page-8-4) then no

The required dependency information is provided by the [Application](#page-9-3) developer. It is adapted to the specific [Machine](#page-9-7) environment at integration time and made available

[Execution Management](#page-8-1) parses the information and uses it to build the startup sequence to ensure that the required antecedent [Processes](#page-8-4) have reached a certain

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

order is imposed and they can be started or shutdown in an arbitrary order.

*Process State* before starting a dependent [Process](#page-89-0) [\[SWS\\_EM\\_01050\]](#page-27-0).

[ment](#page-8-1) before DataLogger so that DataLogger can store its data.

shutting down the [Process](#page-8-4). c*[\(RS\\_EM\\_00100,](#page-16-5) [RS\\_AP\\_00131\)](#page-14-3)*

DataLogger so the latter can flush its data during shutdown.

[Process](#page-8-4) has self-terminated so is not available to be terminated.

[TPS\_MANI\_01041].

**Example 7.1**

*[RS\\_AP\\_00131\)](#page-14-3)*

**Example 7.2**

28 of 105

in the [Execution Manifest](#page-8-8).

[Execution Management](#page-8-1) provides argument passing for a [Process](#page-8-4) containing one or more [StateDependentStartupConfig](#page-90-0) in the role [Process](#page-89-0).[stateDepen](#page-89-1)[dentStartupConfig](#page-89-1). This permits different [Processes](#page-8-4) to be started with different

**[SWS\_EM\_01012]**{DRAFT} **Process Argument Passing** d At the initiation of startup of a [Process](#page-8-4), the aggregated [StartupOption](#page-90-1)s of the [StartupConfig](#page-89-2) referenced by the [StateDependentStartupConfig](#page-90-0) shall be passed to the call of the execfamily based POSIX interface to start the [Process](#page-8-4) by the Operating System based on [\[SWS\\_EM\\_01072\]](#page-28-2), [\[SWS\\_EM\\_01073\]](#page-28-3), [\[SWS\\_EM\\_01074\]](#page-28-4), [\[SWS\\_EM\\_01075\]](#page-28-5),

The first argument on the command-line passed by [Execution Management](#page-8-1) is the

**[SWS\_EM\_01072]**{DRAFT} **Process Argument Zero** d Argument 0 shall be set to

[Execution Management](#page-8-1) supports simple arguments that are passed directly to the [Process](#page-89-0) without any additional processing. Please note that [StartupOption](#page-90-1).[op](#page-90-2)[tionName](#page-90-2) will not be passed to the [Process](#page-89-0) if [StartupOption](#page-90-1).[optionKind](#page-90-3) =

**[SWS\_EM\_01073]**{DRAFT} **Simple Arguments** d For each aggregated [StartupOp](#page-90-1)[tion](#page-90-1) at position n with [StartupOption](#page-90-1).[optionKind](#page-90-3) = [commandLineSimpleForm](#page-85-1) the nth argument shall be [StartupOption.](#page-90-1)[optionArgument.](#page-90-4) c*[\(RS\\_EM\\_00010,](#page-15-6)*

[Execution Management](#page-8-1) supports short form arguments which are typically single characters. All short form arguments begin with a single dash (-) which is not included

**[SWS\_EM\_01074]**{DRAFT} **Short form arguments with option value** d For each aggregated [StartupOption](#page-90-1) at position n with [StartupOption](#page-90-1).[optionKind](#page-90-3) = [com](#page-85-2)[mandLineShortForm](#page-85-2) and with multiplicity of [StartupOption](#page-90-1).[optionArgument](#page-90-4) = 1 the nth argument shall be '-' + [StartupOption](#page-90-1).[optionName](#page-90-2) + ' ' + [Star-](#page-90-1)

Note that requirement [\[SWS\\_EM\\_01074\]](#page-28-4) includes the specification of mandatory

**[SWS\_EM\_01075]**{DRAFT} **Short form Arguments without option value** d For each aggregated [StartupOption](#page-90-1) at position n with [StartupOption](#page-90-1).[optionKind](#page-90-3) = [commandLineShortForm](#page-85-2) and with multiplicity of [StartupOption](#page-90-1).[optionAr](#page-90-4)[gument](#page-90-4) = 0 the nth argument shall be '-' + [StartupOption](#page-90-1).[optionName](#page-90-2) c

[Execution Management](#page-8-1) supports long form arguments which are typically more meaningful to the user than short-form arguments. To distinguish long form arguments

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tupOption](#page-90-1).[optionArgument](#page-90-4) c*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-28-5"></span>whitespace; this is indicated by ' ' in the requirement text.

[\[SWS\\_EM\\_01076\]](#page-29-5) and [\[SWS\\_EM\\_01077\]](#page-29-6). c*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00131\)](#page-14-3)*

name of the [Executable](#page-9-6). c*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-28-3"></span>[commandLineSimpleForm](#page-85-1) and can be omitted.

<span id="page-28-4"></span>in the [StartupOption](#page-90-1).[optionName](#page-90-2).

*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00131\)](#page-14-3)*

29 of 105

<span id="page-28-0"></span>**7.3.3.2 Arguments**

<span id="page-28-2"></span>name of the [Executable](#page-9-6).

*[RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-28-1"></span>arguments.

from short form the former begin with a double dash (--) which is not included in the

**[SWS\_EM\_01076]**{DRAFT} **Long form Arguments with option value** d For each aggregated [StartupOption](#page-90-1) at position n with [StartupOption](#page-90-1).[optionKind](#page-90-3) = [com](#page-85-3)[mandLineLongForm](#page-85-3) and with multiplicity of [StartupOption](#page-90-1).[optionArgument](#page-90-4) = 1 the nth argument shall be '--' + [StartupOption](#page-90-1).[optionName](#page-90-2) + '=' + [StartupOp-](#page-90-1)

**[SWS\_EM\_01077]**{DRAFT} **Long form Arguments without option value** d For each aggregated [StartupOption](#page-90-1) at position n with [StartupOption](#page-90-1).[optionKind](#page-90-3) = [commandLineLongForm](#page-85-3) and with multiplicity of [StartupOption](#page-90-1).[optionArgument](#page-90-4) = 0 the nth argument shall be '--' + [StartupOption](#page-90-1).[optionName](#page-90-2) c*[\(RS\\_EM\\_00010,](#page-15-6)*

[Execution Management](#page-8-1) initializes environment variables for [Processes](#page-8-4). [Process](#page-8-4) specific environment variables are configured in its [Execution Manifest](#page-8-8). [Machine](#page-9-7) specific environment variables are configured in the [Machine Manifest](#page-8-6). During run-

**[SWS\_EM\_02246]**{DRAFT} **Process specific Environment Variables** d [Execu](#page-8-1)[tion Management](#page-8-1) shall prepare environment variables based on the configuration from [Process](#page-89-0).[stateDependentStartupConfig](#page-89-1).[startupConfig](#page-90-5).[envi](#page-89-3)[ronmentVariable](#page-89-3) and pass them during a process start. c*[\(RS\\_EM\\_00010,](#page-15-6)*

**[SWS\_EM\_02247]**{DRAFT} **Machine specific Environment Variables** d [Execu](#page-8-1)[tion Management](#page-8-1) shall prepare environment variables based on the configuration from [Machine](#page-87-0).[environmentVariable](#page-87-1) and pass them during a process start. c

Please note that AUTOSAR meta model (see [\[4\]](#page-10-5)) uses [TagWithOptionalValue](#page-91-2) for environment variables definition ([TPS\_MANI\_01208] and [TPS\_MANI\_01209]). As explained there, the value ([TagWithOptionalValue](#page-91-2).[value](#page-91-3)) can be omitted as a

**[SWS\_EM\_02249]**{DRAFT} **Missing value from Environment Variable definition** d Whenever [Execution Manifest](#page-8-8) finds environment variable definition, that have [TagWithOptionalValue](#page-91-2).[value](#page-91-3) missing, it should use empty string as a value for

<span id="page-29-3"></span>**[SWS\_EM\_02248]**{DRAFT} **Environment Variables precedence** d Whenever the same environment variable is configured within both the [Execution Manifest](#page-8-8) and the [Machine Manifest](#page-8-6) then [Execution Management](#page-8-1) shall use the environment variable value from the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00130,](#page-14-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

this environment variable. c*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00130,](#page-14-4) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-29-1"></span>time environment variables are accessible via POSIX getenv() command.

<span id="page-29-6"></span>[tion](#page-90-1).[optionArgument](#page-90-4) c*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-29-5"></span>[StartupOption](#page-90-1).[optionName](#page-90-2).

<span id="page-29-0"></span>**7.3.3.3 Environment Variables**

<span id="page-29-2"></span>*[RS\\_AP\\_00130,](#page-14-4) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00010,](#page-15-6) [RS\\_AP\\_00130,](#page-14-4) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-29-4"></span>way of specifying environment variable with empty value.

*[RS\\_AP\\_00131\)](#page-14-3)*

*[RS\\_AP\\_00131\)](#page-14-3)*

30 of 105

When the [Machine](#page-9-7) is started, the OS will be initialized first and then [Execution](#page-8-1)

ters and platform-level [Applications](#page-9-3) of the [Adaptive Platform Foundation](#page-9-2) and [Adaptive Platform Services](#page-9-14) are then launched by [Execution Manage](#page-8-1)[ment](#page-8-1). After the [Adaptive Platform Foundation](#page-9-2) and [Adaptive Platform](#page-9-14) [Services](#page-9-14) are up and running, [Execution Management](#page-8-1) continues to launch user-

Please note that an [Application](#page-9-3) consists of one or more [Executables](#page-9-6). Therefore to launch an [Application](#page-9-3), [Execution Management](#page-8-1) starts [Processes](#page-8-4) as

**[SWS\_EM\_01000]**{DRAFT} **Startup order** d The startup order of the platformlevel [Processes](#page-8-4) shall be determined by [Execution Management](#page-8-1) based on [Machine Manifest](#page-8-6) and [Execution Manifest](#page-8-8) information. c*[\(RS\\_EM\\_00100,](#page-16-5)*

OS boot

OS starts the Execution Management

The Execution Management reads the processed manifests and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

Processes of Application Executables are instantiated based on the startup order.

<span id="page-30-3"></span>**Figure 7.5: Startup sequence**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Management](#page-8-1) is launched as one of the OS's initial [Processes](#page-8-4)[1](#page-30-2)

<span id="page-30-0"></span>**7.3.4 Startup Sequence**

level [Applications](#page-9-3).

*[RS\\_AP\\_00131\)](#page-14-3)*

Please see Section [7.1.6.](#page-21-1)

<span id="page-30-2"></span><sup>1</sup>Typically the *init* process

31 of 105

<span id="page-30-1"></span>instances of each [Executable](#page-9-6).

Figure [7.5](#page-30-3) shows the overall startup sequence.

AUTOSAR AP Release 19-03

. Other functional clus-

[Execution Management](#page-8-1) provides support to the [AUTOSAR Adaptive Platform](#page-9-0) for ordered startup and shutdown of [Applications](#page-9-3). This ensures that [Applica](#page-9-3)[tions](#page-9-3) are started before dependent [Applications](#page-9-3) use the services that they provide and, likewise, that [Applications](#page-9-3) are shutdown only when their provided ser-

The [Execution Dependencies](#page-8-11), see [TPS\_MANI\_01041] and [TPS\_MANI\_1606] , are configured in the [Execution Manifests](#page-8-8), which are created at integration time

User-level [Applications](#page-9-3) are expected to use the service discovery mechanisms of [Communication Management](#page-8-3) as the primary mechanism for execution sequencing as this is supported both within a [Machine](#page-9-7) and across [Machine](#page-9-7) boundaries. Thus user-level applications should not rely on [Execution Dependencies](#page-8-11) unless strictly necessary. Which [Processes](#page-8-4) are running depends on the current [Function Group](#page-8-10) [States](#page-8-10), including the [Machine State](#page-8-9), see Section [7.4.](#page-35-0) The integrator should ensure that all service dependencies are mapped to State Management configuration,

In real life, specifying a simple dependency to a [Process](#page-8-4) might not be sufficient to ensure that the depending service is actually provided. Since some [Processes](#page-8-4) shall reach a certain *Execution State* (see Section [7.3.1\)](#page-24-1) to be able to offer their services to other [Processes](#page-8-4), the dependency information shall also refer to *Process State* of the [Process](#page-8-4) specified as dependency. With that in mind, the dependency information may be represented as a pair like: <Process>.<ProcessState>. For more details

**Dependency on Running Process State** In case [Process](#page-8-4) B has a simple depen-

**Dependency on Terminated Process State** In case [Process](#page-8-4) D depends on

the dependency section of [Process](#page-8-4) B's [Execution Manifest](#page-8-8).

[cess](#page-8-4) will not terminate until the next [Function Group](#page-8-5) transition.

dency on [Process](#page-8-4) A, the *Running Process State* of [Process](#page-8-4) A is specified in

When [Process](#page-8-4) B has a Running [Execution Dependency](#page-8-11) to [Process](#page-8-4) A, then [Process](#page-8-4) B will only be started once the [Process](#page-8-4) A reports Running state

[Self-terminating Process](#page-8-12) C, the *Terminated Process State* of [Process](#page-8-4) C is specified in the dependency section of [Process](#page-8-4) D's [Execution Manifest](#page-8-8).

If [Process](#page-8-4) D has Terminated [Execution Dependency](#page-8-11) on [Process](#page-8-4) C, then [Process](#page-8-4) D will only be started once [Process](#page-8-4) C reaches the Terminated state.

If a Terminated [Execution Dependency](#page-8-11) is specified on a non selfterminating [Process](#page-8-4) then it will, by definition, time-out as the mentioned [Pro-](#page-8-4)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

based on information provided by the [Application](#page-9-3) developer.

i.e. that all dependent [Processes](#page-8-4) are running when needed.

regarding the *Process States* refer to Section [7.3.2.](#page-25-0)

The following dependency use-cases have been identified:

<span id="page-31-0"></span>**7.3.4.1 Execution Dependency**

vices are no longer required.

to the EM.

32 of 105

**Note:** No use-case has been identified for an [Execution Dependency](#page-8-11) on other Process States, i.e. Idle or Terminating, and therefore these are not supported for

Version information within the [Execution Manifest](#page-8-8) is required since a consuming [Executable](#page-9-6) and its required services might not be compatible with all versions of the producing [Executable](#page-9-6) and its provided services. This also applies to the [Processes](#page-8-4) which are instantiated from these [Executables](#page-9-6). An example for the definition of the version information attached to several [Executables](#page-9-6) can be found in Listing Fig-

**Listing 7.1: Example for Executable versions**

An example for the definition of the [Execution Dependency](#page-8-11) information can be

**Listing 7.2: Example for Executable dependency**

**<EXECUTABLE-REF DEST=**"EXECUTABLE"**>**/Executables/SensorFusion**</EXECUTABLE-**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVR/ ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

— AUTOSAR CONFIDENTIAL —

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Execution Dependency](#page-8-11) configuration.

**<SHORT-NAME>**Executables**</SHORT-NAME>**

**<VERSION>**1.0.3**</VERSION>**

**<VERSION>**1.0.4**</VERSION>**

**<VERSION>**1.0.2**</VERSION>**

**<SHORT-NAME>**Diag**</SHORT-NAME> <VERSION>**1.0.0**</VERSION>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

**PROTOTYPE-REF>**

**MODE-DECLARATION-REF>**

**<MODE-DEPENDENT-STARTUP-CONFIGS> <MODE-DEPENDENT-STARTUP-CONFIG> <EXECUTION-DEPENDENCYS> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**<SHORT-NAME>**RadarSensorVR**</SHORT-NAME>**

**<SHORT-NAME>**RadarSensorVL**</SHORT-NAME>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

<span id="page-32-0"></span>ure [7.1.](#page-32-0)

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE>**

<span id="page-32-1"></span>found in Listing Figure [7.2](#page-32-1)

**</ELEMENTS> </AR-PACKAGE>**

**<PROCESS>**

33 of 105

**REF>**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVL/ ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/Diag/

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

StartupConfigSet\_AA/SensorFusion\_Startup**</STARTUP-CONFIG-REF>**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

[Processes](#page-8-4) are only started by [Execution Management](#page-8-1) if they reference a requested [Machine State](#page-8-9) or [Function Group State](#page-8-10), but not because of configured [Execution Dependencies](#page-8-11). [Execution Dependencies](#page-8-11) are only used to

**[SWS\_EM\_01400]**{DRAFT} **Execution Dependency resolution** d When resolving [Execution Dependencies](#page-8-11), [Execution Management](#page-8-1) shall not attempt to start any [Processes](#page-8-4) that are not part of the same [Function Group State](#page-8-10) as the de-

<span id="page-33-0"></span>**[SWS\_EM\_01001]**{DRAFT} **Execution Dependency error** d If [Execution Man](#page-8-1)[agement](#page-8-1) needs to start [Process](#page-8-4) A that depends on another [Process](#page-8-4) B and [Pro](#page-8-4)[cess](#page-8-4) B is not part of the same [Function Group State](#page-8-10) as [Process](#page-8-4) A, then Execution Management shall return an error (and fail to start [Process](#page-8-4) A). c*[\(RS\\_EM\\_00100,](#page-16-5)*

Let assume that [Process](#page-8-4) "A" depends on the *Running Process State* of a [Process](#page-8-4) "B". At a [Machine State](#page-8-9) transition, [Process](#page-8-4) "A" shall be started, because it references the new [Machine State](#page-8-9). However, [Process](#page-8-4) "B" does not reference that [Ma](#page-8-9)[chine State](#page-8-9), so it is not started. Due to the [Execution Dependency](#page-8-11) between the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF>**

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> </EXECUTION-DEPENDENCYS>**

**</MODE-DEPENDENT-STARTUP-CONFIG> </MODE-DEPENDENT-STARTUP-CONFIGS>**

**</PROCESS>**

*[RS\\_AP\\_00131\)](#page-14-3)*

**Example 7.3**

34 of 105

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**MODE-DECLARATION-REF>**

**MODE-DECLARATION-REF>**

<span id="page-33-1"></span>control a startup or terminate sequence at state transitions.

pending [Process](#page-8-4). c*[\(RS\\_EM\\_00100,](#page-16-5) [RS\\_AP\\_00131\)](#page-14-3)*

two [Processes](#page-8-4), [Process](#page-8-4) "A" would never start running in the new [Machine State](#page-8-9) because it waits forever for [Process](#page-8-4) "B". This is considered to be a configuration error

Please note that requirements [\[SWS\\_EM\\_01400\]](#page-33-1) and [\[SWS\\_EM\\_01001\]](#page-33-0) effectively forbids any [Execution Dependencies](#page-8-11) that spans outside of a single [Function](#page-8-10) [Group State](#page-8-10) (or a [Machine State](#page-8-9)) definition. This is done on purpose, as this kind of dependencies will introduce hidden dependencies between [Function Groups](#page-8-5) and they will not be visible to [State Management](#page-8-7). If dependencies between [Function](#page-8-5) [Groups](#page-8-5) needs to be expressed (e.g. mapping software could have dependency on GPS software), then this should be done inside [State Management](#page-8-7). For more infor-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and shall also cause run time error.

mation see [\[10\]](#page-10-11).

35 of 105

[State Management](#page-8-7) functional cluster defines the operational state of an [AUTOSAR](#page-9-0) [Adaptive Platform](#page-9-0), while [Execution Management](#page-8-1) performs the transitions be-

The [Execution Manifest](#page-8-8) allows to define in which states the [Processes](#page-8-4) have to run (see [\[4\]](#page-10-5)). As mentioned before, a [Process](#page-8-4) is an instance of an [Executable](#page-9-6), which is part of an [Application](#page-9-3). [State Management](#page-8-7) mechanisms grant full control over the set of [Applications](#page-9-3) to be executed and ensures that [Processes](#page-8-4) are only

**Execution State** – An Execution States characterizes the internal lifecycle of each

**Process State** – Process States are managed by an [Execution Management](#page-8-1) in-

An example for the interaction between these states will be shown in section Sec-

[Execution Management](#page-8-1) requires that at least one [Function Group](#page-8-5) will be configured for each [Machine](#page-9-7). This [Function Group](#page-8-5) shall have the name "MachineState" and in this document, this particular [Function Group State](#page-8-10) is named [Ma](#page-8-9)[chine State](#page-8-9). [Machine State](#page-8-9) is meant to represent a global state of [Machine](#page-9-7).

The [Function Group](#page-8-5) "MachineState" has several mandatory states (see [\[SWS\\_EM\\_02250\]](#page-37-4), [\[SWS\\_EM\\_01024\]](#page-38-1) and [\[SWS\\_EM\\_01025\]](#page-39-2)) that are also expected to be configured for each machine. Additional [Machine States](#page-8-9) can be defined on a

[Function Group States](#page-8-10) (including [Machine States](#page-8-9)), define the current set of running [Processes](#page-8-4). Each [Application](#page-9-3) can declare in its [Execution Manifests](#page-8-8) in which [Function Group States](#page-8-10) its [Processes](#page-8-4) shall be running. A [ModeDecla](#page-88-0)[ration](#page-88-0) for each required [Machine State](#page-8-9) has to be defined in the [Machine Man-](#page-8-6)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

executed (and hence resources allocated) when actually needed.

Four different states are relevant for [Execution Management](#page-8-1):

ternal state machine. For details see Section [7.3.2.](#page-25-0)

machine specific basis and are therefore not standardized.

started [Process](#page-8-4), see Section [7.3.1](#page-24-1)

**Machine State** – see Section [7.4.2](#page-35-2)

tion [7.4.4.](#page-42-0)

<span id="page-35-2"></span>**7.4.2 Machine State**

[ifest](#page-8-6) [TPS\_MANI\_03066].

36 of 105

**Function Group State** – see Section [7.4.3](#page-39-1)

<span id="page-35-0"></span>**7.4 State Management**

<span id="page-35-1"></span>**7.4.1 Overview**

tween different states.

[Machine States](#page-8-9) (as well as other [Function Group States](#page-8-10)) are requested by [State Management](#page-8-7). The set of active states is significantly influenced by vehiclewide events and modes. For details on state change management see Section [7.4.5.](#page-43-0)

<span id="page-36-0"></span>**[SWS\_EM\_01032]**{DRAFT} **Machine States configuration** d [Execution Manage](#page-8-1)[ment](#page-8-1) shall obtain configuration of the [Function Group](#page-8-5) "MachineState" from [Ma](#page-8-6)[chine Manifest](#page-8-6) and set-up [Machine States](#page-8-9) management. c*[\(RS\\_EM\\_00101,](#page-16-6)*

The start-up sequence from initial state Startup to the point where [State Man](#page-8-7)[agement](#page-8-7), SM, requests the initial running machine state StateXYZ is illustrated in

<span id="page-36-1"></span>**Figure 7.6: Start-up Sequence – from Startup to initial running state StateXYZ**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.7.](#page-37-5) Here, on receipt of the state change request, [Execution Management](#page-8-1) terminates running [Processes](#page-8-4) and then starts [Processes](#page-8-4) active in the new state before

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

confirming the state change to [State Management](#page-8-7).

*[RS\\_AP\\_00131\)](#page-14-3)*

Figure [7.6.](#page-36-1)

37 of 105

<span id="page-37-5"></span>**Figure 7.7: State Change Sequence – Transition to machine state StateXYZ**

<span id="page-37-4"></span>**[SWS\_EM\_02250]**{DRAFT} **Machine State Startup** d [Execution Management](#page-8-1) shall ensure that Startup state is configured for a [Function Group](#page-8-5) with name "Ma-

**[SWS\_EM\_01023]**{DRAFT} **Self initiation of Machine State Startup transition** d [Execution Management](#page-8-1) shall self initiate the state transition to the Startup [Ma](#page-8-9)[chine State](#page-8-9), as soon as possible after the startup of [Execution Management](#page-8-1). c

Please note that for [Machine State](#page-8-9) transitions, the requirements of section Sec-

<span id="page-37-2"></span>**[SWS\_EM\_02241]**{DRAFT} **Machine State Startup Completion** d Upon completion of [Machine State](#page-8-9) transition to the Startup state, [Execution Management](#page-8-1) shall notify the [State Management](#page-8-7) that the Startup state of [Machine State](#page-8-9) has been

<span id="page-37-3"></span>**[SWS\_EM\_02242]**{DRAFT} **Further Function Group State Changes** d [Execution](#page-8-1) [Management](#page-8-1) shall not self initiate any further [Function Group State](#page-8-10) changes

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

(this includes [Machine State](#page-8-9)) by itself. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-37-0"></span>**7.4.2.1 Startup**

tion [7.4.5](#page-43-0) apply.

38 of 105

<span id="page-37-1"></span>chineState". c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

reached. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

[Execution Management](#page-8-1) will be controlled by other software entities and should not execute any [Function Group State](#page-8-10) changes on its own (with one exception: [\[SWS\\_EM\\_01023\]](#page-37-1)). This creates some expectations towards system configuration. The specification expects that [State Management](#page-8-7) will be configured to run in every [Machine State](#page-8-9) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-9-7). If (for example) system integrator doesn't configure [State Management](#page-8-7) to be started in Startup [Machine State](#page-8-9), then [Ma](#page-9-7)[chine](#page-9-7) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine State](#page-8-9) that doesn't have [State Management](#page-8-7)

Execution Management does not perform shutdown of the Operating System. Instead it is required that at least one [Process](#page-8-4) provides a mechanism to shutdown the Operating System. This [Process](#page-8-4) is expected to be configured to run inside Shutdown [Machine](#page-8-9)

<span id="page-38-1"></span>**[SWS\_EM\_01024]**{DRAFT} **Machine State Shutdown** d [Execution Management](#page-8-1) shall ensure that Shutdown state is configured for a [Function Group](#page-8-5) with name

A request to [Execution Management](#page-8-1) to change the current [Machine State](#page-8-9) to Shutdown is handled the same as any other [Function Group](#page-8-5) state change request. From the point of view of [Execution Management](#page-8-1) all [Function Groups](#page-8-5) are independent and therefore changes to them, can be applied without any side effects. However, from the point of view of [State Management](#page-8-7), where knowledge of the dependencies between different [Function Groups](#page-8-5) exist this may not be true. AUTOSAR assumes that [State Management](#page-8-7) will requests [Machine State](#page-8-9) Shutdown when it's valid to do so; see [\[10\]](#page-10-11) for advice on how to orchestrate shutdown of

As mentioned in Section [7.4.2.1](#page-37-0) AUTOSAR assumes that [State Management](#page-8-7) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons - in which case [State Management](#page-8-7) should remain alive so you can report an error and wait for further instructions. Please note that very purpose of this state is to shutdown [Machine](#page-9-7) (this includes [State Management](#page-8-7)) in a clean manner. Unfortunately this means that at some point [State Management](#page-8-7) will no longer be available to report errors and subsequent errors should be handled

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

configured.

<span id="page-38-0"></span>**7.4.2.2 Shutdown**

the [Machine](#page-9-7).

39 of 105

[State](#page-8-9). See [\[4\]](#page-10-5) [constr\_1618].

"MachineState". c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

through implementation specific mechanisms.

Execution Management does not perform restart of the Operating System. To restart the system it is required that at least one [Process](#page-8-4) provide a mechanism to restart the Operating System. This [Process](#page-8-4) is expected to be be configured to run inside

**[SWS\_EM\_01025]**{DRAFT} **Machine State Restart** d [Execution Management](#page-8-1) shall ensure that Restart state is configured for a [Function Group](#page-8-5) with name "Ma-

From the point of view of [Execution Management](#page-8-1), the Restart state of a [Func](#page-8-5)[tion Group](#page-8-5) with name "MachineState" is very similar to a Shutdown state. For the reasons mentioned in Section [7.4.2.2,](#page-38-0) a state transition to Restart is handled the same as any other [Function Group](#page-8-5) state transition; please see [\[10\]](#page-10-11) for advice on

As mentioned in Section [7.4.2.1](#page-37-0) AUTOSAR assumes that [State Management](#page-8-7) will be configured to run in Restart. The reasons for doing so are the same as for Sec-

If there is a group of functionally coherent [Applications](#page-9-3) installed on the machine, it will be useful to have ability of controlling them together. For that very reason the concept of [Function Groups](#page-8-5) was introduced to [AUTOSAR Adaptive Platform](#page-9-0).

Each [Function Group](#page-8-5) has its own set of [Processes](#page-8-4) and set of states called [Func](#page-8-10)[tion Group States](#page-8-10). Each [Function Group State](#page-8-10) defines which [Processes](#page-8-4) shall be started when [State Management](#page-8-7) requests [Function Group State](#page-8-10) activation from [Execution Management](#page-8-1). Please note that minimal size of a [Function](#page-8-5)

The [Function Groups](#page-8-5) mechanism is very flexible and is intended as a tool used to start and stop [Processes](#page-8-4) of [Applications](#page-9-3). System integrator can assign [Pro](#page-8-4)[cesses](#page-8-4) to a [Function Group State](#page-8-10) and then request it by [State Management](#page-8-7).

In general, [Machine States](#page-8-9) (see Section [7.4.2\)](#page-35-2) are used to control machine lifecycle (startup/shutdown/restart) and [Processes](#page-8-4) of platform level [Applications](#page-9-3), while other [Function Group States](#page-8-10) individually control [Processes](#page-8-4) which belong to groups of functionally coherent user level [Applications](#page-9-3). Please note that this doesn't mean that all [Processes](#page-8-4) of platform level [Applications](#page-9-3) has to be con-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Group](#page-8-5) is one [Process](#page-8-4) and maximum size is implementation limited.

For details on state change management see Section [7.4.5.](#page-43-0)

<span id="page-39-2"></span>Restart [Machine State](#page-8-9). See [\[4\]](#page-10-5) [constr\_1619].

chineState". c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

how to orchestrate restart of the [Machine](#page-9-7).

<span id="page-39-1"></span>**7.4.3 Function Group State**

trolled by [Machine States](#page-8-9).

40 of 105

<span id="page-39-0"></span>**7.4.2.3 Restart**

tion [7.4.2.2.](#page-38-0)

FG2:Diag

Process State

state

FG2:Off

FG2: Off

Figure [7.8](#page-40-0) shows an example of state change sequence where several [Processes](#page-8-4) reference [Machine States](#page-8-9) and [Function Group States](#page-8-10) of two additional [Func](#page-8-5)[tion Groups](#page-8-5) **FG1** and **FG2**. For simplicity, only the three static Process States Idle,

Machine State Startup Running Diagnostics Shutdown

FG2:Running

E

C

FG1:Running

D

FG1:Off

F

different StartupOptions

<span id="page-40-0"></span>**Figure 7.8: State dependent process control**

[terminating Process](#page-8-12), i.e. it terminates after executing once.

configured, as described in Section [7.3.4.1](#page-31-0)

• [Process](#page-8-4) **A** references the [Machine State](#page-8-9) Startup. It is a [Self-](#page-8-12)

• [Process](#page-8-4) **B** references [Machine States](#page-8-9) Startup and Running. It depends on the termination of [Process](#page-8-4) **A**, i.e. an [Execution Dependency](#page-8-11) has been

• [Process](#page-8-4) **C** references [Machine State](#page-8-9) Running only. It terminates when [Ma-](#page-8-9)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[chine State](#page-8-9) Diagnostics is requested by [State Management](#page-8-7).

FG2:Fallback

reference

process transition

Running, and Terminated are shown for each process.

A B

Function Group 1

Function Group 2

Idle Running Terminated Off

FG1:Off

FG2:Off

dependency

selfterminating

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

State

State

A

B

C

D

E

F

41 of 105

AUTOSAR AP Release 19-03

t

• [Processes](#page-8-4) **D** and **E** references [Function Group State](#page-8-10) FG1:Running only and there is no [Execution Dependency](#page-8-11) configured between them. [Execu](#page-8-1)[tion Management](#page-8-1) will start and terminate them in an arbitrary order (e.g. in

• [Process](#page-8-4) **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

state transition and starts again, using a different startup configuration.

<span id="page-41-2"></span>reference simultaneously active states should be considered.

System design and integration should ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all [Processes](#page-8-4) which

**[SWS\_EM\_01107]**{DRAFT} **Function Group configuration** d [Execution Man](#page-8-1)[agement](#page-8-1) shall obtain configuration of the [Function Group](#page-8-5) from the [Machine Man](#page-8-6)[ifest](#page-8-6) to set-up the [Function Group](#page-8-5) specific state management. c*[\(RS\\_EM\\_00101,](#page-16-6)*

A proper system configuration requires that each [Process](#page-8-4) references in its [Execu](#page-8-8)[tion Manifest](#page-8-8) one or more [Function Group States](#page-8-10) (which can be [Machine](#page-8-9)

**[SWS\_EM\_01013]**{DRAFT} **Function Group State** d [Execution Management](#page-8-1) shall support the execution of a specific [Process](#page-89-0), depending on the current [Func](#page-8-10)[tion Group State](#page-8-10) and on information provided in the [Execution Manifests](#page-8-8). c

Each [Process](#page-89-0) is assigned to one or several startup configurations ([StartupCon](#page-89-2)[fig](#page-89-2)), which each can define the startup behavior in one or several [Function Group](#page-8-10) [States](#page-8-10) (including [Machine States](#page-8-9)). For details see [\[4\]](#page-10-5). By parsing this information from the [Execution Manifests](#page-8-8), [Execution Management](#page-8-1) can determine which [Process](#page-89-0)es need to be launched if a specific [Function Group State](#page-8-10) is entered,

<span id="page-41-1"></span>**[SWS\_EM\_01033]**{DRAFT} **Process start-up configuration** d To enable a [Pro](#page-89-0)[cess](#page-89-0) to be launched in multiple [Function Group States](#page-8-10), [Execution Manage](#page-8-1)[ment](#page-8-1) shall be able to configure the [Process](#page-89-0) start-up on every [Function Group](#page-8-10) [State](#page-8-10) change based on information provided in the [Execution Manifest](#page-8-8). c

**[SWS\_EM\_01109]**{DRAFT} **Misconfigured Process - not assigned to a Function Group** d In the event of a misconfigured system, [Execution Management](#page-8-1) shall not start a [Process](#page-8-4) that doesn't reference at least one state. c*[\(RS\\_EM\\_00101,](#page-16-6)*

**[SWS\_EM\_02254]**{DRAFT} **Misconfigured Process - assigned to more than one Function Group** d In the event of a misconfigured system, [Execution Manage](#page-8-1)[ment](#page-8-1) shall not start a [Process](#page-8-4) that references states from more than one [Function](#page-8-5)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

parallel if possible).

<span id="page-41-0"></span>[States](#page-8-9)) of the same [Function Group](#page-8-5).

*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

and which startup parameters are valid.

<span id="page-41-3"></span>*[\(RS\\_EM\\_00009,](#page-15-4) [RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

[Group](#page-8-5). c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

*[RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-41-4"></span>*[RS\\_AP\\_00131\)](#page-14-3)*

42 of 105

Please note AUTOSAR doesn't support the possibility of assigning a single [Process](#page-8-4)

<span id="page-42-1"></span>**[SWS\_EM\_01110]**{DRAFT} **Off States** d Each [Function Group](#page-8-5) (including the [Function Group](#page-8-5) "MachineState") has an Off State which shall be used by [Ex](#page-8-1)[ecution Management](#page-8-1) as default [Function Group State](#page-8-10), if no other state was

Please note that [\[SWS\\_EM\\_01110\]](#page-42-1) and [\[SWS\\_EM\\_01023\]](#page-37-1) together define the very first [Function Group](#page-8-5) state transition after the power up. When [Execution Man](#page-8-1)[agement](#page-8-1) starts it performs [Machine State](#page-8-9) transition from the "Off" state (the de-

[Processes](#page-8-4) reference in their [Execution Manifest](#page-8-8) the states in which they want to be executed. A state can be any [Function Group State](#page-8-10), including a [Machine](#page-8-9) [State](#page-8-9). For details see [\[4\]](#page-10-5), especially "State-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.7](#page-37-5) applies to state changes of any [Function Group](#page-8-5) - just replace "MachineState" by the name of the [Function](#page-8-5) [Group](#page-8-5). On receipt of the state change request, [Execution Management](#page-8-1) terminates no longer needed [Processes](#page-8-4) and then starts [Processes](#page-8-4) active in the new [Func](#page-8-10)[tion Group State](#page-8-10) before confirming the state change to [State Management](#page-8-7). For

Figure [7.9](#page-43-2) shows a simplified example for the interaction between different types of states, after [State Management](#page-8-7) functional cluster has requested different [Func](#page-8-10)[tion Group States](#page-8-10) . One can see the state transitions of the [Function Group](#page-8-5) and the Process and Execution States of one [Process](#page-8-4) which references one state of this [Function Group](#page-8-5), ignoring possible delays and dependencies if several [Pro-](#page-8-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

to more than one [Function Group](#page-8-5), see [\[4\]](#page-10-5) ([constr\_1688]).

requested. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

fault state) to the "Startup" state.

and "Function Groups" chapter.

details see Section [7.4.5.](#page-43-0)

<span id="page-42-0"></span>**7.4.4 State Interaction**

[cesses](#page-8-4) were involved.

43 of 105

**Process**

Process State

allocate resources

<span id="page-43-0"></span>**7.4.5 State Transition**

44 of 105

Start()

FG1 State

**FG1:State1** initial state of Function Group "FG1" (example)

**Idle** (Execution Manifest references FG1:State2)

Execute

schedule

Execution State

**Initializing** application data initialization

ReportExecutionState

create process Terminate

(Running)

Schedule

**Running** perform main functionality

<span id="page-43-2"></span>**Figure 7.9: Interaction between states**

[State Management](#page-8-7) can request to change one or several [Function Group](#page-8-10) [States](#page-8-10) (including the [Machine State](#page-8-9)) from [Execution Management](#page-8-1) by passing pairs of <Function Group><requested State> as parameters. In case of a [Machine](#page-8-9)

<span id="page-43-1"></span>**[SWS\_EM\_01026]**{DRAFT} **State Change** d A state change request by [State Man](#page-8-7)[agement](#page-8-7) shall lead to immediate state transitions and hereof a state change to the

— AUTOSAR CONFIDENTIAL —

[State](#page-8-9) change, the name of the [Function Group](#page-8-5) is "MachineState".

requested [Function Group States](#page-8-10). c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

**Running**

**Arbitration of input data (e.g. state requests, events) to determine current target states**

vehicle management, error management, diagnostics, authorized applications, etc.

ara::com

\*SetState\*(FG1, State2) return \*SetState\*(FG1, State3) (success)

State Transition State Transition

Terminate()

**Terminating** store data, free resources, exit

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ReportExecutionState (Terminating)

Terminate **Terminating**

*optional*

**FG1:State2 FG1:State3**

**Execution Management**

**State Management**

**Starting** process created, resources allocated

*State Transitions managed by EM*

*Process Lifecycle managed by EM*

AUTOSAR AP Release 19-03

return (success)

**Terminated** process resources freed

"waitpid" process terminated

confirm

trigger

[State Management](#page-8-7) can request multiple [Function Group State](#page-8-10) changes sequentially by issuing the next state change request after the last one has been successfully finished, or atomically within the same state change request, which leads to multiple coherent state changes. However, the following restriction applies to avoid undefined behavior while the state transitions are performed by [Execution Manage-](#page-8-1)

**[SWS\_EM\_01034]**{DRAFT} **Deny State Change Request** d [Execution Manage](#page-8-1)[ment](#page-8-1) shall deny state change requests, that are received before all previously requested [Function Group State](#page-8-10) transitions are completed. If a request is denied, [Execution Management](#page-8-1) shall return an error code to the requester of the state tran-

<span id="page-44-3"></span>**[SWS\_EM\_02058]**{DRAFT} **State Transition Timeout** d If a timeout is detected when stopping or starting [Processes](#page-8-4) at a state transition, [Execution Management](#page-8-1) shall return an error code to [State Management](#page-8-7) as the only user of the interface. c

This implies that the state change request blocks until the state transitions are com-

**[SWS\_EM\_02056]**{DRAFT} **State Change Failed** d [Execution Management](#page-8-1) shall return an error code to [State Management](#page-8-7) when other or unspecified errors occur

<span id="page-44-2"></span>**[SWS\_EM\_02057]**{DRAFT} **State Change Successful** d When [Execution Man](#page-8-1)[agement](#page-8-1) succeeds with the requested state transitions, a success code shall be re-

A table that summarized the requirements of this section can be found in Appendix

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-44-0"></span>[ment](#page-8-1):

sition. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-44-1"></span>pleted or until an error is detected.

Section [B.2.1.](#page-92-1)

45 of 105

at a state transition. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

turned to [State Management](#page-8-7). c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

FG\_B

FG\_A

ON

Process

and [\[SWS\\_EM\\_01001\]](#page-33-0)).

46 of 105

if you need more information on this).

state

dependency

<span id="page-45-0"></span>forbidden dependency

**Figure 7.10: Example configuration for state transition**

Before we specify how internals of a state transition works, let's consider an example configuration illustrated in figure Figure [7.10.](#page-45-0) As we can see [Execution De](#page-8-11)[pendencies](#page-8-11) that spans outside of a [Function Group](#page-8-5) and moreover of a single [Function Group State](#page-8-10) are forbidden. The dependency from [Process](#page-8-4) **B** (inside [Function Group](#page-8-5) *FG\_B*) to [Process](#page-8-4) **A** (inside [Function Group](#page-8-5) *FG\_A*) is forbidden, as it would introduce hidden dependencies between [Function Groups](#page-8-5) that are not visible to [State Management](#page-8-7). If system configuration requires this kind of dependencies, please see [\[10\]](#page-10-11) for advice on how to configure them. Dependencies outside of a single [Function Group State](#page-8-10) definition are forbidden, as they would result in starting a [Process](#page-8-4) that is not configured to run in the given State. For more information on [Execution Dependencies](#page-8-11) see chapter Section [7.3.4.1](#page-31-0) ([\[SWS\\_EM\\_01400\]](#page-33-1)

From the above we can conclude that each [Function Group](#page-8-5) is a separate entity and state transition of one [Function Group](#page-8-5) doesn't have side effects on another [Function Group](#page-8-5). Please note that this is true from the point of view of [Execution](#page-8-1) [Management](#page-8-1) and may differ from the point of view of [State Management](#page-8-7) (see [\[10\]](#page-10-11)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ABC

XYZ

In the following requirements, the term "the [Process](#page-8-4) references a State" means that a [Process](#page-89-0) has in its [Execution Manifest](#page-8-8) an aggregation of [StateDepen](#page-90-0)[dentStartupConfig](#page-90-0) in the role [Process](#page-89-0).[stateDependentStartupConfig](#page-89-1) with an instanceRef to a [ModeDeclaration](#page-88-0) in the role [StateDependentStartupCon-](#page-90-0)

CurrentState is the current (currently active) State, of a [Function Group](#page-8-5) for which the state transition was requested; or the current [Machine State](#page-8-9) if the [Func](#page-8-5)[tion Group](#page-8-5) has "MachineState" name. In short this is a [Function Group](#page-8-10)

RequestedState is the state that will become the CurrentState, once the state

In other words CurrentState is the starting point of the transition, the list of the [Pro](#page-8-4)[cesses](#page-8-4) that should be currently running inside the [Function Group](#page-8-5) (please note the existence of [Self-terminating Processes](#page-8-12)). RequestedState is a destination point of the state transition, the list of the [Processes](#page-8-4) that will be running inside of the [Function Group](#page-8-5) once the state transition finishes successfully (please note the

StartupConfig it is a [StateDependentStartupConfig](#page-90-0) that is aggregated in the

State transition is a complicated process, however it is composed out of three simple

• Terminate all [Processes](#page-8-4) that are currently running and are not needed in the

• Restart all [Processes](#page-8-4) that are currently running and have StartupConfig that

• Start all [Processes](#page-8-4) that are not running currently and are needed in the Re-

Please see Section [7.3.1](#page-24-1) and Section [7.3.2](#page-25-0) for more detail information on how [Exe](#page-8-1)[cution Management](#page-8-1) handles termination and start of [Processes](#page-8-4) (restart is a se-

**[SWS\_EM\_01060]**{DRAFT} **State transition - termination behavior** d On state transition [Execution Management](#page-8-1) shall terminate all [Processes](#page-8-4) that references the CurrentState in its [Execution Manifest](#page-8-8), but don't references the RequestedState and have [Process State](#page-9-13) different than [Idle or Terminated].

<span id="page-46-1"></span>**[SWS\_EM\_02251]**{DRAFT} **State transition - restart behavior** d On state transition [Execution Management](#page-8-1) shall terminate all [Processes](#page-8-4) that references the CurrentState in its [Execution Manifest](#page-8-8), but references the RequestedState with different StartupConfig and have [Process State](#page-9-13) different than [Idle or Termi-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

role [Process](#page-89-0).[stateDependentStartupConfig](#page-89-1) for a given [Process](#page-8-4).

differs between the CurrentState and the RequestedState

[fig](#page-90-0).[functionGroupState](#page-90-6) that belongs to that State.

existence of [Self-terminating Processes](#page-8-12)).

[State](#page-8-10) or [Machine State](#page-8-9).

transition finishes successfully.

RequestedState

questedState

<span id="page-46-0"></span>quence of termination and start).

c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

nated]. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

logical steps:

47 of 105

Please note that [\[SWS\\_EM\\_02251\]](#page-46-1) only request a termination of [Processes](#page-8-4), the start part will fall under [\[SWS\\_EM\\_01066\]](#page-47-1) requirement thus making the restart complete.

[Execution Management](#page-8-1) monitors the time required by each [Process](#page-8-4) to terminate. The default value of the [Process](#page-8-4) termination timeout is defined by the system integrator in the [Machine Manifest](#page-8-6), see [TPS\_MANI\_03151]. This value may be overwritten for individual [Processes](#page-8-4) by defining the [Process](#page-8-4) termination timeout parameter

**[SWS\_EM\_01065]**{DRAFT} **State transition - Process termination timeout monitoring** d [Execution Management](#page-8-1) shall monitor the time required by the [Process](#page-8-4) to terminate (the time needed by the [Process](#page-8-4) to reach the Terminated [Process](#page-9-13)

<span id="page-47-5"></span>**[SWS\_EM\_02255]**{DRAFT} **State transition - Process termination timeout reaction** d In case a [Process](#page-8-4) termination timeout occurred, [Execution Manage](#page-8-1)[ment](#page-8-1) shall request the [Operating System](#page-8-2) to terminate the underlying process. c

On multi-process POSIX platforms, this could be achieved using a SIGKILL signal.

<span id="page-47-3"></span>**[SWS\_EM\_02252]**{DRAFT} **State transition - Process termination timeout reporting** d When the termination of a [Process](#page-8-4) resulted in the timeout, [Execution Man-](#page-8-1)

• Notify [Platform Health Management](#page-9-15) about the timeout (using a Health

• Report error code back to [State Management](#page-8-7) to indicate that the State

<span id="page-47-1"></span>**[SWS\_EM\_01066]**{DRAFT} **State transition - start behavior** d On state transition [Execution Management](#page-8-1) shall start all [Processes](#page-8-4) that references the RequestedState in its [Execution Manifest](#page-8-8) and have [Process State](#page-9-13) that is [Idle or

[Execution Management](#page-8-1) monitors the time required by each [Process](#page-8-4) to start. The value of the [Process](#page-8-4) start-up timeout is defined by the system integrator in the [Exe-](#page-8-8)

**[SWS\_EM\_02253]**{DRAFT} **State transition - Process start-up timeout monitoring** d [Execution Management](#page-8-1) shall monitor the time required by the [Process](#page-8-4) to startup (the time needed by the [Process](#page-8-4) to reach the Running [Process State](#page-9-13)). c

**[SWS\_EM\_02256]**{DRAFT} **State transition - Process start-up timeout reaction** d In case a [Process](#page-8-4) start-up timeout occurred, [Execution Management](#page-8-1) shall request [Process](#page-8-4) termination. If [Process](#page-8-4) doesn't terminate as requested, [Execution Man](#page-8-1)[agement](#page-8-1) shall request the [Operating System](#page-8-2) to terminate the underlying process.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-47-0"></span>in the [Execution Manifest](#page-8-8), see [TPS\_MANI\_03150].

Channel), to initiate appropriate recovery actions.

[State](#page-9-13)). c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

[agement](#page-8-1) shall perform following actions:

change request cannot be fulfilled.

Terminated]. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-47-4"></span>[cution Manifest](#page-8-8), see [TPS\_MANI\_03149].

c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-47-6"></span>*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-47-2"></span>c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

48 of 105

*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

**[SWS\_EM\_01068]**{DRAFT} **State transition - Process start-up timeout reporting** d When the start-up of a [Process](#page-8-4) resulted in the timeout, [Execution Management](#page-8-1)

• Notify [Platform Health Management](#page-9-15) about the timeout (using a Health

• Report error code back to [State Management](#page-8-7) to indicate that the State

When starting new [Processes](#page-8-4), [Execution Management](#page-8-1) is obligated to perform dependency resolution. When doing so it may came across a configuration where [Process](#page-8-4) B depends on [Process](#page-8-4) A, but [Process](#page-8-4) A needs to be restarted during

FG2:Off FG2:Fallback Function Group 2

Process State

<span id="page-48-2"></span>**Figure 7.11: Dependency resolution during state change**

<span id="page-48-1"></span>**[SWS\_EM\_02245]**{DRAFT} **Dependency resolution during state change** d [Ex](#page-8-1)[ecution Management](#page-8-1) shall ensure that [Execution Dependency](#page-8-11) resolution is performed against the [Processes](#page-8-4) that are configured for RequestedState. c

Please note that [\[SWS\\_EM\\_02245\]](#page-48-1) doesn't bring new functionality to state transition. It merely ensures that [\[SWS\\_EM\\_02251\]](#page-46-1) and [\[SWS\\_EM\\_01066\]](#page-47-1) are performed on [Process](#page-8-4) A, before [\[SWS\\_EM\\_01066\]](#page-47-1) is performed on [Process](#page-8-4) B. If this order is not ensured then [\[SWS\\_EM\\_02245\]](#page-48-1) could not be satisfied as [Process](#page-8-4) A will be a

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-48-0"></span>[Process](#page-8-4) that is configured for CurrentState and not for RequestedState.

FG2:Running

Channel), to initiate appropriate recovery actions.

state change. Please see Figure [7.11](#page-48-2) for more details.

change request cannot be fulfilled.

shall perform following actions:

c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

Idle Running Terminated

*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

Idle Running Terminated

State

A

B

49 of 105

AUTOSAR AP Release 19-03

t

dependency on process A "Running"

different StartupOptions

A B

**[SWS\_EM\_01067]**{DRAFT} **Finish of a successful state transition** d When all operation required for a state transition has been performed successfully, [Exe](#page-8-1)[cution Management](#page-8-1) shall consider the transition to be complete, set the CurrentState to the RequestedState and report success back to [State Manage-](#page-8-7)

<span id="page-49-1"></span>**[SWS\_EM\_01028]**{DRAFT} **Get State Information** d [Execution Management](#page-8-1) shall provide an interface to retrieve the current [Function Group State](#page-8-10) by passing

In case the current [Machine State](#page-8-9) shall be retrieved, the identifier of the "Ma-

As well as potentially returning the requested state information the interface to retrieve the current [Function Group State](#page-8-10) also returns information on whether or not the requested information can be provided. The possible responses are specified

**[SWS\_EM\_02044]**{DRAFT} **State Change in Progress** d If [Execution Manage](#page-8-1)[ment](#page-8-1) performs a state transition of the [Function Group](#page-8-5) for which state information is requested, [Execution Management](#page-8-1) shall return to the requester of the state information that it's busy and cannot provide a current state. c*[\(RS\\_EM\\_00101,](#page-16-6)*

<span id="page-49-3"></span>**[SWS\_EM\_02049]**{DRAFT} **State Change Failed** d If the last state change of the [Function Group State](#page-8-10), for which state information is requested, failed, then [Exe](#page-8-1)[cution Management](#page-8-1) shall return an error code to the requester of the state informa-

<span id="page-49-4"></span>**[SWS\_EM\_02050]**{DRAFT} **State Information Success** d If [Execution Manage](#page-8-1)[ment](#page-8-1) can successfully provide the requested state information, [Execution Man](#page-8-1)[agement](#page-8-1) shall return a success code to the requester of the state information. c

A table that summarized the requirements of this chapter can be found in Appendix

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

a [Function Group](#page-8-5) identifier as parameter. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

[ment](#page-8-7). c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

chineState" [Function Group](#page-8-5) has to be used.

tion. c*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00101,](#page-16-6) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-49-2"></span>by [\[SWS\\_EM\\_02044\]](#page-49-2), [\[SWS\\_EM\\_02049\]](#page-49-3) and [\[SWS\\_EM\\_02050\]](#page-49-4).

<span id="page-49-0"></span>**7.4.6 State Information**

*[RS\\_AP\\_00131\)](#page-14-3)*

Section [B.2.2.](#page-93-0)

50 of 105

<span id="page-50-0"></span>**7.5 Application Recovery Actions**

[Execution Management](#page-8-1) is responsible for the state dependent management of [Process](#page-8-4) start/stop, so it has to have the special right to start and stop [Processes](#page-8-4).

The [Platform Health Management](#page-9-15) monitors [Processes](#page-8-4) and could trigger a [Re](#page-9-16)[covery Action](#page-9-16) in case any [Process](#page-8-4) behaves not within the specified parameters.

The [Recovery Actions](#page-9-16) are defined by the integrator based on the software architecture requirements for the [Platform Health Management](#page-9-15) and configured in the

**Figure 7.12: Adaptive Platform - Recovery Action Architecture**

<span id="page-50-4"></span>**[SWS\_EM\_02076]**{DRAFT} **Get Process States Information** d [Execution Man](#page-8-1)[agement](#page-8-1) shall provide an inter functional cluster interface for [Platform Health](#page-9-15)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-50-1"></span>**7.5.1 Overview**

[Execution Manifest](#page-8-8).

<span id="page-50-2"></span>**7.5.2 Process State Information**

51 of 105

<span id="page-50-3"></span>**7.5.2.1 Get Process States Information**

[Management](#page-9-15) to receive a list of all currently running [Process](#page-8-4)es. c*[\(RS\\_EM\\_00013,](#page-15-7)*

<span id="page-51-10"></span>**[SWS\_EM\_02077]**{DRAFT} **Process State Transition Event** d [Execution Man](#page-8-1)[agement](#page-8-1) shall call an inter functional cluster interface provided by [Platform Health](#page-9-15) [Management](#page-9-15) to report [Process](#page-8-4) state changes. c*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-51-4"></span>**[SWS\_EM\_01016]**{DRAFT} **Process Restart** d [Execution Management](#page-8-1) shall provide an inter functional cluster interface to restart a specific [Process](#page-8-4) on the request

<span id="page-51-7"></span>**[SWS\_EM\_01062]**{DRAFT} **Process Restart Behavior** d [Execution Management](#page-8-1) shall restart a specific [Process](#page-8-4) on the request from the [Platform Health Man-](#page-9-15)

<span id="page-51-8"></span>**[SWS\_EM\_01063]**{DRAFT} **Process Restart Failed** d [Execution Management](#page-8-1) shall return an error code to the requester of the [Process](#page-8-4) restart when the [Process](#page-8-4)

**[SWS\_EM\_01064]**{DRAFT} **Process Restart Successful** d When [Execution](#page-8-1) [Management](#page-8-1) succeeds with restarting the [Process](#page-8-4), a success code shall be returned

Remark: The Process Restart IFC API is a powerfull but also a critical API. The integrator should be sure about all consequences when using this API. Usually such an API could be used to restart the State Manager, all other scenarious might become

<span id="page-51-5"></span>**[SWS\_EM\_01018]**{DRAFT} **Enter Safe State** d [Execution Management](#page-8-1) shall provide an inter functional cluster interface to force [Execution Management](#page-8-1) to switch to specific [Function Group States](#page-8-10) (which can include a [Machine State](#page-8-9)) on the request from the [Platform Health Management](#page-9-15). c*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-51-6"></span>**[SWS\_EM\_01061]**{DRAFT} **Enter Safe State Behavior** d An Enter Safe State request shall stop any currently "ongoing" state transition and process the transition to the Safe State. [Execution Management](#page-8-1) shall ignore any incoming requests

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

from the [Platform Health Management](#page-9-15). c*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-51-9"></span>restart could not be finished successfully. c*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

to the requester of the [Process](#page-8-4) restart. c*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

*[RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-51-1"></span>**7.5.3 Recovery Actions**

<span id="page-51-2"></span>**7.5.3.1 Process Restart**

complex.

52 of 105

<span id="page-51-3"></span>**7.5.3.2 Enter Safe State**

<span id="page-51-0"></span>**7.5.2.2 Process State Transition Event**

[agement](#page-9-15). c*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

for "process restart" recovery action from [Platform Health Management](#page-9-15) and any state change request from [State Management](#page-8-7) after "Enter Safe State" received. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[\(RS\\_EM\\_00013,](#page-15-7) [RS\\_AP\\_00131\)](#page-14-3)*

53 of 105

<span id="page-53-0"></span>**7.6 Deterministic Execution**

event-driven or cyclic; i.e. time-driven.

the behavior in the absence of errors.

given deadline (a point in time).

ways produces the same output.

depends on the system and on the safety goals.

calculation. For details see [7.6.2.](#page-55-0)

In real-time systems, deterministic execution often means, that a calculation of a given set of input data always produces a consistent output within a bounded time, i.e. the

In the context of [Execution Management](#page-8-1), the term "calculation" can apply to execution of a thread, a [Process](#page-8-4), or a group of [Processes](#page-8-4). The calculation can be

It is also worthwhile to note that determinism must be distinguished from other nonfunctional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines

There are multiple elements in determinism and here we distinguish them as follows:

• Time Determinism: The output of the calculation is always produced before a

• Data Determinism: Given the same input and internal state, the calculation al-

• Full Determinism: Combination of Time and Data Determinism as defined above.

In particular, deterministic behavior is important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

Expected use cases of the [AUTOSAR Adaptive Platform](#page-9-0) where such determinism

• Software Lockstep: To execute ASIL C/D applications with high computing performance demands, specific measures, such as software lockstep are required, due to high transient hardware error rates of high performance microprocessors. Software lockstep is a technique where the calculation is done redundantly through two different execution paths and the results are compared. To make the redundant calculations comparable, software lockstep requires a fully deterministic

• Reuse of verified software: The deterministic subsystem shows the same behavior on different platforms which satisfy the performance and resource needs of the subsystem, regardless of other differences in each environment, such as existence of unrelated applications. Examples include the different development and simulation platforms. Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem is deployed on and don't need to be repeated.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-53-1"></span>**7.6.1 Determinism**

behavior is reproducible.

is required include:

54 of 105

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve this, sufficient and guaranteed computing resources (processor time, memory, service response times etc.) should be assigned to the software entities that perform the calculation. For more information on resources see

Non-deterministic "best-effort" [Processes](#page-8-4) can request guaranteed minimum resources for basic functionality, and additionally can have maximum resources specified for monitoring purposes. However, if Time Determinism is requested, the resources must be guaranteed at any time, i.e. minimum and maximum resources are identical.

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this must be treated as an error and recovery actions must be initiated. In nondeterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can be tolerated and mitigated without dedicated error

Fully-Deterministic behavior additionally requires Data Determinism, however in many

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results always need to be exactly

A common approach to verify Data Determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent. Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-54-0"></span>**7.6.1.1 Time Determinism**

chapter [7.7.](#page-68-0)

management.

cases Time Determinism is sufficient.

the same, assuming the same initial internal state.

requiring the use of dedicated hardware.

<span id="page-54-1"></span>**7.6.1.2 Data Determinism**

<span id="page-54-2"></span>**7.6.1.3 Full Determinism**

55 of 105

Determinism must be guaranteed.

Currently, only Full Deterministic behavior of one [Process](#page-8-4) is supported. Determinism of a cluster of [Processes](#page-8-4) on one or even several machines needs extensions of the

Non-deterministic behavior may arise from different reasons; for example insufficient computing resources, or uncoordinated access of data, potentially by multiple threads running on multiple processor cores. The order in which the threads access such data

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculations, sporadic unrelated events, race conditions, deviating random numbers etc., i.e. for the same input and initial conditions it always produces the same result within

As explained in [7.6.1,](#page-53-1) future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specify mechanisms which support deterministic multithread execution to support high performance software lockstep so-

• Safety goals for Highly Automated Driving (HAD) systems can be up to ASIL D.

• High Performance Computing (HPC) demands can only be met by non automotive-grade, e.g. consumer electronics (CE), microprocessors, which have high transient hardware error rates compared to automotive-grade microcontrollers. Most likely no such microprocessor is available for ASIL above B, at

• To deal with high error rates, ASIL C/D HAD applications require specific measures, in particular software lockstep, where execution is done redundantly

• To make these redundant calculations comparable, software lockstep requires a

• To meet HPC demands, highly predictable and reliable multi-threading must be

Figure [7.13](#page-56-0) shows a simplified example for a possible software lockstep architecture.

Two redundant [Processes](#page-8-4), which run in an internal cycle, get in each cycle the same input data via regular interfaces of [Communication Management](#page-8-3) and produce (in

[Execution Management](#page-8-1) provides [DeterministicClient](#page-9-17) APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the absence of errors) the same results, due to full deterministic execution.

through two different paths and the result is compared to detect errors.

[Communication Management](#page-8-3), which have not been specified yet.

will affect the result, which makes it non-deterministic ("race condition").

<span id="page-55-0"></span>**7.6.2 Redundant Deterministic Execution**

lutions. Here are some additional rationales behind it:

least for the parts relevant to the design.

fully deterministic calculation as defined in [7.6.1.3.](#page-54-2)

a given time.

supported

56 of 105

random numbers. In case of software lockstep, the [DeterministicClient](#page-9-17) interacts with an optional software lockstep framework to ensure identical behavior of the redundantly executed [Processes](#page-8-4). [DeterministicClient](#page-9-17) interacts with [Commu-](#page-8-3)

For each execution cycle, the software lockstep framework synchronizes input data in cooperation with [Communication Management](#page-8-3), makes sure that random numbers and activation time stamps are identical for the redundantly executed [Processes](#page-8-4), synchronizes triggering of execution, and compares the output to detect failures (e.g. transient processor core or memory errors due to radiation) in one of the redundant [Processes](#page-8-4). This infrastructure layer can span over multiple hardware instances and

Details of the software lockstep framework are out of scope of the Adaptive Platform specification. The interaction with [DeterministicClient](#page-9-17) and [Communication](#page-8-3) [Management](#page-8-3) depends on hardware architecture and specific platform design and is a USP of platform providers; so this can only be partly specified in later releases.

user process

input data output data

synchronization with activation cycle

**DeterministicClient**

**software lockstep framework synchronize input and redundant execution, compare output**

<span id="page-56-0"></span>**redundant** user process

**Figure 7.13: Software Lockstep in a typical data flow processing**

In case of restart of one of the [Processes](#page-8-4) as an error recovery action due to errors detected when comparing the results, the internal states (i.e. internal memory) need to be resynchronized. To do so, both redundant [Processes](#page-8-4) might need to be re-

The [AUTOSAR Adaptive Platform](#page-9-0) needs to provide some library functions to support redundant deterministic execution with sufficient isolation. The library functions

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**DeterministicClient**

synchronization with activation cycle

**Communication Management** 

**Communication Management**

Figure [7.14](#page-57-0) zooms into one of the redundantly executed [Processes](#page-8-4).

([DeterministicClient](#page-9-17)) run in the context of the user [Process](#page-8-4).

[nication Management](#page-8-3) to synchronize data handling with cycle activation.

is implementation specific.

details not yet specified

57 of 105

initialized or even restarted.

data flow

user process producing data

AUTOSAR AP Release 19-03

user process consuming data

RunWorkerPool()

worker

GetActivationTime() GetNextActivationTime()

worker

Register worker

no interaction

worker

worker

GetRandom()

RunWorkerPool()

**DeterministicClient provide activation cycle control, worker pool, random numbers, activation time**

access input data synchronization with publish output data

activation cycle

**Communication Management service registration and discovery, provide stable input data, receive output data**

<span id="page-57-0"></span>**Figure 7.14: Cyclic Deterministic Execution**

Cyclic [Process](#page-8-4) behavior is controlled by a wait point API. The API returns a code to control the process mode (register services/ service discovery/ init/ run/ terminate). The execution is triggered by the [DeterministicClient](#page-9-17), depending on a defined period or on received events. Within a [Process](#page-8-4), all input data is available via ara::com (polling-based access only) when execution starts and is stable over one execution

The workload can be deployed to a worker pool API, which allows deterministic execution of a set of container elements (e.g. data sets), which are processed in parallel by the same runnable object (i.e. application function). The runnable object is not allowed to exchange any information while it is running, i.e. it doesn't access data which can be altered by other instances of the runnable object to avoid race conditions. The runnable object instances can physically run in parallel or sequentially in any order. For details

Additional [DeterministicClient](#page-9-17) APIs provide random numbers and activiation time stamps. Common HAD algorithms use particle filters which require random numbers. If used from within the worker pool, the random numbers are assigned to specific container elements to allow deterministic redundant execution. The activation time stamps don't change until the [Process](#page-8-4) reaches its next wait point. For deterministic redundant execution, random number seeds and time stamps need to be synchronized.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::com ara::com

details not yet specified

**user process**

WaitForNextActivation()

cycle. For details see [7.6.3.1.](#page-59-0)

For details see [7.6.3.3](#page-63-0) and [7.6.3.4.](#page-63-1)

see [7.6.3.2.](#page-61-0)

58 of 105

Terminate

Run

Service Discovery Init

Services

AUTOSAR AP Release 19-03

workers joining

At the end of the execution cycle, the [Process](#page-8-4) returns to the wait point and waits for

The APIs of [DeterministicClient](#page-9-17) are standardized and provide abstraction of the application deployment on the actual hardware. The implementation is vendor specific and needs to be configured at integration time individually for each [Process](#page-8-4) which

Different variants of the [DeterministicClient](#page-9-17) might work in a software lockstep environment or stand-alone, to support cyclic execution and deterministic worker pools.

**Figure 7.15: Deterministic Execution Interface**

This section describes the APIs shown in Figure [7.14,](#page-57-0) and how they need to be used by a [Process](#page-8-4) to execute deterministically, so the [Process](#page-8-4) can be transparently inte-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-58-0"></span>**7.6.3 Cyclic Deterministic Execution**

grated into a software lockstep environment.

59 of 105

the next activation.

uses it.

<span id="page-59-0"></span>**7.6.3.1 Control of Cyclic Execution**

Client::WaitForNextActivation.

<span id="page-59-2"></span>[cesses](#page-8-4) in case they are executed redundantly.

ter each of the following sequential steps:

budget needs to be assigned.

assigned.

60 of 105

no dedicated budget needs to be assigned.

[7.6.3.5\)](#page-64-0) needs to be assigned to the "Init" cycle.

wait for the next activation.

<span id="page-59-1"></span>execution of the main thread code within a [Process](#page-8-4).

[Execution Management](#page-8-1) provides an API to trigger and control recurring, i.e. cyclic

**[SWS\_EM\_01301]**{DRAFT} **Cyclic Execution** d [Execution Man](#page-8-1)[agement](#page-8-1) shall provide a blocking wait point API Deterministic-

After the [Process](#page-8-4) has been started by [Execution Management](#page-8-1), it reports ExecutionState kRunning (see [7.3.1\)](#page-24-1) and calls Deterministic-

The [Process](#page-8-4) executes one cycle when Deterministic-Client::WaitForNextActivation returns and then calls the API again to

A return value controls the internal lifecycle (e.g. init, run, terminate) of the [Process](#page-8-4), see Figure [7.14.](#page-57-0) The return codes are used to synchronize the behavior of two [Pro-](#page-8-4)

**[SWS\_EM\_01302]**{DRAFT} **Cyclic Execution Control** d Deterministic-Client::WaitForNextActivation shall return a code to control the execution mode of the calling [Process](#page-8-4). Possible codes are kRegisterServices, kServiceDiscov-

The [Process](#page-8-4) returns to DeterministicClient::WaitForNextActivation af-

**Register Services** – The [Process](#page-8-4) registers its communication services, i.e. the ser-

**Service Discovery** – The [Process](#page-8-4) does communication service discovery. This

**Init** – The [Process](#page-8-4) initializes its internal data structures. The worker pool (see

**Run** – The [Process](#page-8-4) performs one cycle of its normal cyclic execution. This can be

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

vices it offers via [Communication Management](#page-8-3). This should be the only occasion for performing service registering. No other functionality should be performed in this step to limit resource consumption and runtime, so no dedicated

should be the only occasion for performing service discovery, except a service needs to be replaced later (see ([\[SWS\\_EM\\_01304\]](#page-60-1)). No other functionality should be performed in this step to limit resource consumption and runtime, so

[7.6.3.2\)](#page-61-0) can be accessed once or several time sequentially. A budget (see

repeated indefinitely. The worker pool (see [7.6.3.2\)](#page-61-0) can be accessed once or several times sequentially within a cycle. A budget (see [7.6.3.5\)](#page-64-0) needs to be

ery, kInit, kRun, and kTerminate. c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_AP\\_00131\)](#page-14-3)*

Client::WaitForNextActivation. c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_AP\\_00131\)](#page-14-3)*

**Terminate** – The [Process](#page-8-4) prepares to terminate. The actual termination is performed

<span id="page-60-0"></span>**[SWS\_EM\_01303]**{DRAFT} **Cyclic Execution Control Sequence** d The return code of DeterministicClient::WaitForNextActivation shall follow this sequence: kRegisterServices, kServiceDiscovery, kInit, kRun, and kTerminate. Only the code kRun can be returned repeatedly, i.e. more than once. c*[\(RS\\_EM\\_00052,](#page-15-8)*

**[SWS\_EM\_01304]**{DRAFT} **Service Modification** d In case a service which is accessed by the [Process](#page-8-4) needs to be replaced (e.g. due to unavailability) while the kRun cycles are executed, DeterministicClient::WaitForNextActivation shall return kServiceDiscovery once immediately after Deterministic-Client::WaitForNextActivation is called, and then continue with the normal

The service discovery update needs to be triggered by [Communication Manage](#page-8-3)[ment](#page-8-3) in an implementation specific way. Because the service discovery update runs in addition to the kRun execution within a kRun cycle, the worst case execution time estimation and budget assignment need to consider that kRun and kServiceDiscovery

The point in time when DeterministicClient::WaitForNextActivation returns with kRegisterServices, kServiceDiscovery, kInit, kRun (first kRun cycle only, otherwise see below) or kTerminate is implementation specific. In case of redundant

The activation behavior of the kRun-cycles can be realized by [Execution Manage](#page-8-1)[ment](#page-8-1) together with the [Communication Management](#page-8-3) as required by the safety con-

• Periodic activation means that Deterministic-Client::WaitForNextActivation returns periodically based on a defined

• Event-triggered activation means that Deterministic-Client::WaitForNextActivation returns based on the communicationevent-triggers that are configured for the [Process](#page-8-4) from the outside via [Communication Management](#page-8-3), e.g. by external units, events generated due to the arrival of data or timer events. Details are out of scope of the Adaptive

<span id="page-60-2"></span>**[SWS\_EM\_01351]**{DRAFT} **Execution Cycle Time** d Deterministic-Client::WaitForNextActivation shall return with kRun when a configurable cycle time "cycleTimeValue" (see [DeterministicClient](#page-85-4)) has been reached since the last return with kRun (except the kRun-cycle needs to be interrupted or terminated by the implementation specific activation control). c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-60-3"></span>**[SWS\_EM\_01352]**{DRAFT} **Execution Cycle Timeout** d If the [Process](#page-8-4) calls DeterministicClient::WaitForNextActivation within a kRun cycle after the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

might run sequentially within the configured execution cycle time (see below).

according to [\[SWS\\_EM\\_01005\]](#page-25-4), see section [7.3.2.](#page-25-0)

kRun cycle. c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_AP\\_00131\)](#page-14-3)*

execution, the sequences need to be synchronized.

cept. Execution can be triggered via two distinct mechanisms.

<span id="page-60-1"></span>*[RS\\_AP\\_00131\)](#page-14-3)*

period.

61 of 105

Platform specification.

configured cycle time "cycleTimeValue" has been exceeded since the last activation, [Platform Health Management](#page-9-15) shall be notified about the timeout to initiate appro-

<span id="page-61-3"></span>**[SWS\_EM\_01353]**{DRAFT} **Event-triggered Cycle Activation** d If the configured cycle time "cycleTimeValue" is zero, Deterministic-Client::WaitForNextActivation shall be triggered by [Communication](#page-8-3) [Management](#page-8-3) to start the next kRun cycle. The trigger conditions are implementation specific and evaluated by [Communication Management](#page-8-3). c*[\(RS\\_EM\\_00052,](#page-15-8)*

This cyclic behavior can be used in a software lockstep environment to initialize and trigger execution of redundant [Processes](#page-8-4) and compare the results after a cycle has finished. For redundant execution, the execution behavior and its budget (activation timing, computing time, computing resources) should be explicitly visible at integration

[Execution Management](#page-8-1) together with [Communication Management](#page-8-3) initiates service discovery so that in total the behavior is deterministic. Optionally, e.g. if necessary for a software lockstep implementation, all input data as received via [Communi](#page-8-3)[cation Management](#page-8-3) should be available when a cycle starts and guaranteed to be

<span id="page-61-1"></span>**[SWS\_EM\_01305]**{DRAFT} **Worker Pool** d [Execution Management](#page-8-1) shall provide a blocking API DeterministicClient::RunWorkerPool to run a deterministic worker pool to be used within the [Process](#page-8-4) execution cycle. c*[\(RS\\_EM\\_00053,](#page-16-7)*

The worker pool is triggered by the main-thread of the [Process](#page-8-4) in a sequential order. DeterministicClient::RunWorkerPool is blocking and therefore there is no parallelism between the main-thread and the worker pool. The user [Process](#page-8-4) is not allowed to create threads on its own by using normal POSIX mechanisms to avoid the risk of

DeterministicClient::RunWorkerPool registers a "worker" runnable object, along with its parameter object. The parameter contains a set of objects, which are processed in parallel by the same runnable object invoked from multiple workers (e.g. based on POSIX threads) in the pool (see Figure [7.16\)](#page-62-0). This means, the deterministic worker pool is used to process a set of container elements, which are the parameters to the worker. Each element in the container represents a job to be computed. The deterministic distribution of the elements to individual workers is done by using the

**[SWS\_EM\_01306]**{DRAFT} **Processing Container Objects** d Deterministic-Client::RunWorkerPool shall sequentially (using the iterator of input parameter "container") call a method workerRunnable(...) (input parameter "runnableObj") on

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

priate recovery actions. c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_AP\\_00131\)](#page-14-3)*

time to configure [Execution Management](#page-8-1) accordingly.

*[RS\\_AP\\_00131\)](#page-14-3)*

deterministically consistent.

inducing indeterministic behavior.

<span id="page-61-0"></span>**7.6.3.2 Worker Pool**

*[RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-61-2"></span>container iterator.

62 of 105

2

nd set of container elements

every element of "container", by using a worker pool of size "numberOfWorkers". c

The implementation and size of the worker pool (i.e. number of threads) is hidden from the user. The Integrator decides about the size and the implementation and configures a parameter "numberOfWorkers" (see [DeterministicClient](#page-85-4)). The distribution of

> <span id="page-62-0"></span>worker runnable object

**Figure 7.16: Worker Pool Usage**

If the number of required container elements exceeds the number of workers (threads) in the deterministic worker pool, [Execution Management](#page-8-1) can use the worker pool several times sequentially (with unrestricted interleaving), which shall be transparent

To achieve Data Determinism, the parallel workers need to satisfy certain implementation properties, e.g. no exchange of data is allowed between the instances of the runnable object which are processed by the workers. For details see [\[11\]](#page-10-12). Other, more complex solutions which allow interaction between the workers would be possible, but they increase complexity, reduce utilization and transparency, and are error-prone re-

The worker pool runs within the [Process](#page-8-4) context of the caller of this API. It is designed as part of [Execution Management](#page-8-1) to guarantee the deterministic behavior by incor-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

porating it in the DeterministicClient::WaitForNextActivation cycle.

the worker threads to processor cores is left to the Operating System.

iterator

1 st set of container elements

worker pool worker worker worker worker

*[\(RS\\_EM\\_00053,](#page-16-7) [RS\\_AP\\_00131\)](#page-14-3)*

parameter object (container)

to the user of the worker pool.

garding the deterministic behavior.

63 of 105

An example for the implementation of a worker runnable object can be found in [\[11\]](#page-10-12).

object would be the Kalman-filter).

<span id="page-63-0"></span>**7.6.3.3 Random Numbers**

deterministic redundant execution.

in a lockstep environment (see [7.6.2\)](#page-55-0).

<span id="page-63-1"></span>**7.6.3.4 Time Stamps**

64 of 105

*[RS\\_AP\\_00131\)](#page-14-3)*

The aim is to abstract the data processing as far as possible, irrespective of the actual number of available parallel execution paths. Example: a task with N similar subtasks (e.g. N Kalman-filters). The task is assigned to the worker pool and the worker pool processes it using a given worker runnable object (in this example the worker runnable

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (worker runnable objects) could add unnecessary complexity and can lead to extremely heterogeneous runtime utilization, as each worker may have different computing time. This would complicate the planning

<span id="page-63-2"></span>**[SWS\_EM\_01308]**{DRAFT} **Random Numbers** d [Execution Management](#page-8-1) shall provide an API DeterministicClient::GetRandom which provides "Deterministic" random numbers. 'Deterministic" means, that the provided random numbers are identical for [Processes](#page-8-4) which are executed redundantly, including within runnable objects being processed by a worker pool (see [\[SWS\\_EM\\_01305\]](#page-61-1)). c*[\(RS\\_EM\\_00053,](#page-16-7)*

If used from within DeterministicClient::RunWorkerPool, the random numbers are assigned to specific container elements, using the container iterator, to allow

The provision of the seeds for the pseudo random numbers generation is designed as part of [Execution Management](#page-8-1) to guarantee the deterministic behavior by incorpo-

Implementations of [DeterministicClient](#page-9-17) which do not need to support redundant

The deterministic user [Process](#page-8-4) might need timing information while cyclically (see [7.6.3.1\)](#page-59-0) processing its input data in the kRun cycle. The used time value may have an influence on the calculated results. Therefore, [Execution Management](#page-8-1) returns deterministic timestamps that represent the points in time when the current cycle was activated and when the next cycle will be activated, if this value is known. The timestamps are required to be identical for [Processes](#page-8-4) which are executed redundantly, e.g.

<span id="page-63-3"></span>**[SWS\_EM\_01310]**{DRAFT} **Get Activation Time** d [Execution Management](#page-8-1) shall provide an API DeterministicClient::GetActivationTime which provides a deterministic timestamp that represents the point in time when the current kRun

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

rating it in the DeterministicClient::WaitForNextActivation cycle.

execution can provide standard random numbers without specific properties.

of resource deployment, which is necessary for black-box integration.

cycle was activated by DeterministicClient::WaitForNextActivation (see [\[SWS\\_EM\\_01301\]](#page-59-1)). Deterministic means, that the timestamps are identical for [Pro](#page-8-4)[cesses](#page-8-4) which are executed redundantly. Subsequent calls within a cycle shall always

<span id="page-64-1"></span>**[SWS\_EM\_01311]**{DRAFT} **Activation Time Unknown** d If Deterministic-Client::GetActivationTime is called from outside a kRun cycle, [Execution](#page-8-1)

<span id="page-64-2"></span>**[SWS\_EM\_01312]**{DRAFT} **Get Next Activation Time** d [Execution Management](#page-8-1) shall provide an API DeterministicClient::GetNextActivationTime which provides a deterministic timestamp that represents the point in time when the next kRun cycle will be activated by DeterministicClient::WaitForNextActivation (see [\[SWS\\_EM\\_01301\]](#page-59-1)). Deterministic means, that the timestamps are identical for [Processes](#page-8-4) which are executed redundantly. Subsequent calls within a cycle shall

<span id="page-64-3"></span>**[SWS\_EM\_01313]**{DRAFT} **Next Activation Time Unknown** d In case the next activation time is not known when calling Deterministic-Client::GetNextActivationTime, e.g. because of non-equidistant eventtriggered activation, [Execution Management](#page-8-1) shall return kNotAvailable. c

To ensure Time Determinism (see [7.6.1.1\)](#page-54-0), i.e. to make sure that a cyclic deterministic execution within a [Process](#page-8-4) (see [7.6.3.1\)](#page-59-0) is finished at a given deadline we need:

• The integrator needs to assign appropriate resources to the [Process](#page-8-4).

now out of scope of the Adaptive Platform specification.

• [Execution Management](#page-8-1) supports deterministic multithreading to meet high

• The integrator needs to assign appropriate scheduling policies. Details and options other than standard POSIX scheduling policies (see [\[SWS\\_EM\\_01014\]](#page-72-1)) heavily depend on the used Operating System, are vendor specific, and are for

• The integrator needs to configure deadline monitoring, possibly execution budget monitoring, and appropriate recovery actions in case of violations. For more

To make sure that all [Processes](#page-8-4) which use the [Deterministic-](#page-9-17)[Client](#page-9-17) APIs get enough computing resources and can finish their cycle in time, it is in particular important to know when the worker pool (DeterministicClient::RunWorkerPool) is needed within a kInit and kRun DeterministicClient::WaitForNextActivation cycle. Also, a good computing resource utilization can only be achieved if usage of the workers (i.e. of available cores) can be distributed evenly over time. If the application code is known to the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Management](#page-8-1) shall return kNotAvailable. c*[\(RS\\_EM\\_00053,](#page-16-7) [RS\\_AP\\_00131\)](#page-14-3)*

return the same value. c*[\(RS\\_EM\\_00053,](#page-16-7) [RS\\_AP\\_00131\)](#page-14-3)*

always return the same value. c*[\(RS\\_EM\\_00053,](#page-16-7) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00053,](#page-16-7) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-64-0"></span>**7.6.3.5 Real-Time Resources**

performance demand, see [7.6.3.2](#page-61-0)

details on resources see [7.7.](#page-68-0)

65 of 105

integrator, it should not be a problem to analyze the behavior and configure the system accordingly. However, if third party "black box" applications are delivered for integration, their resource demands need to be described in a standardized way, so the integrator has a rough idea about the distribution of resource consumption within a

To describe budget needs within the kInit and kRun cycle, we use a normalized value [NormalizedInstruction](#page-88-1) to specifiy runtime consumption on the target system.

[NormalizedInstruction](#page-88-1) does not reflext the actual number of code instructions,

The following parameters ([DeterministicClientResource](#page-86-1), see [TPS\_MANI\_01200] in [\[4\]](#page-10-5)) are relevant for describing the computing time budget

The parameters are needed to be specified twice per [Process](#page-8-4) which uses [Deter](#page-9-17)[ministicClient](#page-9-17), once for the kInit cycle and once for the kRun cycles ([Determin-](#page-86-2)

This is the normalized runtime consumption on the target system within one cycle, assuming the "worst-case" runtime where the workers would be executed

Defines how much faster the calculations within one cycle can be finished if *numberOfWorkers* (see [7.6.3.2\)](#page-61-0) are physically available, i.e. if enough cores were

This is the normalized sequential runtime at the beginning of the cycle (which mostly cannot be parallelized), before the main usage of the worker pool starts.

This is the normalized sequential runtime at the end of the cycle (which mostly

cannot be parallelized), after the main usage of the worker pool has ended.

The [Process](#page-8-4) uses the worker pool mainly in the middle of the cycle. The first 100 (normalized) instructions are mostly sequential, the next 275 instructions have a benefit

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

available on the machine to perform parallel execution of all workers.

needs of a [Process](#page-8-4) which uses DeterministicClient::RunWorkerPool.

DeterministicClient::WaitForNextActivation-cycle.

but allows the description of comparative resource needs.

[isticClientResourceNeeds](#page-86-2), and [TPS\_MANI\_01199]).

• *speedup* = sequental runtime / parallelized runtime

• *sequentialInstructionsBegin* [NormalizedInstructions]

• *sequentialInstructionsEnd* [NormalizedInstructions]

• *numberOfInstructions* [NormalizedInstructions]

sequentially.

**Examples**

**Example 7.4**

66 of 105

[NormalizedInstruction](#page-88-1) = runtime in sec \* clock frequency in Hz

when using the worker pool, and the last 125 instructions are mostly sequential again.

workers main

**Figure 7.17: Worker pool used in middle of cycle**

The [Process](#page-8-4) runs sequentially throughout most of the cycle and does not benefit in using the worker pool, i.e. the overhead of using the worker pool compensates the

The average speedup, over the complete 500 instructions is 1.3.

0 375 500

0 200

**Figure 7.18: No benefit from worker pool**

— AUTOSAR CONFIDENTIAL —

main thread

• *numberOfInstructions* = 500

• *sequentialInstructionsBegin* = 100

• *sequentialInstructionsEnd* = 125

100

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 200

• *sequentialInstructionsEnd* = 0

• *numberOfWorkers* = 2

• *numberOfWorkers* = 2

main thread

• *speedup* = 1.3

begin of cycle

**Example 7.5**

parallelization gain.

• *speedup* = 1

begin of cycle

67 of 105

AUTOSAR AP Release 19-03

NormalizedInstructions

end of cycle

end of cycle

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

NormalizedInstructions

thread

end of cycle

NormalizedInstructions

**Example 7.6**

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 0

• *sequentialInstructionsEnd* = 0

• *numberOfWorkers* = 3

• *speedup* = 2.9

begin of cycle

68 of 105

The [Process](#page-8-4) fully utilizes the worker pool throughout the cycle.

0 200

**Figure 7.19: Full utilization of worker pool**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

workers

Despite the correct behavior of a particular [Adaptive Application](#page-9-4) in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [\[RS\\_EM\\_00002\]](#page-15-9). As [AUTOSAR Adaptive Platform](#page-9-0) also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key property to

However, [AUTOSAR Adaptive Platform](#page-9-0) cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly

In addition, it is important to consider that [Execution Management](#page-8-1) is only responsible for the correct configuration of the [Machine](#page-9-7). However, enforcing the associated restrictions is usually done by either the [Operating System](#page-8-2) or another [Applica-](#page-9-3)

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to [Processes](#page-8-4). The re-

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the [Processes](#page-8-4) need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the preintegration stage of the [Execution Manifest](#page-8-8)) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific task, e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-68-0"></span>**7.7 Resource Limitation**

depends on the used Operating System.

[tion](#page-9-3) like the Persistency service.

<span id="page-68-1"></span>**7.7.1 Resource Configuration**

out of scope for this specification.

• Application Developer

69 of 105

• CPU time

sources considered in this specification are:

• RAM (e.g. for code, data, thread stacks, heap)

Running state and perform its basic functionality.

cycle time, will usually also be configured here.

ceeded at any time, otherwise an error can be assumed.

The following stakeholders are involved in resource management:

maintain.

However, the exact requirements may depend on the specific use case, e.g.

might vary within a range.

to be considered here.

steps have to be considered:

functional requirements.

group of [Processes](#page-8-4).

[7.7.3.1.](#page-71-1)

70 of 105

context.

• Integrator

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the [Processes](#page-8-4) to be configured. The integrator should assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-8-7) configuration, see section [7.4.](#page-35-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running [Processes](#page-8-4), assuming they are actually used by the [Processes](#page-8-4), several

**–** Assignment of resource criticality to [Processes](#page-8-4), depending on safety and

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of [Processes](#page-8-4) with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical [Processes](#page-8-4) might not. For details see section

**–** If the summarized maximum RAM needs of all [Processes](#page-8-4), which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical [Processes](#page-8-4) cannot just be removed without compromising the [Process](#page-8-4). However, it should be ensured that [Processes](#page-8-4) with high criticality have ready access to their maximum resources at any time, while lower criticality [Processes](#page-8-4) need to share the remaining resources. For details see [7.7.3.4.](#page-73-0)

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a [ResourceGroup](#page-8-13). It may have several properties configured to enable restricting [Applications](#page-9-3) running in the group. Subsequently, each [Process](#page-8-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

is required to belong to a [ResourceGroup](#page-8-13), clarifying how the [Application](#page-9-3) will be

**[SWS\_EM\_02102]**{DRAFT} **Memory control** d [Execution Management](#page-8-1) shall configure the maximum amount of RAM available globally for all [Processes](#page-8-4) belonging to each [ResourceGroup](#page-8-13) when defined in the configuration, before loading a [Process](#page-8-4)

If a [ResourceGroup](#page-8-13) does not have a configured RAM limit, then the [Processes](#page-8-4) are

**[SWS\_EM\_02103]**{DRAFT} **CPU usage control** d [Execution Management](#page-8-1) shall configure the maximum amount of CPU time available globally for all [Processes](#page-8-4) belonging to each [ResourceGroup](#page-8-13) when defined in the configuration, before loading a

If [ResourceGroup](#page-8-13) does not have a configured CPU usage limit, then the [Processes](#page-8-4)

As far as technically possible, the resources which are actually used by a [Process](#page-8-4) should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.7.3.1.](#page-71-1) For RAM monitoring see [7.7.3.4.](#page-73-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

• Detection of misbehavior of the monitored [Process](#page-8-4) to initiate appropriate recovery actions, like [Process](#page-8-4) restart or state change, to maintain the provided

• Protection of other parts of the system by isolating the erroneous [Processes](#page-8-4)

• The resource limit violation or deadline miss is considered a failure and recovery actions may need to be initiated. Therefore the specific violation gets reported to the Platform Health Management, which then starts recovery actions which have been configured beforehand. This will be the standard option for deterministic

For [Processes](#page-8-4) which are attempting to exceed their configured maximum resource

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

[Process](#page-8-4) from this [ResourceGroup](#page-8-13). c*[\(RS\\_EM\\_00005,](#page-15-10) [RS\\_AP\\_00131\)](#page-14-3)*

from this [ResourceGroup](#page-8-13). c*[\(RS\\_EM\\_00005,](#page-15-10) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-70-1"></span>constrained at the system level.

<span id="page-70-0"></span>**7.7.2 Resource Monitoring**

are provided by Platform Health Management.

subsystems (see [7.6.1\)](#page-53-1).

71 of 105

Resource monitoring can serve several purposes, e.g.

functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

needs (see [7.7.1\)](#page-68-1), one of the following alternatives is valid:

<span id="page-70-2"></span>only bound by their implicit memory limit.

• For [Processes](#page-8-4) without hard deadlines, resource violations sometimes can be mitigated without dedicated error recovery actions, e.g. by interrupting execution

• If the OS provides a way to limit resource consumption of a [Process](#page-8-4) or a group of [Processes](#page-8-4) by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed [Processes](#page-8-4). When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a [Process](#page-8-4) by its threads. Generally speaking, [Operat](#page-8-2)[ing System](#page-8-2)s use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

<span id="page-71-3"></span>**[SWS\_EM\_02104]**{DRAFT} **Core affinity** d [Execution Management](#page-8-1) shall configure the Core affinity of the [Process](#page-8-4) initial thread restricting it to a sub-set of cores in

Requirement [\[SWS\\_EM\\_02104\]](#page-71-3) permits the initial thread (the "main" thread of the [Process](#page-8-4)) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the [Operating System](#page-8-2) the sub-set could be a single core. If the [Operating](#page-8-2) [System](#page-8-2) does not support binding to specific cores then the only supported sub-set is

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and continue at a later point in time.

[AUTOSAR Adaptive Platform](#page-9-0).

maximum resource needs are guaranteed.

<span id="page-71-1"></span>**7.7.3.1 CPU Usage**

<span id="page-71-2"></span>**7.7.3.2 Core Affinity**

the entire set of cores.

72 of 105

<span id="page-71-0"></span>**7.7.3 Application-level Resource configuration**

can be configured by [Execution Management](#page-8-1).

the system. c*[\(RS\\_EM\\_00008,](#page-15-11) [RS\\_AP\\_00131\)](#page-14-3)*

Currently available POSIX-compliant [Operating System](#page-8-2)s offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the [AUTOSAR](#page-9-0) [Adaptive Platform](#page-9-0) to enforce a particular scheduling strategy for an entire [Pro-](#page-8-4)

**[SWS\_EM\_01014]**{DRAFT} **Scheduling policy** d [Execution Management](#page-8-1) shall support the configuration of the scheduling policy when launching a [Process](#page-89-0), based on information provided by the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00002,](#page-15-9)*

For the detailed definitions of these policies, refer to [\[12\]](#page-10-13). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It should not be assumed that the scheduling behavior is compatible between different [AUTOSAR Adaptive Platform](#page-9-0) implementations, except that it is

• **[SWS\_EM\_01041]**{DRAFT} **Scheduling FIFO** d [Execution Management](#page-8-1) shall be able to configure FIFO scheduling using policy SCHED\_FIFO. c

<span id="page-72-4"></span>• **[SWS\_EM\_01042]**{DRAFT} **Scheduling Round-Robin** d [Execution Man](#page-8-1)[agement](#page-8-1) shall be able to configure round-robin scheduling using policy

<span id="page-72-5"></span>• **[SWS\_EM\_01043]**{DRAFT} **Scheduling Other** d [Execution Management](#page-8-1) shall be able to configure non real-time scheduling using policy SCHED\_OTHER. c

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. While the aim is to limit CPU time for a [Process](#page-8-4), schedul-

Note that while [Execution Management](#page-8-1) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the [Process](#page-8-4) itself

<span id="page-72-2"></span>**[SWS\_EM\_01015]**{DRAFT} **Scheduling priority** d [Execution Management](#page-8-1) shall support the configuration of a scheduling priority when launching a [Process](#page-89-0), based on information provided by the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00002,](#page-15-9)*

The available priority range and actual meaning of the scheduling priority depends on

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the selected scheduling policy, see [constr\_1620] and [constr\_1621] in [\[4\]](#page-10-5).

be configured individually, depending on the chosen OS.

<span id="page-72-3"></span>a non real-time scheduling policy in a given implementation.

SCHED\_RR. c*[\(RS\\_EM\\_00002,](#page-15-9) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00002,](#page-15-9) [RS\\_AP\\_00131\)](#page-14-3)*

*[\(RS\\_EM\\_00002,](#page-15-9) [RS\\_AP\\_00131\)](#page-14-3)*

to properly configure secondary threads.

ing policies apply to threads.

*[RS\\_AP\\_00131\)](#page-14-3)*

73 of 105

<span id="page-72-0"></span>**7.7.3.3 Scheduling**

<span id="page-72-1"></span>[cess](#page-8-4), but only for its first thread.

*[RS\\_AP\\_00131\)](#page-14-3)*

**7.7.3.3.1 Resource Management**

deterministic and best-effort subsystems.

*[\(RS\\_EM\\_00005,](#page-15-10) [RS\\_AP\\_00131\)](#page-14-3)*

respective [Process](#page-8-4) execution.

74 of 105

<span id="page-73-0"></span>**7.7.3.4 Memory Budget and Monitoring**

where monitoring is a voluntary, configured property.

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as error, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

To guarantee Full Determinism for the entire system, it is important to ensure Freedom

**[SWS\_EM\_02106]**{DRAFT} **ResourceGroup assignment** d [Execution Manage](#page-8-1)[ment](#page-8-1) shall configure the [Process](#page-8-4) according to its [ResourceGroup](#page-8-13) membership. c

To render a function, a [Process](#page-8-4) requires the availability of some amount of memory for its usage (mainly code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and

While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a range of memory that was previously unused should now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the [Process](#page-8-4) under scope, to make it available to

[Execution Management](#page-8-1) should ensure that the entire memory range that deterministic [Processes](#page-8-4) may be using is available at the start and for the whole duration of the

In order to provide sufficient memory at the beginning of the execution of a [Process](#page-8-4),

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of [Processes](#page-8-4) cannot adversely affect the behavior of other [Processes](#page-8-4).

<span id="page-73-1"></span>from Interference, which the [ResourceGroup](#page-8-13) contribute to ensure.

provide them to other [Processes](#page-8-4) when the memory is no longer used.

other [Processes](#page-8-4). This is detrimental to an overall system determinism.

Applications not configured to be deterministic may be mapped on-demand.

<span id="page-73-2"></span>some properties may need to be defined for each [Process](#page-8-4).

**[SWS\_EM\_02107]**{DRAFT} **Maximum heap** d [Execution Management](#page-8-1) shall configure the Maximum heap usage for the [Process](#page-8-4). c*[\(RS\\_EM\\_00005,](#page-15-10) [RS\\_AP\\_00131\)](#page-14-3)*

Heap memory is used for dynamic memory allocation inside a [Process](#page-8-4) e.g. through

**[SWS\_EM\_02108]**{DRAFT} **Maximum system memory usage** d [Execution Man](#page-8-1)[agement](#page-8-1) shall configure the Maximum system memory usage of the [Process](#page-8-4). c

System memory can be used to create extra resources like file handles or semaphores,

**[SWS\_EM\_02109]**{DRAFT} **Process pre-mapping** d [Execution Management](#page-8-1) shall pre-map a [Process](#page-8-4) if required by the corresponding [Execution Manifest](#page-8-8).

Fully pre-mapping a [Process](#page-8-4) ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This helps providing Time Determinism during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be corrupted and part

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-74-0"></span>malloc()/free() and new/delete.

*[\(RS\\_EM\\_00005,](#page-15-10) [RS\\_AP\\_00131\)](#page-14-3)*

<span id="page-74-1"></span>as well as creating new threads.

c*[\(RS\\_EM\\_00005,](#page-15-10) [RS\\_AP\\_00131\)](#page-14-3)*

75 of 105

of the [Process](#page-8-4) may not be loadable anymore.

The method of coping with faults within a large-scale software system is termed fault

This section provides context to the application of fault tolerance concepts with respect to Execution Management and perspective on how this contributes in overall plat-

Platform-wide Service Oriented Architecture fault tolerance aspects are outside the

Execution Management has a crucial influence on overall system behavior of the

The effect of erroneous functionality, within Execution Management can have very different severity depending on operational mode and fault type. For example, a fault identified by Execution Management may have a local effect, influencing an inde-

It is therefore necessary to not only specify correct behavior but also to introduce alter-

Such mechanisms address a broad spectrum of concerns that emerge during Ma-

The AUTOSAR Adaptive Platform architecture is composed of two levels; Application and Platform Instance. The Application level constitutes cooperative Applications intended to satisfy overal system's needs and objectives and represents a service level in vehicle context. The Platform Instance level as a reusable asset providing basic capabilities and platform level services. Fault tolerance within

The main threats which leading to incorrect behavior of software - whether Application or Platform Instance - is the presence of systematic defects or faults i.e. those incorporated during design phase and remaining dormant untill deployment. Other sources of faults include physical faults, e.g. random hardware failures, that

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Execution Management is therefore required to handle both levels.

pendent process only, or may become a root cause for a Machine wide failures.

The model adopted for Execution Management is outlined in [\[13\]](#page-10-14).

scope of this document and are not further addressed.

<span id="page-75-0"></span>**7.8 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

AUTOSAR Adaptive Platform.

native behavior in case of deviations.

<span id="page-75-3"></span>**7.8.3 Threat Model**

76 of 105

chine and Process Life Cycle Management.

<span id="page-75-1"></span>**7.8.1 Introduction**

tolerance.

<span id="page-75-2"></span>**7.8.2 Scope**

might influence resource allocation and correct execution, and interraction faults which

**Figure 7.20: General Fault Tolerance scheme.**

From the perspective of Execution Management, fault activation occures when resulting Function Group State or combination of such is requested. Due to the different nature of faults, these can lead to various types of deviations from expected functional behavior and finally result in erroneous system functionality either in terms

In general, the implementation of fault tolerance mechanism is based on two consistent steps - Error Detection and subsequent Error Recovery. The major focus of Error Detection during Design Phase activities and thus the focus of Fault Tolerance in this specification is on the analysis of potential Failure Modes and the consequent error detection mechanisms that should later be incorporated into the

In contrast, Error Recovery consists of actions that should be taken in order to restore the system's state where the system can once again perform correct service delivery. Binding of Error Detection and Recovery Actions should be a subject

**Remark:**The remainder of this section is the subject for elaboration for the next release of this specification. Provision for fault-tolerance mechanisms will consider possible faults, how they can lead to errors within Execution Management and the mecha-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

can be a source for incorrect state transition requests.

of correct computational results or timing response.

nisms that are introduced to ensure error detection.

of platform wide fault tolerance model.

implementation.

77 of 105

<span id="page-77-0"></span>**8 API specification**

<span id="page-77-1"></span>**8.1 Type Definitions**

<span id="page-77-7"></span>**[SWS\_EM\_02000]**{DRAFT} d

*Kind:* enumeration

kRunning will be reported by it.

<span id="page-77-3"></span>**8.1.2 ExecutionReturnType**

<span id="page-77-6"></span>**[SWS\_EM\_02070]**{DRAFT} d

*Kind:* enumeration

<span id="page-77-4"></span>**8.1.3 ActivationReturnType**

<span id="page-77-5"></span>**[SWS\_EM\_02201]**{DRAFT} d

c*[\(RS\\_EM\\_00101\)](#page-16-6)*

78 of 105

*Scope:* namespace ara::exec

*Symbol:* ara::exec::ExecutionStateReturnType

*Header file:* #include "ara/exec/execution\_client.h"

kSuccess= 0 – *Values:*

kGeneralError= 1 –

*Description:* Defines the error codes for ExecutionClient operations. Scoped Enumeration of uint8\_t .

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Symbol:* ara::exec::ExecutionState *Scope:* namespace ara::exec

kRunning= 0 – *Values:*

*Header file:* #include "ara/exec/execution\_client.h"

kTerminating= 1 –

*Description:* Defines the internal states of a Process (see 7.3.1). Scoped Enumeration of uint8\_t .

Please note that ExecutionState includes only states reportable by the [Process](#page-8-4) to [Execution Management](#page-8-1) and therefore does not include enumerations e.g. the "Initializing" state mentioned in figure [7.3](#page-24-6) and [7.9,](#page-43-2) which are an implied states for [Execu](#page-8-1)[tion Management](#page-8-1). The Initializing state starts when [Process](#page-8-4) is first scheduled (so no code executed yet) and ends when kRunning is reported. For the reasons mentioned, [Execution Management](#page-8-1) assumes that [Process](#page-8-4) is in initializing state until

<span id="page-77-2"></span>**8.1.1 ExecutionState**

c*[\(RS\\_EM\\_00103\)](#page-16-4)*

services(this must be the only occasion for

discovery (this must be the only occasion for

performing service registering)

performing service discovery)

kRegisterServices= 0 application shall register communication

kServiceDiscovery= 1 application shall do communication service

kTerminate= 4 application shall terminate

*Description:* Defines the return codes for WaitForNextActivation operations. Scoped Enumeration of uint8\_t .

kInit= 2 application shall initialize its internal data structures (once) kRun= 3 application shall perform its normal operation

*Kind:* enumeration

*Values:*

c*[\(RS\\_EM\\_00052\)](#page-15-8)*

c*[\(RS\\_EM\\_00053\)](#page-16-7)*

79 of 105

<span id="page-78-1"></span>**8.2 Class Definitions**

<span id="page-78-2"></span>**8.2.1 ExecutionClient class**

<span id="page-78-4"></span>the [Execution Management](#page-8-1).

**[SWS\_EM\_02001]**{DRAFT} d

*Symbol:* ara::exec::ActivationReturnType

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-78-0"></span>**8.1.4 ActivationTimeStampReturnType**

*Symbol:* ara::exec::ActivationTimeStampReturnType

kSuccess= 0 – *Values:*

*Header file:* #include "ara/exec/deterministic\_client.h"

uint8\_t .

kNotAvailable= 1 –

*Description:* Defines the return codes for "get activation timestamp" operations. Scoped Enumeration of

The Execution State API provides the functionality for a [Process](#page-8-4) to report its state to

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-78-3"></span>**[SWS\_EM\_02202]**{DRAFT} d

*Kind:* enumeration

*Scope:* namespace ara::exec

*Scope:* namespace ara::exec

*Kind:* class

c*[\(RS\\_EM\\_00103\)](#page-16-4)*

*Symbol:* ara::exec::ExecutionClient *Scope:* namespace ara::exec

*Syntax:* class ExecutionClient {...}; *Header file:* #include "ara/exec/execution\_client.h"

<span id="page-79-0"></span>**8.2.1.1 ExecutionClient::ExecutionClient**

*Scope:* class ara::exec::ExecutionClient

*Header file:* #include "ara/exec/execution\_client.h"

<span id="page-79-1"></span>**8.2.1.2 ExecutionClient::~ExecutionClient**

*Scope:* class ara::exec::ExecutionClient

*Header file:* #include "ara/exec/execution\_client.h" *Description:* Destructor of the Execution Client instance. .

<span id="page-79-2"></span>**8.2.1.3 ExecutionClient::ReportExecutionState**

*Symbol:* ara::exec::ExecutionClient::~ExecutionClient()

*Syntax:* ~ExecutionClient () const noexcept;

*Symbol:* ara::exec::ExecutionClient::ExecutionClient()

*Syntax:* ExecutionClient () const noexcept;

*Description:* Constructor that creates the Execution Client. .

*Notes:* Constructor for ExecutionClient which opens the Execution Management communication

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

instance of this class to report its state

channel (e.g. POSIX FIFO) for reporting the Execution State. Each Process shall create an

<span id="page-79-5"></span>**[SWS\_EM\_02030]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-79-3"></span>**[SWS\_EM\_02002]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-79-4"></span>**[SWS\_EM\_02003]**{DRAFT} d

c*[\(RS\\_EM\\_00103\)](#page-16-4)*

80 of 105

c*[\(RS\\_EM\\_00103\)](#page-16-4)*

*Description:* Class to implement operations on Execution Client. .

*Kind:* function

*Exception Safety:* noexcept

<span id="page-80-0"></span>**8.2.2 DeterministicClient class**

**[SWS\_EM\_02210]**{DRAFT} d

<span id="page-80-3"></span>**[SWS\_EM\_02211]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

81 of 105

*Symbol:* ara::exec::DeterministicClient *Scope:* namespace ara::exec

*Syntax:* class DeterministicClient {...}; *Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-80-1"></span>**8.2.2.1 DeterministicClient::DeterministicClient**

*Symbol:* ara::exec::DeterministicClient::DeterministicClient()

*Syntax:* DeterministicClient () const noexcept;

*Scope:* class ara::exec::DeterministicClient

*Header file:* #include "ara/exec/deterministic\_client.h"

*Description:* Class to implement operations on Deterministic Client .

*Kind:* class

c*[\(RS\\_EM\\_00052\)](#page-15-8)*

c*[\(RS\\_EM\\_00103\)](#page-16-4)*

*Scope:* class ara::exec::ExecutionClient

noexcept;

*Return value:* ExecutionReturnType –

<span id="page-80-2"></span>for cyclic deterministic execution has to instantiate this class.

*Header file:* #include "ara/exec/execution\_client.h"

*Symbol:* ara::exec::ExecutionClient::ReportExecutionState(ExecutionState state)

*Parameters (in):* state Value of the Execution State

*Description:* Interface for a Process to report its internal state to Execution Management. .

*Syntax:* ExecutionReturnType ReportExecutionState (ExecutionState state) const

The DeterministicClient class provides the functionality for an [Application](#page-9-3) to run a cyclic deterministic execution, see [7.6.3.](#page-58-0) Each [Process](#page-89-0) which needs support

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4 *Description:* Constructor for DeterministicClient which opens the Execution Management communication

deterministic random numbers and time stamps .

c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_EM\\_00053\)](#page-16-7)*

<span id="page-81-3"></span>**[SWS\_EM\_02215]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00052,](#page-15-8) [RS\\_EM\\_00053\)](#page-16-7)*

<span id="page-81-4"></span>**[SWS\_EM\_02216]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-81-5"></span>**[SWS\_EM\_02220]**{DRAFT} d

c*[\(RS\\_EM\\_00052\)](#page-15-8)*

82 of 105

<span id="page-81-0"></span>**8.2.2.2 DeterministicClient::~DeterministicClient**

*Symbol:* ara::exec::DeterministicClient::~DeterministicClient()

*Syntax:* ~DeterministicClient () const noexcept;

<span id="page-81-1"></span>**8.2.2.3 DeterministicClient::WaitForNextActivation**

*Symbol:* ara::exec::DeterministicClient::WaitForNextActivation()

*Syntax:* ActivationReturnType WaitForNextActivation () const noexcept;

*Description:* Blocks and returns with a process control value when the next activation is triggered by the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Scope:* class ara::exec::DeterministicClient

*Return value:* ActivationReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

Runtime .

<span id="page-81-2"></span>**8.2.2.4 DeterministicClient::RunWorkerPool**

*Scope:* class ara::exec::DeterministicClient

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Destructor of the Deterministic Client instance .

channel (e.g. POSIX FIFO) to access a wait point for cyclic execution, a worker pool,

worker-Runnable (...), which will be called on every

interface with - begin() - end() - operator\*()

*Symbol:* ara::exec::DeterministicClient::RunWorkerPool(Worker &runnableObj, Container &container)

*Syntax:* Void RunWorkerPool (Worker &runnableObj, Container &container) const

*Description:* Uses a worker pool to call a method Worker::workerRunnable (...) for every element of the

*Return value:* uint64\_t uint64\_t 64 bit uniform distributed pseudo random

*Description:* This returns "Deterministic" random numbers. 'Deterministic" means, that the returned random

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

which are used within redundantly executed Process .

guarantees that no other iteration scheme is used .

runnableObj Object that provides a method called

container element

container C++ container which supports a standard iterator

container. The sequential iteration is guaranteed by using the container++ operator. The API

number

numbers are identical within redundant DeterministicClient::WaitForNextActivation() cycles,

operator++

*Kind:* function

*Exception Safety:* noexcept

<span id="page-82-2"></span>**[SWS\_EM\_02225]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-82-3"></span>**[SWS\_EM\_02230]**{DRAFT} d

c*[\(RS\\_EM\\_00053\)](#page-16-7)*

83 of 105

*Parameters (in):*

c*[\(RS\\_EM\\_00053\)](#page-16-7)*

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* Void –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-82-0"></span>**8.2.2.5 DeterministicClient::GetRandom**

*Symbol:* ara::exec::DeterministicClient::GetRandom()

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-82-1"></span>**8.2.2.6 DeterministicClient::GetActivationTime**

*Syntax:* uint64\_t GetRandom () const noexcept;

*Scope:* class ara::exec::DeterministicClient

*Kind:* function

*Exception Safety:* noexcept

<span id="page-83-1"></span>**[SWS\_EM\_02235]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-16-7)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-16-7)*

84 of 105

*Symbol:* ara::exec::DeterministicClient::GetActivationTime(TimeStamp)

*Syntax:* ActivationTimeStampReturnType GetActivationTime (TimeStamp) const

*Description:* This provides the timestamp that represents the point in time when the activation was triggered

*Syntax:* ActivationTimeStampReturnType GetNextActivationTime (TimeStamp) const

*Description:* This provides the timestamp that represents the point in time when the next activation will be

— AUTOSAR CONFIDENTIAL —

triggered by {DeterministicClient::WaitForNextActivation}() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

by ::WaitForNextActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be provided within redundantly

TimeStamp –

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* ActivationTimeStampReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

executed Processes .

<span id="page-83-0"></span>**8.2.2.7 DeterministicClient::GetNextActivationTime**

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* ActivationTimeStampReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

*Symbol:* ara::exec::DeterministicClient::GetNextActivationTime(TimeStamp)

TimeStamp –

provided within redundantly executed {Process} .

This chapter lists all provided and required service interfaces of the Execution Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-84-0"></span>**9 Service Interfaces**

There are no service interfaces defined in this release.

agement.

85 of 105

<span id="page-85-0"></span>**A Mentioned Manifest Elements**

*Enumeration* **CommandLineOptionKindEnum**

Example: –version=1.0 –help

Example: -v 1.0 -h

the program.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **DeterministicClient**

*Literal Description*

commandLineLong

commandLineShort

<span id="page-85-1"></span>commandLine SimpleForm

numberOf Workers

86 of 105

<span id="page-85-3"></span>Form

<span id="page-85-2"></span>Form

<span id="page-85-5"></span>**Tags:** atp.Status=draft

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

Long form of command line option.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=DeterministicClients

*Element*, *Referrable*, *UploadablePackageElement*

Short form of command line option.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This enum defines the different styles how the command line option appears in the command line.

In this case the command line option does not have any formal structure. Just the value is passed to

DeterministicClient activation cycle.

Size of the worker pool shall be decided based on availability of resources like processor cores or memory.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-85-4"></span>**Table A.1: CommandLineOptionKindEnum**

*Note* The meta-class DeterministicClient provides the ability to support the deterministic execution of one or

cycleTimeValue TimeValue 0..1 attr This attribute represents the cycle time for execution of a

**Table A.2: DeterministicClient**

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

more processes with specific configuration parameters for DeterministicClient library functions.

PositiveInteger 0..1 attr Number of independent workers that process data-sets.

<span id="page-86-1"></span>consumption on the target system within one DeterministicClient::WaitForNextActivation cycle, assuming the "worst-case" runtime where the workers

DeterministicClient::WaitForNextActivation cycle (which mostly cannot be parallelized), before the main usage of

parallelized), after the main usage of the worker pool has

within one DeterministicClient::WaitForNextActivation cycle can be finished if numberOfWorkers are physically available, i.e. if enough cores were available on the machine to perform parallel execution of all workers (sequential runtime / parallelized runtime).

would be executed sequentially.

the worker pool starts.

*Class* **DeterministicClientResource**

*Base ARObject*

numberOf Instructions

sequential Instructions Begin

sequential InstructionsEnd

hardware Platform

87 of 105

**Tags:** atp.Status=draft

*Class* **DeterministicClientResourceNeeds**

library functions. **Tags:** atp.Status=draft

initResource [DeterministicClient](#page-86-1)

runResource [DeterministicClient](#page-86-1)

*Class* **Executable**

[Resource](#page-86-1)

[Resource](#page-86-1)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Note* This meta-class specifies computing resource needs of DeterministicClient library functions.

[NormalizedInstruction](#page-88-1) 0..1 attr This attribute represents the normalized runtime

[NormalizedInstruction](#page-88-1) 0..1 attr Normalized sequential runtime at the beginning of the

[NormalizedInstruction](#page-88-1) 0..1 attr WaitForNextActivation cycle (which mostly cannot be

ended.

String 0..1 attr This attribute represents a textual identification of the target platform.

0..1 aggr This represents the computing resource needs of a

0..1 aggr This represents the computing resource needs of a

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

DeterministicClient::WaitForNextActivation kInit cycle.

DeterministicClient::WaitForNextActivation kRun cycle.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

speedup Float 0..1 attr This attribute defines how much faster the calculations

<span id="page-86-2"></span>**Table A.3: DeterministicClientResource**

*Note* This meta-class specifies process and cycle specific computing resource needs of DeterministicClient

<span id="page-86-0"></span>**Table A.4: DeterministicClientResourceNeeds**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Note* This meta-class represents an executable program.

atp.recommendedPackage=Executables

**Tags:** atp.Status=draft

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

given Machine with respect to the launching and

variables that shall be added to the environment defined

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

4

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

**Table A.5: Executable**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

hwElement HwElement \* ref This reference is used to describe the hardware

5

— AUTOSAR CONFIDENTIAL —

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

[TagWithOptionalValue](#page-91-2) \* aggr This aggregation represents the collection of environment

atp.Status=draft

atp.Status=draft

termination of applications. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

resources of the machine. **Stereotypes:** atpUriDef **Tags:** atp.Status=draft

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr This aggregation represents the collection of function groups of the enclosing Machine. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

platform implementation.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 aggr This represents the root SwCompositionPrototype of the

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

*Class* **Executable**

minimumTimer Granularity

rootSw Component Prototype

default Application Timeout

<span id="page-87-1"></span>environment Variable

88 of 105

*PackageableElement*, *Referrable Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.ManifestKind=MachineManifest

atp.recommendedPackage=Machines

*Attribute Type Mul. Kind Note*

RootSwComponent Prototype

<span id="page-87-0"></span>atp.Status=draft

functionGroup ModeDeclarationGroup Prototype

version StrongRevisionLabel String

*Class* **Machine**

4

PerStateTimeout \* aggr This aggregation represens the definition of

processor Processor 1..\* aggr This represents the collection of processors owned by the

<span id="page-88-0"></span>**Table A.6: Machine**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model.

<span id="page-88-1"></span>**Table A.7: ModeDeclaration**

*Note* This meta-class is used to describe runtime budget needs on the target system within Deterministic

**Table A.8: NormalizedInstruction**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Client::WaitForNextActivation cycles. NormalizedInstructions does not reflect the actual number of code instructions, but allows the description of comparative resource needs. NormalizedInstructions is used for

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

implementing.

atp.Status=draft

atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:** atp.Status=draft

machine.

**Tags:** atp.Status=draft

are running on the machine. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=perStateTimeout

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

\* aggr Configuration of Adaptive Autosar module instances that

per-state-timeouts in the context of the enclosing

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

*Class* **Machine**

AdaptiveModule Instantiation

SecureCommunication

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note* – – – – –

**Tags:** atp.Status=draft

xml.xsd.pattern=[1-9][0-9]\* xml.xsd.type=string

**Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

configuration of computing resources at integration time. NormalizedInstruction = runtime in sec \* clock frequency in Hz

xml.xsd.customType=NORMALIZED-INSTRUCTION

Deployment

*Referrable*

*Primitive* **NormalizedInstruction**

*Class* **ModeDeclaration**

module Instantiation

perState Timeout

secure Communication Deployment

89 of 105

design-time representation for the Process that owns the

*Class* **Process**

deterministic Client

logTraceDefault LogLevel

logTraceFile Path

logTraceLog Mode

logTrace ProcessDesc

logTrace ProcessId

processState Machine

stateDependent StartupConfig

<span id="page-89-3"></span>environment Variable

90 of 105

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-89-0"></span>**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mul. Kind Note*

atp.Status=draft

LogTraceDefaultLog LevelEnum

LogTraceLogMode

ModeDeclarationGroup

<span id="page-89-1"></span>[StateDependentStartup](#page-90-0)

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.ManifestKind=ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Note* This meta-class represents a reusable startup configuration for processes..

Prototype

[Config](#page-90-0)

*Class* **StartupConfig**

Enum

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable [Executable](#page-86-0) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

<span id="page-89-2"></span>**Table A.9: Process**

5

— AUTOSAR CONFIDENTIAL —

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

[DeterministicClient](#page-85-4) 0..1 ref This reference adds further execution characteristics for

UriString 0..1 attr This attribute defines the destination file to which the

String 0..1 attr This attribute can be used to describe the logTrace

more detail.

String 0..1 attr This attribute identifies the process in the log and trace

**Tags:** atp.Status=draft

deterministic clients. **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

preloaded into the memory.

**Tags:** atp.Status=draft

\* aggr Applicable startup configurations. **Tags:** atp.Status=draft

[TagWithOptionalValue](#page-91-2) \* aggr This aggregation represents the collection of environment

environment prior to launch. **Tags:** atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

0..1 attr This attribute defines the destination of log messages

ProcessId that is used in the log and trace message in

variables that shall be added to the respective Process's

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

scheduling policy for the initial thread of the application.

0..1 attr This attribute represents the ability to define the

1 attr This attribute specifies the style how the command line options appear in the command line.

> referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the referencing process is started.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

parameters.

application itself.

**Tags:** atp.Status=draft

4

<span id="page-90-1"></span>**Table A.10: StartupConfig**

*Note* This meta-class represents a single startup option consisting of option name and an optional argument.

<span id="page-90-0"></span>**Table A.11: StartupOption**

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

ExecutionDependency \* aggr This attribute defines that all processes that are

[ModeDeclaration](#page-88-0) \* iref This represent the applicable functionGroupMode.

resourceGroup ResourceGroup 1 ref Reference to an applicable resource group.

<span id="page-90-5"></span>startupConfig [StartupConfig](#page-89-2) 1 ref Reference to a reusable startup configuration with startup

**Table A.12: StateDependentStartupConfig**

— AUTOSAR CONFIDENTIAL —

Integer 0..1 attr This is the scheduling priority requested by the

*Class* **StartupConfig**

*Class* **StartupOption**

*Base ARObject*

<span id="page-90-3"></span>optionKind [CommandLineOption](#page-85-5) [KindEnum](#page-85-5)

Enum

SchedulingPolicyKind

<span id="page-90-4"></span>atp.Status=draft

*Class* **StateDependentStartupConfig**

atp.Status=draft

states.

*Base ARObject*

execution Dependency

<span id="page-90-6"></span>functionGroup State

91 of 105

startupOption [StartupOption](#page-90-1) \* aggr Applicable startup options

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.ManifestKind=ExecutionManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

optionArgument String 0..1 attr This attribute defines option value.

<span id="page-90-2"></span>optionName String 0..1 attr This attribute defines option name.

*Attribute Type Mul. Kind Note*

scheduling Policy

scheduling Priority

*Class* **TagWithOptionalValue**

*Base ARObject*

<span id="page-91-1"></span>**B.1 Overview**

92 of 105

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWithOptionalValue

<span id="page-91-2"></span>**Tags:** atp.ManifestKind=ServiceInstanceManifest

<span id="page-91-3"></span>value String 0..1 attr Defines the corresponding value.

*Attribute Type Mul. Kind Note*

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

key String 1 attr Defines a key.

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary information that is attached to a model element. Please note that keys without a value are allowed.

**Table A.13: TagWithOptionalValue**

<span id="page-91-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-77-0) and [9\)](#page-84-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

provider. Additional interfaces, parameters and return values can be added.

**Figure B.1: Interfaces between Functional Clusters**

States

— AUTOSAR CONFIDENTIAL —

Name Description Requirements

The state change request shall lead to one or several state transitions and hereof state changes to the requested Function Group

fined in Machine Manifest (use identifier for "MachineState" to re-

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

quest a Machine State).

[\[SWS\\_EM\\_01026\]](#page-43-1) [\[SWS\\_EM\\_01060\]](#page-46-0) [\[SWS\\_EM\\_01065\]](#page-47-0) [\[SWS\\_EM\\_01066\]](#page-47-1) [\[SWS\\_EM\\_01067\]](#page-48-0) [\[SWS\\_EM\\_01068\]](#page-47-2)

[\[SWS\\_EM\\_01107\]](#page-41-2)

<span id="page-92-0"></span>**B.2 Interface Tables**

<span id="page-92-1"></span>**B.2.1 State Transition Request**

*Name proposal* \*SetState\*

93 of 105

*Intended users* State Management

**Functionality** Requests a change of

Function Group States

**Parameters (in)** Function Group Identifier of Function Group as de-

Timeout detected at state transition [\[SWS\\_EM\\_02058\]](#page-44-3)

State Requested state of the Function

atomically.

**Return value** Operation succeeded [\[SWS\\_EM\\_02057\]](#page-44-2)

**Table B.1: State Transition Request**

cessful.

**Return value** Operation succeeded [\[SWS\\_EM\\_02050\]](#page-49-4)

general error A state transition of the requested

**Table B.2: Provide State Information**

— AUTOSAR CONFIDENTIAL —

Function Group

Function Group failed

Name Description Requirements

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

general error [\[SWS\\_EM\\_02056\]](#page-44-1)

**Parameters (in)** Function Group Identifier of Function Group as de-

**Parameters (out)** State Current Function Group State of

Execution Management is busy and cannot provide requested information

Execution Management is busy and cannot accept request

State change request could not be finished in

time

<span id="page-93-0"></span>**B.2.2 Provide State Information**

*Intended users* State Management

**Functionality** Get information about

<span id="page-93-1"></span>**B.2.3 Get Process States Information**

*Intended users* Platform Health Man-

*Name proposal* \*GetProcessStates\*

94 of 105

agement

current state

*Name proposal* \*GetState\*

**Parameters (inout)** None

**Parameters (inout)** None **Parameters (out)** None Machine Manifest.

sitions are completed

Name Description Requirements

trieve the Machine State).

The Execution Management provides an interface to retrieve the current Function Group State.

fined in Machine Manifest (use identifier for "MachineState" to re-

the given Function Group. Empty if retrieval operation was not suc-

Execution Management performs a State transition of the requested

Group. States are defined in the

1..\* pairs of <Function Group><State> can be requested

State change requests, that are received before all previously requested Function Group State tran-

AUTOSAR AP Release 19-03

[\[SWS\\_EM\\_01032\]](#page-36-0) [\[SWS\\_EM\\_01107\]](#page-41-2)

[\[SWS\\_EM\\_01034\]](#page-44-0)

[\[SWS\\_EM\\_01028\]](#page-49-1)

[\[SWS\\_EM\\_01107\]](#page-41-2)

[\[SWS\\_EM\\_01032\]](#page-36-0) [\[SWS\\_EM\\_01107\]](#page-41-2)

[\[SWS\\_EM\\_02044\]](#page-49-2)

[\[SWS\\_EM\\_02049\]](#page-49-3)

The Execution Management provides an interface to receive a list of the currently running processes. With this information the Platform Health Management can identify, based on Manifest information, if an how each process should be

This polling API could be e.g. called once after startup and maintained by the information received via the reporting API specified in Platform Health Management.

monitored.

**Table B.3: Get Process States Information**

Name Description Requirements

This is a "Recovery Action"

to the requested Safe State

Name Description Requirements

This is a "Recovery Action"

Restart a specific Process on the request from the Platform Health

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

final Safe State

Management.

— AUTOSAR CONFIDENTIAL —

**Table B.4: Enter Safe State Request**

The state change request shall immediately lead to a state transitions

**Functionality** Get information about

**Return value** Operation succeeded

<span id="page-94-0"></span>**B.2.4 Enter Safe State Request**

*Intended users* Platform Health Man-

*Name proposal* \*EnterSafeState\* **Functionality** Requests a change to

<span id="page-94-1"></span>**B.2.5 Process Restart Request**

*Intended users* Platform Health Man-

*Name proposal* \*ProcessRestart\* **Functionality** Request to restart a

95 of 105

agement

Process

**Parameters (in)** None **Parameters (inout)** None **Parameters (out)** None

agement

a Safe State and stops all currently "ongoing" state transitions

**Return value** Operation succeeded An Error is No Option as this is the

**Parameters (in)** None **Parameters (inout)** None

cesses

currently running pro-

**Parameters (out)** Processes List of Currently running processes.

Execution Management is busy and cannot provide requested information general error

AUTOSAR AP Release 19-03

[\[SWS\\_EM\\_02076\]](#page-50-4)

[\[SWS\\_EM\\_01018\]](#page-51-5) [\[SWS\\_EM\\_01061\]](#page-51-6)

[\[SWS\\_EM\\_01016\]](#page-51-4) [\[SWS\\_EM\\_01062\]](#page-51-7)

cess to be restarted. Not the PID

general error Process could not be restarted [\[SWS\\_EM\\_01063\]](#page-51-8)

because this will change.

**Return value** Operation succeeded [\[SWS\\_EM\\_01064\]](#page-51-9)

**Table B.5: Process Restart Request**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-95-1"></span>**C.1 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Parameters (in)** Process identifier Unique named identifier of the Pro-

<span id="page-95-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 17-10**

<span id="page-95-2"></span>**C.1.1 Added Traceables in 17-10**

[\[SWS\\_EM\\_01001\]](#page-33-0) Execution Dependency error

[\[SWS\\_EM\\_01061\]](#page-51-6) OverrideState API interrupt [\[SWS\\_EM\\_01062\]](#page-51-7) RestartProcess behaviour [\[SWS\\_EM\\_01107\]](#page-41-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-41-3) State References

[SWS\_EM\_01111] No reference to Off State

[SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[\[SWS\\_EM\\_01016\]](#page-51-4) RestartProcess API [\[SWS\\_EM\\_01018\]](#page-51-5) OverrideState API

[\[SWS\\_EM\\_01032\]](#page-36-0) Machine States

[\[SWS\\_EM\\_01110\]](#page-42-1) Off States

96 of 105

[SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

**Number Heading**

**Parameters (inout)** None **Parameters (out)** None AUTOSAR AP Release 19-03

[\[SWS\\_EM\\_01016\]](#page-51-4)

4

**Table C.1: Added Traceables in 17-10**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_02044\]](#page-49-2) Machine State change in progress

[SWS\_EM\_02051] Machine State change in progress

[\[SWS\\_EM\\_02070\]](#page-77-6) ApplicationReturnType Enumeration

[SWS\_EM\_02073] Retrieving Function Group State

[\[SWS\\_EM\\_01013\]](#page-41-0) Machine State and Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-96-0"></span>**C.1.2 Changed Traceables in 17-10**

[\[SWS\\_EM\\_01014\]](#page-72-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-72-2) Scheduling priority

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-37-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-38-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-39-2) Machine State Restart

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-30-1) Startup order [\[SWS\\_EM\\_01002\]](#page-25-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-25-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-25-3) Running Process State [\[SWS\\_EM\\_01005\]](#page-25-4) Terminating Process State [\[SWS\\_EM\\_01006\]](#page-26-2) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-28-1) Application Argument Passing

[\[SWS\\_EM\\_02049\]](#page-49-3) State change failed [\[SWS\\_EM\\_02050\]](#page-49-4) State change successful

[\[SWS\\_EM\\_02056\]](#page-44-1) State change failed [\[SWS\\_EM\\_02057\]](#page-44-2) State change successful

[SWS\_EM\_02071]

[\[SWS\\_EM\\_NA\]](#page-16-1)

97 of 105

4

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01050\]](#page-27-0) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-27-1) Shutdown Application Executables

[SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System

[\[SWS\\_EM\\_02002\]](#page-79-3) ApplicationClient::~ApplicationClient API [\[SWS\\_EM\\_02003\]](#page-79-4) ApplicationClient::ReportApplicationState API

[\[SWS\\_EM\\_02030\]](#page-79-5) ApplicationClient::ApplicationClient API

**Table C.2: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading** [\[SWS\\_EM\\_01026\]](#page-43-1) State change [\[SWS\\_EM\\_01028\]](#page-49-1) GetState API

[\[SWS\\_EM\\_01030\]](#page-23-1) Start of Application execution [\[SWS\\_EM\\_01033\]](#page-41-1) Application start-up configuration

[\[SWS\\_EM\\_01034\]](#page-44-0) Deny State change request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-72-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-72-5) Scheduling Other

[SWS\_EM\_01056] State Manager

[\[SWS\\_EM\\_02001\]](#page-78-4)

[SWS\_EM\_02006]

98 of 105

[\[SWS\\_EM\\_01042\]](#page-72-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01053\]](#page-24-2) Application State Running [\[SWS\\_EM\\_01055\]](#page-24-3) Application State Termination

[\[SWS\\_EM\\_01060\]](#page-46-0) State change behavior

[\[SWS\\_EM\\_02000\]](#page-77-7) ApplicationState Enumeration

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API

[SWS\_EM\_02031] Application State Reporting

<span id="page-98-0"></span>**C.1.3 Deleted Traceables in 17-10**

<span id="page-98-1"></span>**C.1.4 Added Constraints in 17-10**

<span id="page-98-2"></span>**C.1.5 Changed Constraints in 17-10**

<span id="page-98-3"></span>**C.1.6 Deleted Constraints in 17-10**

<span id="page-98-5"></span>**C.2.1 Added Traceables in 18-03**

[SWS\_EM\_01044] Machine States Identification

[\[SWS\\_EM\\_01063\]](#page-51-8) Process Restart Failed [\[SWS\\_EM\\_01064\]](#page-51-9) Process Restart Successful

**Number Heading**

[SWS\_EM\_00017] Application Processes

[SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01029] SetMachineState API

[SWS\_EM\_01052] Application State Initializing [SWS\_EM\_01057] Machine State Change arbitration

**Table C.3: Deleted Traceables in 17-10**

<span id="page-98-4"></span>**C.2 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-03**

[\[SWS\\_EM\\_01065\]](#page-47-0) Shutdown state timeout monitoring behavior

**Number Heading**

[SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_99999]

none

none

none

99 of 105

4

**Number Heading**

[\[SWS\\_EM\\_01066\]](#page-47-1) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-48-0) Confirm State Changes [\[SWS\\_EM\\_01068\]](#page-47-2) Report start-up timeout

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-28-2) Application Argument Zero

[\[SWS\\_EM\\_01073\]](#page-28-3) Simple Arguments

[\[SWS\\_EM\\_01301\]](#page-59-1) Cyclic Execution

[\[SWS\\_EM\\_01308\]](#page-63-2) Random Numbers [\[SWS\\_EM\\_01310\]](#page-63-3) Get Activation Time

[\[SWS\\_EM\\_01305\]](#page-61-1) Worker Pool

[\[SWS\\_EM\\_01302\]](#page-59-2) Cyclic Execution Control

[\[SWS\\_EM\\_01311\]](#page-64-1) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-64-2) Get Next Activation Time

[\[SWS\\_EM\\_02058\]](#page-44-3) State Transition Timeout

[\[SWS\\_EM\\_02106\]](#page-73-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-74-0) Maximum system memory usage

[\[SWS\\_EM\\_02201\]](#page-77-5) ActivationReturnType Enumeration

[\[SWS\\_EM\\_02202\]](#page-78-3) ActivationTimeStampReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-80-3) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-81-3) DeterministicClient::~DeterministicClient API [\[SWS\\_EM\\_02216\]](#page-81-4) DeterministicClient::WaitForNextActivation API

[\[SWS\\_EM\\_02220\]](#page-81-5) DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-82-2) DeterministicClient::GetRandom API

[\[SWS\\_EM\\_02230\]](#page-82-3) DeterministicClient::GetActivationTime API

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02102\]](#page-70-1) Memory control [\[SWS\\_EM\\_02103\]](#page-70-2) CPU usage control

[\[SWS\\_EM\\_02107\]](#page-73-2) Maximum heap

[\[SWS\\_EM\\_02109\]](#page-74-1) Process pre-mapping

[\[SWS\\_EM\\_02104\]](#page-71-3) Core affinity

[\[SWS\\_EM\\_02210\]](#page-80-2)

100 of 105

[\[SWS\\_EM\\_01313\]](#page-64-3) Next Activation Time Unknown

[\[SWS\\_EM\\_01070\]](#page-24-4) Acknowledgement of termination request [\[SWS\\_EM\\_01071\]](#page-24-5) Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-28-4) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-28-5) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-29-5) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-29-6) Long form Arguments without option value

4

**Table C.4: Added Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02235\]](#page-83-1) DeterministicClient::GetNextActivationTime API

**Number Heading**

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-30-1) Startup order

<span id="page-100-0"></span>**C.2.2 Changed Traceables in 18-03**

[\[SWS\\_EM\\_01002\]](#page-25-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-25-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-25-3) Running Process State [\[SWS\\_EM\\_01005\]](#page-25-4) Terminating Process State [\[SWS\\_EM\\_01006\]](#page-26-2) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-28-1) Application Argument Passing

[\[SWS\\_EM\\_01014\]](#page-72-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-72-2) Scheduling priority [\[SWS\\_EM\\_01016\]](#page-51-4) Restart Process [\[SWS\\_EM\\_01018\]](#page-51-5) Override State

[\[SWS\\_EM\\_01023\]](#page-37-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-38-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-39-2) Machine State Restart

[\[SWS\\_EM\\_01028\]](#page-49-1) Get State Information [\[SWS\\_EM\\_01030\]](#page-23-1) Start of Process execution [\[SWS\\_EM\\_01032\]](#page-36-0) Machine States Obtainment [\[SWS\\_EM\\_01033\]](#page-41-1) Application start-up configuration [\[SWS\\_EM\\_01034\]](#page-44-0) Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-72-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-72-5) Scheduling Other

101 of 105

[\[SWS\\_EM\\_01051\]](#page-27-1) Shutdown Processes

[\[SWS\\_EM\\_01042\]](#page-72-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-27-0) Start Dependent Processes

[\[SWS\\_EM\\_01026\]](#page-43-1) State Change

[\[SWS\\_EM\\_01001\]](#page-33-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-41-0) Machine State and Function Group State

4

**Table C.5: Changed Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-42-1) Off States

[\[SWS\\_EM\\_02001\]](#page-78-4)

[\[SWS\\_EM\\_NA\]](#page-16-1)

[SWS\_EM\_02006]

102 of 105

[\[SWS\\_EM\\_01053\]](#page-24-2) Application State Running

[\[SWS\\_EM\\_01061\]](#page-51-6) Override State Interrupt [\[SWS\\_EM\\_01062\]](#page-51-7) Restart Process Behavior [\[SWS\\_EM\\_01107\]](#page-41-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-41-3) State References

[\[SWS\\_EM\\_02044\]](#page-49-2) State Change in Progress [\[SWS\\_EM\\_02049\]](#page-49-3) State Change Failed

[\[SWS\\_EM\\_02050\]](#page-49-4) State Information Success

[\[SWS\\_EM\\_02056\]](#page-44-1) State Change Failed [\[SWS\\_EM\\_02057\]](#page-44-2) State Change Successful

<span id="page-101-0"></span>**C.2.3 Deleted Traceables in 18-03**

[SWS\_EM\_01056] State Manager [SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_01017] Application Binary Name

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API [SWS\_EM\_02031] Application State Reporting [SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

**Number Heading**

[\[SWS\\_EM\\_01055\]](#page-24-3) Initiation of Process termination [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-46-0) Shutdown state change behavior

4

**Table C.6: Deleted Traceables in 18-03**

<span id="page-102-3"></span>**C.3 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-10**

**Number Heading**

[SWS\_EM\_02071]

none

none

none

none

103 of 105

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-102-0"></span>**C.2.4 Added Constraints in 18-03**

<span id="page-102-1"></span>**C.2.5 Changed Constraints in 18-03**

<span id="page-102-2"></span>**C.2.6 Deleted Constraints in 18-03**

<span id="page-102-4"></span>**C.3.1 Added Traceables in 18-10**

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

<span id="page-103-0"></span>**C.3.2 Changed Traceables in 18-10**

[\[SWS\\_EM\\_01001\]](#page-33-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-41-0) Machine State and Function Group State

[\[SWS\\_EM\\_01004\]](#page-25-3) Running Process State [\[SWS\\_EM\\_01005\]](#page-25-4) Terminating Process State [\[SWS\\_EM\\_01012\]](#page-28-1) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-72-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-72-2) Scheduling priority [\[SWS\\_EM\\_01018\]](#page-51-5) Override State

[\[SWS\\_EM\\_01026\]](#page-43-1) State Change

[\[SWS\\_EM\\_01023\]](#page-37-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-38-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-39-2) Machine State Restart

[\[SWS\\_EM\\_01028\]](#page-49-1) Get State Information

[\[SWS\\_EM\\_01041\]](#page-72-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-72-5) Scheduling Other

[\[SWS\\_EM\\_01042\]](#page-72-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01053\]](#page-24-2) Execution State Running

[\[SWS\\_EM\\_01066\]](#page-47-1) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-48-0) Confirm State Changes

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-28-2) Process Argument Zero

104 of 105

[\[SWS\\_EM\\_01060\]](#page-46-0) Shutdown state change behavior

[\[SWS\\_EM\\_01033\]](#page-41-1) Process start-up configuration [\[SWS\\_EM\\_01034\]](#page-44-0) Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01065\]](#page-47-0) Shutdown state timeout monitoring behavior

[\[SWS\\_EM\\_01070\]](#page-24-4) Acknowledgement of termination request [\[SWS\\_EM\\_01071\]](#page-24-5) Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-28-4) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-28-5) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-29-5) Long form Arguments with option value

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-30-1) Startup order

4

**Table C.7: Changed Traceables in 18-10**

**Table C.8: Deleted Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-42-1) Off States

[\[SWS\\_EM\\_02001\]](#page-78-4)

[\[SWS\\_EM\\_02210\]](#page-80-2) [\[SWS\\_EM\\_NA\]](#page-16-1)

none

none

none

105 of 105

[\[SWS\\_EM\\_01077\]](#page-29-6) Long form Arguments without option value

[\[SWS\\_EM\\_01107\]](#page-41-2) Function Group configuration [\[SWS\\_EM\\_01109\]](#page-41-3) Misconfigured Process instances

[\[SWS\\_EM\\_02000\]](#page-77-7) ExecutionState Enumeration

[\[SWS\\_EM\\_02044\]](#page-49-2) State Change in Progress [\[SWS\\_EM\\_02049\]](#page-49-3) State Change Failed

[\[SWS\\_EM\\_02109\]](#page-74-1) Process pre-mapping

<span id="page-104-0"></span>**C.3.3 Deleted Traceables in 18-10**

[SWS\_EM\_01044] Machine States Identification

[SWS\_EM\_01108] Function Group State [SWS\_EM\_01111] No reference to Off State

<span id="page-104-1"></span>**C.3.4 Added Constraints in 18-10**

<span id="page-104-2"></span>**C.3.5 Changed Constraints in 18-10**

<span id="page-104-3"></span>**C.3.6 Deleted Constraints in 18-10**

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-79-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-79-4) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-79-5) ExecutionClient::ExecutionClient API

[\[SWS\\_EM\\_02070\]](#page-77-6) ExecutionReturnType Enumeration