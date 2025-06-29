**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-03-29 19-03

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

Release

AUTOSAR Release Management

**Document Identification No** 721

Management

**Document Change History**

• Further refinement of State

• Further refinement of State

report optional)

• EM-PHM interaction

support

platform

Processes

Core types

semantics

1 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Final to published

Management API and semantics • Update process lifecycle (terminating

• Added Deterministic Synchronization

Management API and semantics • Introduced support for trusted

• Added support for non-reporting

• Execution Management API uses

• Changed Document Status from

• Refinement of State Management

• Document structure modified to

reflect current template

• Refinement of Deterministic

• Deterministic Execution • Resource Limitation • State Management

• Fault Tolerance elaboration

• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

• Resource limitation and deterministic

• Updated Process lifecycle to clarify Process and Execution States • Updated Application Recovery

Execution

Actions

Management

execution

• Initial release

2 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood

3 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

document are to be interpreted as follows, based on [\[1\]](#page-14-0).

an absolute requirement of the specification.

**Disclaimer**

writing from the publisher.

**Requirement Levels**

force of these words.

the specification.

different course.

and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

4 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

this label.

provides.)

another vendor may omit the same item.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and abbreviations](#page-11-0) 12

[3 Related documentation](#page-14-1) 15

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other Functional Clusters](#page-17-0) 18

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-22-0) 23

5 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[3.1 Input documents & related standards and norms](#page-14-2) . . . . . . . . . . . . 15 [3.2 Further applicable specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Known Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[5.1 Protocol layer dependencies](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18

[6.1 Not applicable requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22

[7.1 Functional Cluster Lifecyle](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1 Startup](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.2 Shutdown](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.3 Restart](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Technical Overview](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1 Application](#page-23-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.2 Adaptive Application](#page-23-6) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3 Executable](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.4 Modelled Process](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.5 Execution Manifest](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.6 Machine Manifest](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.7 Manifest Format](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3 Execution Management Responsibilities](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.4 Process Lifecycle Management](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [7.4.1 Execution State](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.4.2 Process States](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.3 Startup and Termination](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.4.3.1 Execution Dependency](#page-32-1) . . . . . . . . . . . . . . . . . 33 [7.4.3.2 Arguments](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.3.3 Environment Variables](#page-39-0) . . . . . . . . . . . . . . . . . 40 [7.4.4 Machine Startup Sequence](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [7.5 State Management](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.1 Overview](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.2 Machine State](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.2.1 Startup](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46

[1.1 What is Execution Management?](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-9-2) . . . . . . . . . . . . 10

**Table of Contents**

[7.5.2.2 Shutdown/Restart](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [7.5.3 Function Group State](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.5.4 State Interaction](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.5.5 State Transition](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.6 Deterministic Execution](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.6.1 Determinism](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.6.1.1 Time Determinism](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [7.6.1.2 Data Determinism](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [7.6.1.3 Full Determinism](#page-61-2) . . . . . . . . . . . . . . . . . . . . 62 [7.6.2 Deterministic Client](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.3 Cyclic Deterministic Execution](#page-65-0) . . . . . . . . . . . . . . . . . 66 [7.6.3.1 Control of Cyclic Execution](#page-65-1) . . . . . . . . . . . . . . 66 [7.6.3.2 Worker Pool](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [7.6.3.3 Random Numbers](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [7.6.3.4 Time Stamps](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . 72 [7.6.3.5 Real-Time Resources](#page-71-1) . . . . . . . . . . . . . . . . . 72 [7.6.4 Deterministic Synchronization](#page-74-0) . . . . . . . . . . . . . . . . . 75 [7.6.4.1 DeterministicSyncMaster](#page-75-0) . . . . . . . . . . . . . . . 76 [7.6.4.2 Synchronization Control Messages](#page-79-0) . . . . . . . . . . 80

[7.7 Resource Limitation](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.7.1 Resource Configuration](#page-81-1) . . . . . . . . . . . . . . . . . . . . . 82 [7.7.2 Resource Monitoring](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [7.7.3 Application-level Resource Configuration](#page-84-0) . . . . . . . . . . . 85 [7.7.3.1 CPU Usage](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.3.2 Core Affinity](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.3.3 Scheduling](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [7.7.3.4 Memory Budget and Monitoring](#page-86-0) . . . . . . . . . . . . 87 [7.7.3.5 Working Folder](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88

[7.8 Fault Tolerance](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.8.1 Introduction](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.8.2 Scope](#page-88-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.8.3 Threat Model](#page-88-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.8.4 Execution Management internal Error handling](#page-89-0) . . . . . . . . 90 [7.9 Security](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [7.9.1 Trusted Platform](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [7.9.1.1 Handling of failed authenticity checks](#page-93-0) . . . . . . . . . 94 [7.9.2 Identity and Access Management](#page-95-0) . . . . . . . . . . . . . . . 96

[8 API specification](#page-96-0) 97

6 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[8.1 Type Definitions](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.1.1 ExecutionState](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.1.2 ActivationReturnType](#page-96-3) . . . . . . . . . . . . . . . . . . . . . . 97 [8.1.3 ActivationTimeStampReturnType](#page-97-0) . . . . . . . . . . . . . . . . 98 [8.1.4 DeterministicClient::TimeStamp](#page-97-1) . . . . . . . . . . . . . . . . 98 [8.1.5 ExecutionError](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.1.6 ExecutionErrorEvent](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . 99

[8.1.6.1 ExecutionErrorEvent::executionError](#page-98-2) . . . . . . . . . 99 [8.1.6.2 ExecutionErrorEvent::functionGroup](#page-99-0) . . . . . . . . . 100

[8.2 Class Definitions](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.2.1 ExecutionClient class](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . 100 [8.2.1.1 ExecutionClient::ExecutionClient](#page-99-3) . . . . . . . . . . . 100 [8.2.1.2 ExecutionClient::~ExecutionClient](#page-100-0) . . . . . . . . . . 101 [8.2.1.3 ExecutionClient::ReportExecutionState](#page-100-1) . . . . . . . . 101 [8.2.2 WorkerRunnable class](#page-101-0) . . . . . . . . . . . . . . . . . . . . . 102 [8.2.2.1 WorkerRunnable::Run](#page-101-1) . . . . . . . . . . . . . . . . . 102 [8.2.3 WorkerThread class](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . 102 [8.2.3.1 WorkerThread::WorkerThread](#page-102-0) . . . . . . . . . . . . . 103 [8.2.3.2 WorkerThread::~WorkerThread](#page-102-1) . . . . . . . . . . . . 103 [8.2.3.3 WorkerThread::GetRandom](#page-102-2) . . . . . . . . . . . . . . 103 [8.2.4 DeterministicClient class](#page-103-0) . . . . . . . . . . . . . . . . . . . . 104 [8.2.4.1 DeterministicClient::DeterministicClient](#page-103-1) . . . . . . . 104 [8.2.4.2 DeterministicClient::~DeterministicClient](#page-104-0) . . . . . . . 105 [8.2.4.3 DeterministicClient::WaitForNextActivation](#page-104-1) . . . . . . 105 [8.2.4.4 DeterministicClient::WaitForActivation](#page-104-2) . . . . . . . . 105 [8.2.4.5 DeterministicClient::RunWorkerPool](#page-105-0) . . . . . . . . . 106 [8.2.4.6 DeterministicClient::RunWorkerPool](#page-105-1) . . . . . . . . . 106 [8.2.4.7 DeterministicClient::GetRandom](#page-106-0) . . . . . . . . . . . 107 [8.2.4.8 DeterministicClient::SetRandomSeed](#page-106-1) . . . . . . . . 107 [8.2.4.9 DeterministicClient::GetActivationTime](#page-107-0) . . . . . . . . 108 [8.2.4.10 DeterministicClient::GetNextActivationTime](#page-107-1) . . . . . 108 [8.2.4.11 DeterministicClient::GetActivationTime](#page-108-0) . . . . . . . . 109 [8.2.4.12 DeterministicClient::GetNextActivationTime](#page-108-1) . . . . . 109 [8.2.5 FunctionGroup class](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . 110 [8.2.5.1 FunctionGroup::Preconstruct](#page-109-1) . . . . . . . . . . . . . 110 [8.2.5.2 FunctionGroup::FunctionGroup](#page-110-0) . . . . . . . . . . . . 111 [8.2.5.3 FunctionGroup::~FunctionGroup](#page-110-1) . . . . . . . . . . . 111 [8.2.5.4 FunctionGroup::operator==](#page-111-0) . . . . . . . . . . . . . . 112 [8.2.5.5 FunctionGroup::operator!=](#page-111-1) . . . . . . . . . . . . . . . 112 [8.2.6 FunctionGroupState class](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [8.2.6.1 FunctionGroupState::Preconstruct](#page-112-1) . . . . . . . . . . 113 [8.2.6.2 FunctionGroupState::FunctionGroupState](#page-113-0) . . . . . . 114 [8.2.6.3 FunctionGroupState::~FunctionGroupState](#page-113-1) . . . . . 114 [8.2.6.4 FunctionGroupState::operator==](#page-113-2) . . . . . . . . . . . 114 [8.2.6.5 FunctionGroupState::operator!=](#page-114-0) . . . . . . . . . . . . 115 [8.2.7 StateClient class](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.2.7.1 StateClient::StateClient](#page-115-0) . . . . . . . . . . . . . . . . 116 [8.2.7.2 StateClient::~StateClient](#page-115-1) . . . . . . . . . . . . . . . . 116 [8.2.7.3 StateClient::SetState](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [8.2.7.4 StateClient::GetInitialMachineStateTransitionResult](#page-117-0) . 118 [8.2.7.5 StateClient::GetExecutionError](#page-118-0) . . . . . . . . . . . . 119

[8.3 Errors](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.3.1 Execution Management error codes](#page-120-1) . . . . . . . . . . . . . . 121

7 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[8.3.2 ExecException type](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . . 121 [8.3.2.1 ExecException::ExecException](#page-121-0) . . . . . . . . . . . . 122 [8.3.3 GetExecErrorDomain function](#page-121-1) . . . . . . . . . . . . . . . . . 122 [8.3.4 MakeErrorCode function](#page-122-0) . . . . . . . . . . . . . . . . . . . . 123 [8.3.5 ExecErrorDomain type](#page-122-1) . . . . . . . . . . . . . . . . . . . . . 123 [8.3.5.1 ExecErrorDomain::ExecErrorDomain](#page-122-2) . . . . . . . . . 123 [8.3.5.2 ExecErrorDomain::Name](#page-123-0) . . . . . . . . . . . . . . . 124 [8.3.5.3 ExecErrorDomain::Message](#page-123-1) . . . . . . . . . . . . . . 124 [8.3.5.4 ExecErrorDomain::ThrowAsException](#page-124-0) . . . . . . . . 125

[9 Service Interfaces](#page-125-0) 126

[A Mentioned Manifest Elements](#page-126-0) 127

[B History of Constraints and Specification Items](#page-133-0) 134

[to AUTOSAR Release 17-10](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . 134 [B.1.1 Added Traceables in 17-10](#page-133-2) . . . . . . . . . . . . . . . . . . . 134 [B.1.2 Changed Traceables in 17-10](#page-134-0) . . . . . . . . . . . . . . . . . . 135 [B.1.3 Deleted Traceables in 17-10](#page-135-0) . . . . . . . . . . . . . . . . . . 136 [B.1.4 Added Constraints in 17-10](#page-135-1) . . . . . . . . . . . . . . . . . . . 136 [B.1.5 Changed Constraints in 17-10](#page-136-0) . . . . . . . . . . . . . . . . . 137 [B.1.6 Deleted Constraints in 17-10](#page-136-1) . . . . . . . . . . . . . . . . . . 137

[to AUTOSAR Release 18-03](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . 137 [B.2.1 Added Traceables in 18-03](#page-136-3) . . . . . . . . . . . . . . . . . . . 137 [B.2.2 Changed Traceables in 18-03](#page-137-0) . . . . . . . . . . . . . . . . . . 138 [B.2.3 Deleted Traceables in 18-03](#page-139-0) . . . . . . . . . . . . . . . . . . 140 [B.2.4 Added Constraints in 18-03](#page-139-1) . . . . . . . . . . . . . . . . . . . 140 [B.2.5 Changed Constraints in 18-03](#page-139-2) . . . . . . . . . . . . . . . . . 140 [B.2.6 Deleted Constraints in 18-03](#page-139-3) . . . . . . . . . . . . . . . . . . 140

[to AUTOSAR Release 18-10](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . 141 [B.3.1 Added Traceables in 18-10](#page-140-1) . . . . . . . . . . . . . . . . . . . 141 [B.3.2 Changed Traceables in 18-10](#page-140-2) . . . . . . . . . . . . . . . . . . 141 [B.3.3 Deleted Traceables in 18-10](#page-141-0) . . . . . . . . . . . . . . . . . . 142 [B.3.4 Added Constraints in 18-10](#page-141-1) . . . . . . . . . . . . . . . . . . . 142 [B.3.5 Changed Constraints in 18-10](#page-141-2) . . . . . . . . . . . . . . . . . 142 [B.3.6 Deleted Constraints in 18-10](#page-142-0) . . . . . . . . . . . . . . . . . . 143

[to AUTOSAR Release 19-03](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . 143 [B.4.1 Added Traceables in R19-03](#page-142-2) . . . . . . . . . . . . . . . . . . 143 [B.4.2 Changed Traceables in R19-03](#page-142-3) . . . . . . . . . . . . . . . . . 143 [B.4.3 Deleted Traceables in R19-03](#page-143-0) . . . . . . . . . . . . . . . . . 144 [B.4.4 Added Constraints in R19-03](#page-143-1) . . . . . . . . . . . . . . . . . . 144 [B.4.5 Changed Constraints in R19-03](#page-143-2) . . . . . . . . . . . . . . . . 144 [B.4.6 Deleted Constraints in R19-03](#page-143-3) . . . . . . . . . . . . . . . . . 144

[B.1 Constraint and Specification Item History of this document according](#page-133-1)

[B.2 Constraint and Specification Item History of this document according](#page-136-2)

[B.3 Constraint and Specification Item History of this document according](#page-140-0)

[B.4 Constraint and Specification Item History of this document according](#page-142-1)

8 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[B.5 Constraint and Specification Item History of this document according](#page-144-0)

9 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[to AUTOSAR Release R19-11](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . 145 [B.5.1 Added Traceables in R19-11](#page-144-1) . . . . . . . . . . . . . . . . . . 145 [B.5.2 Changed Traceables in R19-11](#page-145-0) . . . . . . . . . . . . . . . . . 146 [B.5.3 Deleted Traceables in R19-11](#page-148-0) . . . . . . . . . . . . . . . . . 149 [B.5.4 Added Constraints in R19-11](#page-148-1) . . . . . . . . . . . . . . . . . . 149 [B.5.5 Changed Constraints in R19-11](#page-148-2) . . . . . . . . . . . . . . . . 149 [B.5.6 Deleted Constraints in R19-11](#page-148-3) . . . . . . . . . . . . . . . . . 149

<span id="page-9-0"></span>**1 Introduction and functional overview**

tional cluster within the [Adaptive Platform Foundation](#page-13-0).

[System](#page-13-2) to perform run-time scheduling of [Applications](#page-13-1).

<span id="page-9-1"></span>**1.1 What is Execution Management?**

[AUTOSAR Adaptive Platform](#page-13-3) [Machines](#page-13-6).

[AUTOSAR Adaptive Platform](#page-13-3).

started.

This document is the software specification of the [Execution Management](#page-12-0) func-

[Execution Management](#page-12-0) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of [Appli](#page-13-1)[cations](#page-13-1). [Execution Management](#page-12-0) works with, and configures, the [Operating](#page-13-2)

Chapter [7](#page-22-0) describes how [Execution Management](#page-12-0) concepts are realized within the

[Execution Management](#page-12-0) is the functional cluster within the [Adaptive Platform](#page-13-0) [Foundation](#page-13-0) that is responsible for platform initialization and the startup and shutdown of [Adaptive Applications](#page-13-4). It performs these tasks using information contained within one or more [Manifest](#page-13-5) files such as when and how [Executables](#page-11-1) should be

The [Execution Management](#page-12-0) functional cluster is part of the [AUTOSAR Adaptive](#page-13-3) [Platform](#page-13-3). However, the [AUTOSAR Adaptive Platform](#page-13-3) is usually not exclusively used within a single AUTOSAR System as the vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform*. The System design for the entire vehicle will therefore cover both *AUTOSAR Classic Platform* ECUs as well as

The set of programming interfaces to the [Adaptive Applications](#page-13-4) is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include

[Execution Management](#page-12-0), in common with other [Applications](#page-13-1) is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-12-0) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and user-level [Applications](#page-13-1). The launching order is derived by [Execution Management](#page-12-0) according to the specification defined in this

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-12-1) functional cluster [\[2\]](#page-14-3) of the [Adaptive Platform](#page-13-0) [Foundation](#page-13-0). In order to use the Adaptive AUTOSAR Services, the functional clusters in the [Adaptive Platform Foundation](#page-13-0) must be properly initialized beforehand.

10 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

document to ensure proper startup of the [AUTOSAR Adaptive Platform](#page-13-3).

<span id="page-9-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

those of [Execution Management](#page-12-0) specified in Chapter [8.](#page-96-0)

Please refer to the respective specifications regarding more information on [Communi-](#page-12-1)

11 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cation Management](#page-12-1).

Part of an [Application](#page-13-1). It consists of executable code (with exactly one entry point) created at integation time that can be deployed and installed on a [Machine](#page-13-6). An [Application](#page-13-1) may consist of one or more [Executables](#page-11-1), each of which can be de-

A [Modelled Process](#page-11-3) is an instance of an [Executable](#page-11-1) to be executed on a [Machine](#page-13-6) and has a 1:1 association with the ARXML/Meta-Model element [Process](#page-129-0). This document also uses the term process (without the "modelled" prefix) to refer to

A type of [Modelled Process](#page-11-3) with an associated [Executable](#page-11-1) where [reportingBehavior](#page-127-0) is omitted ([TPS\_MANI\_01279]) or set to [reportsExecutionState](#page-128-0). A [Reporting Process](#page-11-4) is expected to report its Execution State to [Execution Manage-](#page-12-0)

A type of [Modelled Process](#page-11-3) with an associated [Executable](#page-11-1) where [reportingBehavior](#page-127-0) set to [doesNotReportExecu](#page-128-1)[tionState](#page-128-1). A [Non-reporting Process](#page-11-5) is **not** expected to

A type of [Reporting Process](#page-11-4) that is associated with [Non-re](#page-11-5)[porting Process](#page-11-5) and used to determine when functionality expected from [Non-reporting Process](#page-11-5) is available. Whenever functional dependency exist on [Non-reporting Pro](#page-11-5)[cess](#page-11-5), you can configure proxy [Execution Dependencies](#page-12-2) on [Companion Process](#page-11-6) and make its own [kRunning](#page-96-4) reporting

A type of [Modelled Process](#page-11-3) that has [terminationBehav](#page-131-0)[ior](#page-131-0) configured to [processIsSelfTerminating](#page-132-0). This type of [Modelled Process](#page-11-3) is allowed to self initiate termination procedure (i.e. just terminate with exit status EXIT\_SUCCESS), or wait for [Execution Management](#page-12-0) to initiate termination procedure

The event consumed by [Execution Management](#page-12-0) when a [Modelled Process](#page-11-3) terminates without prior request via SIGTERM and has [terminationBehavior](#page-131-0) configured to [pro](#page-132-1)[cessIsNotSelfTerminating](#page-132-1). Please note that every [Unex](#page-11-7)[pected Self-termination](#page-11-7) is also an [Unexpected Ter](#page-11-8)[mination](#page-11-8), so requirements for the later apply here as well.

The event consumed by [Execution Management](#page-12-0) when a [Modelled Process](#page-11-3) terminates with exit status other than 0 (EXIT\_SUCCESS). Any kind of unhandled signal will result in an [Unexpected Termination](#page-11-8) and thus a non 0 exit status.

report its Execution State to [Execution Management](#page-12-0).

conditional on monitored [Non-reporting Process](#page-11-5).

A [process](#page-11-2) refers to the OS concept of a running process. **Attention:** [process](#page-11-2) is **not equal** to [Modelled Process](#page-11-3) (see below). Hence each [Modelled Process](#page-11-3) has at some time a related (OS) process but a process may not always have a related

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

**Term Description**

<span id="page-11-1"></span>Executable

<span id="page-11-2"></span>process

<span id="page-11-3"></span>Modelled Process

<span id="page-11-4"></span>Reporting Process

<span id="page-11-5"></span>Non-reporting Process

<span id="page-11-6"></span>Companion Process

<span id="page-11-9"></span>Self-terminating Process

<span id="page-11-7"></span>Unexpected Self-termination

<span id="page-11-8"></span>Unexpected Termination

All technical terms used throughout this document – except the ones listed here – can

ployed to different [Machines](#page-13-6).

the OS concept of a running process.

[Modelled Process](#page-11-3).

[ment](#page-12-0).

via SIGTERM.

12 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

be found in the official [\[3\]](#page-14-4) AUTOSAR Glossary or [\[4\]](#page-14-5) TPS Manifest Specification.

Dependencies between [Modelled Process](#page-11-3) instances can be configured to define a sequence for starting and terminating

The element of the [AUTOSAR Adaptive Platform](#page-13-3) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-13-3)

The element defining modes of operation for [AUTOSAR Adap](#page-13-3)[tive Platform](#page-13-3). It allows flexible definition of functions which

A [Function Group](#page-12-3) is a set of coherent [Modelled Pro](#page-11-3)[cesses](#page-11-3) which need to be controlled consistently. Depending on the state of the [Function Group](#page-12-3), [processes](#page-11-2) (related to the

[Modelled Processes](#page-11-3) can belong to more than one [Function](#page-12-4)

"MachineFG" is a [Function Group](#page-12-3) with a predefined name, which is mainly used to control [Machine](#page-13-6) lifecycle and [pro](#page-11-2)[cesses](#page-11-2) of platform level [Applications](#page-13-1). Other [Function](#page-12-3) [Groups](#page-12-3) are sort of general purpose tools used (for example) to

The element of [State Management](#page-12-5) that characterizes the current status of a set of (functionally coherent) user-level [Appli-](#page-13-1)

The set of [Function Groups](#page-12-3) and their [Function Group](#page-12-4) [States](#page-12-4) is machine specific and are configured in [Machine](#page-12-6)

Any state of a [Function Group](#page-12-3), which is not modelled. A [Function Group](#page-12-3) is in an [Undefined Function Group](#page-12-7) [State](#page-12-7) during state transition, if a state transition failed or if an [Unexpected Termination](#page-11-8) or [Unexpected Self-ter-](#page-11-7)

A state of [Function Group](#page-12-3) "MachineFG" with some predefined states (Startup/Shutdown/Restart). This can term can refer to the current state ("The Machine State is ..."), to a specific state ("In Machine State Startup ..."), or to a set of states ("In Machine

[Manifest](#page-13-5) file to configure execution of an [Adaptive Appli](#page-13-4)[cation](#page-13-4). An [Execution Manifest](#page-12-8) is created at integration time and deployed onto a [Machine](#page-13-6) together with the [Exe](#page-11-1)[cutable](#page-11-1) to which it is attached. It supports the integration of the [Executable](#page-11-1) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-13-5) file to configure a [Machine](#page-13-6). The [Machine Man](#page-12-6)[ifest](#page-12-6) holds all configuration information which cannot be as-

are reproducible, assuming a given initial internal state.

[process](#page-11-2), i.e. started instance of that [Executable](#page-11-1).

signed to a specific [Executable](#page-11-1) or [process](#page-11-2).

[tive Platform](#page-13-3) and [Adaptive Applications](#page-13-4).

[Modelled Processes](#page-11-3)) are started or terminated.

control [processes](#page-11-2) of user level [Applications](#page-13-1).

[Group State](#page-12-4) (but at exactly one [Function Group](#page-12-3)).

are active on the platform at any given time.

<span id="page-12-2"></span>Execution Dependency

<span id="page-12-0"></span>Execution Management

<span id="page-12-5"></span>State Management

<span id="page-12-3"></span>Function Group

<span id="page-12-4"></span>Function Group State

<span id="page-12-9"></span>Machine State

<span id="page-12-8"></span>Execution Manifest

<span id="page-12-6"></span>Machine Manifest

<span id="page-12-7"></span>Undefined Function Group State

them.

[cations](#page-13-1).

[Manifest](#page-12-6).

[mination](#page-11-7) happened.

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[Foundation](#page-13-0)

States Startup or Shutdown ..."). Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

<span id="page-12-1"></span>Communication Management <sup>A</sup> [Functional Cluster](#page-13-7) within the [Adaptive Platform](#page-13-0)

13 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-13-2"></span>Operating System Software responsible for managing [processes](#page-11-2) on a [Machine](#page-13-6)

ExecutionClient [Adaptive Application](#page-13-4) interface to [Execution Manage-](#page-12-0)

<span id="page-13-9"></span>Platform Health Management <sup>A</sup> [Functional Cluster](#page-13-7) within the [Adaptive Platform](#page-13-0)

<span id="page-13-17"></span>Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-13-4)[cation](#page-13-4) error recovery.

<span id="page-13-12"></span>Service Instance Manifest [Manifest](#page-13-5) file to configure [Service](#page-13-8) usage of an [Adaptive](#page-13-4)

[ment](#page-12-0).

agement.

<span id="page-13-13"></span>Process State Lifecycle state of a [Modelled Process](#page-11-3)

[Foundation](#page-13-0)

[Application](#page-13-4).

in the same domain.

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[3\]](#page-14-4) AUTOSAR Glossary or [\[4\]](#page-14-5) TPS Manifest Specification – they are repeated here for

<span id="page-13-14"></span><span id="page-13-11"></span>**Table 2.2: Glossary-defined Technical Terms**

14 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

DeterministicClient

<span id="page-13-15"></span>StateClient

<span id="page-13-10"></span>Trusted Platform

tracing purposes.

**Term Description**

<span id="page-13-8"></span><span id="page-13-7"></span><span id="page-13-6"></span><span id="page-13-5"></span><span id="page-13-4"></span><span id="page-13-3"></span><span id="page-13-1"></span><span id="page-13-0"></span>Adaptive Application see [\[3\]](#page-14-4) AUTOSAR Glossary Application see [\[3\]](#page-14-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[3\]](#page-14-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[3\]](#page-14-4) AUTOSAR Glossary Adaptive Platform Services see [\[3\]](#page-14-4) AUTOSAR Glossary Manifest see [\[3\]](#page-14-4) AUTOSAR Glossary Executable see [\[3\]](#page-14-4) AUTOSAR Glossary Functional Cluster see [\[3\]](#page-14-4) AUTOSAR Glossary Machine see [\[3\]](#page-14-4) AUTOSAR Glossary Service see [\[3\]](#page-14-4) AUTOSAR Glossary Service Interface see [\[3\]](#page-14-4) AUTOSAR Glossary Service Discovery see [\[3\]](#page-14-4) AUTOSAR Glossary

<span id="page-13-16"></span>DeterministicSyncMaster

and for providing an interface to hardware resources.

[Adaptive Application](#page-13-4) interface to [Execution Manage](#page-12-0)[ment](#page-12-0) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

[State Management](#page-12-5) interface to [Execution Management](#page-12-0) to support [Function Group State](#page-12-4) and [Machine State](#page-12-9) man-

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

A synchronization control point that receives the synchronization requests through a dedicated communication channel, for example ara::com, and sends the calculated cycle information for the next execution cycle to the connected [DeterministicClient](#page-126-1)s

<span id="page-14-1"></span>**3 Related documentation**

http://www.ietf.org/rfc/rfc2119.txt

AUTOSAR\_TR\_Glossary

<span id="page-14-6"></span>[5] Specification of the Adaptive Core AUTOSAR\_SWS\_AdaptiveCore

<span id="page-14-5"></span>[4] Specification of Manifest

<span id="page-14-9"></span>[8] Specification of Persistency

AUTOSAR\_SWS\_Persistency

<span id="page-14-11"></span>[10] Methodology for Adaptive Platform

<span id="page-14-12"></span>[11] Specification of State Management

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_SWS\_StateManagement

<span id="page-14-13"></span>[12] Guidelines for using Adaptive Platform interfaces

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-14-14"></span>[13] Standard for Information Technology–Portable Operating System Interface

<span id="page-14-15"></span>[14] Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, 'Basic Concepts and Taxonomy of Dependable and Secure Computing', IEEE Transactions on Dependable and Secure Computing, Vol. 1, No. 1, January-March 2004

15 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-14-3"></span>[2] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-14-7"></span>[6] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

<span id="page-14-8"></span>[7] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-14-10"></span>[9] Specification of Platform Health Management for Adaptive Platform

AUTOSAR\_SWS\_CommunicationManagement

[agement](#page-12-0) are:

<span id="page-14-4"></span>[3] Glossary

<span id="page-14-2"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-0"></span>[1] Key words for use in RFCs to Indicate Requirement Levels

The main documents that serve as input for the specification of the [Execution Man-](#page-12-0)

<span id="page-15-1"></span>[15] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-15-0"></span>**3.2 Further applicable specification**

mentation of [Execution Management](#page-12-0).

AUTOSAR provides a core specification [\[5\]](#page-14-6) which is also applicable for [Execution](#page-12-0) [Management](#page-12-0). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for imple-

16 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-16-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of [Execution Management](#page-12-0) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-13-3) with the intent to provide an indication how [Execution Management](#page-12-0) within the context of the [AUTOSAR Adaptive](#page-13-3)

The following functionality is mentioned within this document but is not fully specified

**Section [7.7](#page-81-0) Resource Limitation and Section [7.8](#page-88-0) Fault Tolerance** – these sec-

Section [7.6.4](#page-74-0) describes synchronization requirements for redundant deterministic execution that were required but not elaborated in [7.6.2.](#page-62-0) The interface of using a communication API other than ara::com is not in the scope of the specification. We focus on the single domain synchronization for the current release, i.e. the redundant deterministic execution is in the same OS or ECU. The models and configuration for deterministic synchronization and the details of interaction with Software Lockstep will

Section [6.1](#page-21-0) details requirements from [Execution Management](#page-12-0) Requirement Specification [\[6\]](#page-14-7) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-12-0) will evolve in future re-

The functionality described above is subject to modification and will be considered for

17 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tions have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal requirements in

<span id="page-16-1"></span>**4.1 Known Limitations**

the next release.

be specified in later release.

leases of the [AUTOSAR Adaptive Platform](#page-13-3).

inclusion in a future release of this document.

in this release:

[Platform](#page-13-3) will evolve in future releases.

<span id="page-17-0"></span>**5 Dependencies to other Functional Clusters**

scheduling parameters or to execute an [Application](#page-13-1).

Resource Group limitation of the data storage for processes.

<span id="page-17-1"></span>**5.1 Protocol layer dependencies**

[State](#page-12-4) change.

None.

[Execution Management](#page-12-0) is dependent on the Operating System Interface [\[7\]](#page-14-8). The OSI is used to control specific aspects of [Application](#page-13-1) execution, for example, to set

[Execution Management](#page-12-0) may dependent on the Operating System beyond the Operating System Interface [\[7\]](#page-14-8), e.g to control the core affinity of processes (refer [7.7.3.2\)](#page-84-2).

There are no requirements within this document that mandate a specific dependency the Persistency [\[8\]](#page-14-9) functional cluster however an implementation of [Execution Man](#page-12-0)[agement](#page-12-0) may require the storage of persistent data. One possible use case might be

[Execution Management](#page-12-0) might provide supporting [process](#page-11-2) information to [Plat](#page-13-9)[form Health Management](#page-13-9) [\[9\]](#page-14-10). The exact form of the information is platform dependent and therefore not standardized by AUTOSAR. However it is expected to include information about [process](#page-11-2) startup/termination and/or [Function Group](#page-12-4)

18 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_02542\]](#page-118-1)

[\[SWS\\_EM\\_02544\]](#page-98-3)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_02284\]](#page-122-5)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_02286\]](#page-122-3) [\[SWS\\_EM\\_02287\]](#page-123-2) [\[SWS\\_EM\\_02288\]](#page-123-3) [\[SWS\\_EM\\_02289\]](#page-124-1) [\[SWS\\_EM\\_02290\]](#page-121-3) [\[SWS\\_EM\\_02291\]](#page-122-4)

[\[SWS\\_EM\\_02288\]](#page-123-3) [\[SWS\\_EM\\_02289\]](#page-124-1) [\[SWS\\_EM\\_02291\]](#page-122-4) [\[SWS\\_EM\\_02542\]](#page-118-1)

[\[SWS\\_EM\\_02284\]](#page-122-5) [\[SWS\\_EM\\_02541\]](#page-98-4)

[\[SWS\\_EM\\_02546\]](#page-99-4) [\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_02246\]](#page-39-1) [\[SWS\\_EM\\_02247\]](#page-40-1) [\[SWS\\_EM\\_02248\]](#page-40-2) [\[SWS\\_EM\\_02249\]](#page-40-3) [\[SWS\\_EM\\_02281\]](#page-120-3) [\[SWS\\_EM\\_02282\]](#page-120-4) [\[SWS\\_EM\\_02283\]](#page-121-2) [\[SWS\\_EM\\_02284\]](#page-122-5) [\[SWS\\_EM\\_02286\]](#page-122-3) [\[SWS\\_EM\\_02287\]](#page-123-2) [\[SWS\\_EM\\_02288\]](#page-123-3) [\[SWS\\_EM\\_02289\]](#page-124-1) [\[SWS\\_EM\\_02290\]](#page-121-3) [\[SWS\\_EM\\_02291\]](#page-122-4)

[\[SWS\\_EM\\_02276\]](#page-115-2) [\[SWS\\_EM\\_02283\]](#page-121-2) [\[SWS\\_EM\\_02286\]](#page-122-3) [\[SWS\\_EM\\_02287\]](#page-123-2) [\[SWS\\_EM\\_02288\]](#page-123-3) [\[SWS\\_EM\\_02290\]](#page-121-3) [\[SWS\\_EM\\_02291\]](#page-122-4) [\[SWS\\_EM\\_02542\]](#page-118-1)

<span id="page-18-0"></span>**6 Requirements Tracing**

<span id="page-18-1"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-18-2"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-18-5"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-18-7"></span>**[RS\_AP\_00125]** Enumerator and constant names.

<span id="page-18-8"></span>**[RS\_AP\_00129]** Public types defined by

<span id="page-18-11"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-18-9"></span>**[RS\_AP\_00132]** noexcept behavior of API

functions

<span id="page-18-10"></span>**[RS\_AP\_00133]** noexcept behavior of move and

swap operations

The following tables reference the requirements specified in [\[6\]](#page-14-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-18-4"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_EM\\_02544\]](#page-98-3) [\[SWS\\_EM\\_NA\]](#page-21-1)

<span id="page-18-13"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_EM\\_02276\]](#page-115-2) [\[SWS\\_EM\\_02283\]](#page-121-2)

<span id="page-18-14"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_EM\\_02276\]](#page-115-2) [\[SWS\\_EM\\_02283\]](#page-121-2)

<span id="page-18-12"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_EM\\_02281\]](#page-120-3) [\[SWS\\_EM\\_02282\]](#page-120-4)

<span id="page-18-6"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_EM\\_02544\]](#page-98-3) [\[SWS\\_EM\\_02545\]](#page-98-5)

<span id="page-18-16"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_EM\\_02281\]](#page-120-3) [\[SWS\\_EM\\_02282\]](#page-120-4)

<span id="page-18-15"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_EM\\_02292\]](#page-123-4) [\[SWS\\_EM\\_02542\]](#page-118-1)

19 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

functional clusters shall be

shall represent a rich and modern programming

implementation without dynamic

designed to allow

memory allocation.

environment.

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

compatible with C++14.

<span id="page-18-3"></span>**[RS\_AP\_00115]** Namespaces. [\[SWS\\_EM\\_NA\]](#page-21-1)

Platform shall support source code portability for AUTOSAR

[\[SWS\\_EM\\_02544\]](#page-98-3) [\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_01014\]](#page-85-1) [\[SWS\\_EM\\_01015\]](#page-85-2) [\[SWS\\_EM\\_01041\]](#page-85-3) [\[SWS\\_EM\\_01042\]](#page-85-4)

[\[SWS\\_EM\\_02102\]](#page-83-1) [\[SWS\\_EM\\_02103\]](#page-83-2) [\[SWS\\_EM\\_02106\]](#page-86-1) [\[SWS\\_EM\\_02107\]](#page-87-1) [\[SWS\\_EM\\_02108\]](#page-87-2) [\[SWS\\_EM\\_02109\]](#page-87-3)

[\[SWS\\_EM\\_01030\]](#page-28-1) [\[SWS\\_EM\\_01033\]](#page-49-0)

[\[SWS\\_EM\\_01012\]](#page-38-1) [\[SWS\\_EM\\_01072\]](#page-38-2) [\[SWS\\_EM\\_01073\]](#page-38-3) [\[SWS\\_EM\\_01074\]](#page-39-2) [\[SWS\\_EM\\_01075\]](#page-39-3) [\[SWS\\_EM\\_01076\]](#page-39-4) [\[SWS\\_EM\\_01077\]](#page-39-5) [\[SWS\\_EM\\_01078\]](#page-39-6) [\[SWS\\_EM\\_02246\]](#page-39-1) [\[SWS\\_EM\\_02247\]](#page-40-1) [\[SWS\\_EM\\_02248\]](#page-40-2) [\[SWS\\_EM\\_02249\]](#page-40-3)

[\[SWS\\_EM\\_01404\]](#page-32-2) [\[SWS\\_EM\\_01405\]](#page-32-3)

[\[SWS\\_EM\\_02299\]](#page-91-2) [\[SWS\\_EM\\_02300\]](#page-91-3) [\[SWS\\_EM\\_02301\]](#page-91-4) [\[SWS\\_EM\\_02302\]](#page-91-5) [\[SWS\\_EM\\_02303\]](#page-91-6) [\[SWS\\_EM\\_02304\]](#page-92-0) [\[SWS\\_EM\\_02305\]](#page-93-1) [\[SWS\\_EM\\_02306\]](#page-93-2) [\[SWS\\_EM\\_02307\]](#page-94-0) [\[SWS\\_EM\\_02308\]](#page-94-1) [\[SWS\\_EM\\_02309\]](#page-94-2) [\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_01043\]](#page-85-5)

[\[SWS\\_EM\\_02104\]](#page-84-3)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_NA\]](#page-21-1)

**Requirement Description Satisfied by**

<span id="page-19-5"></span><span id="page-19-4"></span>**[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_EM\\_NA\]](#page-21-1) **[RS\_AP\_00136]** Usage of string types. [\[SWS\\_EM\\_NA\]](#page-21-1)

<span id="page-19-10"></span>**[RS\_AP\_00141]** Usage of out parameters. [\[SWS\\_EM\\_NA\]](#page-21-1)

set-up one process for the execution of each [Modelled](#page-11-3)

support the configuration of OS resource budgets for [process](#page-11-2) and groups of [processes](#page-11-2).

support the binding of all threads of a given process to a specified

set of processor cores.

ensure it is the sole entity starting [processes](#page-11-2).

support multiple instances of

support self-initiated graceful shutdown of [processes](#page-11-2).

support a Trusted Platform.

perform [Machine](#page-13-6)-wide coordination of [processes](#page-11-2).

provide APIs to the [process](#page-11-2) for configuring external trigger conditions for its activities.

20 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-19-3"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-19-6"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-19-7"></span>**[RS\_AP\_00138]** Return type of asynchronous

<span id="page-19-8"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-19-11"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-19-12"></span>**[RS\_AP\_00143]** Use 32-bit integral types by default.

<span id="page-19-9"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

destructors

function calls.

function calls.

operations.

<span id="page-19-16"></span>**[RS\_EM\_00002]** [Execution Management](#page-12-0) shall

[Process](#page-11-3).

<span id="page-19-17"></span>**[RS\_EM\_00005]** [Execution Management](#page-12-0) shall

<span id="page-19-18"></span>**[RS\_EM\_00008]** [Execution Management](#page-12-0) shall

<span id="page-19-13"></span>**[RS\_EM\_00009]** [Execution Management](#page-12-0) shall

<span id="page-19-15"></span>**[RS\_EM\_00010]** [Execution Management](#page-12-0) shall

<span id="page-19-14"></span>**[RS\_EM\_00011]** [Execution Management](#page-12-0) shall

<span id="page-19-0"></span>**[RS\_EM\_00014]** [Execution Management](#page-12-0) shall

<span id="page-19-1"></span>**[RS\_EM\_00050]** [Execution Management](#page-12-0) shall

<span id="page-19-2"></span>**[RS\_EM\_00051]** [Execution Management](#page-12-0) shall

[Executables](#page-11-1).

[\[SWS\\_EM\\_01301\]](#page-65-2) [\[SWS\\_EM\\_01302\]](#page-66-0) [\[SWS\\_EM\\_01303\]](#page-66-1) [\[SWS\\_EM\\_01304\]](#page-66-2) [\[SWS\\_EM\\_01351\]](#page-67-0) [\[SWS\\_EM\\_01352\]](#page-67-1) [\[SWS\\_EM\\_01353\]](#page-67-2) [\[SWS\\_EM\\_02201\]](#page-96-5) [\[SWS\\_EM\\_02203\]](#page-97-2) [\[SWS\\_EM\\_02210\]](#page-103-2) [\[SWS\\_EM\\_02211\]](#page-103-3) [\[SWS\\_EM\\_02215\]](#page-104-3) [\[SWS\\_EM\\_02216\]](#page-104-4) [\[SWS\\_EM\\_02217\]](#page-104-5) [\[SWS\\_EM\\_02510\]](#page-101-3) [\[SWS\\_EM\\_02520\]](#page-101-4) [\[SWS\\_EM\\_02530\]](#page-102-3) [\[SWS\\_EM\\_02531\]](#page-102-4) [\[SWS\\_EM\\_02532\]](#page-102-5) [\[SWS\\_EM\\_02540\]](#page-102-6)

[\[SWS\\_EM\\_01305\]](#page-68-1) [\[SWS\\_EM\\_01306\]](#page-68-2) [\[SWS\\_EM\\_01307\]](#page-68-3) [\[SWS\\_EM\\_01308\]](#page-70-1) [\[SWS\\_EM\\_01310\]](#page-71-2) [\[SWS\\_EM\\_01311\]](#page-71-3) [\[SWS\\_EM\\_01312\]](#page-71-4) [\[SWS\\_EM\\_01313\]](#page-71-5) [\[SWS\\_EM\\_01320\]](#page-76-0) [\[SWS\\_EM\\_01321\]](#page-76-1) [\[SWS\\_EM\\_01322\]](#page-76-2) [\[SWS\\_EM\\_01323\]](#page-76-3) [\[SWS\\_EM\\_01324\]](#page-77-0) [\[SWS\\_EM\\_01325\]](#page-79-1) [\[SWS\\_EM\\_01326\]](#page-79-2) [\[SWS\\_EM\\_01327\]](#page-80-0) [\[SWS\\_EM\\_02202\]](#page-97-3) [\[SWS\\_EM\\_02203\]](#page-97-2) [\[SWS\\_EM\\_02211\]](#page-103-3) [\[SWS\\_EM\\_02215\]](#page-104-3) [\[SWS\\_EM\\_02220\]](#page-105-2) [\[SWS\\_EM\\_02221\]](#page-105-3) [\[SWS\\_EM\\_02225\]](#page-106-2) [\[SWS\\_EM\\_02226\]](#page-106-3) [\[SWS\\_EM\\_02230\]](#page-107-2) [\[SWS\\_EM\\_02231\]](#page-108-2) [\[SWS\\_EM\\_02235\]](#page-107-3) [\[SWS\\_EM\\_02236\]](#page-108-3)

[\[SWS\\_EM\\_01000\]](#page-41-0) [\[SWS\\_EM\\_01001\]](#page-35-0) [\[SWS\\_EM\\_01050\]](#page-34-0) [\[SWS\\_EM\\_01051\]](#page-34-1)

[\[SWS\\_EM\\_01013\]](#page-49-1) [\[SWS\\_EM\\_01023\]](#page-45-1) [\[SWS\\_EM\\_01032\]](#page-44-0) [\[SWS\\_EM\\_01033\]](#page-49-0) [\[SWS\\_EM\\_01060\]](#page-53-0) [\[SWS\\_EM\\_01065\]](#page-54-0) [\[SWS\\_EM\\_01066\]](#page-55-0) [\[SWS\\_EM\\_01067\]](#page-58-0) [\[SWS\\_EM\\_01107\]](#page-49-2) [\[SWS\\_EM\\_01109\]](#page-49-3) [\[SWS\\_EM\\_01110\]](#page-49-4) [\[SWS\\_EM\\_02241\]](#page-45-2) [\[SWS\\_EM\\_02245\]](#page-57-0) [\[SWS\\_EM\\_02250\]](#page-45-3) [\[SWS\\_EM\\_02251\]](#page-54-1) [\[SWS\\_EM\\_02253\]](#page-55-1) [\[SWS\\_EM\\_02254\]](#page-49-5) [\[SWS\\_EM\\_02255\]](#page-54-2) [\[SWS\\_EM\\_02258\]](#page-54-3) [\[SWS\\_EM\\_02259\]](#page-55-2) [\[SWS\\_EM\\_02260\]](#page-55-3) [\[SWS\\_EM\\_02263\]](#page-109-2) [\[SWS\\_EM\\_02264\]](#page-109-3) [\[SWS\\_EM\\_02265\]](#page-110-2) [\[SWS\\_EM\\_02266\]](#page-110-3) [\[SWS\\_EM\\_02267\]](#page-111-2) [\[SWS\\_EM\\_02268\]](#page-111-3) [\[SWS\\_EM\\_02269\]](#page-112-2) [\[SWS\\_EM\\_02270\]](#page-112-3) [\[SWS\\_EM\\_02271\]](#page-113-3) [\[SWS\\_EM\\_02272\]](#page-113-4) [\[SWS\\_EM\\_02273\]](#page-113-5) [\[SWS\\_EM\\_02274\]](#page-114-2) [\[SWS\\_EM\\_02275\]](#page-114-3) [\[SWS\\_EM\\_02276\]](#page-115-2) [\[SWS\\_EM\\_02277\]](#page-115-3) [\[SWS\\_EM\\_02278\]](#page-116-1) [\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02280\]](#page-55-4) [\[SWS\\_EM\\_02297\]](#page-59-0) [\[SWS\\_EM\\_02298\]](#page-117-2) [\[SWS\\_EM\\_02310\]](#page-55-5) [\[SWS\\_EM\\_02311\]](#page-54-4) [\[SWS\\_EM\\_02312\]](#page-56-0) [\[SWS\\_EM\\_02313\]](#page-58-1) [\[SWS\\_EM\\_02314\]](#page-58-2) [\[SWS\\_EM\\_02541\]](#page-98-4) [\[SWS\\_EM\\_02542\]](#page-118-1) [\[SWS\\_EM\\_02543\]](#page-119-0) [\[SWS\\_EM\\_02544\]](#page-98-3) [\[SWS\\_EM\\_02545\]](#page-98-5) [\[SWS\\_EM\\_02546\]](#page-99-4)

**Requirement Description Satisfied by**

provide APIs to the [process](#page-11-2) for configuring cyclic triggering of its

provide APIs to the [process](#page-11-2) to support deterministic redundant execution of [processes](#page-11-2).

support the ordered startup and shutdown of [processes](#page-11-2).

support [State Management](#page-12-5)

21 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-20-2"></span>**[RS\_EM\_00052]** [Execution Management](#page-12-0) shall

activities.

<span id="page-20-3"></span>**[RS\_EM\_00053]** [Execution Management](#page-12-0) shall

<span id="page-20-0"></span>**[RS\_EM\_00100]** [Execution Management](#page-12-0) shall

<span id="page-20-1"></span>**[RS\_EM\_00101]** [Execution Management](#page-12-0) shall

functionality.

[\[SWS\\_EM\\_01002\]](#page-32-4) [\[SWS\\_EM\\_01003\]](#page-32-5) [\[SWS\\_EM\\_01004\]](#page-32-6) [\[SWS\\_EM\\_01006\]](#page-32-7) [\[SWS\\_EM\\_01055\]](#page-29-2) [\[SWS\\_EM\\_01309\]](#page-30-0) [\[SWS\\_EM\\_01314\]](#page-30-1) [\[SWS\\_EM\\_01401\]](#page-31-1) [\[SWS\\_EM\\_01402\]](#page-31-2) [\[SWS\\_EM\\_01403\]](#page-101-5) [\[SWS\\_EM\\_01404\]](#page-32-2) [\[SWS\\_EM\\_01405\]](#page-32-3) [\[SWS\\_EM\\_02000\]](#page-96-6) [\[SWS\\_EM\\_02001\]](#page-99-5) [\[SWS\\_EM\\_02002\]](#page-100-2) [\[SWS\\_EM\\_02003\]](#page-100-3) [\[SWS\\_EM\\_02030\]](#page-99-6) [\[SWS\\_EM\\_02243\]](#page-30-2)

[\[SWS\\_EM\\_01301\]](#page-65-2) [\[SWS\\_EM\\_01310\]](#page-71-2) [\[SWS\\_EM\\_01312\]](#page-71-4) [\[SWS\\_EM\\_01313\]](#page-71-5)

[\[SWS\\_EM\\_02400\]](#page-95-1)

[\[SWS\\_EM\\_02034\]](#page-90-0)

**Requirement Description Satisfied by**

support [process](#page-11-2) lifecycle

<span id="page-21-3"></span>**[RS\_EM\_00103]** [Execution Management](#page-12-0) shall

<span id="page-21-6"></span>**[RS\_EM\_00111]** [Execution Management](#page-12-0) shall

runtime.

<span id="page-21-4"></span>**[RS\_EM\_00113]** [Execution Management](#page-12-0) shall

execution.

<span id="page-21-0"></span>**6.1 Not applicable requirements**

assist identification of

support time-triggered

[processes](#page-11-2) during [Machine](#page-13-6)

<span id="page-21-2"></span>**[RS\_EM\_NA]** [\[SWS\\_EM\\_NA\]](#page-21-1)

<span id="page-21-5"></span>**[RS\_EM\_00150]** Error Handling. [\[SWS\\_EM\\_02032\]](#page-89-1) [\[SWS\\_EM\\_02033\]](#page-89-2)

<span id="page-21-1"></span>**[SWS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_EM\\_00014,](#page-19-0) [RS\\_EM\\_00050,](#page-19-1) [RS\\_EM\\_00051,](#page-19-2) [RS\\_AP\\_00111,](#page-18-1) [RS\\_AP\\_00114,](#page-18-2) [RS\\_AP\\_00115,](#page-18-3) [RS\\_AP\\_00116,](#page-18-4) [RS\\_AP\\_00119,](#page-18-5) [RS\\_-](#page-18-6) [AP\\_00124,](#page-18-6) [RS\\_AP\\_00125,](#page-18-7) [RS\\_AP\\_00129,](#page-18-8) [RS\\_AP\\_00132,](#page-18-9) [RS\\_AP\\_00133,](#page-18-10) [RS\\_-](#page-19-3) [AP\\_00134,](#page-19-3) [RS\\_AP\\_00135,](#page-19-4) [RS\\_AP\\_00136,](#page-19-5) [RS\\_AP\\_00137,](#page-19-6) [RS\\_AP\\_00138,](#page-19-7) [RS\\_AP\\_-](#page-19-8) [00139,](#page-19-8) [RS\\_AP\\_00140,](#page-19-9) [RS\\_AP\\_00141,](#page-19-10) [RS\\_AP\\_00142,](#page-19-11) [RS\\_AP\\_00143,](#page-19-12) [RS\\_EM\\_NA\)](#page-21-2)*

22 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

management.

<span id="page-22-0"></span>**7 Functional specification**

including the start of [Applications](#page-13-1).

will always produce the same output.

realized within [Execution Management](#page-12-0).

and authenticity of [Applications](#page-13-1).

[Applications](#page-13-1).

[cess](#page-11-2).

management.

[tion](#page-13-1).

[Execution Management](#page-12-0) is a functional cluster contained in the [Adaptive Plat](#page-13-0)[form Foundation](#page-13-0). [Execution Management](#page-12-0) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-12-0) works in conjunction with the Operating System. In particular, [Execution Management](#page-12-0) is responsible for configuring the Operating System to

• Section [7.2](#page-23-4) presents an introduction to key terms within [Execution Manage](#page-12-0)[ment](#page-12-0) focusing on the relationship between [Application](#page-13-1), [Executable](#page-11-1), and [Modelled Process](#page-11-3). With the latter, we refer to an instance of the meta-model describing a process, it will eventually be realized by an operating system [pro-](#page-11-2)

• Section [7.3](#page-28-0) covers the core [Execution Management](#page-12-0) run-time responsibilities

• Section [7.4](#page-29-0) describes the lifecycle of [Applications](#page-13-1) including [Modelled Pro-](#page-11-3)

• Section [7.5](#page-43-0) covers several topics related to State Management within [Execu](#page-12-0)[tion Management](#page-12-0) including execution, [Machine](#page-13-6) and [Function Group](#page-12-3) state

• Section [7.6](#page-60-0) documents support provided by [Execution Management](#page-12-0) *Deterministic* execution such that given the same input and internal state, a calculation

• Section [7.7](#page-81-0) describes how [Execution Management](#page-12-0) supports resource management including the limitation of usage of CPU and memory by an [Applica-](#page-13-1)

• Section [7.8](#page-88-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

• Section [7.9](#page-91-0) covers the topic of [Trusted Platform](#page-13-10), i.e. ensuring the integrity

23 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of [Applications](#page-13-1).

[cess](#page-11-3) state transitions and startup / shutdown sequences.

This chapter describes the functional behavior of [Execution Management](#page-12-0).

<span id="page-23-0"></span>**7.1 Functional Cluster Lifecyle**

<span id="page-23-1"></span>**7.1.1 Startup**

See Section [7.5.2.1.](#page-45-0)

<span id="page-23-2"></span>**7.1.2 Shutdown**

<span id="page-23-3"></span>**7.1.3 Restart**

See Section [7.5.2.2.](#page-46-0)

See Section [7.5.2.2.](#page-46-0)

<span id="page-23-5"></span>**7.2.1 Application**

test cases, etc.).

<span id="page-23-4"></span>**7.2 Technical Overview**

[Executable](#page-11-1), and [Modelled Process](#page-11-3).

the level of the middleware), see [constr\_1605] in [\[4\]](#page-14-5).

of the [AUTOSAR Adaptive Platforms](#page-13-3).

<span id="page-23-6"></span>**7.2.2 Adaptive Application**

This chapter presents a short summary of the relationship between [Application](#page-13-1),

[Applications](#page-13-1) are developed to resolve a set of coherent functional requirements. An [Application](#page-13-1) consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration and execution (e.g. a formal model description based on the AUTOSAR meta model,

[Application](#page-13-1) [Executables](#page-11-1) can be located on user level above the middleware or can implement functional clusters of the [AUTOSAR Adaptive Platform](#page-13-3) (located on

In general, an [Application](#page-13-1), whether user-level or platform-level, is treated the same by [Execution Management](#page-12-0) and can use all mechanisms and APIs provided by the Operating System and other functional clusters of the [AUTOSAR Adaptive Plat](#page-13-3)[form](#page-13-3). However in doing so it potentially restricts its portability to other implementations

An [Adaptive Application](#page-13-4) is a specific type of [Application](#page-13-1). The implementation of an [Adaptive Application](#page-13-4) fully complies with the AUTOSAR specification,

24 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

i.e. it is restricted to the use of APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different implementations of

[Adaptive Applications](#page-13-4) are always located above the middleware. To allow portability and reuse, user level [Applications](#page-13-1) should be [Adaptive Applications](#page-13-4)

> fully AUTOSAR compliant

Adaptive Application

the [AUTOSAR Adaptive Platform](#page-13-3).

Figure [7.1](#page-24-1) shows the different types of Applications.

OS/hardware specific implementation

[Applications](#page-13-4) need to be agreed on beforehand. For details see [\[10\]](#page-14-11).

**process Step Software Meta Information**

Linked, configured and calibrated binary for deployment onto the target [Machine](#page-13-6). The binary might contain code which was generated at integra-

mented in one or more [Executables](#page-11-1) [TPS\_MANI\_01010].

The lifecycle of [Executables](#page-11-1) usually consists of:

tion time.

<span id="page-24-1"></span>**Figure 7.1: Types of Applications**

An [Adaptive Application](#page-13-4) is the result of functional development and is the unit of delivery for [Machine](#page-13-6) specific configuration and integration. Some contracts (e.g. concerning used libraries) and [Service Interfaces](#page-13-11) to interact with other [Adaptive](#page-13-4)

An [Executable](#page-11-1) is a software unit which is part of an [Application](#page-13-1). It has exactly one entry point (main function) [SWS\_OSI\_01001]. An [Application](#page-13-1) can be imple-

25 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

whenever technically possible.

platform/ machine

typical functional cluster Application

<span id="page-24-0"></span>**7.2.3 Executable**

Development and Integration

user level

non portable, e.g. hardware-dependent user Application

AUTOSAR AP R20-11

portable Adaptive Application

reusable platform Application

[Execution Manifest](#page-12-8), see [7.2.5](#page-26-0) and [\[4\]](#page-14-5), and [Service Instance](#page-13-12) [Manifest](#page-13-12) (not used by Execution

Management).

processed Manifests, stored in a platform-specific format which is efficiently readable at [Machine](#page-13-6) startup.

The Execution Management uses contents of the processed Manifests to start up and configure each [pro-](#page-11-2)

Software Package

Execution Manifest

> Update and Configuration Management deployment, authentication, installation

Service Instance Manifest

> offboard machine

[cess](#page-11-2) individually.

installed executable

executable

data base

application manifest processed manifests

Deployment and Removal

safety [Machine](#page-13-6).

functional cluster

<span id="page-25-0"></span>**7.2.4 Modelled Process**

function cluster

API

API

API

other functional clusters

Binary installed on the target [Ma](#page-13-6)[chine](#page-13-6). Previous version (if any) re-

**Table 7.1: [Executable](#page-11-1) Lifecycle**

[Executables](#page-11-1) which belong to the same [Adaptive Application](#page-13-4) might need to be deployed to different [Machines](#page-13-6), e.g. to one high performance [Machine](#page-13-6) and one high

Figure [7.2](#page-25-1) shows the lifecycle of an [Executable](#page-11-1) from deployment to execution.

design, development, integration

(binary) Machine

Execution Management startup, configure OS, shutdown, …

**Figure 7.2: Executable Lifecycle from deployment to execution**

A [Modelled Process](#page-11-3) is an instance of an [Executable](#page-11-1). On the [AUTOSAR Adap](#page-13-3)[tive Platform](#page-13-3), a [Modelled Process](#page-11-3) is realized at run-time as an OS process. For details on how [Execution Management](#page-12-0) starts and stops [processes](#page-11-2) see [7.4.](#page-29-0)

[Execution Management](#page-12-0) treats all [Executables](#page-11-1) and the derived [Modelled Pro-](#page-11-3)

26 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cesses](#page-11-3) the same way, independent of [Application](#page-13-1) boundaries.

API

moved.

binary.

application process

Manifest

process (loaded executable instance)

<span id="page-25-1"></span>OS

API

Execution [process](#page-11-2) started as instance of the

**Remark:** In this release of this document it is mostly assumed that [processes](#page-11-2) are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-12-0) [Management](#page-12-0) only starts and terminates the [processes](#page-11-2) and while the [processes](#page-11-2) are running, [Execution Management](#page-12-0) only interacts with the [processes](#page-11-2) by providing [State Management](#page-12-5) mechanisms (see [7.5\)](#page-43-0) or APIs to support Deterministic

An [Execution Manifest](#page-12-8) is created together with a [Service Instance Mani](#page-13-12)[fest](#page-13-12) (not used by Execution Management) at design time and deployed onto a [Ma-](#page-13-6)

The [Execution Manifest](#page-12-8) specifies the deployment related information of an [Ex](#page-127-1)[ecutable](#page-127-1) and describes in a standardized way the machine-specific configuration of [Modelled Process](#page-11-3) properties (startup parameters, resource group assignment,

The [Execution Manifest](#page-12-8) is bundled with the actual executable code in order to

Each instance of an [Executable](#page-11-1) binary, i.e. each started [process](#page-11-2), is individually configurable, with the option to use a different configuration set per [Machine State](#page-12-9) or per [Function Group State](#page-12-4) (see Section [7.5](#page-43-0) and [TPS\_MANI\_01012], [TPS\_- MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059], [TPS\_-

To perform its necessary actions, [Execution Management](#page-12-0) imposes a number of

For more information regarding the [Execution Manifest](#page-12-8) specification please see

The [Machine Manifest](#page-12-6) is also created at integration time for a specific [Machine](#page-13-6) and is deployed like [Execution Manifests](#page-12-8) whenever its contents change. The [Machine Manifest](#page-12-6) holds all configuration information which cannot be assigned to a specific [Executable](#page-11-1) or its instances (the [Modelled Processes](#page-11-3)), i.e. which is not already covered by an [Execution Manifest](#page-12-8) or a [Service Instance Mani-](#page-13-12)

The contents of a [Machine Manifest](#page-12-6) includes the configuration of [Machine](#page-13-6) properties and features (resources, safety, security, etc.), e.g. configured [Machine States](#page-12-9) and [Function Group States](#page-12-4), resource groups, access right groups, scheduler configuration, SOME/IP configuration, memory segmentation. For details see [\[4\]](#page-14-5).

27 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Execution (see [7.6.3\)](#page-65-0).

<span id="page-26-0"></span>**7.2.5 Execution Manifest**

scheduling priorities etc.).

<span id="page-26-1"></span>**7.2.6 Machine Manifest**

[\[4\]](#page-14-5).

[fest](#page-13-12).

MANI\_01017] and [TPS\_MANI\_01041]).

[chine](#page-13-6) together with the [Executable](#page-11-1) it is attached to.

support the deployment of the executable code onto the [Machine](#page-13-6).

requirements on the content of the [Execution Manifest](#page-12-8).

The [Execution Manifests](#page-12-8) and the [Machine Manifest](#page-12-6) can be transformed from the original standardized ARXML into a platform-specific format (called processed Manifest), which is efficiently readable at [Machine](#page-13-6) startup. The format transformation can be done either off board at integration time or at deployment time, or on the

28 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Machine](#page-13-6) (by Update and Configuration Management) at installation time.

<span id="page-27-0"></span>**7.2.7 Manifest Format**

<span id="page-28-0"></span>**7.3 Execution Management Responsibilities**

in the [Machine Manifest](#page-12-6) and [Execution Manifests](#page-12-8).

[Application](#page-13-1).

sures defined in Section [7.9.](#page-91-0)

the time of process creation.

for incoming service requests.

fore implementation defined.

[Manifest](#page-12-6) and [Execution Manifests](#page-12-8).

start other processes.c*[\(RS\\_EM\\_00009\)](#page-19-13)*

[Execution Management](#page-12-0) is responsible for all aspects of [process](#page-11-2) execution management. A [process](#page-11-2) is a loaded instance of an [Executable](#page-11-1), which is part of an

[Execution Management](#page-12-0) is started as part of the [AUTOSAR Adaptive Platform](#page-13-3)

[Execution Management](#page-12-0) determines when, and possibly in which order, to start or stop [processes](#page-11-2), i.e. instances of the deployed [Executables](#page-11-1), based on information

[Execution Management](#page-12-0) ensures that the integrity and authenticity of all [Executa](#page-11-1)[bles](#page-11-1) and [Executable](#page-11-1)-related data (e.g. manifests) is checked. In the case of a failed integrity or authenticity check, [Execution Management](#page-12-0) carries out the mea-

<span id="page-28-1"></span>**[SWS\_EM\_01030]**{DRAFT} **Restriction of process creation right for processes** [d](#page-12-0) [Execution Management](#page-12-0) shall restrict the rights of [processes](#page-11-2) such that they cannot

The mechanism by which the restriction of [\[SWS\\_EM\\_01030\]](#page-28-1) is implementationspecific, but could be realized by configuring the process capability attribute mask at

Depending on the [Machine State](#page-12-9) or on any other [Function Group State](#page-12-4), deployed [Executables](#page-11-1) are started during [AUTOSAR Adaptive Platform](#page-13-3) startup or later, however it is not expected that all will begin active work immediately since many [processes](#page-11-2) will provide services to other [processes](#page-11-2) and therefore wait and "listen"

[Execution Management](#page-12-0) derives an ordering for startup/shutdown of deployed [Exe](#page-11-1)[cutables](#page-11-1) within the context of Machine and/or Function Group State changes based on declared [Execution Dependencies](#page-12-2) [\[SWS\\_EM\\_01050\]](#page-34-0). The dependencies are

[Execution Management](#page-12-0) is **not** responsible for run-time scheduling of [processes](#page-11-2) since this is the responsibility of the Operating System [SWS\_OSI\_01003]. However, [Execution Management](#page-12-0) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-12-0) from the [Machine](#page-12-6)

[Execution Management](#page-12-0) does not perform standardized termination handling - the response to receipt of a signal, e.g. SIGTERM, by [Execution Management](#page-12-0) is there-

29 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

described in the [Execution Manifests](#page-12-8), see [TPS\_MANI\_01041].

startup phase and is responsible for starting and terminating [processes](#page-11-2).

Terminate

<span id="page-29-0"></span>**7.4 Process Lifecycle Management**

**Initializing** application data initialization

*Execution States* characterizes the internal lifecycle of a [process](#page-11-2). In other words, they describe it from the point of view of a [process](#page-11-2) that is executed. The states visible to

<span id="page-29-3"></span>**Figure 7.3: Execution States**

The Execution State of a [process](#page-11-2) is used by [Execution Management](#page-12-0) to construct and maintain the [Process State](#page-13-13) as described in Section [7.4.2.](#page-31-0) Execution State change notifications from a [process](#page-11-2) result in [Process State](#page-13-13) changes managed by [Execution Management](#page-12-0). The Execution State and [Process State](#page-13-13) are maintained separately so that there is no explicit dependency between a [process](#page-11-2)'s Execution State and [Execution Management](#page-12-0)'s [Process State](#page-13-13). This allows future evolution of [Process State](#page-13-13) without impacting the internal Execution State of the

[Execution Management](#page-12-0) considers [process](#page-11-2) initialization complete when the state [kRunning](#page-96-4) is reached whether this is achieved implicitly or explicitly through a [pro-](#page-11-2)

A [process](#page-11-2) is required (see [\[SWS\\_EM\\_01004\]](#page-32-6)) to report [kRunning](#page-96-4) state using the [ara::exec::ExecutionClient::ReportExecutionState](#page-100-4) interface. It would typically report after the completion of its initialization, but before [Service Discov](#page-13-14)[ery](#page-13-14) is completed. If the [process](#page-11-2) were to report [kRunning](#page-96-4) only after [Service Dis](#page-13-14)[covery](#page-13-14) completion, the non-deterministic delays may impact other [processes](#page-11-2), due

<span id="page-29-2"></span>**[SWS\_EM\_01055] Initiation of process termination** d[Execution Management](#page-12-0) shall initiate [process](#page-11-2) termination by sending the SIGTERM signal to the [process](#page-11-2).c

Note that from the perspective of [Execution Management](#page-12-0), requirement [\[SWS\\_EM\\_01055\]](#page-29-2) only requests the initiation of the steps necessary for termi-

It is possible that a process that should be terminated according to [\[SWS\\_EM\\_01055\]](#page-29-2), e.g. during the handling of [Execution Dependencies](#page-12-2), is no longer alive. However, as [Execution Management](#page-12-0) can determine the status of child processes it would

30 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Running** perform main functionality

the [process](#page-11-2) are defined by the [ara::exec::ExecutionState](#page-96-7) enumeration.

<span id="page-29-1"></span>**7.4.1 Execution State**

create process allocate resources

[process](#page-11-2).

*[\(RS\\_EM\\_00103\)](#page-21-3)*

nation.

[cess](#page-11-2) reporting its Execution State.

to delays in resolution of [Execution Dependencies](#page-12-2).

thus not attempt to terminate a process that no longer exists.

AUTOSAR AP R20-11

**Terminating** store data, free resources, exit

[Execution Management](#page-12-0) may send SIGTERM at any time, even before the [process](#page-11-2) has reported [kRunning](#page-96-4) state and thus the [process](#page-11-2) is still in the Initializing

During the Terminating state, the [process](#page-11-2) is expected to save persistent data and free all internally used resources. The [process](#page-11-2) indicates completion of the Termi-

[Execution Management](#page-12-0) does not require an explicit notification of actual [process](#page-11-2) termination by the process itself as this would introduce a race condition. Instead, [Execution Management](#page-12-0) as the parent [process](#page-11-2) can detect termination of the child [process](#page-11-2) and take the appropriate platform-specific actions such as processing execution dependencies that rely on the Terminated state and thus ensure that there is

<span id="page-30-1"></span>**[SWS\_EM\_01314]**{DRAFT} **Default value for [terminationBehavior](#page-131-0)** d[Execu](#page-12-0)[tion Management](#page-12-0) shall treat [Modelled Processes](#page-11-3) without [terminationBe](#page-131-0)[havior](#page-131-0) configuration not as [Self-terminating Processes](#page-11-9). Such [Modelled](#page-11-3) [Processes](#page-11-3) are expected to terminate only on [Execution Management](#page-12-0) request.c

<span id="page-30-0"></span>**[SWS\_EM\_01309]**{DRAFT} **[Unexpected Termination](#page-11-8) of a [process](#page-11-2)** dIn case of [Unexpected Termination](#page-11-8), [Execution Management](#page-12-0) shall perform the following

2. Set the current [Function Group State](#page-12-4) to [Undefined Function Group](#page-12-7)

3. Report the configured [executionError](#page-131-1) via the [ara::exec::State-](#page-118-2)

Please note that [\[SWS\\_EM\\_01309\]](#page-30-0) also applies for [Unexpected Self-termina-](#page-11-7)

Correct *Execution State* reporting performed by [processes](#page-11-2) is a part of consistent

<span id="page-30-2"></span>**[SWS\_EM\_02243]**{DRAFT} **Handling Execution State Running** d[Execution](#page-12-0) [Management](#page-12-0) shall return [kInvalidTransition](#page-120-5) when a [process](#page-11-2) reports Execution State [kRunning](#page-96-4) and the [process](#page-11-2) is not in [Process State](#page-13-13) Initializing.c

To prevent denial-of-service attacks on [Execution Management](#page-12-0) an implementation could rate-limit acceptance of Execution State reports or could request that the Operating System to terminate the underlying process however such reactions are not

31 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

On receipt of SIGTERM, a [process](#page-11-2) simply commences the actual termination.

nating state by termination with exit status 0 (EXIT\_SUCCESS).

no overlap between these [processes](#page-11-2) when both are running.

[Client::GetExecutionError](#page-118-2) interface.

behavior of [Execution Management](#page-12-0).

[Process State](#page-13-13).

*[\(RS\\_EM\\_00103\)](#page-21-3)*

[State](#page-12-7).

c*[\(RS\\_EM\\_00103\)](#page-21-3)*

*[\(RS\\_EM\\_00103\)](#page-21-3)*

standardized.

1. Log event if needed

actions:

[tion](#page-11-7).

[Execution Management](#page-12-0) differentiates between two types of [processes](#page-11-2): [Report](#page-11-4)[ing Processes](#page-11-4) and [Non-reporting Processes](#page-11-5). [Reporting Processes](#page-11-4) are considered to be the normal form of [processes](#page-11-2) and [Non-reporting Processes](#page-11-5)

[Non-reporting Processes](#page-11-5) can be used to support running [Executables](#page-11-1) which have not been designed with the AUTOSAR Adaptive Platform in mind. For example, if an [Executable](#page-11-1) is available as binary only, if it is not feasible to patch its source code

<span id="page-31-2"></span>**[SWS\_EM\_01402] Implicit Running Process State** dFor [Non-reporting Pro](#page-11-5)[cess](#page-11-5) the transition from Starting to Running [Process State](#page-13-13) shall implicitly apply after [Execution Management](#page-12-0) has allocated the required resources and created the

In safety related systems the system designer has to use [Non-reporting Process](#page-11-5) functionality with care. Such [processes](#page-11-2) will probably not provide safety critical functionality and will not be monitored by [Platform Health Management](#page-13-9) but still they might influence other safety related [processes](#page-11-2) and therefore can introduce a safety risk. To isolate [Non-reporting Processes](#page-11-5) from safety critical parts [Resource-](#page-131-2)

An attempt to report *Execution State* by a [Non-reporting Process](#page-11-5) is considered

[Process States](#page-13-13) characterize the lifecycle of a [process](#page-11-2) from the point of view of [Execution Management](#page-12-0). In other words, they represent [Execution Management](#page-12-0) internal tracking of the *Execution States* (see Section [7.4.1\)](#page-29-1). Note that each [process](#page-11-2) is independent and therefore has its own [Process State](#page-13-13). [Process State](#page-13-13) is used by [Execution Management](#page-12-0) to resolve Execution Dependencies, manage timeouts,

**Figure 7.4: process Lifecycle**

<span id="page-31-1"></span>**[SWS\_EM\_01401] process Self Reporting** dThe [AUTOSAR Adaptive Platform](#page-13-3) implementation shall only allow a [process](#page-11-2) to report its own ExecutionState.c*[\(RS\\_-](#page-21-3)*

32 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Schedule **Running** Terminate **Terminating**

or if the [Executable](#page-11-1) is only used during development time.

an error by [Execution Management](#page-12-0), see [\[SWS\\_EM\\_01403\]](#page-101-5).

**Starting** process created, resources allocated

are considered to be an exception.

run-time process.c*[\(RS\\_EM\\_00103\)](#page-21-3)*

[Group](#page-131-2) can be used (see Section [7.7\)](#page-81-0).

<span id="page-31-0"></span>**7.4.2 Process States**

**Idle** Execute

*[EM\\_00103\)](#page-21-3)*

etc.

AUTOSAR AP R20-11

**Terminated** process resources freed

<span id="page-32-4"></span>**[SWS\_EM\_01002] Idle Process State** dThe Idle [Process State](#page-13-13) shall be the [Pro](#page-13-13)[cess State](#page-13-13) prior to creation of the [process](#page-11-2) and to resource allocation.c*[\(RS\\_EM\\_-](#page-21-3)*

<span id="page-32-5"></span>**[SWS\_EM\_01003] Starting Process State** dThe Starting [Process State](#page-13-13) shall apply when the [process](#page-11-2) has been created and resources have been allocated.c*[\(RS\\_-](#page-21-3)*

<span id="page-32-6"></span>**[SWS\_EM\_01004] Running Process State of Reporting Processes** dThe Running [Process State](#page-13-13) shall apply to a [Reporting Process](#page-11-4) after it has reported [kRun-](#page-96-4)

<span id="page-32-2"></span>**[SWS\_EM\_01404] Terminating Process State after Termination Request** dThe Terminating [Process State](#page-13-13) shall apply when [Execution Management](#page-12-0) sent

<span id="page-32-3"></span>**[SWS\_EM\_01405]**{OBSOLETE} **Terminating Process State after Terminating Report** dThe Terminating [Process State](#page-13-13) shall apply when the [Reporting Pro](#page-11-4)[cess](#page-11-4) has decided to self-terminate and informed [Execution Management](#page-12-0) by re-

<span id="page-32-7"></span>**[SWS\_EM\_01006] Terminated Process State** dThe Terminated [Process State](#page-13-13) shall apply after the [process](#page-11-2) has terminated and the [process](#page-11-2) resources have been

For [\[SWS\\_EM\\_01006\]](#page-32-7), [Execution Management](#page-12-0) observes the exit status of all [pro](#page-11-2)[cesses](#page-11-2). The mechanism is implementation dependent but could, for example, use the

From the resource allocation point of view, the Terminated [Process State](#page-13-13) is similar to the Idle [Process State](#page-13-13) – there is no [process](#page-11-2) running and no resources are allocated. However from the execution point of view, the Terminated [Process](#page-13-13) [State](#page-13-13) is different from Idle as it tells [Execution Management](#page-12-0) that the [process](#page-11-2) has already been executed, terminated and can be now restarted (if needed) as specified in [\[SWS\\_EM\\_01066\]](#page-55-0). The distinction between [Process State](#page-13-13) Idle and Terminated is relevant for resolving [Execution Dependencies](#page-12-2) to [Self-terminat-](#page-11-9)

[Execution Management](#page-12-0) can derive an ordering for the startup and termination of [processes](#page-11-2) within [State Management](#page-12-5) framework based on the declared [Execu](#page-12-2)[tion Dependencies](#page-12-2). This ensures that [Applications](#page-13-1) are started before dependent [Applications](#page-13-1) use the services that they provide and, likewise, that [Applica-](#page-13-1)

33 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tions](#page-13-1) are shutdown only when their provided services are no longer required.

porting kTerminating Execution State.c*[\(RS\\_EM\\_00103,](#page-21-3) [RS\\_EM\\_00011\)](#page-19-14)*

[ning](#page-96-4) Execution State to [Execution Management](#page-12-0).c*[\(RS\\_EM\\_00103\)](#page-21-3)*

SIGTERM signal to the [process](#page-11-2).c*[\(RS\\_EM\\_00103,](#page-21-3) [RS\\_EM\\_00011\)](#page-19-14)*

*[00103\)](#page-21-3)*

*[EM\\_00103\)](#page-21-3)*

freed.c*[\(RS\\_EM\\_00103\)](#page-21-3)*

POSIX waitpid() API.

[ing Processes](#page-11-9) (see Section [7.4.3.1\)](#page-32-1).

<span id="page-32-0"></span>**7.4.3 Startup and Termination**

<span id="page-32-1"></span>**7.4.3.1 Execution Dependency**

The [Execution Dependencies](#page-12-2), see [TPS\_MANI\_01041] and [constr\_1606], are configured in the [Execution Manifests](#page-12-8), which is created at integration time based on information provided by the [Application](#page-13-1) developer. An [Execution Depen](#page-12-2)[dency](#page-12-2) defines the provider of functionality required by a [process](#page-11-2) necessary for that [process](#page-11-2) to provide its own functionality. [Execution Management](#page-12-0) ensures the dependent [processes](#page-11-2) are in the state defined by the [Execution Dependency](#page-12-2) before

User-level [Applications](#page-13-1) are expected to use the service discovery mechanisms of [Communication Management](#page-12-1) as the primary mechanism for execution sequencing as this is supported both within a [Machine](#page-13-6) and across [Machine](#page-13-6) boundaries. Thus user-level applications should not rely on [Execution Dependencies](#page-12-2) unless strictly necessary. Which [processes](#page-11-2) are running depends on the current [Function Group](#page-12-4) [States](#page-12-4), including the [Machine State](#page-12-9), see Section [7.5.](#page-43-0) The integrator should ensure that all service dependencies are mapped to State Management configuration,

In real life, specifying a simple dependency to a [process](#page-11-2) might not be sufficient to ensure that the depending service is actually provided. Since some [processes](#page-11-2) shall reach a certain *Execution State* (see Section [7.4.1\)](#page-29-1) to be able to offer their services to other [processes](#page-11-2), the dependency information shall also refer to [Process State](#page-13-13) of the [process](#page-11-2) specified as dependency. With that in mind, the dependency information may be represented as a pair like: <process>.<processState>. For more details

**Dependency on Running Process State** In case [process](#page-11-2) B has a simple depen-

**Dependency on Terminated Process State** In case [process](#page-11-2) D depends on

in the dependency section of [process](#page-11-2) B's [Execution Manifest](#page-12-8).

dency on [process](#page-11-2) A, the Running [Process State](#page-13-13) of [process](#page-11-2) A is specified

When [process](#page-11-2) B has a Running [Execution Dependency](#page-12-2) to [process](#page-11-2) A, then [process](#page-11-2) B will only be started once the [process](#page-11-2) A reports Running state

[Self-terminating Process](#page-11-9) C, the Terminated [Process State](#page-13-13) of [pro](#page-11-2)[cess](#page-11-2) C is specified in the dependency section of [process](#page-11-2) D's [Execution](#page-12-8)

If [process](#page-11-2) D has Terminated [Execution Dependency](#page-12-2) on [process](#page-11-2) C, then [process](#page-11-2) D will only be started once [process](#page-11-2) C reaches the Terminated state.

If a Terminated [Execution Dependency](#page-12-2) is specified on a non selfterminating [process](#page-11-2) then it will, by definition, time-out as the mentioned [pro-](#page-11-2)

34 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cess](#page-11-2) will not terminate until the next [Function Group](#page-12-3) transition.

the [process](#page-11-2) defining the dependency is started.

i.e. that all dependent [processes](#page-11-2) are running when needed.

regarding the [Process States](#page-13-13) refer to Section [7.4.2.](#page-31-0)

to the EM.

[Manifest](#page-12-8).

The following dependency use-cases have been identified:

**Note:** No use-case has been identified for an [Execution Dependency](#page-12-2) on other [Process States](#page-13-13), i.e. Idle or Terminating, and therefore these are not supported

Consider a [process](#page-11-2), DataLogger, which has an [Execution Dependency](#page-12-2) on another [process](#page-11-2), Storage. For startup this means DataLogger has a [Execution De](#page-12-2)[pendency](#page-12-2) on Storage so the latter is required to be started by [Execution Manage-](#page-12-0)

[processes](#page-11-2) are only started by [Execution Management](#page-12-0) if they reference a requested [Machine State](#page-12-9) or [Function Group State](#page-12-4), but not because of configured [Execution Dependencies](#page-12-2). [Execution Dependencies](#page-12-2) are only used to control a startup or terminate sequence at state transitions. Note that the scope of [Ex](#page-12-2)[ecution Dependency](#page-12-2) resolution is limited to one [Function Group State](#page-12-4) only

<span id="page-34-0"></span>**[SWS\_EM\_01050] Start Dependent processes** dDuring startup of a [process](#page-11-2), [Ex](#page-12-0)[ecution Management](#page-12-0) shall respect [Execution Dependencies](#page-12-2) by ensuring that any [processes](#page-11-2) upon which the [process](#page-11-2) to be started depends have reached the

The same [Execution Dependencies](#page-12-2) used to define the startup order are also used to define the termination order. However the situation is reversed as [Execution Man](#page-12-0)[agement](#page-12-0) is required to ensure that dependent [processes](#page-11-2) are terminated **after** the [process](#page-11-2) to ensure that the services required remain available until no longer required.

<span id="page-34-1"></span>**[SWS\_EM\_01051] Termination of processes** dDuring termination of a [process](#page-11-2), [Ex](#page-12-0)[ecution Management](#page-12-0) shall respect [Execution Dependencies](#page-12-2) by ensuring that any [processes](#page-11-2) upon which the [process](#page-11-2) to be terminated depends are not termi-

Consider the same [process](#page-11-2), DataLogger, as above which has an [Execution De](#page-12-2)[pendency](#page-12-2) on another [process](#page-11-2), Storage. For termination the [Execution Depen](#page-12-2)[dency](#page-12-2) indicates [Execution Management](#page-12-0) is required to only termination Storage

Note that [\[SWS\\_EM\\_01051\]](#page-34-1) merely requires [Execution Management](#page-12-0) to not terminate the dependent [processes](#page-11-2) before terminating a [process](#page-11-2). It is not an error if the

If no [Execution Dependencies](#page-12-2) are specified between two [processes](#page-11-2) then no

35 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

order is imposed and they can be started or terminated in an arbitrary order.

requested [Process State](#page-13-13) before starting the [process](#page-11-2).c*[\(RS\\_EM\\_00100\)](#page-20-0)*

nated before termination of the [process](#page-11-2).c*[\(RS\\_EM\\_00100\)](#page-20-0)*

after DataLogger so the latter can flush its data during termination.

[process](#page-11-2) has self-terminated so is not available to be terminated.

for [Execution Dependency](#page-12-2) configuration. See also [constr\_1744] in [\[4\]](#page-14-5).

[ment](#page-12-0) before DataLogger so that DataLogger can store its data.

(see [constr\_1689] and [\[SWS\\_EM\\_02245\]](#page-57-0)).

**Example 7.1**

**Example 7.2**

**Example 7.3**

Consider three [processes](#page-11-2):

be in [Process State](#page-13-13) Running;

tween Conf igReader and Storage.

in the [Execution Manifest](#page-12-8).

tion error and shall also cause run time error.

**Example 7.4**

reached [Process State](#page-13-13) Terminated;

• Storage, a service [process](#page-11-2) without any dependencies;

• StorageConsistencyChecker, a self-terminating [process](#page-11-2), it requires Storage to

• Conf igReader, a service [process](#page-11-2), it requires StorageConsistencyChecker has

For startup this means [Execution Management](#page-12-0) should start Storage and wait till it reports [kRunning](#page-96-4), then [Execution Management](#page-12-0) should start StorageConsistencyChecker and wait till it terminates and only then start Conf igReader. For termination the [Execution Dependency](#page-12-2) indicates that [Exe](#page-12-0)[cution Management](#page-12-0) can terminate Storage and Conf igReader simultaneously because StorageConsistencyChecker is already terminated and Conf igReader does not have a direct dependency on Storage. If Conf igReader has to be terminated before Storage, then this can be achieved by adding a direct [Execution Dependency](#page-12-2) be-

The required dependency information is provided by the [Application](#page-13-1) developer. It is adapted to the specific [Machine](#page-13-6) environment at integration time and made available

[Execution Management](#page-12-0) parses the information and uses it to build the startup sequence to ensure that the required antecedent [processes](#page-11-2) have reached a certain

<span id="page-35-0"></span>**[SWS\_EM\_01001] Execution Dependency error** dIf [Execution Management](#page-12-0) needs to start [process](#page-11-2) A that depends on another [process](#page-11-2) B and [process](#page-11-2) B is not part of the same [Function Group State](#page-12-4) as [process](#page-11-2) A, then Execution Management shall consider this as an Error and fail to start [process](#page-11-2) A.c*[\(RS\\_EM\\_00100\)](#page-20-0)*

Let assume that [process](#page-11-2) "A" depends on the Running [Process State](#page-13-13) of a [pro](#page-11-2)[cess](#page-11-2) "B". At a [Machine State](#page-12-9) transition, [process](#page-11-2) "A" shall be started, because it references the new [Machine State](#page-12-9). However, [process](#page-11-2) "B" does not reference that [Machine State](#page-12-9), so it is not started. Due to the [Execution Dependency](#page-12-2) between the two [processes](#page-11-2), [process](#page-11-2) "A" would never start running in the new [Machine](#page-12-9) [State](#page-12-9) because it waits forever for [process](#page-11-2) "B". This is considered to be a configura-

Please note that requirement [\[SWS\\_EM\\_01001\]](#page-35-0) effectively forbids any [Execution](#page-12-2) [Dependencies](#page-12-2) that spans outside of a single [Function Group State](#page-12-4) (or a [Ma](#page-12-9)[chine State](#page-12-9)) definition, see also [constr\_1689]. This is done on purpose, as [t](#page-12-3)his kind of dependencies will introduce hidden dependencies between [Function](#page-12-3)

36 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Process State](#page-13-13) before starting a dependent [process](#page-11-2) [\[SWS\\_EM\\_01050\]](#page-34-0).

[Groups](#page-12-3) and they will not be visible to [State Management](#page-12-5). If dependencies between [Function Groups](#page-12-3) needs to be expressed (e.g. mapping software could have dependency on GPS software), then this should be done inside [State Management](#page-12-5).

Unlike a [Reporting Process](#page-11-4), a [Non-reporting Process](#page-11-5) is in [Process State](#page-13-13) Running directly after start. Regardless of whether the process has completed its initialization phase and is ready to offer its services or not. This means that Running [Execution Dependencies](#page-12-2) are immediately satisfied and this do not achieve the original semantics when specified for a [Non-reporting Processes](#page-11-5) without further

This limitation can be overcome by introducing a [Companion Process](#page-11-6), which acts as a representative of the [Non-reporting Process](#page-11-5). The [Companion Process](#page-11-6) waits for availability of the service provided by the [Non-reporting Process](#page-11-5) and reports [kRunning](#page-96-4) to [Execution Management](#page-12-0). The [processes](#page-11-2) which in fact need the services of the [Non-reporting Process](#page-11-5) can be configured to be dependent on the [Companion Process](#page-11-6). Please note that the Terminated [Execution Depen](#page-12-2)[dency](#page-12-2) is not affected as [Execution Management](#page-12-0) is informed by the [Operating](#page-13-2) [System](#page-13-2) when [Non-reporting Processes](#page-11-5) are Terminated. Please see Figure

37 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

For more information see [\[11\]](#page-14-12).

action.

[7.5](#page-37-0) for more details.

C D

FG1:Running

A B

dependency

FG1:Off Function Group 1

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

[State](#page-13-13) as per [\[SWS\\_EM\\_01402\]](#page-31-2).

[kRunning](#page-96-4) state.

[process](#page-11-2) **C**.

Process State

<span id="page-37-0"></span>**Figure 7.5: Execution dependencies on Non-reporting Process**

• [Non-reporting Process](#page-11-5) (and [Self-terminating Process](#page-11-9)) **A** references FG1:Running. This process is started first (as it doesn't have any [Execu](#page-12-2)[tion Dependencies](#page-12-2) configured) and automatically enters **Running** [Process](#page-13-13)

• [Companion Process](#page-11-6) **B** is started after [Non-reporting Process](#page-11-5) **A** (please note that **A** and **B** are also standard AUTOSAR [processes](#page-11-2)) enter **Running** state. [process](#page-11-2) **B** can use project specific method to assess if [process](#page-11-2) **A** is fully functional and signal this to [Execution Management](#page-12-0) by reporting (or not)

• [process](#page-11-2) **C** is started when (and only when) [process](#page-11-2) **B** enters **Running** [Pro](#page-13-13)[cess State](#page-13-13) (i.e. reports [kRunning](#page-96-4)). Please note this [Execution Depen](#page-12-2)[dency](#page-12-2) will work independently from reporting / non-reporting configuration of

38 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

state transition Process

Idle Running Terminated

State

B

C

D

A

AUTOSAR AP R20-11

reference

t

• [process](#page-11-2) **D** has **Terminated** [Execution Dependency](#page-12-2) configured on [Self-terminating Process](#page-11-9) (and [Non-reporting Process](#page-11-5)) **A**. As men-

Please note this approach can also be used to communicate a Health State to [Plat-](#page-13-9)

[Execution Management](#page-12-0) provides argument passing for a [process](#page-11-2) containing one or more [StateDependentStartupConfig](#page-131-3) in the role [Process](#page-129-0).[stateDepen](#page-130-0)[dentStartupConfig](#page-130-0). This permits different [processes](#page-11-2) to be started with different

<span id="page-38-1"></span>**[SWS\_EM\_01012] Process Argument Passing** dAt the initiation of startup of a [pro](#page-11-2)[cess](#page-11-2), the aggregated [ProcessArgument](#page-130-1) of the [StartupConfig](#page-131-4) referenced by the [StateDependentStartupConfig](#page-131-3) shall be passed to the [process](#page-11-2) by [Execution](#page-12-0) [Management](#page-12-0) based on [\[SWS\\_EM\\_01072\]](#page-38-2) and [\[SWS\\_EM\\_01078\]](#page-39-6).c*[\(RS\\_EM\\_00010\)](#page-19-15)*

Note that [\[SWS\\_EM\\_01012\]](#page-38-1) deliberately does not specify the OS mechanism used to start a [process](#page-11-2), e.g. the exec-family based POSIX interface, as this is ultimately an

The first argument passed by [Execution Management](#page-12-0) is the name of the [Exe-](#page-11-1)

<span id="page-38-2"></span>**[SWS\_EM\_01072] process Argument Zero** dArgument 0 shall be set to name of the

[Execution Management](#page-12-0) supports passing arguments to a [process](#page-11-2) in the same way that a shell passes command line arguments to a POSIX process. [Execu](#page-12-0)[tion Management](#page-12-0) assigns each [ProcessArgument](#page-130-1).argument to an element in the argv[] array, starting at element index 1, and passes this to the [process](#page-11-2) main() function. [ProcessArgument](#page-130-1) ordering is used to preserve the semantics of an (option, argument) pair such as "-b value", where the "-b" argument must precede the "value" argument. This method supports the short form and long form argument

<span id="page-38-3"></span>**[SWS\_EM\_01073]**{OBSOLETE} **Simple Arguments** dFor each aggregated StartupOption at position n with StartupOption.optionKind = commandLineSimpleForm the nth argument shall be StartupOption.optionArgument.c*[\(RS\\_-](#page-19-15)*

{OBSOLETE} [Execution Management](#page-12-0) supports short form arguments which are typically single characters. All short form arguments begin with a single dash (-) which

39 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

passing conventions typically used in POSIX environments.

is not included in the StartupOption.optionName.

tioned earlier this works out of the box (no special action needed here).

[form Health Management](#page-13-9).

implementation specific property.

[Executable](#page-11-1).c*[\(RS\\_EM\\_00010\)](#page-19-15)*

<span id="page-38-0"></span>**7.4.3.2 Arguments**

arguments.

[cutable](#page-11-1).

*[EM\\_00010\)](#page-19-15)*

<span id="page-39-2"></span>**[SWS\_EM\_01074]**{OBSOLETE} **Short form arguments with option value** dFor each aggregated StartupOption at position n with StartupOption.optionKind = commandLineShortForm and with multiplicity of StartupOption.optionArgument = 1 the nth argument shall be '-' + StartupOption.optionName + ' ' + StartupOption.optionArgumentc*[\(RS\\_EM\\_00010\)](#page-19-15)*

{OBSOLETE} Note that requirement [\[SWS\\_EM\\_01074\]](#page-39-2) includes the specification of

<span id="page-39-3"></span>**[SWS\_EM\_01075]**{OBSOLETE} **Short form Arguments without option value** dFor each aggregated StartupOption at position n with StartupOption.optionKind = commandLineShortForm and with multiplicity of StartupOption.optionArgument = 0 the nth argument shall be '-' + StartupOp-

{OBSOLETE} [Execution Management](#page-12-0) supports long form arguments which are typically more meaningful to the user than short-form arguments. To distinguish long form arguments from short form the former begin with a double dash (--) which is not in-

<span id="page-39-4"></span>**[SWS\_EM\_01076]**{OBSOLETE} **Long form Arguments with option value** dFor each aggregated StartupOption at position n with StartupOption.optionKind = commandLineLongForm and with multiplicity of StartupOption.optionArgument = 1 the nth argument shall be '--' + StartupOption.optionName + '=' + StartupOption.optionArgumentc*[\(RS\\_EM\\_00010\)](#page-19-15)*

<span id="page-39-5"></span>**[SWS\_EM\_01077]**{OBSOLETE} **Long form Arguments without option value** dFor each aggregated StartupOption at position n with StartupOption.optionKind = commandLineLongForm and with multiplicity of StartupOption.optionArgument = 0 the nth argument shall be '--' + StartupOp-

<span id="page-39-6"></span>**[SWS\_EM\_01078]**{DRAFT} **Process Argument strings** d[ProcessArgument](#page-130-1).[ar](#page-130-2)[gument](#page-130-2) shall be passed to the [process](#page-11-2) in order with the first [ProcessArgument](#page-130-1)[.](#page-130-2)

[Execution Management](#page-12-0) initializes environment variables for [processes](#page-11-2). [process](#page-11-2) specific environment variables are configured in its [Execution Manifest](#page-12-8). [Machine](#page-13-6) specific environment variables are configured in the [Machine Manifest](#page-12-6). During run-

<span id="page-39-1"></span>**[SWS\_EM\_02246] process specific Environment Variables** d[Execution Man](#page-12-0)[agement](#page-12-0) shall prepare environment variables based on the configuration from [Process](#page-129-0).[stateDependentStartupConfig](#page-130-0).[startupConfig](#page-132-2).[environment-](#page-131-5)[Variable](#page-131-5) and pass them during a [process](#page-11-2) start.c*[\(RS\\_EM\\_00010,](#page-19-15) [RS\\_AP\\_00130\)](#page-18-11)*

40 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

time environment variables are accessible via POSIX getenv() command.

[argument](#page-130-2) starting at Process Argument 1.c*[\(RS\\_EM\\_00010\)](#page-19-15)*

mandatory whitespace; this is indicated by ' ' in the requirement text.

tion.optionNamec*[\(RS\\_EM\\_00010\)](#page-19-15)*

tion.optionNamec*[\(RS\\_EM\\_00010\)](#page-19-15)*

<span id="page-39-0"></span>**7.4.3.3 Environment Variables**

cluded in the StartupOption.optionName.

<span id="page-40-1"></span>**[SWS\_EM\_02247] Machine specific Environment Variables** d[Execution Man](#page-12-0)[agement](#page-12-0) shall prepare environment variables based on the configuration from [Ma](#page-128-2)[chine](#page-128-2).[environmentVariable](#page-128-3) and pass them during a [process](#page-11-2) start.c*[\(RS\\_EM\\_-](#page-19-15)*

Please note that AUTOSAR meta model (see [\[4\]](#page-14-5)) uses [TagWithOptionalValue](#page-132-3) for environment variables definition ([TPS\_MANI\_01208] and [TPS\_MANI\_01209]). As explained there, the value ([TagWithOptionalValue](#page-132-3).[value](#page-132-4)) can be omitted as a

<span id="page-40-3"></span>**[SWS\_EM\_02249] Missing value from Environment Variable definition** dWhenever [Execution Management](#page-12-0) finds environment variable definition, that has [TagWith-](#page-132-3)[OptionalValue](#page-132-3).[value](#page-132-4) missing, it should use empty string as a value for this envi-

<span id="page-40-2"></span>**[SWS\_EM\_02248] Environment Variables precedence** dWhenever the same environment variable is configured within both the [Execution Manifest](#page-12-8) and the [Ma](#page-12-6)[chine Manifest](#page-12-6) then [Execution Management](#page-12-0) shall use the environment variable

[Execution Management](#page-12-0) is the [AUTOSAR Adaptive Platform](#page-13-3)'s first process. When ready, [Execution Management](#page-12-0) initiates the [Machine State](#page-12-9) transition from the Off state (the default state before EM is started) to the Startup state ([\[SWS\\_EM\\_01023\]](#page-45-1), [\[SWS\\_EM\\_02250\]](#page-45-3)). During the transition, [Execution Manage](#page-12-0)[ment](#page-12-0) requests startup of processes that exist in the Startup [Machine State](#page-12-9).

After the necessary state transition conditions have been met (see Section [7.5.5](#page-51-0) and [7.5.2.1\)](#page-45-0), [Execution Management](#page-12-0) reports [Machine State](#page-12-9) Startup transition confirmation to [State Management](#page-12-5) ([\[SWS\\_EM\\_02241\]](#page-45-2)). At that point, [Execution](#page-12-0) [Management](#page-12-0) hands over responsibility for [Function Group](#page-12-3) state management (i.e.

On a [Machine](#page-13-6), which can be any group of resources, i.e. a physical environment, a virtualized environment over a hypervisor, or an OS-level virtualization (container), [Ex](#page-12-0)[ecution Management](#page-12-0) is not necessarily the first process launched; Other processes needed by the system may exist, such as an [Operating System](#page-13-2) init process, or an [Operating System](#page-13-2) Micro-kernel user level processes like drivers, filesystem, etc. All of these processes might be started and managed outside of the context of the

Please note that an [Application](#page-13-1) consists of one or more [Executables](#page-11-1). Therefore to launch an [Application](#page-13-1), [Execution Management](#page-12-0) starts [processes](#page-11-2) as

41 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

value from the [Execution Manifest](#page-12-8).c*[\(RS\\_EM\\_00010,](#page-19-15) [RS\\_AP\\_00130\)](#page-18-11)*

way of specifying environment variable with empty value.

initiation of state change requests) to [State Management](#page-12-5).

ronment variable.c*[\(RS\\_EM\\_00010,](#page-19-15) [RS\\_AP\\_00130\)](#page-18-11)*

<span id="page-40-0"></span>**7.4.4 Machine Startup Sequence**

[AUTOSAR Adaptive Platform](#page-13-3).

instances of each [Executable](#page-11-1).

*[00010,](#page-19-15) [RS\\_AP\\_00130\)](#page-18-11)*

State Change

<span id="page-41-0"></span>**[SWS\_EM\_01000] Startup order** dThe startup order of the platform-level [processes](#page-11-2) shall be determined by [Execution Management](#page-12-0) based on [Machine Manifest](#page-12-6)

<span id="page-41-1"></span>**Figure 7.6: Startup sequence**

42 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and [Execution Manifest](#page-12-8) information.c*[\(RS\\_EM\\_00100\)](#page-20-0)*

Figure [7.6](#page-41-1) shows the overall startup sequence.

Please see Section [7.2.5.](#page-26-0)

**Figure 7.7: AUTOSAR Adaptive Platform Boundary**

43 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[State Management](#page-12-5) functional cluster defines the operational state of an [AUTOSAR](#page-13-3) [Adaptive Platform](#page-13-3), while [Execution Management](#page-12-0) performs the transitions be-

The [Execution Manifest](#page-12-8) allows to define in which states the [Modelled Pro](#page-11-3)[cesses](#page-11-3) have to run (see [\[4\]](#page-14-5)). As mentioned before, a [Modelled Process](#page-11-3) is an instance of an [Executable](#page-11-1), which is part of an [Application](#page-13-1). [State Manage](#page-12-5)[ment](#page-12-5) mechanisms grant full control over the set of [Applications](#page-13-1) to be executed and ensures that [processes](#page-11-2) are only executed (and hence resources allocated) when

**Execution State** – An Execution States characterizes the internal lifecycle of each

**Process State** – [Process States](#page-13-13) are managed by an [Execution Management](#page-12-0)

An example for the interaction between these states will be shown in section Section

[Execution Management](#page-12-0) requires that at least one [Function Group](#page-12-3) will be configured for each [Machine](#page-13-6). This [Function Group](#page-12-3) shall have the name "MachineFG".

The [Function Group](#page-12-3) "MachineFG" has several mandatory states (see [\[SWS\\_EM\\_02250\]](#page-45-3)) that are also expected to be configured for each machine. Additional [Machine States](#page-12-9) can be defined on a machine specific basis and are

[Function Group States](#page-12-4) (including [Machine States](#page-12-9) of "MachineFG"), define the current set of running [processes](#page-11-2). Each [Application](#page-13-1) can declare in its [Ex](#page-12-8)[ecution Manifests](#page-12-8) in which [Function Group States](#page-12-4) its [processes](#page-11-2) shall be running. A [ModeDeclaration](#page-129-1) for each required [Machine State](#page-12-9) has to be defined

[Machine States](#page-12-9) (as well as other [Function Group States](#page-12-4)) are requested by [State Management](#page-12-5). The set of active states is significantly influenced by vehiclewide events and modes. For details on state change management see Section [7.5.5.](#page-51-0)

44 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Four different states are relevant for [Execution Management](#page-12-0):

internal state machine. For details see Section [7.4.2.](#page-31-0)

in the [Machine Manifest](#page-12-6) [constr\_1687] [TPS\_MANI\_03194].

started [process](#page-11-2), see Section [7.4.1](#page-29-1)

**Machine State** – see Section [7.5.2](#page-43-2)

**Function Group State** – see Section [7.5.3](#page-47-0)

<span id="page-43-0"></span>**7.5 State Management**

<span id="page-43-1"></span>**7.5.1 Overview**

actually needed.

[7.5.4.](#page-50-0)

<span id="page-43-2"></span>**7.5.2 Machine State**

therefore not standardized.

tween different states.

<span id="page-44-0"></span>**[SWS\_EM\_01032]**{DRAFT} **Machine States configuration** d[Execution Manage](#page-12-0)[ment](#page-12-0) shall obtain configuration of the [Function Group](#page-12-3) "MachineFG" from [Ma](#page-12-6)[chine Manifest](#page-12-6) and set-up [Machine States](#page-12-9) management.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

The start-up sequence from initial state Startup to the point where [State Manage](#page-12-5)[ment](#page-12-5), SM, requests the initial running machine state StateXYZ is illustrated in Figure

<span id="page-44-1"></span>**Figure 7.8: Start-up Sequence – from Startup to initial running state StateXYZ**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.9.](#page-45-4) Here, on receipt of the state change request, [Execution Management](#page-12-0) terminates running [processes](#page-11-2) and then starts [processes](#page-11-2) active in the new state before

45 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

confirming the state change to [State Management](#page-12-5).

[7.8.](#page-44-1)

<span id="page-45-4"></span>**Figure 7.9: State Change Sequence – Transition to machine state StateXYZ**

<span id="page-45-3"></span>**[SWS\_EM\_02250]**{DRAFT} **Machine State Startup** d[Execution Management](#page-12-0) shall cease [AUTOSAR Adaptive Platform](#page-13-3) startup if the Startup state is not con-

There are multiple possible strategies after cessation; halting (e.g. in an endless loop), aborting (e.g. resetting ECU through watchdog), etc. The choice is implementation-

<span id="page-45-1"></span>**[SWS\_EM\_01023]**{DRAFT} **Self initiation of Machine State Startup transition** [d](#page-12-0) [Execution Management](#page-12-0) shall self initiate the state transition to the Startup [Ma](#page-12-9)[chine State](#page-12-9), as soon as possible after the startup of [Execution Management](#page-12-0).c

Please note that for [Machine State](#page-12-9) transitions, the requirements of section Section

<span id="page-45-2"></span>**[SWS\_EM\_02241]**{DRAFT} **Machine State Startup Completion** dUpon completion [o](#page-12-0)f initial (self initiated) [Machine State](#page-12-9) transition to the Startup state, [Execution](#page-12-0)

46 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

figured for [Function Group](#page-12-3) "MachineFG".c*[\(RS\\_EM\\_00101\)](#page-20-1)*

<span id="page-45-0"></span>**7.5.2.1 Startup**

*[\(RS\\_EM\\_00101\)](#page-20-1)*

[7.5.5](#page-51-0) apply.

specific.

[Management](#page-12-0) shall notify [State Management](#page-12-5) that the Startup state of [Machine](#page-12-9)

After the Startup state is reached (as described by [\[SWS\\_EM\\_02241\]](#page-45-2)) [Execution](#page-12-0) [Management](#page-12-0) does not initiate any further [Function Group State](#page-12-4) changes (this includes [Machine State](#page-12-9)). Instead such changes are requested by [State Man-](#page-12-5)

[Execution Management](#page-12-0) will be controlled by other software entities and should not execute any [Function Group State](#page-12-4) changes on its own (with one exception: [\[SWS\\_EM\\_01023\]](#page-45-1)). This creates some expectations towards system configuration. The specification expects that [State Management](#page-12-5) will be configured to run in every [Machine State](#page-12-9) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-13-6). If (for example) system integrator doesn't configure [State Management](#page-12-5) to be started in Startup [Machine State](#page-12-9), then [Ma](#page-13-6)[chine](#page-13-6) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine State](#page-12-9) that doesn't have [State Management](#page-12-5)

[Execution Management](#page-12-0) does not perform shutdown/restart of the [Operating](#page-13-2) [System](#page-13-2). Instead it is required that at least one [process](#page-11-2) provides a mechanism to shutdown the [Operating System](#page-13-2). This [process](#page-11-2) is expected to be configured to run inside the relevant [Machine State](#page-12-9). See [\[4\]](#page-14-5) [constr\_1618] and [constr\_1619].

[constr\_1687] mandates specification of both Shutdown / Restart [Machine State](#page-12-9). [Execution Management](#page-12-0) can check that the state is configured for a [Function](#page-12-3) [Group](#page-12-3) "MachineFG" and take implementation-specific action, e.g. log, if desired

A request to [Execution Management](#page-12-0) to change the current [Machine State](#page-12-9) to either Shutdown or Restart is handled the same as any other [Function Group](#page-12-3) state change request. From the point of view of [Execution Management](#page-12-0) all [Function](#page-12-3) [Group](#page-12-3)s are independent and therefore changes to them, can be applied without any

However, from the point of view of [State Management](#page-12-5), where knowledge of the dependencies between different Function Groups exist this may not be true. AUTOSAR assumes that [State Management](#page-12-5) will requests "MachineFG" Shutdown or Restart when it's valid to do so; see [\[11\]](#page-14-12) for advice on how to orchestrate shutdown of the

Please note it is system integrator's responsibility to carefully consider when system shutdown / restart should be requested because all [processes](#page-11-2) which are still running

47 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[State](#page-12-9) has been reached.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

configured.

side effects.

[Machine](#page-13-6).

<span id="page-46-0"></span>**7.5.2.2 Shutdown/Restart**

however Platform startup can still proceed.

[agement](#page-12-5) and then performed by [Execution Management](#page-12-0).

will not be terminated by [Execution Management](#page-12-0), which means that they will not be

As mentioned in Section [7.5.2.1,](#page-45-0) AUTOSAR assumes that [State Management](#page-12-5) will be configured to run in Shutdown and Restart. State transition is not a trivial system change and it can fail for a number of reasons - in which case [State Management](#page-12-5) should remain alive so you can report an error and wait for further instructions. Please note that very purpose of this state is to shutdown or restart the [Machine](#page-13-6) (this includes [State Management](#page-12-5)) in a clean manner. Unfortunately this means that at some point [State Management](#page-12-5) will no longer be available to report errors and subsequent errors

If there is a group of functionally coherent [Applications](#page-13-1) installed on the machine, it will be useful to have ability of controlling them together. For that very reason the concept of [Function Groups](#page-12-3) was introduced to [AUTOSAR Adaptive Platform](#page-13-3).

Each [Function Group](#page-12-3) has its own set of [processes](#page-11-2) and set of states called [Func](#page-12-4)[tion Group States](#page-12-4). Each [Function Group State](#page-12-4) defines which [processes](#page-11-2) shall be started when [State Management](#page-12-5) requests [Function Group State](#page-12-4) activation from [Execution Management](#page-12-0). Please note that minimal size of a [Function](#page-12-3)

The [Function Groups](#page-12-3) mechanism is very flexible and is intended as a tool used to start and stop [processes](#page-11-2) of [Applications](#page-13-1). System integrator can assign [pro](#page-11-2)[cesses](#page-11-2) to a [Function Group State](#page-12-4) and then request it by [State Management](#page-12-5).

In general, [Machine States](#page-12-9) (see Section [7.5.2\)](#page-43-2) are used to control machine lifecycle (startup/shutdown/restart) and [processes](#page-11-2) of platform level [Applications](#page-13-1), while other [Function Group States](#page-12-4) individually control [processes](#page-11-2) which belong to groups of functionally coherent user level [Applications](#page-13-1). Please note that this doesn't mean that all [processes](#page-11-2) of platform level [Applications](#page-13-1) has to be con-

Figure [7.10](#page-48-0) shows an example of state change sequence where several [pro](#page-11-2)[cesses](#page-11-2) reference [Machine States](#page-12-9) and [Function Group States](#page-12-4) of two additional [Function Groups](#page-12-3) **FG1** and **FG2**. For simplicity, only the three static [Process](#page-13-13)

48 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[States](#page-13-13) Idle, Running, and Terminated are shown for each process.

should be handled through implementation specific mechanisms.

[Group](#page-12-3) is one [process](#page-11-2) and maximum size is implementation limited.

For details on state change management see Section [7.5.5.](#page-51-0)

able to persist their data.

<span id="page-47-0"></span>**7.5.3 Function Group State**

trolled by [Machine States](#page-12-9).

FG2:Diag

Process State

state

FG2: Off

FG1:Off

F

different StartupOptions

<span id="page-48-0"></span>**Figure 7.10: State dependent process control**

[nating Process](#page-11-9), i.e. it terminates after executing once.

configured, as described in Section [7.4.3.1](#page-32-1)

• [process](#page-11-2) **A** references the [Machine State](#page-12-9) Startup. It is a [Self-termi-](#page-11-9)

• [process](#page-11-2) **B** references [Machine States](#page-12-9) Startup and Running. It depends on the termination of [process](#page-11-2) **A**, i.e. an [Execution Dependency](#page-12-2) has been

• [process](#page-11-2) **C** references [Machine State](#page-12-9) Running only. It terminates when [Machine State](#page-12-9) Diagnostics is requested by [State Management](#page-12-5).

• [processes](#page-11-2) **D** and **E** references [Function Group State](#page-12-4) FG1:Running only and there is no [Execution Dependency](#page-12-2) configured between them. [Execu](#page-12-0)[tion Management](#page-12-0) will start and terminate them in an arbitrary order (e.g. in

49 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

FG2:Fallback

reference

process transition

Machine State Startup Running Diagnostics Shutdown

FG2:Running

E

C

FG1:Running

D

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

parallel if possible).

State

State

A

B

C

D

E

F

AUTOSAR AP R20-11

FG2:Off

t

• [process](#page-11-2) **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

state transition and starts again, using a different startup configuration.

reference simultaneously active states should be considered.

[States](#page-12-9)) of the same [Function Group](#page-12-3).

[ifest](#page-12-8).c*[\(RS\\_EM\\_00009,](#page-19-13) [RS\\_EM\\_00101\)](#page-20-1)*

[fests](#page-12-8).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

[Group](#page-12-3).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

requested.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

System design and integration should ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all [processes](#page-11-2) which

<span id="page-49-2"></span>**[SWS\_EM\_01107]**{DRAFT} **Function Group configuration** d[Execution Manage](#page-12-0)[ment](#page-12-0) shall obtain configuration of the [Function Group](#page-12-3) from the [Machine Mani](#page-12-6)[fest](#page-12-6) to set-up the [Function Group](#page-12-3) specific state management.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

A proper system configuration requires that each [process](#page-11-2) references in its [Execu](#page-12-8)[tion Manifest](#page-12-8) one or more [Function Group States](#page-12-4) (which can be [Machine](#page-12-9)

<span id="page-49-1"></span>**[SWS\_EM\_01013]**{DRAFT} **Function Group State** d[Execution Management](#page-12-0) shall support the execution of a specific [Modelled Process](#page-11-3), depending on the current [Function Group State](#page-12-4) and on information provided in the [Execution Mani-](#page-12-8)

Each [Modelled Process](#page-11-3) is assigned to one or several startup configurations ([Star](#page-131-4)[tupConfig](#page-131-4)), which each can define the startup behavior in one or several [Function](#page-12-4) [Group States](#page-12-4) (including [Machine States](#page-12-9)). For details see [\[4\]](#page-14-5). By parsing this information from the [Execution Manifests](#page-12-8), [Execution Management](#page-12-0) can determine which [Modelled Processes](#page-11-3) need to be launched if a specific [Function](#page-12-4)

<span id="page-49-0"></span>**[SWS\_EM\_01033]**{DRAFT} **process start-up configuration** dTo enable a [Modelled](#page-11-3) [Process](#page-11-3) to be launched in multiple [Function Group States](#page-12-4), [Execution Man](#page-12-0)[agement](#page-12-0) shall be able to configure the [Modelled Process](#page-11-3) start-up on every [Func](#page-12-4)[tion Group State](#page-12-4) change based on information provided in the [Execution Man-](#page-12-8)

<span id="page-49-3"></span>**[SWS\_EM\_01109]**{DRAFT} **Misconfigured process - not assigned to a Function Group** dIn the event of a misconfigured system, [Execution Management](#page-12-0) shall not

<span id="page-49-5"></span>**[SWS\_EM\_02254]**{DRAFT} **Misconfigured process - assigned to more than one Function Group** dIn the event of a misconfigured system, [Execution Manage](#page-12-0)[ment](#page-12-0) shall not start a [process](#page-11-2) that references states from more than one [Function](#page-12-3)

Please note AUTOSAR doesn't support the possibility of assigning a single [process](#page-11-2)

<span id="page-49-4"></span>**[SWS\_EM\_01110]**{DRAFT} **Off States** dEach [Function Group](#page-12-3) (including the [Function Group](#page-12-3) "MachineFG") has an Off State which shall be used by [Exe](#page-12-0)[cution Management](#page-12-0) as default [Function Group State](#page-12-4), if no other state was

50 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

start a [process](#page-11-2) that doesn't reference at least one state.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

to more than one [Function Group](#page-12-3), see [\[4\]](#page-14-5) ([constr\_1688]).

[Group State](#page-12-4) is entered, and which startup parameters are valid.

Please note that [\[SWS\\_EM\\_01110\]](#page-49-4) and [\[SWS\\_EM\\_01023\]](#page-45-1) together define the very first [Function Group](#page-12-3) state transition after the power up. When [Execution Man](#page-12-0)[agement](#page-12-0) starts it performs [Machine State](#page-12-9) transition from the "Off" state (the de-

The "Off" state is mandatory [TPS\_MANI\_03195] and must not have [Modelled](#page-11-3)

[processes](#page-11-2) reference in their [Execution Manifest](#page-12-8) the states in which they want to be executed. A state can be any [Function Group State](#page-12-4), including a [Machine](#page-12-9) [State](#page-12-9). For details see [\[4\]](#page-14-5), especially "State-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.9](#page-45-4) applies to state changes of any [Function Group](#page-12-3) - just replace "MachineFG" by the name of the [Function](#page-12-3) [Group](#page-12-3). On receipt of the state change request, [Execution Management](#page-12-0) terminates no longer needed [processes](#page-11-2) and then starts [processes](#page-11-2) active in the new [Func](#page-12-4)[tion Group State](#page-12-4) before confirming the state change to [State Management](#page-12-5). For

Figure [7.11](#page-51-1) shows a simplified example for the interaction between different types of states, after [State Management](#page-12-5) functional cluster has requested different [Func](#page-12-4)[tion Group States](#page-12-4) . One can see the state transitions of the [Function Group](#page-12-3) and the process and Execution States of one [process](#page-11-2) which references one state of this [Function Group](#page-12-3), ignoring possible delays and dependencies if several [pro-](#page-11-2)

51 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

fault state) to the "Startup" state.

[Processes](#page-11-3) mapped [constr\_3424].

and "Function Groups" chapter.

details see Section [7.5.5.](#page-51-0)

<span id="page-50-0"></span>**7.5.4 State Interaction**

[cesses](#page-11-2) were involved.

**process**

Process State

allocate resources

<span id="page-51-0"></span>**7.5.5 State Transition**

Start()

FG1 State

**FG1:State1** initial state of Function Group "FG1" (example)

**Idle** (Execution Manifest references FG1:State2)

Execute

schedule

Execution State

**Initializing** application data initialization

ReportExecutionState (Running)

Schedule

create process Terminate

name of the [Function Group](#page-12-3) passed shall be: "MachineFG".

**Running** perform main functionality

<span id="page-51-1"></span>**Figure 7.11: Interaction between states**

[State Management](#page-12-5) can request to change one or several [Function Group](#page-12-4) [States](#page-12-4) (including the [Machine State](#page-12-9)), using API described in Section [8.2.7.](#page-114-1) StateClient::SetState allows [State Management](#page-12-5) to request several [Func](#page-12-4)[tion Group State](#page-12-4) changes in parallel. If [Machine State](#page-12-9) change is required, the

52 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Running**

**Arbitration of input data (e.g. state requests, events) to determine current target states**

vehicle management, error management, diagnostics, authorized applications, etc.

ara::com

SetState(FG1, State2) return SetState(FG1, State3) (success)

State Transition State Transition

Terminate()

**Terminating** store data, free resources, exit

Terminate **Terminating**

*optional*

**FG1:State2 FG1:State3**

**Execution Management**

**State Management**

**Starting** process created, resources allocated

*Process Lifecycle managed by EM*

*State Transitions managed by EM* AUTOSAR AP R20-11

return (success)

**Terminated** process resources freed

EXIT\_SUCCESS

confirm

trigger

process terminated

FG\_B

FG\_A

ON

Process

and [constr\_1689]).

[\[SWS\\_EM\\_02251\]](#page-54-1).

state

dependency

<span id="page-52-0"></span>forbidden dependency

**Figure 7.12: Example configuration for state transition**

Before we specify how internals of a state transition works, let's consider an example configuration illustrated in figure Figure [7.12.](#page-52-0) As we can see [Execution De](#page-12-2)[pendencies](#page-12-2) that spans outside of a [Function Group](#page-12-3) and moreover of a single [Function Group State](#page-12-4) are forbidden. The dependency from [process](#page-11-2) **B** (inside [Function Group](#page-12-3) *FG\_B*) to [process](#page-11-2) **A** (inside [Function Group](#page-12-3) *FG\_A*) is forbidden, as it would introduce hidden dependencies between [Function Groups](#page-12-3) that are not visible to [State Management](#page-12-5). If system configuration requires this kind of dependencies, please see [\[11\]](#page-14-12) for advice on how to configure them. Dependencies outside of a single [Function Group State](#page-12-4) definition are forbidden, as they would result in starting a [process](#page-11-2) that is not configured to run in the given State. For more information on [Execution Dependencies](#page-12-2) see chapter Section [7.4.3.1](#page-32-1) ([\[SWS\\_EM\\_01001\]](#page-35-0)

Please note that [process](#page-11-2) **B** has different [Execution Dependencies](#page-12-2) in [Func](#page-12-4)[tion Group State](#page-12-4) ABC and [Function Group State](#page-12-4) XYZ. This configuration requires existence of two different startup configurations ([StateDependentStar](#page-131-3)[tupConfig](#page-131-3)), which in turns will mandate [process](#page-11-2) **B** restart if [State Management](#page-12-5) request [Function Group State](#page-12-4) change from ABC to XYZ. This is enforced by

53 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ABC

XYZ

From the above we can conclude that each [Function Group](#page-12-3) is a separate entity and state transition of one [Function Group](#page-12-3) doesn't have side effects on another [Function Group](#page-12-3). Please note that this is true from the point of view of [Execution](#page-12-0) [Management](#page-12-0) and may differ from the point of view of [State Management](#page-12-5) (see [\[11\]](#page-14-12)

In the following requirements, the term "the [process](#page-11-2) references a State" means that a [Modelled Process](#page-11-3) has in its [Execution Manifest](#page-12-8) an aggregation of [StateDependentStartupConfig](#page-131-3) in the role [Process](#page-129-0).[stateDependentStar](#page-130-0)[tupConfig](#page-130-0) with an instanceRef to a [ModeDeclaration](#page-129-1) in the role [StateDepen-](#page-131-3)

CurrentState is the current (currently active) State, of a [Function Group](#page-12-3) for which the state transition was requested; or the current [Machine State](#page-12-9) if the [Func](#page-12-3)[tion Group](#page-12-3) has "MachineFg" name. In short this is a [Function Group State](#page-12-4)

RequestedState is the state that will become the CurrentState, once the state

In other words CurrentState is the starting point of the transition, the list of the [pro](#page-11-2)[cesses](#page-11-2) that should be currently running inside the [Function Group](#page-12-3) (please note the existence of [Self-terminating Processes](#page-11-9)). RequestedState is a destination point of the state transition, the list of the [processes](#page-11-2) that will be running inside of the [Function Group](#page-12-3) once the state transition finishes successfully (please note the

StartupConfig it is a [StateDependentStartupConfig](#page-131-3) that is aggregated in the

State transition is a complicated process, however it is composed out of three simple

• Terminate all [processes](#page-11-2) that are currently running and are not needed in the

• Restart all [processes](#page-11-2) that are currently running and have StartupConfig that

• Start all [processes](#page-11-2) that are not running currently and are needed in the Re-

Please see Section [7.4.1](#page-29-1) and Section [7.4.2](#page-31-0) for more detail information on how [Exe](#page-12-0)[cution Management](#page-12-0) handles termination and start of [processes](#page-11-2) (restart is a se-

<span id="page-53-0"></span>**[SWS\_EM\_01060]**{DRAFT} **State transition - termination behavior** dOn state transition [Execution Management](#page-12-0) shall terminate all [processes](#page-11-2) that reference the CurrentState in its [Execution Manifest](#page-12-8), but don't reference the Requested-State and have [Process State](#page-13-13) different than [Idle or Terminated].c*[\(RS\\_EM\\_-](#page-20-1)*

54 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

role [Process](#page-129-0).[stateDependentStartupConfig](#page-130-0) for a given [process](#page-11-2).

differs between the CurrentState and the RequestedState

[dentStartupConfig](#page-131-3).[functionGroupState](#page-132-5) that belongs to that State.

if you need more information on this).

or [Machine State](#page-12-9).

logical steps:

*[00101\)](#page-20-1)*

transition finishes successfully.

RequestedState

questedState

quence of termination and start).

existence of [Self-terminating Processes](#page-11-9)).

<span id="page-54-1"></span>**[SWS\_EM\_02251]**{DRAFT} **State transition - restart behavior** dOn state transition [Execution Management](#page-12-0) shall terminate all [processes](#page-11-2) that references the CurrentState in its [Execution Manifest](#page-12-8), but references the RequestedState with different StartupConfig and have [Process State](#page-13-13) different than [Idle or Termi-

Please note that [\[SWS\\_EM\\_02251\]](#page-54-1) only request a termination of [processes](#page-11-2), the start part will fall under [\[SWS\\_EM\\_01066\]](#page-55-0) requirement thus making the restart complete.

[Execution Management](#page-12-0) monitors the time required by each [process](#page-11-2) to terminate. The default value of the [process](#page-11-2) termination timeout is defined by the system integrator in the [Machine Manifest](#page-12-6), see [TPS\_MANI\_03151]. This value may be overwritten in the startup configuration of individual [processes](#page-11-2) by defining the termination

<span id="page-54-0"></span>**[SWS\_EM\_01065]**{DRAFT} **State transition - process termination timeout monitoring** d[Execution Management](#page-12-0) shall monitor the time required by the [process](#page-11-2) to terminate (the time needed by the [process](#page-11-2) to reach the Terminated [Process](#page-13-13)

<span id="page-54-2"></span>**[SWS\_EM\_02255]**{DRAFT} **State transition - process termination timeout reaction** dIn case a [process](#page-11-2) termination timeout occurred, [Execution Management](#page-12-0) shall request the [Operating System](#page-13-2) to terminate the underlying process.c*[\(RS\\_-](#page-20-1)*

On multi-process POSIX platforms, this could be achieved using a SIGKILL signal.

<span id="page-54-3"></span>**[SWS\_EM\_02258]**{DRAFT} **State transition - process termination timeout reporting** dWhen the termination of a [process](#page-11-2) resulted in the timeout, [Execution Man-](#page-12-0)

1. Stop the [Function Group State](#page-12-4) transition, so [State Management](#page-12-5) can de-

3. Set the current [Function Group State](#page-12-4) to [Undefined Function Group](#page-12-7)

4. Report [kFailed](#page-120-6) in the [ara::exec::StateClient::SetState](#page-116-2) interface to

5. Report the configured [executionError](#page-131-1) via the [ara::exec::State-](#page-118-2)

<span id="page-54-4"></span>**[SWS\_EM\_02311]**{DRAFT} **Order of process termination timeout reaction** d[Exe](#page-12-0)[cution Management](#page-12-0) shall perform the terminate reaction [\[SWS\\_EM\\_02255\]](#page-54-2) before

55 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

indicate that the State change request cannot be fulfilled.

reporting to [State Management](#page-12-5) [\[SWS\\_EM\\_02258\]](#page-54-3).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

[Client::GetExecutionError](#page-118-2) interface.

timeout parameter in the [Execution Manifest](#page-12-8), see [TPS\_MANI\_01278].

nated].c*[\(RS\\_EM\\_00101\)](#page-20-1)*

[State](#page-13-13)).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

[agement](#page-12-0) shall perform following actions:

cide how to proceed.

2. Log event if needed

[State](#page-12-7).

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

*[EM\\_00101\)](#page-20-1)*

<span id="page-55-0"></span>**[SWS\_EM\_01066]**{DRAFT} **State transition - start behavior** dOn state transition [Execution Management](#page-12-0) shall start all [processes](#page-11-2) that references the RequestedState in its [Execution Manifest](#page-12-8) and have [Process State](#page-13-13) that is [Idle or

[Execution Management](#page-12-0) monitors the time required by each [process](#page-11-2) to start. The start-up timeout is defined per [process](#page-11-2) startup configuration by the system integrator

<span id="page-55-1"></span>**[SWS\_EM\_02253]**{DRAFT} **State transition - process start-up timeout monitoring** d[Execution Management](#page-12-0) shall monitor the time required by the [process](#page-11-2) to startup (the time between [Execution Management](#page-12-0) requesting process creation from the operating system and the [process](#page-11-2) successfully reporting the Running [Process](#page-13-13)

[Execution Management](#page-12-0) monitors the time required by each [process](#page-11-2) to start. The value of the [process](#page-11-2) start-up timeout is defined by the system integrator in the [Ex](#page-12-8)[ecution Manifest](#page-12-8), see [TPS\_MANI\_03149]. Please note that startup time for [Non-reporting Processes](#page-11-5) is zero because [Non-reporting Processes](#page-11-5) immediately switch from [Process State](#page-13-13) Idle to Running skipping the Starting state.

<span id="page-55-3"></span>**[SWS\_EM\_02260]**{DRAFT} **State transition - process start-up timeout reaction** dIn case a [process](#page-11-2) start-up timeout occurred, [Execution Management](#page-12-0) shall attempt to restart the [process](#page-11-2) up to [numberOfRestartAttempts](#page-130-3) times.c*[\(RS\\_EM\\_-](#page-20-1)*

[process](#page-11-2) start-up timeout is caused by a malfunction and therefore Execution Management requests termination of the [process](#page-11-2) by the operating system (e.g. using SIGKILL) rather than requesting termination through SIGTERM as the [process](#page-11-2) is

<span id="page-55-4"></span>**[SWS\_EM\_02280]**{DRAFT} **Effect on Execution Dependency** dA restart attempt according to [\[SWS\\_EM\\_02260\]](#page-55-3) shall not fulfill any terminated dependencies.c*[\(RS\\_EM\\_-](#page-20-1)*

<span id="page-55-5"></span>**[SWS\_EM\_02310]**{DRAFT} **State transition - process termination after start-up timeout reaction** dIn case a [process](#page-11-2) start-up timeout occurred after [Execution](#page-12-0) [Management](#page-12-0) attemted to restart the [process](#page-11-2) [numberOfRestartAttempts](#page-130-3) times, [Execution Management](#page-12-0) shall request the [Operating System](#page-13-2) to terminate the

<span id="page-55-2"></span>**[SWS\_EM\_02259]**{DRAFT} **State transition - process start-up timeout reporting** dWhen the start-up of a [process](#page-11-2) resulted in the timeout, [Execution Management](#page-12-0)

1. Stop the [Function Group State](#page-12-4) transition, so [State Management](#page-12-5) can de-

56 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Terminated].c*[\(RS\\_EM\\_00101\)](#page-20-1)*

[State](#page-13-13)).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

assumed to be in an erroneous state.

underlying [process](#page-11-2).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

shall perform following actions:

cide how to proceed.

2. Log event if needed

*[00101\)](#page-20-1)*

*[00101\)](#page-20-1)*

in the [Execution Manifest](#page-12-8), see [TPS\_MANI\_01277].

3. Set the current [Function Group State](#page-12-4) to [Undefined Function Group](#page-12-7)

4. Report [kFailed](#page-120-6) in the [ara::exec::StateClient::SetState](#page-116-2) interface to

5. Report the configured [executionError](#page-131-1) via the [ara::exec::State-](#page-118-2)

<span id="page-56-0"></span>**[SWS\_EM\_02312]**{DRAFT} **Order of process start-up timeout reaction** d[Execu](#page-12-0)[tion Management](#page-12-0) shall perform the terminate reaction [\[SWS\\_EM\\_02310\]](#page-55-5) before re-

When starting new [processes](#page-11-2), [Execution Management](#page-12-0) is obligated to perform dependency resolution. When doing so it may came across a configuration where [process](#page-11-2) B depends on [process](#page-11-2) A, but [process](#page-11-2) A needs to be restarted during state change. Another example is a configuration where [process](#page-11-2) D depends on a [Self-terminating Process](#page-11-9) C to be in [Process State](#page-13-13) Terminated. [process](#page-11-2) C has to be started and terminated in the requested [Function Group State](#page-12-4) to fulfill

57 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

indicate that the State change request cannot be fulfilled.

porting to [State Management](#page-12-5) [\[SWS\\_EM\\_02259\]](#page-55-2).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

D's [Execution Dependency](#page-12-2). Please see Figure [7.13](#page-57-1) for more details.

[Client::GetExecutionError](#page-118-2) interface.

[State](#page-12-7).

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

Function Group 2

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Process State

FG2:Off FG2:Running FG2:Fallback

Self Termination

<span id="page-57-1"></span>**Figure 7.13: Dependency resolution during state change**

<span id="page-57-0"></span>**[SWS\_EM\_02245]**{DRAFT} **Dependency resolution during state change** d[Exe](#page-12-0)[cution Management](#page-12-0) shall ensure that [Execution Dependency](#page-12-2) resolution is performed against the [processes](#page-11-2) that are configured for RequestedState.c*[\(RS\\_EM\\_-](#page-20-1)*

Please note that [\[SWS\\_EM\\_02245\]](#page-57-0) doesn't bring new functionality to state transition. It merely ensures that [\[SWS\\_EM\\_02251\]](#page-54-1) and [\[SWS\\_EM\\_01066\]](#page-55-0) are performed on [process](#page-11-2) A, before [\[SWS\\_EM\\_01066\]](#page-55-0) is performed on [process](#page-11-2) B. If this order is not ensured then [\[SWS\\_EM\\_02245\]](#page-57-0) could not be satisfied as [process](#page-11-2) A will be a

Description of [Function Group State](#page-12-4) transition in this chapter may give impression that, it is required to first stop all [processes](#page-11-2) that are not needed in Requested-State, before you can start any of the [processes](#page-11-2) that are needed. Please note that

58 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[process](#page-11-2) that is configured for CurrentState and not for RequestedState.

State

A

B

D

*[00101\)](#page-20-1)*

C

AUTOSAR AP R20-11

dependency on process A "Running"

different StartupOptions

different StartupOptions

<sup>A</sup> <sup>B</sup> <sup>C</sup> <sup>D</sup>

t

dependency on process C "Terminated"

this is not the case. Step by step approach of this chapter was chosen to introduce as much clarity as possible, when describing [Function Group State](#page-12-4) transition. Implementers are free to parallelize as much steps (needed for state transition) as possible

[Execution Management](#page-12-0) considers a state transition has been performed success-

• All [processes](#page-11-2) expected to terminate have terminated ([\[SWS\\_EM\\_01060\]](#page-53-0))

• Dependency resolution ([\[SWS\\_EM\\_02245\]](#page-57-0)) has identified [processes](#page-11-2) to

• All started ([\[SWS\\_EM\\_01066\]](#page-55-0)) or restarted [\[SWS\\_EM\\_02251\]](#page-54-1)) [Reporting](#page-11-4)

<span id="page-58-0"></span>**[SWS\_EM\_01067]**{DRAFT} **Actions on Completion State Transition** dOn successful completion of a state transition, [Execution Management](#page-12-0) shall set the CurrentState to the RequestedState and report success back to [State Manage-](#page-12-5)

<span id="page-58-1"></span>**[SWS\_EM\_02313]**{DRAFT} **[Unexpected Termination](#page-11-8) of starting [processes](#page-11-2) during [Function Group State](#page-12-4) transition** dIn case of [Unexpected Termina](#page-11-8)[tion](#page-11-8) during [process](#page-11-2) startup ([\[SWS\\_EM\\_01066\]](#page-55-0)), [Execution Management](#page-12-0) shall

1. Stop the [Function Group State](#page-12-4) transition, so [State Management](#page-12-5) can de-

3. Set the current [Function Group State](#page-12-4) to [Undefined Function Group](#page-12-7)

4. Report [kFailedUnexpectedTerminationOnEnter](#page-120-7) in the [ara::exec::-](#page-116-2) [StateClient::SetState](#page-116-2) interface to indicate that the State change request

5. Report the configured [executionError](#page-131-1) via the [ara::exec::State-](#page-118-2)

<span id="page-58-2"></span>**[SWS\_EM\_02314]**{DRAFT} **[Unexpected Termination](#page-11-8) of terminating [pro](#page-11-2)[cesses](#page-11-2) during [Function Group State](#page-12-4) transition** dIn case of [Unexpected](#page-11-8) [Termination](#page-11-8) during [process](#page-11-2) termination ([\[SWS\\_EM\\_01060\]](#page-53-0),[\[SWS\\_EM\\_02251\]](#page-54-1)),

1. Stop the [Function Group State](#page-12-4) transition, so [State Management](#page-12-5) can de-

59 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

for a particular implementation.

start/stop

[ment](#page-12-5).c*[\(RS\\_EM\\_00101\)](#page-20-1)*

perform the following actions:

cide how to proceed.

2. Log event if needed

cannot be fulfilled.

cide how to proceed.

2. Log event if needed

[Client::GetExecutionError](#page-118-2) interface.

[Execution Management](#page-12-0) shall perform the following actions:

[State](#page-12-7).

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

fully when the following have occurred:

[Processes](#page-11-4) have reported [kRunning](#page-96-4).

3. Set the current [Function Group State](#page-12-4) to [Undefined Function Group](#page-12-7)

4. Report [kFailedUnexpectedTerminationOnExit](#page-120-8) in the [ara::exec::-](#page-116-2) [StateClient::SetState](#page-116-2) interface to indicate that the State change request

5. Report the configured [executionError](#page-131-1) via the [ara::exec::State-](#page-118-2)

<span id="page-59-0"></span>**[SWS\_EM\_02297]**{DRAFT} **StateClient usage restriction** d[StateClient](#page-13-15) API shall return [kCommunicationError](#page-120-9) when invoked by a [process](#page-11-2) with [Process](#page-129-0).[functionClusterAffiliation](#page-130-4) configured to anything else than

If not protected [StateClient](#page-13-15) can be used to destabilise [Machine](#page-13-6), see Section [8.2.7](#page-114-1)

60 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[State](#page-12-7).

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

for more details.

cannot be fulfilled.

[Client::GetExecutionError](#page-118-2) interface.

STATE\_MANAGEMENT.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

<span id="page-60-0"></span>**7.6 Deterministic Execution**

event-driven or cyclic; i.e. time-driven.

the behavior in the absence of errors.

given deadline (a point in time).

ways produces the same output.

depends on the system and on the safety goals.

calculation. For details see [7.6.2.](#page-62-0)

In real-time systems, deterministic execution often means, that a calculation of a given set of input data always produces a consistent output within a bounded time, i.e. the

In the context of [Execution Management](#page-12-0), the term "calculation" can apply to execution of a thread, a [process](#page-11-2), or a group of [processes](#page-11-2). The calculation can be

It is also worthwhile to note that determinism must be distinguished from other nonfunctional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines

There are multiple elements in determinism and here we distinguish them as follows:

• Time Determinism: The output of the calculation is always produced before a

• Data Determinism: Given the same input and internal state, the calculation al-

• Full Determinism: Combination of Time and Data Determinism as defined above.

In particular, deterministic behavior is important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

Expected use cases of the [AUTOSAR Adaptive Platform](#page-13-3) where such determinism

• Software Lockstep: To execute ASIL C/D applications with high computing performance demands, specific measures, such as software lockstep are required, due to high transient hardware error rates of high performance microprocessors. Software lockstep is a technique where the calculation is done redundantly through two different execution paths and the results are compared. To make the redundant calculations comparable, software lockstep requires a fully deterministic

• Reuse of verified software: The deterministic subsystem shows the same behavior on different platforms which satisfy the performance and resource needs of the subsystem, regardless of other differences in each environment, such as existence of unrelated applications. Examples include the different development and simulation platforms. Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem is deployed on and don't need to be repeated.

61 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-60-1"></span>**7.6.1 Determinism**

behavior is reproducible.

is required include:

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve this, sufficient and guaranteed computing resources (processor time, memory, service response times etc.) should be assigned to the software entities that perform the calculation. For more information on resources see

Non-deterministic "best-effort" [processes](#page-11-2) can request guaranteed minimum resources for basic functionality, and additionally can have maximum resources specified for monitoring purposes. However, if Time Determinism is requested, the resources must be guaranteed at any time, i.e. minimum and maximum resources are identical.

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this must be treated as an error and recovery actions must be initiated. In nondeterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can be tolerated and mitigated without dedicated error

Fully-Deterministic behavior additionally requires Data Determinism, however in many

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results always need to be exactly

A common approach to verify Data Determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent. Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

Currently, Full Deterministic behavior of one [process](#page-11-2) is supported. Determinism of a cluster of [Modelled Processes](#page-11-3) on one machine is outlined in the document [\[12\]](#page-14-13).

62 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-61-0"></span>**7.6.1.1 Time Determinism**

chapter [7.7.](#page-81-0)

management.

cases Time Determinism is sufficient.

the same, assuming the same initial internal state.

requiring the use of dedicated hardware.

<span id="page-61-1"></span>**7.6.1.2 Data Determinism**

<span id="page-61-2"></span>**7.6.1.3 Full Determinism**

Determinism must be guaranteed.

Determinism over several machines needs extensions of Communication Management

Non-deterministic behavior may arise from different reasons; for example insufficient computing resources, or uncoordinated access of data, potentially by multiple threads running on multiple processor cores. The order in which the threads access such data

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculations, sporadic unrelated events, race conditions, deviating random numbers etc., i.e. for the same input and initial conditions it always produces the same result within

As explained in [7.6.1,](#page-60-1) future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specify mechanisms which support deterministic multithread execution to support high performance software lockstep so-

• Safety goals for Highly Automated Driving (HAD) systems can be up to ASIL D.

• High Performance Computing (HPC) demands can only be met by non automotive-grade, e.g. consumer electronics (CE), microprocessors, which have high transient hardware error rates compared to automotive-grade microcontrollers. Most likely no such microprocessor is available for ASIL above B, at

• To deal with high error rates, ASIL C/D HAD applications require specific measures, in particular software lockstep, where execution is done redundantly

• To make these redundant calculations comparable, software lockstep requires a

• To meet HPC demands, highly predictable and reliable multi-threading must be

Two redundant [processes](#page-11-2), which run in an internal cycle, get in each cycle the same input data via regular interfaces of [Communication Management](#page-12-1) and produce (in

[Execution Management](#page-12-0) provides [DeterministicClient](#page-126-1) APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers. In case of software lockstep, the [DeterministicClient](#page-126-1) interacts with an optional software lockstep framework to ensure identical behavior of the redundantly executed [processes](#page-11-2). [DeterministicClient](#page-126-1) interacts with [Commu-](#page-12-1)

63 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the absence of errors) the same results, due to full deterministic execution.

[nication Management](#page-12-1) to synchronize data handling with cycle activation.

through two different paths and the result is compared to detect errors.

will affect the result, which makes it non-deterministic ("race condition").

which have not been specified yet.

a given time.

<span id="page-62-0"></span>**7.6.2 Deterministic Client**

supported

lutions. Here are some additional rationales behind it:

least for the parts relevant to the design.

fully deterministic calculation as defined in [7.6.1.3.](#page-61-2)

RunWorkerPool()

worker

GetActivationTime() GetNextActivationTime()

workers joining

For each execution cycle, the software lockstep framework synchronizes input data in cooperation with [Communication Management](#page-12-1), makes sure that random numbers and activation time stamps are identical for the redundantly executed [processes](#page-11-2), synchronizes triggering of execution, and compares the output to detect failures (e.g. transient processor core or memory errors due to radiation) in one of the redundant [processes](#page-11-2). This infrastructure layer can span over multiple hardware instances and

Details of the software lockstep framework are out of scope of the Adaptive Platform

The [AUTOSAR Adaptive Platform](#page-13-3) needs to provide some library functions to support redundant deterministic execution with sufficient isolation. The library functions [\(](#page-126-1) [DeterministicClient](#page-126-1)) run in the context of the user [process](#page-11-2). Figure [7.14](#page-63-0) considers how [DeterministicClient](#page-126-1) can be used in one of the redundantly executed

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

<span id="page-63-0"></span>**Figure 7.14: Cyclic Deterministic Execution**

Cyclic [process](#page-11-2) behavior is controlled by a wait point API. The API returns a code to control the process mode (register services/ service discovery/ init/ run/ terminate). The execution is triggered by the [DeterministicClient](#page-126-1), depending on a defined period or on received events. Within a [process](#page-11-2), all input data is available via ara::com (polling-based access only) when execution starts and is stable over one execution

64 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::com ara::com

details not yet specified

is implementation specific.

WaitForNextActivation()

cycle. For details see [7.6.3.1.](#page-65-1)

Terminate

Run

Service Discovery Init

Services

specification.

[processes](#page-11-2).

**user process**

The workload can be deployed to a worker pool API, which allows deterministic execution of a set of container elements (e.g. data sets), which are processed in parallel by the same runnable object (i.e. application function). The runnable object is not allowed to exchange any information while it is running, i.e. it doesn't access data which can be altered by other instances of the runnable object to avoid race conditions. The runnable object instances can physically run in parallel or sequentially in any order. For details

Additional [DeterministicClient](#page-126-1) APIs provide random numbers and activation time stamps. Common HAD algorithms use particle filters which require random numbers. If used from within the worker pool, the random numbers are assigned to specific container elements to allow deterministic redundant execution. The activation time stamps don't change until the [process](#page-11-2) reaches its next wait point. For deterministic redundant execution, random number seeds and time stamps need to be synchronized. For

At the end of the execution cycle, the [process](#page-11-2) returns to the wait point and waits for

The APIs of [DeterministicClient](#page-126-1) are standardized and provide abstraction of the application deployment on the actual hardware. The implementation is vendor specific and needs to be configured at integration time individually for each [process](#page-11-2) which

The [DeterministicClient](#page-126-1) Class is only local to the [process](#page-11-2). Therefore, there is

Different variants of the [DeterministicClient](#page-126-1) might work in a software lockstep environment or stand-alone, to support cyclic execution and deterministic worker pools.

65 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

see [7.6.3.2.](#page-68-0)

details see [7.6.3.3](#page-70-0) and [7.6.3.4.](#page-71-0)

currently no security concern foreseen for this API.

the next activation.

uses it.

**Figure 7.15: Deterministic Execution Interface**

This section describes the APIs shown in Figure [7.14,](#page-63-0) and how they need to be used by a [process](#page-11-2) to execute deterministically, so the [process](#page-11-2) can be transparently inte-

[Execution Management](#page-12-0) provides an API to trigger and control recurring, i.e. cyclic

<span id="page-65-2"></span>**[SWS\_EM\_01301] Cyclic Execution** d[Execution Management](#page-12-0) shall provide a blocking wait point API [ara::exec::DeterministicClient::WaitForActiva-](#page-104-6)

After the [process](#page-11-2) has been started by [Execution Management](#page-12-0), it reports [ara:-](#page-96-7) [:exec::ExecutionState](#page-96-7) [kRunning](#page-96-4) (see [7.4.1\)](#page-29-1) and calls [ara::exec::Deter-](#page-104-6)

66 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-65-0"></span>**7.6.3 Cyclic Deterministic Execution**

grated into a software lockstep environment.

execution of the main thread code within a [process](#page-11-2).

<span id="page-65-1"></span>**7.6.3.1 Control of Cyclic Execution**

[tion](#page-104-6).c*[\(RS\\_EM\\_00052,](#page-20-2) [RS\\_EM\\_00113\)](#page-21-4)*

[ministicClient::WaitForActivation](#page-104-6).

The [process](#page-11-2) executes one cycle when [ara::exec::DeterministicClient::-](#page-104-6) [WaitForActivation](#page-104-6) returns and then calls the API again to wait for the next activa-

A return value controls the internal lifecycle (e.g. init, run, terminate) of the [process](#page-11-2), see Figure [7.14.](#page-63-0) The return codes are used to synchronize the behavior of two [pro-](#page-11-2)

<span id="page-66-0"></span>**[SWS\_EM\_01302] Cyclic Execution Control** d[ara::exec::Deterministic-](#page-104-6)[Client::WaitForActivation](#page-104-6) shall return a code to control the execution mode of the calling [process](#page-11-2). Possible codes are [kRegisterServices](#page-96-8), [kServiceDis-](#page-97-4)

The [ara::exec::ActivationReturnType](#page-96-9) returned from [ara::exec::Deter](#page-104-6)[ministicClient::WaitForActivation](#page-104-6) determines the actions taken at each cy-

• [kRegisterServices](#page-96-8) – The [process](#page-11-2) registers its communication services, i.e. the services it offers via [Communication Management](#page-12-1). This should be the only occasion for performing service registering. No other functionality should be performed in this step to limit resource consumption and runtime, so no dedicated

• [kServiceDiscovery](#page-97-4) – The [process](#page-11-2) does communication service discovery. This should be the only occasion for performing service discovery, except a service needs to be replaced later (see ([\[SWS\\_EM\\_01304\]](#page-66-2)). No other functionality should be performed in this step to limit resource consumption and runtime, so

• [kInit](#page-97-5) – The [process](#page-11-2) initializes its internal data structures. The worker pool (see [7.6.3.2\)](#page-68-0) can be accessed once or several time sequentially. A budget (see

• [kRun](#page-97-6) – The [process](#page-11-2) performs one cycle of its normal cyclic execution. This can be repeated indefinitely. The worker pool (see [7.6.3.2\)](#page-68-0) can be accessed once or several times sequentially within a cycle. A budget (see [7.6.3.5\)](#page-71-1) needs to be

• [kTerminate](#page-97-7) – The [process](#page-11-2) prepares to terminate. The actual termination is

<span id="page-66-1"></span>**[SWS\_EM\_01303] Cyclic Execution Control Sequence** dThe return code of [ara::exec::DeterministicClient::WaitForActivation](#page-104-6) shall follow this sequence: [kRegisterServices](#page-96-8), [kServiceDiscovery](#page-97-4), [kInit](#page-97-5), [kRun](#page-97-6), and [kTermi](#page-97-7)[nate](#page-97-7). Note that [kRun](#page-97-6) is expected to be returned multiple times.c*[\(RS\\_EM\\_00052\)](#page-20-2)*

<span id="page-66-2"></span>**[SWS\_EM\_01304] Service Modification** dIn case a service which is accessed by the [process](#page-11-2) needs to be replaced (e.g. due to unavailability) while the [kRun](#page-97-6) cycles are

67 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

performed according to [\[SWS\\_EM\\_01404\]](#page-32-2), see section [7.4.2.](#page-31-0)

[cesses](#page-11-2) in case they are executed redundantly.

budget needs to be assigned.

assigned.

no dedicated budget needs to be assigned.

[7.6.3.5\)](#page-71-1) needs to be assigned to the "Init" cycle.

[covery](#page-97-4), [kInit](#page-97-5), [kRun](#page-97-6), and [kTerminate](#page-97-7).c*[\(RS\\_EM\\_00052\)](#page-20-2)*

tion.

cle:

executed, [ara::exec::DeterministicClient::WaitForActivation](#page-104-6) shall return [kServiceDiscovery](#page-97-4) once immediately after [ara::exec::Deterministic-](#page-104-6)[Client::WaitForActivation](#page-104-6) is called, and then continue with the normal [kRun](#page-97-6)

The service discovery update needs to be triggered in an implementation specific way, e.g. through a callback triggered by StartFindService indicating service unavailability. Because the service discovery update runs in addition to the [kRun](#page-97-6) execution within a [kRun](#page-97-6) cycle, the worst case execution time estimation and budget assignment need to consider that [kRun](#page-97-6) and [kServiceDiscovery](#page-97-4) might run sequentially within

The point in time when [ara::exec::DeterministicClient::WaitForActiva](#page-104-6)[tion](#page-104-6) returns with [kRegisterServices](#page-96-8), [kServiceDiscovery](#page-97-4), [kInit](#page-97-5), [kRun](#page-97-6) (first [kRun](#page-97-6) cycle only, otherwise see below) or [kTerminate](#page-97-7) is implementation specific. In

The activation behavior of the [kRun](#page-97-6)-cycles can be realized by [Execution Manage](#page-12-0)[ment](#page-12-0) together with the [Communication Management](#page-12-1) as required by the safety con-

• Periodic activation means that [ara::exec::DeterministicClient::-](#page-104-6)

• Event-triggered activation means that [ara::exec::Deterministic-](#page-104-6)[Client::WaitForActivation](#page-104-6) returns based on the communicationevent-triggers that are configured for the [process](#page-11-2) from the outside via [Communication Management](#page-12-1), e.g. by external units, events generated due to

Details of the synchronization for both periodic and event-triggered activation are dis-

<span id="page-67-0"></span>**[SWS\_EM\_01351] Execution Cycle Time** d[ara::exec::Deterministic-](#page-104-6)[Client::WaitForActivation](#page-104-6) shall return with [kRun](#page-97-6) when a configurable [cycleTimeValue](#page-126-2) has been reached since the last return with [kRun](#page-97-6) (except the [kRun](#page-97-6)-cycle needs to be interrupted or terminated by the implementation specific

<span id="page-67-1"></span>**[SWS\_EM\_01352]**{DRAFT} **Execution Cycle Timeout** dIf the [process](#page-11-2) calls [ara:-](#page-104-6) [:exec::DeterministicClient::WaitForActivation](#page-104-6) within a [kRun](#page-97-6) cycle after the configured [cycleTimeValue](#page-126-2) has been exceeded since the last activation, [Plat](#page-13-9)[form Health Management](#page-13-9) shall be notified about the timeout to initiate appropriate

<span id="page-67-2"></span>**[SWS\_EM\_01353]**{DRAFT} **Event-triggered Cycle Activation** dIf the configured [cy](#page-126-2)[cleTimeValue](#page-126-2) is zero, [ara::exec::DeterministicClient::WaitForActi](#page-104-6)[vation](#page-104-6) shall be triggered by [Communication Management](#page-12-1) to start the next [kRun](#page-97-6) cycle. The trigger conditions are implementation specific and evaluated by [Communi-](#page-12-1)

68 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[WaitForActivation](#page-104-6) returns periodically based on a defined period.

case of redundant execution, the sequences need to be synchronized.

cept. Execution can be triggered via two distinct mechanisms.

cycle.c*[\(RS\\_EM\\_00052\)](#page-20-2)*

the configured execution cycle time (see below).

the arrival of data or timer events.

activation control).c*[\(RS\\_EM\\_00052\)](#page-20-2)*

recovery actions.c*[\(RS\\_EM\\_00052\)](#page-20-2)*

[cation Management](#page-12-1).c*[\(RS\\_EM\\_00052\)](#page-20-2)*

cussed in section [7.6.4.](#page-74-0)

This cyclic behavior can be used in a software lockstep environment to initialize and trigger execution of redundant [processes](#page-11-2) and compare the results after a cycle has finished. For redundant execution, the execution behavior and its budget (activation timing, computing time, computing resources) should be explicitly visible at integration

[Execution Management](#page-12-0) together with [Communication Management](#page-12-1) initiates service discovery so that in total the behavior is deterministic. Optionally, e.g. if necessary for a software lockstep implementation, all input data as received via [Communi](#page-12-1)[cation Management](#page-12-1) should be available when a cycle starts and guaranteed to be

<span id="page-68-1"></span>**[SWS\_EM\_01305] Worker Pool** d[Execution Management](#page-12-0) shall provide a blocking API [ara::exec::DeterministicClient::RunWorkerPool](#page-105-4) to run a determinis-

The worker pool is triggered by the main-thread of the [process](#page-11-2) in a sequential order. [ara::exec::DeterministicClient::RunWorkerPool](#page-105-4) is blocking and therefore there is no parallelism between the main-thread and the worker pool. The user [pro](#page-11-2)[cess](#page-11-2) is not allowed to create threads on its own by using normal POSIX mechanisms

[ara::exec::DeterministicClient::RunWorkerPool](#page-105-4) registers a "worker" runnable object, along with its parameter object. The [container](#page-106-4) parameter contains a set of objects, which are processed in parallel by the same runnable object invoked from multiple workers (e.g. based on POSIX threads) in the pool (see Figure [7.16\)](#page-69-0). This means, the deterministic worker pool is used to process a set of container elements, which are the parameters to the worker. Each element in the container represents a job to be computed. The deterministic distribution of the elements to individual

<span id="page-68-2"></span>**[SWS\_EM\_01306] processing Container Objects** d[ara::exec::Determinis](#page-105-4)[ticClient::RunWorkerPool](#page-105-4) shall sequentially (using the iterator of input parameter [container](#page-106-4)) call a method [ara::exec::WorkerRunnable::Run](#page-101-6) (input parameter [runnableObj](#page-106-5)) on every element of [container](#page-106-4), by using a worker pool of size

<span id="page-68-3"></span>**[SWS\_EM\_01307]**{DRAFT} **Worker Object** dThe Worker object passed to [ara::](#page-105-4) [exec::DeterministicClient::RunWorkerPool](#page-105-4) shall be derived from [ara::-](#page-101-7)

Within [ara::exec::DeterministicClient::RunWorkerPool](#page-105-4) the elements of [container](#page-106-4) are iteratively processed by the background worker pool. If more elements are available than workers then sequential processing will occur. In pseudo-code (ignoring parallelisation) the method [ara::exec::DeterministicClient::Run-](#page-105-4)

69 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[exec::WorkerRunnable](#page-101-7) using public inheritance.c*[\(RS\\_EM\\_00053\)](#page-20-3)*

tic worker pool to be used within the [process](#page-11-2) execution cycle.c*[\(RS\\_EM\\_00053\)](#page-20-3)*

time to configure [Execution Management](#page-12-0) accordingly.

to avoid the risk of inducing indeterministic behavior.

workers is done by using the container iterator.

[numberOfWorkers](#page-126-3).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

[WorkerPool](#page-105-4) behaves as follows:

deterministically consistent.

<span id="page-68-0"></span>**7.6.3.2 Worker Pool**

2

nd set of container elements

<sup>1</sup> std::array<WorkerThread,4> workers;

<sup>7</sup> auto c = container.begin(); <sup>8</sup> while( c != container.end() ) { <sup>9</sup> w.Run( \*c++, workers[count++] );

<sup>10</sup> count %= workers.size();

parameter object (container)

to the user of the worker pool.

cores is left to the Operating System.

value\_type>& w, C& container) noexcept

iterator

1 st set of container elements

<sup>4</sup> void DeterministicClient::RunWorkerPool( WorkerRunnable<typename C::

The implementation and size of the worker pool (i.e. number of threads) is hidden from the user. The Integrator decides about the size and the implementation and configures a parameter [numberOfWorkers](#page-126-3). The distribution of the worker threads to processor

> <span id="page-69-0"></span>worker runnable object

**Figure 7.16: Worker Pool Usage**

If the number of required container elements exceeds the number of workers (threads) in the deterministic worker pool, [Execution Management](#page-12-0) can use the worker pool several times sequentially (with unrestricted interleaving), which shall be transparent

70 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

worker pool worker worker worker worker

<sup>3</sup> template<typename C>

<sup>6</sup> int count = 0;

2

<sup>5</sup> {

<sup>11</sup> } <sup>12</sup> }

To achieve Data Determinism, the parallel workers need to satisfy certain implementation properties, e.g. no exchange of data is allowed between the instances of the runnable object which are processed by the workers. For details see [\[12\]](#page-14-13). Other, more complex solutions which allow interaction between the workers would be possible, but they increase complexity, reduce utilization and transparency, and are error-prone re-

The worker pool runs within the [process](#page-11-2) context of the caller of this API. It is designed as part of [Execution Management](#page-12-0) to guarantee the deterministic behavior by incorporating it in the [ara::exec::DeterministicClient::WaitForActi-](#page-104-6)

An example for the implementation of a worker runnable object can be found in [\[12\]](#page-14-13).

The aim is to abstract the data processing as far as possible, irrespective of the actual number of available parallel execution paths. Example: a task with N similar subtasks (e.g. N Kalman-filters). The task is assigned to the worker pool and the worker pool processes it using a given worker runnable object (in this example the worker runnable

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (worker runnable objects) could add unnecessary complexity and can lead to extremely heterogeneous runtime utilization, as each worker may have different computing time. This would complicate the planning

<span id="page-70-1"></span>**[SWS\_EM\_01308] Random Numbers** d[Execution Management](#page-12-0) shall provide an API [ara::exec::DeterministicClient::GetRandom](#page-106-6) which provides "Deterministic" random numbers. "Deterministic" means, that the provided random numbers are identical for [processes](#page-11-2) which are executed redundantly, including within runnable objects being processed by a worker pool (see [\[SWS\\_EM\\_01305\]](#page-68-1)).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

If used from within [ara::exec::DeterministicClient::RunWorkerPool](#page-105-4), the random numbers are assigned to specific container elements, using the container iter-

The [ara::exec::DeterministicClient::SetRandomSeed](#page-107-4) API can be used to seed the pseudo random numbers generation to guarantee the deterministic behavior

Implementations of [DeterministicClient](#page-126-1) which do not need to support redundant

71 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

by incorporating it in the DeterministicClient::WaitForNextActivation cycle.

execution can provide standard random numbers without specific properties.

of resource deployment, which is necessary for black-box integration.

garding the deterministic behavior.

object would be the Kalman-filter).

<span id="page-70-0"></span>**7.6.3.3 Random Numbers**

ator, to allow deterministic redundant execution.

[vation](#page-104-6) cycle.

The deterministic user [process](#page-11-2) might need timing information while cyclically (see [7.6.3.1\)](#page-65-1) processing its input data in the [kRun](#page-97-6) cycle. The used time value may have an influence on the calculated results. Therefore, [Execution Management](#page-12-0) returns deterministic timestamps that represent the points in time when the current cycle was activated and when the next cycle will be activated, if this value is known. The timestamps are required to be identical for [processes](#page-11-2) which are executed redundantly, e.g.

<span id="page-71-2"></span>**[SWS\_EM\_01310] Get Activation Time** d[Execution Management](#page-12-0) shall provide an API [ara::exec::DeterministicClient::GetActivationTime](#page-108-4) which provides a deterministic timestamp that represents the point in time when the current [kRun](#page-97-6) cycle was activated by [ara::exec::DeterministicClient::WaitForAc](#page-104-6)[tivation](#page-104-6) (see [\[SWS\\_EM\\_01301\]](#page-65-2)). Deterministic means, that the timestamps are identical for [processes](#page-11-2) which are executed redundantly. Subsequent calls within a

<span id="page-71-3"></span>**[SWS\_EM\_01311] Activation Time Unknown** dIf [ara::exec::Deterministic-](#page-108-4)[Client::GetActivationTime](#page-108-4) is called from outside a [kRun](#page-97-6) cycle, [Execution](#page-12-0)

<span id="page-71-4"></span>**[SWS\_EM\_01312] Get Next Activation Time** d[Execution Management](#page-12-0) shall provide an API [ara::exec::DeterministicClient::GetNextActivationTime](#page-108-5) which provides a deterministic timestamp that represents the point in time when the next [kRun](#page-97-6) cycle will be activated by [ara::exec::DeterministicClient::Wait-](#page-104-6)[ForActivation](#page-104-6) (see [\[SWS\\_EM\\_01301\]](#page-65-2)). Deterministic means, that the timestamps are identical for [processes](#page-11-2) which are executed redundantly. Subsequent calls within

<span id="page-71-5"></span>**[SWS\_EM\_01313] Next Activation Time Unknown** dIn case the next activation time is not known when calling [ara::exec::DeterministicClient::GetNextActi](#page-108-5)[vationTime](#page-108-5), e.g. because of non-equidistant event-triggered activation, [Execution](#page-12-0)

To ensure Time Determinism (see [7.6.1.1\)](#page-61-0), i.e. to make sure that a cyclic deterministic execution within a [process](#page-11-2) (see [7.6.3.1\)](#page-65-1) is finished at a given deadline we need:

• The integrator needs to assign appropriate resources to the [process](#page-11-2).

• [Execution Management](#page-12-0) supports deterministic multithreading to meet high

• The integrator needs to assign appropriate scheduling policies. Details and options other than standard POSIX scheduling policies (see [\[SWS\\_EM\\_01014\]](#page-85-1))

72 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

cycle shall always return the same value.c*[\(RS\\_EM\\_00053,](#page-20-3) [RS\\_EM\\_00113\)](#page-21-4)*

a cycle shall always return the same value.c*[\(RS\\_EM\\_00053,](#page-20-3) [RS\\_EM\\_00113\)](#page-21-4)*

[Management](#page-12-0) shall return [kNoTimeStamp](#page-120-10).c*[\(RS\\_EM\\_00053,](#page-20-3) [RS\\_EM\\_00113\)](#page-21-4)*

[Management](#page-12-0) shall return [kNoTimeStamp](#page-120-10).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

<span id="page-71-0"></span>**7.6.3.4 Time Stamps**

in a lockstep environment (see [7.6.2\)](#page-62-0).

<span id="page-71-1"></span>**7.6.3.5 Real-Time Resources**

performance demand, see [7.6.3.2](#page-68-0)

heavily depend on the used Operating System, are vendor specific, and are for

• The integrator needs to configure deadline monitoring, possibly execution budget monitoring, and appropriate recovery actions in case of violations. For more

To make sure that all [processes](#page-11-2) which use the [DeterministicClient](#page-126-1) APIs get enough computing resources and can finish their cycle in time, it is in particular important to know when the worker pool ([ara::exec::DeterministicClient::Run-](#page-105-4)[WorkerPool](#page-105-4)) is needed within a [kInit](#page-97-5) and [kRun](#page-97-6) [ara::exec::Deterministic-](#page-104-6)[Client::WaitForActivation](#page-104-6) cycle. Also, a good computing resource utilization can only be achieved if usage of the workers (i.e. of available cores) can be distributed evenly over time. If the application code is known to the integrator, it should not be a problem to analyze the behavior and configure the system accordingly. However, if third party "black box" applications are delivered for integration, their resource demands need to be described in a standardized way, so the integrator has a rough idea about the distribution of resource consumption within a [ara::exec::Determinis-](#page-104-6)

To describe budget needs within the [kInit](#page-97-5) and [kRun](#page-97-6) cycle, we use a normalized value [NormalizedInstruction](#page-129-2) to specify runtime consumption on the target system.

[NormalizedInstruction](#page-129-2) does not reflext the actual number of code instructions,

The following parameters ([DeterministicClientResource](#page-126-4), see [TPS\_MANI\_- 01200] in [\[4\]](#page-14-5)) are relevant for describing the computing time budget needs of a [pro-](#page-11-2)

The parameters are needed to be specified twice per [process](#page-11-2) which uses [Deter](#page-126-1)[ministicClient](#page-126-1), once for the [kInit](#page-97-5) cycle and once for the [kRun](#page-97-6) cycles ([Deter-](#page-127-2)

This is the normalized runtime consumption on the target system within one cycle, assuming the "worst-case" runtime where the workers would be executed

Defines how much faster the calculations within one cycle can be finished if [numberOfWorkers](#page-126-3) (see [7.6.3.2\)](#page-68-0) are physically available, i.e. if enough cores

This is the normalized sequential runtime at the beginning of the cycle (which mostly cannot be parallelized), before the main usage of the worker pool starts.

were available on the machine to perform parallel execution of all workers.

73 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cess](#page-11-2) which uses [ara::exec::DeterministicClient::RunWorkerPool](#page-105-4).

[NormalizedInstruction](#page-129-2) = runtime in sec \* clock frequency in Hz

but allows the description of comparative resource needs.

[ministicClientResourceNeeds](#page-127-2), and [TPS\_MANI\_01199]).

• *numberOfInstructions* [NormalizedInstructions]

• *speedup* = sequental runtime / parallelized runtime

• *sequentialInstructionsBegin* [NormalizedInstructions]

sequentially.

now out of scope of the Adaptive Platform specification.

details on resources see [7.7.](#page-81-0)

[ticClient::WaitForActivation](#page-104-6)-cycle.

• *sequentialInstructionsEnd* [NormalizedInstructions]

The average speedup, over the complete 500 instructions is 1.3.

0 375 500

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

**Example 7.6**

parallelization gain.

• *speedup* = 1

**Examples**

**Example 7.5**

This is the normalized sequential runtime at the end of the cycle (which mostly

cannot be parallelized), after the main usage of the worker pool has ended.

The [process](#page-11-2) uses the worker pool mainly in the middle of the cycle. The first 100 (normalized) instructions are mostly sequential, the next 275 instructions have a benefit when using the worker pool, and the last 125 instructions are mostly sequential again.

workers main

**Figure 7.17: Worker pool used in middle of cycle**

The [process](#page-11-2) runs sequentially throughout most of the cycle and does not benefit in using the worker pool, i.e. the overhead of using the worker pool compensates the

74 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR AP R20-11

NormalizedInstructions

end of cycle

thread

end of cycle

end of cycle

0 200

The [process](#page-11-2) fully utilizes the worker pool throughout the cycle.

0 200

**Figure 7.19: Full utilization of worker pool**

The API [ara::exec::DeterministicClient::WaitForActivation](#page-104-6) is described in [7.6.3](#page-65-0) as the wait point in deterministic redundant execution. In this section, more details on synchronization behaviors will be provided for both periodic and

75 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

workers

**Figure 7.18: No benefit from worker pool**

main thread

begin of cycle

**Example 7.7**

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 0

• *sequentialInstructionsEnd* = 0

<span id="page-74-0"></span>**7.6.4 Deterministic Synchronization**

event-triggered activation in the execution cycles.

• *numberOfWorkers* = 3

• *speedup* = 2.9

begin of cycle

AUTOSAR AP R20-11

NormalizedInstructions

NormalizedInstructions

<span id="page-75-0"></span>**7.6.4.1 DeterministicSyncMaster**

**[DeterministicSyncMaster](#page-13-16)**

A [DeterministicSyncMaster](#page-13-16) is a synchronization control point that receives the synchronization requests through a dedicated communication channel, for example ara::com, and sends the calculated cycle information for the next execution cycle to

Note that it is not limited to use ara::com or API of other communication channel, and it is up to the vendor to decide which to use. This specification only describes the integration with ara::com API for [DeterministicSyncMaster](#page-13-16). The integration with other communication APIs is not covered and may be specified in a later release.

Figure [7.20](#page-75-1) shows an example of how a [DeterministicSyncMaster](#page-13-16) controls the synchronization for two [DeterministicClient](#page-126-1)s of the application [process](#page-11-2) based

<span id="page-75-1"></span>**Figure 7.20: Sequence Diagram of the Synchronization Control Messages with single**

For event-triggered activation, a specific policy of the synchronization should be provided. The policy is highly dependent on vendor solution and requirements, for example, the synchronization response is sent to the [DeterministicClient](#page-126-1)s only if the synchronization requests from all the [processes](#page-11-2) are received. There can be more complicated policies, e.g. the match of 2 out of 3 synchronization requests are received

For periodic activation, the [DeterministicClient](#page-126-1)s require a single synchronization for the first [ara::exec::DeterministicClient::WaitForActivation](#page-104-6) call that is initiated after the execution of [kInit](#page-97-5) or [kServiceDiscovery](#page-97-4) cycle (see [\[SWS\\_EM\\_01304\]](#page-66-2) for service modification). The activation response includes a global time stamp for the activation of the first [kRun](#page-97-6) cycle, which should also give a reasonable time buffer for receiving the activation response for the [DeterministicClient](#page-126-1)s through the channel. All [DeterministicClient](#page-126-1)s will count on local time until the activation time is reached and then starts [kRun](#page-97-6). Further calls of [ara::exec::-](#page-104-6) [DeterministicClient::WaitForActivation](#page-104-6) will not send any synchronization

76 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

before the given deadline, which is also known as the M-out-of-N (MooN) policy.

the connected [DeterministicClient](#page-126-1)s in the same domain.

on ara::com interface for request and response communication.

request, but just return when the predefined deadline that configured with [cycle-](#page-126-2)[TimeValue](#page-126-2) property is reached by the local time counter (see [\[SWS\\_EM\\_01351\]](#page-67-0)). The handling of missing deadline in the [kRun](#page-97-6) cycles for periodic activation is described

For both periodic and event-triggered activation, a set of parameters need to be defined

<span id="page-76-0"></span>**[SWS\_EM\_01320]**{DRAFT} **Number of [DeterministicClient](#page-126-1)s** dThe number of [DeterministicClient](#page-126-1)s that are connected to the [DeterministicSyncMaster](#page-13-16) shall be set during the initialization of the [DeterministicSyncMaster](#page-13-16).c*[\(RS\\_EM\\_-](#page-20-3)*

<span id="page-76-1"></span>**[SWS\_EM\_01321]**{DRAFT} **Minimum number of required synchronization requests** dThe minimum number of required synchronization requests from the connected [DeterministicClient](#page-126-1)s in the same domain shall be initialized for [Deter-](#page-13-16)

The MooN policy defines a rule for [DeterministicSyncMaster](#page-13-16) to decide when it should response to the synchronization requests for next execution cycle. N is the number of the [processes](#page-11-2) that are connected to the [DeterministicSyncMaster](#page-13-16) in the same domain ([\[SWS\\_EM\\_01320\]](#page-76-0)), and M is the minimum required synchronization requests to be received in the same domain ([\[SWS\\_EM\\_01321\]](#page-76-1)). The usage of MooN can be modified based on the requirements of the redundant execution. For example, when M requests are received (M < N), the [DeterministicSyncMas](#page-13-16)[ter](#page-13-16) may ignore the rest of the unreceived requests, and start calculating the cycle information for the next activation based on the received requests. The cycle information is encapsulated into a response message and propagated to all of the connected [DeterministicClient](#page-126-1)s. If M equals N, this means all of the requests from N [DeterministicClient](#page-126-1)s should be received before proceeding to the calculation of

Note that for the current release only MooN policy is described and the configuration

<span id="page-76-2"></span>**[SWS\_EM\_01322]**{DRAFT} **Calculation of the next cycle** d[DeterministicSync-](#page-13-16)[Master](#page-13-16) shall calculate the next activation time based on the MooN policy and the

The calculated cycle information is sent via a response message to all connected [De](#page-126-1)[terministicClient](#page-126-1)s (see [\[SWS\\_EM\\_01326\]](#page-79-2)). Based on the response message, a [DeterministicClient](#page-126-1) triggers the next execution cycle on the activation time by returning from the [ara::exec::DeterministicClient::WaitForActivation](#page-104-6)

<span id="page-76-3"></span>**[SWS\_EM\_01323]**{DRAFT} **Total [kRun](#page-97-6) loop count** dThe total number of the [kRun](#page-97-6) loops shall be set for the target [DeterministicClient](#page-126-1) during the initialization of the [DeterministicSyncMaster](#page-13-16) to indicate when a [kTerminate](#page-97-7) shall be returned from [ara::exec::DeterministicClient::WaitForActivation](#page-104-6).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

77 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

received synchronization request (see [\[SWS\\_EM\\_01325\]](#page-79-1)).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

in [\[SWS\\_EM\\_01352\]](#page-67-1).

*[00053\)](#page-20-3)*

next cycle .

call.

before the [DeterministicSyncMaster](#page-13-16) starts.

[ministicSyncMaster](#page-13-16).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

of other policies may be specified in a later release.

<span id="page-77-0"></span>**[SWS\_EM\_01324]**{DRAFT} **Infinite [kRun](#page-97-6) loop** dA setting of [kRun](#page-97-6) loop count with

The current specification of [DeterministicSyncMaster](#page-13-16) supports redundant deterministic execution in signal domain and multiple domains. The [DeterministicSync-](#page-13-16)[Master](#page-13-16) should work as a Time Slave, in order to achieve the global time stamp when it is needed for calculating and distributing the deterministic time stamps of execution cycles. The [processes](#page-11-2) implemented with [DeterministicClient](#page-126-1)s should be in the same global time domain as the [DeterministicSyncMaster](#page-13-16), so they can be

For single domain synchronization, both [DeterministicClient](#page-126-1) and [Determinis](#page-13-16)[ticSyncMaster](#page-13-16) should use the local time resource for simplicity and efficiency when acquiring the current time. The access of the local time can be achieved by calling

For multiple domain synchronization, both [DeterministicClient](#page-126-1) and [Determin](#page-13-16)[isticSyncMaster](#page-13-16) should be configured to use the same global time resource, for example GPS time. The configuration of the cross network synchronization will be

The assurance of secure access to the Time Resource should be managed by the Policy Decision Point (PDP) and Policy Enforcement Point (PEP) configurations for Time Slave and Master. For example an Access Manager may be able to grant the permission for [DeterministicSyncMaster](#page-13-16) to access the configured Time Master and Time Resource. As the [DeterministicSyncMaster](#page-13-16) exposes only ara::com and ara::tsync interfaces, access control to functions of the [DeterministicSync-](#page-13-16)

When the [process](#page-11-2) is running in the execution cycles, each cycle needs to be synchronized by calling [ara::exec::DeterministicClient::WaitForActi](#page-104-6)[vation](#page-104-6). The behaviors to synchronize the [process](#page-11-2) and the redundancies should be performed by the [DeterministicSyncMaster](#page-13-16), which can be deployed in Execution Management [process](#page-11-2), Software Lockstep [process](#page-11-2) or in a separate [process](#page-11-2). Figure [7.21](#page-78-0) shows an example of running the [DeterministicSyncMaster](#page-13-16) in a sep-

78 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

value zero shall indicate an infinite [kRun](#page-97-6) cycle count.c*[\(RS\\_EM\\_00053\)](#page-20-3)*

synchronized even if they are connected through network or gateway.

ara::core::SteadyClock or POSIX API, e.g. the std::chrono API.

[Master](#page-13-16) should be enforced using IAM for ara::com and ara::tsync.

specified in a later release.

arate [process](#page-11-2).

Note: The data type for storing the [kRun](#page-97-6) loop count is implementation specific.

<span id="page-78-0"></span>**Figure 7.21: An example deployment of [DeterministicSyncMaster](#page-13-16) in a separate pro-**

The Software Lockstep is an optional framework to ensure identical behavior of the redundantly executed [processes](#page-11-2). The Software Lockstep framework does not necessarily interact with [DeterministicSyncMaster](#page-13-16), but they can be integrated in order to simplify the control logic and reduce the communication effort over ara::com or other dedicated communication channels. For example the Software Lockstep may also need to understand the state of each execution cycle, in order to give more reasonable and trusty comparison results. Details of Software Lockstep is out of the scope of the current specification, only the possible integration architectures are briefly discussed. Figure [7.22](#page-78-1) gives examples of a Software Lockstep framework in library mode and [process](#page-11-2) mode. Details of Software Lockstep will be specified in a later release.

<span id="page-78-1"></span>**Figure 7.22: process mode (left) and library mode (right) integration**

For [process](#page-11-2) mode of Software Lockstep, the [DeterministicSyncMaster](#page-13-16) functionality can be integrated inside the Software Lockstep as a library. For library mode of Software Lockstep, it can be integrated into the [DeterministicSyncMaster](#page-13-16) [pro-](#page-11-2)

Figure [7.23](#page-79-3) and [7.24](#page-79-4) illustrates examples of the possible ways to integrate [Determin](#page-13-16)[isticSyncMaster](#page-13-16) with the Software Lockstep in [process](#page-11-2) mode and library mode for cross domain with two [DeterministicSyncMaster](#page-13-16)s. For both modes, the [De](#page-13-16)[terministicSyncMaster](#page-13-16)s should be connected via the synchronization channel for making the final decision. Whether multiple Software Lockstep instances should run in different domains is not within the scope of this concept as it depends on the deploy-

79 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ment and solution of the vendor based on the available integration possibilities.

**cess**

[cess](#page-11-2).

<span id="page-79-3"></span>**Figure 7.23: Library Mode with multiple [DeterministicSyncMaster](#page-13-16)s**

<span id="page-79-4"></span>**Figure 7.24: Process Mode with multiple [DeterministicSyncMaster](#page-13-16)s**

In this section, we specify the basic elements of the control messages, in order to run redundant deterministic execution based on platform vendor implementation and data structure. Dedicated interface(s) and data structure(s) will be specified in a later

<span id="page-79-1"></span>**[SWS\_EM\_01325]**{DRAFT} **Synchronization Request Message** dThe [ara::](#page-104-6) [exec::DeterministicClient::WaitForActivation](#page-104-6) for a [Deterministic-](#page-126-1)[Client](#page-126-1) activation shall send a synchronization request message to the connected

• **Service ID**: The Service ID of the service skeleton in [DeterministicClient](#page-126-1)

• **Instance ID**: The Instance ID of the [process](#page-11-2) that sent the synchronization re-

• **Activation timestamp of the previous cycle**: the activation of the previous cycle

• **Code of the current cycle**: the type of the current cycle is used to determine the type of next execution cycle. Possible codes are [kServiceDiscovery](#page-97-4), [kInit](#page-97-5),

• **Count of the current loop**: the number of the execution loop is used to determine when [ara::exec::DeterministicClient::WaitForActiva-](#page-104-6)

The data types of the members are implementation specific, as the interface is between

<span id="page-79-2"></span>**[SWS\_EM\_01326]**{DRAFT} **Synchronization Response Message** dA [Determin](#page-13-16)[isticSyncMaster](#page-13-16) shall send a synchronization response message to all the

80 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

A synchronization request should contain at least the following data members:

<span id="page-79-0"></span>**7.6.4.2 Synchronization Control Messages**

[DeterministicSyncMaster](#page-13-16).c*[\(RS\\_EM\\_00053\)](#page-20-3)*

quest through the service skeleton.

is used for calculate the next cycle.

[tion](#page-104-6) should return [kTerminate](#page-97-7).

two platform specific elements.

that the synchronization request was sent from.

release.

[kRun](#page-97-6).

connected [DeterministicClient](#page-126-1)s when the applied synchronization policy is

• **Service ID**: The Service ID of the service skeleton in [DeterministicSync-](#page-13-16)

• **Instance ID**: The Instance ID of the [process](#page-11-2) running the [Deterministic-](#page-13-16)[SyncMaster](#page-13-16) that sent the synchronization response through the service skele-

• **Activation timestamp for the next cycle**: The calculated activation timestamp

• **Code of the next cycle**: The determined code of the next cycle. Possible values are [kRun](#page-97-6), [kServiceDiscovery](#page-97-4), and [kTerminate](#page-97-7). A [kSer](#page-97-4)[viceDiscovery](#page-97-4) code is returned when a service modification is necessary (see [\[SWS\\_EM\\_01304\]](#page-66-2)). The code [kTerminate](#page-97-7) is returned when the total [kRun](#page-97-6) loop count is reached or the termination is requested by Execution Management (see

<span id="page-80-0"></span>**[SWS\_EM\_01327]**{DRAFT} **Return of the wait point API** dA [ara::exec::Deter](#page-104-6)[ministicClient::WaitForActivation](#page-104-6) call shall not return until the local time counter reaches the activation timestamp that was sent with the response message of

81 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

A synchronization response should contain at least the following data members:

[Master](#page-13-16) that the synchronization response was sent from.

the synchronization for the next [kRun](#page-97-6) cycle.c*[\(RS\\_EM\\_00053\)](#page-20-3)*

matched.c*[\(RS\\_EM\\_00053\)](#page-20-3)*

of the next execution cycle.

[\[SWS\\_EM\\_01404\]](#page-32-2)).

ton.

Despite the correct behavior of a particular [Adaptive Application](#page-13-4) in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [\[RS\\_EM\\_00002\]](#page-19-16). As [AUTOSAR Adaptive Platform](#page-13-3) also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key property to

However, [AUTOSAR Adaptive Platform](#page-13-3) cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly

In addition, it is important to consider that [Execution Management](#page-12-0) is only responsible for the correct configuration of the [Machine](#page-13-6). However, enforcing the associated restrictions is usually done by either the [Operating System](#page-13-2) or another [Applica-](#page-13-1)

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to [Modelled Processes](#page-11-3).

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the [Modelled Processes](#page-11-3) need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the pre-integration stage of the [Execution Manifest](#page-12-8)) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific

82 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-81-0"></span>**7.7 Resource Limitation**

depends on the used Operating System.

[tion](#page-13-1) like the Persistency service.

<span id="page-81-1"></span>**7.7.1 Resource Configuration**

out of scope for this specification.

• Application Developer

• CPU time

The resources considered in this specification are:

• RAM (e.g. for code, data, thread stacks, heap)

Running state and perform its basic functionality.

ceeded at any time, otherwise an error can be assumed.

task, e.g. cycle time, will usually also be configured here.

The following stakeholders are involved in resource management:

maintain.

However, the exact requirements may depend on the specific use case, e.g.

might vary within a range.

to be considered here.

context.

• Integrator

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the [Modelled Processes](#page-11-3) to be configured. The integrator should assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-12-5) configuration, see section [7.5.](#page-43-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running [Modelled Processes](#page-11-3), assuming they are actually used

**–** Assignment of resource criticality to [Modelled Processes](#page-11-3), depending on

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of [processes](#page-11-2) with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical [processes](#page-11-2) might not. For details see section

**–** If the summarized maximum RAM needs of all [processes](#page-11-2), which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical [processes](#page-11-2) cannot just be removed without compromising the [process](#page-11-2). However, it should be ensured that [processes](#page-11-2) with high criticality have ready access to their maximum resources at any time, while lower criticality [processes](#page-11-2) need to share the remaining resources. For details see [7.7.3.4.](#page-86-0)

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a [ResourceGroup](#page-131-2). It may have several properties configured

83 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

by the [Modelled Processes](#page-11-3), several steps have to be considered:

safety and functional requirements.

group of [processes](#page-11-2).

[7.7.3.1.](#page-84-1)

to enable restricting [Applications](#page-13-1) running in the group. Subsequently, each [Mod](#page-11-3)[elled Process](#page-11-3) is required to belong to a [ResourceGroup](#page-131-2), clarifying how the [Ap-](#page-13-1)

<span id="page-83-1"></span>**[SWS\_EM\_02102]**{DRAFT} **Memory control** d[Execution Management](#page-12-0) shall configure the maximum amount of RAM available globally for all [processes](#page-11-2) belonging to each [ResourceGroup](#page-131-2) when defined in the configuration, before loading a [process](#page-11-2)

If a [ResourceGroup](#page-131-2) does not have a configured RAM limit, then the [processes](#page-11-2) are

<span id="page-83-2"></span>**[SWS\_EM\_02103]**{DRAFT} **CPU usage control** d[Execution Management](#page-12-0) shall configure the maximum amount of CPU time available globally for all [processes](#page-11-2) belonging to each [ResourceGroup](#page-131-2) when defined in the configuration, before loading a

If [ResourceGroup](#page-131-2) does not have a configured CPU usage limit, then the processes

As far as technically possible, the resources which are actually used by a [process](#page-11-2) should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.7.3.1.](#page-84-1) For RAM monitoring see [7.7.3.4.](#page-86-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

• Detection of misbehavior of the monitored [process](#page-11-2) to initiate appropriate [Re](#page-13-17)[covery Action](#page-13-17)s, like [process](#page-11-2) restart or state change, to maintain the pro-

• Protection of other parts of the system by isolating the erroneous [processes](#page-11-2)

• The resource limit violation or deadline miss is considered a failure and [Recov](#page-13-17)[ery Action](#page-13-17)s may need to be initiated. Therefore the specific violation gets reported to the [State Management](#page-12-5), which then starts [Recovery Action](#page-13-17)s which have been configured beforehand. This will be the standard option for

For [processes](#page-11-2) which are attempting to exceed their configured maximum resource

84 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

[plication](#page-13-1) will be constrained at the system level.

[process](#page-11-2) from this [ResourceGroup](#page-131-2).c*[\(RS\\_EM\\_00005\)](#page-19-17)*

are provided by [Platform Health Management](#page-13-9).

Resource monitoring can serve several purposes, e.g.

vided functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

needs (see [7.7.1\)](#page-81-1), one of the following alternatives is valid:

deterministic subsystems (see [7.6.1\)](#page-60-1).

from this [ResourceGroup](#page-131-2).c*[\(RS\\_EM\\_00005\)](#page-19-17)*

only bound by their implicit memory limit.

<span id="page-83-0"></span>**7.7.2 Resource Monitoring**

• For [Modelled Processes](#page-11-3) without hard deadlines, resource violations sometimes can be mitigated without dedicated error [Recovery Action](#page-13-17)s, e.g. by

• If the OS provides a way to limit resource consumption of a [process](#page-11-2) or a group of [processes](#page-11-2) by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed [processes](#page-11-2). When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a process by its threads. Generally speaking, [Operat](#page-13-2)[ing System](#page-13-2)s use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

<span id="page-84-3"></span>**[SWS\_EM\_02104] Core affinity** d[Execution Management](#page-12-0) shall configure the Core affinity of the [process](#page-11-2) initial thread restricting it to a sub-set of cores in the system.c

Requirement [\[SWS\\_EM\\_02104\]](#page-84-3) permits the initial thread (the "main" thread of the process) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the [Operating System](#page-13-2) the sub-set could be a single core. If the [Operating](#page-13-2) [System](#page-13-2) does not support binding to specific cores then the only supported sub-set is

85 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

interrupting execution and continue at a later point in time.

[AUTOSAR Adaptive Platform](#page-13-3).

maximum resource needs are guaranteed.

<span id="page-84-1"></span>**7.7.3.1 CPU Usage**

<span id="page-84-2"></span>**7.7.3.2 Core Affinity**

the entire set of cores.

*[\(RS\\_EM\\_00008\)](#page-19-18)*

<span id="page-84-0"></span>**7.7.3 Application-level Resource Configuration**

can be configured by [Execution Management](#page-12-0).

Currently available POSIX-compliant [Operating System](#page-13-2)s offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the [AUTOSAR](#page-13-3) [Adaptive Platform](#page-13-3) to enforce a particular scheduling strategy for an entire pro-

<span id="page-85-1"></span>**[SWS\_EM\_01014] Scheduling policy** d[Execution Management](#page-12-0) shall support the configuration of the scheduling policy when launching a [process](#page-11-2), based on informa-

For the detailed definitions of these policies, refer to [\[13\]](#page-14-14). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It should not be assumed that the scheduling behavior is compatible between different [AUTOSAR Adaptive Platform](#page-13-3) implementations, except that it is

<span id="page-85-3"></span>• **[SWS\_EM\_01041] Scheduling FIFO** d[Execution Management](#page-12-0) shall be able to configure FIFO scheduling using policy SCHED\_FIFO.c*[\(RS\\_EM\\_00002\)](#page-19-16)*

<span id="page-85-4"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin** d[Execution Management](#page-12-0) shall be able to configure round-robin scheduling using policy SCHED\_RR.c*[\(RS\\_EM\\_-](#page-19-16)*

<span id="page-85-5"></span>• **[SWS\_EM\_01043] Scheduling Other** d[Execution Management](#page-12-0) shall be able to configure non real-time scheduling using policy SCHED\_OTHER.c*[\(RS\\_EM\\_-](#page-19-16)*

Note that the Scheduling Policies specified here are the minimal set. Depending on the

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. While the aim is to limit CPU time for a process, schedul-

Note that while [Execution Management](#page-12-0) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the [process](#page-11-2) itself

<span id="page-85-2"></span>**[SWS\_EM\_01015] Scheduling priority** d[Execution Management](#page-12-0) shall support the configuration of a scheduling priority when launching a [process](#page-11-2), based on information

86 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

be configured individually, depending on the chosen OS.

tion provided by the [Execution Manifest](#page-12-8).c*[\(RS\\_EM\\_00002\)](#page-19-16)*

a non real-time scheduling policy in a given implementation.

OS there may be more Scheduling Policies configurable.

provided by the [Execution Manifest](#page-12-8).c*[\(RS\\_EM\\_00002\)](#page-19-16)*

<span id="page-85-0"></span>**7.7.3.3 Scheduling**

cess, but only for its first thread.

*[00002\)](#page-19-16)*

*[00002\)](#page-19-16)*

ing policies apply to threads.

to properly configure secondary threads.

The available priority range and actual meaning of the scheduling priority depends on the selected scheduling policy, see [constr\_1692], [TPS\_MANI\_01061] and [TPS\_-

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as error, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

To guarantee Full Determinism for the entire system, it is important to ensure Freedom

<span id="page-86-1"></span>**[SWS\_EM\_02106] ResourceGroup assignment** d[Execution Management](#page-12-0) shall configure the [process](#page-11-2) according to its [ResourceGroup](#page-131-2) membership.c*[\(RS\\_EM\\_-](#page-19-17)*

To render a function, a [process](#page-11-2) requires the availability of some amount of memory for its usage (mainly code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and

While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a range of memory that was previously unused should now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the [process](#page-11-2) under scope, to make it available to

[Execution Management](#page-12-0) should ensure that the entire memory range that deterministic [processes](#page-11-2) may be using is available at the start and for the whole duration of the

87 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of processes cannot adversely affect the behavior of other processes.

From Interference, which the [ResourceGroup](#page-131-2) contribute to ensure.

provide them to other [processes](#page-11-2) when the memory is no longer used.

other [processes](#page-11-2). This is detrimental to an overall system determinism.

MANI\_01188] in [\[4\]](#page-14-5).

*[00005\)](#page-19-17)*

**7.7.3.3.1 Resource Management**

deterministic and best-effort subsystems.

<span id="page-86-0"></span>**7.7.3.4 Memory Budget and Monitoring**

respective [process](#page-11-2) execution.

where monitoring is a voluntary, configured property.

Applications not configured to be deterministic may be mapped on-demand.

some properties may need to be defined for each [process](#page-11-2).

malloc()/free() and new/delete.

as well as creating new threads.

<span id="page-87-0"></span>**7.7.3.5 Working Folder**

object without any file system semantics implied.

*[EM\\_00005\)](#page-19-17)*

*[EM\\_00005\)](#page-19-17)*

figure the Maximum heap usage for the [process](#page-11-2).c*[\(RS\\_EM\\_00005\)](#page-19-17)*

In order to provide sufficient memory at the beginning of the execution of a [process](#page-11-2),

<span id="page-87-1"></span>**[SWS\_EM\_02107]**{DRAFT} **Maximum heap** d[Execution Management](#page-12-0) shall con-

Heap memory is used for dynamic memory allocation inside a [process](#page-11-2) e.g. through

<span id="page-87-2"></span>**[SWS\_EM\_02108]**{DRAFT} **Maximum system memory usage** d[Execution Man](#page-12-0)[agement](#page-12-0) shall configure the Maximum system memory usage of the [process](#page-11-2).c*[\(RS\\_-](#page-19-17)*

System memory can be used to create extra resources like file handles or semaphores,

<span id="page-87-3"></span>**[SWS\_EM\_02109]**{DRAFT} **process pre-mapping** d[Execution Management](#page-12-0) shall pre-map a [process](#page-11-2) if required by the corresponding [Execution Manifest](#page-12-8).c*[\(RS\\_-](#page-19-17)*

Fully pre-mapping a [Modelled Process](#page-11-3) ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This helps providing Time Determinism during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be

The working folder of a process is not defined by configuration but rather is deliberately left as an implementation-specific element. The required PSE51 POSIX profile does not define that an (Adaptive) [Application](#page-13-1) may use the path or file argument for any function using a file pathname (e.g., open), instead only to specify the name of the

88 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

corrupted and part of the [Modelled Process](#page-11-3) may not be loadable anymore.

The method of coping with faults within a large-scale software system is termed fault

This section provides context to the application of fault tolerance concepts with respect to Execution Management and perspective on how this contributes in overall plat-

Platform-wide Service Oriented Architecture fault tolerance aspects are outside the

Execution Management has a crucial influence on overall system behavior of the

The effect of erroneous functionality, within Execution Management can have very different severity depending on operational mode and fault type. For example, a fault identified by Execution Management may have a local effect, influencing an inde-

It is therefore necessary not to specify only correct behavior but also to introduce alter-

Such mechanisms address a broad spectrum of concerns that emerge during Ma-

The AUTOSAR Adaptive Platform architecture is composed of two levels; Application and Platform Instance. The Application level constitutes cooperative Applications intended to satisfy overall system's needs and objectives and represents a service level in vehicle context. The Platform Instance level as a reusable asset providing basic capabilities and platform level services. Fault tolerance within

The main threats which leading to incorrect behavior of software - whether Application or Platform Instance - is the presence of systematic defects or faults i.e. those incorporated during design phase and remaining dormant untill deployment. Other sources of faults include physical faults, e.g. random hardware failures, that

89 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Execution Management is therefore required to handle both levels.

pendent process only, or may become a root cause for a Machine wide failures.

The model adopted for Execution Management is outlined in [\[14\]](#page-14-15).

scope of this document and are not further addressed.

<span id="page-88-0"></span>**7.8 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

AUTOSAR Adaptive Platform.

native behavior in case of deviations.

<span id="page-88-3"></span>**7.8.3 Threat Model**

chine and process Life Cycle Management.

<span id="page-88-1"></span>**7.8.1 Introduction**

tolerance.

<span id="page-88-2"></span>**7.8.2 Scope**

might influence resource allocation and correct execution, and interraction faults which

**Figure 7.25: General Fault Tolerance scheme.**

From the perspective of Execution Management, fault activation occures when resulting Function Group State or combination of such is requested. Due to the different nature of faults, these can lead to various types of deviations from expected functional behavior and finally result in erroneous system functionality either in terms

In general, the implementation of fault tolerance mechanism is based on two consistent steps - Error Detection and subsequent Error Recovery. The major focus of Error Detection during Design Phase activities and thus the focus of Fault Tolerance in this specification is on the analysis of potential Failure Modes and the consequent error detection mechanisms that should later be incorporated into the

In contrast, Error Recovery consists of actions that should be taken in order to restore the system's state where the system can once again perform correct service delivery. Binding of Error Detection and Recovery Actions should be a subject

**Remark:**The remainder of this section is the subject for elaboration for the next release of this specification. Provision for fault-tolerance mechanisms will consider possible faults, how they can lead to errors within Execution Management and the mecha-

From System design point of view it is useful to have an [Execution Management](#page-12-0)/OS internal Unrecoverable State, which can be entered by [Execution Management](#page-12-0) when it has no other course of action. The Unrecoverable State is only triggered by

<span id="page-89-1"></span>**[SWS\_EM\_02032]**{DRAFT} **On entry to the Unrecoverable State,** d[Execution](#page-12-0)

<span id="page-89-2"></span>**[SWS\_EM\_02033]**{DRAFT} **After execution of the pre-cleanup action,** dall [pro](#page-11-2)[cesses](#page-11-2) managed by [Execution Management](#page-12-0) shall be shutdown.c*[\(RS\\_EM\\_00150\)](#page-21-5)*

90 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

can be a source for incorrect state transition requests.

of correct computational results or timing response.

nisms that are introduced to ensure error detection.

<span id="page-89-0"></span>**7.8.4 Execution Management internal Error handling**

[Management](#page-12-0) shall invoke a pre-cleanup action.c*[\(RS\\_EM\\_00150\)](#page-21-5)*

of platform wide fault tolerance model.

[Execution Management](#page-12-0).

implementation.

<span id="page-90-0"></span>**[SWS\_EM\_02034]**{DRAFT} **After all [processes](#page-11-2) managed by [Execution Man-](#page-12-0)**

The mechanism for invoking pre- and post-cleanup function is Platfom specific. There

91 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**[agement](#page-12-0) terminated,** da post-cleanup action shall be called.c*[\(RS\\_EM\\_00150\)](#page-21-5)*

is no requirement on which actions should be taken at each stage.

From a security perspective, it is essential that all software executed on the Adaptive Platform is trusted, i.e. the integrity and authenticity of the software is ensured. [Execution Management](#page-12-0) - as the entity responsible for [process](#page-11-2) creation - shall

A key requirement for a trusted Adaptive Platform is a Trust Anchor on the [Machine](#page-13-6) that is authentic by definition (hence that alternative name, "root of trust"). A Trust Anchor is often realized as a public key stored in a secure environment, e.g. in nonmodifiable persistent memory or in an HSM. The trust has to be passed to [Execution](#page-12-0) [Management](#page-12-0) by appropriate means, e.g. by a chain of trust. If the [Machine](#page-13-6) does not

exhibit a Trust Anchor, it cannot be ensured that the Adaptive Platform is trusted.

<span id="page-91-2"></span>**[SWS\_EM\_02299] Availability of a Trust Anchor** dIf there is no Trust Anchor available on the [Machine](#page-13-6), the following requirements may be ignored: [\[SWS\\_EM\\_02300\]](#page-91-3), [\[SWS\\_EM\\_02301\]](#page-91-4), [\[SWS\\_EM\\_02302\]](#page-91-5), [\[SWS\\_EM\\_02303\]](#page-91-6), [\[SWS\\_EM\\_02304\]](#page-92-0), [\[SWS\\_EM\\_02305\]](#page-93-1), [\[SWS\\_EM\\_02306\]](#page-93-2), [\[SWS\\_EM\\_02307\]](#page-94-0), [\[SWS\\_EM\\_02308\]](#page-94-1),

There are many ways to verify the integrity and authenticity of the Adaptive Platform.

• Verification of individual [Executables](#page-11-1) and data files, e.g. using OS-

• Verification of individual memory pages upon being loaded, e.g. using OS-

<span id="page-91-3"></span>**[SWS\_EM\_02300] Integrity and Authenticity of processed [Machine Manifest](#page-12-6)** [d](#page-12-0) [Execution Management](#page-12-0) shall ensure that the integrity and authenticity of the pro-

<span id="page-91-4"></span>**[SWS\_EM\_02301] Integrity and Authenticity of each [Executable](#page-11-1)** d[Execution](#page-12-0) [Management](#page-12-0) shall ensure that for every [process](#page-11-2) that is about to be started, the integrity and authenticity of the [Executable](#page-11-1) itself are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-91-5"></span>**[SWS\_EM\_02302] Integrity and Authenticity of shared objects** d[Execution Man](#page-12-0)[agement](#page-12-0) shall ensure that for every [process](#page-11-2) that is about to be started, the integrity

<span id="page-91-6"></span>**[SWS\_EM\_02303] Integrity and Authenticity of processed [Execution Mani](#page-12-8)[fests](#page-12-8)** d[Execution Management](#page-12-0) shall ensure that for every [process](#page-11-2) that is about to be started, the integrity and authenticity of its corresponding processed [Execution](#page-12-8)

92 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and authenticity of each related shared object are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

A [Trusted Platform](#page-13-10) can be realized e.g. (but not limited to) by

• Verification of the complete Ramdisk by the Bootloader

functionalities or a trusted third-party process

functionalities or a trusted third-party process

[Manifests](#page-12-8) are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

cessed [Machine Manifest](#page-12-6) are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-91-0"></span>**7.9 Security**

take over this task.

<span id="page-91-1"></span>**7.9.1 Trusted Platform**

[\[SWS\\_EM\\_02309\]](#page-94-2).c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-92-0"></span>**[SWS\_EM\_02304] Integrity and Authenticity of processed [Service Instance](#page-13-12) [Manifests](#page-13-12)** d[Execution Management](#page-12-0) shall ensure that for every [process](#page-11-2) that is about to be started, the integrity and authenticity of its corresponding processed [Ser-](#page-13-12)

• [Executables](#page-11-1): Modifying the Executable itself allows an attacker to execute ar-

• Manifests: [Machine Manifests](#page-12-6), [Execution Manifests](#page-12-8) and [Service](#page-13-12) [Instance Manifests](#page-13-12) describe what and how something should be executed

• Shared Objects: Shared objects contain [Executable](#page-11-1) code that is executed within the context of the [process](#page-11-2). A modified shared object could consequently

In order to establish a [Trusted Platform](#page-13-10), it must be ensured that only trusted software is launched. Therefore, a system designer has to ensure that [Execution Man](#page-12-0)[agement](#page-12-0) is started authentically. For instance, this could be realized by a chain of trust

[Execution Management](#page-12-0) in turn shall ensure that all [Executable](#page-11-1) code on the Adaptive Platform is authenticated before being executed. The complete authenticated

93 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

From a security perspective, the rationale for choosing these items is as follows:

and are thus an obvious attack vector on the Adaptive Platform;

[vice Instance Manifests](#page-13-12) are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

bitrary code on the machine;

be used to compromise the system.

as described in [\[15\]](#page-15-1).

start-up sequence looks like this:

Trust Anchor authenticates and starts Bootloader

Bootloader authenticates and starts OS

OS authenticates and starts Execution Management

Execution Management authenticates the Processed Manifests, reads them and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

After successful authentication of Execution Manifest and Application Executables, processes of Application Executables are instantiated based on the startup order.

**Figure 7.26: Authenticated start-up sequence**

The integrity and authenticity of persistent data stored by applications is not considered here. The [Functional Cluster](#page-13-7) Persistency takes care of the integrity of this data.

If the integrity and authenticity has been verified successfully, the system shall continue with its regular start-up process. If the integrity and authenticity check has failed, however, [Execution Management](#page-12-0) shall offer a configuration option on how to proceed

<span id="page-93-1"></span>**[SWS\_EM\_02305] Failed authenticity checks** d[Execution Management](#page-12-0) shall offer two modes for handling failed authenticity checks: Monitoring Mode and Strict

The configuration of the two modes is done via the [Machine Manifest](#page-12-6). The configuration option shall only be processed after the integrity and authenticity of the [Machine](#page-12-6)

<span id="page-93-2"></span>**[SWS\_EM\_02306]**{DRAFT} **Machine Manifest** d[Execution Management](#page-12-0) shall stop the start-up sequence of the Adaptive Platform if the integrity or authenticity check

94 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of the processed [Machine Manifest](#page-12-6) has failed.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-93-0"></span>**7.9.1.1 Handling of failed authenticity checks**

with the start-up process.

Mode.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

[Manifest](#page-12-6) have been verified.

In Monitoring Mode, the integrity and authenticity checks are performed, but the startup process is not affected. Hence, the Adaptive Platform starts up even if the file

Monitoring Mode is useful when the integrator wants the system to keep running, even if the platform is not considered trusted. In this case, the integrator might use additional measures outside the scope of Adaptive AUTOSAR, like e.g. restricted key access

Monitoring Mode is also useful during development phase, when frequent changes on the Adaptive Platform are performed and keeping the authentication tag (e.g. signa-

In Strict Mode, the Adaptive Platform ensures that no [processes](#page-11-2) are executed, where the integrity and authenticity of the corresponding [Executable](#page-11-1), manifests or linked

<span id="page-94-0"></span>**[SWS\_EM\_02307]**{DRAFT} **Strict Mode - Execution manifest** dIn Strict Mode, [Ex](#page-12-0)[ecution Management](#page-12-0) shall not initiate the execution of an Executable if the integrity or authenticity check of the corresponding processed [Execution Manifest](#page-12-8) has

<span id="page-94-1"></span>**[SWS\_EM\_02308]**{DRAFT} **Strict Mode - Service Instance manifests** dIn Strict Mode, [Execution Management](#page-12-0) shall not initiate the execution of an Executable if the integrity or authenticity check of at least one of the corresponding processed [Ser-](#page-13-12)

<span id="page-94-2"></span>**[SWS\_EM\_02309]**{DRAFT} **Strict Mode - Executables** dIn Strict Mode, [Execution](#page-12-0) [Management](#page-12-0) shall execute code only if its integrity and authenticity check was suc-

Executable code can be provided by executables, but also by shared objects that are

Example: Consider an Adaptive Platform in Strict Mode. [Execution Management](#page-12-0) has started several [Executables](#page-11-1) after successfully verifying the integrity and authenticity of the [Executable](#page-11-1), its related shared objects and its processed [Execution](#page-12-8) [Manifest](#page-12-8). Now, [Execution Management](#page-12-0) wants to start another [Executable](#page-11-1), where the authenticity check has failed. [Execution Management](#page-12-0) does not launch this [Executable](#page-11-1), because it is not trusted. The other [Executables](#page-11-1) that passed the authenticity check may however continue to run. When [Execution Management](#page-12-0) attempts to start another [Executable](#page-11-1) it can be started as long as all authenticity checks

95 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[vice Instance Manifests](#page-13-12) has failed.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

**7.9.1.1.1 Monitoring Mode**

system has been compromised.

tures) valid is a tedious task.

**7.9.1.1.2 Strict Mode**

library could not be verified.

failed.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

cessful.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

linked by the executable.

are passed.

when using an HSM that supports this feature.

<span id="page-95-0"></span>**7.9.2 Identity and Access Management**

lookup and enforce permissions accordingly.

operating system and [Execution Management](#page-12-0).

[process](#page-11-2) during [process](#page-11-2) creation.c*[\(RS\\_EM\\_00111\)](#page-21-6)*

identifier, a cryptographic token, user ID, etc.

defined.

Following the "Principle of Least Privilege", Identity and Access Management (IAM) was introduced in the Adaptive Platform. IAM allows to assign a minimal set of permissions to access public Functional Cluster Interfaces to [Modelled Processes](#page-11-3). Hence, [Modelled Processes](#page-11-3) have to be identifiable during runtime in order to

[Execution Management](#page-12-0) starts [processes](#page-11-2) based on [Modelled Processes](#page-11-3). Hence [Execution Management](#page-12-0) is able to maintain the association between the two. [Execution Management](#page-12-0) supports IAM by revealing information about this association. This allows IAM to authenticate processes during runtime with the help of the

<span id="page-95-1"></span>**[SWS\_EM\_02400]**{DRAFT} **Properties of IAM-configuration assigned to processes** d[Execution Management](#page-12-0) shall associate [Modelled Process](#page-11-3) identity with

The form of identity is implementation specifc but could, for example, be the process

Based on implementation requirements, [Execution Management](#page-12-0) may expose interfaces that allow IAM to retrieve information about the association between [process](#page-11-2) and [Modelled Process](#page-11-3) identity. The exact form of this interface is implementation

96 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-96-7"></span><span id="page-96-4"></span>Management, it reports ExecutionState kRunning.

services(this must be the only occasion for

performing service registering)

<span id="page-96-0"></span>**8 API specification**

<span id="page-96-1"></span>**8.1 Type Definitions**

*Kind:* enumeration *Symbol:* ExecutionState *Scope:* namespace ara::exec

*Syntax:* enum class ExecutionState : uint8\_t {...};

*Header file:* #include "ara/exec/execution\_client.h"

until [kRunning](#page-96-4) will be reported by it.

<span id="page-96-3"></span>**8.1.2 ActivationReturnType**

*Kind:* enumeration *Symbol:* ActivationReturnType *Scope:* namespace ara::exec

*Underlying type:* std::uint32\_t

<span id="page-96-5"></span>**[SWS\_EM\_02201]** d

*Values:* kRunning= 0 After a Process has been started by Execution

Please note that ExecutionState includes only states reportable by the [process](#page-11-2) to [Execution Management](#page-12-0) and therefore does not include enumerations e.g. the "Initializing" state mentioned in figure [7.3](#page-29-3) and [7.11,](#page-51-1) which are an implied states for [Exe](#page-12-0)[cution Management](#page-12-0). The Initializing state starts when [process](#page-11-2) is first scheduled (so no code executed yet) and ends when [kRunning](#page-96-4) is reported ([\[SWS\\_EM\\_01004\]](#page-32-6)). The Terminating state starts when termination is requested by [Execution Manage](#page-12-0)[ment](#page-12-0) and ends when the [process](#page-11-2) terminates ([\[SWS\\_EM\\_01404\]](#page-32-2)). For the reasons mentioned, [Execution Management](#page-12-0) assumes that [process](#page-11-2) is in initializing state

*Description:* Defines the internal states of a Process (see 7.3.1). Scoped Enumeration of uint8\_t .

*Syntax:* enum class ActivationReturnType : std::uint32\_t {...};

*Values:* kRegisterServices= 0 application shall register communication

<span id="page-96-9"></span><span id="page-96-8"></span>5

97 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Underlying type:* uint8\_t

<span id="page-96-2"></span>**8.1.1 ExecutionState**

<span id="page-96-6"></span>**[SWS\_EM\_02000]** d

c*[\(RS\\_EM\\_00103\)](#page-21-3)*

discovery (this must be the only occasion for

performing service discovery)

<span id="page-97-4"></span>4

<span id="page-97-7"></span><span id="page-97-6"></span>kTerminate= 4 application shall terminate

*Description:* Defines the return codes for WaitForNextActivation operations. Scoped Enumeration of uint8\_t .

*Syntax:* enum class ActivationTimeStampReturnType : uint8\_t {...};

*Description:* Defines the return codes for "get activation timestamp" operations. Scoped Enumeration of

*Syntax:* using TimeStamp = std::chrono::time\_point<ara::core::SteadyClock>;

98 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kNotAvailable= 1 –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-97-0"></span>**8.1.3 ActivationTimeStampReturnType**

*Symbol:* ActivationTimeStampReturnType

*Values:* kSuccess= 0 –

*Header file:* #include "ara/exec/deterministic\_client.h"

uint8\_t .

<span id="page-97-1"></span>**8.1.4 DeterministicClient::TimeStamp**

*Scope:* class ara::exec::DeterministicClient

*Derived from:* std::chrono::time\_point<ara::core::SteadyClock>

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Time stamp of deterministic cycles .

<span id="page-97-2"></span>**[SWS\_EM\_02203]**{DRAFT} d

*Kind:* type alias *Symbol:* TimeStamp

c*[\(RS\\_EM\\_00052,](#page-20-2) [RS\\_EM\\_00053\)](#page-20-3)*

<span id="page-97-3"></span>**[SWS\_EM\_02202]**{OBSOLETE} d

*Scope:* namespace ara::exec

*Kind:* enumeration

*Underlying type:* uint8\_t

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

kServiceDiscovery= 1 application shall do communication service

<span id="page-97-5"></span>kInit= 2 application shall initialize its internal data structures (once) kRun= 3 application shall perform its normal operation

<span id="page-98-0"></span>**8.1.5 ExecutionError**

<span id="page-98-4"></span>**[SWS\_EM\_02541]**{DRAFT} d

*Kind:* type alias *Symbol:* ExecutionError *Scope:* namespace ara::exec

*Derived from:* std::uint32\_t

c*[\(RS\\_EM\\_00101,](#page-20-1) [RS\\_AP\\_00122\)](#page-18-12)*

<span id="page-98-1"></span>**8.1.6 ExecutionErrorEvent**

<span id="page-98-3"></span>**[SWS\_EM\_02544]**{DRAFT} d

<span id="page-98-5"></span>**[SWS\_EM\_02545]**{DRAFT} d

*Type:* ExecutionError

c*[\(RS\\_EM\\_00101,](#page-20-1) [RS\\_AP\\_00124\)](#page-18-6)*

*Kind:* variable *Symbol:* executionError

*Symbol:* ExecutionErrorEvent *Scope:* namespace ara::exec

*Kind:* struct

*Syntax:* using ExecutionError = std::uint32\_t; *Header file:* #include "ara/exec/execution\_error\_event.h"

*Syntax:* struct ExecutionErrorEvent final {...};

*Description:* Represents an execution error event which happens in a Function Group.

*Description:* The execution error of the Process which unexpectedly terminated. .

c*[\(RS\\_EM\\_00101,](#page-20-1) [RS\\_AP\\_00116,](#page-18-4) [RS\\_AP\\_00122,](#page-18-12) [RS\\_AP\\_00124,](#page-18-6) [RS\\_AP\\_00140\)](#page-19-9)*

99 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Header file:* #include "ara/exec/execution\_error\_event.h"

<span id="page-98-2"></span>**8.1.6.1 ExecutionErrorEvent::executionError**

*Scope:* struct ara::exec::ExecutionErrorEvent

*Syntax:* ExecutionError executionError; *Header file:* #include "ara/exec/execution\_error\_event.h"

*Description:* Represents the execution error.

<span id="page-99-0"></span>**8.1.6.2 ExecutionErrorEvent::functionGroup**

*Scope:* struct ara::exec::ExecutionErrorEvent

*Syntax:* FunctionGroup functionGroup; *Header file:* #include "ara/exec/execution\_error\_event.h" *Description:* The function group in which the error occurred. .

The Execution State API provides the functionality for a [process](#page-11-2) to report its state to

5

100 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-99-4"></span>**[SWS\_EM\_02546]**{DRAFT} d

*Type:* FunctionGroup

c*[\(RS\\_EM\\_00101,](#page-20-1) [RS\\_AP\\_00124\)](#page-18-6)*

<span id="page-99-1"></span>**8.2 Class Definitions**

<span id="page-99-2"></span>**8.2.1 ExecutionClient class**

the [Execution Management](#page-12-0).

*Symbol:* ExecutionClient *Scope:* namespace ara::exec

*Syntax:* class ExecutionClient final {...};

*Description:* Class to implement operations on Execution Client. .

*Header file:* #include "ara/exec/execution\_client.h"

<span id="page-99-3"></span>**8.2.1.1 ExecutionClient::ExecutionClient**

*Scope:* class ara::exec::ExecutionClient *Syntax:* ExecutionClient () noexcept;

<span id="page-99-5"></span>**[SWS\_EM\_02001]** d

c*[\(RS\\_EM\\_00103\)](#page-21-3)*

<span id="page-99-6"></span>**[SWS\_EM\_02030]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ExecutionClient()

*Kind:* class

*Kind:* variable *Symbol:* functionGroup

<span id="page-100-4"></span>an ErrorCode containing either one of the specified

Communication error between Application and Execution Management, e.g. unable to report state

errors or a void-value.

for Non-reporting Process.

4

channel (e.g. POSIX FIFO) for reporting the Execution State. Each Process shall create an

*Notes:* Constructor for ExecutionClient which opens the Execution Management communication

*Syntax:* ara::core::Result<void> ReportExecutionState (ExecutionState state)

*Return value:* ara::core::Result< void > An instance of ara::core::Result. The instance holds

101 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Parameters (in):* state Value of the Execution State

*Errors:* ara::exec::ExecErrc::kGeneralError if some unspecified error occurred

*Description:* Interface for a Process to report its internal state to Execution Management.

ara::exec::ExecErrc::kCommunication

instance of this class to report its state

*Header file:* #include "ara/exec/execution\_client.h"

<span id="page-100-0"></span>**8.2.1.2 ExecutionClient::~ExecutionClient**

*Scope:* class ara::exec::ExecutionClient *Syntax:* ~ExecutionClient () noexcept;

*Header file:* #include "ara/exec/execution\_client.h" *Description:* Destructor of the Execution Client instance. .

<span id="page-100-1"></span>**8.2.1.3 ExecutionClient::ReportExecutionState**

*Symbol:* ReportExecutionState(ExecutionState state)

const noexcept;

*Scope:* class ara::exec::ExecutionClient

Error

*Header file:* #include "ara/exec/execution\_client.h"

c*[\(RS\\_EM\\_00103\)](#page-21-3)*

<span id="page-100-2"></span>**[SWS\_EM\_02002]** d

c*[\(RS\\_EM\\_00103\)](#page-21-3)*

<span id="page-100-3"></span>**[SWS\_EM\_02003]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00103\)](#page-21-3)*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~ExecutionClient()

*Description:* Constructor that creates the Execution Client. .

<span id="page-101-5"></span>**[SWS\_EM\_01403] Reporting Non-reporting Process** d[ara::exec::Execution-](#page-100-4)[Client::ReportExecutionState](#page-100-4) shall return error [kCommunicationError](#page-120-9)

The WorkerRunnable class provides a base-class defining the expected interface for

*Template param:* typename ValueType Value type of Container passed to Deterministic

*Syntax:* virtual void Run (ValueType &element, ara::exec::WorkerThread &t)=0;

The WorkerThread class provides class defining the expected interface for [Deter](#page-126-1)[ministicClient](#page-126-1) worker threads, in particular, access to deterministic random num-

102 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

t Reference to worker thread (for random numbers)

*Parameters (in):* element Reference to container element

<span id="page-101-6"></span>Client::RunWorkerPool

when invoked by a [Non-reporting Process](#page-11-5).c*[\(RS\\_EM\\_00103\)](#page-21-3)*

<span id="page-101-7"></span>class WorkerRunnable {...};

*Symbol:* Run(ValueType &element, ara::exec::WorkerThread &t)

*Scope:* class ara::exec::WorkerRunnable

*Header file:* #include "ara/exec/worker\_runnable.h" *Description:* Deterministic client worker runnable.

*Description:* Base-class for implementation of worker runnable for Deterministic Client.

<span id="page-101-0"></span>**8.2.2 WorkerRunnable class**

<span id="page-101-3"></span>**[SWS\_EM\_02510]**{DRAFT} d

*Symbol:* WorkerRunnable *Scope:* namespace ara::exec

<span id="page-101-1"></span>**8.2.2.1 WorkerRunnable::Run**

<span id="page-101-4"></span>**[SWS\_EM\_02520]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-101-2"></span>**8.2.3 WorkerThread class**

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

bers.

*Kind:* class

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

[DeterministicClient](#page-126-1) worker definition.

*Syntax:* template <typename ValueType>

*Header file:* #include "ara/exec/worker\_runnable.h"

<span id="page-102-3"></span>**[SWS\_EM\_02530]**{DRAFT} d

*Symbol:* WorkerThread *Scope:* namespace ara::exec

*Syntax:* class WorkerThread {...}; *Header file:* #include "ara/exec/worker\_thread.h"

<span id="page-102-0"></span>**8.2.3.1 WorkerThread::WorkerThread**

*Scope:* class ara::exec::WorkerThread

<span id="page-102-1"></span>**8.2.3.2 WorkerThread::~WorkerThread**

*Scope:* class ara::exec::WorkerThread *Syntax:* virtual ~WorkerThread (); *Header file:* #include "ara/exec/worker\_thread.h"

<span id="page-102-2"></span>**8.2.3.3 WorkerThread::GetRandom**

103 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Header file:* #include "ara/exec/worker\_thread.h"

*Syntax:* WorkerThread ();

<span id="page-102-4"></span>**[SWS\_EM\_02531]**{DRAFT} d

*Description:* Constructor .

<span id="page-102-5"></span>**[SWS\_EM\_02532]**{DRAFT} d

*Description:* Destructor .

<span id="page-102-6"></span>**[SWS\_EM\_02540]**{DRAFT} d

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

*Symbol:* ~WorkerThread()

*Kind:* function

*Kind:* function *Symbol:* WorkerThread()

*Description:* Class to implement worker thread for Deterministic Client .

*Kind:* class

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

*Kind:* function *Symbol:* GetRandom()

*Exception Safety:* noexcept

<span id="page-103-0"></span>**8.2.4 DeterministicClient class**

*Symbol:* DeterministicClient *Scope:* namespace ara::exec

*Syntax:* class DeterministicClient final {...};

*Description:* Class to implement operations on Deterministic Client .

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-103-1"></span>**8.2.4.1 DeterministicClient::DeterministicClient**

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

<span id="page-103-2"></span>**[SWS\_EM\_02210]** d

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

<span id="page-103-3"></span>**[SWS\_EM\_02211]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* DeterministicClient()

c*[\(RS\\_EM\\_00052,](#page-20-2) [RS\\_EM\\_00053\)](#page-20-3)*

*Scope:* class ara::exec::DeterministicClient

*Syntax:* DeterministicClient () noexcept;

*Header file:* #include "ara/exec/deterministic\_client.h"

*Kind:* class

*Scope:* class ara::exec::WorkerThread

*Syntax:* uint64\_t GetRandom () noexcept;

*Header file:* #include "ara/exec/worker\_thread.h"

*Return value:* uint64\_t Deterministic random number

*Description:* Returns a deterministic pseudo-random number which is unique for each container element.

The DeterministicClient class provides the functionality for an [Application](#page-13-1) to run a cyclic deterministic execution, see [7.6.3.](#page-65-0) Each [Modelled Process](#page-11-3) which

*Description:* Constructor for DeterministicClient which opens the Execution Management communication

104 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

deterministic random numbers and time stamps .

channel (e.g. POSIX FIFO) to access a wait point for cyclic execution, a worker pool,

needs support for cyclic deterministic execution has to instantiate this class.

<span id="page-104-0"></span>**8.2.4.2 DeterministicClient::~DeterministicClient**

<span id="page-104-3"></span>**[SWS\_EM\_02215]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~DeterministicClient()

c*[\(RS\\_EM\\_00052,](#page-20-2) [RS\\_EM\\_00053\)](#page-20-3)*

<span id="page-104-4"></span>**[SWS\_EM\_02216]**{OBSOLETE} d

*Symbol:* WaitForNextActivation()

*Scope:* class ara::exec::DeterministicClient

*Return value:* ActivationReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

Runtime .

<span id="page-104-2"></span>**8.2.4.4 DeterministicClient::WaitForActivation**

*Scope:* class ara::exec::DeterministicClient

*Return value:* ara::core::Result< ActivationReturn Type >

*Kind:* function

*Exception Safety:* noexcept

<span id="page-104-5"></span>**[SWS\_EM\_02217]**{DRAFT} d

*Symbol:* WaitForActivation()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

*Scope:* class ara::exec::DeterministicClient

*Syntax:* ~DeterministicClient () noexcept;

<span id="page-104-1"></span>**8.2.4.3 DeterministicClient::WaitForNextActivation**

*Syntax:* ActivationReturnType WaitForNextActivation () const noexcept;

*Description:* Blocks and returns with a process control value when the next activation is triggered by the

*Syntax:* ara::core::Result<ActivationReturnType> WaitForActivation () noexcept;

105 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Errors:* ara::exec::ExecErrc::kRegisterServices Process registers its communication services. 5

<span id="page-104-6"></span>Process control value (or error)

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Destructor of the Deterministic Client instance .

Process performs communication service discovery.

worker-Runnable (...), which will be called on every

interface with - begin() - end() - operator\*()

4

ara::exec::ExecErrc::kTerminate Process prepares to terminate.

*Description:* Blocks and returns with a process control value when the next activation is triggered by the

*Syntax:* Void RunWorkerPool (Worker &runnableObj, Container &container) const

*Description:* Uses a worker pool to call a method Worker::workerRunnable (...) for every element of the

guarantees that no other iteration scheme is used .

*Symbol:* RunWorkerPool(WorkerRunnable< ValueType > &runnableObj, Container &container)

<span id="page-105-4"></span>5

106 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

runnableObj Object that provides a method called

container element

container C++ container which supports a standard iterator

container. The sequential iteration is guaranteed by using the container++ operator. The API

operator++

ara::exec::ExecErrc::kInit Process initializes its internal data structures. ara::exec::ExecErrc::kRun Process performs one cycle of its normal cyclic execution.

ara::exec::ExecErrc::kService

*Symbol:* RunWorkerPool(Worker &runnableObj, Container &container)

Discovery

*Header file:* #include "ara/exec/deterministic\_client.h"

Runtime .

<span id="page-105-0"></span>**8.2.4.5 DeterministicClient::RunWorkerPool**

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* Void –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-105-1"></span>**8.2.4.6 DeterministicClient::RunWorkerPool**

*Scope:* class ara::exec::DeterministicClient

<span id="page-105-2"></span>**[SWS\_EM\_02220]**{OBSOLETE} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-105-3"></span>**[SWS\_EM\_02221]**{DRAFT} d

*Kind:* function

c*[\(RS\\_EM\\_00052\)](#page-20-2)*

*Parameters (in):*

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

a method called Run(...), which will be called on

interface with - begin() - end() - operator\*()

4

*Return value:* uint64\_t uint64\_t 64 bit uniform distributed pseudo random

107 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

void RunWorkerPool (WorkerRunnable< ValueType > &runnableObj,

Container Container for which method WorkerRunnable::Run

<span id="page-106-5"></span>runnableObj Object derived from WorkerRunnable that provides

<span id="page-106-4"></span>container C++ container which supports a standard iterator

operator++

Uses a pool of Deterministic workers to call a method WorkerRunnable::Run for every element of the container. The sequential iteration is guaranteed by using the container's increment operator. The API provides the guarantee that no other iteration scheme is used.

This function shall not participate in overload resolution unless unless ValueType is compatible

<span id="page-106-6"></span>number

This returns the next in a sequence of 'Deterministic' random numbers. Deterministic' means, that the returned random numbers are identical within redundant DeterministicClient::WaitFor

NextActivation() cycles, which are used within redundantly executed Processes.

is invoked for each element

every container element

*Syntax:* template <typename ValueType, typename Container>

*Parameters (in):*

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

<span id="page-106-2"></span>**[SWS\_EM\_02225]** d

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

*Kind:* function *Symbol:* GetRandom()

*Exception Safety:* noexcept

<span id="page-106-3"></span>**[SWS\_EM\_02226]**{DRAFT} d

*Header file:* #include "ara/exec/deterministic\_client.h"

with Container::value\_type.

*Description:* Run a deterministic worker pool.

<span id="page-106-0"></span>**8.2.4.7 DeterministicClient::GetRandom**

*Scope:* class ara::exec::DeterministicClient *Syntax:* uint64\_t GetRandom () noexcept;

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-106-1"></span>**8.2.4.8 DeterministicClient::SetRandomSeed**

*Description:* Return deterministic sequence of random numbers.

Container &container) noexcept; *Template param:* ValueType Element type of container

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

*Symbol:* SetRandomSeed(uint64\_t seed) *Scope:* class ara::exec::DeterministicClient

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-107-0"></span>**8.2.4.9 DeterministicClient::GetActivationTime**

noexcept;

*Return value:* ActivationTimeStampReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-107-1"></span>**8.2.4.10 DeterministicClient::GetNextActivationTime**

<span id="page-107-2"></span>**[SWS\_EM\_02230]**{OBSOLETE} d

*Symbol:* GetActivationTime(TimeStamp) *Scope:* class ara::exec::DeterministicClient

*Kind:* function

*Exception Safety:* noexcept

<span id="page-107-3"></span>**[SWS\_EM\_02235]**{OBSOLETE} d

*Symbol:* GetNextActivationTime(TimeStamp) *Scope:* class ara::exec::DeterministicClient

noexcept;

*Kind:* function

*Syntax:* void SetRandomSeed (uint64\_t seed) noexcept;

<span id="page-107-4"></span>seed –

*Description:* Seed random number generator used for redundantly executed deterministic clients.

*Syntax:* ActivationTimeStampReturnType GetActivationTime (TimeStamp) const

*Description:* This provides the timestamp that represents the point in time when the activation was triggered

*Syntax:* ActivationTimeStampReturnType GetNextActivationTime (TimeStamp) const

5

108 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

by \DeterministicClient::WaitForNextActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be

TimeStamp –

provided within redundantly executed Processes .

4

*Description:* This provides the timestamp that represents the point in time when the next activation will be

*Syntax:* ara::core::Result<TimeStamp> GetActivationTime () noexcept; *Return value:* ara::core::Result< TimeStamp > TimeStamp of current activation cycle

provided within redundantly executed Processes

*Syntax:* ara::core::Result<TimeStamp> GetNextActivationTime () noexcept; *Return value:* ara::core::Result< TimeStamp > TimeStamp of next activation cycle

<span id="page-108-5"></span>5

109 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Errors:* ara::exec::ExecErrc::kNoTimeStamp Time stamp not available

will also be provided within redundantly executed RefES{Process} .

triggered by \ARApiRef{DeterministicClient::WaitForNextActivation}() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value

<span id="page-108-4"></span>This method provides the timestamp that represents the point in time when the activation was triggered by DeterministicClient::WaitForNextActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be

TimeStamp –

*Return value:* ActivationTimeStampReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-108-0"></span>**8.2.4.11 DeterministicClient::GetActivationTime**

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

*Exception Safety:* noexcept

<span id="page-108-2"></span>**[SWS\_EM\_02231]**{DRAFT} d

*Symbol:* GetActivationTime()

*Scope:* class ara::exec::DeterministicClient

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-108-1"></span>**8.2.4.12 DeterministicClient::GetNextActivationTime**

*Description:* TimeStamp of activation point.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-108-3"></span>**[SWS\_EM\_02236]**{DRAFT} d

*Symbol:* GetNextActivationTime()

*Scope:* class ara::exec::DeterministicClient

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

4

will also be provided within redundantly executed Process

An instance of this class will represent [Function Group](#page-12-3) defined inside meta-model (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, it's internal value

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of

(ara::core::StringView metaModelIdentifier) noexcept;

where path separator is '/'.

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

5

110 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

This method provides the timestamp that represents the point in time when the next activation will be triggered by DeterministicClient::WaitForNextActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value

*Errors:* ara::exec::ExecErrc::kNoTimeStamp Time stamp not available

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Timestamp of next activation point.

stay bounded to it for entire lifetime of a object.

*Syntax:* class FunctionGroup final {...}; *Header file:* #include "ara/exec/function\_group.h"

an object.

<span id="page-109-1"></span>**8.2.5.1 FunctionGroup::Preconstruct**

*Scope:* class ara::exec::FunctionGroup

<span id="page-109-3"></span>**[SWS\_EM\_02264]**{DRAFT} d

*Kind:* function

*Description:* Class representing Function Group defined in meta-model (ARXML).

*Symbol:* Preconstruct(ara::core::StringView metaModelIdentifier)

*Syntax:* static Result<FunctionGroup::CtorToken> Preconstruct

c*[\(RS\\_EM\\_00053\)](#page-20-3)*

<span id="page-109-0"></span>**8.2.5 FunctionGroup class**

<span id="page-109-2"></span>**[SWS\_EM\_02263]**{DRAFT} d

*Symbol:* FunctionGroup *Scope:* namespace ara::exec

*Kind:* class

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

FunctionGroup can be constructed, or ExecErrc

FunctionGroupState identifier has been passed).

4 *Return value:* Result< FunctionGroup::CtorToken > a construction token from which an instance of

ara::exec::ExecErrc::kGeneralError if any other error occurs.

fail and are expected to be performed in constructor.

*Syntax:* FunctionGroup (FunctionGroup::CtorToken &&token) noexcept; *Parameters (in):* token representing pre-constructed object.

5

111 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/exec/function\_group.h" *Description:* Pre construction method for FunctionGroup.

<span id="page-110-0"></span>**8.2.5.2 FunctionGroup::FunctionGroup**

*Scope:* class ara::exec::FunctionGroup

*Header file:* #include "ara/exec/function\_group.h"

<span id="page-110-1"></span>**8.2.5.3 FunctionGroup::~FunctionGroup**

*Scope:* class ara::exec::FunctionGroup *Syntax:* ~FunctionGroup () noexcept;

*Header file:* #include "ara/exec/function\_group.h"

*Symbol:* FunctionGroup(FunctionGroup::CtorToken &&token)

*Description:* Constructor that creates FunctionGroup instance.

*Notes:* Please note that token is destructed during object construction!

<span id="page-110-2"></span>**[SWS\_EM\_02265]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-110-3"></span>**[SWS\_EM\_02266]**{DRAFT} d

*Symbol:* ~FunctionGroup()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

error.

ara::exec::ExecErrc::kMetaModelError if metaModelIdentifier passed is incorrect (e.g.

This method shall validate/verify meta-model path passed and perform any operation that could

exactly the same meta-model element, false

exactly the same meta-model element, true

otherwise.

otherwise.

4

*Syntax:* bool operator== (const FunctionGroup &other) const noexcept;

*Syntax:* bool operator!= (const FunctionGroup &other) const noexcept;

*Parameters (in):* other FunctionGroup instance to compare this one with. *Return value:* bool false in case both FunctionGroups are representing

112 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Parameters (in):* other FunctionGroup instance to compare this one with. *Return value:* bool true in case both FunctionGroups are representing

*Description:* Destructor of the FunctionGroup instance.

*Symbol:* operator==(const FunctionGroup &other)

*Scope:* class ara::exec::FunctionGroup

*Header file:* #include "ara/exec/function\_group.h"

*Symbol:* operator!=(const FunctionGroup &other)

*Header file:* #include "ara/exec/function\_group.h"

*Description:* uneq operator to compare with other FunctionGroup instance.

*Scope:* class ara::exec::FunctionGroup

<span id="page-111-1"></span>**8.2.5.5 FunctionGroup::operator!=**

<span id="page-111-3"></span>**[SWS\_EM\_02268]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

*Description:* eq operator to compare with other FunctionGroup instance.

<span id="page-111-0"></span>**8.2.5.4 FunctionGroup::operator==**

<span id="page-111-2"></span>**[SWS\_EM\_02267]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

An instance of this class will represent [Function Group State](#page-12-4) defined inside metamodel (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, it's inter-

<span id="page-112-0"></span>**8.2.6 FunctionGroupState class**

<span id="page-112-2"></span>**[SWS\_EM\_02269]**{DRAFT} d

<span id="page-112-3"></span>**[SWS\_EM\_02270]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Symbol:* FunctionGroupState *Scope:* namespace ara::exec

*Kind:* class

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

*Parameters (in):*

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

nal value stay bounded to it for entire lifetime of a object.

*Syntax:* class FunctionGroupState final {...}; *Header file:* #include "ara/exec/function\_group\_state.h"

an object.

<span id="page-112-1"></span>**8.2.6.1 FunctionGroupState::Preconstruct**

*Scope:* class ara::exec::FunctionGroupState

*Return value:* ara::core::Result< FunctionGroup

State::CtorToken >

*Header file:* #include "ara/exec/function\_group\_state.h" *Description:* Pre construction method for FunctionGroupState.

Identifier) noexcept;

*Description:* Class representing Function Group State defined in meta-model (ARXML).

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of

*Symbol:* Preconstruct(const FunctionGroup &functionGroup, ara::core::StringView metaModelIdentifier)

*Syntax:* static ara::core::Result<FunctionGroupState::CtorToken> Preconstruct

ara::exec::ExecErrc::kGeneralError if any other error occurs.

113 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

fail and are expected to be performed in constructor.

(const FunctionGroup &functionGroup, ara::core::StringView metaModel

metaModelIdentifier stringified meta model identifier (short name path)

connected with.

ErrorDomain error.

where path separator is '/'.

a construction token from which an instance of FunctionGroupState can be constructed, or Exec

FunctionGroup identifier has been passed).

functionGroup the Function Group instance the state shall be

ara::exec::ExecErrc::kMetaModelError if metaModelIdentifier passed is incorrect (e.g.

This method shall validate/verify meta-model path passed and perform any operation that could

<span id="page-113-0"></span>**8.2.6.2 FunctionGroupState::FunctionGroupState**

*Scope:* class ara::exec::FunctionGroupState

*Header file:* #include "ara/exec/function\_group\_state.h"

*Description:* Constructor that creates FunctionGroupState instance.

<span id="page-113-1"></span>**8.2.6.3 FunctionGroupState::~FunctionGroupState**

*Notes:* Please note that token is destructed during object construction!

*Symbol:* FunctionGroupState(FunctionGroupState::CtorToken &&token)

*Syntax:* FunctionGroupState (FunctionGroupState::CtorToken &&token) noexcept;

*Parameters (in):* token representing pre-constructed object.

<span id="page-113-3"></span>**[SWS\_EM\_02271]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-113-4"></span>**[SWS\_EM\_02272]**{DRAFT} d

*Symbol:* ~FunctionGroupState()

*Scope:* class ara::exec::FunctionGroupState *Syntax:* ~FunctionGroupState () noexcept;

<span id="page-113-2"></span>**8.2.6.4 FunctionGroupState::operator==**

*Symbol:* operator==(const FunctionGroupState &other)

*Syntax:* bool operator== (const FunctionGroupState &other) const noexcept; *Parameters (in):* other FunctionGroupState instance to compare this one

5

114 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

with.

*Scope:* class ara::exec::FunctionGroupState

*Header file:* #include "ara/exec/function\_group\_state.h" *Description:* Destructor of the FunctionGroup instance.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-113-5"></span>**[SWS\_EM\_02273]**{DRAFT} d

*Kind:* function

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

representing exactly the same meta-model element,

representing exactly the same meta-model element,

false otherwise.

4

*Return value:* bool true in case both FunctionGroupStates are

*Syntax:* bool operator!= (const FunctionGroupState &other) const noexcept; *Parameters (in):* other FunctionGroupState instance to compare this one

*Return value:* bool false in case both FunctionGroupStates are

Class used to perform [Function Group](#page-12-3) state management operation needed during lifetime of a [Machine](#page-13-6). [State Management](#page-12-5) during its own lifetime will need to start and stop software, that is intended to run on a [Machine](#page-13-6) managed by it. This can be achieved by performing state transition of a [Function Group](#page-12-3) to which required software is assigned. Integrator will assign software to run in a particular state (of [Function Group](#page-12-3)) and [State Management](#page-12-5) can start it, by requesting [Execution](#page-12-0) [Management](#page-12-0) to perform state transition (of this [Function Group](#page-12-3)) to the mentioned state. [Execution Management](#page-12-0) will then start mentioned software and report transition result back to [State Management](#page-12-5). Please note that stopping software can be done in similar way (i.e. [Function Group](#page-12-3) state transition, to a state in which software

115 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

with.

true otherwise.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-114-2"></span>**[SWS\_EM\_02274]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

<span id="page-114-1"></span>**8.2.7 StateClient class**

is not configured to be run).

<span id="page-114-3"></span>**[SWS\_EM\_02275]**{DRAFT} d

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

*Header file:* #include "ara/exec/function\_group\_state.h"

<span id="page-114-0"></span>**8.2.6.5 FunctionGroupState::operator!=**

*Symbol:* operator!=(const FunctionGroupState &other)

*Header file:* #include "ara/exec/function\_group\_state.h"

*Description:* uneq operator to compare with other FunctionGroupState instance.

*Scope:* class ara::exec::FunctionGroupState

*Description:* eq operator to compare with other FunctionGroupState instance.

FunctionGroup changes its state unexpectedly to an Undefined Function Group State, i.e. without previous request by SetState(). The affected Function Group is provided as an argument to the

*Kind:* class *Symbol:* StateClient

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

*Scope:* namespace ara::exec

<span id="page-115-0"></span>**8.2.7.1 StateClient::StateClient**

*Scope:* class ara::exec::StateClient

*Header file:* #include "ara/exec/state\_client.h"

*Description:* Constructor that creates State Client instance.

<span id="page-115-2"></span>**[SWS\_EM\_02276]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-115-1"></span>**8.2.7.2 StateClient::~StateClient**

*Scope:* class ara::exec::StateClient

<span id="page-115-3"></span>**[SWS\_EM\_02277]**{DRAFT} d

*Kind:* function *Symbol:* ~StateClient()

*Syntax:* class StateClient final {...}; *Header file:* #include "ara/exec/state\_client.h"

shall have rights to use it.

*Description:* Class representing connection to Execution Management that is used to request Function

*Symbol:* StateClient(std::function< void(ara::exec::FunctionGroup &)> undefinedStateCallback)

*Syntax:* StateClient (std::function< void(ara::exec::FunctionGroup &)> undefinedStateCallback) noexcept;

unexpectedly to an Undefined Function Group State.

5

116 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

c*[\(RS\\_EM\\_00101,](#page-20-1) [RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00132\)](#page-18-9)*

*Parameters (inout):* undefinedStateCallback callback to be invoked by StateClient library if a

*Notes:* StateClient opens communication channel to Execution Management (e.g. POSIX FIFO). Each

Process that intends to perform state management, shall create an instance of this class and it

callback.

Registers given callback which is called in case a Function Group changes its state

<span id="page-115-4"></span>Group state transitions (or other operations).

<span id="page-116-2"></span>a specific Function Group. Execution Management will perform state transition from the current state to

if Unexpected Termination in Process of previous

if Unexpected Termination in Process of target

if StateClient can't communicate with Execution

if a transition to the requested state is already

after a software update, given functionGroup doesn't

the state identified by this parameter.

returns ExecErrorDomain error.

was cancelled by a newer request

Function Group State happened.

Function Group State happened.

Management (e.g. IPC link is down)

ara::exec::ExecErrc::kCancelled if transition to the requested Function Group state

ara::exec::ExecErrc::kFailed if transition to the requested Function Group state failed

ara::exec::ExecErrc::kInvalidArguments if arguments passed doesn't appear to be valid (e.g.

ara::exec::ExecErrc::kAlreadyInState if the FunctionGroup is already in the requested state

ongoing

This method will request Execution Management to perform state transition and return immediately. Returned ara::core::Future can be used to determine result of requested

ara::exec::ExecErrc::kGeneralError if any other error occurs.

117 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

exist anymore)

4

*Syntax:* ara::core::Future<void> SetState (const FunctionGroupState &state)

*Parameters (in):* state representing meta-model definition of a state inside

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it

*Syntax:* ~StateClient () noexcept;

*Header file:* #include "ara/exec/state\_client.h" *Description:* Destructor of the State Client instance.

*Symbol:* SetState(const FunctionGroupState &state)

const noexcept;

ara::exec::ExecErrc::kFailed UnexpectedTerminationOnExit

ara::exec::ExecErrc::kFailed UnexpectedTerminationOnEnter

Error

*Header file:* #include "ara/exec/state\_client.h"

SameState

transition.

ara::exec::ExecErrc::kCommunication

ara::exec::ExecErrc::kInTransitionTo

*Description:* Method to request state transition for a single Function Group.

*Scope:* class ara::exec::StateClient

*Exception Safety:* noexcept

<span id="page-116-0"></span>**8.2.7.3 StateClient::SetState**

<span id="page-116-1"></span>**[SWS\_EM\_02278]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

Asynchronous nature of [ara::exec::StateClient::SetState](#page-116-2) makes the returned ara::core::Future dependable on lifetime of the instance from which it was received. It is expected that once state change request is received by [Execution](#page-12-0) [Management](#page-12-0), it will be processed independently of lifetime of the instance from which it was requested. Once finished it is implementation specific if answer will arrive on the

Requesting the same [Function Group State](#page-12-4) like before (independently if the previous state request is already finished or still ongoing) shall be prevented, because it might lead to unwanted execution dependencies. When the same [Function Group](#page-12-4) [State](#page-12-4) is to be requested again another state has to be requested before. Please note that [State Management](#page-12-5) can repeat state transition request (to the same state) if previous transition ended with error. This is allowed because a failed state transition is considered as invalid [Function Group State](#page-12-4) and of course previous request al-

Since [Execution Management](#page-12-0) allows to change direction of the ongoing [Function](#page-12-3) [Group](#page-12-3) state transition, it may happen (especially in misconfigured system, or during the development phase) that some of [ara::exec::StateClient::SetState](#page-116-2) requests will be issued by mistake. It is in the best interest of [Execution Management](#page-12-0) to inform requester (instance of [ara::exec::StateClient](#page-115-4)) of the ongoing transi-

<span id="page-117-2"></span>**[SWS\_EM\_02298]**{DRAFT} **Canceling ongoing state transition** dWhen [Execu](#page-12-0)[tion Management](#page-12-0) receives [ara::exec::StateClient::SetState](#page-116-2) request for a [Function Group](#page-12-3) that is already under state transition. [Execution Management](#page-12-0) shall cancel the ongoing state transition, by sending [kCancelled](#page-120-11) transition result to

Please note that [\[SWS\\_EM\\_02298\]](#page-117-2) merely ensures that [Execution Management](#page-12-0) first informs requester of the ongoing transition (instance of [ara::exec::State-](#page-115-4)[Client](#page-115-4)) about cancellation, before informing new requester that the new request has been accepted. Both requesters could be the same instance of [ara::exec::State-](#page-115-4)[Client](#page-115-4). There are no other requirements or assumtions on order in which requests

<span id="page-117-3"></span>5

118 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tion, that it had been canceled by a newer request as soon as possible.

requestor, before accepting new request.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

from [ara::exec::StateClient::SetState](#page-116-2) are processed.

<span id="page-117-0"></span>**8.2.7.4 StateClient::GetInitialMachineStateTransitionResult**

*Symbol:* GetInitialMachineStateTransitionResult()

*Scope:* class ara::exec::StateClient

<span id="page-117-1"></span>**[SWS\_EM\_02279]**{DRAFT} d

*Kind:* function

corresponding future.

ready ended.

returns ExecErrorDomain error.

was cancelled by a newer request

Management (e.g. IPC link is down)

if StateClient can't communicate with Execution

<span id="page-118-2"></span>The execution error which changed the given Function Group to an Undefined Function Group

ara::exec::ExecErrc::kCancelled if transition to the requested Function Group state

ara::exec::ExecErrc::kFailed if transition to the requested Function Group state failed

This method allows State Management to retrieve result of a transition specified by SWS\_ EM\_01023 and SWS\_EM\_02241. Please note that this transition happens once per machine life cycle, thus result delivered by this method shall not change (unless machine is started

4

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it

ara::exec::ExecErrc::kGeneralError if any other error occurs.

Please note that concerns about returned ara::core::Future from [ara::](#page-116-2) [exec::StateClient::SetState](#page-116-2) apply for [ara::exec::StateClient::Ge-](#page-117-3)

*Syntax:* ara::core::Result<ara::exec::ExecutionErrorEvent> GetExecutionError

*Errors:* ara::exec::ExecErrc::kFailed Given Function Group is not in an Undefined

5

119 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

(const ara::exec::FunctionGroup &functionGroup) noexcept;

State.

Function Group State.

*Syntax:* ara::core::Future<void> GetInitialMachineStateTransitionResult ()

const noexcept;

Error

*Header file:* #include "ara/exec/state\_client.h"

again).

[tInitialMachineStateTransitionResult](#page-117-3).

<span id="page-118-0"></span>**8.2.7.5 StateClient::GetExecutionError**

*Scope:* class ara::exec::StateClient

*Return value:* ara::core::Result< ara::exec::Execution ErrorEvent >

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-118-1"></span>**[SWS\_EM\_02542]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

ara::exec::ExecErrc::kCommunication

*Symbol:* GetExecutionError(const ara::exec::FunctionGroup &functionGroup)

*Parameters (in):* functionGroup Function Group of interest.

*Description:* Method to retrieve result of Machine State initial transition to Startup state.

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-20-1)*

4 *Description:* Returns the execution error which changed the given Function Group to an Undefined Function

Function Group is in a defined Function Group state again.

c*[\(RS\\_EM\\_00101,](#page-20-1) [RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00132,](#page-18-9) [RS\\_AP\\_00128\)](#page-18-15)*

[agement](#page-12-0) shall report the ExecutionError value 1.c*[\(RS\\_EM\\_00101\)](#page-20-1)*

<span id="page-119-0"></span>**[SWS\_EM\_02543]**{DRAFT} **Default value for ExecutionError** dIn case of [Un](#page-11-8)[expected Termination](#page-11-8) or [Unexpected Self-termination](#page-11-7) of a [Modelled](#page-11-3) [Process](#page-11-3) which does not have an [executionError](#page-131-1) configured, [Execution Man-](#page-12-0)

120 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

This function will return with error and will not return an ExecutionErrorEvent object, if the given

Group State.

The [Execution Management](#page-12-0) cluster implements an error handling based on ara:- :core::Result. The errors supported by the [Execution Management](#page-12-0) cluster are

*Syntax:* enum class ExecErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-120-8"></span>kFailedUnexpectedTerminationOnExit=

*Description:* Defines an enumeration class for the Execution Management error codes.

121 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kFailedUnexpectedTerminationOn

kGeneralError= 1 Some unspecified error occurred kInvalidArguments= 2 Invalid argument was passed kCommunicationError= 3 Communication error occurred

<span id="page-120-11"></span>kMetaModelError= 4 Wrong meta model identifier passed to a function kCancelled= 5 Transition to the requested Function Group state

<span id="page-120-6"></span>kFailed= 6 Requested operation could not be performed

<span id="page-120-5"></span>kInvalidTransition= 9 Transition invalid (e.g. to Terminating when already

kAlreadyInState= 10 Transition to the requested Function Group state

kInTransitionToSameState= 11 Transition to the requested Function Group state

<span id="page-120-10"></span>kNoTimeStamp= 12 DeterministicClient time stamp information is not available

in Terminating state)

already in progress

<span id="page-120-9"></span>was cancelled by a newer request

Unexpected Termination during transition in Process of previous Function Group State happened

Unexpected Termination during transition in Process

of target Function Group State happened

failed because it is already in requested state

failed because transition to requested state is

<span id="page-120-0"></span>**8.3 Errors**

*Values:*

listed in section [8.3.1.](#page-120-1)

<span id="page-120-3"></span>**[SWS\_EM\_02281]**{DRAFT} d

*Kind:* enumeration *Symbol:* ExecErrc

*Scope:* namespace ara::exec

<span id="page-120-1"></span>**8.3.1 Execution Management error codes**

*Underlying type:* ara::core::ErrorDomain::CodeType

7

<span id="page-120-7"></span>Enter= 8

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00122,](#page-18-12) [RS\\_AP\\_00127\)](#page-18-16)*

<span id="page-120-2"></span>**8.3.2 ExecException type**

<span id="page-120-4"></span>**[SWS\_EM\_02282]**{DRAFT} d

*Kind:* class

*Symbol:* ExecException *Scope:* namespace ara::exec *Base class:* ara::core::Exception

*Syntax:* class ExecException : public Exception {...};

*Description:* Defines a class for exceptions to be thrown by the Execution Management.

*Syntax:* explicit ExecException (ara::core::ErrorCode errorCode) noexcept;

*Syntax:* const ara::core::ErrorDomain& GetExecErrorDomain () noexcept;

*Return value:* const ara::core::ErrorDomain & Return a reference to the global ExecErrorDomain

122 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

object.

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00122,](#page-18-12) [RS\\_AP\\_00127\)](#page-18-16)*

*Symbol:* ExecException(ara::core::ErrorCode errorCode)

*Header file:* #include "ara/exec/exec\_error\_domain.h"

*Parameters (in):* errorCode The error code.

*Description:* Constructs a new ExecException object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00132\)](#page-18-9)*

<span id="page-121-0"></span>**8.3.2.1 ExecException::ExecException**

*Scope:* class ara::exec::ExecException

<span id="page-121-1"></span>**8.3.3 GetExecErrorDomain function**

*Symbol:* GetExecErrorDomain() *Scope:* namespace ara::exec

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00132\)](#page-18-9)*

*Description:* Returns a reference to the global ExecErrorDomain object.

<span id="page-121-3"></span>**[SWS\_EM\_02290]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-121-2"></span>**[SWS\_EM\_02283]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-122-0"></span>**8.3.4 MakeErrorCode function**

*Scope:* namespace ara::exec

*Symbol:* MakeErrorCode(ara::exec::ExecErrc code, ara::core::ErrorDomain::SupportDataType data)

The error handling requires an ara::core::ErrorDomain, which can be used to

123 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

*Syntax:* ara::core::ErrorCode MakeErrorCode (ara::exec::ExecErrc code,

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00132\)](#page-18-9)*

*Syntax:* class ExecErrorDomain final : public ErrorDomain {...};

*Description:* Defines a class representing the Execution Management error domain.

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Creates an instance of ErrorCode.

check the errors returned via ara::core::Result.

<span id="page-122-4"></span>**[SWS\_EM\_02291]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-122-1"></span>**8.3.5 ExecErrorDomain type**

<span id="page-122-5"></span>**[SWS\_EM\_02284]**{DRAFT} d

<span id="page-122-3"></span>**[SWS\_EM\_02286]**{DRAFT} d

*Symbol:* ExecErrorDomain *Scope:* namespace ara::exec *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0202

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00122,](#page-18-12) [RS\\_AP\\_00127\)](#page-18-16)*

<span id="page-122-2"></span>**8.3.5.1 ExecErrorDomain::ExecErrorDomain**

*Kind:* class

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ExecErrorDomain()

<span id="page-123-0"></span>**8.3.5.2 ExecErrorDomain::Name**

<span id="page-123-2"></span>**[SWS\_EM\_02287]**{DRAFT} d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

*Scope:* class ara::exec::ExecErrorDomain *Syntax:* ExecErrorDomain () noexcept;

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Constructs a new ExecErrorDomain object.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00132\)](#page-18-9)*

*Scope:* class ara::exec::ExecErrorDomain

*Syntax:* const char\* Name () const noexcept override;

*Description:* Returns a string constant associated with ExecErrorDomain.

<span id="page-123-4"></span>**[SWS\_EM\_02292]**{DRAFT} dExecErrorDomain::Name shall return the NULL-

*Syntax:* const char\* Message (CodeType errorCode) const noexcept override;

*Return value:* const char \* The message associated with the error code.

124 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00132\)](#page-18-9)*

*Return value:* const char \* "Exec".

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00130,](#page-18-11) [RS\\_AP\\_00132\)](#page-18-9)*

terminated string "Exec".c*[\(RS\\_AP\\_00128\)](#page-18-15)*

<span id="page-123-1"></span>**8.3.5.3 ExecErrorDomain::Message**

*Symbol:* Message(CodeType errorCode) *Scope:* class ara::exec::ExecErrorDomain

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Returns the message associated with errorCode.

<span id="page-123-3"></span>**[SWS\_EM\_02288]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-124-0"></span>**8.3.5.4 ExecErrorDomain::ThrowAsException**

*Scope:* class ara::exec::ExecErrorDomain

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130\)](#page-18-11)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

noexcept(false) override; *Parameters (in):* errorCode The error to throw.

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of ExecException from errorCode and throws it as a C++ exception.

125 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-124-1"></span>**[SWS\_EM\_02289]**{DRAFT} d

*Kind:* function

*Return value:* None

*Exception Safety:* noexcept(false)

This chapter lists all provided and required service interfaces of the Execution Man-

126 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-125-0"></span>**9 Service Interfaces**

There are no service interfaces defined in this release.

agement.

<span id="page-126-0"></span>**A Mentioned Manifest Elements**

*Class* **DeterministicClient**

**Tags:**

<span id="page-126-3"></span>numberOf Workers

numberOf Instructions

sequential Instructions Begin

sequential InstructionsEnd atp.Status=draft

*Class* **DeterministicClientResource**

*Base ARObject*

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=DeterministicClients

<span id="page-126-2"></span>*Element*, *Referrable*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Note* This meta-class specifies computing resource needs of DeterministicClient library functions.

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* The meta-class DeterministicClient provides the ability to support the deterministic execution of one or

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

cycleTimeValue TimeValue 0..1 attr This attribute represents the cycle time for execution of a

<span id="page-126-4"></span>**Table A.1: DeterministicClient**

[NormalizedInstruction](#page-129-2) 0..1 attr This attribute represents the normalized runtime

[NormalizedInstruction](#page-129-2) 0..1 attr Normalized sequential runtime at the beginning of the

[NormalizedInstruction](#page-129-2) 0..1 attr WaitForNextActivation cycle (which mostly cannot be

ended.

speedup Float 0..1 attr This attribute defines how much faster the calculations

**Table A.2: DeterministicClientResource**

127 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-126-1"></span>more processes with specific configuration parameters for DeterministicClient library functions.

PositiveInteger 0..1 attr Number of independent workers that process data-sets.

DeterministicClient activation cycle.

Size of the worker pool shall be decided based on availability of resources like processor cores or memory.

consumption on the target system within one DeterministicClient::WaitForNextActivation cycle, assuming the "worst-case" runtime where the workers

DeterministicClient::WaitForNextActivation cycle (which mostly cannot be parallelized), before the main usage of

parallelized), after the main usage of the worker pool has

within one DeterministicClient::WaitForNextActivation cycle can be finished if numberOfWorkers are physically available, i.e. if enough cores were available on the machine to perform parallel execution of all workers (sequential runtime / parallelized runtime).

would be executed sequentially.

the worker pool starts.

*Class* **DeterministicClientResourceNeeds**

library functions. **Tags:**atp.Status=draft

initResource [DeterministicClient](#page-126-4)

runResource [DeterministicClient](#page-126-4)

*Class* **Executable**

minimumTimer Granularity

<span id="page-127-0"></span>reporting Behavior

rootSw Component Prototype

[Resource](#page-126-4)

[Resource](#page-126-4)

**Tags:**

atp.Status=draft

[ExecutionState](#page-128-4) [ReportingBehavior](#page-128-4)

RootSwComponent Prototype

[Enum](#page-128-4)

version StrongRevisionLabel String

hardware Platform

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Note* This meta-class represents an executable program.

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

*Note* This meta-class specifies process and cycle specific computing resource needs of DeterministicClient

<span id="page-127-1"></span>**Table A.3: DeterministicClientResourceNeeds**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table A.4: Executable**

128 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

String 0..1 attr This attribute represents a textual identification of the target platform.

<span id="page-127-2"></span>0..1 aggr This represents the computing resource needs of a

0..1 aggr This represents the computing resource needs of a

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

platform implementation.

the enclosing Executable.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

DeterministicClient::WaitForNextActivation kInit cycle.

DeterministicClient::WaitForNextActivation kRun cycle.

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

*Enumeration* **ExecutionStateReportingBehaviorEnum**

*Literal Description*

doesNotReport ExecutionState

<span id="page-128-0"></span>reportsExecution

*Class* **Machine**

**Tags:**

atp.Status=draft

AdaptiveModule Instantiation

State

default Application Timeout

<span id="page-128-3"></span>environment Variable

module Instantiation <span id="page-128-4"></span>the Execution Management **Tags:**atp.Status=draft

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack.

atp.recommendedPackage=Machines

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Note* This enumeration provides options for controlling of how an Executable reports its execution state to

<span id="page-128-1"></span>The Executable shall not report its execution state to the Execution Management.

The Executable shall report its execution state to the Execution Management.

<span id="page-128-2"></span>**Table A.5: ExecutionStateReportingBehaviorEnum**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

[TagWithOptionalValue](#page-132-3) \* aggr This aggregation represents the collection of environment

**Tags:**

**Tags:**

processor Processor 1..\* aggr This represents the collection of processors owned by the

5

129 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

atp.Status=draft

implementing. **Tags:**atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:**atp.Status=draft

termination of applications. **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

on the level of the enclosing Machine.

Variable.variationPoint.shortLabel

\* aggr Configuration of Adaptive Autosar module instances that

atp.Splitkey=moduleInstantiation.shortName

are running on the machine. **Stereotypes:** atpSplitable

given Machine with respect to the launching and

atp.Splitkey=environmentVariable, environment

variables that shall be added to the environment defined

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

**Tags:**

Name atp.Status=draft

configuration settings to crypto module entities.

1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

atp.Splitkey=secureCommunicationDeployment.short

4

<span id="page-129-1"></span>**Table A.6: Machine**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-129-2"></span>**Table A.7: ModeDeclaration**

*Note* This meta-class is used to describe runtime budget needs on the target system within Deterministic

<span id="page-129-0"></span>**Table A.8: NormalizedInstruction**

Client::WaitForNextActivation cycles. NormalizedInstructions does not reflect the actual number of code instructions, but allows the description of comparative resource needs. NormalizedInstructions is used for

*Class* **Machine**

SecureCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

configuration of computing resources at integration time. NormalizedInstruction = runtime in sec \* clock frequency in Hz

xml.xsd.customType=NORMALIZED-INSTRUCTION

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

5

130 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Attribute Type Mult. Kind Note* – – – – –

*Class* **ModeDeclaration**

*Referrable*

*Primitive* **NormalizedInstruction**

**Tags:**

**Tags:**

atp.Status=draft

*Class* **Process**

atp.Status=draft

xml.xsd.pattern=[1-9][0-9]\* xml.xsd.type=string

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

4

executable [Executable](#page-127-1) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-130-1"></span>**Table A.9: Process**

*Note* This meta-class has the ability to define command line arguments for processing by the Main function.

<span id="page-130-2"></span>argument String 0..1 attr This represents one command-line argument to be

**Table A.10: ProcessArgument**

131 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

reference.

[DeterministicClient](#page-126-1) 0..1 ref This reference adds further execution characteristics for

String 0..1 attr This attribute specifies which functional cluster the

<span id="page-130-3"></span>PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

processed by the executable software.

design ProcessDesign 0..1 ref This reference represents the identification of the

*Class* **Process**

deterministic Client

<span id="page-130-4"></span>functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

ModeDeclarationGroup

[StateDependentStartup](#page-131-3)

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

Prototype

<span id="page-130-0"></span>[Config](#page-131-3)

*Class* **ProcessArgument**

*Base ARObject*

variables that shall be added to the respective Process's

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

launching and terminating the process depending on the

*Class* **ResourceGroup**

*Class* **StartupConfig**

<span id="page-131-5"></span>environment Variable

process Argument

scheduling Policy

scheduling Priority

<span id="page-131-0"></span>termination Behavior

<span id="page-131-2"></span>Implementation

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

[TerminationBehavior](#page-132-6)

[Enum](#page-132-6)

*Class* **StateDependentStartupConfig**

**Tags:**atp.Status=draft

states.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

memUsage PositiveInteger 0..1 attr Memory limit in bytes.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Note* This meta-class represents a reusable startup configuration for processes..

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Note* This meta-class represents a resource group that limits the resource usage of a collection of processes.

<span id="page-131-4"></span>**Table A.11: ResourceGroup**

executionError ProcessExecutionError 0..1 ref this reference is used to identify the applicable execution

capacity on the machine.

[TagWithOptionalValue](#page-132-3) \* aggr This aggregation represents the collection of environment

error

<span id="page-131-1"></span>[ProcessArgument](#page-130-1) \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-131-3"></span>**Table A.12: StartupConfig**

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

5

132 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

environment prior to launch. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

StartupConfig. **Tags:**atp.Status=draft

application itself.

StartupConfig. **Tags:**atp.Status=draft

Process.

0..1 attr This attribute defines the termination behavior of the

cpuUsage PositiveInteger 0..1 attr CPU resource limit in percentage of the total CPU

referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

**InstanceRef implemented by:**FunctionGroupStateIn

consumption boundaries on a per-process-startup-config

the referencing process is started.

FunctionGroupSetInstanceRef

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

parameters.

4

ExecutionDependency \* aggr This attribute defines that all processes that are

[ModeDeclaration](#page-129-1) \* iref This represent the applicable functionGroupMode.

ResourceConsumption 0..1 aggr This aggregation provides the ability to define resource

basis.

resourceGroup [ResourceGroup](#page-131-2) 1 ref Reference to an applicable resource group.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWithOptionalValue

<span id="page-132-2"></span>startupConfig [StartupConfig](#page-131-4) 1 ref Reference to a reusable startup configuration with startup

<span id="page-132-3"></span>**Table A.13: StateDependentStartupConfig**

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary information that is attached to a model element. Please note that keys without a value are allowed.

<span id="page-132-6"></span>**Table A.14: TagWithOptionalValue**

The Process terminates only on request from Execution Management.

The Process is allowed to terminate without request from Execution Management.

**Table A.15: TerminationBehaviorEnum**

133 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Class* **StateDependentStartupConfig**

*Class* **TagWithOptionalValue**

*Enumeration* **TerminationBehaviorEnum**

*Literal Description*

<span id="page-132-1"></span>processIsNotSelf Terminating

<span id="page-132-0"></span>processIsSelf Terminating

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

key String 1 attr Defines a key.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-132-4"></span>value String 0..1 attr Defines the corresponding value.

*Note* This enumeration provides options for controlling of how a Process terminates.

*Base ARObject*

*Attribute Type Mult. Kind Note*

*Base ARObject*

execution Dependency

<span id="page-132-5"></span>functionGroup State

resource Consumption

<span id="page-133-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 17-10**

<span id="page-133-2"></span>**B.1.1 Added Traceables in 17-10**

[SWS\_EM\_01016] RestartProcess API [SWS\_EM\_01018] OverrideState API

[\[SWS\\_EM\\_01032\]](#page-44-0) Machine States

[\[SWS\\_EM\\_01110\]](#page-49-4) Off States

[SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[\[SWS\\_EM\\_01001\]](#page-35-0) Execution Dependency error

[SWS\_EM\_01061] OverrideState API interrupt [SWS\_EM\_01062] RestartProcess behaviour [\[SWS\\_EM\\_01107\]](#page-49-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-49-3) State References

[SWS\_EM\_01111] No reference to Off State

[SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02049] State change failed [SWS\_EM\_02050] State change successful

[SWS\_EM\_02056] State change failed [SWS\_EM\_02057] State change successful

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

5

134 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_02044] Machine State change in progress

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02070] ApplicationReturnType Enumeration

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-133-1"></span>**B.1 Constraint and Specification Item History of this document**

4

**Table B.1: Added Traceables in 17-10**

**Number Heading**

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-134-0"></span>**B.1.2 Changed Traceables in 17-10**

[\[SWS\\_EM\\_01014\]](#page-85-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-85-2) Scheduling priority

[SWS\_EM\_01026] State change [SWS\_EM\_01028] GetState API

[\[SWS\\_EM\\_01041\]](#page-85-3) Scheduling FIFO

[\[SWS\\_EM\\_01042\]](#page-85-4) Scheduling Round-Robin

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-45-1) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01030\]](#page-28-1) Start of Application execution [\[SWS\\_EM\\_01033\]](#page-49-0) Application start-up configuration

[SWS\_EM\_01034] Deny State change request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

135 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-41-0) Startup order [\[SWS\\_EM\\_01002\]](#page-32-4) Idle Process State [\[SWS\\_EM\\_01003\]](#page-32-5) Starting Process State [\[SWS\\_EM\\_01004\]](#page-32-6) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-32-7) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-38-1) Application Argument Passing

[SWS\_EM\_02073] Retrieving Function Group State

[\[SWS\\_EM\\_01013\]](#page-49-1) Machine State and Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02071]

[\[SWS\\_EM\\_NA\]](#page-21-1)

4

**Table B.2: Changed Traceables in 17-10**

**Table B.3: Deleted Traceables in 17-10**

136 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01043\]](#page-85-5) Scheduling Other

[SWS\_EM\_01056] State Manager

[\[SWS\\_EM\\_02001\]](#page-99-5)

[SWS\_EM\_02006]

[SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_99999]

none

[\[SWS\\_EM\\_01050\]](#page-34-0) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-34-1) Shutdown Application Executables

[SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System

[\[SWS\\_EM\\_02002\]](#page-100-2) ApplicationClient::~ApplicationClient API [\[SWS\\_EM\\_02003\]](#page-100-3) ApplicationClient::ReportApplicationState API

[\[SWS\\_EM\\_02030\]](#page-99-6) ApplicationClient::ApplicationClient API

[SWS\_EM\_01053] Application State Running [\[SWS\\_EM\\_01055\]](#page-29-2) Application State Termination

[\[SWS\\_EM\\_01060\]](#page-53-0) State change behavior

[\[SWS\\_EM\\_02000\]](#page-96-6) ApplicationState Enumeration

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API

[SWS\_EM\_02031] Application State Reporting

<span id="page-135-0"></span>**B.1.3 Deleted Traceables in 17-10**

<span id="page-135-1"></span>**B.1.4 Added Constraints in 17-10**

[SWS\_EM\_00017] Application Processes

[SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01029] SetMachineState API

[SWS\_EM\_01052] Application State Initializing [SWS\_EM\_01057] Machine State Change arbitration

**Number Heading**

<span id="page-136-0"></span>**B.1.5 Changed Constraints in 17-10**

<span id="page-136-1"></span>**B.1.6 Deleted Constraints in 17-10**

<span id="page-136-3"></span>**B.2.1 Added Traceables in 18-03**

[SWS\_EM\_01044] Machine States Identification

[\[SWS\\_EM\\_01066\]](#page-55-0) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-58-0) Confirm State Changes [SWS\_EM\_01068] Report start-up timeout

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-38-2) Application Argument Zero

[\[SWS\\_EM\\_01073\]](#page-38-3) Simple Arguments

[\[SWS\\_EM\\_01301\]](#page-65-2) Cyclic Execution

[\[SWS\\_EM\\_01308\]](#page-70-1) Random Numbers [\[SWS\\_EM\\_01310\]](#page-71-2) Get Activation Time

[\[SWS\\_EM\\_01305\]](#page-68-1) Worker Pool

[\[SWS\\_EM\\_01302\]](#page-66-0) Cyclic Execution Control

[\[SWS\\_EM\\_01311\]](#page-71-3) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-71-4) Get Next Activation Time

[\[SWS\\_EM\\_01313\]](#page-71-5) Next Activation Time Unknown

[SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful

**Number Heading**

<span id="page-136-2"></span>**B.2 Constraint and Specification Item History of this document**

5

137 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-03**

[\[SWS\\_EM\\_01065\]](#page-54-0) Shutdown state timeout monitoring behavior

[SWS\_EM\_01070] Acknowledgement of termination request [SWS\_EM\_01071] Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-39-2) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-39-3) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-39-4) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-39-5) Long form Arguments without option value

none

none

4

**Table B.4: Added Traceables in 18-03**

5

138 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_02102\]](#page-83-1) Memory control [\[SWS\\_EM\\_02103\]](#page-83-2) CPU usage control

[\[SWS\\_EM\\_02107\]](#page-87-1) Maximum heap

[\[SWS\\_EM\\_02109\]](#page-87-3) Process pre-mapping

<span id="page-137-0"></span>**B.2.2 Changed Traceables in 18-03**

[\[SWS\\_EM\\_01002\]](#page-32-4) Idle Process State [\[SWS\\_EM\\_01003\]](#page-32-5) Starting Process State [\[SWS\\_EM\\_01004\]](#page-32-6) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-32-7) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-38-1) Application Argument Passing

[\[SWS\\_EM\\_01014\]](#page-85-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-85-2) Scheduling priority [SWS\_EM\_01016] Restart Process [SWS\_EM\_01018] Override State

[\[SWS\\_EM\\_01023\]](#page-45-1) Machine State Startup

[\[SWS\\_EM\\_01001\]](#page-35-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-49-1) Machine State and Function Group State

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-41-0) Startup order

[\[SWS\\_EM\\_02104\]](#page-84-3) Core affinity

[\[SWS\\_EM\\_02210\]](#page-103-2)

[SWS\_EM\_02058] State Transition Timeout

[\[SWS\\_EM\\_02106\]](#page-86-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-87-2) Maximum system memory usage

[\[SWS\\_EM\\_02201\]](#page-96-5) ActivationReturnType Enumeration

[\[SWS\\_EM\\_02202\]](#page-97-3) ActivationTimeStampReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-103-3) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-104-3) DeterministicClient::~DeterministicClient API [\[SWS\\_EM\\_02216\]](#page-104-4) DeterministicClient::WaitForNextActivation API

[\[SWS\\_EM\\_02220\]](#page-105-2) DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-106-2) DeterministicClient::GetRandom API

[\[SWS\\_EM\\_02230\]](#page-107-2) DeterministicClient::GetActivationTime API [\[SWS\\_EM\\_02235\]](#page-107-3) DeterministicClient::GetNextActivationTime API

4

**Table B.5: Changed Traceables in 18-03**

139 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_01026] State Change

[SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01028] Get State Information [\[SWS\\_EM\\_01030\]](#page-28-1) Start of Process execution [\[SWS\\_EM\\_01032\]](#page-44-0) Machine States Obtainment [\[SWS\\_EM\\_01033\]](#page-49-0) Application start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-85-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-85-5) Scheduling Other

[\[SWS\\_EM\\_01051\]](#page-34-1) Shutdown Processes [SWS\_EM\_01053] Application State Running

[SWS\_EM\_01061] Override State Interrupt [SWS\_EM\_01062] Restart Process Behavior [\[SWS\\_EM\\_01107\]](#page-49-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-49-3) State References

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful

[\[SWS\\_EM\\_01110\]](#page-49-4) Off States

[\[SWS\\_EM\\_02001\]](#page-99-5)

[\[SWS\\_EM\\_NA\]](#page-21-1)

[\[SWS\\_EM\\_01042\]](#page-85-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-34-0) Start Dependent Processes

[\[SWS\\_EM\\_01055\]](#page-29-2) Initiation of Process termination [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-53-0) Shutdown state change behavior

<span id="page-139-0"></span>**B.2.3 Deleted Traceables in 18-03**

[SWS\_EM\_01056] State Manager [SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_01017] Application Binary Name

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API [SWS\_EM\_02031] Application State Reporting [SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-139-1"></span>**B.2.4 Added Constraints in 18-03**

<span id="page-139-2"></span>**B.2.5 Changed Constraints in 18-03**

<span id="page-139-3"></span>**B.2.6 Deleted Constraints in 18-03**

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

**Table B.6: Deleted Traceables in 18-03**

140 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_02051] Machine State change in progress

**Number Heading**

[SWS\_EM\_02006]

[SWS\_EM\_02071]

none

none

none

<span id="page-140-0"></span>**B.3 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 18-10**

<span id="page-140-1"></span>**B.3.1 Added Traceables in 18-10**

<span id="page-140-2"></span>**B.3.2 Changed Traceables in 18-10**

[\[SWS\\_EM\\_01001\]](#page-35-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-49-1) Machine State and Function Group State

[\[SWS\\_EM\\_01004\]](#page-32-6) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-38-1) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-85-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-85-2) Scheduling priority [SWS\_EM\_01018] Override State

[SWS\_EM\_01026] State Change

[\[SWS\\_EM\\_01023\]](#page-45-1) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01028] Get State Information

[\[SWS\\_EM\\_01041\]](#page-85-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-85-5) Scheduling Other

[\[SWS\\_EM\\_01042\]](#page-85-4) Scheduling Round-Robin

[SWS\_EM\_01053] Execution State Running

[\[SWS\\_EM\\_01066\]](#page-55-0) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-58-0) Confirm State Changes

[\[SWS\\_EM\\_01060\]](#page-53-0) Shutdown state change behavior

[\[SWS\\_EM\\_01033\]](#page-49-0) Process start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

141 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01065\]](#page-54-0) Shutdown state timeout monitoring behavior

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-41-0) Startup order

none

4

**Table B.7: Changed Traceables in 18-10**

**Table B.8: Deleted Traceables in 18-10**

142 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-49-4) Off States

[\[SWS\\_EM\\_02001\]](#page-99-5)

[\[SWS\\_EM\\_02210\]](#page-103-2) [\[SWS\\_EM\\_NA\]](#page-21-1)

none

none

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-38-2) Process Argument Zero

[\[SWS\\_EM\\_01107\]](#page-49-2) Function Group configuration [\[SWS\\_EM\\_01109\]](#page-49-3) Misconfigured Process instances

[\[SWS\\_EM\\_02000\]](#page-96-6) ExecutionState Enumeration

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[\[SWS\\_EM\\_02109\]](#page-87-3) Process pre-mapping

<span id="page-141-0"></span>**B.3.3 Deleted Traceables in 18-10**

<span id="page-141-1"></span>**B.3.4 Added Constraints in 18-10**

<span id="page-141-2"></span>**B.3.5 Changed Constraints in 18-10**

[SWS\_EM\_01044] Machine States Identification

[SWS\_EM\_01108] Function Group State [SWS\_EM\_01111] No reference to Off State

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-100-2) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-100-3) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-99-6) ExecutionClient::ExecutionClient API

[SWS\_EM\_02070] ExecutionReturnType Enumeration

[SWS\_EM\_01070] Acknowledgement of termination request [SWS\_EM\_01071] Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-39-2) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-39-3) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-39-4) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-39-5) Long form Arguments without option value

<span id="page-142-0"></span>**B.3.6 Deleted Constraints in 18-10**

<span id="page-142-2"></span>**B.4.1 Added Traceables in R19-03**

[\[SWS\\_EM\\_02250\]](#page-45-3) Machine State Startup

<span id="page-142-3"></span>**B.4.2 Changed Traceables in R19-03**

[\[SWS\\_EM\\_01013\]](#page-49-1) Function Group State [\[SWS\\_EM\\_01014\]](#page-85-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-85-2) Scheduling priority

[SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01001\]](#page-35-0) Execution Dependency error [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-38-1) Process Argument Passing

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-49-4) Off States

[\[SWS\\_EM\\_02251\]](#page-54-1) State transition - restart behavior

**Number Heading**

<span id="page-142-1"></span>**B.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 19-03**

[SWS\_EM\_02252] State transition - Process termination timeout reporting [\[SWS\\_EM\\_02253\]](#page-55-1) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02255\]](#page-54-2) State transition - Process termination timeout reaction [SWS\_EM\_02256] State transition - Process start-up timeout reaction

[\[SWS\\_EM\\_01023\]](#page-45-1) Self initiation of Machine State Startup transition

[\[SWS\\_EM\\_01065\]](#page-54-0) State transition - Process termination timeout monitoring

[\[SWS\\_EM\\_01109\]](#page-49-3) Misconfigured Process - not assigned to a Function Group

5

143 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[\[SWS\\_EM\\_01060\]](#page-53-0) State transition - termination behavior

[\[SWS\\_EM\\_01067\]](#page-58-0) Finish of a successful state transition

[SWS\_EM\_01400] Execution Dependency resolution

[\[SWS\\_EM\\_01066\]](#page-55-0) State transition - start behavior

[\[SWS\\_EM\\_02254\]](#page-49-5) Misconfigured Process - assigned to more than one Function Group

**Table B.9: Added Traceables in R19-03**

none

4

**Table B.10: Changed Traceables in R19-03**

**Table B.11: Deleted Traceables in R19-03**

144 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_02241\]](#page-45-2) Machine State Startup Completion

[SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [\[SWS\\_EM\\_02002\]](#page-100-2) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-100-3) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-99-6) ExecutionClient::ExecutionClient API [SWS\_EM\_02070] ExecutionReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-103-3) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-104-3) DeterministicClient::~DeterministicClient API [\[SWS\\_EM\\_02216\]](#page-104-4) DeterministicClient::WaitForNextActivation API

[\[SWS\\_EM\\_02220\]](#page-105-2) DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-106-2) DeterministicClient::GetRandom API

[\[SWS\\_EM\\_02230\]](#page-107-2) DeterministicClient::GetActivationTime API [\[SWS\\_EM\\_02235\]](#page-107-3) DeterministicClient::GetNextActivationTime API

<span id="page-143-0"></span>**B.4.3 Deleted Traceables in R19-03**

<span id="page-143-1"></span>**B.4.4 Added Constraints in R19-03**

<span id="page-143-2"></span>**B.4.5 Changed Constraints in R19-03**

<span id="page-143-3"></span>**B.4.6 Deleted Constraints in R19-03**

none

none

none

**Number Heading**

[\[SWS\\_EM\\_02245\]](#page-57-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-39-1) Process specific Environment Variables

[\[SWS\\_EM\\_02000\]](#page-96-6) [\[SWS\\_EM\\_02001\]](#page-99-5) [\[SWS\\_EM\\_02201\]](#page-96-5) [\[SWS\\_EM\\_02202\]](#page-97-3) [\[SWS\\_EM\\_02210\]](#page-103-2)

<span id="page-144-0"></span>**B.5 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R19-11**

[\[SWS\\_EM\\_01404\]](#page-32-2) Terminating Process State after Termination Request [\[SWS\\_EM\\_01405\]](#page-32-3) Terminating Process State after Terminating Report

[\[SWS\\_EM\\_02258\]](#page-54-3) State transition - Process termination timeout reporting [\[SWS\\_EM\\_02259\]](#page-55-2) State transition - Process start-up timeout reporting [\[SWS\\_EM\\_02260\]](#page-55-3) State transition - Process start-up timeout reaction

5

145 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-144-1"></span>**B.5.1 Added Traceables in R19-11**

[\[SWS\\_EM\\_01401\]](#page-31-1) Process Self Reporting

[\[SWS\\_EM\\_01402\]](#page-31-2) Implicit Running Process State [\[SWS\\_EM\\_01403\]](#page-101-5) Reporting Non-reporting Process

[SWS\_EM\_02257] Recovery Action API Security

[SWS\_EM\_02261] Enter Unrecoverable State

[SWS\_EM\_02262] Enter Unrecoverable State Behavior

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-100-2) [\[SWS\\_EM\\_02003\]](#page-100-3) [\[SWS\\_EM\\_02030\]](#page-99-6) [\[SWS\\_EM\\_02211\]](#page-103-3) [\[SWS\\_EM\\_02215\]](#page-104-3) [\[SWS\\_EM\\_02216\]](#page-104-4) [\[SWS\\_EM\\_02220\]](#page-105-2) [\[SWS\\_EM\\_02225\]](#page-106-2) [\[SWS\\_EM\\_02230\]](#page-107-2) [\[SWS\\_EM\\_02235\]](#page-107-3)

[\[SWS\\_EM\\_02263\]](#page-109-2) [\[SWS\\_EM\\_02264\]](#page-109-3) [\[SWS\\_EM\\_02265\]](#page-110-2) [\[SWS\\_EM\\_02266\]](#page-110-3) [\[SWS\\_EM\\_02267\]](#page-111-2) [\[SWS\\_EM\\_02268\]](#page-111-3) [\[SWS\\_EM\\_02269\]](#page-112-2) [\[SWS\\_EM\\_02270\]](#page-112-3) [\[SWS\\_EM\\_02271\]](#page-113-3) [\[SWS\\_EM\\_02272\]](#page-113-4) [\[SWS\\_EM\\_02273\]](#page-113-5) [\[SWS\\_EM\\_02274\]](#page-114-2) [\[SWS\\_EM\\_02275\]](#page-114-3)

4

**Number Heading**

[\[SWS\\_EM\\_02297\]](#page-59-0) StateClient usage restriction

[\[SWS\\_EM\\_02299\]](#page-91-2) Availability of a Trust Anchor

[\[SWS\\_EM\\_02305\]](#page-93-1) Failed authenticity checks

[\[SWS\\_EM\\_02309\]](#page-94-2) Strict Mode - Executables

[\[SWS\\_EM\\_01001\]](#page-35-0) Execution Dependency error

<span id="page-145-0"></span>**B.5.2 Changed Traceables in R19-11**

[\[SWS\\_EM\\_01002\]](#page-32-4) Idle Process State [\[SWS\\_EM\\_01003\]](#page-32-5) Starting Process State

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-41-0) Startup order

[\[SWS\\_EM\\_02307\]](#page-94-0) Strict Mode - Execution manifest

[\[SWS\\_EM\\_02308\]](#page-94-1) Strict Mode - Service Instance manifests

[\[SWS\\_EM\\_02306\]](#page-93-2) Machine Manifest

[\[SWS\\_EM\\_02298\]](#page-117-2) Canceling ongoing state transition

[\[SWS\\_EM\\_02300\]](#page-91-3) Integrity and Authenticity of processed [Machine Manifest](#page-12-6)

[\[SWS\\_EM\\_02303\]](#page-91-6) Integrity and Authenticity of processed [Execution Manifests](#page-12-8)

[\[SWS\\_EM\\_02304\]](#page-92-0) Integrity and Authenticity of processed [Service Instance Manifests](#page-13-12)

**Table B.12: Added Traceables in R19-11**

5

146 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02301\]](#page-91-4) Integrity and Authenticity of each [Executable](#page-11-1) [\[SWS\\_EM\\_02302\]](#page-91-5) Integrity and Authenticity of shared objects

[\[SWS\\_EM\\_02276\]](#page-115-2) [\[SWS\\_EM\\_02277\]](#page-115-3) [\[SWS\\_EM\\_02278\]](#page-116-1) [\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02281\]](#page-120-3) [\[SWS\\_EM\\_02282\]](#page-120-4) [\[SWS\\_EM\\_02283\]](#page-121-2) [\[SWS\\_EM\\_02284\]](#page-122-5) [\[SWS\\_EM\\_02286\]](#page-122-3) [\[SWS\\_EM\\_02287\]](#page-123-2) [\[SWS\\_EM\\_02288\]](#page-123-3) [\[SWS\\_EM\\_02289\]](#page-124-1) [\[SWS\\_EM\\_02290\]](#page-121-3) [\[SWS\\_EM\\_02291\]](#page-122-4) [\[SWS\\_EM\\_02292\]](#page-123-4)

4

[\[SWS\\_EM\\_01004\]](#page-32-6) Running Process State of Reporting Processes

[\[SWS\\_EM\\_01023\]](#page-45-1) Self initiation of Machine State Startup transition

[\[SWS\\_EM\\_01030\]](#page-28-1) Restriction of process creation right for Processes

**Number Heading**

[\[SWS\\_EM\\_01006\]](#page-32-7) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-38-1) Process Argument Passing

[\[SWS\\_EM\\_01013\]](#page-49-1) Function Group State [\[SWS\\_EM\\_01014\]](#page-85-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-85-2) Scheduling priority [SWS\_EM\_01016] Process Restart

[SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01032\]](#page-44-0) Machine States configuration [\[SWS\\_EM\\_01033\]](#page-49-0) Process start-up configuration

[\[SWS\\_EM\\_01042\]](#page-85-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-34-0) Start Dependent Processes [\[SWS\\_EM\\_01051\]](#page-34-1) Termination of Processes

[SWS\_EM\_01062] Process Restart Behavior [SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful

[\[SWS\\_EM\\_01055\]](#page-29-2) Initiation of Process termination

[\[SWS\\_EM\\_01066\]](#page-55-0) State transition - start behavior

[\[SWS\\_EM\\_01072\]](#page-38-2) Process Argument Zero [\[SWS\\_EM\\_01073\]](#page-38-3) Simple Arguments

[\[SWS\\_EM\\_01107\]](#page-49-2) Function Group configuration

[\[SWS\\_EM\\_01110\]](#page-49-4) Off States

[\[SWS\\_EM\\_01301\]](#page-65-2) Cyclic Execution

[\[SWS\\_EM\\_01067\]](#page-58-0) Finish of a successful state transition

[\[SWS\\_EM\\_01074\]](#page-39-2) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-39-3) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-39-4) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-39-5) Long form Arguments without option value

[SWS\_EM\_01071] Premature Termination of a Reporting Process

[\[SWS\\_EM\\_01060\]](#page-53-0) State transition - termination behavior

[\[SWS\\_EM\\_01065\]](#page-54-0) State transition - Process termination timeout monitoring

[\[SWS\\_EM\\_01109\]](#page-49-3) Misconfigured Process - not assigned to a Function Group

5

147 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01041\]](#page-85-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-85-5) Scheduling Other

4

**Number Heading**

[\[SWS\\_EM\\_01305\]](#page-68-1) Worker Pool

[\[SWS\\_EM\\_01302\]](#page-66-0) Cyclic Execution Control

[\[SWS\\_EM\\_01304\]](#page-66-2) Service Modification

[\[SWS\\_EM\\_01308\]](#page-70-1) Random Numbers [\[SWS\\_EM\\_01310\]](#page-71-2) Get Activation Time

[\[SWS\\_EM\\_01303\]](#page-66-1) Cyclic Execution Control Sequence

[\[SWS\\_EM\\_01306\]](#page-68-2) Processing Container Objects

[\[SWS\\_EM\\_01313\]](#page-71-5) Next Activation Time Unknown

[\[SWS\\_EM\\_01353\]](#page-67-2) Event-triggered Cycle Activation [SWS\_EM\_02076] Get Process States Information [SWS\_EM\_02077] Process State Transition Event

[\[SWS\\_EM\\_02106\]](#page-86-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-87-2) Maximum system memory usage

[\[SWS\\_EM\\_02241\]](#page-45-2) Machine State Startup Completion [SWS\_EM\_02242] Further Function Group State Changes [\[SWS\\_EM\\_02243\]](#page-30-2) Handling Execution State Running [SWS\_EM\_02244] Handling Execution State Terminating

[\[SWS\\_EM\\_02245\]](#page-57-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-39-1) Process specific Environment Variables [\[SWS\\_EM\\_02247\]](#page-40-1) Machine specific Environment Variables [\[SWS\\_EM\\_02248\]](#page-40-2) Environment Variables precedence

[\[SWS\\_EM\\_02249\]](#page-40-3) Missing value from Environment Variable definition

[\[SWS\\_EM\\_02253\]](#page-55-1) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02255\]](#page-54-2) State transition - Process termination timeout reaction

[\[SWS\\_EM\\_02254\]](#page-49-5) Misconfigured Process - assigned to more than one Function Group

**Table B.13: Changed Traceables in R19-11**

148 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01311\]](#page-71-3) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-71-4) Get Next Activation Time

[\[SWS\\_EM\\_01351\]](#page-67-0) Execution Cycle Time [\[SWS\\_EM\\_01352\]](#page-67-1) Execution Cycle Timeout

[\[SWS\\_EM\\_02102\]](#page-83-1) Memory control [\[SWS\\_EM\\_02103\]](#page-83-2) CPU usage control

[\[SWS\\_EM\\_02107\]](#page-87-1) Maximum heap

[\[SWS\\_EM\\_02109\]](#page-87-3) Process pre-mapping

[\[SWS\\_EM\\_02250\]](#page-45-3) Machine State Startup

[\[SWS\\_EM\\_02251\]](#page-54-1) State transition - restart behavior

[\[SWS\\_EM\\_02104\]](#page-84-3) Core affinity

<span id="page-148-0"></span>**B.5.3 Deleted Traceables in R19-11**

[SWS\_EM\_01018] Enter Safe State [SWS\_EM\_01026] State Change

[SWS\_EM\_01028] Get State Information

[SWS\_EM\_01005] Terminating Process State

[SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01053] Execution State Running [SWS\_EM\_01061] Enter Safe State Behavior

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[SWS\_EM\_02252] State transition - Process termination timeout reporting [SWS\_EM\_02256] State transition - Process start-up timeout reaction

**Table B.14: Deleted Traceables in R19-11**

149 of 149 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01070] Acknowledgement of termination request

[SWS\_EM\_01400] Execution Dependency resolution

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful [SWS\_EM\_02058] State Transition Timeout

<span id="page-148-1"></span>**B.5.4 Added Constraints in R19-11**

<span id="page-148-2"></span>**B.5.5 Changed Constraints in R19-11**

<span id="page-148-3"></span>**B.5.6 Deleted Constraints in R19-11**

none

none

none

**Number Heading**