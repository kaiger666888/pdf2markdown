• Clarification on error handling during Function Group State transition

• Clarification on interaction between Platform Health Management and

• Clarified handling of unexpected

• [ara::exec::StateClient](#page-122-0) API updated (constructor token removed) • Invalid state transitions identified and

[DeterministicClient](#page-110-0) API and

Management API and semantics • Update process lifecycle (terminating

• Added Deterministic Synchronization

[ara::exec::ExecErrc](#page-126-0)

Execution Management

Process termination

handling defined • [ara::exec::-](#page-110-0)

behaviour clarified

report optional)

• EM-PHM interaction

support

1 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Further refinement of State

**Document Title** Specification of Execution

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

**Document Identification No** 721

Management

**Document Change History**

• Changes to

• Further refinement of State

platform

Processes

Core types

semantics

Execution

Actions

Management

execution

• Initial release

2 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Final to published

Management API and semantics • Introduced support for trusted

• Added support for non-reporting

• Execution Management API uses

• Changed Document Status from

• Refinement of State Management

• Updated Process lifecycle to clarify Process and Execution States • Updated Application Recovery

• Document structure modified to

reflect current template

• Deterministic Execution • Resource Limitation • State Management

• Fault Tolerance elaboration

• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

• Resource limitation and deterministic

• Refinement of Deterministic

2019-11-28 R19-11 AUTOSAR

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

Release

AUTOSAR Release Management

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

3 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

an absolute requirement of the specification.

document are to be interpreted as follows.

**Disclaimer**

writing from the publisher.

**Requirement Levels**

force of these words.

the specification.

different course.

and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

4 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

this label.

provides.)

another vendor may omit the same item.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and abbreviations](#page-11-0) 12

[3 Related documentation](#page-15-0) 16

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other Functional Clusters](#page-18-0) 19

[6 Requirements Tracing](#page-19-0) 20

[7 Functional specification](#page-24-0) 25

5 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Further applicable specification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Known Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[5.1 Protocol layer dependencies](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19

[6.1 Not applicable requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 Functional Cluster Lifecyle](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.1 Startup](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.2 Shutdown](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.3 Restart](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2 Technical Overview](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 Application](#page-25-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Adaptive Application](#page-25-6) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.3 Executable](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.4 Modelled Process](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.5 Execution Manifest](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.6 Machine Manifest](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.7 Manifest Format](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3 Execution Management Responsibilities](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.3.1 Error handling](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4 Process Lifecycle Management](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.1 Execution State](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.1.1 Initialization](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.1.2 Termination](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.1.3 Unexpected Termination](#page-33-1) . . . . . . . . . . . . . . . . 34 [7.4.1.4 Application Reporting](#page-34-0) . . . . . . . . . . . . . . . . . 35 [7.4.2 Process States](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.4.2.1 Synchronization with Platform Health Management](#page-36-0) . 37 [7.4.3 Startup and Termination](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [7.4.3.1 Execution Dependency](#page-37-1) . . . . . . . . . . . . . . . . . 38 [7.4.3.2 Arguments](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43

[1.1 What is Execution Management?](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-9-2) . . . . . . . . . . . . 10

**Contents**

[7.4.3.3 Environment Variables](#page-42-1) . . . . . . . . . . . . . . . . . 43 [7.4.4 Machine Startup Sequence](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [7.5 State Management](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.1 Overview](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.2 Machine State](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.2.1 Startup](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.5.2.2 Shutdown/Restart](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [7.5.3 Function Group State](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [7.5.4 State Interaction](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.5.5 State Transition](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.6 Deterministic Execution](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.6.1 Determinism](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.6.1.1 Time Determinism](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [7.6.1.2 Data Determinism](#page-66-1) . . . . . . . . . . . . . . . . . . . 67 [7.6.1.3 Full Determinism](#page-66-2) . . . . . . . . . . . . . . . . . . . . 67 [7.6.2 Deterministic Client](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [7.6.3 Cyclic Deterministic Execution](#page-70-0) . . . . . . . . . . . . . . . . . 71 [7.6.3.1 Control of Cyclic Execution](#page-70-1) . . . . . . . . . . . . . . 71 [7.6.3.2 Worker Pool](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . 74 [7.6.3.3 Random Numbers](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [7.6.3.4 Time Stamps](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . 77 [7.6.3.5 Real-Time Resources](#page-77-0) . . . . . . . . . . . . . . . . . 78 [7.6.4 Deterministic Synchronization](#page-80-0) . . . . . . . . . . . . . . . . . 81 [7.6.4.1 DeterministicSyncMaster](#page-80-1) . . . . . . . . . . . . . . . 81 [7.6.4.2 Synchronization Control Messages](#page-84-0) . . . . . . . . . . 85

[7.7 Resource Limitation](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.7.1 Resource Configuration](#page-87-1) . . . . . . . . . . . . . . . . . . . . . 88 [7.7.2 Resource Monitoring](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [7.7.3 Application-level Resource Configuration](#page-90-0) . . . . . . . . . . . 91 [7.7.3.1 CPU Usage](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . 91 [7.7.3.2 Core Affinity](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . . 91 [7.7.3.3 Scheduling](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . 92 [7.7.3.4 Memory Budget and Monitoring](#page-92-0) . . . . . . . . . . . . 93 [7.7.3.5 Working Folder](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95

[7.8 Fault Tolerance](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.8.1 Introduction](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.8.2 Scope](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.8.3 Threat Model](#page-95-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.8.4 Execution Management internal Error handling](#page-96-0) . . . . . . . . 97 [7.9 Security](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.1 Trusted Platform](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . 99

[8 API specification](#page-103-0) 104

6 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[8.1 Type Definitions](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

[7.9.1.1 Handling of failed authenticity checks](#page-100-0) . . . . . . . . . 101 [7.9.2 Identity and Access Management](#page-102-0) . . . . . . . . . . . . . . . 103

[8.1.1 ExecutionState](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [8.1.2 ActivationReturnType](#page-103-3) . . . . . . . . . . . . . . . . . . . . . . 104 [8.1.3 DeterministicClient::TimeStamp](#page-104-0) . . . . . . . . . . . . . . . . 105 [8.1.4 ExecutionError](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [8.1.5 ExecutionErrorEvent](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . 106 [8.1.5.1 ExecutionErrorEvent::executionError](#page-105-1) . . . . . . . . . 106 [8.1.5.2 ExecutionErrorEvent::functionGroup](#page-105-2) . . . . . . . . . 106

[8.2 Class Definitions](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.2.1 ExecutionClient class](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . 107 [8.2.1.1 ExecutionClient::ExecutionClient](#page-106-2) . . . . . . . . . . . 107 [8.2.1.2 ExecutionClient::~ExecutionClient](#page-107-0) . . . . . . . . . . 108 [8.2.1.3 ExecutionClient::ReportExecutionState](#page-107-1) . . . . . . . . 108 [8.2.2 WorkerRunnable class](#page-107-2) . . . . . . . . . . . . . . . . . . . . . 108 [8.2.2.1 WorkerRunnable::Run](#page-108-0) . . . . . . . . . . . . . . . . . 109 [8.2.3 WorkerThread class](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . 109 [8.2.3.1 WorkerThread::WorkerThread](#page-109-0) . . . . . . . . . . . . . 110 [8.2.3.2 WorkerThread::~WorkerThread](#page-109-1) . . . . . . . . . . . . 110 [8.2.3.3 WorkerThread::GetRandom](#page-109-2) . . . . . . . . . . . . . . 110 [8.2.4 DeterministicClient class](#page-110-1) . . . . . . . . . . . . . . . . . . . . 111 [8.2.4.1 DeterministicClient::DeterministicClient](#page-110-2) . . . . . . . 111 [8.2.4.2 DeterministicClient::~DeterministicClient](#page-110-3) . . . . . . . 111 [8.2.4.3 DeterministicClient::WaitForActivation](#page-111-0) . . . . . . . . 112 [8.2.4.4 DeterministicClient::RunWorkerPool](#page-111-1) . . . . . . . . . 112 [8.2.4.5 DeterministicClient::GetRandom](#page-112-0) . . . . . . . . . . . 113 [8.2.4.6 DeterministicClient::SetRandomSeed](#page-112-1) . . . . . . . . 113 [8.2.4.7 DeterministicClient::GetActivationTime](#page-113-0) . . . . . . . . 114 [8.2.4.8 DeterministicClient::GetNextActivationTime](#page-113-1) . . . . . 114 [8.2.5 FunctionGroup class](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . 114 [8.2.5.1 FunctionGroup::Create](#page-114-0) . . . . . . . . . . . . . . . . . 115 [8.2.5.2 FunctionGroup::FunctionGroup](#page-114-1) . . . . . . . . . . . . 115 [8.2.5.3 FunctionGroup::FunctionGroup \(Copy Constructor\)](#page-115-0) . 116 [8.2.5.4 FunctionGroup::FunctionGroup \(Move Constructor\)](#page-115-1) . 116 [8.2.5.5 FunctionGroup::operator= \(Copy assignment operator\)1](#page-116-0)17 [8.2.5.6 FunctionGroup::operator= \(Move assignment operator\)1](#page-116-1)17 [8.2.5.7 FunctionGroup::~FunctionGroup](#page-116-2) . . . . . . . . . . . 117 [8.2.5.8 FunctionGroup::operator==](#page-117-0) . . . . . . . . . . . . . . 118 [8.2.5.9 FunctionGroup::operator!=](#page-117-1) . . . . . . . . . . . . . . . 118 [8.2.6 FunctionGroupState class](#page-117-2) . . . . . . . . . . . . . . . . . . . . 118 [8.2.6.1 FunctionGroupState::Create](#page-118-0) . . . . . . . . . . . . . . 119 [8.2.6.2 FunctionGroupState::FunctionGroupState](#page-119-0) . . . . . . 120

[8.2.6.3 FunctionGroupState::FunctionGroupState \(Copy](#page-119-1)

[8.2.6.4 FunctionGroupState::FunctionGroupState \(Move](#page-119-2)

[8.2.6.5 FunctionGroupState::operator= \(Copy assignment](#page-120-0)

7 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Constructor\)](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . 120

[Constructor\)](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . 120

[operator\)](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . 121

[8.2.6.6 FunctionGroupState::operator= \(Move assignment](#page-120-1)

[8.3 Errors](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.3.1 Execution Management error codes](#page-126-2) . . . . . . . . . . . . . . 127 [8.3.2 ExecException type](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . 128 [8.3.2.1 ExecException::ExecException](#page-127-1) . . . . . . . . . . . . 128 [8.3.3 GetExecErrorDomain function](#page-127-2) . . . . . . . . . . . . . . . . . 128 [8.3.4 MakeErrorCode function](#page-128-0) . . . . . . . . . . . . . . . . . . . . 129 [8.3.5 ExecErrorDomain type](#page-128-1) . . . . . . . . . . . . . . . . . . . . . 129 [8.3.5.1 ExecErrorDomain::ExecErrorDomain](#page-128-2) . . . . . . . . . 129 [8.3.5.2 ExecErrorDomain::Name](#page-129-0) . . . . . . . . . . . . . . . 130 [8.3.5.3 ExecErrorDomain::Message](#page-129-1) . . . . . . . . . . . . . . 130 [8.3.5.4 ExecErrorDomain::ThrowAsException](#page-130-0) . . . . . . . . 131

[9 Service Interfaces](#page-131-0) 132

[A Mentioned Manifest Elements](#page-132-0) 133

[B History of Constraints and Specification Items](#page-144-0) 145

[to AUTOSAR Release 17-10](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . 145 [B.1.1 Added Traceables in 17-10](#page-144-2) . . . . . . . . . . . . . . . . . . . 145 [B.1.2 Changed Traceables in 17-10](#page-145-0) . . . . . . . . . . . . . . . . . . 146 [B.1.3 Deleted Traceables in 17-10](#page-146-0) . . . . . . . . . . . . . . . . . . 147 [B.1.4 Added Constraints in 17-10](#page-147-0) . . . . . . . . . . . . . . . . . . . 148 [B.1.5 Changed Constraints in 17-10](#page-147-1) . . . . . . . . . . . . . . . . . 148 [B.1.6 Deleted Constraints in 17-10](#page-147-2) . . . . . . . . . . . . . . . . . . 148

[to AUTOSAR Release 18-03](#page-147-3) . . . . . . . . . . . . . . . . . . . . . . . . 148 [B.2.1 Added Traceables in 18-03](#page-147-4) . . . . . . . . . . . . . . . . . . . 148 [B.2.2 Changed Traceables in 18-03](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [B.2.3 Deleted Traceables in 18-03](#page-150-0) . . . . . . . . . . . . . . . . . . 151 [B.2.4 Added Constraints in 18-03](#page-150-1) . . . . . . . . . . . . . . . . . . . 151 [B.2.5 Changed Constraints in 18-03](#page-151-0) . . . . . . . . . . . . . . . . . 152 [B.2.6 Deleted Constraints in 18-03](#page-151-1) . . . . . . . . . . . . . . . . . . 152

[to AUTOSAR Release 18-10](#page-151-2) . . . . . . . . . . . . . . . . . . . . . . . . 152 [B.3.1 Added Traceables in 18-10](#page-151-3) . . . . . . . . . . . . . . . . . . . 152

[B.1 Constraint and Specification Item History of this document according](#page-144-1)

[B.2 Constraint and Specification Item History of this document according](#page-147-3)

[B.3 Constraint and Specification Item History of this document according](#page-151-2)

8 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[8.2.6.7 FunctionGroupState::~FunctionGroupState](#page-120-2) . . . . . 121 [8.2.6.8 FunctionGroupState::operator==](#page-121-0) . . . . . . . . . . . 122 [8.2.6.9 FunctionGroupState::operator!=](#page-121-1) . . . . . . . . . . . . 122 [8.2.7 StateClient class](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.2.7.1 StateClient::StateClient](#page-122-1) . . . . . . . . . . . . . . . . 123 [8.2.7.2 StateClient::~StateClient](#page-123-0) . . . . . . . . . . . . . . . . 124 [8.2.7.3 StateClient::SetState](#page-123-1) . . . . . . . . . . . . . . . . . . 124 [8.2.7.4 StateClient::GetInitialMachineStateTransitionResult](#page-124-0) . 125 [8.2.7.5 StateClient::GetExecutionError](#page-125-0) . . . . . . . . . . . . 126

[operator\)](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . 121

[B.3.2 Changed Traceables in 18-10](#page-151-4) . . . . . . . . . . . . . . . . . . 152 [B.3.3 Deleted Traceables in 18-10](#page-153-0) . . . . . . . . . . . . . . . . . . 154 [B.3.4 Added Constraints in 18-10](#page-153-1) . . . . . . . . . . . . . . . . . . . 154 [B.3.5 Changed Constraints in 18-10](#page-153-2) . . . . . . . . . . . . . . . . . 154 [B.3.6 Deleted Constraints in 18-10](#page-153-3) . . . . . . . . . . . . . . . . . . 154

[to AUTOSAR Release 19-03](#page-153-4) . . . . . . . . . . . . . . . . . . . . . . . . 154 [B.4.1 Added Traceables in R19-03](#page-153-5) . . . . . . . . . . . . . . . . . . 154 [B.4.2 Changed Traceables in R19-03](#page-154-0) . . . . . . . . . . . . . . . . . 155 [B.4.3 Deleted Traceables in R19-03](#page-154-1) . . . . . . . . . . . . . . . . . 155 [B.4.4 Added Constraints in R19-03](#page-155-0) . . . . . . . . . . . . . . . . . . 156 [B.4.5 Changed Constraints in R19-03](#page-155-1) . . . . . . . . . . . . . . . . 156 [B.4.6 Deleted Constraints in R19-03](#page-155-2) . . . . . . . . . . . . . . . . . 156

[to AUTOSAR Release R19-11](#page-155-3) . . . . . . . . . . . . . . . . . . . . . . . 156 [B.5.1 Added Traceables in R19-11](#page-155-4) . . . . . . . . . . . . . . . . . . 156 [B.5.2 Changed Traceables in R19-11](#page-157-0) . . . . . . . . . . . . . . . . . 158 [B.5.3 Deleted Traceables in R19-11](#page-159-0) . . . . . . . . . . . . . . . . . 160 [B.5.4 Added Constraints in R19-11](#page-160-0) . . . . . . . . . . . . . . . . . . 161 [B.5.5 Changed Constraints in R19-11](#page-160-1) . . . . . . . . . . . . . . . . 161 [B.5.6 Deleted Constraints in R19-11](#page-160-2) . . . . . . . . . . . . . . . . . 161

[B.4 Constraint and Specification Item History of this document according](#page-153-4)

[B.5 Constraint and Specification Item History of this document according](#page-155-3)

9 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-0"></span>**1 Introduction and functional overview**

tional cluster within the [Adaptive Platform Foundation](#page-14-0).

[System](#page-13-1) to perform run-time scheduling of [Applications](#page-13-0).

<span id="page-9-1"></span>**1.1 What is Execution Management?**

[AUTOSAR Adaptive Platform](#page-14-1) [Machines](#page-14-4).

[AUTOSAR Adaptive Platform](#page-14-1).

[7.6\)](#page-65-0), and Security (Section [7.9\)](#page-98-0).

This document is the software specification of the [Execution Management](#page-12-0) func-

[Execution Management](#page-12-0) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of [Appli](#page-13-0)[cations](#page-13-0). [Execution Management](#page-12-0) works with, and configures, the [Operating](#page-13-1)

Chapter [7](#page-24-0) describes how [Execution Management](#page-12-0) concepts are realized within the

[Execution Management](#page-12-0) is the functional cluster within the [Adaptive Platform](#page-14-0) [Foundation](#page-14-0) that is responsible for platform initialization and the startup and shutdown of [Modelled Processes](#page-11-1). [Modelled Processes](#page-11-1) are self-contained, e.g. have internal control of thread creation. [Execution Management](#page-12-0) performs these tasks using information contained within one or more [Manifest](#page-14-2) content such as when and how [Executables](#page-14-3) should be started. [Execution Management](#page-12-0) also provides support for State Management (see Section [7.5\)](#page-46-0), Deterministic Execution (see Section

The [Execution Management](#page-12-0) functional cluster is part of the [AUTOSAR Adaptive](#page-14-1) [Platform](#page-14-1). However, the [AUTOSAR Adaptive Platform](#page-14-1) is usually not exclusively used within a single AUTOSAR System as the vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform*. The System design for the entire vehicle will therefore cover both *AUTOSAR Classic Platform* ECUs as well as

The set of programming interfaces to the [Adaptive Applications](#page-13-2) is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include

[Execution Management](#page-12-0), in common with other [Applications](#page-13-0) is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-12-0) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and user-level [Applications](#page-13-0). Therefore, Execution Management has no standardized dependencies. The launching order of [Applica](#page-13-0)[tions](#page-13-0) is derived by [Execution Management](#page-12-0) according to the specification defined in this document to ensure proper startup of the [AUTOSAR Adaptive Platform](#page-14-1).

10 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

those of [Execution Management](#page-12-0) specified in Chapter [8.](#page-103-0)

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-12-1) functional cluster [\[1\]](#page-15-2) of the [Adaptive Platform](#page-14-0) [Foundation](#page-14-0). In order to use the Adaptive AUTOSAR Services, the functional clusters in the [Adaptive Platform Foundation](#page-14-0) must be properly initialized beforehand. Please refer to the respective specifications regarding more information on [Communi-](#page-12-1)

11 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cation Management](#page-12-1).

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

**Term Description**

<span id="page-11-2"></span>process

<span id="page-11-1"></span>Modelled Process

<span id="page-11-3"></span>Reporting Process

<span id="page-11-4"></span>Non-reporting Process

<span id="page-11-5"></span>Companion Process

<span id="page-11-7"></span>Self-terminating Process

<span id="page-11-6"></span>Unexpected Self-termination

All technical terms used throughout this document – except the ones listed here – can

A [process](#page-11-2) refers to the OS concept of a running process. **Attention:** [process](#page-11-2) is **not equal** to [Modelled Process](#page-11-1) (see below). Hence each [Modelled Process](#page-11-1) has at some time a related (OS) process but a process may not always have a related

A [Modelled Process](#page-11-1) is an instance of an [Executable](#page-14-3) to be executed on a [Machine](#page-14-4) and has a 1:1 association with the ARXML/Meta-Model element [Process](#page-138-0). This document also uses the term process (without the "modelled" prefix) to refer to

A type of [Modelled Process](#page-11-1) with an associated [Executable](#page-14-3) where [reportingBehavior](#page-135-0) is omitted ([TPS\_MANI\_01279]) or set to [reportsExecutionState](#page-135-1). A [Reporting Process](#page-11-3) is expected to report its Execution State to [Execution Manage-](#page-12-0)

A type of [Modelled Process](#page-11-1) with an associated [Executable](#page-14-3) where [reportingBehavior](#page-135-0) set to [doesNotReportExecu](#page-135-2)[tionState](#page-135-2) ([TPS\_MANI\_01279]). A [Non-reporting Pro](#page-11-4)[cess](#page-11-4) is **not** expected to report its Execution State to [Execution](#page-12-0)

A type of [Reporting Process](#page-11-3) that is associated with [Non-re](#page-11-4)[porting Process](#page-11-4) and used to determine when functionality expected from [Non-reporting Process](#page-11-4) is available. Whenever functional dependencies on [Non-reporting Processes](#page-11-4) exist, the integrator can configure proxy [Execution Depen](#page-12-2)[dencies](#page-12-2) on the [Companion Process](#page-11-5) and make the [Compan](#page-11-5)[ion Process](#page-11-5) [kRunning](#page-103-4) reporting conditional on monitored

A type of [Modelled Process](#page-11-1) that has [terminationBehav](#page-142-0)[ior](#page-142-0) configured to [processIsSelfTerminating](#page-143-0). This type of [Modelled Process](#page-11-1) is allowed to self initiate termination procedure (i.e. just terminate with exit status EXIT\_SUCCESS), or wait for [Execution Management](#page-12-0) to initiate termination procedure

The event consumed by [Execution Management](#page-12-0) when a [Modelled Process](#page-11-1) terminates without justified reason, for ex-

• termination before reporting [kRunning](#page-103-4).

• termination without prior request where [termination-](#page-142-0)[Behavior](#page-142-0) is configured to [processIsNotSelfTermi-](#page-143-1)

Please note that every [Unexpected Self-termination](#page-11-6) is also an [Unexpected Termination](#page-12-3), so requirements for the

be found in the official [\[2\]](#page-15-3) AUTOSAR Glossary or [\[3\]](#page-15-4) TPS Manifest Specification.

[Modelled Process](#page-11-1).

[ment](#page-12-0).

[Management](#page-12-0).

via SIGTERM.

[nating](#page-143-1).

later apply here as well.

12 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ample:

[Non-reporting Process](#page-11-4).

the OS concept of a running process.

The event consumed by [Execution Management](#page-12-0) when a [Modelled Process](#page-11-1) terminates with exit status other than 0 (EXIT\_SUCCESS). Any kind of unhandled signal will result in an [Unexpected Termination](#page-12-3) and thus a non 0 exit status.

Dependencies between [Modelled Process](#page-11-1) instances can be configured to define a sequence for starting and terminating

The element of the [AUTOSAR Adaptive Platform](#page-14-1) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-14-1)

The element defining modes of operation for [AUTOSAR Adap](#page-14-1)[tive Platform](#page-14-1). It allows flexible definition of functions which

A [Function Group](#page-12-4) is a set of [Modelled Processes](#page-11-1) which need to be controlled consistently. Depending on the state of the [Function Group](#page-12-4), [processes](#page-11-2) (related to the [Modelled](#page-11-1)

[Modelled Processes](#page-11-1) can belong to more than one [Function](#page-12-5) [Group State](#page-12-5), but at exactly one [Function Group](#page-12-4) (if a [Mod](#page-11-1)[elled Process](#page-11-1) were allowed to be running at the same point in time in more than one [Function Group](#page-12-4) then potential contradictions in the logic of the [Function Group](#page-12-4) state transitions

"MachineFG" is a [Function Group](#page-12-4) with a predefined name, which is mainly used to control [Machine](#page-14-4) lifecycle and [pro](#page-11-2)[cesses](#page-11-2) of platform level [Applications](#page-13-0). Other [Function](#page-12-4) [Groups](#page-12-4) are sort of general purpose tools used (for example) to

The element of [State Management](#page-12-6) that characterizes the current status of a set of (functionally coherent) user-level [Appli-](#page-13-0)

The set of [Function Groups](#page-12-4) and their [Function Group](#page-12-5)

Any state of a [Function Group](#page-12-4), which is not modelled. A [Function Group](#page-12-4) is in an [Undefined Function Group](#page-12-7) [State](#page-12-7) during state transition, if a state transition failed or if an [Unexpected Termination](#page-12-3) or [Unexpected Self-ter-](#page-11-6)

A state of [Function Group](#page-12-4) "MachineFG" with some predefined states (Startup/Shutdown/Restart). This can term can refer to the current state ("The Machine State is ..."), to a specific state ("In Machine State Startup ..."), or to a set of states ("In Machine

[States](#page-12-5) are configured in the [Execution Manifest](#page-13-3).

are reproducible, assuming a given initial internal state.

[tive Platform](#page-14-1) and [Adaptive Applications](#page-13-2).

are active on the platform at any given time.

[Processes](#page-11-1)) are started or terminated.

could cause errors, see Section [7.5.3\)](#page-51-0).

control [processes](#page-11-2) of user-level [Applications](#page-13-0).

<span id="page-12-3"></span>Unexpected Termination

<span id="page-12-2"></span>Execution Dependency

<span id="page-12-0"></span>Execution Management

<span id="page-12-6"></span>State Management

<span id="page-12-4"></span>Function Group

<span id="page-12-5"></span>Function Group State

<span id="page-12-8"></span>Machine State

<span id="page-12-7"></span>Undefined Function Group State

them.

[cations](#page-13-0).

[mination](#page-11-6) happened.

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[Foundation](#page-14-0)

States Startup or Shutdown ..."). Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

<span id="page-12-1"></span>Communication Management <sup>A</sup> [Functional Cluster](#page-14-5) within the [Adaptive Platform](#page-14-0)

13 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Manifest](#page-14-2) file to configure execution of an [Adaptive Appli](#page-13-2)[cation](#page-13-2). An [Execution Manifest](#page-13-3) is created at integration time and deployed onto a [Machine](#page-14-4) together with the [Exe](#page-14-3)[cutable](#page-14-3) to which it is attached. It supports the integration of the [Executable](#page-14-3) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-14-2) file to configure a [Machine](#page-14-4). The [Machine Man](#page-13-4)[ifest](#page-13-4) holds all configuration information which cannot be as-

[Adaptive Application](#page-13-2) interface to [Execution Manage](#page-12-0)[ment](#page-12-0) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

[State Management](#page-12-6) interface to [Execution Management](#page-12-0) to support [Function Group State](#page-12-5) and [Machine State](#page-12-8) man-

An execution platform supporting a continuous chain of trust from boot through to application. The trust chain ensures that all execution is both authenticated (that all code executed is from the claimed source) and subjected to integrity validation (that pre-

A synchronization control point that receives the synchronization requests through a dedicated communication channel, for example ara::com, and sends the calculated cycle information for the next execution cycle to the connected [DeterministicClient](#page-132-1)s

A set of random numbers that follows a known sequence and thus the same set can be distributed (one at a time) to deterministic workers. Note that this does **not** mean that randomness is compromised as that relates to predictability of the sequence by

an observer and not to the fact that the set is predefined.

[process](#page-11-2), i.e. started instance of that [Executable](#page-14-3).

and for providing an interface to hardware resources.

signed to a specific [Executable](#page-14-3) or [process](#page-11-2).

<span id="page-13-1"></span>Operating System Software responsible for managing [processes](#page-11-2) on a [Machine](#page-14-4)

ExecutionClient [Adaptive Application](#page-13-2) interface to [Execution Manage-](#page-12-0)

<span id="page-13-5"></span>Platform Health Management <sup>A</sup> [Functional Cluster](#page-14-5) within the [Adaptive Platform](#page-14-0)

<span id="page-13-13"></span>Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-13-2)[cation](#page-13-2) error recovery.

<span id="page-13-7"></span>Service Instance Manifest [Manifest](#page-14-2) file to configure Service-oriented communication

in the same domain.

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-15-3) AUTOSAR Glossary or [\[3\]](#page-15-4) TPS Manifest Specification – they are repeated here for

14 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

used by an [Adaptive Application](#page-13-2).

vents tampered code/data from being executed).

[ment](#page-12-0).

agement.

<span id="page-13-8"></span>Process State Lifecycle state of a [Modelled Process](#page-11-1)

[Foundation](#page-14-0)

<span id="page-13-3"></span>Execution Manifest

<span id="page-13-4"></span>Machine Manifest

<span id="page-13-11"></span>DeterministicClient

<span id="page-13-9"></span>StateClient

<span id="page-13-6"></span>Trusted Platform

tracing purposes.

<span id="page-13-10"></span>DeterministicSyncMaster

<span id="page-13-12"></span>Deterministic Random Numbers

**Term Description**

<span id="page-13-2"></span><span id="page-13-0"></span>Adaptive Application see [\[2\]](#page-15-3) AUTOSAR Glossary Application see [\[2\]](#page-15-3) AUTOSAR Glossary

<span id="page-14-7"></span><span id="page-14-6"></span><span id="page-14-5"></span><span id="page-14-4"></span><span id="page-14-3"></span><span id="page-14-2"></span><span id="page-14-1"></span><span id="page-14-0"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-15-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-15-3) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-15-3) AUTOSAR Glossary Manifest see [\[2\]](#page-15-3) AUTOSAR Glossary Executable see [\[2\]](#page-15-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-15-3) AUTOSAR Glossary Machine see [\[2\]](#page-15-3) AUTOSAR Glossary Processed Manifest see [\[2\]](#page-15-3) AUTOSAR Glossary Service see [\[2\]](#page-15-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-15-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-15-3) AUTOSAR Glossary

<span id="page-14-8"></span>**Table 2.2: Glossary-defined Technical Terms**

15 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-15-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-15-4"></span>[3] Specification of Manifest

<span id="page-15-8"></span>[7] Specification of Persistency

AUTOSAR\_SWS\_Persistency

<span id="page-15-10"></span>[9] Methodology for Adaptive Platform

<span id="page-15-11"></span>[10] Specification of State Management

AUTOSAR\_RS\_Safety

Platform

<span id="page-15-2"></span>[1] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-15-5"></span>[4] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-15-6"></span>[5] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

<span id="page-15-7"></span>[6] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-15-9"></span>[8] Specification of Platform Health Management AUTOSAR\_SWS\_PlatformHealthManagement

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_SWS\_StateManagement

<span id="page-15-12"></span>[11] Guidelines for using Adaptive Platform interfaces

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-15-13"></span>[12] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

<span id="page-15-14"></span>[13] Standard for Information Technology–Portable Operating System Interface

<span id="page-15-15"></span>[14] Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, 'Basic Concepts and Taxonomy of Dependable and Secure Computing', IEEE Transac-

16 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_SWS\_CommunicationManagement

[agement](#page-12-0) are:

<span id="page-15-3"></span>[2] Glossary

<span id="page-15-1"></span>**3.1 Input documents & related standards and norms**

The main documents that serve as input for the specification of the [Execution Man-](#page-12-0)

tions on Dependable and Secure Computing, Vol. 1, No. 1, January-March 2004

AUTOSAR provides a core specification [\[4\]](#page-15-5) which is also applicable for [Execution](#page-12-0) [Management](#page-12-0). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for imple-

17 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-16-1"></span>[15] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-16-0"></span>**3.2 Further applicable specification**

mentation of [Execution Management](#page-12-0).

<span id="page-17-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of [Execution Management](#page-12-0) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-14-1) with the intent to provide an indication how [Execution Management](#page-12-0) within the context of the [AUTOSAR Adaptive](#page-14-1)

The following functionality is mentioned within this document but is not fully specified

**Section [7.7](#page-87-0) Resource Limitation and Section [7.8](#page-95-0) Fault Tolerance** – these sec-

Section [7.6.4](#page-80-0) describes synchronization requirements for redundant deterministic execution that were required but not elaborated in [7.6.2.](#page-67-0) The interface of using communication APIs other than ara::com is not in the scope of the specification. We focus on the single domain synchronization for the current release, i.e. the redundant deterministic execution is in the same OS or ECU. The models and configuration for deterministic synchronization and the details of interaction with Software Lockstep will

Section [6.1](#page-23-0) details requirements from [Execution Management](#page-12-0) Requirement Specification [\[5\]](#page-15-6) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-12-0) will evolve in future re-

The functionality described above is subject to modification and will be considered for

18 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tions have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal requirements in

<span id="page-17-1"></span>**4.1 Known Limitations**

the next release.

be specified in a later release.

leases of the [AUTOSAR Adaptive Platform](#page-14-1).

inclusion in a future release of this document.

in this release:

[Platform](#page-14-1) will evolve in future releases.

<span id="page-18-0"></span>**5 Dependencies to other Functional Clusters**

scheduling parameters or to execute an [Application](#page-13-0).

Resource Group limitation of the data storage for processes.

<span id="page-18-1"></span>**5.1 Protocol layer dependencies**

[State](#page-12-5) change.

None.

[Execution Management](#page-12-0) is dependent on the Operating System Interface [\[6\]](#page-15-7). The OSI is used to control specific aspects of [Application](#page-13-0) execution, for example, to set

[Execution Management](#page-12-0) may depend on the Operating System beyond the Operating System Interface [\[6\]](#page-15-7), e.g. to control the core affinity of processes (refer [7.7.3.2\)](#page-90-2).

There are no requirements within this document that mandate a specific dependency on Persistency [\[7\]](#page-15-8) functional cluster however an implementation of [Execution Man](#page-12-0)[agement](#page-12-0) may require the storage of persistent data. One possible use case might be

[Execution Management](#page-12-0) might provide supporting [process](#page-11-2) information to [Plat](#page-13-5)[form Health Management](#page-13-5) [\[8\]](#page-15-9). The exact form of the information is platform dependent and therefore not standardized by AUTOSAR. However it is expected to include information about [process](#page-11-2) startup/termination and/or [Function Group](#page-12-5)

19 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02530\]](#page-108-3) [\[SWS\\_EM\\_02544\]](#page-105-3)

[\[SWS\\_EM\\_02225\]](#page-112-2) [\[SWS\\_EM\\_02226\]](#page-112-3) [\[SWS\\_EM\\_02231\]](#page-113-3) [\[SWS\\_EM\\_02236\]](#page-113-4) [\[SWS\\_EM\\_02276\]](#page-122-2) [\[SWS\\_EM\\_02283\]](#page-127-3) [\[SWS\\_EM\\_02286\]](#page-128-3) [\[SWS\\_EM\\_02287\]](#page-129-2) [\[SWS\\_EM\\_02288\]](#page-129-3) [\[SWS\\_EM\\_02289\]](#page-130-1) [\[SWS\\_EM\\_02290\]](#page-127-4) [\[SWS\\_EM\\_02291\]](#page-128-4) [\[SWS\\_EM\\_02520\]](#page-108-4) [\[SWS\\_EM\\_02540\]](#page-109-3)

[\[SWS\\_EM\\_02276\]](#page-122-2) [\[SWS\\_EM\\_02283\]](#page-127-3) [\[SWS\\_EM\\_02288\]](#page-129-3) [\[SWS\\_EM\\_02289\]](#page-130-1) [\[SWS\\_EM\\_02291\]](#page-128-4) [\[SWS\\_EM\\_02520\]](#page-108-4)

[\[SWS\\_EM\\_02210\]](#page-110-4) [\[SWS\\_EM\\_02281\]](#page-126-3) [\[SWS\\_EM\\_02282\]](#page-127-5) [\[SWS\\_EM\\_02284\]](#page-128-5) [\[SWS\\_EM\\_02510\]](#page-108-2) [\[SWS\\_EM\\_02530\]](#page-108-3) [\[SWS\\_EM\\_02531\]](#page-109-4) [\[SWS\\_EM\\_02532\]](#page-109-5) [\[SWS\\_EM\\_02541\]](#page-104-3) [\[SWS\\_EM\\_02544\]](#page-105-3)

[\[SWS\\_EM\\_02546\]](#page-105-5) [\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_02221\]](#page-111-3) [\[SWS\\_EM\\_02231\]](#page-113-3) [\[SWS\\_EM\\_02236\]](#page-113-4) [\[SWS\\_EM\\_02281\]](#page-126-3) [\[SWS\\_EM\\_02282\]](#page-127-5) [\[SWS\\_EM\\_02284\]](#page-128-5)

[\[SWS\\_EM\\_02201\]](#page-103-5) [\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_02542\]](#page-125-1)

[\[SWS\\_EM\\_02542\]](#page-125-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-1"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-19-2"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-19-5"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-19-7"></span>**[RS\_AP\_00125]** Enumerator and constant names.

<span id="page-19-8"></span>**[RS\_AP\_00129]** Public types defined by

The following tables reference the requirements specified in [\[5\]](#page-15-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-19-4"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_EM\\_02210\]](#page-110-4) [\[SWS\\_EM\\_02510\]](#page-108-2)

<span id="page-19-11"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_EM\\_02217\]](#page-111-2) [\[SWS\\_EM\\_02221\]](#page-111-3)

<span id="page-19-12"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_EM\\_02221\]](#page-111-3) [\[SWS\\_EM\\_02226\]](#page-112-3)

<span id="page-19-9"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_EM\\_02201\]](#page-103-5) [\[SWS\\_EM\\_02203\]](#page-104-2)

<span id="page-19-6"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_EM\\_02544\]](#page-105-3) [\[SWS\\_EM\\_02545\]](#page-105-4)

<span id="page-19-10"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_EM\\_02203\]](#page-104-2) [\[SWS\\_EM\\_02217\]](#page-111-2)

<span id="page-19-13"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_EM\\_02292\]](#page-129-4) [\[SWS\\_EM\\_02542\]](#page-125-1)

20 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

functional clusters shall be

implementation without dynamic

designed to allow

memory allocation.

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

compatible with C++14.

<span id="page-19-3"></span>**[RS\_AP\_00115]** Public namespaces. [\[SWS\\_EM\\_NA\]](#page-23-1)

Platform shall support source code portability for AUTOSAR

[\[SWS\\_EM\\_02246\]](#page-43-1) [\[SWS\\_EM\\_02247\]](#page-43-2) [\[SWS\\_EM\\_02248\]](#page-43-3) [\[SWS\\_EM\\_02249\]](#page-43-4) [\[SWS\\_EM\\_02281\]](#page-126-3) [\[SWS\\_EM\\_02282\]](#page-127-5) [\[SWS\\_EM\\_02283\]](#page-127-3) [\[SWS\\_EM\\_02284\]](#page-128-5) [\[SWS\\_EM\\_02286\]](#page-128-3) [\[SWS\\_EM\\_02287\]](#page-129-2) [\[SWS\\_EM\\_02288\]](#page-129-3) [\[SWS\\_EM\\_02289\]](#page-130-1) [\[SWS\\_EM\\_02290\]](#page-127-4) [\[SWS\\_EM\\_02291\]](#page-128-4)

[\[SWS\\_EM\\_02211\]](#page-110-5) [\[SWS\\_EM\\_02217\]](#page-111-2) [\[SWS\\_EM\\_02221\]](#page-111-3) [\[SWS\\_EM\\_02225\]](#page-112-2) [\[SWS\\_EM\\_02226\]](#page-112-3) [\[SWS\\_EM\\_02231\]](#page-113-3) [\[SWS\\_EM\\_02236\]](#page-113-4) [\[SWS\\_EM\\_02276\]](#page-122-2) [\[SWS\\_EM\\_02283\]](#page-127-3) [\[SWS\\_EM\\_02286\]](#page-128-3) [\[SWS\\_EM\\_02287\]](#page-129-2) [\[SWS\\_EM\\_02288\]](#page-129-3) [\[SWS\\_EM\\_02290\]](#page-127-4) [\[SWS\\_EM\\_02291\]](#page-128-4) [\[SWS\\_EM\\_02540\]](#page-109-3) [\[SWS\\_EM\\_02542\]](#page-125-1)

[\[SWS\\_EM\\_02215\]](#page-110-6) [\[SWS\\_EM\\_02532\]](#page-109-5)

[\[SWS\\_EM\\_02217\]](#page-111-2) [\[SWS\\_EM\\_02221\]](#page-111-3) [\[SWS\\_EM\\_02231\]](#page-113-3) [\[SWS\\_EM\\_02236\]](#page-113-4)

[\[SWS\\_EM\\_02210\]](#page-110-4) [\[SWS\\_EM\\_02544\]](#page-105-3)

[\[SWS\\_EM\\_02201\]](#page-103-5) [\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_01014\]](#page-91-1) [\[SWS\\_EM\\_01015\]](#page-92-1) [\[SWS\\_EM\\_01041\]](#page-91-2) [\[SWS\\_EM\\_01042\]](#page-91-3)

[\[SWS\\_EM\\_02102\]](#page-89-1) [\[SWS\\_EM\\_02103\]](#page-89-2) [\[SWS\\_EM\\_02106\]](#page-92-2) [\[SWS\\_EM\\_02108\]](#page-93-0)

[\[SWS\\_EM\\_01030\]](#page-30-1) [\[SWS\\_EM\\_01033\]](#page-53-0)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_01043\]](#page-91-4)

[\[SWS\\_EM\\_02109\]](#page-94-1)

[\[SWS\\_EM\\_02104\]](#page-90-3)

**Requirement Description Satisfied by**

shall represent a rich and modern programming

<span id="page-20-13"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-20-0"></span>**[RS\_AP\_00132]** noexcept behavior of API

functions

<span id="page-20-1"></span>**[RS\_AP\_00133]** noexcept behavior of move and

destructors

function calls.

function calls.

<span id="page-20-2"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-20-5"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-20-6"></span>**[RS\_AP\_00138]** Return type of asynchronous

<span id="page-20-7"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-20-8"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

operations.

<span id="page-20-16"></span>**[RS\_EM\_00002]** Execution Management shall

Process.

<span id="page-20-14"></span>**[RS\_EM\_00005]** Execution Management shall

<span id="page-20-15"></span>**[RS\_EM\_00008]** Execution Management shall

<span id="page-20-12"></span>**[RS\_EM\_00009]** Execution Management shall

<span id="page-20-10"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-20-11"></span>**[RS\_AP\_00143]** Use 32-bit integral types by default.

swap operations

<span id="page-20-4"></span><span id="page-20-3"></span>**[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_EM\\_NA\]](#page-23-1) **[RS\_AP\_00136]** Usage of string types. [\[SWS\\_EM\\_NA\]](#page-23-1)

<span id="page-20-9"></span>**[RS\_AP\_00141]** Usage of out parameters. [\[SWS\\_EM\\_NA\]](#page-23-1)

set-up one process for the execution of each Modelled

support the configuration of OS resource budgets for process and groups of [processes](#page-11-2).

support the binding of all threads of a given process to a specified

21 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

set of processor cores.

ensure it is the sole entity starting [processes](#page-11-2).

environment.

[\[SWS\\_EM\\_01012\]](#page-42-2) [\[SWS\\_EM\\_01072\]](#page-42-3) [\[SWS\\_EM\\_01078\]](#page-42-4) [\[SWS\\_EM\\_02246\]](#page-43-1) [\[SWS\\_EM\\_02247\]](#page-43-2) [\[SWS\\_EM\\_02248\]](#page-43-3)

[\[SWS\\_EM\\_01006\]](#page-35-1) [\[SWS\\_EM\\_01404\]](#page-35-2)

[\[SWS\\_EM\\_02299\]](#page-98-2) [\[SWS\\_EM\\_02300\]](#page-98-3) [\[SWS\\_EM\\_02301\]](#page-98-4) [\[SWS\\_EM\\_02302\]](#page-98-5) [\[SWS\\_EM\\_02303\]](#page-98-6) [\[SWS\\_EM\\_02305\]](#page-100-1) [\[SWS\\_EM\\_02306\]](#page-101-0) [\[SWS\\_EM\\_02307\]](#page-101-1) [\[SWS\\_EM\\_02308\]](#page-101-2) [\[SWS\\_EM\\_02309\]](#page-101-3)

[\[SWS\\_EM\\_02300\]](#page-98-3) [\[SWS\\_EM\\_02301\]](#page-98-4) [\[SWS\\_EM\\_02302\]](#page-98-5) [\[SWS\\_EM\\_02303\]](#page-98-6) [\[SWS\\_EM\\_02305\]](#page-100-1) [\[SWS\\_EM\\_02306\]](#page-101-0)

[\[SWS\\_EM\\_01320\]](#page-81-0) [\[SWS\\_EM\\_01321\]](#page-82-0) [\[SWS\\_EM\\_01322\]](#page-82-1) [\[SWS\\_EM\\_01325\]](#page-85-0) [\[SWS\\_EM\\_01326\]](#page-85-1) [\[SWS\\_EM\\_01327\]](#page-85-2)

[\[SWS\\_EM\\_01304\]](#page-71-0) [\[SWS\\_EM\\_01313\]](#page-77-1) [\[SWS\\_EM\\_01320\]](#page-81-0) [\[SWS\\_EM\\_01325\]](#page-85-0)

[\[SWS\\_EM\\_01301\]](#page-70-2) [\[SWS\\_EM\\_01302\]](#page-71-1) [\[SWS\\_EM\\_01303\]](#page-71-2) [\[SWS\\_EM\\_01304\]](#page-71-0) [\[SWS\\_EM\\_01351\]](#page-72-0) [\[SWS\\_EM\\_01352\]](#page-72-1) [\[SWS\\_EM\\_01353\]](#page-73-1) [\[SWS\\_EM\\_02201\]](#page-103-5) [\[SWS\\_EM\\_02203\]](#page-104-2) [\[SWS\\_EM\\_02210\]](#page-110-4) [\[SWS\\_EM\\_02211\]](#page-110-5) [\[SWS\\_EM\\_02215\]](#page-110-6) [\[SWS\\_EM\\_02217\]](#page-111-2) [\[SWS\\_EM\\_02510\]](#page-108-2) [\[SWS\\_EM\\_02520\]](#page-108-4) [\[SWS\\_EM\\_02530\]](#page-108-3) [\[SWS\\_EM\\_02531\]](#page-109-4) [\[SWS\\_EM\\_02532\]](#page-109-5) [\[SWS\\_EM\\_02540\]](#page-109-3) [\[SWS\\_EM\\_02550\]](#page-72-2)

[\[SWS\\_EM\\_01305\]](#page-73-2) [\[SWS\\_EM\\_01306\]](#page-74-0) [\[SWS\\_EM\\_01310\]](#page-76-2) [\[SWS\\_EM\\_01311\]](#page-77-2) [\[SWS\\_EM\\_01312\]](#page-77-3) [\[SWS\\_EM\\_01313\]](#page-77-1) [\[SWS\\_EM\\_01320\]](#page-81-0) [\[SWS\\_EM\\_01321\]](#page-82-0) [\[SWS\\_EM\\_01322\]](#page-82-1) [\[SWS\\_EM\\_01323\]](#page-82-2) [\[SWS\\_EM\\_01324\]](#page-82-3) [\[SWS\\_EM\\_01325\]](#page-85-0) [\[SWS\\_EM\\_01326\]](#page-85-1) [\[SWS\\_EM\\_01327\]](#page-85-2) [\[SWS\\_EM\\_01328\]](#page-86-0) [\[SWS\\_EM\\_02203\]](#page-104-2) [\[SWS\\_EM\\_02211\]](#page-110-5) [\[SWS\\_EM\\_02215\]](#page-110-6) [\[SWS\\_EM\\_02221\]](#page-111-3) [\[SWS\\_EM\\_02225\]](#page-112-2) [\[SWS\\_EM\\_02226\]](#page-112-3) [\[SWS\\_EM\\_02231\]](#page-113-3) [\[SWS\\_EM\\_02236\]](#page-113-4) [\[SWS\\_EM\\_02551\]](#page-69-0)

[\[SWS\\_EM\\_01000\]](#page-44-0) [\[SWS\\_EM\\_01001\]](#page-40-0) [\[SWS\\_EM\\_01050\]](#page-39-0) [\[SWS\\_EM\\_01051\]](#page-39-1)

[\[SWS\\_EM\\_CONSTR\\_00001\]](#page-38-0) [\[SWS\\_EM\\_CONSTR\\_01744\]](#page-38-1)

[\[SWS\\_EM\\_02249\]](#page-43-4)

[\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_02400\]](#page-102-1)

[\[SWS\\_EM\\_01328\]](#page-86-0)

[\[SWS\\_EM\\_01326\]](#page-85-1)

**Requirement Description Satisfied by**

support multiple instances of

support self-initiated graceful shutdown of [processes](#page-11-2).

support a Trusted Platform.

support integrity and authenticity

provide APIs to the process for configuring external trigger conditions for its activities.

provide APIs to the process for configuring cyclic triggering of its

provide APIs to the process to support deterministic redundant execution of [processes](#page-11-2).

support the ordered startup and shutdown of [processes](#page-11-2).

22 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform Machine-wide coordination of [processes](#page-11-2).

<span id="page-21-3"></span>**[RS\_EM\_00010]** Execution Management shall

<span id="page-21-1"></span>**[RS\_EM\_00011]** Execution Management shall

<span id="page-21-0"></span>**[RS\_EM\_00014]** Execution Management shall

<span id="page-21-8"></span>**[RS\_EM\_00015]** Execution Management shall

<span id="page-21-7"></span>**[RS\_EM\_00050]** Execution Management shall

<span id="page-21-6"></span>**[RS\_EM\_00051]** Execution Management shall

<span id="page-21-5"></span>**[RS\_EM\_00052]** Execution Management shall

activities.

<span id="page-21-4"></span>**[RS\_EM\_00053]** Execution Management shall

<span id="page-21-2"></span>**[RS\_EM\_00100]** Execution Management shall

monitoring.

[Executables](#page-14-3).

[\[SWS\\_EM\\_01013\]](#page-53-1) [\[SWS\\_EM\\_01023\]](#page-48-1) [\[SWS\\_EM\\_01032\]](#page-47-0) [\[SWS\\_EM\\_01033\]](#page-53-0) [\[SWS\\_EM\\_01060\]](#page-59-0) [\[SWS\\_EM\\_01065\]](#page-59-1) [\[SWS\\_EM\\_01066\]](#page-59-2) [\[SWS\\_EM\\_01067\]](#page-63-0) [\[SWS\\_EM\\_01107\]](#page-53-2) [\[SWS\\_EM\\_01110\]](#page-54-1) [\[SWS\\_EM\\_02241\]](#page-49-1) [\[SWS\\_EM\\_02245\]](#page-62-0) [\[SWS\\_EM\\_02250\]](#page-48-2) [\[SWS\\_EM\\_02251\]](#page-59-3) [\[SWS\\_EM\\_02253\]](#page-60-0) [\[SWS\\_EM\\_02254\]](#page-53-3) [\[SWS\\_EM\\_02255\]](#page-59-4) [\[SWS\\_EM\\_02258\]](#page-59-5) [\[SWS\\_EM\\_02259\]](#page-60-1) [\[SWS\\_EM\\_02260\]](#page-60-2) [\[SWS\\_EM\\_02263\]](#page-114-2) [\[SWS\\_EM\\_02266\]](#page-116-3) [\[SWS\\_EM\\_02267\]](#page-117-3) [\[SWS\\_EM\\_02268\]](#page-117-4) [\[SWS\\_EM\\_02269\]](#page-118-1) [\[SWS\\_EM\\_02272\]](#page-120-3) [\[SWS\\_EM\\_02273\]](#page-121-3) [\[SWS\\_EM\\_02274\]](#page-121-4) [\[SWS\\_EM\\_02275\]](#page-122-3) [\[SWS\\_EM\\_02276\]](#page-122-2) [\[SWS\\_EM\\_02277\]](#page-123-2) [\[SWS\\_EM\\_02278\]](#page-123-3) [\[SWS\\_EM\\_02279\]](#page-124-1) [\[SWS\\_EM\\_02280\]](#page-60-3) [\[SWS\\_EM\\_02297\]](#page-64-0) [\[SWS\\_EM\\_02298\]](#page-55-1) [\[SWS\\_EM\\_02310\]](#page-60-4) [\[SWS\\_EM\\_02312\]](#page-61-0) [\[SWS\\_EM\\_02313\]](#page-63-1) [\[SWS\\_EM\\_02314\]](#page-63-2) [\[SWS\\_EM\\_02321\]](#page-114-3) [\[SWS\\_EM\\_02322\]](#page-115-2) [\[SWS\\_EM\\_02323\]](#page-114-4) [\[SWS\\_EM\\_02324\]](#page-119-3) [\[SWS\\_EM\\_02325\]](#page-119-4) [\[SWS\\_EM\\_02326\]](#page-118-2) [\[SWS\\_EM\\_02327\]](#page-116-4) [\[SWS\\_EM\\_02328\]](#page-115-3) [\[SWS\\_EM\\_02329\]](#page-116-5) [\[SWS\\_EM\\_02330\]](#page-120-4) [\[SWS\\_EM\\_02331\]](#page-119-5) [\[SWS\\_EM\\_02332\]](#page-120-5) [\[SWS\\_EM\\_02541\]](#page-104-3) [\[SWS\\_EM\\_02542\]](#page-125-1) [\[SWS\\_EM\\_02543\]](#page-125-2) [\[SWS\\_EM\\_02544\]](#page-105-3) [\[SWS\\_EM\\_02545\]](#page-105-4) [\[SWS\\_EM\\_02546\]](#page-105-5) [\[SWS\\_EM\\_02549\]](#page-50-0) [\[SWS\\_EM\\_02552\]](#page-61-1) [\[SWS\\_EM\\_02553\]](#page-56-0) [\[SWS\\_EM\\_02554\]](#page-56-1)

[\[SWS\\_EM\\_02555\]](#page-48-3)

[\[SWS\\_EM\\_02400\]](#page-102-1)

[\[SWS\\_EM\\_02548\]](#page-31-2)

[\[SWS\\_EM\\_01002\]](#page-35-3) [\[SWS\\_EM\\_01003\]](#page-35-4) [\[SWS\\_EM\\_01004\]](#page-35-5) [\[SWS\\_EM\\_01006\]](#page-35-1) [\[SWS\\_EM\\_01055\]](#page-33-2) [\[SWS\\_EM\\_01210\]](#page-36-1) [\[SWS\\_EM\\_01211\]](#page-36-2) [\[SWS\\_EM\\_01212\]](#page-36-3) [\[SWS\\_EM\\_01309\]](#page-33-3) [\[SWS\\_EM\\_01314\]](#page-33-4) [\[SWS\\_EM\\_01401\]](#page-32-3) [\[SWS\\_EM\\_01402\]](#page-35-6) [\[SWS\\_EM\\_01403\]](#page-34-1) [\[SWS\\_EM\\_01404\]](#page-35-2) [\[SWS\\_EM\\_02000\]](#page-103-6) [\[SWS\\_EM\\_02001\]](#page-106-3) [\[SWS\\_EM\\_02002\]](#page-107-3) [\[SWS\\_EM\\_02003\]](#page-107-4) [\[SWS\\_EM\\_02030\]](#page-106-4) [\[SWS\\_EM\\_02243\]](#page-34-2)

[\[SWS\\_EM\\_01301\]](#page-70-2) [\[SWS\\_EM\\_01310\]](#page-76-2) [\[SWS\\_EM\\_01312\]](#page-77-3) [\[SWS\\_EM\\_01313\]](#page-77-1)

[\[SWS\\_EM\\_02034\]](#page-97-0) [\[SWS\\_EM\\_02547\]](#page-31-1)

**Requirement Description Satisfied by**

support State Management

<span id="page-22-3"></span>**[RS\_EM\_00101]** Execution Management shall

<span id="page-22-2"></span>**[RS\_EM\_00103]** Execution Management shall

<span id="page-22-5"></span>**[RS\_EM\_00111]** Execution Management shall

runtime.

<span id="page-22-4"></span>**[RS\_EM\_00113]** Execution Management shall

execution.

assist identification of

support time-triggered

[processes](#page-11-2) during Machine

<span id="page-22-0"></span>**[RS\_EM\_NA]** [\[SWS\\_EM\\_NA\]](#page-23-1)

<span id="page-22-1"></span>**[RS\_EM\_00150]** Error Handling. [\[SWS\\_EM\\_02032\]](#page-96-1) [\[SWS\\_EM\\_02033\]](#page-96-2)

23 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

management.

support process lifecycle

functionality.

<span id="page-23-0"></span>**6.1 Not applicable requirements**

*[00141,](#page-20-9) [RS\\_AP\\_00142,](#page-20-10) [RS\\_AP\\_00143,](#page-20-11) [RS\\_EM\\_NA\)](#page-22-0)*

<span id="page-23-1"></span>**[SWS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_EM\\_00014,](#page-21-0) [RS\\_AP\\_00111,](#page-19-1) [RS\\_AP\\_00114,](#page-19-2) [RS\\_AP\\_00115,](#page-19-3) [RS\\_AP\\_00116,](#page-19-4) [RS\\_AP\\_00119,](#page-19-5) [RS\\_AP\\_00124,](#page-19-6) [RS\\_AP\\_00125,](#page-19-7) [RS\\_-](#page-19-8) [AP\\_00129,](#page-19-8) [RS\\_AP\\_00132,](#page-20-0) [RS\\_AP\\_00133,](#page-20-1) [RS\\_AP\\_00134,](#page-20-2) [RS\\_AP\\_00135,](#page-20-3) [RS\\_-](#page-20-4) [AP\\_00136,](#page-20-4) [RS\\_AP\\_00137,](#page-20-5) [RS\\_AP\\_00138,](#page-20-6) [RS\\_AP\\_00139,](#page-20-7) [RS\\_AP\\_00140,](#page-20-8) [RS\\_AP\\_-](#page-20-9)*

24 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-24-0"></span>**7 Functional specification**

including the start of [Applications](#page-13-0).

will always produce the same output.

realized within [Execution Management](#page-12-0).

and authenticity of [Applications](#page-13-0).

[Applications](#page-13-0).

[cess](#page-11-2).

[tion](#page-13-0).

transition behavior.

[Execution Management](#page-12-0) is a functional cluster contained in the [Adaptive Plat](#page-14-0)[form Foundation](#page-14-0). [Execution Management](#page-12-0) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-12-0) works in conjunction with the Operating System. In particular, [Execution Management](#page-12-0) is responsible for configuring the Operating System to

• Section [7.2](#page-25-4) presents an introduction to key terms within [Execution Manage](#page-12-0)[ment](#page-12-0) focusing on the relationship between [Application](#page-13-0), [Executable](#page-14-3), and [Modelled Process](#page-11-1). With the latter, we refer to an instance of the meta-model describing a process, it will eventually be realized by an operating system [pro-](#page-11-2)

• Section [7.3](#page-30-0) covers the core [Execution Management](#page-12-0) run-time responsibilities

• Section [7.4](#page-32-0) describes the lifecycle of [Applications](#page-13-0) including [Modelled Pro-](#page-11-1)

• Section [7.5](#page-46-0) covers several topics related to State Management within [Execu](#page-12-0)[tion Management](#page-12-0) including [Function Group](#page-12-4) state management and state

• Section [7.6](#page-65-0) documents support provided by [Execution Management](#page-12-0) *Deterministic* execution such that given the same input and internal state, a calculation

• Section [7.7](#page-87-0) describes how [Execution Management](#page-12-0) supports resource management including the limitation of usage of CPU and memory by an [Applica-](#page-13-0)

• Section [7.8](#page-95-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

• Section [7.9](#page-98-0) covers the topic of [Trusted Platform](#page-13-6), i.e. ensuring the integrity

25 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of [Applications](#page-13-0).

[cess](#page-11-1) state transitions and startup / shutdown sequences.

This chapter describes the functional behavior of [Execution Management](#page-12-0).

<span id="page-25-0"></span>**7.1 Functional Cluster Lifecyle**

<span id="page-25-1"></span>**7.1.1 Startup**

See Section [7.5.2.1.](#page-48-0)

<span id="page-25-2"></span>**7.1.2 Shutdown**

<span id="page-25-3"></span>**7.1.3 Restart**

See Section [7.5.2.2.](#page-49-0)

See Section [7.5.2.2.](#page-49-0)

<span id="page-25-5"></span>**7.2.1 Application**

test cases, etc.).

<span id="page-25-4"></span>**7.2 Technical Overview**

[Executable](#page-14-3), and [Modelled Process](#page-11-1).

the level of the middleware), see [constr\_1605] in [\[3\]](#page-15-4).

of the [AUTOSAR Adaptive Platform](#page-14-1).

<span id="page-25-6"></span>**7.2.2 Adaptive Application**

This chapter presents a short summary of the relationship between [Application](#page-13-0),

[Applications](#page-13-0) are developed to resolve a set of coherent functional requirements. An [Application](#page-13-0) consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration and execution (e.g. a formal model description based on the AUTOSAR meta model,

[Application](#page-13-0) [Executables](#page-14-3) can be located on user-level above the middleware or can implement functional clusters of the [AUTOSAR Adaptive Platform](#page-14-1) (located on

In general, an [Application](#page-13-0), whether user-level or platform-level, is treated the same by [Execution Management](#page-12-0) and can use all mechanisms and APIs provided by the Operating System and other functional clusters of the [AUTOSAR Adaptive Plat](#page-14-1)[form](#page-14-1). However in doing so it potentially restricts its portability to other implementations

An [Adaptive Application](#page-13-2) is a specific type of [Application](#page-13-0). The implementation of an [Adaptive Application](#page-13-2) fully complies with the AUTOSAR specification,

26 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

i.e. it is restricted to the use of APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different implementations of

[Adaptive Applications](#page-13-2) are always located above the middleware. To allow portability and reuse, user-level [Applications](#page-13-0) should be [Adaptive Applications](#page-13-2)

> fully AUTOSAR compliant

Adaptive Application

the [AUTOSAR Adaptive Platform](#page-14-1).

Figure [7.1](#page-26-1) shows the different types of Applications.

OS/hardware specific implementation

[Applications](#page-13-2) need to be agreed on beforehand. For details see [\[9\]](#page-15-10).

**process Step Software Meta Information**

Linked, configured and calibrated binary for deployment onto the target [Machine](#page-14-4). The binary might contain code which was generated at integra-

mented in one or more [Executables](#page-14-3) [TPS\_MANI\_01010].

The lifecycle of [Executables](#page-14-3) usually consists of:

tion time.

<span id="page-26-1"></span>**Figure 7.1: Types of Applications**

An [Adaptive Application](#page-13-2) is the result of functional development and is the unit of delivery for [Machine](#page-14-4) specific configuration and integration. Some contracts (e.g. concerning used libraries) and [Service Interfaces](#page-14-6) to interact with other [Adaptive](#page-13-2)

An [Executable](#page-14-3) is a software unit which is part of an [Application](#page-13-0). It has exactly one entry point (main function) [SWS\_OSI\_01001]. An [Application](#page-13-0) can be imple-

27 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

whenever technically possible.

platform/ machine

typical functional cluster Application

<span id="page-26-0"></span>**7.2.3 Executable**

Development and Integration

user-level

non portable, e.g. hardware-dependent user Application

AUTOSAR AP R22-11

Information Classification: Internal

portable Adaptive Application

reusable platform Application

[Execution Manifest](#page-13-3), see [7.2.5](#page-28-0) and [\[3\]](#page-15-4), and [Service Instance](#page-13-7) [Manifest](#page-13-7) (not used by Execution

Management).

Processed Manifests, stored in a platform-specific format which is efficiently readable at [Machine](#page-14-4) startup.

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

safety [Machine](#page-14-4).

functional cluster

<span id="page-27-0"></span>**7.2.4 Modelled Process**

function cluster

API

API

API

other functional clusters

Binary installed on the target [Ma](#page-14-4)[chine](#page-14-4). Previous version (if any) re-

**Table 7.1: [Executable](#page-14-3) Lifecycle**

[Executables](#page-14-3) which belong to the same [Adaptive Application](#page-13-2) might need to be deployed to different [Machines](#page-14-4), e.g. to one high performance [Machine](#page-14-4) and one high

Figure [7.2](#page-27-1) shows the lifecycle of an [Executable](#page-14-3) from deployment to execution.

design, development, integration

(binary) Machine

Execution Management startup, configure OS, shutdown, …

**Figure 7.2: Executable Lifecycle from deployment to execution**

A [Modelled Process](#page-11-1) is an instance of an [Executable](#page-14-3). On the [AUTOSAR Adap](#page-14-1)[tive Platform](#page-14-1), a [Modelled Process](#page-11-1) is realized at run-time as an OS process. For details on how [Execution Management](#page-12-0) starts and stops [processes](#page-11-2) see [7.4.](#page-32-0)

[Execution Management](#page-12-0) treats all [Executables](#page-14-3) and the derived [Modelled Pro-](#page-11-1)

28 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cesses](#page-11-1) the same way, independent of [Application](#page-13-0) boundaries.

API

moved.

binary.

application process

Manifest

process (loaded executable instance)

<span id="page-27-1"></span>OS

API

Execution [process](#page-11-2) started as instance of the

**Remark:** In this release of this document it is mostly assumed that [processes](#page-11-2) are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-12-0) [Management](#page-12-0) only starts and terminates the [processes](#page-11-2) and while the [processes](#page-11-2) are running, [Execution Management](#page-12-0) only interacts with the [processes](#page-11-2) by providing [State Management](#page-12-6) mechanisms (see [7.5\)](#page-46-0) or APIs to support Deterministic

An [Execution Manifest](#page-13-3) is created together with a [Service Instance Mani](#page-13-7)[fest](#page-13-7) (not used by Execution Management) at design time and deployed onto a [Ma-](#page-14-4)

The [Execution Manifest](#page-13-3) specifies the deployment related information of an [Ex](#page-135-3)[ecutable](#page-135-3) and describes in a standardized way the machine specific configuration of [Modelled Process](#page-11-1) properties (startup parameters, resource group assignment,

The [Execution Manifest](#page-13-3) is bundled with the actual executable code in order to

Each instance of an [Executable](#page-14-3) binary, i.e. each started [process](#page-11-2), is individually configurable, with the option to use a different configuration set per [Machine State](#page-12-8) or per [Function Group State](#page-12-5) (see Section [7.5](#page-46-0) and [TPS\_MANI\_01012], [TPS\_-

To perform its necessary actions, [Execution Management](#page-12-0) imposes a number of requirements on the content of the [Machine Manifest](#page-13-4) and [Execution Manifest](#page-13-3).

For more information regarding the [Execution Manifest](#page-13-3) specification please see

The [Machine Manifest](#page-13-4) is also created at integration time for a specific [Machine](#page-14-4) and is deployed like [Execution Manifests](#page-13-3) whenever its contents change. The [Machine Manifest](#page-13-4) holds all configuration information which cannot be assigned to a specific [Executable](#page-14-3) or its instances (the [Modelled Processes](#page-11-1)), i.e. which is not already covered by an [Execution Manifest](#page-13-3) or a [Service Instance Mani-](#page-13-7)

The contents of a [Machine Manifest](#page-13-4) includes the configuration of [Machine](#page-14-4) prop-

29 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

erties and features (resources, safety, security, etc.). For details see [\[3\]](#page-15-4).

The validation of the configuration is expected to be done by the vendor tooling.

Execution (see [7.6.3\)](#page-70-0).

<span id="page-28-0"></span>**7.2.5 Execution Manifest**

scheduling priorities etc.).

<span id="page-28-1"></span>**7.2.6 Machine Manifest**

[\[3\]](#page-15-4).

[fest](#page-13-7).

[chine](#page-14-4) together with the [Executable](#page-14-3) it is attached to.

support the deployment of the executable code onto the [Machine](#page-14-4).

MANI\_01013], [TPS\_MANI\_01017] and [TPS\_MANI\_01041]).

The [Execution Manifests](#page-13-3) and the [Machine Manifest](#page-13-4) can be transformed from the original standardized ARXML into a platform-specific format (called [Processed](#page-14-7) [Manifest](#page-14-7)), which is efficiently readable at [Machine](#page-14-4) startup. The format transformation can be done either off board at integration time or at deployment time, or on the

30 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Machine](#page-14-4) (by Update and Configuration Management) at installation time.

<span id="page-29-0"></span>**7.2.7 Manifest Format**

<span id="page-30-0"></span>**7.3 Execution Management Responsibilities**

in the [Machine Manifest](#page-13-4) and [Execution Manifests](#page-13-3).

[Application](#page-13-0).

sures defined in Section [7.9.](#page-98-0)

the time of process creation.

for incoming service requests.

fore implementation defined.

[Manifest](#page-13-4) and [Execution Manifests](#page-13-3).

other processes.c*[\(RS\\_EM\\_00009\)](#page-20-12)*

[Execution Management](#page-12-0) is responsible for all aspects of [process](#page-11-2) execution management. A [process](#page-11-2) is a loaded instance of an [Executable](#page-14-3), which is part of an

[Execution Management](#page-12-0) is started as part of the [AUTOSAR Adaptive Platform](#page-14-1)

[Execution Management](#page-12-0) determines when, and possibly in which order, to start or stop [processes](#page-11-2), i.e. instances of the deployed [Executables](#page-14-3), based on information

[Execution Management](#page-12-0) ensures that the integrity and authenticity of all [Executa](#page-14-3)[bles](#page-14-3) and [Executable](#page-14-3)-related data (e.g. manifests) is checked. In the case of a failed integrity or authenticity check, [Execution Management](#page-12-0) carries out the mea-

<span id="page-30-1"></span>**[SWS\_EM\_01030] Restriction of process creation right for processes** d[Execu](#page-12-0)[tion Management](#page-12-0) shall restrict the rights of [processes](#page-11-2) such that they cannot start

The mechanism by which the restriction of [\[SWS\\_EM\\_01030\]](#page-30-1) is implementationspecific, but could be realized by configuring the process capability attribute mask at

Depending on the [Machine State](#page-12-8) or on any other [Function Group State](#page-12-5), deployed [Executables](#page-14-3) are started during [AUTOSAR Adaptive Platform](#page-14-1) startup or later, however it is not expected that all will begin active work immediately since many [processes](#page-11-2) will provide services to other [processes](#page-11-2) and therefore wait and "listen"

[Execution Management](#page-12-0) derives an ordering for startup/shutdown of deployed [Exe](#page-14-3)[cutables](#page-14-3) within the context of Machine and/or Function Group State changes based on declared [Execution Dependencies](#page-12-2) [\[SWS\\_EM\\_01050\]](#page-39-0). The dependencies are

[Execution Management](#page-12-0) is **not** responsible for run-time scheduling of [processes](#page-11-2) since this is the responsibility of the Operating System [SWS\_OSI\_01003]. However, [Execution Management](#page-12-0) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-12-0) from the [Machine](#page-13-4)

[Execution Management](#page-12-0) does not perform standardized termination handling - the response to receipt of a signal, e.g. SIGTERM, by [Execution Management](#page-12-0) is there-

31 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

described in the [Execution Manifests](#page-13-3), see [TPS\_MANI\_01041].

startup phase and is responsible for starting and terminating [processes](#page-11-2).

<span id="page-31-0"></span>**7.3.1 Error handling**

All API operations can potentially raise errors.

<span id="page-31-1"></span>**[SWS\_EM\_02547]**{DRAFT} **Obtain error information** d[Execution Management](#page-12-0)

The type [ara::exec::ExecException](#page-127-6), see [\[SWS\\_EM\\_02282\]](#page-127-5) defines a generic exception and [\[SWS\\_EM\\_02281\]](#page-126-3) associated error codes. An [ara::exec::Execu](#page-105-6)[tionErrorEvent](#page-105-6) signals the occurrence of such an Error in a Function Group. The

An error is also associated with a domain, as identified by the type [ara::exec::-](#page-128-6) [ExecErrorDomain](#page-128-6), see [\[SWS\\_EM\\_02284\]](#page-128-5). The domain can be obtained from an exception via the function [ara::exec::GetExecErrorDomain](#page-127-7). The domain provides the method [ara::exec::ExecErrorDomain::Name](#page-129-5) which returns a string constant, more specifically the NULL-terminated string "Exec", see [\[SWS\\_EM\\_02292\]](#page-129-4). It also provides a means to obtain the message associated with an error code via the

<span id="page-31-2"></span>**[SWS\_EM\_02548]**{DRAFT} **Create error information** d[Execution Management](#page-12-0)

The function [ara::exec::ExecErrorDomain::ThrowAsException](#page-130-2) takes an error code as parameter. It creates a new instance of [ara::exec::ExecException](#page-127-6) from the error code and throws it as a C++ exception. This error code can be created

32 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

shall provide a means to obtain information about errors during API calls.

method [ara::exec::ExecErrorDomain::Message](#page-129-6).c*[\(RS\\_EM\\_00150\)](#page-22-1)*

via the function [ara::exec::MakeErrorCode](#page-128-7).c*[\(RS\\_EM\\_00150\)](#page-22-1)*

attribute [executionError](#page-105-7) identifies the associated error.

shall provide a means to create error information.

Terminate

<span id="page-32-0"></span>**7.4 Process Lifecycle Management**

**Initializing** application data initialization

*Execution States* characterizes the internal lifecycle of a [process](#page-11-2). In other words, they describe it from the point of view of a [process](#page-11-2) that is executed. The states visible to the [process](#page-11-2) are defined by the [ara::exec::ExecutionState](#page-103-7) enumeration, see

<span id="page-32-4"></span>**Figure 7.3: Execution States**

The Execution State of a [process](#page-11-2) is used by [Execution Management](#page-12-0) to construct and maintain the [Process State](#page-13-8) as described in Section [7.4.2.](#page-35-0) Execution State change notifications from a [process](#page-11-2) result in [Process State](#page-13-8) changes managed by [Execution Management](#page-12-0). The Execution State and [Process State](#page-13-8) are maintained separately so that there is no explicit dependency between a [process](#page-11-2)'s Execution State and [Execution Management](#page-12-0)'s [Process State](#page-13-8). This allows future evolution of [Process State](#page-13-8) without impacting the internal Execution State of the

<span id="page-32-3"></span>**[SWS\_EM\_01401] ExecutionClient usage restriction** dThe [AUTOSAR Adaptive](#page-14-1) [Platform](#page-14-1) implementation shall only allow a [process](#page-11-2) to report its own Execution-

[Execution Management](#page-12-0) considers [process](#page-11-2) initialization complete when the [Pro](#page-13-8)[cess State](#page-13-8) Running is reached whether this is achieved implicitly (by a [Non-re](#page-11-4)[porting Process](#page-11-4)) or explicitly through a [process](#page-11-2) reporting its Execution State.

A [process](#page-11-2) is required (see [\[SWS\\_EM\\_01004\]](#page-35-5)) to report [kRunning](#page-103-4) state using the [ara::exec::ExecutionClient::ReportExecutionState](#page-107-5) [\[SWS\\_EM\\_02003\]](#page-107-4) method of class [ara::exec::ExecutionClient](#page-106-5), see [\[SWS\\_EM\\_02001\]](#page-106-3). It would typically report after the completion of its initialization, but before [Service Discov](#page-14-8)[ery](#page-14-8) is completed. If the [process](#page-11-2) were to report [kRunning](#page-103-4) only after [Service Dis](#page-14-8)[covery](#page-14-8) completion, the non-deterministic delays may impact other [processes](#page-11-2), due

33 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

to delays in resolution of [Execution Dependencies](#page-12-2).

**Running** perform main functionality

<span id="page-32-1"></span>**7.4.1 Execution State**

[\[SWS\\_EM\\_02000\]](#page-103-6).

create process allocate resources

[process](#page-11-2).

<span id="page-32-2"></span>**7.4.1.1 Initialization**

State.c*[\(RS\\_EM\\_00103\)](#page-22-2)*

AUTOSAR AP R22-11

**Terminating** store data, free resources, exit

<span id="page-33-2"></span>**[SWS\_EM\_01055] Initiation of process termination** d[Execution Management](#page-12-0) shall initiate [process](#page-11-2) termination by sending the SIGTERM signal to the [process](#page-11-2).c

Note that from the perspective of [Execution Management](#page-12-0), requirement [\[SWS\\_EM\\_01055\]](#page-33-2) only requests the initiation of the steps necessary for grace-

It is possible that a process that should be terminated according to [\[SWS\\_EM\\_01055\]](#page-33-2), e.g. during the handling of [Execution Dependencies](#page-12-2), is no longer alive. However, as [Execution Management](#page-12-0) can determine the status of child processes it would

[Execution Management](#page-12-0) may send SIGTERM at any time, even before the [process](#page-11-2) has reported [kRunning](#page-103-4) state and thus the [process](#page-11-2) is still in the Initializing

During the Terminating state, the [process](#page-11-2) is expected to save persistent data and free all internally used resources. The [process](#page-11-2) indicates completion of the Termi-

[Execution Management](#page-12-0) as the parent [process](#page-11-2) can detect termination of the child [process](#page-11-2) and take the appropriate platform-specific actions such as processing execution dependencies that rely on the Terminated state and thus ensure that there is

<span id="page-33-4"></span>**[SWS\_EM\_01314] Default value for [terminationBehavior](#page-142-0)** d[Execution Man](#page-12-0)[agement](#page-12-0) shall treat a [Modelled Process](#page-11-1) without specified [terminationBehav](#page-142-0)[ior](#page-142-0) as a [process](#page-11-2) that terminates only on request by [Execution Management](#page-12-0).c

<span id="page-33-3"></span>**[SWS\_EM\_01309] [Unexpected Termination](#page-12-3) of a [process](#page-11-2)** dIn case of [Unex](#page-12-3)[pected Termination](#page-12-3) outside a state transition resulting from previous request from [ara::exec::StateClient::SetState](#page-123-4), [Execution Management](#page-12-0) shall perform

2. Set the [Function Group State](#page-12-5) (of the [Function Group](#page-12-4) to which the relevant [Modelled Process](#page-11-1) was mapped) to [Undefined Function Group](#page-12-7)

3. Call undefinedStateCallback defined by [ara::exec::StateClient](#page-122-0).

34 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

On receipt of SIGTERM, a [process](#page-11-2) simply commences the actual termination.

<span id="page-33-0"></span>**7.4.1.2 Termination**

ful termination under the control of the [process](#page-11-2).

thus not attempt to terminate a process that no longer exists.

nating state by termination with exit status 0 (EXIT\_SUCCESS).

no overlap between these [processes](#page-11-2) when both are running.

*[\(RS\\_EM\\_00103\)](#page-22-2)*

[Process State](#page-13-8).

*[\(RS\\_EM\\_00103\)](#page-22-2)*

the following actions:

[State](#page-12-7).

<span id="page-33-1"></span>**7.4.1.3 Unexpected Termination**

1. log event, if logging is activated

4. Report the configured [executionError](#page-142-1) via the [ara::exec::State-](#page-125-3)

Please note that [\[SWS\\_EM\\_01309\]](#page-33-3) also applies for [Unexpected Self-termina-](#page-11-6)

Correct *Execution State* reporting performed by [processes](#page-11-2) is a part of consistent

<span id="page-34-2"></span>**[SWS\_EM\_02243] Handling Execution State Running** d[Execution Management](#page-12-0) shall return [kInvalidTransition](#page-126-4) when a [process](#page-11-2) reports Execution State [kRun](#page-103-4)[ning](#page-103-4) (using the method [ara::exec::ExecutionClient::ReportExecution-](#page-107-5)[State](#page-107-5)) and the [process](#page-11-2) is not in [Process State](#page-13-8) Starting.c*[\(RS\\_EM\\_00103\)](#page-22-2)*

To prevent denial-of-service attacks on [Execution Management](#page-12-0) an implementation could rate-limit acceptance of Execution State reports or could request the Operating System to terminate the underlying process. However such reactions are not standard-

[Execution Management](#page-12-0) differentiates between two types of [processes](#page-11-2): [Report](#page-11-3)[ing Processes](#page-11-3) and [Non-reporting Processes](#page-11-4). [Reporting Processes](#page-11-3) are considered to be the normal form of [processes](#page-11-2) and [Non-reporting Processes](#page-11-4)

[Non-reporting Processes](#page-11-4) can be used to support running [Executables](#page-14-3) which have not been designed with the AUTOSAR Adaptive Platform in mind. For example, if an [Executable](#page-14-3) is available as binary only, if it is not feasible to patch its source code

The implicit transition to Running [Process State](#page-13-8) is described by [\[SWS\\_EM\\_01402\]](#page-35-6)

In safety related systems the system designer has to use [Non-reporting Process](#page-11-4) functionality with care. Such [processes](#page-11-2) will probably not provide safety critical functionality and will not be monitored by [Platform Health Management](#page-13-5) but still they might influence other safety related [processes](#page-11-2) and therefore can introduce a safety risk. To isolate [Non-reporting Processes](#page-11-4) from safety critical parts [Resource-](#page-140-0)

An attempt to report *Execution State* by a [Non-reporting Process](#page-11-4) is considered

<span id="page-34-1"></span>**[SWS\_EM\_01403] Reporting Non-reporting Process** d[ara::exec::Execution-](#page-107-5)[Client::ReportExecutionState](#page-107-5) shall treat it as a Violation when invoked by a

35 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

or if the [Executable](#page-14-3) is only used during development time.

[Client::GetExecutionError](#page-125-3) interface.

behavior of [Execution Management](#page-12-0).

<span id="page-34-0"></span>**7.4.1.4 Application Reporting**

are considered to be an exception.

[Group](#page-140-0) can be used (see Section [7.7\)](#page-87-0).

an error by [Execution Management](#page-12-0).

[Non-reporting Process](#page-11-4).c*[\(RS\\_EM\\_00103\)](#page-22-2)*

c*[\(RS\\_EM\\_00103\)](#page-22-2)*

[tion](#page-11-6).

ized.

[Process States](#page-13-8) characterize the lifecycle of a [process](#page-11-2) from the point of view of [Execution Management](#page-12-0). In other words, [Process States](#page-13-8) represent the [Exe](#page-12-0)[cution Management](#page-12-0) internal tracking of the *Execution States* (see Section [7.4.1\)](#page-32-1) and hence there is no need for a standardized type. Note that each [process](#page-11-2) is independent and therefore has its own [Process State](#page-13-8). [Process State](#page-13-8) is used by [Execution Management](#page-12-0) to resolve Execution Dependencies, manage timeouts, etc.

Additionally to the existing values for the [Process State](#page-13-8) (Idle, Starting, Running, Terminating, Terminated), the implementation may define its own [Process](#page-13-8)

**Figure 7.4: process Lifecycle**

<span id="page-35-3"></span>**[SWS\_EM\_01002] Idle Process State** dThe Idle [Process State](#page-13-8) shall be the [Process State](#page-13-8) prior to creation of the [process](#page-11-2) and to resource allocation.c*[\(RS\\_-](#page-22-2)*

<span id="page-35-4"></span>**[SWS\_EM\_01003] Starting Process State** dThe Starting [Process State](#page-13-8) shall apply when the [process](#page-11-2) has been created and resources have been allocated.c*[\(RS\\_-](#page-22-2)*

<span id="page-35-5"></span>**[SWS\_EM\_01004] Running Process State of Reporting Processes** dThe Running [Process State](#page-13-8) shall apply to a [Reporting Process](#page-11-3) after it has reported [kRun-](#page-103-4)

<span id="page-35-6"></span>**[SWS\_EM\_01402]Implicit Running Process State** dFor [Non-reporting Process](#page-11-4) the transition from Starting to Running [Process State](#page-13-8) shall implicitly apply after [Execution Management](#page-12-0) has allocated the required resources and created the run-

<span id="page-35-2"></span>**[SWS\_EM\_01404] Terminating Process State after Termination Request** dThe Terminating [Process State](#page-13-8) shall apply when [Execution Management](#page-12-0) sent

<span id="page-35-1"></span>**[SWS\_EM\_01006] Terminated Process State** dThe Terminated [Process State](#page-13-8) shall apply after the [process](#page-11-2) has terminated and the [process](#page-11-2) resources have been

For [\[SWS\\_EM\\_01006\]](#page-35-1), [Execution Management](#page-12-0) observes the exit status of all [pro](#page-11-2)[cesses](#page-11-2). The mechanism is implementation dependent but could, for example, use the

36 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[ning](#page-103-4) Execution State to [Execution Management](#page-12-0).c*[\(RS\\_EM\\_00103\)](#page-22-2)*

SIGTERM signal to the [process](#page-11-2).c*[\(RS\\_EM\\_00103,](#page-22-2) [RS\\_EM\\_00011\)](#page-21-1)*

Schedule **Running** Terminate **Terminating**

[States](#page-13-8), which are not in conflict/not replacing the existing ones.

**Starting** process created, resources allocated

<span id="page-35-0"></span>**7.4.2 Process States**

**Idle** Execute

*[EM\\_00103\)](#page-22-2)*

*[EM\\_00103\)](#page-22-2)*

time process.c*[\(RS\\_EM\\_00103\)](#page-22-2)*

POSIX waitpid() API.

freed.c*[\(RS\\_EM\\_00103,](#page-22-2) [RS\\_EM\\_00011\)](#page-21-1)*

AUTOSAR AP R22-11

**Terminated** process resources freed

From the resource allocation point of view, the Terminated [Process State](#page-13-8) is similar to the Idle [Process State](#page-13-8) – there is no [process](#page-11-2) running and no resources are allocated. However from the execution point of view, the Terminated [Process](#page-13-8) [State](#page-13-8) is different from Idle as it tells [Execution Management](#page-12-0) that the [process](#page-11-2) has already been executed, terminated and can be now restarted (if needed) as specified in [\[SWS\\_EM\\_01066\]](#page-59-2). The distinction between [Process State](#page-13-8) Idle and Terminated is relevant for resolving [Execution Dependencies](#page-12-2) to [Self-terminat-](#page-11-7)

[Platform Health Management](#page-13-5) requires [Process State](#page-13-8) information for starting

[Platform Health Management](#page-13-5) needs the information that a Supervised [process](#page-11-2) reported Execution State [kRunning](#page-103-4) ([\[SWS\\_EM\\_01004\]](#page-35-5)) to start Alive Supervision.

<span id="page-36-1"></span>**[SWS\_EM\_01210] Report "kRunning received event" to Platform Health Management** d[Execution Management](#page-12-0) shall inform [Platform Health Management](#page-13-5) if a Supervised [process](#page-11-2) has reported Execution State [kRunning](#page-103-4).c*[\(RS\\_EM\\_00103\)](#page-22-2)*

[Platform Health Management](#page-13-5) needs the information that termination of a Supervised [process](#page-11-2) will be initiated ([\[SWS\\_EM\\_01055\]](#page-33-2)) to stop Intra-process Supervisions.

<span id="page-36-2"></span>**[SWS\_EM\_01211] Report "initiating process termination" event to Platform Health Management** d[Execution Management](#page-12-0) shall inform [Platform Health](#page-13-5) [Management](#page-13-5) when a Supervised [process](#page-11-2) termination is about to be initiated.c*[\(RS\\_-](#page-22-2)*

[Platform Health Management](#page-13-5) needs the information that a Supervised [process](#page-11-2) is terminated ([\[SWS\\_EM\\_01006\]](#page-35-1)) to supervise [Self-terminating Processes](#page-11-7).

<span id="page-36-3"></span>**[SWS\_EM\_01212] Report "process terminated" event to Platform Health Management** d[Execution Management](#page-12-0) shall inform [Platform Health Management](#page-13-5)

Hint: Which [processes](#page-11-2) are Supervised by [Platform Health Management](#page-13-5) can be determined by referring to the configuration of [Platform Health Management](#page-13-5).

The above notifications are provided through Inter-Functional Cluster Interface(s) between [Execution Management](#page-12-0) and [Platform Health Management](#page-13-5). As such

37 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

interfaces are vendor-specific, their definition (signature) is not standardized.

when a Supervised [process](#page-11-2) is terminated.c*[\(RS\\_EM\\_00103\)](#page-22-2)*

[ing Processes](#page-11-7) (see Section [7.4.3.1\)](#page-37-1).

*[EM\\_00103\)](#page-22-2)*

and stopping of Supervisions. For details see [\[8\]](#page-15-9).

<span id="page-36-0"></span>**7.4.2.1 Synchronization with Platform Health Management**

<span id="page-37-0"></span>**7.4.3 Startup and Termination**

<span id="page-37-1"></span>**7.4.3.1 Execution Dependency**

the [process](#page-11-2) defining the dependency is started.

i.e. that all dependent [processes](#page-11-2) are running when needed.

regarding the [Process States](#page-13-8) refer to Section [7.4.2.](#page-35-0)

[Process State](#page-13-8).

[Manifest](#page-13-3).

The following dependency use-cases have been identified:

[Execution Management](#page-12-0) can derive an ordering for the startup and termination of [processes](#page-11-2) within [State Management](#page-12-6) framework based on the declared [Execu](#page-12-2)[tion Dependencies](#page-12-2). This ensures that [Applications](#page-13-0) are started before dependent [Applications](#page-13-0) use the services that they provide and, likewise, that [Applica-](#page-13-0)

The [Execution Dependencies](#page-12-2), see [TPS\_MANI\_01041] and [constr\_1606], are configured in the [Execution Manifests](#page-13-3), which is created at integration time based on information provided by the [Application](#page-13-0) developer. An [Execution Depen](#page-12-2)[dency](#page-12-2) defines the provider of functionality required by a [process](#page-11-2) necessary for that [process](#page-11-2) to provide its own functionality. [Execution Management](#page-12-0) ensures the dependent [processes](#page-11-2) are in the state defined by the [Execution Dependency](#page-12-2) before

User-level [Applications](#page-13-0) are expected to use the service discovery mechanisms of [Communication Management](#page-12-1) as the primary mechanism for execution sequencing as this is supported both within a [Machine](#page-14-4) and across [Machine](#page-14-4) boundaries. Thus user-level applications should not rely on [Execution Dependencies](#page-12-2) unless strictly necessary. Which [processes](#page-11-2) are running depends on the current [Function Group](#page-12-5) [States](#page-12-5), including the [Machine State](#page-12-8), see Section [7.5.](#page-46-0) The integrator should ensure that all service dependencies are mapped to the State Management configuration,

In real life, specifying a simple dependency to a [process](#page-11-2) might not be sufficient to ensure that the depending service is actually provided. Since some [processes](#page-11-2) shall reach a certain *Execution State* (see Section [7.4.1\)](#page-32-1) to be able to offer their services to other [processes](#page-11-2), the dependency information shall also refer to [Process State](#page-13-8) of the [process](#page-11-2) specified as dependency. With that in mind, the dependency information may be represented as a pair like: <process>.<processState>. For more details

**Dependency on Running Process State** In case [process](#page-11-2) B has a simple depen-

**Dependency on Terminated Process State** In case [process](#page-11-2) D depends on

38 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

in the dependency section of [process](#page-11-2) B's [Execution Manifest](#page-13-3).

dency on [process](#page-11-2) A, the Running [Process State](#page-13-8) of [process](#page-11-2) A is specified

When [process](#page-11-2) B has a Running [Execution Dependency](#page-12-2) to [process](#page-11-2) A, then [process](#page-11-2) B will only be started once the [process](#page-11-2) A achieves Running

[Self-terminating Process](#page-11-7) C, the Terminated [Process State](#page-13-8) of [pro](#page-11-2)[cess](#page-11-2) C is specified in the dependency section of [process](#page-11-2) D's [Execution](#page-13-3)

[tions](#page-13-0) are shutdown only when their provided services are no longer required.

If [process](#page-11-2) D has Terminated [Execution Dependency](#page-12-2) on [process](#page-11-2) C, then [process](#page-11-2) D will only be started once [process](#page-11-2) C reaches the Terminated state.

A Terminated [Execution Dependency](#page-12-2) specified on a non self-terminating [process](#page-11-2) is considered to be a configuration error as this would indicate a dependency that can only be fulfilled at the next group transition

**Note:** No use-case has been identified for an [Execution Dependency](#page-12-2) on other [Process States](#page-13-8), i.e. Idle or Terminating, and therefore these are not supported for [Execution Dependency](#page-12-2) configuration. See also [\[SWS\\_EM\\_CONSTR\\_01744\]](#page-38-1).

<span id="page-38-1"></span>**[SWS\_EM\_CONSTR\_01744]**{DRAFT} **Definition of process state in the context of the [ExecutionDependency](#page-135-4)** dThe target [ModeDeclaration](#page-136-0) referenced in the role

• It shall be owned by a [ModeDeclarationGroup](#page-136-1) that is referenced by a [Mod](#page-137-0)[eDeclarationGroupPrototype](#page-137-0) (in the role [type](#page-137-1)) that in turn shall be aggre-

• The [shortName](#page-139-0)s of the encapsulated [ModeDeclaration](#page-136-0)s shall only be one of

<span id="page-38-0"></span>**[SWS\_EM\_CONSTR\_00001]**{DRAFT} **Modeling execution dependency for the Terminated state** dA Terminated [ModeDeclaration](#page-136-0) referenced in the [Pro](#page-138-0)[cess](#page-138-0).[stateDependentStartupConfig](#page-138-1).[executionDependency](#page-142-2) shall only be allowed if the process referenced in the [stateDependentStartupConfig](#page-138-1).[execu](#page-142-2)[tionDependency](#page-142-2) has [StartupConfig](#page-142-3).[terminationBehavior](#page-142-0) set to [proces-](#page-143-0)

Consider a [process](#page-11-2), DataLogger, which has an [Execution Dependency](#page-12-2) on another [process](#page-11-2), Storage. For startup this means DataLogger has a [Execution De](#page-12-2)[pendency](#page-12-2) on Storage so the latter is required to be started by [Execution Manage-](#page-12-0)

[processes](#page-11-2) are only started by [Execution Management](#page-12-0) if they reference a requested [Machine State](#page-12-8) or [Function Group State](#page-12-5), but not because of configured [Execution Dependencies](#page-12-2). [Execution Dependencies](#page-12-2) are only used to control a startup or terminate sequence at state transitions. Note that the scope of [Ex](#page-12-2)[ecution Dependency](#page-12-2) resolution is limited to one [Function Group State](#page-12-5) only

39 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[ment](#page-12-0) before DataLogger so that DataLogger can store its data.

[ExecutionDependency](#page-135-4).[processState](#page-135-5) shall fulfill the following conditions:

[\[SWS\\_EM\\_CONSTR\\_00001\]](#page-38-0)

gated by a [Process](#page-138-0).

the following values:

**–** Terminated

[sIsSelfTerminating](#page-143-0).c*[\(RS\\_EM\\_00100\)](#page-21-2)*

(see [constr\_1689] and [\[SWS\\_EM\\_02245\]](#page-62-0)).

**–** Running

c*[\(RS\\_EM\\_00100\)](#page-21-2)*

**Example 7.1**

<span id="page-39-0"></span>**[SWS\_EM\_01050] Start Dependent processes** dDuring startup of a [process](#page-11-2), [Ex](#page-12-0)[ecution Management](#page-12-0) shall respect [Execution Dependencies](#page-12-2) by ensuring that any [processes](#page-11-2) upon which the [process](#page-11-2) to be started depends have reached the

The same [Execution Dependencies](#page-12-2) used to define the startup order are also used to define the termination order. However the situation is reversed as [Execution Man](#page-12-0)[agement](#page-12-0) is required to ensure that dependent [processes](#page-11-2) are terminated **after** the [process](#page-11-2) to ensure that the services required remain available until no longer required.

<span id="page-39-1"></span>**[SWS\_EM\_01051] Termination of processes** dDuring termination of a [process](#page-11-2), [Ex](#page-12-0)[ecution Management](#page-12-0) shall respect [Execution Dependencies](#page-12-2) by ensuring that any [processes](#page-11-2) upon which the [process](#page-11-2) to be terminated depends are not termi-

Consider the same [process](#page-11-2), DataLogger, as above which has an [Execution De](#page-12-2)[pendency](#page-12-2) on another [process](#page-11-2), Storage. For termination the [Execution Depen](#page-12-2)[dency](#page-12-2) indicates [Execution Management](#page-12-0) is required to only terminate Storage after

Note that [\[SWS\\_EM\\_01051\]](#page-39-1) merely requires [Execution Management](#page-12-0) to not terminate the dependent [processes](#page-11-2) before terminating a [process](#page-11-2). It is not an error if the

If no [Execution Dependencies](#page-12-2) are specified between two [processes](#page-11-2) then no

• StorageConsistencyChecker, a self-terminating [process](#page-11-2), it requires Storage to

• Conf igReader, a service [process](#page-11-2), it requires that the StorageConsistencyChecker has reached [Process State](#page-13-8) Terminated;

For startup this means [Execution Management](#page-12-0) should start Storage and wait till it reports [kRunning](#page-103-4), then [Execution Management](#page-12-0) should start StorageConsistencyChecker and wait till it terminates and only then start Conf igReader. For termination the [Execution Dependency](#page-12-2) indicates that [Exe](#page-12-0)[cution Management](#page-12-0) can terminate Storage and Conf igReader simultaneously because StorageConsistencyChecker is already terminated and Conf igReader does not have a direct dependency on Storage. If Conf igReader has to be terminated before Storage, then this can be achieved by adding a direct [Execution Dependency](#page-12-2) be-

40 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

order is imposed and they can be started or terminated in an arbitrary order.

requested [Process State](#page-13-8) before starting the [process](#page-11-2).c*[\(RS\\_EM\\_00100\)](#page-21-2)*

nated before termination of the [process](#page-11-2).c*[\(RS\\_EM\\_00100\)](#page-21-2)*

DataLogger so the latter can flush its data during termination.

[process](#page-11-2) has self-terminated so is not available to be terminated.

• Storage, a service [process](#page-11-2) without any dependencies;

**Example 7.2**

**Example 7.3**

Consider three [processes](#page-11-2):

be in [Process State](#page-13-8) Running;

tween Conf igReader and Storage.

The required dependency information is provided by the [Application](#page-13-0) developer. It is adapted to the specific [Machine](#page-14-4) environment at integration time and made available

[Execution Management](#page-12-0) parses the information and uses it to build the startup sequence to ensure that the required antecedent [processes](#page-11-2) have reached a certain

<span id="page-40-0"></span>**[SWS\_EM\_01001] Execution Dependency error** dIf [Execution Management](#page-12-0) needs to start [process](#page-11-2) A that depends on another [process](#page-11-2) B and [process](#page-11-2) B is not part of the same [Function Group State](#page-12-5) as [process](#page-11-2) A, then Execution Management shall consider this as an Error and fail to start [process](#page-11-2) A.c*[\(RS\\_EM\\_00100\)](#page-21-2)*

Let assume that [process](#page-11-2) "A" depends on the Running [Process State](#page-13-8) of a [pro](#page-11-2)[cess](#page-11-2) "B". At a [Machine State](#page-12-8) transition, [process](#page-11-2) "A" shall be started, because it references the new [Machine State](#page-12-8). However, [process](#page-11-2) "B" does not reference that [Machine State](#page-12-8), so it is not started. Due to the [Execution Dependency](#page-12-2) between the two [processes](#page-11-2), [process](#page-11-2) "A" would never start running in the new [Machine](#page-12-8) [State](#page-12-8) because it waits forever for [process](#page-11-2) "B". This is considered to be a configura-

Please note that requirement [\[SWS\\_EM\\_01001\]](#page-40-0) effectively forbids any [Execution](#page-12-2) [Dependencies](#page-12-2) that spans outside of a single [Function Group State](#page-12-5) (or a [Ma](#page-12-8)[chine State](#page-12-8)) definition, see also [constr\_1689]. This is done on purpose, as this kind of dependencies will introduce hidden dependencies between [Function](#page-12-4) [Groups](#page-12-4) and they will not be visible to [State Management](#page-12-6). If dependencies between [Function Groups](#page-12-4) need to be expressed (e.g. mapping software could have dependency on GPS software), then this should be done inside [State Management](#page-12-6).

Unlike a [Reporting Process](#page-11-3), a [Non-reporting Process](#page-11-4) is in [Process State](#page-13-8) Running directly after start. Regardless of whether the process has completed its initialization phase and is ready to offer its services or not. This means that Running [Execution Dependencies](#page-12-2) are immediately satisfied and thus do not achieve the original semantics when specified for a [Non-reporting Processes](#page-11-4) without further

This limitation can be overcome by introducing a [Companion Process](#page-11-5), which acts as a representative of the [Non-reporting Process](#page-11-4). The [Companion Process](#page-11-5) waits for availability of the service provided by the [Non-reporting Process](#page-11-4) and reports [kRunning](#page-103-4) to [Execution Management](#page-12-0). The [processes](#page-11-2) which in fact need the services of the [Non-reporting Process](#page-11-4) can be configured to be dependent on the [Companion Process](#page-11-5). Please note that the Terminated [Execution Depen](#page-12-2)[dency](#page-12-2) is not affected as [Execution Management](#page-12-0) is informed by the [Operating](#page-13-1) [System](#page-13-1) when [Non-reporting Processes](#page-11-4) are Terminated. Please see Figure

41 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Process State](#page-13-8) before starting a dependent [process](#page-11-2) [\[SWS\\_EM\\_01050\]](#page-39-0).

in the [Execution Manifest](#page-13-3).

tion error and shall also cause run time error.

For more information see [\[10\]](#page-15-11).

action.

[7.5](#page-41-0) for more details.

**Example 7.4**

C D

FG1:Running

A B

dependency

FG1:Off Function Group 1

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

[State](#page-13-8) as per [\[SWS\\_EM\\_01402\]](#page-35-6).

[kRunning](#page-103-4) state.

[process](#page-11-2) **C**.

Process State

<span id="page-41-0"></span>**Figure 7.5: Execution dependencies on Non-reporting Process**

• [Non-reporting Process](#page-11-4) (and [Self-terminating Process](#page-11-7)) **A** references FG1:Running. This process is started first (as it doesn't have any [Execu](#page-12-2)[tion Dependencies](#page-12-2) configured) and automatically enters **Running** [Process](#page-13-8)

• [Companion Process](#page-11-5) **B** is started after [Non-reporting Process](#page-11-4) **A** (please note that **A** and **B** are also standard AUTOSAR [processes](#page-11-2)) enter **Running** state. [process](#page-11-2) **B** can use project specific method to assess if [process](#page-11-2) **A** is fully functional and signal this to [Execution Management](#page-12-0) by reporting (or not)

• [process](#page-11-2) **C** is started when (and only when) [process](#page-11-2) **B** enters **Running** [Pro](#page-13-8)[cess State](#page-13-8) (i.e. reports [kRunning](#page-103-4)). Please note this [Execution Depen](#page-12-2)[dency](#page-12-2) will work independently from reporting / non-reporting configuration of

42 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

state transition Process

Idle Running Terminated

State

B

C

D

A

AUTOSAR AP R22-11

reference

t

• [process](#page-11-2) **D** has **Terminated** [Execution Dependency](#page-12-2) configured on [Self-](#page-11-7) [-terminating Process](#page-11-7) (and [Non-reporting Process](#page-11-4)) **A**. As mentioned

[Execution Management](#page-12-0) provides argument passing for a [process](#page-11-2) containing one or more [StateDependentStartupConfig](#page-142-4) in the role [Process](#page-138-0).[stateDepen](#page-138-1)[dentStartupConfig](#page-138-1). This permits different [processes](#page-11-2) to be started with different

<span id="page-42-2"></span>**[SWS\_EM\_01012] Process Argument Passing** dAt the initiation of startup of a [pro](#page-11-2)[cess](#page-11-2), the aggregated [ProcessArgument](#page-138-2) of the [StartupConfig](#page-142-3) referenced by the [StateDependentStartupConfig](#page-142-4) shall be passed to the [process](#page-11-2) by [Execution](#page-12-0) [Management](#page-12-0) based on [\[SWS\\_EM\\_01072\]](#page-42-3) and [\[SWS\\_EM\\_01078\]](#page-42-4).c*[\(RS\\_EM\\_00010\)](#page-21-3)*

Note that [\[SWS\\_EM\\_01012\]](#page-42-2) deliberately does not specify the OS mechanism used to start a [process](#page-11-2), e.g. the exec-family based POSIX interface, as this is ultimately an

The first argument passed by [Execution Management](#page-12-0) is the name of the [Exe-](#page-14-3)

<span id="page-42-3"></span>**[SWS\_EM\_01072] process Argument Zero** dArgument 0 shall be set to name of the

[Execution Management](#page-12-0) supports passing arguments to a [process](#page-11-2) in the same way that a shell passes command line arguments to a POSIX process. [Execu](#page-12-0)[tion Management](#page-12-0) assigns each [ProcessArgument](#page-138-2).argument to an element in the argv[] array, starting at element index 1, and passes this to the [process](#page-11-2) main() function. [ProcessArgument](#page-138-2) ordering is used to preserve the semantics of an (option, argument) pair such as "-b value", where the "-b" argument must precede the "value" argument. This method supports the short form and long form argument

<span id="page-42-4"></span>**[SWS\_EM\_01078] Process Argument strings** d[ProcessArgument](#page-138-2).[argument](#page-138-3) shall be passed to the [process](#page-11-2) in order with the first [ProcessArgument](#page-138-2).[argument](#page-138-3) start-

The order in which the defined [ProcessArgument](#page-138-2) are passed is defined by the or-

[Execution Management](#page-12-0) initializes environment variables for [processes](#page-11-2). [process](#page-11-2) specific environment variables are configured in its [Execution Manifest](#page-13-3). [Machine](#page-14-4)

43 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

passing conventions typically used in POSIX environments.

dered [StartupConfig](#page-142-3).[processArgument](#page-142-5) aggregation.

ing at Process Argument 1.c*[\(RS\\_EM\\_00010\)](#page-21-3)*

<span id="page-42-1"></span>**7.4.3.3 Environment Variables**

earlier this works out of the box (no special action needed here).

<span id="page-42-0"></span>**7.4.3.2 Arguments**

implementation specific property.

[Executable](#page-14-3).c*[\(RS\\_EM\\_00010\)](#page-21-3)*

arguments.

[cutable](#page-14-3).

specific environment variables are configured in the [Machine Manifest](#page-13-4). During run-

<span id="page-43-1"></span>**[SWS\_EM\_02246] process specific Environment Variables** d[Execution Manage](#page-12-0)[ment](#page-12-0) shall prepare environment variables based on the configuration from [Process](#page-138-0)[.](#page-138-1) [stateDependentStartupConfig](#page-138-1).[startupConfig](#page-142-6).[environmentVariable](#page-142-7) and

<span id="page-43-2"></span>**[SWS\_EM\_02247] Machine specific Environment Variables** d[Execution Man](#page-12-0)[agement](#page-12-0) shall prepare environment variables based on the configuration from [Ma](#page-136-2)[chine](#page-136-2).[environmentVariable](#page-136-3) and pass them during a [process](#page-11-2) start.c*[\(RS\\_EM\\_-](#page-21-3)*

Please note that AUTOSAR meta model (see [\[3\]](#page-15-4)) uses [TagWithOptionalValue](#page-143-2) for environment variables definition ([TPS\_MANI\_01208] and [TPS\_MANI\_01209]). As explained there, the value ([TagWithOptionalValue](#page-143-2).[value](#page-143-3)) can be omitted as a

<span id="page-43-4"></span>**[SWS\_EM\_02249] Missing value from Environment Variable definition** dWhenever [Execution Management](#page-12-0) finds environment variable definition, that has [TagWith-](#page-143-2)[OptionalValue](#page-143-2).[value](#page-143-3) missing, it should use empty string as a value for this envi-

<span id="page-43-3"></span>**[SWS\_EM\_02248] Environment Variables precedence** dWhenever the same environment variable is configured within both the [Execution Manifest](#page-13-3) and the [Ma](#page-13-4)[chine Manifest](#page-13-4) then [Execution Management](#page-12-0) shall use the environment variable

[Execution Management](#page-12-0) is the [AUTOSAR Adaptive Platform](#page-14-1)'s first process. When ready, [Execution Management](#page-12-0) initiates the [Machine State](#page-12-8) transition from the Off state (the default state before EM is started) to the Startup state ([\[SWS\\_EM\\_01023\]](#page-48-1), [\[SWS\\_EM\\_02250\]](#page-48-2)). During the transition, [Execution Manage](#page-12-0)[ment](#page-12-0) requests startup of processes that exist in the Startup [Machine State](#page-12-8).

After the necessary state transition conditions have been met (see Section [7.5.5](#page-55-0) and [7.5.2.1\)](#page-48-0), [Execution Management](#page-12-0) reports [Machine State](#page-12-8) Startup transition confirmation to [State Management](#page-12-6) ([\[SWS\\_EM\\_02241\]](#page-49-1)). At that point, [Execution](#page-12-0) [Management](#page-12-0) hands over responsibility for [Function Group](#page-12-4) state management (i.e.

On a [Machine](#page-14-4), which can be any group of resources, i.e. a physical environment, a virtualized environment over a hypervisor, or an OS-level virtualization (container), [Ex](#page-12-0)[ecution Management](#page-12-0) is not necessarily the first process launched; Other processes needed by the system may exist, such as an [Operating System](#page-13-1) init process, or an [Operating System](#page-13-1) Micro-kernel user-level processes like drivers, filesystem, etc.

44 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

value from the [Execution Manifest](#page-13-3).c*[\(RS\\_EM\\_00010,](#page-21-3) [RS\\_AP\\_00130\)](#page-20-13)*

time environment variables are accessible via POSIX getenv() command.

pass them during a [process](#page-11-2) start.c*[\(RS\\_EM\\_00010,](#page-21-3) [RS\\_AP\\_00130\)](#page-20-13)*

way of specifying environment variable with empty value.

initiation of state change requests) to [State Management](#page-12-6).

ronment variable.c*[\(RS\\_EM\\_00010,](#page-21-3) [RS\\_AP\\_00130\)](#page-20-13)*

<span id="page-43-0"></span>**7.4.4 Machine Startup Sequence**

*[00010,](#page-21-3) [RS\\_AP\\_00130\)](#page-20-13)*

State Change

All of these processes might be started and managed outside of the context of the

Please note that an [Application](#page-13-0) consists of one or more [Executables](#page-14-3). Therefore to launch an [Application](#page-13-0), [Execution Management](#page-12-0) starts [processes](#page-11-2) as

<span id="page-44-0"></span>**[SWS\_EM\_01000] Startup order** dThe startup order of the platform-level [processes](#page-11-2) shall be determined by [Execution Management](#page-12-0) based on [Machine Manifest](#page-13-4)

<span id="page-44-1"></span>**Figure 7.6: Startup sequence**

45 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and [Execution Manifest](#page-13-3) information.c*[\(RS\\_EM\\_00100\)](#page-21-2)*

Figure [7.6](#page-44-1) shows the overall startup sequence.

[AUTOSAR Adaptive Platform](#page-14-1).

instances of each [Executable](#page-14-3).

Please see Section [7.2.5.](#page-28-0)

**Figure 7.7: AUTOSAR Adaptive Platform Boundary**

46 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[State Management](#page-12-6) functional cluster defines the operational state of an [AUTOSAR](#page-14-1) [Adaptive Platform](#page-14-1), while [Execution Management](#page-12-0) performs the transitions be-

The [Execution Manifest](#page-13-3) allows to define in which states the [Modelled Pro](#page-11-1)[cesses](#page-11-1) have to run (see [\[3\]](#page-15-4)). As mentioned before, a [Modelled Process](#page-11-1) is an instance of an [Executable](#page-14-3), which is part of an [Application](#page-13-0). [State Manage](#page-12-6)[ment](#page-12-6) mechanisms grant full control over the set of [Applications](#page-13-0) to be executed and ensures that [processes](#page-11-2) are only executed (and hence resources allocated) when

**Execution State** – An Execution States characterizes the internal lifecycle of each

**Process State** – [Process States](#page-13-8) are managed by an [Execution Management](#page-12-0)

An example for the interaction between these states will be shown in section Section

[Execution Management](#page-12-0) requires that at least one [Function Group](#page-12-4) with the name "MachineFG" is configured for each [Machine](#page-14-4). This [Function Group](#page-12-4) has several mandatory states (see [\[SWS\\_EM\\_02250\]](#page-48-2)). Additional [Machine States](#page-12-8) can be de-

The [Execution Manifest](#page-13-3) defines the relation between processes and [Function](#page-12-5) [Group States](#page-12-5). Therefore it is possible to determine the set of executed processes for each [Function Group State](#page-12-5). A [Function Group State](#page-12-5) is modeled by means of [ModeDeclaration](#page-136-0), see [TPS\_MANI\_01330] [TPS\_MANI\_03145] and

In the API, a [Function Group](#page-12-4) is represented by the class [ara::exec::Func](#page-114-5)[tionGroup](#page-114-5), see [\[SWS\\_EM\\_02263\]](#page-114-2) and a [Function Group State](#page-12-5) by the class [ara::exec::FunctionGroupState](#page-118-3), see [\[SWS\\_EM\\_02269\]](#page-118-1). Class [ara::exec:-](#page-122-0) [:StateClient](#page-122-0) performs state management during the lifetime of a [Machine](#page-14-4), see

47 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

fined on a machine specific basis and are therefore not standardized.

Four different states are relevant for [Execution Management](#page-12-0):

internal state machine. For details see Section [7.4.2.](#page-35-0)

started [process](#page-11-2), see Section [7.4.1](#page-32-1)

**Machine State** – see Section [7.5.2](#page-46-2)

**Function Group State** – see Section [7.5.3](#page-51-0)

<span id="page-46-0"></span>**7.5 State Management**

<span id="page-46-1"></span>**7.5.1 Overview**

actually needed.

[7.5.4.](#page-54-0)

<span id="page-46-2"></span>**7.5.2 Machine State**

[TPS\_MANI\_03194].

[\[SWS\\_EM\\_02275\]](#page-122-3).

tween different states.

[Machine States](#page-12-8) (as well as other [Function Group States](#page-12-5)) are requested by [State Management](#page-12-6). The set of active states is significantly influenced by vehiclewide events and modes. For details on state change management see Section [7.5.5.](#page-55-0)

<span id="page-47-0"></span>**[SWS\_EM\_01032] Machine States configuration** d[Execution Management](#page-12-0) shall obtain the configuration of [Machine States](#page-12-8) from [Function Group](#page-12-4) "MachineFG" within the [SoftwareCluster](#page-140-1) with category PLATFORM\_CORE.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

Please note that according to [constr\_1788] there must be exactly one [Soft-](#page-140-1)

The start-up sequence from initial state Startup to the point where [State Manage](#page-12-6)[ment](#page-12-6), SM, requests the initial running machine state StateXYZ is illustrated in Figure

<span id="page-47-1"></span>**Figure 7.8: Start-up Sequence – from Startup to initial running state StateXYZ**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.9.](#page-48-4) Here, on receipt of the state change request, [Execution Management](#page-12-0) terminates running [processes](#page-11-2) and then starts [processes](#page-11-2) active in the new state before

48 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

confirming the state change to [State Management](#page-12-6).

[wareCluster](#page-140-1) with category PLATFORM\_CORE on each machine.

[7.8.](#page-47-1)

<span id="page-48-4"></span>**Figure 7.9: State Change Sequence – Transition to machine state StateXYZ**

<span id="page-48-2"></span>**[SWS\_EM\_02250]**{DRAFT} **Machine State Startup** d[Execution Management](#page-12-0) shall cease [AUTOSAR Adaptive Platform](#page-14-1) startup if the Startup state is not configured

There are multiple possible strategies after cessation; halting (e.g. in an endless loop), aborting (e.g. resetting ECU through watchdog), etc. The choice is implementation-

<span id="page-48-1"></span>**[SWS\_EM\_01023] Self initiation of Machine State Startup transition** d[Execution](#page-12-0) [Management](#page-12-0) shall self initiate the state transition to the Startup [Machine State](#page-12-8).c

Please note that for [Machine State](#page-12-8) transitions, the requirements of section Section

<span id="page-48-3"></span>**[SWS\_EM\_02555]**{DRAFT} **Failure in Machine State Startup transition** d[Execu](#page-12-0)[tion Management](#page-12-0) shall enter Unrecoverable State in the event of failed transition to

49 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

for [Function Group](#page-12-4) "MachineFG".c*[\(RS\\_EM\\_00101\)](#page-22-3)*

the Startup [Machine State](#page-12-8).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-48-0"></span>**7.5.2.1 Startup**

*[\(RS\\_EM\\_00101\)](#page-22-3)*

[7.5.5](#page-55-0) apply.

specific.

A failure in transition to Startup [Machine State](#page-12-8) is considered as a serious problem. In that event [Execution Management](#page-12-0) can't be sure what level of functionality is available and if a failed state transition can be handled by [State Management](#page-12-6). It is worth to note that the [State Management](#page-12-6) itself can be unavailable or its functionality

<span id="page-49-1"></span>**[SWS\_EM\_02241] Machine State Startup Completion** dUpon completion of initial (self initiated) [Machine State](#page-12-8) transition to the Startup state, [Execution Man](#page-12-0)[agement](#page-12-0) shall make the result of that transition available to [State Management](#page-12-6) through [ara::exec::StateClient::GetInitialMachineStateTransition-](#page-124-2)

Please note that the notification in [\[SWS\\_EM\\_02241\]](#page-49-1) is not done via broadcast message but has to be requested by [State Management](#page-12-6) via the [ara::exec::State-](#page-124-2)

The function [ara::exec::StateClient::GetInitialMachineStateTransi](#page-124-2)[tionResult](#page-124-2) retrieves the result of the Machine State's initial transition to the Startup state. After the Startup state is reached (as described by [\[SWS\\_EM\\_02241\]](#page-49-1)) [Execu](#page-12-0)[tion Management](#page-12-0) does not initiate any further [Function Group State](#page-12-5) changes (this includes [Machine State](#page-12-8)). Instead such changes are requested by [State](#page-12-6)

[Execution Management](#page-12-0) will be controlled by other software entities and should not execute any [Function Group State](#page-12-5) changes on its own (with one exception: [\[SWS\\_EM\\_01023\]](#page-48-1)). This creates some expectations towards system configuration. The specification expects that [State Management](#page-12-6) will be configured to run in every [Machine State](#page-12-8) (this includes Startup, Shutdown and Restart) [SWS\_SM\_- CONSTR\_00001]. Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-14-4). If (for example) system integrator doesn't configure [State Management](#page-12-6) to be started in Startup [Machine State](#page-12-8), then [Machine](#page-14-4) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine State](#page-12-8)

The possibility that the [Machine State](#page-12-8) transition to the Startup state is never reached shall be taken into account. In this case the [State Management](#page-12-6) can interrupt the Startup state transition and request e.g. a recovery state using the [ara::](#page-123-4) [exec::StateClient::SetState](#page-123-4) interface. The [ara::exec::StateClient:-](#page-124-2) [:GetInitialMachineStateTransitionResult](#page-124-2) would return the value [kCan-](#page-126-5)

[Execution Management](#page-12-0) does not perform shutdown/restart of the [Machine](#page-14-4) to avoid embedding project-specific behavior within [Execution Management](#page-12-0). Instead [a](#page-14-4) project-specific actor is expected to provide a mechanism to shutdown/restart the

50 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Client::GetInitialMachineStateTransitionResult](#page-124-2) API.

[Management](#page-12-6) and then performed by [Execution Management](#page-12-0).

that doesn't have [State Management](#page-12-6) configured.

[celled](#page-126-5).

<span id="page-49-0"></span>**7.5.2.2 Shutdown/Restart**

can be very limited at that point in time.

[Result](#page-124-2) API.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

[Machine](#page-14-4), such as, a standalone process that is configured to be started by [Execu](#page-12-0)[tion Management](#page-12-0) during transition to the Shutdown / Restart [Machine State](#page-12-8) or a process started in Startup [Machine State](#page-12-8) that waits for a signal before shutting down the [Machine](#page-14-4). This approach enables the control of both WHEN and HOW shutdown/restart occurs to be managed in a project-specific manner. See [\[3\]](#page-15-4) [constr\_-

Requirements [\[SWS\\_EM\\_02241\]](#page-49-1) and [\[SWS\\_EM\\_01023\]](#page-48-1) dictate a dependency by [Execution Management](#page-12-0) on the presence of the Startup [Machine State](#page-12-8) and [TPS\_MANI\_01330] mandates configuration of Startup and Shutdown / Restart [Machine States](#page-12-8). However there is no equivalent requirement on Shutdown or Restart [Machine States](#page-12-8) as their omission does not prevent [Execution Man](#page-12-0)[agement](#page-12-0) from starting. Therefore, the response by [Execution Management](#page-12-0) to this

A request to [Execution Management](#page-12-0) to change the current [Machine State](#page-12-8) to either Shutdown or Restart is handled the same as any other [Function Group](#page-12-4) state change request. From the point of view of [Execution Management](#page-12-0) all [Function](#page-12-4) [Group](#page-12-4)s are independent and therefore changes to them, can be applied without any

However, from the point of view of [State Management](#page-12-6), where knowledge of the dependencies between different Function Groups exist this may not be true. AUTOSAR assumes that [State Management](#page-12-6) will requests "MachineFG" Shutdown or Restart when it's valid to do so; see [\[10\]](#page-15-11) for advice on how to orchestrate shutdown of the

Please note it is system integrator's responsibility to carefully consider when system shutdown / restart should be requested because all [processes](#page-11-2) which are still running will not be terminated by [Execution Management](#page-12-0), which means that they will not be

As mentioned in Section [7.5.2.1,](#page-48-0) AUTOSAR assumes that [State Management](#page-12-6) will be configured to run in Shutdown and Restart. State transition is not a trivial system change and it can fail for a number of reasons - in which case [State Management](#page-12-6) should remain alive to report errors and wait for further instructions. Please note that the purpose of entering the Shutdown or Restart state is to shutdown or restart the

<span id="page-50-0"></span>**[SWS\_EM\_02549]**{DRAFT} **MachineFG.Off handling** d[Execution Management](#page-12-0) shall refuse a request to change "MachineFG" [Function Group State](#page-12-5) to Off

51 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Machine](#page-14-4) (this includes [State Management](#page-12-6)) in a clean manner.

with error [kInvalidTransition](#page-126-4).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

1618] and [constr\_1619].

side effects.

[Machine](#page-14-4).

able to persist their data.

misconfiguration is implementation-specific.

If there is a group of [Applications](#page-13-0) installed on the machine, it will be useful to have ability of controlling them coherently. For that very reason the concept of [Function](#page-12-4)

Each [Function Group](#page-12-4) has its own set of [processes](#page-11-2) and set of states called [Func](#page-12-5)[tion Group States](#page-12-5). Each [Function Group State](#page-12-5) defines which [processes](#page-11-2) shall be started when [State Management](#page-12-6) requests [Function Group State](#page-12-5) acti-

The [Function Groups](#page-12-4) mechanism is very flexible and is intended as a tool used to start and stop [processes](#page-11-2) of [Applications](#page-13-0). System integrator can assign [pro](#page-11-2)[cesses](#page-11-2) to a [Function Group State](#page-12-5) and then request it by [State Management](#page-12-6).

A [Modelled Process](#page-11-1) may not be assigned to more than one [Function Group](#page-12-4) [constr\_1688]. To see why this constraint is required consider the contrary a [Modelled](#page-11-1) [Process](#page-11-1) mapped to two states in two [Function Groups](#page-12-4). The [Modelled Process](#page-11-1) is now running in the two states and a [Function Group State](#page-12-5) transition in either state would require the [process](#page-11-2) to be terminated. This termination would violate the integrity of the second [Function Group State](#page-12-5) and hence the constraint exists to

In general, [Machine States](#page-12-8) (see Section [7.5.2\)](#page-46-2) are used to control machine lifecycle (startup/shutdown/restart) and [processes](#page-11-2) of platform level [Applications](#page-13-0), while other [Function Group States](#page-12-5) individually control [processes](#page-11-2) which belong to groups of functionally coherent user-level [Applications](#page-13-0). Please note that this doesn't mean that all [processes](#page-11-2) of platform level [Applications](#page-13-0) have to be con-

Figure [7.10](#page-52-0) shows an example of state change sequence where several [pro](#page-11-2)[cesses](#page-11-2) reference [Machine States](#page-12-8) and [Function Group States](#page-12-5) of two additional [Function Groups](#page-12-4) **FG1** and **FG2**. For simplicity, only the three static [Process](#page-13-8)

52 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[States](#page-13-8) Idle, Running, and Terminated are shown for each process.

[Groups](#page-12-4) was introduced to [AUTOSAR Adaptive Platform](#page-14-1).

For details on state change management see Section [7.5.5.](#page-55-0)

<span id="page-51-0"></span>**7.5.3 Function Group State**

vation from [Execution Management](#page-12-0).

prevent this situation.

trolled by [Machine States](#page-12-8).

FG2:Diag

Process State

state

FG2: Off

FG1:Off

F

different StartupOptions

<span id="page-52-0"></span>**Figure 7.10: State dependent process control**

[nating Process](#page-11-7), i.e. it terminates after executing once.

configured, as described in Section [7.4.3.1](#page-37-1)

• [process](#page-11-2) **A** references the [Machine State](#page-12-8) Startup. It is a [Self-termi-](#page-11-7)

• [process](#page-11-2) **B** references [Machine States](#page-12-8) Startup and Running. It depends on the termination of [process](#page-11-2) **A**, i.e. an [Execution Dependency](#page-12-2) has been

• [process](#page-11-2) **C** references [Machine State](#page-12-8) Running only. It terminates when [Machine State](#page-12-8) Diagnostics is requested by [State Management](#page-12-6).

• [processes](#page-11-2) **D** and **E** references [Function Group State](#page-12-5) FG1:Running only and there is no [Execution Dependency](#page-12-2) configured between them. [Execu](#page-12-0)[tion Management](#page-12-0) will start and terminate them in an arbitrary order (e.g. in

• [process](#page-11-2) **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

state transition and starts again, using a different startup configuration.

53 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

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

AUTOSAR AP R22-11

FG2:Off

t

System design and integration should ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all [processes](#page-11-2) which

<span id="page-53-2"></span>**[SWS\_EM\_01107]**{OBSOLETE} **Function Group configuration** d[Execution Man](#page-12-0)[agement](#page-12-0) shall obtain configuration of the [Function Group](#page-12-4) from the [Processed](#page-14-7) [Manifest](#page-14-7) to set-up the [Function Group](#page-12-4) specific state management.c*[\(RS\\_EM\\_-](#page-22-3)*

A proper system configuration requires that each [process](#page-11-2) references in its [Ex](#page-13-3)[ecution Manifest](#page-13-3) one or more [Function Group States](#page-12-5) (which can be [Ma](#page-12-8)[chine States](#page-12-8)) of the same [Function Group](#page-12-4). If a [process](#page-11-2) doesn't reference any [Function Group States](#page-12-5) it will never be started, for more details please refer to

<span id="page-53-1"></span>**[SWS\_EM\_01013]**{OBSOLETE} **Function Group State** d[Execution Management](#page-12-0) shall support the execution of a specific [Modelled Process](#page-11-1), depending on the current [Function Group State](#page-12-5) and on information provided in the [Execution Man-](#page-13-3)

Each [Modelled Process](#page-11-1) is assigned to one or several startup configurations ([Star](#page-142-3)[tupConfig](#page-142-3)), which each can define the startup behavior in one or several [Function](#page-12-5) [Group States](#page-12-5) (including [Machine States](#page-12-8)). For details see [\[3\]](#page-15-4). By parsing this information from the [Execution Manifests](#page-13-3), [Execution Management](#page-12-0) can determine which [Modelled Processes](#page-11-1) need to be launched if a specific [Function](#page-12-5)

<span id="page-53-0"></span>**[SWS\_EM\_01033] process start-up configuration** dTo enable a [Modelled Pro](#page-11-1)[cess](#page-11-1) to be launched in multiple [Function Group States](#page-12-5), [Execution Manage](#page-12-0)[ment](#page-12-0) shall be able to configure the [process](#page-11-2) started on every [Function Group](#page-12-5) [State](#page-12-5) change based on information provided in the [Execution Manifest](#page-13-3).c*[\(RS\\_-](#page-20-12)*

<span id="page-53-3"></span>**[SWS\_EM\_02254]**{OBSOLETE} **Misconfigured process - assigned to more than one Function Group** dDuring a [Function Group State](#page-12-5) transition, any [process](#page-11-2) involved that references states from more than one [Function Group](#page-12-4), shall cause

1. Stop the [Function Group State](#page-12-5) transition, so [State Management](#page-12-6) can de-

3. Set the current [Function Group State](#page-12-5) to [Undefined Function Group](#page-12-7)

4. Report [kFailed](#page-126-6) in the [ara::exec::StateClient::SetState](#page-123-4) interface to

5. Report the [executionError](#page-142-1) configured for requested [Function Group](#page-12-5) [State](#page-12-5) via the [ara::exec::StateClient::GetExecutionError](#page-125-3) interface.

54 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

indicate that the State change request cannot be fulfilled.

reference simultaneously active states should be considered.

[\[SWS\\_EM\\_01066\]](#page-59-2) and chapter [7.5.5](#page-55-0) State Transition.

[Group State](#page-12-5) is entered, and which startup parameters are valid.

*[00101\)](#page-22-3)*

[ifests](#page-13-3).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*[EM\\_00009,](#page-20-12) [RS\\_EM\\_00101\)](#page-22-3)*

EM to perform following actions:

cide how to proceed.

2. Log event if needed

[State](#page-12-7).

Please note AUTOSAR doesn't support the possibility of assigning a single [process](#page-11-2)

<span id="page-54-1"></span>**[SWS\_EM\_01110] Off States** dEach [Function Group](#page-12-4) (including the [Function](#page-12-4) [Group](#page-12-4) "MachineFG") has an Off State which shall be used by [Execution Man-](#page-12-0)

Within any FunctionGroup, including "MachineFG", the "Off" state is mandatory as the initial state [TPS\_MANI\_03195] and cannot have [Modelled Processes](#page-11-1) mapped according to [constr\_3424]. [\[SWS\\_EM\\_01110\]](#page-54-1) and [\[SWS\\_EM\\_01023\]](#page-48-1) together define

[processes](#page-11-2) reference in their [Execution Manifest](#page-13-3) the states in which they want to be executed. A state can be any [Function Group State](#page-12-5), including a [Machine](#page-12-8) [State](#page-12-8). For details see [\[3\]](#page-15-4), especially "State-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.9](#page-48-4) applies to state changes of any [Function Group](#page-12-4) - just replace "MachineFG" by the name of the [Function](#page-12-4) [Group](#page-12-4). On receipt of the state change request, [Execution Management](#page-12-0) terminates no longer needed [processes](#page-11-2) and then starts [processes](#page-11-2) active in the new [Func](#page-12-5)[tion Group State](#page-12-5) before confirming the state change to [State Management](#page-12-6). For

Figure [7.11](#page-55-2) shows a simplified example for the interaction between different types of states, after [State Management](#page-12-6) functional cluster has requested different [Func](#page-12-5)[tion Group States](#page-12-5) . One can see the state transitions of the [Function Group](#page-12-4) and the process and Execution States of one [process](#page-11-2) which references one state of this [Function Group](#page-12-4), ignoring possible delays and dependencies if several [pro-](#page-11-2)

55 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

to more than one [Function Group](#page-12-4), see [\[3\]](#page-15-4) ([constr\_1688]).

[agement](#page-12-0) as initial [Function Group State](#page-12-5).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

the very first [Function Group](#page-12-4) state transition after the power up.

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

and "Function Groups" chapter.

details see Section [7.5.5.](#page-55-0)

<span id="page-54-0"></span>**7.5.4 State Interaction**

[cesses](#page-11-2) were involved.

**process**

Process State

allocate resources

<span id="page-55-0"></span>**7.5.5 State Transition**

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

**Running** perform main functionality

<span id="page-55-2"></span>**Figure 7.11: Interaction between states**

[State Management](#page-12-6) can request to change one or several [Function Group](#page-12-5) [States](#page-12-5) (including the [Machine State](#page-12-8)), using API described in Section [8.2.7.](#page-121-2) [ara:-](#page-123-4) [:exec::StateClient::SetState](#page-123-4) allows [State Management](#page-12-6) to request several [Function Group State](#page-12-5) changes in parallel. If [Machine State](#page-12-8) change is re-

<span id="page-55-1"></span>**[SWS\_EM\_02298] Canceling ongoing state transition** dAfter successful validation of a [ara::exec::StateClient::SetState](#page-123-4) call for a [Function Group](#page-12-4) that is already under state transition, [Execution Management](#page-12-0) shall cancel the ongoing [Function Group State](#page-12-5) transition (and set that request's ara::core::Future to

56 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

quired, the name of the [Function Group](#page-12-4) passed shall be: "MachineFG".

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

*State Transitions managed by EM* AUTOSAR AP R22-11

return (success)

**Terminated** process resources freed

EXIT\_SUCCESS

confirm

trigger

process terminated

[kCancelled](#page-126-5)) before starting the new [Function Group State](#page-12-5) transition (and re-

Before [Execution Management](#page-12-0) cancels an ongoing request according to [\[SWS\\_EM\\_02298\]](#page-55-1) the new request should be assessed as valid, this includes, but

Please note that [\[SWS\\_EM\\_02298\]](#page-55-1) merely ensures that [Execution Management](#page-12-0) first informs the requester of the ongoing transition (instance of [ara::exec::State-](#page-122-0)[Client](#page-122-0)) about the cancellation, before informing the new requester that the new request has been accepted. Both requesters could be the same instance of [ara::-](#page-122-0)

There are no other requirements or assumtions on order in which requests from [ara:-](#page-123-4)

Requesting the same [Function Group State](#page-12-5) like before (independently if the previous state request is already finished or still ongoing) shall be prevented, because it might lead to unwanted execution dependencies. When the same [Function Group](#page-12-5) [State](#page-12-5) is to be requested again another state has to be requested before. Please note that [State Management](#page-12-6) can repeat state transition request (to the same state) if previous transition ended with error. This is allowed because a failed state transition

Since [Execution Management](#page-12-0) allows a new [ara::exec::StateClient::Set-](#page-123-4)[State](#page-123-4) call to interrupt an ongoing transition and thus change the destination [Func](#page-12-5)[tion Group State](#page-12-5) of the transition, it may happen (especially in misconfigured system, or during the development phase) that some of [ara::exec::StateClient:-](#page-123-4) [:SetState](#page-123-4) requests will be issued by mistake. It is in the best interest of [Execution](#page-12-0) [Management](#page-12-0) to inform requester (instance of [ara::exec::StateClient](#page-122-0)) of the ongoing transition, that it had been canceled by a newer request as soon as possible.

<span id="page-56-0"></span>**[SWS\_EM\_02553]**{DRAFT} **Rejecting a state transition to a state that the FG is already in** d[ara::exec::StateClient::SetState](#page-123-4) shall reject the request and return [kAlreadyInState](#page-126-7) error code, if the given [Function Group State](#page-12-5) is already

<span id="page-56-1"></span>**[SWS\_EM\_02554]**{DRAFT} **Rejecting a state transition to a state that the FG is already transition to** d[ara::exec::StateClient::SetState](#page-123-4) shall reject the request and return [kInTransitionToSameState](#page-126-8) error code, if a state transition to the

57 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

given [Function Group State](#page-12-5) is already in progress.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

turning a new ara::core::Future for the new request).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

is not limited to, [\[SWS\\_EM\\_02553\]](#page-56-0) and [\[SWS\\_EM\\_02554\]](#page-56-1).

[:exec::StateClient::SetState](#page-123-4) are processed.

is considered as invalid [Function Group State](#page-12-5).

[exec::StateClient](#page-122-0).

established.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

FG\_B

FG\_A

ON

Process

and [constr\_1689]).

[\[SWS\\_EM\\_02251\]](#page-59-3).

state

dependency

<span id="page-57-0"></span>forbidden dependency

**Figure 7.12: Example configuration for state transition**

Before we specify how internals of a state transition works, let's consider an example configuration illustrated in figure Figure [7.12.](#page-57-0) As we can see [Execution De](#page-12-2)[pendencies](#page-12-2) that spans outside of a [Function Group](#page-12-4) and moreover of a single [Function Group State](#page-12-5) are forbidden. The dependency from [process](#page-11-2) **B** (inside [Function Group](#page-12-4) *FG\_B*) to [process](#page-11-2) **A** (inside [Function Group](#page-12-4) *FG\_A*) is forbidden, as it would introduce hidden dependencies between [Function Groups](#page-12-4) that are not visible to [State Management](#page-12-6). If system configuration requires this kind of dependencies, please see [\[10\]](#page-15-11) for advice on how to configure them. Dependencies outside of a single [Function Group State](#page-12-5) definition are forbidden, as they would result in starting a [process](#page-11-2) that is not configured to run in the given State. For more information on [Execution Dependencies](#page-12-2) see chapter Section [7.4.3.1](#page-37-1) ([\[SWS\\_EM\\_01001\]](#page-40-0)

Please note that [process](#page-11-2) **B** has different [Execution Dependencies](#page-12-2) in [Func](#page-12-5)[tion Group State](#page-12-5) ABC and [Function Group State](#page-12-5) XYZ. This configuration requires existence of two different startup configurations ([StateDependentStar](#page-142-4)[tupConfig](#page-142-4)), which in turns will mandate [process](#page-11-2) **B** restart if [State Management](#page-12-6) request [Function Group State](#page-12-5) change from ABC to XYZ. This is enforced by

58 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ABC

XYZ

From the above we can conclude that each [Function Group](#page-12-4) is a separate entity and state transition of one [Function Group](#page-12-4) doesn't have side effects on another [Function Group](#page-12-4). Please note that this is true from the point of view of [Execution](#page-12-0) [Management](#page-12-0) and may differ from the point of view of [State Management](#page-12-6) (see [\[10\]](#page-15-11)

In the following requirements the [Execution Manifest](#page-13-3) of a [Modelled Process](#page-11-1) is the formal modelling of [process](#page-11-2) startup behaviour and is implemented by means of the aggregation of meta-class [StateDependentStartupConfig](#page-142-4) in the role [Pro-](#page-138-0)

The term "the [process](#page-11-2) references a State" indicates a [functionGroupState](#page-142-8) that references an instance of [StateDependentStartupConfig](#page-142-4) within the Startup-Config that is applicable for the [process](#page-11-2) associated with the specific [Function](#page-12-5)

CurrentState is the current (currently active) State of a [Function Group](#page-12-4) for which the state transition was requested; or the current [Machine State](#page-12-8) if the [Func](#page-12-4)[tion Group](#page-12-4) has "MachineFg" name. In short this is a [Function Group State](#page-12-5)

RequestedState is the state that will become the CurrentState, once the state

In other words CurrentState is the starting point of the transition, the list of the [pro](#page-11-2)[cesses](#page-11-2) that should be currently running inside the [Function Group](#page-12-4) (please note the existence of [Self-terminating Processes](#page-11-7)). RequestedState is a destination point of the state transition, the list of the [processes](#page-11-2) that will be running inside of the [Function Group](#page-12-4) once the state transition finishes successfully (please note the

StartupConfig is a [StateDependentStartupConfig](#page-142-4) that is aggregated in the

State transition is a complicated process, however it is composed out of three simple

• Terminate all [processes](#page-11-2) that are currently running and are not needed in the

• Restart all [processes](#page-11-2) that are currently running and have StartupConfig that

• Start all [processes](#page-11-2) that are not running currently and are needed in the Re-

Please see Section [7.4.1](#page-32-1) and Section [7.4.2](#page-35-0) for more detail information on how [Exe](#page-12-0)[cution Management](#page-12-0) handles termination and start of [processes](#page-11-2) (restart is a se-

59 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

role [Process](#page-138-0).[stateDependentStartupConfig](#page-138-1) for a given [process](#page-11-2).

differs between the CurrentState and the RequestedState

if you need more information on this).

[cess](#page-138-0) ([TPS\_MANI\_01012]).

[Group State](#page-12-5).

logical steps:

or [Machine State](#page-12-8).

transition finishes successfully.

RequestedState

questedState

quence of termination and start).

existence of [Self-terminating Processes](#page-11-7)).

<span id="page-59-0"></span>**[SWS\_EM\_01060] State transition - termination behavior** dOn state transition [Ex](#page-12-0)[ecution Management](#page-12-0) shall request termination ([\[SWS\\_EM\\_01055\]](#page-33-2)) of each [pro](#page-11-2)[cess](#page-11-2) that references the CurrentState in its [Execution Manifest](#page-13-3), but does not reference the RequestedState and has a [Process State](#page-13-8) different than [Idle or

<span id="page-59-3"></span>**[SWS\_EM\_02251] State transition - restart behavior** dOn state transition [Execu](#page-12-0)[tion Management](#page-12-0) shall terminate all [processes](#page-11-2) that reference the CurrentState in its [Execution Manifest](#page-13-3), but references the RequestedState with different StartupConfig and have [Process State](#page-13-8) different than [Idle or Terminated].c

Please note that [\[SWS\\_EM\\_02251\]](#page-59-3) only request a termination of [processes](#page-11-2), the start part will fall under [\[SWS\\_EM\\_01066\]](#page-59-2) requirement thus making the restart complete.

[Execution Management](#page-12-0) monitors the time required by each [process](#page-11-2) to terminate. The default value of the [process](#page-11-2) termination timeout is defined by the system integrator in the [Machine Manifest](#page-13-4), see [TPS\_MANI\_03151]. This value may be overwritten in the startup configuration of individual [processes](#page-11-2) by defining the termination

<span id="page-59-1"></span>**[SWS\_EM\_01065] State transition - process termination timeout monitoring** [d](#page-12-0) [Execution Management](#page-12-0) shall monitor the time required by the [process](#page-11-2) to terminate (the time needed by the [process](#page-11-2) to reach the Terminated [Process State](#page-13-8)).c

<span id="page-59-4"></span>**[SWS\_EM\_02255] State transition - process termination timeout reaction** dIn the event of a [process](#page-11-2) termination timeout (defined by configuration [StartupCon](#page-142-3)[fig](#page-142-3).[timeout](#page-142-9)), [Execution Management](#page-12-0) shall request the [Operating System](#page-13-1) to

On multi-process POSIX platforms, this could be achieved using a SIGKILL signal.

<span id="page-59-5"></span>**[SWS\_EM\_02258] State transition - process termination timeout reporting** dWhen the termination of a [process](#page-11-2) resulted in the timeout, [Execution Management](#page-12-0) shall

[Execution Management](#page-12-0) continues a state-transition even in the presence of nonterminating processes, since the target [Function Group State](#page-12-5) will be reached as these processes will be killed (see [\[SWS\\_EM\\_02255\]](#page-59-4) and [\[SWS\\_EM\\_01060\]](#page-59-0)). Continuing in case of a timeout on termination assures in particular, that the [Function](#page-12-5) [Group State](#page-12-5) "Off" can always be reached (provided that a process termination on

This is different in case of processes that timeout during start-up (see [\[SWS\\_EM\\_02259\]](#page-60-1)): these processes cannot be forced to start and the [Function](#page-12-5)

<span id="page-59-2"></span>**[SWS\_EM\_01066] State transition - start behavior** dOn state transition [Execution](#page-12-0) [Management](#page-12-0) shall start all [processes](#page-11-2) that references the RequestedState in its

60 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

timeout parameter in the [Execution Manifest](#page-13-3), see [TPS\_MANI\_01278].

forcibly terminate the underlying process.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

log the event, if logging is activated.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

OS level is always successful).

[Group State](#page-12-5) will not be reached.

Terminated].c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*[\(RS\\_EM\\_00101\)](#page-22-3)*

*[\(RS\\_EM\\_00101\)](#page-22-3)*

[Execution Manifest](#page-13-3) and have [Process State](#page-13-8) that is [Idle or Terminated].c

[Execution Management](#page-12-0) monitors the time required by each [process](#page-11-2) to start. The start-up timeout is defined per [process](#page-11-2) startup configuration by the system integrator

<span id="page-60-0"></span>**[SWS\_EM\_02253] State transition - process start-up timeout monitoring** d[Exe](#page-12-0)[cution Management](#page-12-0) shall monitor the time required by the [process](#page-11-2) to start-up (the time between [Execution Management](#page-12-0) requesting process creation from the operating system and the [process](#page-11-2) successfully reporting the Running [Process State](#page-13-8)).c

[Execution Management](#page-12-0) monitors the time required by each [process](#page-11-2) to start. The value of the [process](#page-11-2) start-up timeout is defined by the system integrator in the [Exe](#page-13-3)[cution Manifest](#page-13-3), see [TPS\_MANI\_01277]. Please note that startup time for [Non-](#page-11-4) [-reporting Processes](#page-11-4) is zero because [Non-reporting Processes](#page-11-4) immediately switch from [Process State](#page-13-8) Idle to Running skipping the Starting state.

<span id="page-60-2"></span>**[SWS\_EM\_02260] State transition - process start-up timeout reaction** dIn the event of a [process](#page-11-2) start-up timeout (defined by configuration [StartupConfig](#page-142-3).[time](#page-142-9)[out](#page-142-9)), [Execution Management](#page-12-0) shall attempt to restart the [process](#page-11-2) up to [num-](#page-138-4)

[process](#page-11-2) start-up timeout is caused by a malfunction and therefore Execution Management requests termination of the [process](#page-11-2) by the operating system (e.g. using SIGKILL) rather than requesting termination through SIGTERM as the [process](#page-11-2) is

<span id="page-60-3"></span>**[SWS\_EM\_02280] Effect on Execution Dependency** dA restart attempt according to [\[SWS\\_EM\\_02260\]](#page-60-2) shall not fulfill any terminated dependencies.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-60-4"></span>**[SWS\_EM\_02310] State transition - process termination after start-up timeout reaction** dIn case a [process](#page-11-2) start-up timeout occurred after [Execution Management](#page-12-0) attemted to restart the [process](#page-11-2) [numberOfRestartAttempts](#page-138-4) times, [Execution](#page-12-0) [Management](#page-12-0) shall request the [Operating System](#page-13-1) to terminate the underlying [pro-](#page-11-2)

<span id="page-60-1"></span>**[SWS\_EM\_02259] State transition - process start-up timeout reporting** dWhen the start-up of a [process](#page-11-2) resulted in the timeout, [Execution Management](#page-12-0) shall

1. Stop the [Function Group State](#page-12-5) transition, so [State Management](#page-12-6) can de-

4. Report [kFailed](#page-126-6) in the [ara::exec::StateClient::SetState](#page-123-4) interface to

61 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

3. Set the CurrentState to [Undefined Function Group State](#page-12-7).

indicate that the State change request cannot be fulfilled.

in the [Execution Manifest](#page-13-3), see [TPS\_MANI\_01277].

[berOfRestartAttempts](#page-138-4) times.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

assumed to be in an erroneous state.

[cess](#page-11-2).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

perform following actions:

cide how to proceed.

2. log event, if logging is activated

*[\(RS\\_EM\\_00101\)](#page-22-3)*

*[\(RS\\_EM\\_00101\)](#page-22-3)*

5. Report the configured [executionError](#page-142-1) via the [ara::exec::State-](#page-125-3)

<span id="page-61-1"></span>**[SWS\_EM\_02552]**{DRAFT} **State transition - integrity or authenticity check failed** dWhen the start-up of a [process](#page-11-2) results in the failure of an integrity or authenticity check and strict mode is active ([\[SWS\\_EM\\_02305\]](#page-100-1)), [Execution Management](#page-12-0) shall

1. Stop the [Function Group State](#page-12-5) transition, so [State Management](#page-12-6) can de-

4. Report [kIntegrityOrAuthenticityCheckFailed](#page-126-9) in the [ara::exec::-](#page-123-4) [StateClient::SetState](#page-123-4) interface to indicate that the State change request

5. Report the configured [executionError](#page-142-1) via the [ara::exec::State-](#page-125-3)

<span id="page-61-0"></span>**[SWS\_EM\_02312] Order of process start-up timeout reaction** d[Execution Man](#page-12-0)[agement](#page-12-0) shall perform the terminate reaction [\[SWS\\_EM\\_02310\]](#page-60-4) before reporting to

When starting new [processes](#page-11-2), [Execution Management](#page-12-0) is obligated to perform dependency resolution. When doing so it may came across a configuration where [process](#page-11-2) B depends on [process](#page-11-2) A, but [process](#page-11-2) A needs to be restarted during state change. Another example is a configuration where [process](#page-11-2) D depends on a [Self-terminating Process](#page-11-7) C to be in [Process State](#page-13-8) Terminated. [process](#page-11-2) C has to be started and terminated in the requested [Function Group State](#page-12-5) to fulfill

62 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

D's [Execution Dependency](#page-12-2). Please see Figure [7.13](#page-62-1) for more details.

3. Set the CurrentState to [Undefined Function Group State](#page-12-7).

[Client::GetExecutionError](#page-125-3) interface.

[Client::GetExecutionError](#page-125-3) interface.

[State Management](#page-12-6) [\[SWS\\_EM\\_02259\]](#page-60-1).c*[\(RS\\_EM\\_00101\)](#page-22-3)*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

perform following actions:

cide how to proceed.

cannot be fulfilled.

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

2. log event, if logging is activated

Function Group 2

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Process State

FG2:Off FG2:Running FG2:Fallback

Self Termination

<span id="page-62-1"></span>**Figure 7.13: Dependency resolution during state change**

<span id="page-62-0"></span>**[SWS\_EM\_02245] Dependency resolution during state change** d[Execution](#page-12-0) [Management](#page-12-0) shall perform [Execution Dependency](#page-12-2) resolution against the [pro-](#page-11-2)

Please note that [\[SWS\\_EM\\_02245\]](#page-62-0) doesn't bring new functionality to state transition. It merely ensures that [\[SWS\\_EM\\_02251\]](#page-59-3) and [\[SWS\\_EM\\_01066\]](#page-59-2) are performed on [process](#page-11-2) A, before [\[SWS\\_EM\\_01066\]](#page-59-2) is performed on [process](#page-11-2) B. If this order is not ensured then [\[SWS\\_EM\\_02245\]](#page-62-0) could not be satisfied as [process](#page-11-2) A will be a

Description of [Function Group State](#page-12-5) transition in this chapter may give impression that, it is required to first stop all [processes](#page-11-2) that are not needed in Requested-State, before you can start any of the [processes](#page-11-2) that are needed. Please note that this is not the case. Step by step approach of this chapter was chosen to introduce as

63 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[process](#page-11-2) that is configured for CurrentState and not for RequestedState.

[cesses](#page-11-2) that are configured for RequestedState.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

State

A

B

D

C

AUTOSAR AP R22-11

t

dependency on process C "Terminated"

Information Classification: Internal

<sup>A</sup> <sup>B</sup> <sup>C</sup> <sup>D</sup>

different StartupOptions

dependency on process A "Running"

much clarity as possible, when describing [Function Group State](#page-12-5) transition. Implementers are free to parallelize as much steps (needed for state transition) as possible

[Execution Management](#page-12-0) considers a state transition has been performed success-

• All [processes](#page-11-2) expected to terminate have terminated ([\[SWS\\_EM\\_01060\]](#page-59-0))

• Dependency resolution ([\[SWS\\_EM\\_02245\]](#page-62-0)) has identified [processes](#page-11-2) to

• All started ([\[SWS\\_EM\\_01066\]](#page-59-2)) or restarted [\[SWS\\_EM\\_02251\]](#page-59-3)) [Reporting](#page-11-3)

<span id="page-63-0"></span>**[SWS\_EM\_01067] Actions on Completion State Transition** dOn successful completion of a state transition, [Execution Management](#page-12-0) shall set the CurrentState to the RequestedState and report success back to [State Management](#page-12-6).c*[\(RS\\_EM\\_-](#page-22-3)*

<span id="page-63-1"></span>**[SWS\_EM\_02313] [Unexpected Termination](#page-12-3) of starting [processes](#page-11-2) during [Function Group State](#page-12-5) transition** dIn case of [Unexpected Termination](#page-12-3) during [process](#page-11-2) startup ([\[SWS\\_EM\\_01066\]](#page-59-2)), [Execution Management](#page-12-0) shall perform

1. Stop the [Function Group State](#page-12-5) transition, so [State Management](#page-12-6) can de-

4. Report [kFailedUnexpectedTerminationOnEnter](#page-126-10) in the [ara::exec::-](#page-123-4) [StateClient::SetState](#page-123-4) interface to indicate that the State change request

5. Report the configured [executionError](#page-142-1) via the [ara::exec::State-](#page-125-3)

Please note that [\[SWS\\_EM\\_02313\]](#page-63-1) also applies to [Unexpected Self-termina-](#page-11-6)

<span id="page-63-2"></span>**[SWS\_EM\_02314] [Unexpected Termination](#page-12-3) of terminating [processes](#page-11-2) during [Function Group State](#page-12-5) transition** dIn case of [Unexpected Termination](#page-12-3) during [process](#page-11-2) termination ([\[SWS\\_EM\\_01060\]](#page-59-0),[\[SWS\\_EM\\_02251\]](#page-59-3)), [Execution Man-](#page-12-0)

If process B depends on the termination of process A during the startup phase of a [Function Group State](#page-12-5) transition, [\[SWS\\_EM\\_01309\]](#page-33-3) (unexpected termination) applies: if a process dies before finishing its task, the [Function Group State](#page-12-5) tran-

64 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[agement](#page-12-0) shall log the event, if logging is activated.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

sition will be stopped and an error will be reported to [State Management](#page-12-6).

3. Set the CurrentState to [Undefined Function Group State](#page-12-7).

for a particular implementation.

start/stop

the following actions:

cide how to proceed.

cannot be fulfilled.

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

[tion](#page-11-6).

2. log event, if logging is activated

[Client::GetExecutionError](#page-125-3) interface.

*[00101\)](#page-22-3)*

fully when the following have occurred:

[Processes](#page-11-3) have reported [kRunning](#page-103-4).

<span id="page-64-0"></span>**[SWS\_EM\_02297] StateClient usage restriction** d[StateClient](#page-13-9) API shall treat it as a Violation when invoked by a [process](#page-11-2) with [Process](#page-138-0).[functionClusterAffili](#page-138-5)[ation](#page-138-5) configured to anything else than STATE\_MANAGEMENT.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

If not protected [StateClient](#page-13-9) can be used to destabilise [Machine](#page-14-4), see Section [8.2.7](#page-121-2)

65 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

for more details.

<span id="page-65-0"></span>**7.6 Deterministic Execution**

event-driven or cyclic; i.e. time-driven.

the behavior in the absence of errors.

given deadline (a point in time).

ways produces the same output.

depends on the system and on the safety goals.

calculation. For details see [7.6.2.](#page-67-0)

In real-time systems, deterministic execution often means, that a calculation of a given set of input data always produces a consistent output within a bounded time, i.e. the

In the context of [Execution Management](#page-12-0), the term "calculation" can apply to execution of a thread, a [process](#page-11-2), or a group of [processes](#page-11-2). The calculation can be

It is also worthwhile to note that determinism must be distinguished from other nonfunctional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines

There are multiple elements in determinism and here we distinguish them as follows:

• Time Determinism: The output of the calculation is always produced before a

• Data Determinism: Given the same input and internal state, the calculation al-

• Full Determinism: Combination of Time and Data Determinism as defined above.

In particular, deterministic behavior is important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

Expected use cases of the [AUTOSAR Adaptive Platform](#page-14-1) where such determinism

• Software Lockstep: To execute ASIL C/D applications with high computing performance demands, specific measures, such as software lockstep are required, due to high transient hardware error rates of high performance microprocessors. Software lockstep is a technique where the calculation is done redundantly through two different execution paths and the results are compared. To make the redundant calculations comparable, software lockstep requires a fully deterministic

• Reuse of verified software: The deterministic subsystem shows the same behavior on different platforms which satisfy the performance and resource needs of the subsystem, regardless of other differences in each environment, such as existence of unrelated applications. Examples include the different development and simulation platforms. Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem is deployed on and don't need to be repeated.

66 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-65-1"></span>**7.6.1 Determinism**

behavior is reproducible.

is required include:

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve this, sufficient and guaranteed computing resources (processor time, memory, service response times etc.) should be assigned to the software entities that perform the calculation. For more information on resources see

Non-deterministic "best-effort" [processes](#page-11-2) can request guaranteed minimum resources for basic functionality, and additionally can have maximum resources specified for monitoring purposes. However, if Time Determinism is requested, the resources must be guaranteed at any time, i.e. minimum and maximum resources are identical.

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this is an error detectable by the Application. In non-deterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can

Fully-Deterministic behavior additionally requires Data Determinism, however in many

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results always need to be exactly

A common approach to verify Data Determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent. Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

Non-deterministic behavior may arise from different reasons; for example insufficient computing resources, or uncoordinated access of data, potentially by multiple threads

67 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

be tolerated and mitigated without dedicated error management.

<span id="page-66-0"></span>**7.6.1.1 Time Determinism**

cases Time Determinism is sufficient.

the same, assuming the same initial internal state.

requiring the use of dedicated hardware.

<span id="page-66-1"></span>**7.6.1.2 Data Determinism**

<span id="page-66-2"></span>**7.6.1.3 Full Determinism**

Determinism must be guaranteed.

chapter [7.7.](#page-87-0)

running on multiple processor cores. The order in which the threads access such data

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculations, sporadic unrelated events, race conditions, deviating random numbers etc., i.e. for the same input and initial conditions it always produces the same result within

As explained in [7.6.1,](#page-65-1) future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specify mechanisms which support deterministic multithread execution to support high performance software lockstep so-

• Safety goals for Highly Automated Driving (HAD) systems can be up to ASIL D.

• High Performance Computing (HPC) demands can only be met by non automotive-grade, e.g. consumer electronics (CE), microprocessors, which have high transient hardware error rates compared to automotive-grade microcontrollers. Most likely no such microprocessor is available for ASIL above B, at

• To deal with high error rates, ASIL C/D HAD applications require specific measures, in particular software lockstep, where execution is done redundantly

• To make these redundant calculations comparable, software lockstep requires a

• To meet HPC demands, highly predictable and reliable multi-threading must be

Two redundant [processes](#page-11-2), which run in an internal cycle, get in each cycle the same input data via regular interfaces of [Communication Management](#page-12-1) and produce (in

[Execution Management](#page-12-0) provides [DeterministicClient](#page-132-1) APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers. In case of multiple [processes](#page-11-2) for redundant execution, the [Deter](#page-132-1)[ministicClient](#page-132-1) interacts with a [DeterministicSyncMaster](#page-13-10) to ensure identical

The activation time stamps are provided by local time sychronization slave or master, and the redundant executions between the [processes](#page-11-2) are handled by the corresponding [DeterministicSyncMaster](#page-13-10), which propagates the activation time stamp

68 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the absence of errors) the same results, due to full deterministic execution.

through two different paths and the result is compared to detect errors.

will affect the result, which makes it non-deterministic ("race condition").

a given time.

<span id="page-67-0"></span>**7.6.2 Deterministic Client**

supported

lutions. Here are some additional rationales behind it:

least for the parts relevant to the design.

behavior of the redundantly executed [processes](#page-11-2).

fully deterministic calculation as defined in [7.6.1.3.](#page-66-2)

and the calculated cycle information for next execution to all the connected [Deter](#page-132-1)[ministicClient](#page-132-1). The calculated data of the application [processes](#page-11-2) is published

For each execution cycle, the [DeterministicSyncMaster](#page-13-10) synchronizes the [De](#page-132-1)[terministicClient](#page-132-1)s. It makes sure that random numbers and activation time stamps that are sent to [DeterministicClient](#page-132-1)s are identical for the redundantly execution. The [DeterministicClient](#page-132-1)s then synchronize the triggering of execution based on the received activation time stamps. An optional software lockstep framework may subscribe to the output of the redundant [processes](#page-11-2) and compare the output to detect failures (e.g. transient processor core or memory errors due to radiation) in one of the redundant [processes](#page-11-2). This infrastructure layer can span over multiple

The [AUTOSAR Adaptive Platform](#page-14-1) needs to provide some library functions to support redundant deterministic execution with sufficient isolation. The library functions [\(](#page-132-1) [DeterministicClient](#page-132-1)) run in the context of the user [process](#page-11-2). Figure [7.14](#page-68-0) considers how [DeterministicClient](#page-132-1) can be used in one of the redundantly executed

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

<span id="page-68-0"></span>**Figure 7.14: Cyclic Deterministic Execution**

Cyclic [process](#page-11-2) behavior is controlled by a wait point API. The API returns a code to control the process mode (register services/ service discovery/ init/ run/ terminate). The execution is triggered by the [ara::exec::DeterministicClient](#page-110-0) (see

69 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::com ara::com

details not yet specified

RunWorkerPool()

worker

GetActivationTime() GetNextActivationTime()

workers joining

through [Communication Management](#page-12-1).

hardware instances and is implementation specific.

[processes](#page-11-2).

**user process**

WaitForActivation()

Service Discovery Init

Services

Terminate Run

[\[SWS\\_EM\\_02210\]](#page-110-4)), depending on a defined period or on received events. Within a [process](#page-11-2), all input data is available via ara::com (polling-based access only) when

The workload can be deployed to a worker pool API, which allows deterministic execution of a set of container elements (e.g. data sets), which are processed in parallel by the same runnable object (i.e. application function). The runnable object is not allowed to exchange any information while it is running, i.e. it doesn't access data which can be altered by other instances of the runnable object to avoid race conditions. The runnable object instances can physically run in parallel or sequentially in any order. For details

Additional [DeterministicClient](#page-132-1) APIs provide random numbers and activation time stamps. Common HAD algorithms use particle filters which require random numbers. If used from within the worker pool, the random numbers are assigned to specific container elements to allow deterministic redundant execution. The activation time stamps don't change until the [process](#page-11-2) reaches its next wait point. For deterministic redundant execution, random number seeds and time stamps need to be synchronized. For

At the end of the execution cycle, the [process](#page-11-2) returns to the wait point and waits for

The APIs of [DeterministicClient](#page-132-1) are standardized and provide abstraction of the application deployment on the actual hardware. The implementation is vendor specific and needs to be configured at integration time individually for each [process](#page-11-2) which

The [DeterministicClient](#page-132-1) Class is only local to the [process](#page-11-2). Therefore, there is

Different variants of the [DeterministicClient](#page-132-1) might work in a software lockstep environment or stand-alone, to support cyclic execution and deterministic worker pools.

<span id="page-69-0"></span>**[SWS\_EM\_02551]**{DRAFT} **Missing DeterministicClient** dIf the configuration of [De](#page-13-11)[terministicClient](#page-13-11) is missing then [ara::exec::DeterministicClient::-](#page-111-4)

70 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[WaitForActivation](#page-111-4) shall return Error [kFailed](#page-126-6).c*[\(RS\\_EM\\_00053\)](#page-21-4)*

execution starts and is stable over one execution cycle. For details see [7.6.3.1.](#page-70-1)

see [7.6.3.2.](#page-73-0)

details see [7.6.3.3](#page-76-0) and [7.6.3.4.](#page-76-1)

currently no security concern foreseen for this API.

the next activation.

uses it.

**Figure 7.15: Deterministic Execution Interface**

This section describes the APIs shown in Figure [7.14,](#page-68-0) and how they need to be used by a [process](#page-11-2) to execute deterministically, so the [process](#page-11-2) can be transparently inte-

[Execution Management](#page-12-0) provides an API to trigger and control recurring, i.e. cyclic

<span id="page-70-2"></span>**[SWS\_EM\_01301] Cyclic Execution** d[Execution Management](#page-12-0) shall provide a blocking wait point API [ara::exec::DeterministicClient::WaitForActiva-](#page-111-4)

After the [process](#page-11-2) has been started by [Execution Management](#page-12-0), it reports [ara:-](#page-103-7) [:exec::ExecutionState](#page-103-7) [kRunning](#page-103-4) (see [7.4.1\)](#page-32-1) and calls [ara::exec::Deter-](#page-111-4)

71 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-70-0"></span>**7.6.3 Cyclic Deterministic Execution**

grated into a software lockstep environment.

execution of the main thread code within a [process](#page-11-2).

<span id="page-70-1"></span>**7.6.3.1 Control of Cyclic Execution**

[tion](#page-111-4).c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_EM\\_00113\)](#page-22-4)*

[ministicClient::WaitForActivation](#page-111-4).

The [process](#page-11-2) executes one cycle when [ara::exec::DeterministicClient::-](#page-111-4) [WaitForActivation](#page-111-4) returns and then calls the API again to wait for the next activa-

A return value controls the internal lifecycle (e.g. init, run, terminate) of the [process](#page-11-2), see Figure [7.14.](#page-68-0) The return codes are used to synchronize the behavior of two [pro-](#page-11-2)

<span id="page-71-1"></span>**[SWS\_EM\_01302] Cyclic Execution Control** d[ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) shall return a code to control the execution mode of the calling [process](#page-11-2). Possible codes are [kRegisterServices](#page-103-8), [kServiceDis-](#page-103-9)

The [ara::exec::ActivationReturnType](#page-103-10) (see [\[SWS\\_EM\\_02201\]](#page-103-5)) returned from [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) determines the ac-

• [kRegisterServices](#page-103-8) – The [process](#page-11-2) registers its communication services, i.e. the services it offers via [Communication Management](#page-12-1). This should be the only occasion for performing service registering. No other functionality should be performed in this step to limit resource consumption and runtime, so no dedicated

• [kServiceDiscovery](#page-103-9) – The [process](#page-11-2) does communication service discovery. This should be the only occasion for performing service discovery, except a service needs to be replaced later (see ([\[SWS\\_EM\\_01304\]](#page-71-0)). No other functionality should be performed in this step to limit resource consumption and runtime, so

• [kInit](#page-104-4) – The [process](#page-11-2) initializes its internal data structures. The worker pool (see [7.6.3.2\)](#page-73-0) can be accessed once or several time sequentially. A budget (see

• [kRun](#page-104-5) – The [process](#page-11-2) performs one cycle of its normal cyclic execution. This can be repeated indefinitely. The worker pool (see [7.6.3.2\)](#page-73-0) can be accessed once or several times sequentially within a cycle. A budget (see [7.6.3.5\)](#page-77-0) needs to be

• [kTerminate](#page-104-6) – The deterministic client prepares to terminate. It is up to the [process](#page-11-2) whether this also leads to the actual termination of the [process](#page-11-2) and if so the actual termination is performed according to [\[SWS\\_EM\\_01404\]](#page-35-2), see

<span id="page-71-2"></span>**[SWS\_EM\_01303] Cyclic Execution Control Sequence** dThe return code of [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) shall follow this sequence: [kRegisterServices](#page-103-8), [kServiceDiscovery](#page-103-9), [kInit](#page-104-4), [kRun](#page-104-5), and [kTermi](#page-104-6)[nate](#page-104-6). Note that [kRun](#page-104-5) is expected to be returned multiple times.c*[\(RS\\_EM\\_00052\)](#page-21-5)*

<span id="page-71-0"></span>**[SWS\_EM\_01304] Service Modification** dIn case a service which is accessed by the [process](#page-11-2) needs to be replaced (e.g. due to unavailability) while the [kRun](#page-104-5) cycles are

72 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cesses](#page-11-2) in case they are executed redundantly.

tions taken at each cycle:

assigned.

Section [7.4.2.](#page-35-0)

budget needs to be assigned.

no dedicated budget needs to be assigned.

[7.6.3.5\)](#page-77-0) needs to be assigned to the "Init" cycle.

[covery](#page-103-9), [kInit](#page-104-4), [kRun](#page-104-5), and [kTerminate](#page-104-6).c*[\(RS\\_EM\\_00052\)](#page-21-5)*

tion.

executed, [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) shall return [kServiceDiscovery](#page-103-9) once immediately after [ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) is called, and then continue with the normal [kRun](#page-104-5)

The service discovery update needs to be triggered in an implementation specific way, e.g. through a callback triggered by StartFindService indicating service unavailability. Because the service discovery update runs in addition to the [kRun](#page-104-5) execution within a [kRun](#page-104-5) cycle, the worst case execution time estimation and budget assignment need to consider that [kRun](#page-104-5) and [kServiceDiscovery](#page-103-9) might run sequentially within

The point in time when [ara::exec::DeterministicClient::WaitForActiva](#page-111-4)[tion](#page-111-4) returns with [kRegisterServices](#page-103-8), [kServiceDiscovery](#page-103-9), [kInit](#page-104-4), [kRun](#page-104-5) (first [kRun](#page-104-5) cycle only, otherwise see below) or [kTerminate](#page-104-6) is implementation specific. In

The activation behavior of the [kRun](#page-104-5)-cycles can be realized by [Execution Manage](#page-12-0)[ment](#page-12-0) together with the [Communication Management](#page-12-1) as required by the safety con-

• Periodic activation means that [ara::exec::DeterministicClient::-](#page-111-4) [WaitForActivation](#page-111-4) returns periodically based on a configured period.

• Event-triggered activation means that [ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) returns based on the communicationevent-triggers that are configured for the [process](#page-11-2) from the outside via [Communication Management](#page-12-1), e.g. by external units, events generated due to

Details of the synchronization for both periodic and event-triggered activation are dis-

<span id="page-72-0"></span>**[SWS\_EM\_01351] Execution Cycle Time** d[ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) shall return [kRun](#page-104-5) when a configurable [cycle-](#page-132-2)[TimeValue](#page-132-2) (as measured from the last return of [kRun](#page-104-5)) has been reached.c*[\(RS\\_-](#page-21-5)*

<span id="page-72-2"></span>**[SWS\_EM\_02550]**{DRAFT} **Execution Cycle Termination** d[ara::exec::Deter](#page-111-4)[ministicClient::WaitForActivation](#page-111-4) shall return [kTerminate](#page-104-6) when the [kRun](#page-104-5)-cycle is to be terminated by either exceeding the [kRun](#page-104-5) loop count [\[SWS\\_EM\\_01323\]](#page-82-2) or by [DeterministicSyncMaster](#page-13-10) synchronization response

<span id="page-72-1"></span>**[SWS\_EM\_01352] Execution Cycle Timeout** d[ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) shall return error [kCycleOverrun](#page-126-11) if the previous cycle did overrun (i.e. configured [cycleTimeValue](#page-132-2) has been exceeded).c*[\(RS\\_EM\\_-](#page-21-5)*

Note that with respect to [\[SWS\\_EM\\_01352\]](#page-72-1), the deterministic client used by the Application detects the [cycleTimeValue](#page-132-2) overrun and reports it to the application. The

73 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

case of redundant execution, the sequences need to be synchronized.

cept. Execution can be triggered via two distinct mechanisms.

cycle.c*[\(RS\\_EM\\_00051,](#page-21-6) [RS\\_EM\\_00052\)](#page-21-5)*

the configured execution cycle time (see below).

the arrival of data or timer events.

[\[SWS\\_EM\\_01326\]](#page-85-1).c*[\(RS\\_EM\\_00052\)](#page-21-5)*

cussed in section [7.6.4.](#page-80-0)

*[EM\\_00052\)](#page-21-5)*

*[00052\)](#page-21-5)*

Application developer/System Designer can then take the relevant project-specific ac-

<span id="page-73-1"></span>**[SWS\_EM\_01353] Event-triggered Cycle Activation** dIf the configured [cycle-](#page-132-2)[TimeValue](#page-132-2) is zero, [ara::exec::DeterministicClient::WaitForActiva-](#page-111-4)

[DeterministicSyncMaster](#page-13-10) provides support for event triggered [ara::](#page-111-4) [exec::DeterministicClient::WaitForActivation](#page-111-4) (see Section [7.6.4.1\)](#page-80-1) as well as synchronized cyclic execution. In these cases the return from [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) is synchronized through a *Synchronization Response Message* from [DeterministicSyncMaster](#page-13-10)

This cyclic behavior can be used in a software lockstep environment to initialize and trigger execution of redundant [processes](#page-11-2) and compare the results after a cycle has finished. For redundant execution, the execution behavior and its budget (activation timing, computing time, computing resources) should be explicitly visible at integration

Optionally, e.g. if necessary for a software lockstep implementation, all input data as received via [Communication Management](#page-12-1) should be available when a cycle starts

<span id="page-73-2"></span>**[SWS\_EM\_01305] Worker Pool** d[Execution Management](#page-12-0) shall provide a blocking API [ara::exec::DeterministicClient::RunWorkerPool](#page-111-5) to run a determinis-

The worker pool is triggered by the main-thread of the [process](#page-11-2) in a sequential order. [ara::exec::DeterministicClient::RunWorkerPool](#page-111-5) is blocking and therefore there is no parallelism between the main-thread and the worker pool. The user [pro](#page-11-2)[cess](#page-11-2) is not allowed to create threads on its own by using normal POSIX mechanisms

tic worker pool to be used within the [process](#page-11-2) execution cycle.c*[\(RS\\_EM\\_00053\)](#page-21-4)*

[ara::exec::DeterministicClient::RunWorkerPool](#page-111-5) registers a [runnableObj](#page-111-6), along with a [container](#page-111-7). The [container](#page-111-7) contains a set of objects, which are processed in parallel by the the [container](#page-111-7) invoked from multiple workers (e.g. based on POSIX threads) in the pool (see Figure [7.16\)](#page-75-0). This means, the deterministic worker pool is used to process a set of [container](#page-111-7) elements, which are the parameters to the [runnableObj](#page-111-6). Each element in the [container](#page-111-7) represents a job to be computed. The deterministic distribution of the elements to individual workers

74 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tion](#page-111-4) shall support event triggered activation.c*[\(RS\\_EM\\_00052\)](#page-21-5)*

[\[SWS\\_EM\\_01326\]](#page-85-1)[\[SWS\\_EM\\_01327\]\[SWS\\_EM\\_01327\]](#page-85-2).

time to configure [Execution Management](#page-12-0) accordingly.

and guaranteed to be deterministically consistent.

to avoid the risk of inducing indeterministic behavior.

is done by using the container iterator.

<span id="page-73-0"></span>**7.6.3.2 Worker Pool**

tions.

<span id="page-74-0"></span>**[SWS\_EM\_01306] processing Container Objects** d[ara::exec::Determinis](#page-111-5)[ticClient::RunWorkerPool](#page-111-5) shall sequentially (using the iterator of input parameter [container](#page-111-7)) call a method [ara::exec::WorkerRunnable::Run](#page-108-5) (input parameter [runnableObj](#page-111-6)) on every element of [container](#page-111-7), by using a worker pool of size

The Worker object passed to [ara::exec::DeterministicClient::RunWork](#page-111-5)[erPool](#page-111-5) is an instance of [ara::exec::WorkerRunnable](#page-108-6). This would typically be achieved through a sub-class derived from [ara::exec::WorkerRunnable](#page-108-6) using

Within [ara::exec::DeterministicClient::RunWorkerPool](#page-111-5) the elements of [container](#page-111-7) are iteratively processed by the background worker pool. If more elements are available than workers then sequential processing will occur. In pseudo-code (ignoring parallelisation) the method [ara::exec::DeterministicClient::Run-](#page-111-5)

<sup>4</sup> DeterministicClient::RunWorkerPool( WorkerRunnable<typename C::value\_type>&

The implementation and size of the worker pool (i.e. number of threads) is hidden from the [Application](#page-13-0). The Integrator decides about the size and the implementation and configures a parameter [numberOfWorkers](#page-132-3). The distribution of the worker threads to

75 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

public inheritance to enable project-specification extensions to be added.

[numberOfWorkers](#page-132-3).c*[\(RS\\_EM\\_00053\)](#page-21-4)*

[WorkerPool](#page-111-5) behaves as follows:

2

<sup>5</sup> {

<sup>12</sup> }

<sup>14</sup> }

<sup>13</sup> return r;

<sup>1</sup> std::array<WorkerThread,4> workers;

w, C& container) noexcept

<sup>6</sup> ara::core::Result r;

<sup>8</sup> auto c = container.begin(); <sup>9</sup> while( c != container.end() ) { <sup>10</sup> w.Run( \*c++, workers[count++] );

<sup>11</sup> count %= workers.size();

<sup>7</sup> int count = 0;

<sup>3</sup> template<typename C> ara::core::Result<void>

processor cores is left to the Operating System.

2

nd set of container elements

<span id="page-75-0"></span>worker runnable object

**Figure 7.16: Worker Pool Usage**

If the number of required container elements exceeds the number of workers (threads) in the deterministic worker pool, [Execution Management](#page-12-0) can use the worker pool several times sequentially (with unrestricted interleaving), which shall be transparent

To achieve Data Determinism, the parallel workers need to satisfy certain implementation properties, e.g. no exchange of data is allowed between the instances of the runnable object which are processed by the workers. For details see [\[11\]](#page-15-12). Other, more complex solutions which allow interaction between the workers would be possible, but they increase complexity, reduce utilization and transparency, and are error-prone re-

The worker pool runs within the [process](#page-11-2) context of the caller of this API. It is designed as part of [Execution Management](#page-12-0) to guarantee the deterministic behavior by incorporating it in the [ara::exec::DeterministicClient::WaitForActi-](#page-111-4)

An example for the implementation of a [ara::exec::WorkerRunnable](#page-108-6) can be

The aim is to abstract the data processing as far as possible, irrespective of the actual number of available threads. Example: a job with N similar sub-jobs (e.g. N

76 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

worker pool worker worker worker worker

iterator

1 st set of container elements

parameter object (container)

to the user of the worker pool.

garding the deterministic behavior.

[vation](#page-111-4) cycle.

found in [\[11\]](#page-15-12).

Kalman-filters). The job is assigned to the worker pool by calling [ara::exec::-](#page-111-5) [DeterministicClient::RunWorkerPool](#page-111-5). The workrt pool processes it using a

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions ([runnableObj](#page-111-6)) could add unnecessary complexity and can lead to extremely heterogeneous runtime utilization, as each [runnableObj](#page-111-6) may have different computing time. This would complicate the planning

[Execution Management](#page-12-0) provides the [ara::exec::DeterministicClient::-](#page-112-4) [GetRandom](#page-112-4) [\[SWS\\_EM\\_02225\]](#page-112-2) API to support the distribution of [Deterministic](#page-13-12)

If used from within [ara::exec::DeterministicClient::RunWorkerPool](#page-111-5), the random numbers are assigned to specific [container](#page-111-7) elements, using the [container](#page-111-7)

The [ara::exec::DeterministicClient::SetRandomSeed](#page-112-5) API can be used to seed the pseudo random numbers generation to guarantee the deterministic behavior

Implementations of [DeterministicClient](#page-132-1) which do not need to support redundant

The deterministic user [process](#page-11-2) might need timing information while cyclically (see [7.6.3.1\)](#page-70-1) processing its input data in the [kRun](#page-104-5) cycle. The used time value may have an influence on the calculated results. Therefore, [Execution Management](#page-12-0) returns deterministic timestamps that represent the points in time when the current cycle was activated and when the next cycle will be activated, if this value is known. The timestamps are required to be identical for [processes](#page-11-2) which are executed redundantly, e.g.

<span id="page-76-2"></span>**[SWS\_EM\_01310] Get Activation Time** d[Execution Management](#page-12-0) shall provide an API [ara::exec::DeterministicClient::GetActivationTime](#page-113-5) which returns an [ara::exec::DeterministicClient::TimeStamp](#page-104-7) that represents the point in time when the current [kRun](#page-104-5) cycle was activated by [ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) (see [\[SWS\\_EM\\_01301\]](#page-70-2)). Deterministic means, that the timestamps are identical for [processes](#page-11-2) which are executed redundantly. Subsequent calls within a cycle shall always return the same value.c*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_-](#page-22-4)*

77 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

given [runnableObj](#page-111-6) (in this example the Kalman-filter).

[Random Numbers](#page-13-12) to workers within the worker pool.

iterator, to allow deterministic redundant execution.

<span id="page-76-0"></span>**7.6.3.3 Random Numbers**

<span id="page-76-1"></span>**7.6.3.4 Time Stamps**

*[EM\\_00113\)](#page-22-4)*

in a lockstep environment (see [7.6.2\)](#page-67-0).

of resource deployment, which is necessary for black-box integration.

by incorporating it in the DeterministicClient::WaitForActivation cycle.

execution can provide standard random numbers without specific properties.

<span id="page-77-2"></span>**[SWS\_EM\_01311] Activation Time Unknown** dIf [ara::exec::Deterministic-](#page-113-5)[Client::GetActivationTime](#page-113-5) is called from outside a [kRun](#page-104-5) cycle, [Execution](#page-12-0)

<span id="page-77-3"></span>**[SWS\_EM\_01312] Get Next Activation Time** d[ara::exec::Deterministic-](#page-113-6)[Client::GetNextActivationTime](#page-113-6) shall provide a deterministic timestamp that represents the point in time when the next [kRun](#page-104-5) cycle will be activated by [ara::](#page-111-4) [exec::DeterministicClient::WaitForActivation](#page-111-4) (see [\[SWS\\_EM\\_01301\]](#page-70-2)). Deterministic means, that the timestamps are identical for [processes](#page-11-2) which are executed redundantly. Subsequent calls within a cycle shall always return the same value.c

<span id="page-77-1"></span>**[SWS\_EM\_01313] Next Activation Time Unknown** d[ara::exec::Determinis](#page-113-6)[ticClient::GetNextActivationTime](#page-113-6) shall return [kNoTimeStamp](#page-126-12) if [Deter](#page-132-1)[ministicClient](#page-132-1).[cycleTimeValue](#page-132-2) is configured to zero.c*[\(RS\\_EM\\_00051,](#page-21-6) [RS\\_-](#page-21-4)*

To ensure Time Determinism (see [7.6.1.1\)](#page-66-0), i.e. to make sure that a cyclic deterministic execution within a [process](#page-11-2) (see [7.6.3.1\)](#page-70-1) is finished at a given deadline we need:

• [Execution Management](#page-12-0) supports deterministic multithreading to meet high

• The integrator needs to assign appropriate resources to the [process](#page-11-2), see Sec-

• The integrator needs to configure deadline monitoring, possibly execution budget

To make sure that all [processes](#page-11-2) which use the [DeterministicClient](#page-132-1) APIs get enough computing resources and can finish their cycle in time, it is in particular important to know when the worker pool ([ara::exec::DeterministicClient::Run-](#page-111-5)[WorkerPool](#page-111-5)) is needed within a [kInit](#page-104-4) and [kRun](#page-104-5) [ara::exec::Deterministic-](#page-111-4)[Client::WaitForActivation](#page-111-4) cycle. Also, a good computing resource utilization can only be achieved if usage of the workers (i.e. of available cores) can be distributed evenly over time. If the application code is known to the integrator, it should not be a problem to analyze the behavior and configure the system accordingly. However, if third party "black box" applications are delivered for integration, their resource demands need to be described in a standardized way, so the integrator has a rough idea about the distribution of resource consumption within a [ara::exec::Determinis-](#page-111-4)

To describe budget needs within the [kInit](#page-104-4) and [kRun](#page-104-5) cycle, we use a normalized value [NormalizedInstruction](#page-137-2) to specify runtime consumption on the target system.

78 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• The integrator needs to assign appropriate scheduling policies.

[Management](#page-12-0) shall return [kNoTimeStamp](#page-126-12).c*[\(RS\\_EM\\_00053\)](#page-21-4)*

*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_EM\\_00113\)](#page-22-4)*

*[EM\\_00053,](#page-21-4) [RS\\_EM\\_00113\)](#page-22-4)*

tion [7.7.](#page-87-0)

monitoring.

<span id="page-77-0"></span>**7.6.3.5 Real-Time Resources**

performance demand, see [7.6.3.2.](#page-73-0)

[ticClient::WaitForActivation](#page-111-4)-cycle.

[NormalizedInstruction](#page-137-2) = runtime in sec \* clock frequency in Hz

but allows the description of comparative resource needs.

[ministicClientResourceNeeds](#page-133-0), and [TPS\_MANI\_01199]).

• *numberOfInstructions* [NormalizedInstructions]

• *speedup* = sequental runtime / parallelized runtime

• *sequentialInstructionsBegin* [NormalizedInstructions]

• *sequentialInstructionsEnd* [NormalizedInstructions]

The average speedup, over the complete 500 instructions is 1.3.

• *numberOfInstructions* = 500

• *sequentialInstructionsBegin* = 100

• *numberOfWorkers* = 2

• *speedup* = 1.3

sequentially.

**Examples**

**Example 7.5**

[NormalizedInstruction](#page-137-2) does not reflect the actual number of code instructions,

The following parameters ([DeterministicClientResource](#page-132-4), see [TPS\_MANI\_- 01200] in [\[3\]](#page-15-4)) are relevant for describing the computing time budget needs of a [pro-](#page-11-2)

The parameters are needed to be specified twice per [process](#page-11-2) which uses [Deter](#page-132-1)[ministicClient](#page-132-1), once for the [kInit](#page-104-4) cycle and once for the [kRun](#page-104-5) cycles ([Deter-](#page-133-0)

This is the normalized runtime consumption on the target system within one cycle, assuming the "worst-case" runtime where the workers would be executed

Defines how much faster the calculations within one cycle can be finished if [numberOfWorkers](#page-132-3) (see [7.6.3.2\)](#page-73-0) are physically available, i.e. if enough cores

This is the normalized sequential runtime at the beginning of the cycle (which mostly cannot be parallelized), before the main usage of the worker pool starts.

This is the normalized sequential runtime at the end of the cycle (which mostly

cannot be parallelized), after the main usage of the worker pool has ended.

The [process](#page-11-2) uses the worker pool mainly in the middle of the cycle. The first 100 (normalized) instructions are mostly sequential, the next 275 instructions have a benefit when using the worker pool, and the last 125 instructions are mostly sequential again.

79 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

were available on the machine to perform parallel execution of all workers.

[cess](#page-11-2) which uses [ara::exec::DeterministicClient::RunWorkerPool](#page-111-5).

end of cycle

end of cycle

NormalizedInstructions

thread

• *sequentialInstructionsEnd* = 125

main thread

100

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 200

• *sequentialInstructionsEnd* = 0

• *numberOfInstructions* = 200

• *numberOfWorkers* = 3

• *speedup* = 2.9

• *numberOfWorkers* = 2

0 375 500

0 200

The [process](#page-11-2) fully utilizes the worker pool throughout the cycle.

**Figure 7.18: No benefit from worker pool**

80 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

main thread

workers main

**Figure 7.17: Worker pool used in middle of cycle**

The [process](#page-11-2) runs sequentially throughout most of the cycle and does not benefit in using the worker pool, i.e. the overhead of using the worker pool compensates the

begin of cycle

**Example 7.6**

parallelization gain.

• *speedup* = 1

begin of cycle

**Example 7.7**

AUTOSAR AP R22-11

NormalizedInstructions

end of cycle

• *sequentialInstructionsBegin* = 0

• *sequentialInstructionsEnd* = 0

<span id="page-80-0"></span>**7.6.4 Deterministic Synchronization**

<span id="page-80-1"></span>**7.6.4.1 DeterministicSyncMaster**

event-triggered activation in the execution cycles.

0 200

**Figure 7.19: Full utilization of worker pool**

The API [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) is described in [7.6.3](#page-70-0) as the wait point in deterministic redundant execution. In this section, more details on synchronization behaviors will be provided for both periodic and

A [DeterministicSyncMaster](#page-13-10) [TPS\_MANI\_01406] is a synchronization control point that receives the synchronization requests through a dedicated communication channel, for example ara::com, and sends the calculated cycle information for the next execution cycle to the connected [DeterministicClient](#page-132-1)s in the same domain.

Note that it is not limited to use ara::com or API of other communication channel, and it is up to the vendor to decide which to use. This specification only describes the integration with ara::com API for [DeterministicSyncMaster](#page-13-10). The integration with other communication APIs is not covered and may be specified in a later release.

Figure [7.20](#page-81-1) shows an example of how a [DeterministicSyncMaster](#page-13-10) controls the synchronization for two [DeterministicClient](#page-132-1)s of the application [process](#page-11-2) based

81 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

on ara::com interface for request and response communication.

workers

begin of cycle

AUTOSAR AP R22-11

NormalizedInstructions

<span id="page-81-1"></span>**Figure 7.20: Sequence Diagram of the Synchronization Control Messages with single**

For event-triggered activation, a specific policy of the synchronization should be provided. The policy is highly dependent on vendor solution and requirements, for example, the synchronization response is sent to the [DeterministicClient](#page-132-1)s only if the synchronization requests from all the [processes](#page-11-2) are received. There can be more complicated policies, e.g. the match of 2 out of 3 synchronization requests are received

For periodic activation, the [DeterministicClient](#page-132-1)s require a single synchronization for the first [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) call that is initiated after the execution of [kInit](#page-104-4) or [kServiceDiscovery](#page-103-9) cycle (see [\[SWS\\_EM\\_01304\]](#page-71-0) for service modification). The activation response includes a global time stamp for the activation of the first [kRun](#page-104-5) cycle, which should also give a reasonable time buffer for receiving the activation response for the [DeterministicClient](#page-132-1)s through the channel. All [DeterministicClient](#page-132-1)s will count on local time until the activation time is reached and then starts [kRun](#page-104-5). Further calls of [ara::exec::De](#page-111-4)[terministicClient::WaitForActivation](#page-111-4) will not send any synchronization request, but just return when the predefined deadline that was configured with [cycle-](#page-132-2)[TimeValue](#page-132-2) property is reached by the local time counter (see [\[SWS\\_EM\\_01351\]](#page-72-0)). The handling of missed deadline in the [kRun](#page-104-5) cycles for periodic activation is described

For both periodic and event-triggered activation, a set of parameters need to be defined

<span id="page-81-0"></span>**[SWS\_EM\_01320]**{DRAFT} **Number of [DeterministicClient](#page-132-1)s** dThe number of [DeterministicClient](#page-132-1)s that are connected to the [DeterministicSyncMaster](#page-134-0) shall be defined by attribute [numberOfConnectedClients](#page-134-1).c*[\(RS\\_EM\\_00050,](#page-21-7) [RS\\_-](#page-21-6)*

82 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

before the given deadline, which is also known as the M-out-of-N (MooN) policy.

**[DeterministicSyncMaster](#page-13-10)**

in [\[SWS\\_EM\\_01352\]](#page-72-1).

*[EM\\_00051,](#page-21-6) [RS\\_EM\\_00053\)](#page-21-4)*

before the [DeterministicSyncMaster](#page-13-10) starts.

<span id="page-82-0"></span>**[SWS\_EM\_01321]**{DRAFT} **Minimum number of required synchronization requests** dThe attribute [minimumNumberOfRequests](#page-133-1) shall define the minimum number of required synchronization requests (from the connected [Deterministic-](#page-132-1)[Client](#page-132-1)s in the same domain) that are necessary to be received by the [Determin](#page-134-0)[isticSyncMaster](#page-134-0) to continue calculation of the next cycle.c*[\(RS\\_EM\\_00050,](#page-21-7) [RS\\_-](#page-21-4)*

The MooN policy defines a rule for [DeterministicSyncMaster](#page-13-10) to decide when it should respond to the synchronization requests for next execution cycle. N is the number of the [processes](#page-11-2) that are connected to the [DeterministicSyncMaster](#page-13-10) in the same domain ([\[SWS\\_EM\\_01320\]](#page-81-0)), and M is the minimum required synchronization requests to be received in the same domain ([\[SWS\\_EM\\_01321\]](#page-82-0)). The usage of MooN can be modified based on the requirements of the redundant execution. For example, when M requests are received (M < N), the [DeterministicSyncMas](#page-13-10)[ter](#page-13-10) may ignore the rest of the unreceived requests, and start calculating the cycle information for the next activation based on the received requests. The cycle information is encapsulated into a response message and propagated to all of the connected [DeterministicClient](#page-132-1)s. If M equals N, this means all of the requests from N [DeterministicClient](#page-132-1)s should be received before proceeding to the calculation of

Note that for the current release only MooN policy is described and the configuration

<span id="page-82-1"></span>**[SWS\_EM\_01322]**{DRAFT}**Calculation of the next cycle** dIf [verificationMethod](#page-134-2) is set to [DeterministicSyncMOutOfN](#page-133-2), [DeterministicSyncMaster](#page-134-0) shall calculate the next activation time based on the MooN policy and the received synchronization request. The MooN policy shall use the attribute [numberOfConnectedClients](#page-134-1) as N and the attribute [minimumNumberOfRequests](#page-133-1) as M. The received synchronization request is used as the current valid input (see [\[SWS\\_EM\\_01325\]](#page-85-0)).c*[\(RS\\_EM\\_00050,](#page-21-7)*

The calculated cycle information is sent via a response message to all connected [De](#page-132-1)[terministicClient](#page-132-1)s (see [\[SWS\\_EM\\_01326\]](#page-85-1)). Based on the response message, a [DeterministicClient](#page-132-1) triggers the next execution cycle on the activation time by returning from the [ara::exec::DeterministicClient::WaitForActivation](#page-111-4)

<span id="page-82-2"></span>**[SWS\_EM\_01323]**{DRAFT} **Total [kRun](#page-104-5) loop count** dIf [maxRunCycleLoop](#page-134-3) is configured not to be zero, [ara::exec::DeterministicClient::WaitForActiva](#page-111-4)[tion](#page-111-4) (of the referencing [DeterministicClient](#page-132-1)) shall return [kTerminate](#page-104-6), after

<span id="page-82-3"></span>**[SWS\_EM\_01324]**{DRAFT}**Infinite [kRun](#page-104-5) loop** dOmission of [maxRunCycleLoop](#page-134-3) configuration or a setting of zero shall indicate an infinite [kRun](#page-104-5) cycle count.c*[\(RS\\_EM\\_-](#page-21-4)*

83 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Note: The data type for storing the [kRun](#page-104-5) loop count is implementation specific.

[kRun](#page-104-5) has been returned [maxRunCycleLoop](#page-134-3) timesc*[\(RS\\_EM\\_00053\)](#page-21-4)*

of other policies may be specified in a later release.

*[EM\\_00053\)](#page-21-4)*

next cycle .

*[RS\\_EM\\_00053\)](#page-21-4)*

call.

*[00053\)](#page-21-4)*

The current specification of [DeterministicSyncMaster](#page-13-10) supports redundant deterministic execution in single domain. Multiple domains are not part of current specification. The [DeterministicSyncMaster](#page-13-10) acts as a Time Slave [TPS\_MANI\_01409], in order to receive the global time stamp when it is needed for calculating and distributing the deterministic time stamps of execution cycles. The [processes](#page-11-2) implemented with [DeterministicClient](#page-132-1)s should be in the same global time domain as the [De](#page-13-10)[terministicSyncMaster](#page-13-10), so they can be synchronized even if they are connected

For single domain synchronization, both [DeterministicClient](#page-132-1) and [Determinis](#page-13-10)[ticSyncMaster](#page-13-10) can use the local time resource for simplicity and efficiency when acquiring the current time. The access of the local time can be achieved by calling

The assurance of secure access to the Time Resource should be managed by the Policy Decision Point (PDP) and Policy Enforcement Point (PEP) configurations for Time Slave and Master. For example an Access Manager may be able to grant the permission for [DeterministicSyncMaster](#page-13-10) to access the configured Time Master and Time Resource. As the [DeterministicSyncMaster](#page-13-10) exposes only ara::com and ara::tsync interfaces, access control to functions of the [DeterministicSync-](#page-13-10)

When the [process](#page-11-2) is running in the execution cycles, each cycle needs to be synchronized by calling [ara::exec::DeterministicClient::WaitForActi](#page-111-4)[vation](#page-111-4). The behaviors to synchronize the [process](#page-11-2) and the redundancies should be performed by the [DeterministicSyncMaster](#page-13-10), which can be deployed in Execution Management [process](#page-11-2), Software Lockstep [process](#page-11-2) or in a separate [process](#page-11-2). Figure [7.21](#page-83-0) shows an example of running the [DeterministicSyncMaster](#page-13-10) in a sep-

<span id="page-83-0"></span>**Figure 7.21: An example deployment of [DeterministicSyncMaster](#page-13-10) in a separate pro-**

The Software Lockstep is an optional framework to ensure identical behavior of the redundantly executed [processes](#page-11-2). The Software Lockstep framework does not necessarily interact with [DeterministicSyncMaster](#page-13-10), but they can be integrated in order to simplify the control logic and reduce the communication effort over ara::com

84 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::core::SteadyClock or, for example, the std::chrono APIs.

[Master](#page-13-10) should be enforced using IAM for ara::com and ara::tsync.

through network or gateway.

arate [process](#page-11-2).

**cess**

or other dedicated communication channels. For example the Software Lockstep may also need to understand the state of each execution cycle, in order to give more reasonable and trusty comparison results. Figure [7.22](#page-84-1) gives examples of a Software Lockstep framework in library mode and [process](#page-11-2) mode. Details of Software Lockstep will be

<span id="page-84-1"></span>**Figure 7.22: process mode (left) and library mode (right) integration**

For [process](#page-11-2) mode of Software Lockstep, the [DeterministicSyncMaster](#page-13-10) functionality can be integrated inside the Software Lockstep as a library. For library mode of Software Lockstep, it can be integrated into the [DeterministicSyncMaster](#page-13-10) [pro-](#page-11-2)

Figure [7.23](#page-84-2) and [7.24](#page-84-3) illustrates examples of the possible ways to integrate [Determin](#page-13-10)[isticSyncMaster](#page-13-10) with the Software Lockstep in [process](#page-11-2) mode and library mode for cross domain with two [DeterministicSyncMaster](#page-13-10)s. For both modes, the [De](#page-13-10)[terministicSyncMaster](#page-13-10)s should be connected via the synchronization channel for making the final decision. Whether multiple Software Lockstep instances should run in different domains is not within the scope of this concept as it depends on the deploy-

<span id="page-84-2"></span>**Figure 7.23: Library Mode with multiple [DeterministicSyncMaster](#page-13-10)s**

<span id="page-84-3"></span>**Figure 7.24: Process Mode with multiple [DeterministicSyncMaster](#page-13-10)s**

In this section, we specify the basic elements of the control messages, in order to run redundant deterministic execution based on platform vendor implementation and data structure. Dedicated interface(s) and data structure(s) will be specified in a later

85 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-84-0"></span>**7.6.4.2 Synchronization Control Messages**

ment and solution of the vendor based on the available integration possibilities.

specified in a later release.

[cess](#page-11-2).

release.

<span id="page-85-0"></span>**[SWS\_EM\_01325] Synchronization Request Message** dThe [ara::exec::Deter](#page-111-4)[ministicClient::WaitForActivation](#page-111-4) for a [DeterministicClient](#page-132-1) activation shall send a synchronization request message to the connected [Determinis-](#page-13-10)

• **Activation timestamp of the previous cycle**: the activation of the previous cycle

• **Code of the current cycle**: the type of the current cycle is used to determine the type of next execution cycle. Possible codes are [kServiceDiscovery](#page-103-9), [kInit](#page-104-4),

• **Count of the current loop**: the number of the execution loop is used to determine when [ara::exec::DeterministicClient::WaitForActiva-](#page-111-4)

The concrete structure of the synchronization request/response messages, including the data types of the members, is platform specific. Additionally, the interface mechanism is between two platform specific elements and therefore also platform specific. In case the interface between DeterministicClient and DeterministicSyncMaster is realized using ara::com communication, the required identification could be a combination of the service instance ID of the service skeleton in the DeterministicClient/DeterministicSyncMaster sending the message and the instance ID of the sending process.

<span id="page-85-1"></span>**[SWS\_EM\_01326] Synchronization Response Message** dA [Deterministic-](#page-13-10)[SyncMaster](#page-13-10) shall send a synchronization response message to all the connected [DeterministicClient](#page-132-1)s when the applied synchronization policy is matched.c*[\(RS\\_-](#page-21-7)*

• **Activation timestamp for the next cycle**: The calculated activation timestamp

• **Code of the next cycle**: The determined code of the next cycle. Possible values are [kRun](#page-104-5), [kServiceDiscovery](#page-103-9), and [kTerminate](#page-104-6). A [kSer](#page-103-9)[viceDiscovery](#page-103-9) code is returned when a service modification is necessary (see [\[SWS\\_EM\\_01304\]](#page-71-0)). The code [kTerminate](#page-104-6) indicates the termination of the deterministic client and is returned when the total [kRun](#page-104-5) loop count is reached or the termination is requested by Execution Management (see [\[SWS\\_EM\\_01404\]](#page-35-2)).

As for the request message, the concrete structure, including the data types of the

<span id="page-85-2"></span>**[SWS\_EM\_01327] Return of the wait point API** dA [ara::exec::Determinis](#page-111-4)[ticClient::WaitForActivation](#page-111-4) call shall not return until the local time counter

86 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

A synchronization response should contain at least the following data members:

• **Identification**: the request needs to provide a unique identification.

[ticSyncMaster](#page-13-10).c*[\(RS\\_EM\\_00050,](#page-21-7) [RS\\_EM\\_00051,](#page-21-6) [RS\\_EM\\_00053\)](#page-21-4)*

is used for calculate the next cycle.

[tion](#page-111-4) should return [kTerminate](#page-104-6).

*[EM\\_00050,](#page-21-7) [RS\\_EM\\_00051,](#page-21-6) [RS\\_EM\\_00053\)](#page-21-4)*

members, of the response message is platform specific.

of the next execution cycle.

[kRun](#page-104-5).

A synchronization request should contain at least the following data members:

• **Identification**: the request needs to provide a unique identification.

reaches the activation timestamp that was sent with the response message of the syn-

<span id="page-86-0"></span>**[SWS\_EM\_01328]**{DRAFT} **Immediate return from wait point** dA "0" value in the synchronization response message timestamp [\[SWS\\_EM\\_01326\]](#page-85-1) shall indicate that [ara::exec::DeterministicClient::WaitForActivation](#page-111-4) call shall return im-

87 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

chronization for the next [kRun](#page-104-5) cycle.c*[\(RS\\_EM\\_00050,](#page-21-7) [RS\\_EM\\_00053\)](#page-21-4)*

mediately.c*[\(RS\\_EM\\_00050,](#page-21-7) [RS\\_EM\\_00053\)](#page-21-4)*

Despite the correct behavior of a particular [Adaptive Application](#page-13-2) in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [RS\_SAF\_- 10008][\[12\]](#page-15-13). As [AUTOSAR Adaptive Platform](#page-14-1) also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key

However, [AUTOSAR Adaptive Platform](#page-14-1) cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly

In addition, it is important to consider that [Execution Management](#page-12-0) is only responsible for the correct configuration of the [Machine](#page-14-4). However, enforcing the associated restrictions is usually done by either the [Operating System](#page-13-1) or another [Applica-](#page-13-0)

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to [Modelled Processes](#page-11-1).

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the [Modelled Processes](#page-11-1) need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the pre-integration stage of the [Execution Manifest](#page-13-3)) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific

88 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-87-0"></span>**7.7 Resource Limitation**

depends on the used Operating System.

[tion](#page-13-0) like the Persistency service.

<span id="page-87-1"></span>**7.7.1 Resource Configuration**

out of scope for this specification.

• Application Developer

• CPU time

The resources considered in this specification are:

• RAM (e.g. for code, data, thread stacks, heap)

Running state and perform its basic functionality.

ceeded at any time, otherwise an error can be assumed.

task, e.g. cycle time, will usually also be configured here.

The following stakeholders are involved in resource management:

property to maintain.

However, the exact requirements may depend on the specific use case, e.g.

might vary within a range.

to be considered here.

context.

• Integrator

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the [Modelled Processes](#page-11-1) to be configured. The integrator should assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-12-6) configuration, see section [7.5.](#page-46-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running [Modelled Processes](#page-11-1), assuming they are actually used

**–** Assignment of resource criticality to [Modelled Processes](#page-11-1), depending on

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of [processes](#page-11-2) with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical [processes](#page-11-2) might not. For details see section

**–** If the summarized maximum RAM needs of all [processes](#page-11-2), which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical [processes](#page-11-2) cannot just be removed without compromising the [process](#page-11-2). However, it should be ensured that [processes](#page-11-2) with high criticality have ready access to their maximum resources at any time, while lower criticality [processes](#page-11-2) need to share the remaining resources. For details see [7.7.3.4.](#page-92-0)

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a [ResourceGroup](#page-140-0). It may have several properties configured

89 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

by the [Modelled Processes](#page-11-1), several steps have to be considered:

safety and functional requirements.

group of [processes](#page-11-2).

[7.7.3.1.](#page-90-1)

to enable restricting [Applications](#page-13-0) running in the group. Subsequently, each [Mod](#page-11-1)[elled Process](#page-11-1) is required to belong to a [ResourceGroup](#page-140-0), clarifying how the [Ap-](#page-13-0)

<span id="page-89-1"></span>**[SWS\_EM\_02102] Memory control** d[Execution Management](#page-12-0) shall use [Re](#page-140-0)[sourceGroup](#page-140-0).[memUsage](#page-140-2) to configure the maximum amount of RAM available for all [processes](#page-11-2) in the [ResourceGroup](#page-140-0) before loading any [process](#page-11-2) from the [Re-](#page-140-0)

If a [ResourceGroup](#page-140-0) does not have a configured RAM limit, then the [processes](#page-11-2) are

<span id="page-89-2"></span>**[SWS\_EM\_02103] CPU usage control** d[Execution Management](#page-12-0) shall use [Re](#page-140-0)[sourceGroup](#page-140-0).[cpuUsage](#page-140-3) to configure the maximum amount of CPU time available for all [processes](#page-11-2) in each [ResourceGroup](#page-140-0) before loading any [process](#page-11-2) from the

If [ResourceGroup](#page-140-0) does not have a configured CPU usage limit, then the processes

Because scheduling is done in very different ways depending on the [Operating](#page-13-1) [System](#page-13-1), the specific algorithm for scheduling as well as limiting the CPU usage is

The intention of [ResourceGroup](#page-140-0) is that limits are never reached and the [Resource-](#page-140-0)[Group](#page-140-0) limits shall be configured by the integrator, based on measurement, not worst-

As far as technically possible, the resources which are actually used by a [process](#page-11-2) should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.7.3.1.](#page-90-1) For RAM monitoring see [7.7.3.4.](#page-92-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

• Detection of misbehavior of the monitored [process](#page-11-2) to initiate appropriate [Re](#page-13-13)[covery Action](#page-13-13)s, like [process](#page-11-2) restart or state change, to maintain the pro-

• Protection of other parts of the system by isolating the erroneous [processes](#page-11-2)

90 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

[plication](#page-13-0) will be constrained at the system level.

[sourceGroup](#page-140-0).c*[\(RS\\_EM\\_00005\)](#page-20-14)*

only bound by their implicit memory limit.

[ResourceGroup](#page-140-0).c*[\(RS\\_EM\\_00005\)](#page-20-14)*

not described [SWS\_OSI\_02002].

<span id="page-89-0"></span>**7.7.2 Resource Monitoring**

are provided by [Platform Health Management](#page-13-5).

Resource monitoring can serve several purposes, e.g.

vided functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

case execution time.

For [processes](#page-11-2) which are attempting to exceed their configured maximum resource

• The resource limit violation or deadline miss is considered a failure and [Recov](#page-13-13)[ery Action](#page-13-13)s may need to be initiated. Therefore the specific violation gets reported to the [State Management](#page-12-6), which then starts [Recovery Action](#page-13-13)s which have been configured beforehand. This will be the standard option for

• For [Modelled Processes](#page-11-1) without hard deadlines, resource violations sometimes can be mitigated without dedicated error [Recovery Action](#page-13-13)s, e.g. by

• If the OS provides a way to limit resource consumption of a [process](#page-11-2) or a group of [processes](#page-11-2) by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed [processes](#page-11-2). When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a process by its threads. Generally speaking, [Operat](#page-13-1)[ing System](#page-13-1)s use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

<span id="page-90-3"></span>**[SWS\_EM\_02104] Core affinity** d[Execution Management](#page-12-0) shall configure the Core affinity of the [process](#page-11-2) initial thread (restricting it to a sub-set of cores in the system) based on the configuration [ProcessToMachineMapping](#page-138-6).[shallRunOn](#page-139-1) and

91 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[ProcessToMachineMapping](#page-138-6).[shallNotRunOn](#page-139-2).c*[\(RS\\_EM\\_00008\)](#page-20-15)*

needs (see [7.7.1\)](#page-87-1), one of the following alternatives is valid:

interrupting execution and resuming at a later point in time.

deterministic subsystems (see [7.6.1\)](#page-65-1).

[AUTOSAR Adaptive Platform](#page-14-1).

maximum resource needs are guaranteed.

<span id="page-90-1"></span>**7.7.3.1 CPU Usage**

<span id="page-90-2"></span>**7.7.3.2 Core Affinity**

<span id="page-90-0"></span>**7.7.3 Application-level Resource Configuration**

can be configured by [Execution Management](#page-12-0).

Requirement [\[SWS\\_EM\\_02104\]](#page-90-3) permits the initial thread (the "main" thread of the process) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the [Operating System](#page-13-1) the sub-set could be a single core. If the [Operating](#page-13-1) [System](#page-13-1) does not support binding to specific cores then the only supported sub-set is

Currently available POSIX compliant [Operating System](#page-13-1)s offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the [AUTOSAR](#page-14-1) [Adaptive Platform](#page-14-1) to enforce a particular scheduling strategy for an entire pro-

<span id="page-91-1"></span>**[SWS\_EM\_01014] Scheduling policy** d[Execution Management](#page-12-0) shall configure the process scheduling policy (when launching a [process](#page-11-2)) based on the relevant config-

For the detailed definitions of these policies, refer to [\[13\]](#page-15-14). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It should not be assumed that the scheduling behavior is compatible between different [AUTOSAR Adaptive Platform](#page-14-1) implementations, except that it is

<span id="page-91-2"></span>• **[SWS\_EM\_01041] Scheduling FIFO** d[Execution Management](#page-12-0) shall be able to configure FIFO scheduling using policy SCHED\_FIFO.c*[\(RS\\_EM\\_00002\)](#page-20-16)*

<span id="page-91-3"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin** d[Execution Management](#page-12-0) shall be able to configure round-robin scheduling using policy SCHED\_RR.c*[\(RS\\_EM\\_-](#page-20-16)*

<span id="page-91-4"></span>• **[SWS\_EM\_01043] Scheduling Other** d[Execution Management](#page-12-0) shall be able to configure non real-time scheduling using policy SCHED\_OTHER.c*[\(RS\\_EM\\_-](#page-20-16)*

Note that the Scheduling Policies specified here are the minimal set. Depending on the

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. While the aim is to limit CPU time for a process, schedul-

92 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

be configured individually, depending on the chosen OS.

uration [StartupConfig](#page-142-3).[schedulingPolicy](#page-142-10).c*[\(RS\\_EM\\_00002\)](#page-20-16)*

a non real-time scheduling policy in a given implementation.

OS there may be more Scheduling Policies configurable.

the entire set of cores.

<span id="page-91-0"></span>**7.7.3.3 Scheduling**

cess, but only for its first thread.

*[00002\)](#page-20-16)*

*[00002\)](#page-20-16)*

ing policies apply to threads.

Note that while [Execution Management](#page-12-0) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the [process](#page-11-2) itself

<span id="page-92-1"></span>**[SWS\_EM\_01015] Scheduling priority** d[Execution Management](#page-12-0) shall support the configuration of a scheduling priority when launching a [process](#page-11-2) based on the relevant

The available priority range and actual meaning of the scheduling priority depends on the selected scheduling policy, see [constr\_1692], [TPS\_MANI\_01061] and [TPS\_-

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as errors, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

To guarantee Full Determinism for the entire system, it is important to ensure Freedom From Interference, which the [ResourceGroup](#page-140-0) contribute to ensure through the optional partitioning of available CPU and memory for the processes mapped to the

<span id="page-92-2"></span>**[SWS\_EM\_02106] ResourceGroup assignment** d[Execution Management](#page-12-0) shall configure the [process](#page-11-2) according to its [ResourceGroup](#page-140-0) membership.c*[\(RS\\_EM\\_-](#page-20-14)*

[processes](#page-11-2) require memory for their execution (e.g. code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and provide them to other [processes](#page-11-2) when the memory is no

While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a

93 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of processes cannot adversely affect the behavior of other processes.

configuration [StartupConfig](#page-142-3).[schedulingPriority](#page-142-11).c*[\(RS\\_EM\\_00002\)](#page-20-16)*

to properly configure secondary threads.

**7.7.3.3.1 Resource Management**

deterministic and best-effort subsystems.

where monitoring is an optional property.

<span id="page-92-0"></span>**7.7.3.4 Memory Budget and Monitoring**

group [\[SWS\\_EM\\_02108\]](#page-93-0).

*[00005\)](#page-20-14)*

longer used.

MANI\_01188] in [\[3\]](#page-15-4).

<< Process >>

filesystem, …) Address Space

Process B, which provides basic functionality (e.g. sockets,

> Main Thread Stack Stack<sup>1</sup> … Stack<sup>n</sup>

> > Heap

Process A Maintenance Data

> BSS Data Text/Code

range of memory that was previously unused should now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the [process](#page-11-2) under scope, to make it available to

[Execution Management](#page-12-0) should ensure that the entire memory range that deterministic [processes](#page-11-2) may be using is available at the start and for the whole duration of the

In order to provide sufficient memory at the beginning of the execution of a [process](#page-11-2),

<span id="page-93-0"></span>**[SWS\_EM\_02108]**{DRAFT} **Maximum memory usage** d[Execution Management](#page-12-0) shall configure the Maximum memory usage of the [process](#page-11-2) according to the configuration item [Process](#page-138-0).[stateDependentStartupConfig](#page-138-1).[resourceConsumption](#page-142-12)[.](#page-140-4)

> Does not contain effects on other processes

other [processes](#page-11-2). This is detrimental to an overall system determinism.

Applications not configured to be deterministic may be mapped on-demand.

Memory Usage

allocations within the [process](#page-11-2) providing the file system.

<<use>>, e.g. open() or socket() via IPC

**Figure 7.25: Memory Usage.**

The [resourceConsumption](#page-142-12).[memoryUsage](#page-140-4) is the amount of memory which can be allocated by the [process](#page-11-2) itself. Please be aware, depending on the OS and its configuration this does not necessarily contain all the memory the process can allocate within the system. For example in an OS where common functionality like a file system is implemented on process level, the restricted [process](#page-11-2) might still lead to memory

On POSIX OS the memory limit is typically restricted by the resource RLIMIT\_AS.

94 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

some properties may need to be defined for each [process](#page-11-2).

respective [process](#page-11-2) execution.

[memoryUsage](#page-140-4).c*[\(RS\\_EM\\_00005\)](#page-20-14)*

Process A, which should be

Main Thread Stack Stack<sup>1</sup> … Stack<sup>n</sup>

Heap

BSS Data Text/Code

<< Process >>

Address Space

limited

<span id="page-94-1"></span>**[SWS\_EM\_02109]**{DRAFT} **process pre-mapping** d[Execution Management](#page-12-0) shall

Fully pre-mapping a [Modelled Process](#page-11-1) ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This helps providing Time Determinism during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be

The working folder of a process is not defined by configuration but rather is deliberately left as an implementation-specific element. The required PSE51 POSIX profile does not define that an (Adaptive) [Application](#page-13-0) may use the path or file argument for any function using a file pathname (e.g., open), instead only to specify the name of the

The PSE51 POSIX profile does not require the existence of a file system. Consequently, paths in [Adaptive Applications](#page-13-2) merely identify objects (e.g. in calls to open() or stat()). The usage of sub-parts of a given path (e.g. "/data" when

95 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

pre-map a [process](#page-11-2) if [Process](#page-138-0).[preMapping](#page-138-7) is set to true.c*[\(RS\\_EM\\_00005\)](#page-20-14)*

corrupted and part of the [Modelled Process](#page-11-1) may not be loadable anymore.

<span id="page-94-0"></span>**7.7.3.5 Working Folder**

object without any file system semantics implied.

"/data/config.dat" was given) is implementation-defined.

The method of coping with faults within a large-scale software system is termed fault

This section provides context to the application of fault tolerance concepts with respect to Execution Management and perspective on how this contributes in overall plat-

Platform-wide Service Oriented Architecture fault tolerance aspects are outside the

Execution Management has a crucial influence on overall system behavior of the

The effect of erroneous functionality, within Execution Management can have very different severity depending on operational mode and fault type. For example, a fault identified by Execution Management may have a local effect, influencing an inde-

It is therefore necessary not to specify only correct behavior but also to introduce alter-

Such mechanisms address a broad spectrum of concerns that emerge during Ma-

The AUTOSAR Adaptive Platform architecture is composed of two levels; Application and Platform Instance. The Application level constitutes cooperative Applications intended to satisfy overall system's needs and objectives and represents a service level in vehicle context. The Platform Instance level as a reusable asset providing basic capabilities and platform level services. Fault tolerance within

The main threats which leading to incorrect behavior of software - whether Application or Platform Instance - is the presence of systematic defects or faults i.e. those incorporated during design phase and remaining dormant untill deployment. Other sources of faults include physical faults, e.g. random hardware failures, that

96 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Execution Management is therefore required to handle both levels.

pendent process only, or may become a root cause for a Machine wide failure.

The model adopted for Execution Management is outlined in [\[14\]](#page-15-15).

scope of this document and are not further addressed.

<span id="page-95-0"></span>**7.8 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

AUTOSAR Adaptive Platform.

native behavior in case of deviations.

<span id="page-95-3"></span>**7.8.3 Threat Model**

chine and process Life Cycle Management.

<span id="page-95-1"></span>**7.8.1 Introduction**

tolerance.

<span id="page-95-2"></span>**7.8.2 Scope**

might influence resource allocation and correct execution, and interraction faults which

**Figure 7.26: General Fault Tolerance scheme.**

From the perspective of Execution Management, fault activation occures when resulting Function Group State or combination of such is requested. Due to the different nature of faults, these can lead to various types of deviations from expected functional behavior and finally result in erroneous system functionality either in terms

In general, the implementation of fault tolerance mechanism is based on two consistent steps - Error Detection and subsequent Error Recovery. The major focus of Error Detection during Design Phase activities and thus the focus of Fault Tolerance in this specification is on the analysis of potential Failure Modes and the consequent error detection mechanisms that should later be incorporated into the

In contrast, Error Recovery consists of actions that should be taken in order to restore the system's state where the system can once again perform correct service delivery. Binding of Error Detection and Recovery Actions should be a subject

**Remark:**The remainder of this section is the subject for elaboration for the next release of this specification. Provision for fault-tolerance mechanisms will consider possible faults, how they can lead to errors within Execution Management and the mecha-

From System design point of view it is useful to have an [Execution Management](#page-12-0)/OS internal Unrecoverable State, which can be entered by [Execution Management](#page-12-0) when it has no other course of action. The Unrecoverable State is only triggered by

<span id="page-96-1"></span>**[SWS\_EM\_02032]**{DRAFT} **On entry to the Unrecoverable State,** d[Execution](#page-12-0)

<span id="page-96-2"></span>**[SWS\_EM\_02033]**{DRAFT} **After execution of the pre-cleanup action,** dall [pro](#page-11-2)[cesses](#page-11-2) managed by [Execution Management](#page-12-0) shall be shutdown.c*[\(RS\\_EM\\_00150\)](#page-22-1)*

97 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

can be a source for incorrect state transition requests.

of correct computational results or timing response.

nisms that are introduced to ensure error detection.

<span id="page-96-0"></span>**7.8.4 Execution Management internal Error handling**

[Management](#page-12-0) shall invoke a pre-cleanup action.c*[\(RS\\_EM\\_00150\)](#page-22-1)*

of platform wide fault tolerance model.

[Execution Management](#page-12-0).

implementation.

<span id="page-97-0"></span>**[SWS\_EM\_02034]**{DRAFT} **After all [processes](#page-11-2) managed by [Execution Man-](#page-12-0)**

The mechanism for invoking pre- and post-cleanup function is Platform specific. There

It is not possible to give an exhaustive of list of when the unrecoverable state is entered.

• The underlying OS is not functioning as expected – for example failure of

• [Execution Management](#page-12-0) has lost the ability to read the processed manifest,

• [Execution Management](#page-12-0) cannot deliver responses (i.e. result of the requested [Function Group](#page-12-4) state transitions) to [State Management](#page-12-6). Essentially [Exe](#page-12-0)[cution Management](#page-12-0) will never respond back to SM for technical reasons.

• Trusted platform configuration cannot be read meaning [Execution Manage-](#page-12-0)

Note: Unrecoverable State should not be entered if [Execution Management](#page-12-0) can normally communicate with [State Management](#page-12-6) – in this case it is [State Manage-](#page-12-6)

98 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[ment](#page-12-0) does not know it should run in a strict mode or monitoring mode.

[ment](#page-12-6)'s responsibility to handle system errors (i.e. failed startup attempts).

**[agement](#page-12-0) terminated,** da post-cleanup action shall be called.c*[\(RS\\_EM\\_00150\)](#page-22-1)*

Potential examples when the unrecoverable state should be entered include:

SIGKILL (i.e. [Execution Management](#page-12-0) cannot kill processes).

is no requirement on which actions should be taken at each stage.

i.e. nothing can be started / stopped.

From a security perspective, it is essential that all software executed on the Adaptive Platform is trusted, i.e. the integrity and authenticity of the software is ensured. [Execution Management](#page-12-0) - as the entity responsible for [process](#page-11-2) creation - shall

A key requirement for a trusted Adaptive Platform is a Trust Anchor on the [Machine](#page-14-4) that is authentic by definition (hence that alternative name, "root of trust"). A Trust Anchor is often realized as a public key stored in a secure environment, e.g. in nonmodifiable persistent memory or in an HSM. The trust has to be passed to [Execution](#page-12-0) [Management](#page-12-0) by appropriate means, e.g. by a chain of trust. If the [Machine](#page-14-4) does not

exhibit a Trust Anchor, it cannot be ensured that the Adaptive Platform is trusted.

<span id="page-98-2"></span>**[SWS\_EM\_02299] Availability of a Trust Anchor** dIf there is no Trust Anchor available on the [Machine](#page-14-4), the following requirements may be ignored: [\[SWS\\_EM\\_02300\]](#page-98-3), [\[SWS\\_EM\\_02301\]](#page-98-4), [\[SWS\\_EM\\_02302\]](#page-98-5), [\[SWS\\_EM\\_02303\]](#page-98-6), [\[SWS\\_EM\\_02305\]](#page-100-1), [\[SWS\\_EM\\_02306\]](#page-101-0), [\[SWS\\_EM\\_02307\]](#page-101-1), [\[SWS\\_EM\\_02308\]](#page-101-2), [\[SWS\\_EM\\_02309\]](#page-101-3).c

There are many ways to verify the integrity and authenticity of the Adaptive Platform.

• Verification of individual [Executables](#page-14-3) and data files, e.g. using OS-

• Verification of individual memory pages upon being loaded, e.g. using OS-

<span id="page-98-3"></span>**[SWS\_EM\_02300] Integrity and Authenticity of Machine configuration** d[Execu](#page-12-0)[tion Management](#page-12-0) shall ensure that the integrity and authenticity of Machine information from the processed [Manifests](#page-14-2) are checked before use.c*[\(RS\\_EM\\_00014,](#page-21-0)*

<span id="page-98-4"></span>**[SWS\_EM\_02301] Integrity and Authenticity of each [Executable](#page-14-3)** d[Execution](#page-12-0) [Management](#page-12-0) shall ensure that for every [process](#page-11-2) that is about to be started, the integrity and authenticity of the [Executable](#page-14-3) itself are checked.c*[\(RS\\_EM\\_00014,](#page-21-0) [RS\\_-](#page-21-8)*

<span id="page-98-5"></span>**[SWS\_EM\_02302] Integrity and Authenticity of shared objects** d[Execution Man](#page-12-0)[agement](#page-12-0) shall ensure that for every [process](#page-11-2) that is about to be started, the integrity and authenticity of each related shared object are checked.c*[\(RS\\_EM\\_00014,](#page-21-0) [RS\\_-](#page-21-8)*

<span id="page-98-6"></span>**[SWS\_EM\_02303] Integrity and Authenticity of processed [Execution Manifest](#page-13-3) configurations** d[Execution Management](#page-12-0) shall ensure that for every [process](#page-11-2) that

99 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

A [Trusted Platform](#page-13-6) can be realized e.g. (but not limited to) by

• Verification of the complete Ramdisk by the Bootloader

functionalities or a trusted third-party process

functionalities or a trusted third-party process

<span id="page-98-0"></span>**7.9 Security**

take over this task.

*[\(RS\\_EM\\_00014\)](#page-21-0)*

*[RS\\_EM\\_00015\)](#page-21-8)*

*[EM\\_00015\)](#page-21-8)*

*[EM\\_00015\)](#page-21-8)*

<span id="page-98-1"></span>**7.9.1 Trusted Platform**

is about to be started, the integrity and authenticity of its corresponding processed

The information validated by [\[SWS\\_EM\\_02303\]](#page-98-6) includes all manifest information, e.g. Service Instance information, and not just the information directly used by [Execution](#page-12-0)

• [Executables](#page-14-3): Modifying the Executable itself allows an attacker to execute ar-

• Manifests: [Machine Manifests](#page-13-4), [Execution Manifests](#page-13-3) and [Service](#page-13-7) [Instance Manifests](#page-13-7) describe what and how something should be executed

• Shared Objects: Shared objects can either contain code that is executed within the context of the [process](#page-11-2) or data that (potentially) influences the execution of a [process](#page-11-2) accessing this data. A modified shared object could consequently be

In order to establish a [Trusted Platform](#page-13-6), it must be ensured that only trusted software is launched. Therefore, a system designer has to ensure that [Execution Man](#page-12-0)[agement](#page-12-0) is started authentically. For instance, this could be realized by a chain of trust

[Execution Management](#page-12-0) in turn shall ensure that all [Executable](#page-14-3) code on the Adaptive Platform is authenticated before being executed. The complete authenticated

100 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

From a security perspective, the rationale for choosing these items is as follows:

and are thus an obvious attack vector on the Adaptive Platform;

[Manifests](#page-14-2) are checked.c*[\(RS\\_EM\\_00014,](#page-21-0) [RS\\_EM\\_00015\)](#page-21-8)*

bitrary code on the machine;

used to compromise the system.

[Management](#page-12-0).

as described in [\[15\]](#page-16-1).

start-up sequence looks like this:

Trust Anchor authenticates and starts Bootloader

Bootloader authenticates and starts OS

OS authenticates and starts Execution Management

Execution Management authenticates the Processed Manifests, reads them and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

After successful authentication of Execution Manifest and Application Executables, processes of Application Executables are instantiated based on the startup order.

**Figure 7.27: Authenticated start-up sequence**

The integrity and authenticity of persistent data stored by applications is not considered here. The [Functional Cluster](#page-14-5) Persistency takes care of the integrity of this data.

If the integrity and authenticity has been verified successfully, the system shall continue with its regular start-up process. If the integrity and authenticity check has failed, however, [Execution Management](#page-12-0) shall offer a configuration option on how to proceed

<span id="page-100-1"></span>**[SWS\_EM\_02305] Failed authenticity checks** d[Execution Management](#page-12-0) shall select the trusted platform mode based on the value of [Machine](#page-136-2).[trustedPlat-](#page-136-4)

The configuration of the two modes is done via the [trustedPlatformExecutable-](#page-136-4)[LaunchBehavior](#page-136-4) attribute within the [Processed Manifest](#page-14-7). The configuration option shall only be processed after the integrity and authenticity of the relevant [Pro-](#page-14-7)

101 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[formExecutableLaunchBehavior](#page-136-4).c*[\(RS\\_EM\\_00014,](#page-21-0) [RS\\_EM\\_00015\)](#page-21-8)*

<span id="page-100-0"></span>**7.9.1.1 Handling of failed authenticity checks**

with the start-up process.

[cessed Manifest](#page-14-7) has been verified.

<span id="page-101-0"></span>**[SWS\_EM\_02306]**{DRAFT} **Launch Behavior Validation** d[Execution Manage](#page-12-0)[ment](#page-12-0) shall stop the start-up sequence of the Adaptive Platform if the integrity or authenticity check of the [Processed Manifest](#page-14-7) containing the [trustedPlatformEx](#page-136-4)[ecutableLaunchBehavior](#page-136-4) selection has failed.c*[\(RS\\_EM\\_00014,](#page-21-0) [RS\\_EM\\_00015\)](#page-21-8)*

The integrity and authenticity check applies to all trusted platform modes; to do otherwise would leave the system open to attacks that maliciously corrupt the Manifest information. Reaction to a failure is limited as, by definition, no Adaptive Applications other than [Execution Management](#page-12-0) are running and hence are restricted to imple-

In Monitoring Mode, the integrity and authenticity checks are performed, but the startup process is not affected. Hence, the Adaptive Platform starts up even if the file

Monitoring Mode is useful when the integrator wants the system to keep running, even if the platform is not considered trusted. In this case, the integrator might use additional measures outside the scope of Adaptive AUTOSAR, like e.g. restricted key access

Monitoring Mode is also useful during development phase, when frequent changes on the Adaptive Platform are performed and keeping the authentication tag (e.g. signa-

In Strict Mode, the Adaptive Platform ensures that no [processes](#page-11-2) are executed, where the integrity and authenticity of the corresponding [Executable](#page-14-3), manifests or linked

<span id="page-101-1"></span>**[SWS\_EM\_02307]**{DRAFT} **Strict Mode - Execution manifest** dIn Strict Mode, [Exe](#page-12-0)[cution Management](#page-12-0) shall not initiate the execution of an Executable if the integrity or authenticity check of the corresponding processed [Execution Manifest](#page-13-3) has

<span id="page-101-2"></span>**[SWS\_EM\_02308]**{DRAFT} **Strict Mode - Service Instance manifests** dIn Strict Mode, [Execution Management](#page-12-0) shall not initiate the execution of an Executable if the integrity or authenticity check of at least one of the corresponding processed [Ser-](#page-13-7)

<span id="page-101-3"></span>**[SWS\_EM\_02309]**{DRAFT} **Strict Mode - Executables** dIn Strict Mode, [Execution](#page-12-0) [Management](#page-12-0) shall start a [process](#page-11-2) only if the integrity and authenticity of the corre-

102 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[vice Instance Manifests](#page-13-7) has failed.c*[\(RS\\_EM\\_00014\)](#page-21-0)*

sponding [Executable](#page-14-3) was successfully verified.c*[\(RS\\_EM\\_00014\)](#page-21-0)*

mentation defined actions such as OS-level logging.

when using an HSM that supports this feature.

**7.9.1.1.1 Monitoring Mode**

system has been compromised.

tures) valid is a tedious task.

**7.9.1.1.2 Strict Mode**

library could not be verified.

failed.c*[\(RS\\_EM\\_00014\)](#page-21-0)*

Executable code can be provided by executables and by statically linked shared objects linked by the executable. [Execution Management](#page-12-0) cannot determine dynamically linked shared objects and thus these needs to be validated through an alternative,

Example: Consider an Adaptive Platform in Strict Mode. [Execution Management](#page-12-0) has started several [Executables](#page-14-3) after successfully verifying the integrity and authenticity of the [Executable](#page-14-3), its related shared objects and its processed [Execution](#page-13-3) [Manifest](#page-13-3). Now, [Execution Management](#page-12-0) wants to start another [Executable](#page-14-3), where the authenticity check has failed. [Execution Management](#page-12-0) does not launch this [Executable](#page-14-3), because it is not trusted. The other [Executables](#page-14-3) that passed the authenticity check may however continue to run. When [Execution Management](#page-12-0) attempts to start another [Executable](#page-14-3) it can be started as long as all authenticity checks

Following the "Principle of Least Privilege", Identity and Access Management (IAM) was introduced in the Adaptive Platform. IAM allows to assign a minimal set of permissions to access public Functional Cluster Interfaces to [Modelled Processes](#page-11-1). Hence, [Modelled Processes](#page-11-1) have to be identifiable during runtime in order to

[Execution Management](#page-12-0) starts [processes](#page-11-2) based on [Modelled Processes](#page-11-1). Hence [Execution Management](#page-12-0) is able to maintain the association between the two. [Execution Management](#page-12-0) supports IAM by revealing information about this association. This allows IAM to authenticate processes during runtime with the help of the

<span id="page-102-1"></span>**[SWS\_EM\_02400] Properties of IAM-configuration assigned to processes** d[Ex](#page-12-0)[ecution Management](#page-12-0) shall associate [Modelled Process](#page-11-1) identity with [process](#page-11-2)

The form of identity is implementation specifc but could, for example, be the process

Based on implementation requirements, [Execution Management](#page-12-0) may expose interfaces that allow IAM to retrieve information about the association between [process](#page-11-2) and [Modelled Process](#page-11-1) identity. The exact form of this interface is implementation

103 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

implementation specific, mechanism.

<span id="page-102-0"></span>**7.9.2 Identity and Access Management**

lookup and enforce permissions accordingly.

operating system and [Execution Management](#page-12-0).

identifier, a cryptographic token, user ID, etc.

during [process](#page-11-2) creation.c*[\(RS\\_EM\\_00111,](#page-22-5) [RS\\_EM\\_00015\)](#page-21-8)*

are passed.

defined.

<span id="page-103-7"></span><span id="page-103-4"></span>Management, it reports ExecutionState kRunning.

<span id="page-103-0"></span>**8 API specification**

<span id="page-103-1"></span>**8.1 Type Definitions**

*Kind:* enumeration *Symbol:* ExecutionState *Scope:* namespace ara::exec

*Underlying type:* std::uint8\_t

*Syntax:* enum class ExecutionState : std::uint8\_t {...};

*Header file:* #include "ara/exec/execution\_client.h"

until [kRunning](#page-103-4) will be reported by it.

<span id="page-103-3"></span>**8.1.2 ActivationReturnType**

*Kind:* enumeration *Symbol:* ActivationReturnType *Scope:* namespace ara::exec

*Underlying type:* std::uint32\_t

<span id="page-103-5"></span>**[SWS\_EM\_02201]** d

*Values:*

*Values:* kRunning= 0 After a Process has been started by Execution

Please note that ExecutionState includes only states reportable by the [process](#page-11-2) to [Execution Management](#page-12-0) and therefore does not include enumerations e.g. the "Initializing" state mentioned in figure [7.3](#page-32-4) and [7.11,](#page-55-2) which are an implied states for [Exe](#page-12-0)[cution Management](#page-12-0). The Initializing state starts when [process](#page-11-2) is first scheduled (so no code executed yet) and ends when [kRunning](#page-103-4) is reported ([\[SWS\\_EM\\_01004\]](#page-35-5)). The Terminating state starts when termination is requested by [Execution Manage](#page-12-0)[ment](#page-12-0) and ends when the [process](#page-11-2) terminates ([\[SWS\\_EM\\_01404\]](#page-35-2)). For the reasons mentioned, [Execution Management](#page-12-0) assumes that [process](#page-11-2) is in initializing state

*Description:* Defines the internal states of a Process (see 7.3.1). Scoped Enumeration of uint8\_t .

*Syntax:* enum class ActivationReturnType : std::uint32\_t {...};

<span id="page-103-10"></span><span id="page-103-8"></span>kRegisterServices= 0 application shall register communication

kServiceDiscovery= 1 application shall do communication service

<span id="page-103-9"></span>5

104 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

services(this must be the only occasion for

discovery (this must be the only occasion for

performing service registering)

performing service discovery)

<span id="page-103-2"></span>**8.1.1 ExecutionState**

<span id="page-103-6"></span>**[SWS\_EM\_02000]** d

c*[\(RS\\_EM\\_00103\)](#page-22-2)*

4

*Description:* Defines the return codes for WaitForActivation operations. Scoped Enumeration of uint32\_t .

*Syntax:* using ara::exec::DeterministicClient::TimeStamp = std::chrono::time\_

105 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00143,](#page-20-11) [RS\\_AP\\_00129\)](#page-19-8)*

<span id="page-104-7"></span>point<ara::core::SteadyClock>;

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00127\)](#page-19-10)*

*Syntax:* using ara::exec::ExecutionError = std::uint32\_t;

*Header file:* #include "ara/exec/execution\_error\_event.h"

*Description:* Represents the execution error.

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-104-0"></span>**8.1.3 DeterministicClient::TimeStamp**

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Derived from:* std::chrono::time\_point<ara::core::SteadyClock>

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Time stamp of deterministic cycles .

<span id="page-104-2"></span>**[SWS\_EM\_02203]** d

<span id="page-104-1"></span>**8.1.4 ExecutionError**

<span id="page-104-3"></span>**[SWS\_EM\_02541]**{DRAFT} d

<span id="page-104-8"></span>*Kind:* type alias *Symbol:* ExecutionError *Scope:* namespace ara::exec

*Derived from:* std::uint32\_t

c*[\(RS\\_EM\\_00101,](#page-22-3) [RS\\_AP\\_00122\)](#page-19-9)*

*Kind:* type alias *Symbol:* TimeStamp

<span id="page-104-6"></span><span id="page-104-5"></span><span id="page-104-4"></span>kInit= 2 application shall initialize its internal data structures (once) kRun= 3 application shall perform its normal operation kTerminate= 4 deterministic execution shall terminate

<span id="page-105-0"></span>**8.1.5 ExecutionErrorEvent**

<span id="page-105-3"></span>**[SWS\_EM\_02544]** d

*Kind:* struct

<span id="page-105-4"></span>**[SWS\_EM\_02545]**{DRAFT} d

*Type:* [ExecutionError](#page-104-8)

c*[\(RS\\_EM\\_00101,](#page-22-3) [RS\\_AP\\_00124\)](#page-19-6)*

<span id="page-105-5"></span>**[SWS\_EM\_02546]**{DRAFT} d

*Type:* [FunctionGroup](#page-114-5)

c*[\(RS\\_EM\\_00101,](#page-22-3) [RS\\_AP\\_00124\)](#page-19-6)*

*Kind:* variable *Symbol:* functionGroup

<span id="page-105-7"></span>*Kind:* variable *Symbol:* executionError

<span id="page-105-6"></span>*Symbol:* ExecutionErrorEvent *Scope:* namespace ara::exec

*Syntax:* struct ara::exec::ExecutionErrorEvent final {...};

*Description:* Represents an execution error event which happens in a Function Group.

c*[\(RS\\_EM\\_00101,](#page-22-3) [RS\\_AP\\_00116,](#page-19-4) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00124,](#page-19-6) [RS\\_AP\\_00140\)](#page-20-8)*

*Syntax:* ExecutionError ara::exec::ExecutionErrorEvent::executionError;

*Syntax:* FunctionGroup ara::exec::ExecutionErrorEvent::functionGroup;

106 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Description:* The execution error of the Process which unexpectedly terminated .

*Header file:* #include "ara/exec/execution\_error\_event.h"

<span id="page-105-1"></span>**8.1.5.1 ExecutionErrorEvent::executionError**

*Scope:* [struct ara::exec::ExecutionErrorEvent](#page-105-6)

*Header file:* #include "ara/exec/execution\_error\_event.h"

<span id="page-105-2"></span>**8.1.5.2 ExecutionErrorEvent::functionGroup**

*Scope:* [struct ara::exec::ExecutionErrorEvent](#page-105-6)

*Header file:* #include "ara/exec/execution\_error\_event.h" *Description:* The function group in which the error occurred .

As specified in [\[4\]](#page-15-5) AUTOSAR Adaptive Platform requires initialization and deinitialization, please see [SWS\_CORE\_10001] and [SWS\_CORE\_10002] for more details. Usage of [Execution Management](#page-12-0) API before a call to ara::core::Initialize, or after ara::core::Deinitialize is considered to be a systematic error and should

The Execution State API provides the functionality for a [process](#page-11-2) to report its state to

<span id="page-106-0"></span>**8.2 Class Definitions**

<span id="page-106-1"></span>**8.2.1 ExecutionClient class**

the [Execution Management](#page-12-0).

<span id="page-106-5"></span>*Symbol:* ExecutionClient *Scope:* namespace ara::exec

<span id="page-106-3"></span>**[SWS\_EM\_02001]** d

c*[\(RS\\_EM\\_00103\)](#page-22-2)*

<span id="page-106-4"></span>**[SWS\_EM\_02030]** d

c*[\(RS\\_EM\\_00103\)](#page-22-2)*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ExecutionClient()

*Kind:* class

result in a violation (see [SWS\_CORE\_90020]).

*Header file:* #include "ara/exec/execution\_client.h"

<span id="page-106-2"></span>**8.2.1.1 ExecutionClient::ExecutionClient**

*Scope:* [class ara::exec::ExecutionClient](#page-106-5)

*Header file:* #include "ara/exec/execution\_client.h" *Description:* Constructor that creates the Execution Client .

*Syntax:* class ara::exec::ExecutionClient final {...};

*Syntax:* ara::exec::ExecutionClient::ExecutionClient () noexcept;

instance of this class to report its state

*Notes:* Constructor for ExecutionClient which opens the Execution Management communication

107 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

channel (e.g. POSIX FIFO) for reporting the Execution State. Each Process shall create an

*Description:* Class to implement operations on Execution Client .

<span id="page-107-5"></span>an ErrorCode containing either one of the specified

Communication error between Application and Execution Management, e.g. unable to report state

errors or a void-value.

for Non-reporting Process.

already in Running state)

<span id="page-107-0"></span>**8.2.1.2 ExecutionClient::~ExecutionClient**

*Scope:* [class ara::exec::ExecutionClient](#page-106-5)

*Header file:* #include "ara/exec/execution\_client.h" *Description:* Destructor of the Execution Client instance .

<span id="page-107-1"></span>**8.2.1.3 ExecutionClient::ReportExecutionState**

*Symbol:* ReportExecutionState(ExecutionState state)

*Scope:* [class ara::exec::ExecutionClient](#page-106-5)

Error

*Header file:* #include "ara/exec/execution\_client.h"

[DeterministicClient](#page-132-1) worker definition.

*Syntax:* ara::exec::ExecutionClient::~ExecutionClient () noexcept;

*Syntax:* ara::core::Result<void> ara::exec::ExecutionClient::ReportExecution State [\(ExecutionState](#page-103-7) state) const noexcept;

*Return value:* ara::core::Result< void > An instance of ara::core::Result. The instance holds

The WorkerRunnable class provides a base-class defining the expected interface for

108 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::exec::ExecErrc::kGeneralError if some unspecified error occurred

ara::exec::ExecErrc::kInvalidTransition Invalid transition request (e.g. to Running when

*Parameters (in):* state Value of the Execution State

ara::exec::ExecErrc::kCommunication

*Description:* Interface for a Process to report its internal state to Execution Management.

<span id="page-107-3"></span>**[SWS\_EM\_02002]** d

c*[\(RS\\_EM\\_00103\)](#page-22-2)*

<span id="page-107-4"></span>**[SWS\_EM\_02003]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-107-2"></span>**8.2.2 WorkerRunnable class**

*Errors:*

c*[\(RS\\_EM\\_00103\)](#page-22-2)*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~ExecutionClient()

<span id="page-108-5"></span>Client::RunWorkerPool

<span id="page-108-2"></span>**[SWS\_EM\_02510]** d

*Kind:* class

*Symbol:* WorkerRunnable *Scope:* namespace ara::exec

<span id="page-108-0"></span>**8.2.2.1 WorkerRunnable::Run**

<span id="page-108-4"></span>**[SWS\_EM\_02520]** d

*Kind:* function

*Return value:* None

<span id="page-108-1"></span>**8.2.3 WorkerThread class**

<span id="page-108-3"></span>**[SWS\_EM\_02530]** d

*Kind:* class

<span id="page-108-7"></span>*Symbol:* WorkerThread *Scope:* namespace ara::exec

*Syntax:* template <typename ValueType>

*Header file:* #include "ara/exec/worker\_runnable.h"

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00116,](#page-19-4) [RS\\_AP\\_00122\)](#page-19-9)*

*Scope:* [class ara::exec::WorkerRunnable](#page-108-6)

*Header file:* #include "ara/exec/worker\_runnable.h" *Description:* Deterministic client worker runnable.

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121\)](#page-19-12)*

Therefore, the class is not declared as a final.

*Syntax:* class ara::exec::WorkerThread {...};

*Description:* Class to implement worker thread for Deterministic Client .

*Header file:* #include "ara/exec/worker\_thread.h"

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00116,](#page-19-4) [RS\\_AP\\_00122\)](#page-19-9)*

*Symbol:* Run(ValueType &element, ara::exec::WorkerThread &t)

<span id="page-108-6"></span>class ara::exec::WorkerRunnable {...};

*Description:* Base-class for implementation of worker runnable for Deterministic Client.

*Template param:* typename ValueType Value type of Container passed to Deterministic

*Syntax:* virtual void ara::exec::WorkerRunnable< ValueType >::Run (ValueType &element, [ara::exec::WorkerThread](#page-108-7) &t)=0;

The WorkerThread class provides class defining the expected interface for [Deter](#page-132-1)[ministicClient](#page-132-1) worker threads, in particular, access to deterministic random numbers. Users can extend this class in order to provide common methods for all threads.

109 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

t Reference to worker thread (for random numbers)

*Parameters (in):* element Reference to container element

<span id="page-109-0"></span>**8.2.3.1 WorkerThread::WorkerThread**

*Scope:* [class ara::exec::WorkerThread](#page-108-7)

<span id="page-109-1"></span>**8.2.3.2 WorkerThread::~WorkerThread**

*Scope:* [class ara::exec::WorkerThread](#page-108-7)

<span id="page-109-2"></span>**8.2.3.3 WorkerThread::GetRandom**

*Scope:* [class ara::exec::WorkerThread](#page-108-7)

*Header file:* #include "ara/exec/worker\_thread.h"

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00132\)](#page-20-0)*

*Header file:* #include "ara/exec/worker\_thread.h"

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00134\)](#page-20-2)*

*Header file:* #include "ara/exec/worker\_thread.h"

*Syntax:* ara::exec::WorkerThread::WorkerThread ();

*Syntax:* virtual ara::exec::WorkerThread::~WorkerThread () noexcept;

*Syntax:* std::uint64\_t ara::exec::WorkerThread::GetRandom () noexcept;

*Description:* Returns a deterministic pseudo-random number which is unique for each container element.

110 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Return value:* std::uint64\_t Deterministic random number

<span id="page-109-4"></span>**[SWS\_EM\_02531]**{DRAFT} d

*Description:* Constructor .

<span id="page-109-5"></span>**[SWS\_EM\_02532]**{DRAFT} d

*Symbol:* ~WorkerThread()

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor .

<span id="page-109-3"></span>**[SWS\_EM\_02540]**{DRAFT} d

*Kind:* function *Symbol:* GetRandom()

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00122\)](#page-19-9)*

*Kind:* function *Symbol:* WorkerThread()

The DeterministicClient class provides the functionality for an [Application](#page-13-0) to run a cyclic deterministic execution, see [7.6.3.](#page-70-0) Each [Modelled Process](#page-11-1) which

needs support for cyclic deterministic execution has to instantiate this class.

*Syntax:* class ara::exec::DeterministicClient final {...};

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00116,](#page-19-4) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00140\)](#page-20-8)*

*Syntax:* ara::exec::DeterministicClient::DeterministicClient () noexcept;

deterministic random numbers and time stamps .

*Description:* Constructor for DeterministicClient which opens the Execution Management communication

*Syntax:* ara::exec::DeterministicClient::~DeterministicClient () noexcept;

111 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

channel (e.g. POSIX FIFO) to access a wait point for cyclic execution, a worker pool,

*Description:* Class to implement operations on Deterministic Client .

<span id="page-110-1"></span>**8.2.4 DeterministicClient class**

<span id="page-110-0"></span>*Symbol:* DeterministicClient *Scope:* namespace ara::exec

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-110-2"></span>**8.2.4.1 DeterministicClient::DeterministicClient**

<span id="page-110-4"></span>**[SWS\_EM\_02210]** d

<span id="page-110-5"></span>**[SWS\_EM\_02211]** d

<span id="page-110-6"></span>**[SWS\_EM\_02215]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~DeterministicClient()

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Destructor of the Deterministic Client instance .

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00134\)](#page-20-2)*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* DeterministicClient()

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Header file:* #include "ara/exec/deterministic\_client.h"

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00132\)](#page-20-0)*

<span id="page-110-3"></span>**8.2.4.2 DeterministicClient::~DeterministicClient**

*Kind:* class

<span id="page-111-4"></span>Process control value (or error) In the absence of an error, the return value contains the activation state defined by ara::exec::ActivationReturnType.

<span id="page-111-0"></span>**8.2.4.3 DeterministicClient::WaitForActivation**

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Return value:* ara::core::Result< ActivationReturn Type >

*Header file:* #include "ara/exec/deterministic\_client.h"

Runtime .

<span id="page-111-1"></span>**8.2.4.4 DeterministicClient::RunWorkerPool**

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

noexcept;

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/exec/deterministic\_client.h"

*Syntax:* ara::core::Result[<ActivationReturnType>](#page-103-10) ara::exec::Deterministic Client::WaitForActivation () noexcept;

*Errors:* ara::exec::ExecErrc::kCycleOverrun The deterministic activation cycle time exceeded.

*Description:* Blocks and returns with a process control value when the next activation is triggered by the

c*[\(RS\\_EM\\_00052,](#page-21-5) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00132,](#page-20-0) [RS\\_AP\\_00127,](#page-19-10) [RS\\_AP\\_00139\)](#page-20-7)*

*Symbol:* RunWorkerPool(WorkerRunnable< ValueType > &runnableObj, Container &container)

*Errors:* ara::exec::kFailed Not in ActivationReturnType::kRun/ActivationReturn

5

112 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Syntax:* template <typename ValueType, typename Container>

*Template param:* ValueType Element type of container

ara::exec::ExecErrc::kFailed Requested operation could not be performed.

ara::core::Result<void> ara::exec::DeterministicClient::RunWorkerPool [\(WorkerRunnable<](#page-108-6) ValueType > &runnableObj, Container &container)

Container Container for which method WorkerRunnable::Run

<span id="page-111-6"></span>runnableObj Object derived from WorkerRunnable that provides

<span id="page-111-7"></span>container C++ container which supports a standard iterator

operator++

<span id="page-111-5"></span>is invoked for each element

every container element

Type::kInit cycle state

a method called Run(...), which will be called on

interface with - begin() - end() - operator\*()

<span id="page-111-2"></span>**[SWS\_EM\_02217]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-111-3"></span>**[SWS\_EM\_02221]** d

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* WaitForActivation()

4

c*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00132,](#page-20-0) [RS\\_AP\\_00127,](#page-19-10)*

*Syntax:* std::uint64\_t ara::exec::DeterministicClient::GetRandom () noexcept; *Return value:* std::uint64\_t uint64\_t 64 bit uniform distributed pseudo random

*Syntax:* void ara::exec::DeterministicClient::SetRandomSeed (std::uint64\_t

*Description:* Seed random number generator used for redundantly executed deterministic clients.

c*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00132\)](#page-20-0)*

*Parameters (in):* seed Random number seed to DeterministicClient::Set

113 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Uses a pool of Deterministic workers to call a method WorkerRunnable::Run for every element of the container. The sequential iteration is guaranteed by using the container's increment operator. The API provides the guarantee that no other iteration scheme is used.

This function shall not participate in overload resolution unless ValueType is compatible with

<span id="page-112-4"></span>number

This returns the next in a sequence of 'Deterministic' random numbers. Deterministic' means, that the returned random numbers are identical within redundant DeterministicClient::WaitFor

<span id="page-112-5"></span>RandomSeed.

Activation() cycles, which are used within redundantly executed Processes.

*Description:* Run a deterministic worker pool.

<span id="page-112-0"></span>**8.2.4.5 DeterministicClient::GetRandom**

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Header file:* #include "ara/exec/deterministic\_client.h"

c*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00132\)](#page-20-0)*

<span id="page-112-1"></span>**8.2.4.6 DeterministicClient::SetRandomSeed**

*Symbol:* SetRandomSeed(std::uint64\_t seed) *Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Header file:* #include "ara/exec/deterministic\_client.h"

seed) noexcept;

*Description:* Return deterministic sequence of random numbers.

*[RS\\_AP\\_00139\)](#page-20-7)*

<span id="page-112-2"></span>**[SWS\_EM\_02225]** d

*Kind:* function *Symbol:* GetRandom()

*Exception Safety:* noexcept

<span id="page-112-3"></span>**[SWS\_EM\_02226]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

Container::value\_type.

<span id="page-113-0"></span>**8.2.4.7 DeterministicClient::GetActivationTime**

<span id="page-113-3"></span>**[SWS\_EM\_02231]** d

<span id="page-113-4"></span>**[SWS\_EM\_02236]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-113-2"></span>**8.2.5 FunctionGroup class**

*Symbol:* GetNextActivationTime()

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Timestamp of next activation point.

stays bounded to it for entire lifetime of a object.

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* GetActivationTime()

*Scope:* [class ara::exec::DeterministicClient](#page-110-0)

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-113-1"></span>**8.2.4.8 DeterministicClient::GetNextActivationTime**

*Description:* TimeStamp of activation point.

*Syntax:* ara::core::Result[<TimeStamp>](#page-104-7) ara::exec::DeterministicClient::Get

This method provides the timestamp that represents the point in time when the activation was triggered by DeterministicClient::WaitForActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be

This method provides the timestamp that represents the point in time when the next activation will be triggered by DeterministicClient::WaitForActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be

*Return value:* ara::core::Result< TimeStamp > TimeStamp of current activation cycle

provided within redundantly executed Processes

c*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00127,](#page-19-10) [RS\\_AP\\_00132,](#page-20-0) [RS\\_AP\\_00139\)](#page-20-7)*

*Syntax:* ara::core::Result[<TimeStamp>](#page-104-7) ara::exec::DeterministicClient::GetNext

<span id="page-113-6"></span>ActivationTime () noexcept;

*Errors:* ara::exec::ExecErrc::kNoTimeStamp Time stamp not available

*Return value:* ara::core::Result< TimeStamp > TimeStamp of next activation cycle

provided within redundantly executed Process

c*[\(RS\\_EM\\_00053,](#page-21-4) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00132,](#page-20-0) [RS\\_AP\\_00127,](#page-19-10) [RS\\_AP\\_00139\)](#page-20-7)*

An instance of this class will represent [Function Group](#page-12-4) defined inside meta-model (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, its internal value

114 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-113-5"></span>ActivationTime () noexcept;

*Errors:* ara::exec::ExecErrc::kNoTimeStamp Time stamp not available

<span id="page-114-2"></span>**[SWS\_EM\_02263]** d

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Kind:* class

*Symbol:* FunctionGroup *Scope:* namespace ara::exec

<span id="page-114-0"></span>**8.2.5.1 FunctionGroup::Create**

<span id="page-114-4"></span>**[SWS\_EM\_02323]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Syntax:* class ara::exec::FunctionGroup final {...};

*Description:* Class representing Function Group defined in meta-model (ARXML).

*Syntax:* static ara::core::Result[<FunctionGroup>](#page-114-5) ara::exec::Function

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Return value:* ara::core::Result< FunctionGroup > an instance of FunctionGroup, or ExecErrc error.

ara::exec::ExecErrc::kGeneralError if any other error occurs.

5

115 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Group::Create (ara::core::StringView metaModelIdentifier) noexcept;

ara::exec::ExecErrc::kMetaModelError if metaModelIdentifier passed is incorrect (e.g.

This method shall validate/verify meta-model path passed and perform FunctionGroup object

where path separator is '/'.

FunctionGroupState identifier has been passed).

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of

*Header file:* #include "ara/exec/function\_group.h"

<span id="page-114-5"></span>an object.

*Symbol:* Create(ara::core::StringView metaModelIdentifier)

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Header file:* #include "ara/exec/function\_group.h" *Description:* Named constructor for FunctionGroup.

creation.

<span id="page-114-1"></span>**8.2.5.2 FunctionGroup::FunctionGroup**

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Header file:* #include "ara/exec/function\_group.h"

*Syntax:* ara::exec::FunctionGroup::FunctionGroup ()=delete;

<span id="page-114-3"></span>**[SWS\_EM\_02321]**{DRAFT} d

*Kind:* function *Symbol:* FunctionGroup()

4

*Notes:* Default constructor is deleted in favour of named constructor (Create).

<span id="page-115-0"></span>**8.2.5.3 FunctionGroup::FunctionGroup (Copy Constructor)**

<span id="page-115-1"></span>**8.2.5.4 FunctionGroup::FunctionGroup (Move Constructor)**

*Syntax:* ara::exec::FunctionGroup::FunctionGroup (const FunctionGroup

*Notes:* To prevent problems with resource allocations during copy operation, this class is non-copyable.

*Syntax:* ara::exec::FunctionGroup::FunctionGroup (FunctionGroup &&other)

*Parameters (in):* other FunctionGroup instance to move to a newly

116 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

constructed object.

*Symbol:* FunctionGroup(const FunctionGroup &other)

&other)=delete;

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Header file:* #include "ara/exec/function\_group.h"

*Symbol:* FunctionGroup(FunctionGroup &&other)

noexcept;

*Header file:* #include "ara/exec/function\_group.h"

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Description:* Default constructor.

<span id="page-115-2"></span>**[SWS\_EM\_02322]**{DRAFT} d

*Description:* Copy constructor.

<span id="page-115-3"></span>**[SWS\_EM\_02328]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Description:* Move constructor.

*Kind:* function

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-116-0"></span>**8.2.5.5 FunctionGroup::operator= (Copy assignment operator)**

[Group](#page-114-5) &other)=delete;

<span id="page-116-1"></span>**8.2.5.6 FunctionGroup::operator= (Move assignment operator)**

*Syntax:* ara::exec::FunctionGroup::~FunctionGroup () noexcept;

117 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Syntax:* [FunctionGroup&](#page-114-5) ara::exec::FunctionGroup::operator= (const [Function](#page-114-5)

*Notes:* To prevent problems with resource allocations during copy operation, this class is non-copyable.

*Syntax:* [FunctionGroup&](#page-114-5) ara::exec::FunctionGroup::operator= [\(FunctionGroup](#page-114-5)

*Parameters (in):* other FunctionGroup instance to move to this object.

<span id="page-116-4"></span>**[SWS\_EM\_02327]**{DRAFT} d

<span id="page-116-5"></span>**[SWS\_EM\_02329]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-116-3"></span>**[SWS\_EM\_02266]**{DRAFT} d

*Symbol:* ~FunctionGroup()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Symbol:* operator=(const FunctionGroup &other)

*Header file:* #include "ara/exec/function\_group.h"

*Symbol:* operator=(FunctionGroup &&other) *Scope:* [class ara::exec::FunctionGroup](#page-114-5)

&&other) noexcept;

*Return value:* FunctionGroup & –

*Header file:* #include "ara/exec/function\_group.h"

<span id="page-116-2"></span>**8.2.5.7 FunctionGroup::~FunctionGroup**

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Header file:* #include "ara/exec/function\_group.h" *Description:* Destructor of the FunctionGroup instance.

*Description:* Move assignment operator.

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Description:* Copy assignment operator.

*Kind:* function

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

exactly the same meta-model element, false

exactly the same meta-model element, true

otherwise.

otherwise.

<span id="page-117-0"></span>**8.2.5.8 FunctionGroup::operator==**

*Symbol:* operator==(const FunctionGroup &other)

const noexcept;

*Description:* eq operator to compare with other FunctionGroup instance.

*Syntax:* bool ara::exec::FunctionGroup::operator== (const [FunctionGroup](#page-114-5) &other)

*Parameters (in):* other FunctionGroup instance to compare this one with. *Return value:* bool true in case both FunctionGroups are representing

*Syntax:* bool ara::exec::FunctionGroup::operator!= (const [FunctionGroup](#page-114-5) &other)

*Parameters (in):* other FunctionGroup instance to compare this one with. *Return value:* bool false in case both FunctionGroups are representing

An instance of this class will represent [Function Group State](#page-12-5) defined inside metamodel (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, its inter-

118 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

*Header file:* #include "ara/exec/function\_group.h"

*Symbol:* operator!=(const FunctionGroup &other)

*Header file:* #include "ara/exec/function\_group.h"

const noexcept;

*Description:* uneq operator to compare with other FunctionGroup instance.

nal value stays bounded to it for entire lifetime of a object.

*Scope:* [class ara::exec::FunctionGroup](#page-114-5)

<span id="page-117-1"></span>**8.2.5.9 FunctionGroup::operator!=**

<span id="page-117-4"></span>**[SWS\_EM\_02268]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-117-2"></span>**8.2.6 FunctionGroupState class**

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-117-3"></span>**[SWS\_EM\_02267]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-118-1"></span>**[SWS\_EM\_02269]** d

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Parameters (in):*

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Kind:* class

*Symbol:* FunctionGroupState *Scope:* namespace ara::exec

*Syntax:* class ara::exec::FunctionGroupState final {...};

*Description:* Class representing Function Group State defined in meta-model (ARXML).

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of

*Symbol:* Create(const FunctionGroup &functionGroup, ara::core::StringView metaModelIdentifier)

View metaModelIdentifier) noexcept;

*Syntax:* static ara::core::Result[<FunctionGroupState>](#page-118-3) ara::exec::FunctionGroup

ara::exec::ExecErrc::kGeneralError if any other error occurs.

119 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

State::Create (const [FunctionGroup](#page-114-5) &functionGroup, ara::core::String

metaModelIdentifier stringified meta model identifier (short name path)

connected with.

Domain error.

where path separator is '/'.

an instance of FunctionGroupState, or ExecError

FunctionGroup identifier has been passed).

functionGroup the FunctionGroup instance the state shall be

ara::exec::ExecErrc::kMetaModelError if metaModelIdentifier passed is incorrect (e.g.

This method shall validate/verify meta-model path passed and perform FunctionGroupState

*Header file:* #include "ara/exec/function\_group\_state.h"

<span id="page-118-3"></span>an object.

<span id="page-118-0"></span>**8.2.6.1 FunctionGroupState::Create**

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Return value:* ara::core::Result< FunctionGroupState >

*Header file:* #include "ara/exec/function\_group\_state.h" *Description:* Named constructor for FunctionGroupState.

object creation.

<span id="page-118-2"></span>**[SWS\_EM\_02326]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-119-0"></span>**8.2.6.2 FunctionGroupState::FunctionGroupState**

*Syntax:* ara::exec::FunctionGroupState::FunctionGroupState ()=delete;

<span id="page-119-1"></span>**8.2.6.3 FunctionGroupState::FunctionGroupState (Copy Constructor)**

*Syntax:* ara::exec::FunctionGroupState::FunctionGroupState (const FunctionGroup

*Notes:* To prevent problems with resource allocations during copy operation, this class is non-copyable.

*Syntax:* ara::exec::FunctionGroupState::FunctionGroupState (FunctionGroupState

120 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

newly constructed object.

*Parameters (in):* other FunctionGroupState instance to be moved to a

<span id="page-119-2"></span>**8.2.6.4 FunctionGroupState::FunctionGroupState (Move Constructor)**

*Notes:* Default constructor is deleted in favour of named constructor (Create).

*Symbol:* FunctionGroupState(const FunctionGroupState &other)

State &other)=delete;

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Header file:* #include "ara/exec/function\_group\_state.h"

*Symbol:* FunctionGroupState(FunctionGroupState &&other)

&&other) noexcept;

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Header file:* #include "ara/exec/function\_group\_state.h"

<span id="page-119-3"></span>**[SWS\_EM\_02324]**{DRAFT} d

*Symbol:* FunctionGroupState()

*Description:* Default constructor.

<span id="page-119-4"></span>**[SWS\_EM\_02325]**{DRAFT} d

*Description:* Copy constructor.

<span id="page-119-5"></span>**[SWS\_EM\_02331]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Description:* Move constructor.

*Kind:* function

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Header file:* #include "ara/exec/function\_group\_state.h"

*Kind:* function

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-120-0"></span>**8.2.6.5 FunctionGroupState::operator= (Copy assignment operator)**

[FunctionGroupState](#page-118-3) &other)=delete;

<span id="page-120-1"></span>**8.2.6.6 FunctionGroupState::operator= (Move assignment operator)**

[GroupState](#page-118-3) &&other) noexcept;

*Syntax:* [FunctionGroupState&](#page-118-3) ara::exec::FunctionGroupState::operator= (const

*Notes:* To prevent problems with resource allocations during copy operation, this class is non-copyable.

*Syntax:* [FunctionGroupState&](#page-118-3) ara::exec::FunctionGroupState::operator= [\(Function](#page-118-3)

*Parameters (in):* other FunctionGroupState instance to move to this object.

*Syntax:* ara::exec::FunctionGroupState::~FunctionGroupState () noexcept;

121 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-120-4"></span>**[SWS\_EM\_02330]**{DRAFT} d

<span id="page-120-5"></span>**[SWS\_EM\_02332]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-120-3"></span>**[SWS\_EM\_02272]**{DRAFT} d

*Symbol:* ~FunctionGroupState()

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Header file:* #include "ara/exec/function\_group\_state.h" *Description:* Destructor of the FunctionGroupState instance.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Symbol:* operator=(const FunctionGroupState &other)

*Header file:* #include "ara/exec/function\_group\_state.h"

*Symbol:* operator=(FunctionGroupState &&other) *Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Return value:* FunctionGroupState & –

*Header file:* #include "ara/exec/function\_group\_state.h"

<span id="page-120-2"></span>**8.2.6.7 FunctionGroupState::~FunctionGroupState**

*Description:* Move assignment operator.

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

*Description:* Copy assignment operator.

*Kind:* function

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

representing exactly the same meta-model element,

representing exactly the same meta-model element,

<span id="page-121-0"></span>**8.2.6.8 FunctionGroupState::operator==**

*Symbol:* operator==(const FunctionGroupState &other)

*Header file:* #include "ara/exec/function\_group\_state.h"

*Symbol:* operator!=(const FunctionGroupState &other)

*Header file:* #include "ara/exec/function\_group\_state.h"

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

<span id="page-121-1"></span>**8.2.6.9 FunctionGroupState::operator!=**

*Syntax:* bool ara::exec::FunctionGroupState::operator== (const [FunctionGroup](#page-118-3)

*Parameters (in):* other FunctionGroupState instance to compare this one

*Syntax:* bool ara::exec::FunctionGroupState::operator!= (const [FunctionGroup](#page-118-3)

*Parameters (in):* other FunctionGroupState instance to compare this one

Class used to perform [Function Group](#page-12-4) state management operation needed during lifetime of a [Machine](#page-14-4). [State Management](#page-12-6) during its own lifetime will need to start and stop software, that is intended to run on a [Machine](#page-14-4) managed by it. This can be achieved by performing state transition of a [Function Group](#page-12-4) to which required [s](#page-12-4)oftware is assigned. Integrator will assign software to run in a particular state (of

122 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Return value:* bool false in case both FunctionGroupStates are

with.

true otherwise.

[State](#page-118-3) &other) const noexcept;

*Description:* uneq operator to compare with other FunctionGroupState instance.

*Return value:* bool true in case both FunctionGroupStates are

with.

false otherwise.

[State](#page-118-3) &other) const noexcept;

*Description:* eq operator to compare with other FunctionGroupState instance.

*Scope:* [class ara::exec::FunctionGroupState](#page-118-3)

<span id="page-121-3"></span>**[SWS\_EM\_02273]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-121-4"></span>**[SWS\_EM\_02274]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-121-2"></span>**8.2.7 StateClient class**

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

[Function Group](#page-12-4)) and [State Management](#page-12-6) can start it, by requesting [Execution](#page-12-0) [Management](#page-12-0) to perform state transition (of this [Function Group](#page-12-4)) to the mentioned state. [Execution Management](#page-12-0) will then start mentioned software and report transition result back to [State Management](#page-12-6). Please note that stopping software can be done in similar way (i.e. [Function Group](#page-12-4) state transition, to a state in which software

*Description:* Class representing connection to Execution Management that is used to request Function

*Symbol:* StateClient(std::function< void(const ara::exec::ExecutionErrorEvent &)> undefinedState

*Parameters (in):* undefinedStateCallback callback to be invoked by StateClient library if a

*Syntax:* explicit ara::exec::StateClient::StateClient (std::function<

unexpectedly to an Undefined Function Group State.

123 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

c*[\(RS\\_EM\\_00101,](#page-22-3) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00132\)](#page-20-0)*

*Notes:* StateClient opens communication channel to Execution Management (e.g. POSIX FIFO). Each

Process that intends to perform state management, shall create an instance of this class and it

void(const [ara::exec::ExecutionErrorEvent](#page-105-6) &)> undefinedStateCallback)

Event.

Registers given callback which is called in case a Function Group changes its state

FunctionGroup changes its state unexpectedly to an Undefined Function Group State, i.e. without previous request by SetState(). The affected FunctionGroup and ExecutionError is provided as an argument to the callback in form of ExecutionError

<span id="page-122-0"></span>Group state transitions (or other operations).

is not configured to be run).

*Kind:* class *Symbol:* StateClient

*Scope:* namespace ara::exec

<span id="page-122-1"></span>**8.2.7.1 StateClient::StateClient**

*Header file:* #include "ara/exec/state\_client.h"

Callback)

noexcept;

*Header file:* #include "ara/exec/state\_client.h"

*Description:* Constructor that creates State Client instance.

*Scope:* [class ara::exec::StateClient](#page-122-0)

*Syntax:* class ara::exec::StateClient final {...};

shall have rights to use it.

<span id="page-122-3"></span>**[SWS\_EM\_02275]** d

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

<span id="page-122-2"></span>**[SWS\_EM\_02276]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-123-4"></span>a specific Function Group. Execution Management will perform state transition from the current state to

the state identified by this parameter.

returns ExecErrorDomain error.

was cancelled by a newer request

Function Group State happened.

Management (e.g. IPC link is down)

if Unexpected Termination in Process of target

if StateClient can't communicate with Execution

if a transition to the requested state is already

Off state for MachineFG) or the requested Function Group State is invalid (e.g. does not exist anymore

if an integrity or authenticity check failed during state

ara::exec::ExecErrc::kCancelled if transition to the requested Function Group state

ara::exec::ExecErrc::kFailed if transition to the requested Function Group state failed

ara::exec::ExecErrc::kAlreadyInState if the FunctionGroup is already in the requested state

ongoing ara::exec::ExecErrc::kInvalidTransition if transition to the requested state is prohibited (e.g.

transition.

after a software update)

<span id="page-123-0"></span>**8.2.7.2 StateClient::~StateClient**

*Scope:* [class ara::exec::StateClient](#page-122-0)

*Header file:* #include "ara/exec/state\_client.h" *Description:* Destructor of the State Client instance.

*Symbol:* SetState(const FunctionGroupState &state)

ara::exec::ExecErrc::kFailed UnexpectedTerminationOnEnter

Error

SameState

ara::exec::ExecErrc::kCommunication

ara::exec::ExecErrc::kInTransitionTo

ara::exec::ExecErrc::kIntegrityOr AuthenticityCheckFailed

*Scope:* [class ara::exec::StateClient](#page-122-0)

*Syntax:* ara::exec::StateClient::~StateClient () noexcept;

*Syntax:* ara::core::Future<void> ara::exec::StateClient::SetState (const [FunctionGroupState](#page-118-3) &state) const noexcept; *Parameters (in):* state representing meta-model definition of a state inside

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it

ara::exec::ExecErrc::kGeneralError if any other error occurs.

5

124 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-123-2"></span>**[SWS\_EM\_02277]** d

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

*Kind:* function *Symbol:* ~StateClient()

*Exception Safety:* noexcept

<span id="page-123-1"></span>**8.2.7.3 StateClient::SetState**

<span id="page-123-3"></span>**[SWS\_EM\_02278]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Errors:*

4

Asynchronous nature of [ara::exec::StateClient::SetState](#page-123-4) makes the returned ara::core::Future dependable on lifetime of the instance from which it was received. It is expected that once state change request is received by [Execution](#page-12-0) [Management](#page-12-0), it will be processed independently of lifetime of the instance from which

*Syntax:* ara::core::Future<void> ara::exec::StateClient::GetInitialMachineState

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it

ara::exec::ExecErrc::kGeneralError if any other error occurs.

Please note that concerns about returned ara::core::Future from [ara::](#page-123-4) [exec::StateClient::SetState](#page-123-4) apply for [ara::exec::StateClient::Ge-](#page-124-2)

125 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::exec::ExecErrc::kCancelled StateManagement may decide to cancel SWS\_

ara::exec::ExecErrc::kFailed if transition to the requested Function Group state failed

This method allows State Management to retrieve result of a transition specified by SWS\_ EM\_01023 and SWS\_EM\_02241. Please note that this transition happens once per machine life cycle, thus result delivered by this method shall not change (unless machine is started

update sequence.

<span id="page-124-2"></span>returns ExecErrorDomain error.

EM\_01023 transition and start specific startup sequence. This could happen for number of reasons and one of them could be interrupted Machine

if StateClient can't communicate with Execution

Management (e.g. IPC link is down)

TransitionResult () const noexcept;

ara::exec::ExecErrc::kCommunication

*Description:* Method to retrieve result of Machine State initial transition to Startup state.

This method will request Execution Management to perform state transition and return immediately. Returned ara::core::Future can be used to determine result of requested

*Header file:* #include "ara/exec/state\_client.h"

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

it was requested.

<span id="page-124-1"></span>**[SWS\_EM\_02279]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-22-3)*

transition.

*Symbol:* GetInitialMachineStateTransitionResult()

Error

*Header file:* #include "ara/exec/state\_client.h"

again).

[tInitialMachineStateTransitionResult](#page-124-2).

*Scope:* [class ara::exec::StateClient](#page-122-0)

*Description:* Method to request state transition for a single Function Group.

<span id="page-124-0"></span>**8.2.7.4 StateClient::GetInitialMachineStateTransitionResult**

<span id="page-125-3"></span>The execution error which changed the given Function Group to an Undefined Function Group

if StateClient can't communicate with Execution

Management (e.g. IPC link is down)

<span id="page-125-0"></span>**8.2.7.5 StateClient::GetExecutionError**

*Scope:* [class ara::exec::StateClient](#page-122-0)

*Symbol:* GetExecutionError(const ara::exec::FunctionGroup &functionGroup)

*Parameters (in):* functionGroup Function Group of interest.

ara::exec::ExecErrc::kCommunication

[agement](#page-12-0) shall report the ExecutionError value 1.c*[\(RS\\_EM\\_00101\)](#page-22-3)*

Group) noexcept;

*Return value:* ara::core::Result< ara::exec::Execution ErrorEvent >

Error

Group State.

*Header file:* #include "ara/exec/state\_client.h"

*Syntax:* ara::core::Result[<ara::exec::ExecutionErrorEvent>](#page-105-6) ara::exec::State

*Description:* Returns the execution error which changed the given Function Group to an Undefined Function

Function Group is in a defined Function Group state again.

c*[\(RS\\_EM\\_00101,](#page-22-3) [RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00132,](#page-20-0) [RS\\_AP\\_00128\)](#page-19-13)*

<span id="page-125-2"></span>**[SWS\_EM\_02543]**{DRAFT} **Default value for ExecutionError** dIn case of [Un](#page-12-3)[expected Termination](#page-12-3) or [Unexpected Self-termination](#page-11-6) of a [Modelled](#page-11-1) [Process](#page-11-1) which does not have an [executionError](#page-142-1) configured, [Execution Man-](#page-12-0)

126 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Client::GetExecutionError (const [ara::exec::FunctionGroup](#page-114-5) &function

State.

ara::exec::ExecErrc::kFailed Given Function Group is not in an Undefined

This function will return with error and will not return an ExecutionErrorEvent object, if the given

Function Group State.

<span id="page-125-1"></span>**[SWS\_EM\_02542]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Errors:*

The [Execution Management](#page-12-0) cluster implements an error handling based on ara:- :core::Result. The errors supported by the [Execution Management](#page-12-0) cluster are

*Syntax:* enum class ExecErrc : ara::core::ErrorDomain::CodeType {...};

kFailedUnexpectedTerminationOn

<span id="page-126-9"></span>kIntegrityOrAuthenticityCheckFailed=

*Description:* Defines an enumeration class for the Execution Management error codes.

127 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-126-0"></span>kGeneralError= 1 Some unspecified error occurred kCommunicationError= 3 Communication error occurred

<span id="page-126-5"></span>kMetaModelError= 4 Wrong meta model identifier passed to a function kCancelled= 5 Transition to the requested Function Group state

<span id="page-126-6"></span>kFailed= 6 Requested operation could not be performed

<span id="page-126-4"></span>kInvalidTransition= 9 Transition invalid (e.g. report kRunning when

<span id="page-126-7"></span>kAlreadyInState= 10 Transition to the requested Function Group state

kInTransitionToSameState= 11 Transition to the requested Function Group state

<span id="page-126-12"></span><span id="page-126-11"></span>kNoTimeStamp= 12 DeterministicClient time stamp information is not available kCycleOverrun= 13 Deterministic activation cycle time exceeded

failed

already in progress

was cancelled by a newer request

already in Running Process State)

of target Function Group State happened

<span id="page-126-8"></span>failed because it is already in requested state

failed because transition to requested state is

Integrity or authenticity check for a Process to be spawned in the requested Function Group state

Unexpected Termination during transition in Process

<span id="page-126-1"></span>**8.3 Errors**

*Values:*

listed in section [8.3.1.](#page-126-2)

<span id="page-126-3"></span>**[SWS\_EM\_02281]**{DRAFT} d

*Kind:* enumeration *Symbol:* ExecErrc

*Scope:* namespace ara::exec

<span id="page-126-2"></span>**8.3.1 Execution Management error codes**

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-126-10"></span>Enter= 8

14

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00127\)](#page-19-10)*

<span id="page-127-0"></span>**8.3.2 ExecException type**

*Kind:* class

<span id="page-127-6"></span>*Symbol:* ExecException *Scope:* namespace ara::exec *Base class:* ara::core::Exception

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00127\)](#page-19-10)*

*Symbol:* ExecException(ara::core::ErrorCode errorCode)

*Header file:* #include "ara/exec/exec\_error\_domain.h"

<span id="page-127-7"></span>noexcept;

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00132\)](#page-20-0)*

*Description:* Returns a reference to the global ExecErrorDomain object.

errorCode) noexcept; *Parameters (in):* errorCode The error code.

*Description:* Constructs a new ExecException object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00132\)](#page-20-0)*

*Syntax:* const ara::core::ErrorDomain& ara::exec::GetExecErrorDomain ()

*Return value:* const ara::core::ErrorDomain & Return a reference to the global ExecErrorDomain

128 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

object.

<span id="page-127-1"></span>**8.3.2.1 ExecException::ExecException**

*Scope:* [class ara::exec::ExecException](#page-127-6)

<span id="page-127-2"></span>**8.3.3 GetExecErrorDomain function**

*Symbol:* GetExecErrorDomain() *Scope:* namespace ara::exec

*Syntax:* class ara::exec::ExecException : public ara::core::Exception {...};

*Syntax:* explicit ara::exec::ExecException::ExecException (ara::core::ErrorCode

*Description:* Defines a class for exceptions to be thrown by the Execution Management.

<span id="page-127-5"></span>**[SWS\_EM\_02282]** d

<span id="page-127-3"></span>**[SWS\_EM\_02283]** d

<span id="page-127-4"></span>**[SWS\_EM\_02290]** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

<span id="page-128-0"></span>**8.3.4 MakeErrorCode function**

*Scope:* namespace ara::exec

*Symbol:* MakeErrorCode(ara::exec::ExecErrc code, ara::core::ErrorDomain::SupportDataType data)

*Syntax:* ara::core::ErrorCode ara::exec::MakeErrorCode [\(ara::exec::ExecErrc](#page-126-0)

The error handling requires an ara::core::ErrorDomain, which can be used to

*Syntax:* class ara::exec::ExecErrorDomain final : public ara::core::Error

*Description:* Defines a class representing the Execution Management error domain.

*Syntax:* ara::exec::ExecErrorDomain::ExecErrorDomain () noexcept;

5

129 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00132\)](#page-20-0)*

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Creates an instance of ErrorCode.

check the errors returned via ara::core::Result.

<span id="page-128-6"></span>Domain {...};

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00122,](#page-19-9) [RS\\_AP\\_00127\)](#page-19-10)*

<span id="page-128-2"></span>**8.3.5.1 ExecErrorDomain::ExecErrorDomain**

*Scope:* [class ara::exec::ExecErrorDomain](#page-128-6)

<span id="page-128-7"></span>code, ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

<span id="page-128-4"></span>**[SWS\_EM\_02291]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-128-1"></span>**8.3.5 ExecErrorDomain type**

<span id="page-128-5"></span>**[SWS\_EM\_02284]** d

<span id="page-128-3"></span>**[SWS\_EM\_02286]** d

*Kind:* function

*Symbol:* ExecErrorDomain()

*Kind:* class

*Symbol:* ExecErrorDomain *Scope:* namespace ara::exec *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0202

4

*Syntax:* const char\* ara::exec::ExecErrorDomain::Name () const noexcept

<span id="page-129-4"></span>**[SWS\_EM\_02292]** dExecErrorDomain::Name shall return the NULL-terminated string

*Syntax:* const char\* ara::exec::ExecErrorDomain::Message (CodeType errorCode)

130 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Return value:* const char \* The message associated with the error code.

*Exception Safety:* noexcept

<span id="page-129-0"></span>**8.3.5.2 ExecErrorDomain::Name**

<span id="page-129-2"></span>**[SWS\_EM\_02287]** d

<span id="page-129-5"></span>*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

"Exec".c*[\(RS\\_AP\\_00128\)](#page-19-13)*

<span id="page-129-3"></span>**[SWS\_EM\_02288]** d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Constructs a new ExecErrorDomain object.

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00132\)](#page-20-0)*

*Scope:* [class ara::exec::ExecErrorDomain](#page-128-6)

override; *Return value:* const char \* "Exec".

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00132\)](#page-20-0)*

<span id="page-129-1"></span>**8.3.5.3 ExecErrorDomain::Message**

<span id="page-129-6"></span>*Symbol:* Message(CodeType errorCode) *Scope:* [class ara::exec::ExecErrorDomain](#page-128-6)

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Returns the message associated with errorCode.

*Description:* Returns a string constant associated with ExecErrorDomain.

const noexcept override; *Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00130,](#page-20-13) [RS\\_AP\\_00132\)](#page-20-0)*

<span id="page-130-0"></span>**8.3.5.4 ExecErrorDomain::ThrowAsException**

*Scope:* [class ara::exec::ExecErrorDomain](#page-128-6)

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-19-11) [RS\\_AP\\_00121,](#page-19-12) [RS\\_AP\\_00130\)](#page-20-13)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Parameters (in):* errorCode The error to throw.

*Syntax:* void ara::exec::ExecErrorDomain::ThrowAsException (const

*Description:* Creates a new instance of ExecException from errorCode and throws it as a C++ exception.

131 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-130-2"></span>ara::core::ErrorCode &errorCode) const noexcept(false) override;

<span id="page-130-1"></span>**[SWS\_EM\_02289]** d

*Kind:* function

*Return value:* None

*Exception Safety:* noexcept(false)

This chapter lists all provided and required service interfaces of the Execution Man-

132 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-131-0"></span>**9 Service Interfaces**

There are no service interfaces defined in this release.

agement.

<span id="page-132-0"></span>**A Mentioned Manifest Elements**

*Class* **DeterministicClient**

**Tags:**

deterministic SyncMaster

<span id="page-132-3"></span>numberOf Workers

numberOf Instructions

sequential Instructions Begin

atp.Status=draft

[DeterministicSync](#page-134-0)

[Master](#page-134-0)

*Class* **DeterministicClientResource**

*Base ARObject*

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

directly in the scope of describing specific meta-model semantics.

atp.recommendedPackage=DeterministicClients

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature, [Machine](#page-136-2)[.moduleInstantiation](#page-136-5)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Note* This meta-class specifies computing resource needs of DeterministicClient library functions.

*Aggregated by* [DeterministicClientResourceNeeds](#page-133-0)[.initResource,](#page-133-3) [DeterministicClientResourceNeeds](#page-133-0)[.runResource](#page-133-4)

[NormalizedInstruction](#page-137-2) 0..1 attr This attribute represents the normalized runtime

[NormalizedInstruction](#page-137-2) 0..1 attr Normalized sequential runtime at the beginning of the

5

133 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::DeterministicSync

*Note* The meta-class DeterministicClient provides the ability to support the deterministic execution of one or

*Base ARElement*, *ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

<span id="page-132-2"></span>*ModuleInstantiation*, *PackageableElement*, *[Referrable](#page-139-3)*, *UploadablePackageElement*

cycleTimeValue TimeValue 0..1 attr This attribute represents the cycle time for execution of a

<span id="page-132-4"></span>**Table A.1: DeterministicClient**

<span id="page-132-1"></span>more processes with specific configuration parameters for DeterministicClient library functions.

*CollectableElement*, *DeterministicSyncInstantiation*, *Identifiable*, *MultilanguageReferrable*, *NonOs*

Master.

PositiveInteger 0..1 attr Number of independent workers that process data-sets.

DeterministicClient activation cycle.

0..1 ref This reference identifies the applicable DeterministicSync

Size of the worker pool shall be decided based on availability of resources like processor cores or memory.

consumption on the target system within one DeterministicClient::WaitForActivation cycle, assuming the "worst-case" runtime where the workers would be

DeterministicClient::WaitForActivation cycle (which mostly cannot be parallelized), before the main usage of the

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

executed sequentially. **Tags:**atp.Status=draft

worker pool starts. **Tags:**atp.Status=draft

parallelized), after the main usage of the worker pool has

within one DeterministicClient::WaitForActivation cycle can be finished if numberOfWorkers are physically available, i.e. if enough cores were available on the machine to perform parallel execution of all workers (sequential runtime / parallelized runtime).

4

speedup Float 0..1 attr This attribute defines how much faster the calculations

**Table A.2: DeterministicClientResource**

*Note* This meta-class specifies process and cycle specific computing resource needs of DeterministicClient

**Table A.3: DeterministicClientResourceNeeds**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::DeterministicSync

*Note* This meta-class has the ability to configure an N-out–of-M verification in the context of a deterministic

PositiveInteger 0..1 attr The minimum number of received requests that is

5

134 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

method.

**Tags:**atp.Status=draft

String 0..1 attr This attribute represents a textual identification of the target platform. **Tags:**atp.Status=draft

0..1 aggr This represents the computing resource needs of a

<span id="page-133-2"></span>0..1 aggr This represents the computing resource needs of a

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

DeterministicClient::WaitForActivation kInit cycle.

DeterministicClient::WaitForActivation kRun cycle.

sufficient to continue the calculation of next cycle. This attribute represents the M in the M-out-of-N verification

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-139-3)*

*Aggregated by* ProcessDesign.deterministicClientResourceNeeds *Attribute Type Mult. Kind Note*

[NormalizedInstruction](#page-137-2) 0..1 attr WaitForActivation cycle (which mostly cannot be

ended.

**Tags:**atp.Status=draft

<span id="page-133-0"></span>**Tags:**atp.Status=draft

*Class* **DeterministicClientResource**

*Class* **DeterministicClientResourceNeeds**

library functions. **Tags:**atp.Status=draft

initResource [DeterministicClient](#page-132-4)

runResource [DeterministicClient](#page-132-4)

<span id="page-133-3"></span>[Resource](#page-132-4)

<span id="page-133-4"></span>[Resource](#page-132-4)

*Class* **DeterministicSyncMOutOfN**

sync master.

**Tags:**atp.Status=draft *Base ARObject*, *DeterministicSyncVerificationPolicy Aggregated by* [DeterministicSyncMaster](#page-134-0)[.verificationMethod](#page-134-2) *Attribute Type Mult. Kind Note*

sequential InstructionsEnd

hardware Platform

<span id="page-133-1"></span>minimum NumberOf Requests

clients that are connected to the deterministic sync master. this attribute represents the N in the M-out-of-N

4

<span id="page-134-0"></span>**Table A.4: DeterministicSyncMOutOfN**

*Note* The meta-class DeterministicSyncMaster provides the synchronization ability to support the deterministic

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Deterministic*

**Table A.5: DeterministicSyncMaster**

135 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*SyncInstantiation*, *Identifiable*, *MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-139-3)*

PositiveInteger 0..1 attr The maximum number of loops of the kRun cycle.

Master.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr This aggregation is used to configure the applicable

verification method implemented in the DeterministicSync

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::DeterministicSync

PositiveInteger 0..1 attr This attribute represents the number of deterministic

execution of one or more processes with specific configuration parameters for DeterministicSyncMaster

verification method. **Tags:**atp.Status=draft

*Class* **DeterministicSyncMOutOfN**

*Class* **DeterministicSyncMaster**

library functions **Tags:**atp.Status=draft

DeterministicSync VerificationPolicy

*Aggregated by AtpClassifier*.atpFeature, [Machine.](#page-136-2)[moduleInstantiation](#page-136-5) *Attribute Type Mult. Kind Note*

<span id="page-134-1"></span>numberOf Connected Clients

<span id="page-134-3"></span>maxRunCycle Loop

<span id="page-134-2"></span>verification Method

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

**InstanceRef implemented by:**ModeInProcessInstance

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

[ExecutionState](#page-135-6) [ReportingBehavior](#page-135-6)

RootSwComponent Prototype

[Enum](#page-135-6)

version StrongRevisionLabel String

*Class* **ExecutionDependency**

*Base ARObject*

ImplementationProps

implementation Props

minimumTimer Granularity

<span id="page-135-0"></span>reporting Behavior

rootSw Component Prototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

<span id="page-135-4"></span>**Table A.6: Executable**

*Note* This element defines a ProcessState in which a dependent process needs to be before the process that

<span id="page-135-5"></span>processState [ModeDeclaration](#page-136-0) 0..1 iref This represent the applicable modeDeclaration that

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

**Table A.7: ExecutionDependency**

*Note* This enumeration provides options for controlling of how an Executable reports its execution state to

<span id="page-135-2"></span>The Executable shall not report its execution state to the Execution Management.

The Executable shall report its execution state to the Execution Management.

**Table A.8: ExecutionStateReportingBehaviorEnum**

136 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-135-6"></span>Ref

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

represents an ProcessState.

0..1 aggr This represents the root SwCompositionPrototype of the

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-139-3)*

*Attribute Type Mult. Kind Note*

<span id="page-135-3"></span>**Tags:**atp.recommendedPackage=Executables

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Aggregated by* [StateDependentStartupConfig.](#page-142-4)[executionDependency](#page-142-2) *Attribute Type Mult. Kind Note*

*Enumeration* **ExecutionStateReportingBehaviorEnum**

*Aggregated by* [Executable](#page-135-3)[.reportingBehavior](#page-135-0)

*Literal Description*

doesNotReport ExecutionState

reportsExecution

<span id="page-135-1"></span>State

the Execution Management

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

aggregates the ExecutionDependency element can be started.

given Machine with respect to the launching and

variables that shall be added to the environment defined

<span id="page-136-2"></span>*Class* **Machine**

default Application Timeout

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

<span id="page-136-3"></span>environment Variable

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:**atp.recommendedPackage=Machines

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> <span id="page-136-5"></span>AdaptiveModule Instantiation

SecureCommunication

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-136-1)[modeDeclaration](#page-137-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:**atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

Deployment

<span id="page-136-4"></span>TrustedPlatform ExecutableLaunch BehaviorEnum

*Class* **ModeDeclaration**

*[Referrable](#page-139-3)*

*Class* **ModeDeclarationGroup**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-139-3)*

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

processor Processor \* aggr This represents the collection of processors owned by the

<span id="page-136-0"></span>**Table A.9: Machine**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-136-1"></span>**Table A.10: ModeDeclaration**

5

137 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Declaration.

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

[TagWithOptionalValue](#page-143-2) \* aggr This aggregation represents the collection of environment

implementing.

enclosing machine.

termination of applications.

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

Deployment.shortName

on the level of the enclosing Machine.

**Tags:**atp.Splitkey=environmentVariable

\* aggr Configuration of Adaptive Autosar module instances that

**Tags:**atp.Splitkey=moduleInstantiation.shortName

configuration settings to crypto module entities.

generating the source code representation of this Mode

**Tags:**atp.Splitkey=secureCommunication

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

**Stereotypes:** atpSplitable; atpVariation

<span id="page-137-0"></span>Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

Group) supported by a component

**Stereotypes:** isOfType

4

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-139-3)*

initialMode [ModeDeclaration](#page-136-0) 0..1 ref The initial mode of the ModeDeclarationGroup. This

**Table A.11: ModeDeclarationGroup**

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, BswModuleDescription.providedModeGroup, BswModuleDescription.required

<span id="page-137-1"></span>type [ModeDeclarationGroup](#page-136-1) 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-137-2"></span>**Table A.12: ModeDeclarationGroupPrototype**

*Note* This meta-class is used to describe runtime budget needs on the target system within Deterministic

**Table A.13: NormalizedInstruction**

138 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Client::WaitForActivation cycles. NormalizedInstructions does not reflect the actual number of code instructions, but allows the description of comparative resource needs. NormalizedInstructions is used for

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-139-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

configuration of computing resources at integration time. NormalizedInstruction = runtime in sec \* clock frequency in Hz

xml.xsd.customType=NORMALIZED-INSTRUCTION

<span id="page-137-3"></span>[ModeDeclaration](#page-136-0) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

ModeGroup, FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, [Process.](#page-138-0)[processStateMachine,](#page-138-8) StateManagementStateNotification.state

*Class* **ModeDeclarationGroup**

*Class* **ModeDeclarationGroupPrototype**

Machine

*Primitive* **NormalizedInstruction**

**Tags:**

atp.Status=draft

xml.xsd.pattern=[1-9][0-9]\* xml.xsd.type=string

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

mode Declaration

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

*Class* **Process**

<span id="page-138-5"></span>functionCluster Affiliation

numberOf RestartAttempts

<span id="page-138-8"></span>processState Machine

stateDependent StartupConfig

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-138-0"></span>**Tags:**atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-137-0)

[StateDependentStartup](#page-142-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest

of further properties, e.g. timeouts. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-139-3)*

*Attribute Type Mult. Kind Note*

[Prototype](#page-137-0)

<span id="page-138-1"></span>[Config](#page-142-4)

*Aggregated by* [StartupConfig.](#page-142-3)[processArgument](#page-142-5)

*Class* **ProcessToMachineMapping**

*Class* **ProcessArgument**

*Base ARObject*

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

<span id="page-138-7"></span>preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-138-2"></span>**Table A.14: Process**

*Note* This meta-class has the ability to define command line arguments for processing by the Main function.

<span id="page-138-3"></span>argument String 0..1 attr This represents one command-line argument to be

<span id="page-138-6"></span>**Table A.15: ProcessArgument**

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

5

139 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

executable [Executable](#page-135-3) \* ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-139-3)*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

<span id="page-138-4"></span>PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

processed by the executable software.

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

0..1 ref This reference represents the identification of the

ProcessToMachineMapping.

ProcessToMachineMapping.

the mapped process shall not be executing.

the mapped process shall be executing.

0..1 ref This supports the optional case that the process represents a platform module.

Mapping that owns the reference.

4

machine [Machine](#page-136-2) 0..1 ref This reference identifies the Machine in the context of the

process [Process](#page-138-0) 0..1 ref This reference identifies the Process in the context of the

<span id="page-139-2"></span>shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-139-1"></span>shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-139-3"></span>**Table A.16: ProcessToMachineMapping**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-139-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-139-4"></span>**Table A.17: Referrable**

5

140 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-139-3)*

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

*Class Referrable* (abstract)

*Class* **ResourceConsumption**

*Base ARObject*

shortName Fragment

nonOsModule Instantiation

persistency CentralStorage

URI

*Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

MachineDesignMapping

NonOsModule Instantiation

4

<span id="page-140-0"></span>**Table A.18: ResourceConsumption**

*Note* This meta-class represents a resource group that limits the resource usage of a collection of processes.

<span id="page-140-1"></span>**Table A.19: ResourceGroup**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

5

141 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ArtifactChecksum \* aggr This aggregation carries the checksums for artifacts

Checksum.uri

allowed to use it

contained in the enclosing SoftwareCluster.

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

**Tags:**atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

functionGroup such that no other SoftwareCluster is

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=conflictsTo

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-140-3"></span>cpuUsage PositiveInteger 0..1 attr CPU resource limit in percentage of the total CPU

<span id="page-140-4"></span>*Implementation*.resourceConsumption, [StateDependentStartupConfig.](#page-142-4)[resourceConsumption](#page-142-12)

**Tags:**

atp.Status=draft

**Stereotypes:** atpSplitable

capacity on the machine.

atp.Splitkey=memoryUsage.shortName

*Aggregated by* EcuResourceEstimation.bswResourceEstimation, EcuResourceEstimation.rteResourceEstimation,

memoryUsage MemoryUsage \* aggr Collection of the memory allocated by the owner.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Class* **ResourceConsumption**

*Class* **ResourceGroup**

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

artifact Checksum

claimed FunctionGroup Implementation

*Aggregated by* OsModuleInstantiation.resourceGroup

*Element*, *[Referrable](#page-139-3)*

[ModeDeclarationGroup](#page-137-0)

DependencyFormula

[Prototype](#page-137-0)

conflictsTo SoftwareCluster

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-139-3)*

<span id="page-140-2"></span>memUsage PositiveInteger 0..1 attr Memory limit in bytes.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:**atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

*Attribute Type Mult. Kind Note*

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=containedARElement

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=dependsOn

0..1 ref This reference identifies the applicable SoftwareCluster

0..1 attr This attribute controls the behavior of the SoftwareCluster

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:**atp.Splitkey=moduleInstantiation

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

the creation of multiple paragraphs of test.

considered in the context of a SoftwareCluster.

**Tags:**atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

DiagnosticProps for the enclosing SoftwareCluster. Note that all SoftwareClusters that share the same DiagnosticContributionSet via the reference diagnostic Extract shall also share the same SoftwareCluster

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

4

ARElement \* ref This reference represents the collection of model

FibexElement \* ref This allows for referencing FibexElements that need to be

[Process](#page-138-0) \* ref This reference represent the processes contained in the

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

**Table A.20: SoftwareCluster**

142 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

enclosing SoftwareCluster.

**Stereotypes:** atpUriDef

DiagnosticProps.

in terms of installation.

respective license.

the SoftwareCluster. **Stereotypes:** atpSplitable

AUTOSAR vendor list.

0..1 attr This attribute can be used to describe a version

vendor's signature.

*Class* **SoftwareCluster**

UploadablePackage

DependencyFormula

SoftwareCluster DiagnosticDeployment

SoftwareCluster InstallationBehavior

AdaptiveModule Instantiation

CryptoService Certificate

version StrongRevisionLabel String

Props

Enum

Element

dependsOn SoftwareCluster

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Deployment Props

installation Behavior

module Instantiation

vendor Signature

variables that shall be added to the respective Process's

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

launching and terminating the process depending on the

referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

**InstanceRef implemented by:**FunctionGroupStateIn

consumption boundaries on a per-process-startup-config

the referencing process is started.

FunctionGroupSetInstanceRef

*Class* **StartupConfig**

*Aggregated by* ARPackage.element

<span id="page-142-7"></span>environment Variable

<span id="page-142-5"></span>process Argument (ordered)

<span id="page-142-10"></span>scheduling Policy

<span id="page-142-11"></span>scheduling Priority

<span id="page-142-0"></span>termination Behavior

execution Dependency

<span id="page-142-8"></span>functionGroup State

resource Consumption

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-142-3"></span>*Element*, *[Referrable](#page-139-3)*

[TerminationBehavior](#page-143-4)

[Enum](#page-143-4)

*Class* **StateDependentStartupConfig**

*Aggregated by* [Process](#page-138-0)[.stateDependentStartupConfig](#page-138-1)

*Attribute Type Mult. Kind Note*

states.

*Base ARObject*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents a reusable startup configuration for processes.. **Tags:**atp.recommendedPackage=StartupConfigs

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executionError ProcessExecutionError 0..1 ref this reference is used to identify the applicable execution

<span id="page-142-9"></span>timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-142-4"></span>**Table A.21: StartupConfig**

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

<span id="page-142-2"></span>[ExecutionDependency](#page-135-4) \* aggr This attribute defines that all processes that are

[ModeDeclaration](#page-136-0) \* iref This represent the applicable functionGroupMode.

<span id="page-142-12"></span>[ResourceConsumption](#page-139-4) 0..1 aggr This aggregation provides the ability to define resource

basis.

parameters.

resourceGroup [ResourceGroup](#page-140-0) 0..1 ref Reference to an applicable resource group.

<span id="page-142-6"></span>startupConfig [StartupConfig](#page-142-3) 0..1 ref Reference to a reusable startup configuration with startup

**Table A.22: StateDependentStartupConfig**

143 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[TagWithOptionalValue](#page-143-2) \* aggr This aggregation represents the collection of environment

StartupConfig.

application itself.

StartupConfig.

Process.

0..1 attr This attribute defines the termination behavior of the

error

<span id="page-142-1"></span>[ProcessArgument](#page-138-2) \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

environment prior to launch.

where TagWithOptionalValue is aggregated as splitable. If multiple aggregations define the same value of attribute key then the order in which the value collection is merged might be significant. As an example consider the modeling of the \$PATH environment variable by means of a meta class TagWithOptionalValue. The sequenceOffset describes the relative position of each contribution in the concatenated value. The contributions are sorted in

*Class* **TagWithOptionalValue**

*Attribute Type Mult. Kind Note*

*Enumeration* **TerminationBehaviorEnum**

*Literal Description*

<span id="page-143-1"></span>processIsNotSelf Terminating

<span id="page-143-0"></span>processIsSelf Terminating

*Aggregated by* [StartupConfig](#page-142-3)[.terminationBehavior](#page-142-0)

key String 1 attr Defines a key.

*Base ARObject*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWithOptionalValue

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary information that is attached to a model element. Please note that keys without a value are allowed.

*Aggregated by AbstractServiceInstance*.capabilityRecord, [Machine.](#page-136-2)[environmentVariable,](#page-136-3) ProvidedSomeipService

Record, SdServerConfig.capabilityRecord, [StartupConfig.](#page-142-3)[environmentVariable](#page-142-7)

sequenceOffset Integer 0..1 attr The sequenceOffset attribute supports the use case

<span id="page-143-4"></span>**Table A.23: TagWithOptionalValue**

The Process terminates only on request from Execution Management.

The Process is allowed to terminate without request from Execution Management.

**Table A.24: TerminationBehaviorEnum**

144 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-143-3"></span>value String 0..1 attr Defines the corresponding value.

*Note* This enumeration provides options for controlling of how a Process terminates.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-143-2"></span>Instance.capabilityRecord, RequiredSomeipServiceInstance.capabilityRecord, SdClientConfig.capability

increasing integer order.

<span id="page-144-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 17-10**

<span id="page-144-2"></span>**B.1.1 Added Traceables in 17-10**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[SWS\_EM\_01061] OverrideState API interrupt [SWS\_EM\_01062] RestartProcess behaviour [\[SWS\\_EM\\_01107\]](#page-53-2) Function Group name [SWS\_EM\_01108] Function Group State [SWS\_EM\_01109] State References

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

145 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_02044] Machine State change in progress

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02070] ApplicationReturnType Enumeration

[SWS\_EM\_01016] RestartProcess API [SWS\_EM\_01018] OverrideState API

[\[SWS\\_EM\\_01032\]](#page-47-0) Machine States

[\[SWS\\_EM\\_01110\]](#page-54-1) Off States

[SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-144-1"></span>**B.1 Constraint and Specification Item History of this document**

4

**Table B.1: Added Traceables in 17-10**

**Number Heading**

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-145-0"></span>**B.1.2 Changed Traceables in 17-10**

[\[SWS\\_EM\\_01014\]](#page-91-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-92-1) Scheduling priority

[SWS\_EM\_01026] State change [SWS\_EM\_01028] GetState API

[\[SWS\\_EM\\_01041\]](#page-91-2) Scheduling FIFO

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-48-1) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01030\]](#page-30-1) Start of Application execution [\[SWS\\_EM\\_01033\]](#page-53-0) Application start-up configuration

[SWS\_EM\_01034] Deny State change request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

146 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-44-0) Startup order [\[SWS\\_EM\\_01002\]](#page-35-3) Idle Process State [\[SWS\\_EM\\_01003\]](#page-35-4) Starting Process State [\[SWS\\_EM\\_01004\]](#page-35-5) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-42-2) Application Argument Passing

[SWS\_EM\_02073] Retrieving Function Group State

[\[SWS\\_EM\\_01013\]](#page-53-1) Machine State and Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02071]

[\[SWS\\_EM\\_NA\]](#page-23-1)

4

**Table B.2: Changed Traceables in 17-10**

**Table B.3: Deleted Traceables in 17-10**

147 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01042\]](#page-91-3) Scheduling Round-Robin

[SWS\_EM\_01053] Application State Running [\[SWS\\_EM\\_01055\]](#page-33-2) Application State Termination

[\[SWS\\_EM\\_01060\]](#page-59-0) State change behavior

[\[SWS\\_EM\\_02000\]](#page-103-6) ApplicationState Enumeration

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API

[SWS\_EM\_02031] Application State Reporting

<span id="page-146-0"></span>**B.1.3 Deleted Traceables in 17-10**

[SWS\_EM\_00017] Application Processes

[SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01029] SetMachineState API

[SWS\_EM\_01052] Application State Initializing [SWS\_EM\_01057] Machine State Change arbitration

**Number Heading**

[SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_99999]

[\[SWS\\_EM\\_01050\]](#page-39-0) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-39-1) Shutdown Application Executables

[SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System

[\[SWS\\_EM\\_02002\]](#page-107-3) ApplicationClient::~ApplicationClient API [\[SWS\\_EM\\_02003\]](#page-107-4) ApplicationClient::ReportApplicationState API

[\[SWS\\_EM\\_02030\]](#page-106-4) ApplicationClient::ApplicationClient API

[\[SWS\\_EM\\_01043\]](#page-91-4) Scheduling Other

[SWS\_EM\_01056] State Manager

[\[SWS\\_EM\\_02001\]](#page-106-3)

[SWS\_EM\_02006]

<span id="page-147-0"></span>**B.1.4 Added Constraints in 17-10**

<span id="page-147-1"></span>**B.1.5 Changed Constraints in 17-10**

<span id="page-147-2"></span>**B.1.6 Deleted Constraints in 17-10**

<span id="page-147-4"></span>**B.2.1 Added Traceables in 18-03**

[SWS\_EM\_01044] Machine States Identification

[\[SWS\\_EM\\_01066\]](#page-59-2) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-63-0) Confirm State Changes [SWS\_EM\_01068] Report start-up timeout

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-42-3) Application Argument Zero

[SWS\_EM\_01073] Simple Arguments

[\[SWS\\_EM\\_01301\]](#page-70-2) Cyclic Execution

[SWS\_EM\_01308] Random Numbers

[\[SWS\\_EM\\_01305\]](#page-73-2) Worker Pool

[\[SWS\\_EM\\_01302\]](#page-71-1) Cyclic Execution Control

[SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful

**Number Heading**

<span id="page-147-3"></span>**B.2 Constraint and Specification Item History of this document**

5

148 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-03**

[\[SWS\\_EM\\_01065\]](#page-59-1) Shutdown state timeout monitoring behavior

[SWS\_EM\_01070] Acknowledgement of termination request [SWS\_EM\_01071] Initiation of Process self-termination

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

none

none

none

4

**Table B.4: Added Traceables in 18-03**

5

149 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01310\]](#page-76-2) Get Activation Time

[\[SWS\\_EM\\_01311\]](#page-77-2) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-77-3) Get Next Activation Time

[SWS\_EM\_02058] State Transition Timeout

[\[SWS\\_EM\\_02106\]](#page-92-2) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-93-0) Maximum system memory usage

[\[SWS\\_EM\\_02201\]](#page-103-5) ActivationReturnType Enumeration

[SWS\_EM\_02202] ActivationTimeStampReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-110-5) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-110-6) DeterministicClient::~DeterministicClient API [SWS\_EM\_02216] DeterministicClient::WaitForNextActivation API

[SWS\_EM\_02220] DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-112-2) DeterministicClient::GetRandom API

[SWS\_EM\_02230] DeterministicClient::GetActivationTime API [SWS\_EM\_02235] DeterministicClient::GetNextActivationTime API

[\[SWS\\_EM\\_02102\]](#page-89-1) Memory control [\[SWS\\_EM\\_02103\]](#page-89-2) CPU usage control

[SWS\_EM\_02107] Maximum heap

[\[SWS\\_EM\\_02109\]](#page-94-1) Process pre-mapping

<span id="page-148-0"></span>**B.2.2 Changed Traceables in 18-03**

[\[SWS\\_EM\\_01002\]](#page-35-3) Idle Process State [\[SWS\\_EM\\_01003\]](#page-35-4) Starting Process State [\[SWS\\_EM\\_01004\]](#page-35-5) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-42-2) Application Argument Passing

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-53-1) Machine State and Function Group State

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-44-0) Startup order

[\[SWS\\_EM\\_02104\]](#page-90-3) Core affinity

[\[SWS\\_EM\\_02210\]](#page-110-4)

[\[SWS\\_EM\\_01313\]](#page-77-1) Next Activation Time Unknown

4

**Number Heading**

[\[SWS\\_EM\\_01014\]](#page-91-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-92-1) Scheduling priority [SWS\_EM\_01016] Restart Process [SWS\_EM\_01018] Override State

[\[SWS\\_EM\\_01023\]](#page-48-1) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01028] Get State Information [\[SWS\\_EM\\_01030\]](#page-30-1) Start of Process execution [\[SWS\\_EM\\_01032\]](#page-47-0) Machine States Obtainment [\[SWS\\_EM\\_01033\]](#page-53-0) Application start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-91-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-91-4) Scheduling Other

[\[SWS\\_EM\\_01051\]](#page-39-1) Shutdown Processes [SWS\_EM\_01053] Application State Running

[SWS\_EM\_01061] Override State Interrupt [SWS\_EM\_01062] Restart Process Behavior [\[SWS\\_EM\\_01107\]](#page-53-2) Function Group name [SWS\_EM\_01108] Function Group State [SWS\_EM\_01109] State References

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

5

150 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful

[\[SWS\\_EM\\_01110\]](#page-54-1) Off States

[\[SWS\\_EM\\_02001\]](#page-106-3)

[\[SWS\\_EM\\_01042\]](#page-91-3) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-39-0) Start Dependent Processes

[\[SWS\\_EM\\_01055\]](#page-33-2) Initiation of Process termination [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-59-0) Shutdown state change behavior

[SWS\_EM\_01026] State Change

4

**Table B.5: Changed Traceables in 18-03**

**Table B.6: Deleted Traceables in 18-03**

151 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

<span id="page-150-0"></span>**B.2.3 Deleted Traceables in 18-03**

[SWS\_EM\_01056] State Manager [SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_01017] Application Binary Name

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API [SWS\_EM\_02031] Application State Reporting [SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-150-1"></span>**B.2.4 Added Constraints in 18-03**

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02051] Machine State change in progress

**Number Heading**

[\[SWS\\_EM\\_NA\]](#page-23-1)

[SWS\_EM\_02006]

[SWS\_EM\_02071]

none

<span id="page-151-0"></span>**B.2.5 Changed Constraints in 18-03**

<span id="page-151-1"></span>**B.2.6 Deleted Constraints in 18-03**

<span id="page-151-3"></span>**B.3.1 Added Traceables in 18-10**

<span id="page-151-4"></span>**B.3.2 Changed Traceables in 18-10**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-53-1) Machine State and Function Group State

[\[SWS\\_EM\\_01004\]](#page-35-5) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-42-2) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-91-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-92-1) Scheduling priority [SWS\_EM\_01018] Override State

[SWS\_EM\_01026] State Change

[\[SWS\\_EM\\_01023\]](#page-48-1) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01028] Get State Information

[\[SWS\\_EM\\_01033\]](#page-53-0) Process start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

152 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-44-0) Startup order

<span id="page-151-2"></span>**B.3 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 18-10**

none

none

none

4

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01065\]](#page-59-1) Shutdown state timeout monitoring behavior

[SWS\_EM\_01070] Acknowledgement of termination request [SWS\_EM\_01071] Initiation of Process self-termination

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

**Number Heading**

[\[SWS\\_EM\\_01041\]](#page-91-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-91-4) Scheduling Other

[\[SWS\\_EM\\_01042\]](#page-91-3) Scheduling Round-Robin

[SWS\_EM\_01053] Execution State Running

[\[SWS\\_EM\\_01066\]](#page-59-2) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-63-0) Confirm State Changes

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-42-3) Process Argument Zero

[\[SWS\\_EM\\_01107\]](#page-53-2) Function Group configuration [SWS\_EM\_01109] Misconfigured Process instances

[\[SWS\\_EM\\_02000\]](#page-103-6) ExecutionState Enumeration

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[\[SWS\\_EM\\_02109\]](#page-94-1) Process pre-mapping

[\[SWS\\_EM\\_02002\]](#page-107-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-107-4) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-106-4) ExecutionClient::ExecutionClient API

[SWS\_EM\_02070] ExecutionReturnType Enumeration

**Table B.7: Changed Traceables in 18-10**

153 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01110\]](#page-54-1) Off States

[\[SWS\\_EM\\_02001\]](#page-106-3)

[\[SWS\\_EM\\_02210\]](#page-110-4) [\[SWS\\_EM\\_NA\]](#page-23-1)

[\[SWS\\_EM\\_01060\]](#page-59-0) Shutdown state change behavior

<span id="page-153-0"></span>**B.3.3 Deleted Traceables in 18-10**

[SWS\_EM\_01044] Machine States Identification

**Table B.8: Deleted Traceables in 18-10**

<span id="page-153-4"></span>**B.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 19-03**

[SWS\_EM\_02252] State transition - Process termination timeout reporting [\[SWS\\_EM\\_02253\]](#page-60-0) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02255\]](#page-59-4) State transition - Process termination timeout reaction [SWS\_EM\_02256] State transition - Process start-up timeout reaction

[\[SWS\\_EM\\_02254\]](#page-53-3) Misconfigured Process - assigned to more than one Function Group

**Table B.9: Added Traceables in R19-03**

154 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01108] Function Group State [SWS\_EM\_01111] No reference to Off State

<span id="page-153-1"></span>**B.3.4 Added Constraints in 18-10**

<span id="page-153-2"></span>**B.3.5 Changed Constraints in 18-10**

<span id="page-153-3"></span>**B.3.6 Deleted Constraints in 18-10**

<span id="page-153-5"></span>**B.4.1 Added Traceables in R19-03**

[\[SWS\\_EM\\_02250\]](#page-48-2) Machine State Startup

[\[SWS\\_EM\\_02251\]](#page-59-3) State transition - restart behavior

**Number Heading**

none

none

none

**Number Heading**

<span id="page-154-0"></span>**B.4.2 Changed Traceables in R19-03**

[\[SWS\\_EM\\_01013\]](#page-53-1) Function Group State [\[SWS\\_EM\\_01014\]](#page-91-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-92-1) Scheduling priority

[SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-42-2) Process Argument Passing

[\[SWS\\_EM\\_01023\]](#page-48-1) Self initiation of Machine State Startup transition

[\[SWS\\_EM\\_01065\]](#page-59-1) State transition - Process termination timeout monitoring

[SWS\_EM\_01109] Misconfigured Process - not assigned to a Function Group

**Table B.10: Changed Traceables in R19-03**

5

155 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[\[SWS\\_EM\\_01060\]](#page-59-0) State transition - termination behavior

[\[SWS\\_EM\\_01067\]](#page-63-0) Finish of a successful state transition

[SWS\_EM\_01400] Execution Dependency resolution

[\[SWS\\_EM\\_02241\]](#page-49-1) Machine State Startup Completion

[SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [\[SWS\\_EM\\_02002\]](#page-107-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-107-4) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-106-4) ExecutionClient::ExecutionClient API

<span id="page-154-1"></span>**B.4.3 Deleted Traceables in R19-03**

**Number Heading**

[\[SWS\\_EM\\_02245\]](#page-62-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-43-1) Process specific Environment Variables

[\[SWS\\_EM\\_01066\]](#page-59-2) State transition - start behavior

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-54-1) Off States

[\[SWS\\_EM\\_02000\]](#page-103-6) [\[SWS\\_EM\\_02001\]](#page-106-3) [\[SWS\\_EM\\_02201\]](#page-103-5) [SWS\_EM\_02202] [\[SWS\\_EM\\_02210\]](#page-110-4)

4

**Table B.11: Deleted Traceables in R19-03**

<span id="page-155-3"></span>**B.5 Constraint and Specification Item History of this document**

5

156 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release R19-11**

[\[SWS\\_EM\\_01404\]](#page-35-2) Terminating Process State after Termination Request [SWS\_EM\_01405] Terminating Process State after Terminating Report

**Number Heading**

<span id="page-155-0"></span>**B.4.4 Added Constraints in R19-03**

<span id="page-155-1"></span>**B.4.5 Changed Constraints in R19-03**

<span id="page-155-2"></span>**B.4.6 Deleted Constraints in R19-03**

<span id="page-155-4"></span>**B.5.1 Added Traceables in R19-11**

[\[SWS\\_EM\\_01401\]](#page-32-3) Process Self Reporting

[\[SWS\\_EM\\_01402\]](#page-35-6) Implicit Running Process State [\[SWS\\_EM\\_01403\]](#page-34-1) Reporting Non-reporting Process

**Number Heading**

none

none

none

[SWS\_EM\_02070] ExecutionReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-110-5) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-110-6) DeterministicClient::~DeterministicClient API [SWS\_EM\_02216] DeterministicClient::WaitForNextActivation API

[SWS\_EM\_02220] DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-112-2) DeterministicClient::GetRandom API

[SWS\_EM\_02230] DeterministicClient::GetActivationTime API [SWS\_EM\_02235] DeterministicClient::GetNextActivationTime API

4

5

157 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_02257] Recovery Action API Security

[SWS\_EM\_02261] Enter Unrecoverable State

[SWS\_EM\_02262] Enter Unrecoverable State Behavior

[\[SWS\\_EM\\_02258\]](#page-59-5) State transition - Process termination timeout reporting [\[SWS\\_EM\\_02259\]](#page-60-1) State transition - Process start-up timeout reporting [\[SWS\\_EM\\_02260\]](#page-60-2) State transition - Process start-up timeout reaction

[\[SWS\\_EM\\_02002\]](#page-107-3) [\[SWS\\_EM\\_02003\]](#page-107-4) [\[SWS\\_EM\\_02030\]](#page-106-4) [\[SWS\\_EM\\_02211\]](#page-110-5) [\[SWS\\_EM\\_02215\]](#page-110-6) [SWS\_EM\_02216] [SWS\_EM\_02220] [\[SWS\\_EM\\_02225\]](#page-112-2) [SWS\_EM\_02230] [SWS\_EM\_02235]

[\[SWS\\_EM\\_02263\]](#page-114-2) [SWS\_EM\_02264] [SWS\_EM\_02265] [\[SWS\\_EM\\_02266\]](#page-116-3) [\[SWS\\_EM\\_02267\]](#page-117-3) [\[SWS\\_EM\\_02268\]](#page-117-4) [\[SWS\\_EM\\_02269\]](#page-118-1) [SWS\_EM\_02270] [SWS\_EM\_02271] [\[SWS\\_EM\\_02272\]](#page-120-3) [\[SWS\\_EM\\_02273\]](#page-121-3) [\[SWS\\_EM\\_02274\]](#page-121-4) [\[SWS\\_EM\\_02275\]](#page-122-3) [\[SWS\\_EM\\_02276\]](#page-122-2) [\[SWS\\_EM\\_02277\]](#page-123-2) [\[SWS\\_EM\\_02278\]](#page-123-3) [\[SWS\\_EM\\_02279\]](#page-124-1) [\[SWS\\_EM\\_02281\]](#page-126-3) [\[SWS\\_EM\\_02282\]](#page-127-5) [\[SWS\\_EM\\_02283\]](#page-127-3) [\[SWS\\_EM\\_02284\]](#page-128-5) [\[SWS\\_EM\\_02286\]](#page-128-3) [\[SWS\\_EM\\_02287\]](#page-129-2)

4

**Number Heading**

[\[SWS\\_EM\\_02297\]](#page-64-0) StateClient usage restriction

[\[SWS\\_EM\\_02299\]](#page-98-2) Availability of a Trust Anchor

[\[SWS\\_EM\\_02305\]](#page-100-1) Failed authenticity checks

[\[SWS\\_EM\\_02309\]](#page-101-3) Strict Mode - Executables

<span id="page-157-0"></span>**B.5.2 Changed Traceables in R19-11**

[\[SWS\\_EM\\_01002\]](#page-35-3) Idle Process State [\[SWS\\_EM\\_01003\]](#page-35-4) Starting Process State

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-42-2) Process Argument Passing

[\[SWS\\_EM\\_01013\]](#page-53-1) Function Group State [\[SWS\\_EM\\_01014\]](#page-91-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-92-1) Scheduling priority [SWS\_EM\_01016] Process Restart

[SWS\_EM\_01024] Machine State Shutdown

[\[SWS\\_EM\\_01004\]](#page-35-5) Running Process State of Reporting Processes

[\[SWS\\_EM\\_01023\]](#page-48-1) Self initiation of Machine State Startup transition

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-44-0) Startup order

[\[SWS\\_EM\\_02307\]](#page-101-1) Strict Mode - Execution manifest

[\[SWS\\_EM\\_02308\]](#page-101-2) Strict Mode - Service Instance manifests

[\[SWS\\_EM\\_02306\]](#page-101-0) Machine Manifest

[\[SWS\\_EM\\_02298\]](#page-55-1) Canceling ongoing state transition

[\[SWS\\_EM\\_02300\]](#page-98-3) Integrity and Authenticity of processed [Machine Manifest](#page-13-4)

[\[SWS\\_EM\\_02303\]](#page-98-6) Integrity and Authenticity of processed [Execution Manifests](#page-13-3)

[SWS\_EM\_02304] Integrity and Authenticity of processed [Service Instance Manifests](#page-13-7)

**Table B.12: Added Traceables in R19-11**

5

158 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02301\]](#page-98-4) Integrity and Authenticity of each [Executable](#page-14-3) [\[SWS\\_EM\\_02302\]](#page-98-5) Integrity and Authenticity of shared objects

[\[SWS\\_EM\\_02288\]](#page-129-3) [\[SWS\\_EM\\_02289\]](#page-130-1) [\[SWS\\_EM\\_02290\]](#page-127-4) [\[SWS\\_EM\\_02291\]](#page-128-4) [\[SWS\\_EM\\_02292\]](#page-129-4)

4

**Number Heading**

[SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01041\]](#page-91-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-91-4) Scheduling Other

[\[SWS\\_EM\\_01032\]](#page-47-0) Machine States configuration [\[SWS\\_EM\\_01033\]](#page-53-0) Process start-up configuration

[\[SWS\\_EM\\_01042\]](#page-91-3) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-39-0) Start Dependent Processes [\[SWS\\_EM\\_01051\]](#page-39-1) Termination of Processes

[SWS\_EM\_01062] Process Restart Behavior [SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful

[\[SWS\\_EM\\_01055\]](#page-33-2) Initiation of Process termination

[\[SWS\\_EM\\_01066\]](#page-59-2) State transition - start behavior

[\[SWS\\_EM\\_01072\]](#page-42-3) Process Argument Zero [SWS\_EM\_01073] Simple Arguments

[\[SWS\\_EM\\_01107\]](#page-53-2) Function Group configuration

[\[SWS\\_EM\\_01110\]](#page-54-1) Off States

[\[SWS\\_EM\\_01305\]](#page-73-2) Worker Pool

[\[SWS\\_EM\\_01301\]](#page-70-2) Cyclic Execution

[\[SWS\\_EM\\_01302\]](#page-71-1) Cyclic Execution Control

[\[SWS\\_EM\\_01304\]](#page-71-0) Service Modification

[SWS\_EM\_01308] Random Numbers [\[SWS\\_EM\\_01310\]](#page-76-2) Get Activation Time

[\[SWS\\_EM\\_01303\]](#page-71-2) Cyclic Execution Control Sequence

[\[SWS\\_EM\\_01306\]](#page-74-0) Processing Container Objects

[\[SWS\\_EM\\_01313\]](#page-77-1) Next Activation Time Unknown

[\[SWS\\_EM\\_01311\]](#page-77-2) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-77-3) Get Next Activation Time

[\[SWS\\_EM\\_01067\]](#page-63-0) Finish of a successful state transition

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

[SWS\_EM\_01071] Premature Termination of a Reporting Process

[\[SWS\\_EM\\_01060\]](#page-59-0) State transition - termination behavior

[\[SWS\\_EM\\_01065\]](#page-59-1) State transition - Process termination timeout monitoring

[SWS\_EM\_01109] Misconfigured Process - not assigned to a Function Group

5

159 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01030\]](#page-30-1) Restriction of process creation right for Processes

4

**Number Heading**

[\[SWS\\_EM\\_01351\]](#page-72-0) Execution Cycle Time [\[SWS\\_EM\\_01352\]](#page-72-1) Execution Cycle Timeout

[\[SWS\\_EM\\_02102\]](#page-89-1) Memory control [\[SWS\\_EM\\_02103\]](#page-89-2) CPU usage control

[SWS\_EM\_02107] Maximum heap

[\[SWS\\_EM\\_02109\]](#page-94-1) Process pre-mapping

[\[SWS\\_EM\\_02250\]](#page-48-2) Machine State Startup

<span id="page-159-0"></span>**B.5.3 Deleted Traceables in R19-11**

[SWS\_EM\_01018] Enter Safe State [SWS\_EM\_01026] State Change

[SWS\_EM\_01028] Get State Information

[SWS\_EM\_01005] Terminating Process State

[SWS\_EM\_01034] Deny State Change Request

**Number Heading**

[\[SWS\\_EM\\_02251\]](#page-59-3) State transition - restart behavior

[\[SWS\\_EM\\_02104\]](#page-90-3) Core affinity

[\[SWS\\_EM\\_01353\]](#page-73-1) Event-triggered Cycle Activation [SWS\_EM\_02076] Get Process States Information [SWS\_EM\_02077] Process State Transition Event

[\[SWS\\_EM\\_02106\]](#page-92-2) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-93-0) Maximum system memory usage

[\[SWS\\_EM\\_02241\]](#page-49-1) Machine State Startup Completion [SWS\_EM\_02242] Further Function Group State Changes [\[SWS\\_EM\\_02243\]](#page-34-2) Handling Execution State Running [SWS\_EM\_02244] Handling Execution State Terminating

[\[SWS\\_EM\\_02245\]](#page-62-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-43-1) Process specific Environment Variables [\[SWS\\_EM\\_02247\]](#page-43-2) Machine specific Environment Variables [\[SWS\\_EM\\_02248\]](#page-43-3) Environment Variables precedence

[\[SWS\\_EM\\_02249\]](#page-43-4) Missing value from Environment Variable definition

[\[SWS\\_EM\\_02253\]](#page-60-0) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02255\]](#page-59-4) State transition - Process termination timeout reaction

[\[SWS\\_EM\\_02254\]](#page-53-3) Misconfigured Process - assigned to more than one Function Group

**Table B.13: Changed Traceables in R19-11**

5

160 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4

**Table B.14: Deleted Traceables in R19-11**

161 of 161 Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_01053] Execution State Running [SWS\_EM\_01061] Enter Safe State Behavior

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful [SWS\_EM\_02058] State Transition Timeout

<span id="page-160-0"></span>**B.5.4 Added Constraints in R19-11**

<span id="page-160-1"></span>**B.5.5 Changed Constraints in R19-11**

<span id="page-160-2"></span>**B.5.6 Deleted Constraints in R19-11**

none

none

none

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[SWS\_EM\_02252] State transition - Process termination timeout reporting [SWS\_EM\_02256] State transition - Process start-up timeout reaction

[SWS\_EM\_01070] Acknowledgement of termination request

[SWS\_EM\_01400] Execution Dependency resolution