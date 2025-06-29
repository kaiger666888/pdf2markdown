**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 133

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

Release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 721

Management

**Document Change History**

• Further refinement of State

platform

Processes

Core types

semantics

Execution

Actions

— AUTOSAR CONFIDENTIAL —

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

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Refinement of Deterministic

• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

• Resource limitation and deterministic

Management

execution

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

2017-10-27 17-10

2017-03-31 17-03

2 of 133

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

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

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

3 of 133

and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

this label.

provides.)

4 of 133

another vendor may omit the same item.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and abbreviations](#page-11-0) 12

[3 Related documentation](#page-14-1) 15

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other Functional Clusters](#page-17-0) 18

[6 Requirements traceability](#page-18-0) 19

[7 Functional specification](#page-21-0) 22

[3.1 Input documents & related standards and norms](#page-14-2) . . . . . . . . . . . . 15 [3.2 Further applicable specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Known Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[5.1 Protocol layer dependencies](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18

[6.1 Not applicable requirements](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21

[7.1 Functional Cluster Lifecyle](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Startup](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.2 Shutdown](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.3 Restart](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Technical Overview](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Application](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.2 Adaptive Application](#page-22-6) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3 Executable](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.4 Process](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.5 Execution Manifest](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.6 Machine Manifest](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.7 Manifest Format](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 Execution Management Responsibilities](#page-27-0) . . . . . . . . . . . . . . . . . 28 [7.4 Process Lifecycle Management](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.1 Execution State](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.2 Process States](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.3 Startup and Termination](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [7.4.3.1 Ordering](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.3.2 Arguments](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.3.3 Environment Variables](#page-34-0) . . . . . . . . . . . . . . . . . 35 [7.4.4 Startup Sequence](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4.4.1 Execution Dependency](#page-35-0) . . . . . . . . . . . . . . . . . 36

[7.5 State Management](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.5.1 Overview](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.5.2 Machine State](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 40

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[1.1 What is Execution Management?](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-9-2) . . . . . . . . . . . . 10

**Table of Contents**

5 of 133

[7.5.2.1 Startup](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.2.2 Shutdown](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.2.3 Restart](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.3 Function Group State](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.4 State Interaction](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.5 State Transition](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.6 Application Recovery Actions](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.1 Overview](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.2 Process State Information](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [7.6.2.1 Get Process States Information](#page-54-1) . . . . . . . . . . . . 55 [7.6.2.2 Process State Transition Event](#page-54-2) . . . . . . . . . . . . 55 [7.6.3 Recovery Actions](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6.3.1 Process Restart](#page-54-4) . . . . . . . . . . . . . . . . . . . . 55 [7.6.3.2 Enter Unrecoverable State](#page-54-5) . . . . . . . . . . . . . . . 55

[7.7 Deterministic Execution](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.7.1 Determinism](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.7.1.1 Time Determinism](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [7.7.1.2 Data Determinism](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 [7.7.1.3 Full Determinism](#page-57-2) . . . . . . . . . . . . . . . . . . . . 58 [7.7.2 Redundant Deterministic Execution](#page-58-0) . . . . . . . . . . . . . . 59 [7.7.3 Cyclic Deterministic Execution](#page-61-0) . . . . . . . . . . . . . . . . . 62 [7.7.3.1 Control of Cyclic Execution](#page-62-0) . . . . . . . . . . . . . . 63 [7.7.3.2 Worker Pool](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [7.7.3.3 Random Numbers](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [7.7.3.4 Time Stamps](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . 67 [7.7.3.5 Real-Time Resources](#page-67-0) . . . . . . . . . . . . . . . . . 68

[7.8 Resource Limitation](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.8.1 Resource Configuration](#page-71-1) . . . . . . . . . . . . . . . . . . . . . 72 [7.8.2 Resource Monitoring](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [7.8.3 Application-level Resource configuration](#page-74-0) . . . . . . . . . . . 75 [7.8.3.1 CPU Usage](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . 75 [7.8.3.2 Core Affinity](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . 75 [7.8.3.3 Scheduling](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . 76 [7.8.3.4 Memory Budget and Monitoring](#page-76-0) . . . . . . . . . . . . 77 [7.8.3.5 Working Folder](#page-77-0) . . . . . . . . . . . . . . . . . . . . . 78

[7.9 Fault Tolerance](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.9.1 Introduction](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.9.2 Scope](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.9.3 Threat Model](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.10 Security](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.10.1 Trusted Platform](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.10.1.1 Handling of failed authenticity checks](#page-82-0) . . . . . . . . . 83

[8 API specification](#page-84-0) 85

— AUTOSAR CONFIDENTIAL —

6 of 133

[8.1 Type Definitions](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.1.1 ExecutionState](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 85

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[8.1.2 ActivationReturnType](#page-84-3) . . . . . . . . . . . . . . . . . . . . . . 85 [8.1.3 ActivationTimeStampReturnType](#page-85-0) . . . . . . . . . . . . . . . . 86 [8.2 Class Definitions](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.2.1 ExecutionClient class](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . 86 [8.2.1.1 ExecutionClient::ExecutionClient](#page-86-0) . . . . . . . . . . . 87 [8.2.1.2 ExecutionClient::~ExecutionClient](#page-86-1) . . . . . . . . . . 87 [8.2.1.3 ExecutionClient::ReportExecutionState](#page-86-2) . . . . . . . . 87 [8.2.2 DeterministicClient class](#page-87-0) . . . . . . . . . . . . . . . . . . . . 88 [8.2.2.1 DeterministicClient::DeterministicClient](#page-87-1) . . . . . . . 88 [8.2.2.2 DeterministicClient::~DeterministicClient](#page-88-0) . . . . . . . 89 [8.2.2.3 DeterministicClient::WaitForNextActivation](#page-88-1) . . . . . . 89 [8.2.2.4 DeterministicClient::RunWorkerPool](#page-88-2) . . . . . . . . . 89 [8.2.2.5 DeterministicClient::GetRandom](#page-89-0) . . . . . . . . . . . 90 [8.2.2.6 DeterministicClient::GetActivationTime](#page-89-1) . . . . . . . . 90 [8.2.2.7 DeterministicClient::GetNextActivationTime](#page-90-0) . . . . . 91 [8.2.3 FunctionGroup class](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . 91 [8.2.3.1 FunctionGroup::Preconstruct](#page-91-0) . . . . . . . . . . . . . 92 [8.2.3.2 FunctionGroup::FunctionGroup](#page-91-1) . . . . . . . . . . . . 92 [8.2.3.3 FunctionGroup::~FunctionGroup](#page-92-0) . . . . . . . . . . . 93 [8.2.3.4 FunctionGroup::operator==](#page-92-1) . . . . . . . . . . . . . . 93 [8.2.3.5 FunctionGroup::operator!=](#page-93-0) . . . . . . . . . . . . . . . 94 [8.2.4 FunctionGroupState class](#page-93-1) . . . . . . . . . . . . . . . . . . . . 94 [8.2.4.1 FunctionGroupState::Preconstruct](#page-94-0) . . . . . . . . . . 95 [8.2.4.2 FunctionGroupState::FunctionGroupState](#page-94-1) . . . . . . 95 [8.2.4.3 FunctionGroupState::~FunctionGroupState](#page-95-0) . . . . . 96 [8.2.4.4 FunctionGroupState::operator==](#page-95-1) . . . . . . . . . . . 96 [8.2.4.5 FunctionGroupState::operator!=](#page-95-2) . . . . . . . . . . . . 96 [8.2.5 StateClient class](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.5.1 StateClient::StateClient](#page-96-1) . . . . . . . . . . . . . . . . 97 [8.2.5.2 StateClient::~StateClient](#page-97-0) . . . . . . . . . . . . . . . . 98 [8.2.5.3 StateClient::SetState](#page-97-1) . . . . . . . . . . . . . . . . . . 98 [8.2.5.4 StateClient::GetInitialMachineStateTransitionResult](#page-98-0) . 99

[8.3 Errors](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.3.1 Execution Management error codes](#page-100-1) . . . . . . . . . . . . . . 101 [8.3.2 ExecException type](#page-100-2) . . . . . . . . . . . . . . . . . . . . . . . 101 [8.3.2.1 ExecException::ExecException](#page-101-0) . . . . . . . . . . . . 102 [8.3.3 GetExecErrorDomain function](#page-101-1) . . . . . . . . . . . . . . . . . 102 [8.3.4 MakeErrorCode function](#page-101-2) . . . . . . . . . . . . . . . . . . . . 102 [8.3.5 ExecErrorDomain type](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [8.3.5.1 ExecErrorDomain::ExecErrorDomain](#page-102-1) . . . . . . . . . 103 [8.3.5.2 ExecErrorDomain::Name](#page-103-0) . . . . . . . . . . . . . . . 104 [8.3.5.3 ExecErrorDomain::Message](#page-103-1) . . . . . . . . . . . . . . 104 [8.3.5.4 ExecErrorDomain::ThrowAsException](#page-103-2) . . . . . . . . 104

[9 Service Interfaces](#page-105-0) 106

[A Mentioned Manifest Elements](#page-106-0) 107

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

7 of 133

[B Interfaces to other Functional Clusters \(informative\)](#page-113-0) 114

[C History of Constraints and Specification Items](#page-116-0) 117

[to AUTOSAR Release 17-10](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . 117 [C.1.1 Added Traceables in 17-10](#page-116-2) . . . . . . . . . . . . . . . . . . . 117 [C.1.2 Changed Traceables in 17-10](#page-117-0) . . . . . . . . . . . . . . . . . . 118 [C.1.3 Deleted Traceables in 17-10](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [C.1.4 Added Constraints in 17-10](#page-119-1) . . . . . . . . . . . . . . . . . . . 120 [C.1.5 Changed Constraints in 17-10](#page-119-2) . . . . . . . . . . . . . . . . . 120 [C.1.6 Deleted Constraints in 17-10](#page-119-3) . . . . . . . . . . . . . . . . . . 120

[to AUTOSAR Release 18-03](#page-119-4) . . . . . . . . . . . . . . . . . . . . . . . . 120 [C.2.1 Added Traceables in 18-03](#page-119-5) . . . . . . . . . . . . . . . . . . . 120 [C.2.2 Changed Traceables in 18-03](#page-121-0) . . . . . . . . . . . . . . . . . . 122 [C.2.3 Deleted Traceables in 18-03](#page-122-0) . . . . . . . . . . . . . . . . . . 123 [C.2.4 Added Constraints in 18-03](#page-123-0) . . . . . . . . . . . . . . . . . . . 124 [C.2.5 Changed Constraints in 18-03](#page-123-1) . . . . . . . . . . . . . . . . . 124 [C.2.6 Deleted Constraints in 18-03](#page-123-2) . . . . . . . . . . . . . . . . . . 124

[to AUTOSAR Release 18-10](#page-123-3) . . . . . . . . . . . . . . . . . . . . . . . . 124 [C.3.1 Added Traceables in 18-10](#page-123-4) . . . . . . . . . . . . . . . . . . . 124 [C.3.2 Changed Traceables in 18-10](#page-124-0) . . . . . . . . . . . . . . . . . . 125 [C.3.3 Deleted Traceables in 18-10](#page-125-0) . . . . . . . . . . . . . . . . . . 126 [C.3.4 Added Constraints in 18-10](#page-125-1) . . . . . . . . . . . . . . . . . . . 126 [C.3.5 Changed Constraints in 18-10](#page-125-2) . . . . . . . . . . . . . . . . . 126 [C.3.6 Deleted Constraints in 18-10](#page-125-3) . . . . . . . . . . . . . . . . . . 126

[to AUTOSAR Release 19-03](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . 127 [C.4.1 Added Traceables in R19-03](#page-126-1) . . . . . . . . . . . . . . . . . . 127 [C.4.2 Changed Traceables in R19-03](#page-126-2) . . . . . . . . . . . . . . . . . 127 [C.4.3 Deleted Traceables in R19-03](#page-127-0) . . . . . . . . . . . . . . . . . 128 [C.4.4 Added Constraints in R19-03](#page-127-1) . . . . . . . . . . . . . . . . . . 128 [C.4.5 Changed Constraints in R19-03](#page-127-2) . . . . . . . . . . . . . . . . 128 [C.4.6 Deleted Constraints in R19-03](#page-127-3) . . . . . . . . . . . . . . . . . 128

[to AUTOSAR Release 19-11](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . 129 [C.5.1 Added Traceables in R19-11](#page-128-1) . . . . . . . . . . . . . . . . . . 129 [C.5.2 Changed Traceables in R19-11](#page-129-0) . . . . . . . . . . . . . . . . . 130 [C.5.3 Deleted Traceables in R19-11](#page-132-0) . . . . . . . . . . . . . . . . . 133 [C.5.4 Added Constraints in R19-11](#page-132-1) . . . . . . . . . . . . . . . . . . 133

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[C.1 Constraint and Specification Item History of this document according](#page-116-1)

[C.2 Constraint and Specification Item History of this document according](#page-119-4)

[C.3 Constraint and Specification Item History of this document according](#page-123-3)

[C.4 Constraint and Specification Item History of this document according](#page-126-0)

[C.5 Constraint and Specification Item History of this document according](#page-128-0)

— AUTOSAR CONFIDENTIAL —

8 of 133

[B.1 Overview](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [B.2 Interface Tables](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [B.2.1 Get Process States Information](#page-114-1) . . . . . . . . . . . . . . . . 115 [B.2.2 Enter Unrecoverable State Request](#page-115-0) . . . . . . . . . . . . . . 116 [B.2.3 Process Restart Request](#page-115-1) . . . . . . . . . . . . . . . . . . . . 116

[C.5.5 Changed Constraints in R19-11](#page-132-2) . . . . . . . . . . . . . . . . 133 [C.5.6 Deleted Constraints in R19-11](#page-132-3) . . . . . . . . . . . . . . . . . 133

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

9 of 133

<span id="page-9-0"></span>**1 Introduction and functional overview**

tional cluster within the [Adaptive Platform Foundation](#page-13-0).

[System](#page-12-0) to perform run-time scheduling of [Applications](#page-11-2).

<span id="page-9-1"></span>**1.1 What is Execution Management?**

[AUTOSAR Adaptive Platform](#page-13-1) [Machines](#page-13-4).

[AUTOSAR Adaptive Platform](#page-13-1).

started.

10 of 133

This document is the software specification of the [Execution Management](#page-11-1) func-

[Execution Management](#page-11-1) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of [Appli](#page-11-2)[cations](#page-11-2). [Execution Management](#page-11-1) works with, and configures, the [Operating](#page-12-0)

Chapter [7](#page-21-0) describes how [Execution Management](#page-11-1) concepts are realized within the

Chapter [8](#page-84-0) documents the [Execution Management](#page-11-1) Application Programming Inter-

[Execution Management](#page-11-1) is the functional cluster within the [Adaptive Platform](#page-13-0) [Foundation](#page-13-0) that is responsible for platform initialization and the startup and shutdown of [Adaptive Applications](#page-13-2). It performs these tasks using information contained within one or more [Manifest](#page-13-3) files such as when and how [Executables](#page-11-3) should be

The [Execution Management](#page-11-1) functional cluster is part of the [AUTOSAR Adaptive](#page-13-1) [Platform](#page-13-1). However, the [AUTOSAR Adaptive Platform](#page-13-1) is usually not exclusively used within a single AUTOSAR System as the vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform*. The System design for the entire vehicle will therefore cover both *AUTOSAR Classic Platform* ECUs as well as

The set of programming interfaces to the [Adaptive Applications](#page-13-2) is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include those of [Execution Management](#page-11-1) specified in Chapter [8.](#page-84-0) Note that interfaces which are exclusively accessed within the [AUTOSAR Adaptive Platform](#page-13-1) are defined as inter-functional cluster (IFC) interfaces (see Appendix [B\)](#page-113-0), which are not part of ARA.

[Execution Management](#page-11-1), in common with other [Applications](#page-11-2) is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-11-1) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and user-level [Applications](#page-11-2). The launching order is derived by [Execution Management](#page-11-1) according to the specification defined in this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

document to ensure proper startup of the [AUTOSAR Adaptive Platform](#page-13-1).

<span id="page-9-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

face (*API*). Inter-functional cluster (IFC) interfaces are described in Appendix [B.](#page-113-0)

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-12-1) functional cluster [\[2\]](#page-14-3) of the [Adaptive Platform](#page-13-0) [Foundation](#page-13-0). In order to use the Adaptive AUTOSAR Services, the functional clusters in the [Adaptive Platform Foundation](#page-13-0) must be properly initialized beforehand. Please refer to the respective specifications regarding more information on [Communi-](#page-12-1)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cation Management](#page-12-1).

11 of 133

An implementation that resolves a set of coherent functional requirements and is the result of functional development. An [Ap](#page-11-2)[plication](#page-11-2) is the unit of delivery for [Machine](#page-13-4) specific configu-

Part of an [Application](#page-11-2). It consists of executable code (with exactly one entry point) created at integation time that can be deployed and installed on a [Machine](#page-13-4). An [Application](#page-11-2) may consist of one or more [Executables](#page-11-3), each of which can be de-

A [Process](#page-11-4) is an instance of an [Executable](#page-11-3) to be executed on a [Machine](#page-13-4) and has a 1:1 association with the ARXML/Meta-Model element with the same name. This document also uses the term process (without a capital "P") to refer to the OS con-

**Attention:** [Process](#page-11-4) **!=** process. Hence each [Process](#page-11-4) has at some time a related process but a process may not always have

A type of [Process](#page-11-4) with an associated [Executable](#page-11-3) where [re](#page-108-0)[portingBehavior](#page-108-0) is omitted ([TPS\_MANI\_01279]) or set to [reportsExecutionState](#page-108-1). Such a [Process](#page-11-4) is expected to

A type of [Process](#page-11-4) with an associated [Executable](#page-11-3) where [re](#page-108-0)[portingBehavior](#page-108-0) set to [doesNotReportExecutionState](#page-108-2). Such a [Process](#page-11-4) is **not** expected to report its Execution State to

A type of [Process](#page-11-4) that self initiate termination procedure, please note that for a standard [Process](#page-11-4) this procedure is initiated by

ured to define a sequence for starting and terminating them.

[tive Platform](#page-13-1) and the [Applications](#page-11-2).

are active on the platform at any given time.

The element of the [AUTOSAR Adaptive Platform](#page-13-1) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-13-1)

The element of [AUTOSAR Adaptive Platform](#page-13-1) defining modes of operation. It allows flexible definition of functions which

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

report its Execution State to [Execution Management](#page-11-1).

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

indicated by ' ' in the requirement text.

<span id="page-11-2"></span>Application

<span id="page-11-3"></span>Executable

<span id="page-11-4"></span>Process

<span id="page-11-7"></span>Reporting Process

<span id="page-11-8"></span>Non-reporting Process

<span id="page-11-9"></span>Self-terminating Process

<span id="page-11-1"></span>Execution Management

<span id="page-11-5"></span>State Management

12 of 133

**Term Description**

All technical terms used throughout this document – except the ones listed here – can

Certain requirements necessitate the specification of mandatory whitespace. This is

be found in the official [\[3\]](#page-14-4) AUTOSAR Glossary or [\[4\]](#page-14-5) TPS Manifest Specification.

ration and integration.

ployed to different [Machines](#page-13-4).

cept of a running process.

[Execution Management](#page-11-1).

<span id="page-11-6"></span>[Execution Management](#page-11-1). Execution Dependency Dependencies between [Executable](#page-11-3) instances can be config-

— AUTOSAR CONFIDENTIAL —

a related [Process](#page-11-4).

A [Function Group](#page-12-2) is a set of coherent [Processes](#page-11-4), which need to be controlled consistently. Depending on the state of the [Function Group](#page-12-2), [Processes](#page-11-4) are started or terminated. [Processes](#page-11-4) can belong to more than one [Function Group](#page-12-3)

"MachineState" is a [Function Group](#page-12-2) with a predefined name, which is mainly used to control [Machine](#page-13-4) lifecycle and [Processes](#page-11-4) of platform level [Applications](#page-11-2). Other [Function](#page-12-2) [Groups](#page-12-2) are sort of general purpose tools used (for example) to

The state of a [Function Group](#page-12-2) (except "MachineState"). It defines a set of active [Applications](#page-11-2) for any certain situation. The set of [Function Groups](#page-12-2) and their states is machine specific and is deployed as part of the [Machine Manifest](#page-12-4).

[State](#page-12-3) (but at exactly one [Function Group](#page-12-2)).

control [Processes](#page-11-4) of user level [Applications](#page-11-2).

predefined states (Startup/Shutdown/Restart).

are reproducible, assuming a given initial internal state.

[Process](#page-11-4), i.e. started instance of that [Executable](#page-11-3).

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-13-2) running in the group.

signed to a specific [Executable](#page-11-3) or [Process](#page-11-4).

[Manifest](#page-13-3) file to configure execution of an [Adaptive Appli](#page-13-2)[cation](#page-13-2). An [Execution Manifest](#page-12-5) is created at integration time and deployed onto a [Machine](#page-13-4) together with the [Exe](#page-11-3)[cutable](#page-11-3) to which it is attached. It supports the integration of the [Executable](#page-11-3) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-13-3) file to configure a [Machine](#page-13-4). The [Machine Man](#page-12-4)[ifest](#page-12-4) holds all configuration information which cannot be as-

[Adaptive Application](#page-13-2) interface to [Execution Manage](#page-11-1)[ment](#page-11-1) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

[State Management](#page-11-5) interface to [Execution Management](#page-11-1) to support [Function Group State](#page-12-3) and [Machine State](#page-12-6) man-

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-12-6"></span>Machine State The state of [Function Group](#page-12-2) "MachineState" with some

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

<span id="page-12-1"></span>Communication Management <sup>A</sup> [Functional Cluster](#page-13-5) within the [Adaptive Platform](#page-13-0)

<span id="page-12-0"></span>Operating System Software responsible for managing [Processes](#page-11-4) on a [Machine](#page-13-4)

<span id="page-12-10"></span>ResourceGroup Configuration element to enable restrictions on resources uses

ExecutionClient [Adaptive Application](#page-13-2) interface to [Execution Manage-](#page-11-1)

<span id="page-12-9"></span>Platform Health Management <sup>A</sup> [Functional Cluster](#page-13-5) within the [Adaptive Platform](#page-13-0)

<span id="page-12-12"></span>Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-13-2)[cation](#page-13-2) error recovery.

<span id="page-12-7"></span>Service Instance Manifest [Manifest](#page-13-3) file to configure [Service](#page-13-6) usage of an [Adaptive](#page-13-2)

— AUTOSAR CONFIDENTIAL —

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[ment](#page-11-1).

agement.

<span id="page-12-8"></span>Process State Lifecycle state of a [Process](#page-11-4)

[Foundation](#page-13-0)

[Application](#page-13-2).

[Foundation](#page-13-0)

<span id="page-12-2"></span>Function Group

<span id="page-12-3"></span>Function Group State

<span id="page-12-5"></span>Execution Manifest

<span id="page-12-4"></span>Machine Manifest

<span id="page-12-13"></span>DeterministicClient

<span id="page-12-11"></span>StateClient

13 of 133

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[3\]](#page-14-4) AUTOSAR Glossary or [\[4\]](#page-14-5) TPS Manifest Specification – they are repeated here for

<span id="page-13-9"></span><span id="page-13-8"></span>**Table 2.2: Glossary-defined Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-13-7"></span>Trusted Platform

tracing purposes.

14 of 133

**Term Description**

<span id="page-13-10"></span><span id="page-13-6"></span><span id="page-13-5"></span><span id="page-13-4"></span><span id="page-13-3"></span><span id="page-13-2"></span><span id="page-13-1"></span><span id="page-13-0"></span>Adaptive Application see [\[3\]](#page-14-4) AUTOSAR Glossary Application see [\[3\]](#page-14-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[3\]](#page-14-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[3\]](#page-14-4) AUTOSAR Glossary Adaptive Platform Services see [\[3\]](#page-14-4) AUTOSAR Glossary Manifest see [\[3\]](#page-14-4) AUTOSAR Glossary Executable see [\[3\]](#page-14-4) AUTOSAR Glossary Functional Cluster see [\[3\]](#page-14-4) AUTOSAR Glossary Machine see [\[3\]](#page-14-4) AUTOSAR Glossary Service see [\[3\]](#page-14-4) AUTOSAR Glossary Service Interface see [\[3\]](#page-14-4) AUTOSAR Glossary Service Discovery see [\[3\]](#page-14-4) AUTOSAR Glossary

<span id="page-14-1"></span>**3 Related documentation**

http://www.ietf.org/rfc/rfc2119.txt

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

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

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-14-5"></span>[4] Specification of Manifest

<span id="page-14-3"></span>[2] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-14-6"></span>[5] General Specification of Adaptive Platform

<span id="page-14-7"></span>[6] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

<span id="page-14-8"></span>[7] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-14-10"></span>[9] Specification of Platform Health Management for Adaptive Platform

AUTOSAR\_SWS\_CommunicationManagement

[agement](#page-11-1) are:

<span id="page-14-4"></span>[3] Glossary

15 of 133

<span id="page-14-2"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-0"></span>[1] Key words for use in RFCs to Indicate Requirement Levels

The main documents that serve as input for the specification of the [Execution Man-](#page-11-1)

<span id="page-15-1"></span>[15] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-15-0"></span>**3.2 Further applicable specification**

16 of 133

AUTOSAR provides a general specification [\[5\]](#page-14-6) which is also applicable for [Execution](#page-11-1) [Management](#page-11-1). The specification SWS General shall be considered as additional and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

required specification for implementation of [Execution Management](#page-11-1).

<span id="page-16-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of [Execution Management](#page-11-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-13-1) with the intent to provide an indication how [Execution Management](#page-11-1) within the context of the [AUTOSAR Adaptive](#page-13-1)

The following functionality is mentioned within this document but is not fully specified

**Section [7.8](#page-71-0) Resource Limitation and Section [7.9](#page-78-0) Fault Tolerance** – these sec-

Section [6.1](#page-20-0) details requirements from [Execution Management](#page-11-1) Requirement Specification [\[6\]](#page-14-7) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-11-1) will evolve in future re-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tions have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal requirements in

<span id="page-16-1"></span>**4.1 Known Limitations**

the next release.

in this release:

17 of 133

[Platform](#page-13-1) will evolve in future releases.

leases of the [AUTOSAR Adaptive Platform](#page-13-1).

inclusion in a future release of this document.

<span id="page-17-0"></span>**5 Dependencies to other Functional Clusters**

scheduling parameters or to execute an [Application](#page-11-2).

[Management](#page-11-1) for notifying a state change of a [Process](#page-11-4).

sistency is used to access persistent storage.

<span id="page-17-1"></span>**5.1 Protocol layer dependencies**

None.

18 of 133

[Execution Management](#page-11-1) is dependent on the Operating System Interface [\[7\]](#page-14-8). The OSI is used to control specific aspects of [Application](#page-11-2) execution, for example, to set

[Execution Management](#page-11-1) may dependent on the Operating System beyond the Operating System Interface [\[7\]](#page-14-8), e.g to control the core affinity of processes (refer [7.8.3.2\)](#page-74-2).

[Execution Management](#page-11-1) is dependent on the Persistency [\[8\]](#page-14-9) functional cluster. Per-

[Execution Management](#page-11-1) is dependent on the Platform Health Management [\[9\]](#page-14-10) functional cluster. The Platform Health Management Interfaces are used by [Execution](#page-11-1)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02287\]](#page-103-3) [\[SWS\\_EM\\_02288\]](#page-103-4) [\[SWS\\_EM\\_02289\]](#page-103-5) [\[SWS\\_EM\\_02290\]](#page-101-4)

[\[SWS\\_EM\\_02289\]](#page-103-5) [\[SWS\\_EM\\_02291\]](#page-101-5)

[\[SWS\\_EM\\_02246\]](#page-34-2) [\[SWS\\_EM\\_02247\]](#page-34-3) [\[SWS\\_EM\\_02248\]](#page-34-4) [\[SWS\\_EM\\_02249\]](#page-34-5) [\[SWS\\_EM\\_02281\]](#page-100-3) [\[SWS\\_EM\\_02282\]](#page-100-4) [\[SWS\\_EM\\_02283\]](#page-101-3) [\[SWS\\_EM\\_02284\]](#page-102-3) [\[SWS\\_EM\\_02286\]](#page-102-2) [\[SWS\\_EM\\_02287\]](#page-103-3) [\[SWS\\_EM\\_02288\]](#page-103-4) [\[SWS\\_EM\\_02289\]](#page-103-5) [\[SWS\\_EM\\_02290\]](#page-101-4) [\[SWS\\_EM\\_02291\]](#page-101-5)

[\[SWS\\_EM\\_02283\]](#page-101-3) [\[SWS\\_EM\\_02286\]](#page-102-2) [\[SWS\\_EM\\_02287\]](#page-103-3) [\[SWS\\_EM\\_02288\]](#page-103-4) [\[SWS\\_EM\\_02290\]](#page-101-4) [\[SWS\\_EM\\_02291\]](#page-101-5)

[\[SWS\\_EM\\_01014\]](#page-75-1) [\[SWS\\_EM\\_01015\]](#page-75-2) [\[SWS\\_EM\\_01041\]](#page-75-3) [\[SWS\\_EM\\_01042\]](#page-75-4)

[\[SWS\\_EM\\_02102\]](#page-73-1) [\[SWS\\_EM\\_02103\]](#page-73-2) [\[SWS\\_EM\\_02106\]](#page-76-1) [\[SWS\\_EM\\_02107\]](#page-76-2) [\[SWS\\_EM\\_02108\]](#page-77-1) [\[SWS\\_EM\\_02109\]](#page-77-2)

[\[SWS\\_EM\\_01030\]](#page-27-1) [\[SWS\\_EM\\_01033\]](#page-45-0)

[\[SWS\\_EM\\_01012\]](#page-32-1) [\[SWS\\_EM\\_01072\]](#page-33-0) [\[SWS\\_EM\\_01073\]](#page-33-1) [\[SWS\\_EM\\_01074\]](#page-33-2) [\[SWS\\_EM\\_01075\]](#page-33-3) [\[SWS\\_EM\\_01076\]](#page-33-4) [\[SWS\\_EM\\_01077\]](#page-33-5) [\[SWS\\_EM\\_02246\]](#page-34-2) [\[SWS\\_EM\\_02247\]](#page-34-3) [\[SWS\\_EM\\_02248\]](#page-34-4)

[\[SWS\\_EM\\_01404\]](#page-30-1) [\[SWS\\_EM\\_01405\]](#page-30-2)

[\[SWS\\_EM\\_02291\]](#page-101-5)

[\[SWS\\_EM\\_02284\]](#page-102-3)

[\[SWS\\_EM\\_02284\]](#page-102-3)

[\[SWS\\_EM\\_NA\]](#page-20-1)

[\[SWS\\_EM\\_01043\]](#page-75-5)

[\[SWS\\_EM\\_02104\]](#page-74-3)

[\[SWS\\_EM\\_02249\]](#page-34-5)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-18-0"></span>**6 Requirements traceability**

<span id="page-18-7"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-18-3"></span>**[RS\_AP\_00132]** noexcept behavior of API

functions

<span id="page-18-8"></span>**[RS\_EM\_00002]** [Execution Management](#page-11-1) shall

<span id="page-18-9"></span>**[RS\_EM\_00005]** [Execution Management](#page-11-1) shall

<span id="page-18-10"></span>**[RS\_EM\_00008]** [Execution Management](#page-11-1) shall

<span id="page-18-4"></span>**[RS\_EM\_00009]** [Execution Management](#page-11-1) shall

<span id="page-18-6"></span>**[RS\_EM\_00010]** [Execution Management](#page-11-1) shall

<span id="page-18-5"></span>**[RS\_EM\_00011]** [Execution Management](#page-11-1) shall

19 of 133

[Executables](#page-11-3).

environment.

The following tables reference the requirements specified in [\[6\]](#page-14-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-18-13"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_EM\\_02283\]](#page-101-3) [\[SWS\\_EM\\_02286\]](#page-102-2)

<span id="page-18-14"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_EM\\_02283\]](#page-101-3) [\[SWS\\_EM\\_02288\]](#page-103-4)

<span id="page-18-11"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_EM\\_02281\]](#page-100-3) [\[SWS\\_EM\\_02282\]](#page-100-4)

<span id="page-18-12"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_EM\\_02281\]](#page-100-3) [\[SWS\\_EM\\_02282\]](#page-100-4)

ment this means that this requirement is not fulfilled by this document.

<span id="page-18-1"></span>**Requirement Description Satisfied by [RS\_AP\_00115]** Namespaces. [\[SWS\\_EM\\_NA\]](#page-20-1)

<span id="page-18-2"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_EM\\_NA\]](#page-20-1)

<span id="page-18-15"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_EM\\_02292\]](#page-103-6)

shall represent a rich and modern programming

set-up one process for the execution of each [Process](#page-11-4).

support the configuration of OS resource budgets for [Process](#page-11-4) and groups of [Processes](#page-11-4).

support the binding of all threads of a given Process to a specified

set of processor cores.

ensure it is the sole entity starting [Processes](#page-11-4).

support multiple instances of

support self-initiated graceful shutdown of [Processes](#page-11-4).

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_EM\\_01016\]](#page-54-6) [\[SWS\\_EM\\_01062\]](#page-54-7) [\[SWS\\_EM\\_01063\]](#page-54-8) [\[SWS\\_EM\\_01064\]](#page-54-9) [\[SWS\\_EM\\_02076\]](#page-54-10) [\[SWS\\_EM\\_02077\]](#page-54-11) [\[SWS\\_EM\\_02257\]](#page-53-2) [\[SWS\\_EM\\_02261\]](#page-54-12)

[\[SWS\\_EM\\_02299\]](#page-80-2) [\[SWS\\_EM\\_02300\]](#page-80-3) [\[SWS\\_EM\\_02301\]](#page-80-4) [\[SWS\\_EM\\_02302\]](#page-80-5) [\[SWS\\_EM\\_02303\]](#page-80-6) [\[SWS\\_EM\\_02304\]](#page-80-7) [\[SWS\\_EM\\_02305\]](#page-82-1) [\[SWS\\_EM\\_02306\]](#page-82-2) [\[SWS\\_EM\\_02307\]](#page-83-0) [\[SWS\\_EM\\_02308\]](#page-83-1) [\[SWS\\_EM\\_02309\]](#page-83-2) [\[SWS\\_EM\\_NA\]](#page-20-1)

[\[SWS\\_EM\\_01301\]](#page-62-1) [\[SWS\\_EM\\_01302\]](#page-62-2) [\[SWS\\_EM\\_01303\]](#page-63-0) [\[SWS\\_EM\\_01304\]](#page-63-1) [\[SWS\\_EM\\_01351\]](#page-63-2) [\[SWS\\_EM\\_01352\]](#page-63-3) [\[SWS\\_EM\\_01353\]](#page-64-1) [\[SWS\\_EM\\_02201\]](#page-84-4) [\[SWS\\_EM\\_02210\]](#page-87-2) [\[SWS\\_EM\\_02211\]](#page-87-3) [\[SWS\\_EM\\_02215\]](#page-88-3) [\[SWS\\_EM\\_02216\]](#page-88-4)

[\[SWS\\_EM\\_01305\]](#page-64-2) [\[SWS\\_EM\\_01306\]](#page-64-3) [\[SWS\\_EM\\_01308\]](#page-66-2) [\[SWS\\_EM\\_01310\]](#page-66-3) [\[SWS\\_EM\\_01311\]](#page-67-1) [\[SWS\\_EM\\_01312\]](#page-67-2) [\[SWS\\_EM\\_01313\]](#page-67-3) [\[SWS\\_EM\\_02202\]](#page-85-3) [\[SWS\\_EM\\_02211\]](#page-87-3) [\[SWS\\_EM\\_02215\]](#page-88-3) [\[SWS\\_EM\\_02220\]](#page-88-5) [\[SWS\\_EM\\_02225\]](#page-89-2) [\[SWS\\_EM\\_02230\]](#page-89-3) [\[SWS\\_EM\\_02235\]](#page-90-2)

[\[SWS\\_EM\\_01000\]](#page-34-6) [\[SWS\\_EM\\_01001\]](#page-38-0) [\[SWS\\_EM\\_01050\]](#page-31-2) [\[SWS\\_EM\\_01051\]](#page-32-2)

[\[SWS\\_EM\\_01013\]](#page-45-1) [\[SWS\\_EM\\_01023\]](#page-41-1) [\[SWS\\_EM\\_01024\]](#page-42-1) [\[SWS\\_EM\\_01025\]](#page-43-2) [\[SWS\\_EM\\_01032\]](#page-40-0) [\[SWS\\_EM\\_01033\]](#page-45-0) [\[SWS\\_EM\\_01060\]](#page-49-0) [\[SWS\\_EM\\_01065\]](#page-50-0) [\[SWS\\_EM\\_01066\]](#page-50-1) [\[SWS\\_EM\\_01067\]](#page-52-0) [\[SWS\\_EM\\_01107\]](#page-45-2) [\[SWS\\_EM\\_01109\]](#page-45-3) [\[SWS\\_EM\\_01110\]](#page-45-4) [\[SWS\\_EM\\_02241\]](#page-41-2) [\[SWS\\_EM\\_02242\]](#page-41-3) [\[SWS\\_EM\\_02245\]](#page-51-0) [\[SWS\\_EM\\_02250\]](#page-41-4) [\[SWS\\_EM\\_02251\]](#page-49-1) [\[SWS\\_EM\\_02253\]](#page-50-2) [\[SWS\\_EM\\_02254\]](#page-45-5) [\[SWS\\_EM\\_02255\]](#page-50-3) [\[SWS\\_EM\\_02258\]](#page-50-4) [\[SWS\\_EM\\_02259\]](#page-51-1) [\[SWS\\_EM\\_02260\]](#page-51-2)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02262\]](#page-54-13)

[\[SWS\\_EM\\_NA\]](#page-20-1)

[\[SWS\\_EM\\_NA\]](#page-20-1)

**Requirement Description Satisfied by**

support configurable recovery

support a Trusted Platform.

perform [Machine](#page-13-4)-wide coordination of [Processes](#page-11-4).

provide APIs to the [Process](#page-11-4) for configuring external trigger conditions for its activities.

provide APIs to the [Process](#page-11-4) for configuring cyclic triggering of its

provide APIs to the [Process](#page-11-4) to support deterministic redundant execution of [Processes](#page-11-4).

support the ordered startup and shutdown of [Processes](#page-11-4).

support [State Management](#page-11-5)

— AUTOSAR CONFIDENTIAL —

<span id="page-19-5"></span>**[RS\_EM\_00013]** [Execution Management](#page-11-1) shall

actions.

<span id="page-19-0"></span>**[RS\_EM\_00014]** [Execution Management](#page-11-1) shall

<span id="page-19-1"></span>**[RS\_EM\_00050]** [Execution Management](#page-11-1) shall

<span id="page-19-2"></span>**[RS\_EM\_00051]** [Execution Management](#page-11-1) shall

<span id="page-19-6"></span>**[RS\_EM\_00052]** [Execution Management](#page-11-1) shall

activities.

<span id="page-19-7"></span>**[RS\_EM\_00053]** [Execution Management](#page-11-1) shall

<span id="page-19-3"></span>**[RS\_EM\_00100]** [Execution Management](#page-11-1) shall

<span id="page-19-4"></span>**[RS\_EM\_00101]** [Execution Management](#page-11-1) shall

20 of 133

functionality.

[\[SWS\\_EM\\_02263\]](#page-90-3) [\[SWS\\_EM\\_02264\]](#page-91-2) [\[SWS\\_EM\\_02265\]](#page-91-3) [\[SWS\\_EM\\_02266\]](#page-92-2) [\[SWS\\_EM\\_02267\]](#page-92-3) [\[SWS\\_EM\\_02268\]](#page-93-2) [\[SWS\\_EM\\_02269\]](#page-93-3) [\[SWS\\_EM\\_02270\]](#page-94-2) [\[SWS\\_EM\\_02271\]](#page-94-3) [\[SWS\\_EM\\_02272\]](#page-95-3) [\[SWS\\_EM\\_02273\]](#page-95-4) [\[SWS\\_EM\\_02274\]](#page-95-5) [\[SWS\\_EM\\_02275\]](#page-96-2) [\[SWS\\_EM\\_02276\]](#page-96-3) [\[SWS\\_EM\\_02277\]](#page-97-2) [\[SWS\\_EM\\_02278\]](#page-97-3) [\[SWS\\_EM\\_02279\]](#page-98-1) [\[SWS\\_EM\\_02297\]](#page-52-1)

[\[SWS\\_EM\\_01002\]](#page-30-3) [\[SWS\\_EM\\_01003\]](#page-30-4) [\[SWS\\_EM\\_01004\]](#page-30-5) [\[SWS\\_EM\\_01006\]](#page-30-6) [\[SWS\\_EM\\_01055\]](#page-28-2) [\[SWS\\_EM\\_01071\]](#page-28-3) [\[SWS\\_EM\\_01401\]](#page-30-7) [\[SWS\\_EM\\_01402\]](#page-29-0) [\[SWS\\_EM\\_01403\]](#page-29-1) [\[SWS\\_EM\\_01404\]](#page-30-1) [\[SWS\\_EM\\_01405\]](#page-30-2) [\[SWS\\_EM\\_02000\]](#page-84-5) [\[SWS\\_EM\\_02001\]](#page-85-4) [\[SWS\\_EM\\_02002\]](#page-86-3) [\[SWS\\_EM\\_02003\]](#page-86-4) [\[SWS\\_EM\\_02030\]](#page-86-5) [\[SWS\\_EM\\_02243\]](#page-29-2) [\[SWS\\_EM\\_02244\]](#page-29-3)

[\[SWS\\_EM\\_02298\]](#page-98-2)

[\[SWS\\_EM\\_NA\]](#page-20-1)

**Requirement Description Satisfied by**

support [Process](#page-11-4) lifecycle

<span id="page-20-4"></span>**[RS\_EM\_00103]** [Execution Management](#page-11-1) shall

<span id="page-20-2"></span>**[RS\_EM\_00111]** [Execution Management](#page-11-1) shall

runtime.

<span id="page-20-0"></span>**6.1 Not applicable requirements**

21 of 133

assist identification of

[Processes](#page-11-4) during [Machine](#page-13-4)

<span id="page-20-3"></span>**[RS\_EM\_NA]** [\[SWS\\_EM\\_NA\]](#page-20-1)

<span id="page-20-1"></span>**[SWS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_EM\\_00014,](#page-19-0) [RS\\_EM\\_00050,](#page-19-1) [RS\\_EM\\_00051,](#page-19-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[RS\\_AP\\_00115,](#page-18-1) [RS\\_AP\\_00124,](#page-18-2) [RS\\_AP\\_00132,](#page-18-3) [RS\\_EM\\_00111,](#page-20-2) [RS\\_EM\\_NA\)](#page-20-3)*

management.

<span id="page-21-0"></span>**7 Functional specification**

including the start of [Applications](#page-11-2).

will always produce the same output.

realized within [Execution Management](#page-11-1).

and authenticity of [Applications](#page-11-2).

transitions and startup / shutdown sequences.

[Applications](#page-11-2).

[Process](#page-11-4).

management.

[tion](#page-11-2).

22 of 133

during integration.

[Execution Management](#page-11-1) is a functional cluster contained in the [Adaptive Plat](#page-13-0)[form Foundation](#page-13-0). [Execution Management](#page-11-1) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-11-1) works in conjunction with the Operating System. In particular, [Execution Management](#page-11-1) is responsible for configuring the Operating System to

• Section [7.2](#page-22-4) presents an introduction to key terms within [Execution Manage](#page-11-1)[ment](#page-11-1) focusing on the relationship between [Application](#page-11-2), [Executable](#page-11-3), and

• Section [7.3](#page-27-0) covers the core [Execution Management](#page-11-1) run-time responsibilities

• Section [7.4](#page-28-0) describes the lifecycle of [Applications](#page-11-2) including [Process](#page-11-4) state

• Section [7.5](#page-39-0) covers several topics related to State Management within [Execu](#page-11-1)[tion Management](#page-11-1) including execution, [Machine](#page-13-4) and [Function Group](#page-12-2) state

• Section [7.6](#page-53-0) describes how [Application](#page-11-2) error recovery actions are specified

• Section [7.7](#page-56-0) documents support provided by [Execution Management](#page-11-1) *Deterministic* execution such that given the same input and internal state, a calculation

• Section [7.8](#page-71-0) describes how [Execution Management](#page-11-1) supports resource management including the limitation of usage of CPU and memory by an [Applica-](#page-11-2)

• Section [7.9](#page-78-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

• Section [7.10](#page-80-0) covers the topic of [Trusted Platform](#page-13-7), i.e. ensuring the integrity

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of [Applications](#page-11-2).

This chapter describes the functional behavior of [Execution Management](#page-11-1).

<span id="page-22-0"></span>**7.1 Functional Cluster Lifecyle**

<span id="page-22-1"></span>**7.1.1 Startup**

See Section [7.5.2.1.](#page-41-0)

<span id="page-22-2"></span>**7.1.2 Shutdown**

<span id="page-22-3"></span>**7.1.3 Restart**

See Section [7.5.2.2.](#page-42-0)

See Section [7.5.2.3.](#page-43-0)

<span id="page-22-5"></span>**7.2.1 Application**

test cases, etc.).

<span id="page-22-4"></span>**7.2 Technical Overview**

[Executable](#page-11-3), and [Process](#page-11-4).

This chapter presents a short summary of the relationship between [Application](#page-11-2),

[Applications](#page-11-2) are developed to resolve a set of coherent functional requirements. An [Application](#page-11-2) consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration and execution (e.g. a formal model description based on the AUTOSAR meta model,

[Application](#page-11-2) [Executables](#page-11-3) can be located on user level above the middleware or can implement functional clusters of the [AUTOSAR Adaptive Platform](#page-13-1) (located on

In general, an [Application](#page-11-2), whether user-level or platform-level, is treated the same by [Execution Management](#page-11-1) and can use all mechanisms and APIs provided by the Operating System and other functional clusters of the [AUTOSAR Adaptive Plat](#page-13-1)[form](#page-13-1). However in doing so it potentially restricts its portability to other implementations

An [Adaptive Application](#page-13-2) is a specific type of [Application](#page-11-2). The implementation of an [Adaptive Application](#page-13-2) fully complies with the AUTOSAR specification,

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the level of the middleware), see [constr\_1605] in [\[4\]](#page-14-5).

of the [AUTOSAR Adaptive Platforms](#page-13-1).

<span id="page-22-6"></span>**7.2.2 Adaptive Application**

23 of 133

i.e. it is restricted to the use of APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different implementations of

[Adaptive Applications](#page-13-2) are always located above the middleware. To allow portability and reuse, user level [Applications](#page-11-2) should be [Adaptive Applications](#page-13-2)

> fully AUTOSAR compliant

Adaptive Application

the [AUTOSAR Adaptive Platform](#page-13-1).

Figure [7.1](#page-23-1) shows the different types of Applications.

OS/hardware specific implementation

[Applications](#page-13-2) need to be agreed on beforehand. For details see [\[10\]](#page-14-11).

**Process Step Software Meta Information**

Linked, configured and calibrated binary for deployment onto the target [Machine](#page-13-4). The binary might contain code which was generated at integra-

mented in one or more [Executables](#page-11-3) [TPS\_MANI\_01010].

The lifecycle of [Executables](#page-11-3) usually consists of:

tion time.

<span id="page-23-1"></span>**Figure 7.1: Types of Applications**

An [Adaptive Application](#page-13-2) is the result of functional development and is the unit of delivery for [Machine](#page-13-4) specific configuration and integration. Some contracts (e.g. concerning used libraries) and [Service Interfaces](#page-13-8) to interact with other [Adaptive](#page-13-2)

An [Executable](#page-11-3) is a software unit which is part of an [Application](#page-11-2). It has exactly one entry point (main function) [SWS\_OSI\_01001]. An [Application](#page-11-2) can be imple-

— AUTOSAR CONFIDENTIAL —

whenever technically possible.

platform/ machine

typical functional cluster Application

<span id="page-23-0"></span>**7.2.3 Executable**

Development and Integration

24 of 133

user level

non portable, e.g. hardware-dependent user Application

AUTOSAR AP R19-11

portable Adaptive Application

reusable platform Application

[Execution Manifest](#page-12-5), see [7.2.5](#page-25-0) and [\[4\]](#page-14-5), and [Service Instance](#page-12-7) [Manifest](#page-12-7) (not used by Execution

Management).

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Processed Manifests, stored in a platform-specific format which is efficiently readable at [Machine](#page-13-4) startup.

The Execution Management uses contents of the Processed Manifests to start up and configure each [Pro-](#page-11-4)

Software Package

Execution Manifest

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Update and Configuration Management deployment, authentication, installation

Service Instance Manifest

> offboard machine

[cess](#page-11-4) individually.

installed executable

executable

data base

application manifest processed manifests

Deployment and Removal

safety [Machine](#page-13-4).

functional cluster

function cluster

API

API

API

other functional clusters

<span id="page-24-0"></span>**7.2.4 Process**

25 of 133

Binary installed on the target [Ma](#page-13-4)[chine](#page-13-4). Previous version (if any) re-

**Table 7.1: [Executable](#page-11-3) Lifecycle**

[Executables](#page-11-3) which belong to the same [Adaptive Application](#page-13-2) might need to be deployed to different [Machines](#page-13-4), e.g. to one high performance [Machine](#page-13-4) and one high

Figure [7.2](#page-24-1) shows the lifecycle of an [Executable](#page-11-3) from deployment to execution.

design, development, integration

(binary) Machine

Execution Management startup, configure OS, shutdown, …

[cution Management](#page-11-1) starts and stops [Processes](#page-11-4) see [7.4.](#page-28-0)

same way, independent of [Application](#page-11-2) boundaries.

**Figure 7.2: Executable Lifecycle from deployment to execution**

A [Process](#page-11-4) is an instance of an [Executable](#page-11-3). On the [AUTOSAR Adaptive Plat](#page-13-1)[form](#page-13-1), a [Process](#page-11-4) is realized at run-time as an OS process. For details on how [Exe-](#page-11-1)

[Execution Management](#page-11-1) treats all [Executables](#page-11-3) and the derived [Processes](#page-11-4) the

— AUTOSAR CONFIDENTIAL —

API

moved.

binary.

application process

Manifest

process (loaded executable instance)

<span id="page-24-1"></span>OS

API

Execution [Process](#page-11-4) started as instance of the

**Remark:** In this release of this document it is mostly assumed that [Processes](#page-11-4) are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-11-1) [Management](#page-11-1) only starts and terminates the [Processes](#page-11-4) and while the [Processes](#page-11-4) are running, [Execution Management](#page-11-1) only interacts with the [Processes](#page-11-4) by providing [State Management](#page-11-5) mechanisms (see [7.5\)](#page-39-0) or APIs to support Deterministic

An [Execution Manifest](#page-12-5) is created together with a [Service Instance Mani](#page-12-7)[fest](#page-12-7) (not used by Execution Management) at design time and deployed onto a [Ma-](#page-13-4)

The [Execution Manifest](#page-12-5) specifies the deployment related information of an [Exe](#page-107-0)[cutable](#page-107-0) and describes in a standardized way the machine-specific configuration of [Process](#page-11-4) properties (startup parameters, resource group assignment, scheduling pri-

The [Execution Manifest](#page-12-5) is bundled with the actual executable code in order to

Each instance of an [Executable](#page-11-3) binary, i.e. each started [Process](#page-11-4), is individually configurable, with the option to use a different configuration set per [Machine State](#page-12-6) or per [Function Group State](#page-12-3) (see Section [7.5](#page-39-0) and [TPS\_MANI\_01012], [TPS\_- MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059], [TPS\_-

To perform its necessary actions, [Execution Management](#page-11-1) imposes a number of

For more information regarding the [Execution Manifest](#page-12-5) specification please see

The [Machine Manifest](#page-12-4) is also created at integration time for a specific [Machine](#page-13-4) and is deployed like [Execution Manifests](#page-12-5) whenever its contents change. The [Machine Manifest](#page-12-4) holds all configuration information which cannot be assigned to a specific [Executable](#page-11-3) or its instances (the [Processes](#page-11-4)), i.e. which is not already

The contents of a [Machine Manifest](#page-12-4) includes the configuration of [Machine](#page-13-4) properties and features (resources, safety, security, etc.), e.g. configured [Machine States](#page-12-6) and [Function Group States](#page-12-3), resource groups, access right groups, scheduler configuration, SOME/IP configuration, memory segmentation. For details see [\[4\]](#page-14-5).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

covered by an [Execution Manifest](#page-12-5) or a [Service Instance Manifest](#page-12-7).

Execution (see [7.7.3\)](#page-61-0).

orities etc.).

[\[4\]](#page-14-5).

26 of 133

<span id="page-25-0"></span>**7.2.5 Execution Manifest**

[chine](#page-13-4) together with the [Executable](#page-11-3) it is attached to.

MANI\_01017] and [TPS\_MANI\_01041]).

<span id="page-25-1"></span>**7.2.6 Machine Manifest**

support the deployment of the executable code onto the [Machine](#page-13-4).

requirements on the content of the [Execution Manifest](#page-12-5).

The [Execution Manifests](#page-12-5) and the [Machine Manifest](#page-12-4) can be transformed from the original standardized ARXML into a platform-specific format (called Processed Manifest), which is efficiently readable at [Machine](#page-13-4) startup. The format transformation can be done either off board at integration time or at deployment time, or on the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Machine](#page-13-4) (by Update and Configuration Management) at installation time.

<span id="page-26-0"></span>**7.2.7 Manifest Format**

27 of 133

<span id="page-27-0"></span>**7.3 Execution Management Responsibilities**

in the [Machine Manifest](#page-12-4) and [Execution Manifests](#page-12-5).

[Application](#page-11-2).

<span id="page-27-1"></span>sures defined in Section [7.10.](#page-80-0)

the time of process creation.

for incoming service requests.

28 of 133

[Manifest](#page-12-4) and [Execution Manifests](#page-12-5).

start other processes.c*[\(RS\\_EM\\_00009\)](#page-18-4)*

[Execution Management](#page-11-1) is responsible for all aspects of [Process](#page-11-4) execution management. A [Process](#page-11-4) is a loaded instance of an [Executable](#page-11-3), which is part of an

[Execution Management](#page-11-1) is started as part of the [AUTOSAR Adaptive Platform](#page-13-1)

[Execution Management](#page-11-1) determines when, and possibly in which order, to start or stop [Processes](#page-11-4), i.e. instances of the deployed [Executables](#page-11-3), based on information

[Execution Management](#page-11-1) ensures that the integrity and authenticity of all [Executa](#page-11-3)[bles](#page-11-3) and [Executable](#page-11-3)-related data (e.g. manifests) is checked. In the case of a failed integrity or authenticity check, [Execution Management](#page-11-1) carries out the mea-

**[SWS\_EM\_01030]**{DRAFT} **Restriction of process creation right for Processes** [d](#page-11-1) [Execution Management](#page-11-1) shall restrict the rights of [Processes](#page-11-4) such that they cannot

The mechanism by which the restriction of [\[SWS\\_EM\\_01030\]](#page-27-1) is implementationspecific, but could be realized by configuring the process capability attribute mask at

Depending on the [Machine State](#page-12-6) or on any other [Function Group State](#page-12-3), deployed [Executables](#page-11-3) are started during [AUTOSAR Adaptive Platform](#page-13-1) startup or later, however it is not expected that all will begin active work immediately since many [Processes](#page-11-4) will provide services to other [Processes](#page-11-4) and therefore wait and "listen"

[Execution Management](#page-11-1) derives an ordering for startup/shutdown of deployed [Exe](#page-11-3)[cutables](#page-11-3) within the context of Machine and/or Function Group State changes based on declared [Execution Dependencies](#page-11-6) [\[SWS\\_EM\\_01050\]](#page-31-2). The dependencies are

[Execution Management](#page-11-1) is **not** responsible for run-time scheduling of [Processes](#page-11-4) since this is the responsibility of the Operating System [SWS\_OSI\_01003]. However, [Execution Management](#page-11-1) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-11-1) from the [Machine](#page-12-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

described in the [Execution Manifests](#page-12-5), see [TPS\_MANI\_01041].

startup phase and is responsible for starting and terminating [Processes](#page-11-4).

Terminate

<span id="page-28-0"></span>**7.4 Process Lifecycle Management**

*Execution States* characterizes the internal lifecycle of a [Process](#page-11-4). In other words, they describe it from the point of view of a [Process](#page-11-4) that is executed. The states visible to

<span id="page-28-4"></span>**Figure 7.3: Execution States**

[Execution Management](#page-11-1) considers [Process](#page-11-4) initialization complete when the state kRunning is reached whether this is achieved implicitly or explicitly through a [Pro-](#page-11-4)

Please note that [Service Discovery](#page-13-9) can introduce non-deterministic delays and thus is advised to be done after reporting kRunning state. This implies that the [Process](#page-11-4) may not have completed all its initialization when the kRunning state is reported by the [Process](#page-11-4), using the ExecutionClient::ReportExecutionState

**[SWS\_EM\_01055] Initiation of Process termination** d[Execution Management](#page-11-1) shall initiate [Process](#page-11-4) termination by sending the SIGTERM signal to the [Process](#page-11-4).c

Note that from the perspective of [Execution Management](#page-11-1), requirement [\[SWS\\_EM\\_01055\]](#page-28-2) only requests the initiation of the steps necessary for termi-

On receipt of SIGTERM, a [Reporting Process](#page-11-7) acknowledges the request (by reporting kTerminating to [Execution Management](#page-11-1) using the Execution-Client::ReportExecutionState interface) and then commences the actual termination. A [Reporting Process](#page-11-7) initiates self-termination by reporting the kTermi-

**[SWS\_EM\_01071]**{DRAFT} **Premature Termination of a Reporting Process** d[Exe](#page-11-1)[cution Management](#page-11-1) shall consider the termination of a [Reporting Process](#page-11-7) without prior reporting of kTerminating as an error. The error reaction is implementation

During the Terminating state, the [Process](#page-11-4) is expected to save persistent data and free all internally used resources. The [Process](#page-11-4) indicates completion of the Termi-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

nating state by simply exiting (with an appropriate exit code).

**Running** perform main functionality

the [Process](#page-11-4) are defined by the ExecutionState enumeration.

**Initializing** application data initialization

<span id="page-28-1"></span>**7.4.1 Execution State**

create process allocate resources

<span id="page-28-2"></span>interface.

nation.

29 of 133

*[\(RS\\_EM\\_00103\)](#page-20-4)*

[cess](#page-11-4) reporting its Execution State.

<span id="page-28-3"></span>nating state to [Execution Management](#page-11-1).

specific.c*[\(RS\\_EM\\_00103\)](#page-20-4)*

AUTOSAR AP R19-11

**Terminating** store data, free resources, exit

[Execution Management](#page-11-1) does not require an explicit notification of actual [Process](#page-11-4) termination by the process itself as this would introduce a race condition. Instead, [Execution Management](#page-11-1) as the parent [Process](#page-11-4) can detect termination of the child [Process](#page-11-4) and take the appropriate platform-specific actions such as processing execution dependencies that rely on the Terminated state and thus ensure that there is

Details on the response to "fault" error-codes, e.g. a non-zero exit code, will be defined

Correct *Execution State* reporting performed by [Processes](#page-11-4) is a part of consistent

**[SWS\_EM\_02243]**{DRAFT} **Handling Execution State Running** dAfter [Process](#page-11-4) creation, [Execution Management](#page-11-1) shall ignore duplicate *Execution State* Running

<span id="page-29-3"></span>**[SWS\_EM\_02244]**{DRAFT} **Handling Execution State Terminating** dAfter initiation of [Process](#page-11-4) termination, [Execution Management](#page-11-1) shall ignore duplicate *Execution State* Terminating reports and inconsistent backward *Execution State* Running

Note that in [\[SWS\\_EM\\_01065\]](#page-50-0), [Process](#page-11-4) termination timeout monitoring applies to all termination sequences including self-termination ([Process](#page-11-4) reports *Execution State* Terminating without request by [Execution Management](#page-11-1)) and termination re-

Execution Management differentiates between two types of [Processes](#page-11-4): [Reporting](#page-11-7) [Processes](#page-11-7) and [Non-reporting Processes](#page-11-8). [Reporting Processes](#page-11-7) are considered to be the normal form of [Processes](#page-11-4) and [Non-reporting Processes](#page-11-8) are

[Non-reporting Processes](#page-11-8) can be used to support running [Executables](#page-11-3) which have not been designed with the AUTOSAR Adaptive Platform in mind. For example, if an [Executable](#page-11-3) is available as binary only, if it is not feasible to patch its source code

<span id="page-29-0"></span>**[SWS\_EM\_01402] Implicit Running Process State** dFor [Non-reporting Pro](#page-11-8)[cess](#page-11-8) the transition from Starting to Running [Process State](#page-12-8) shall implicitly apply after [Execution Management](#page-11-1) has allocated the required resources and created the

In safety related systems the system designer has to use [Non-reporting Process](#page-11-8) functionality with care. Such [Processes](#page-11-4) will probably not provide safety critical functionality and will not be monitored by [Platform Health Management](#page-12-9) but still they might influence other safety related [Processes](#page-11-4) and therefore can introduce a safety risk. To isolate [Non-reporting Processes](#page-11-8) from safety critical parts [Resource-](#page-12-10)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

no overlap between these [Processes](#page-11-4) when both are running.

reports triggered by a specific [Process](#page-11-4).c*[\(RS\\_EM\\_00103\)](#page-20-4)*

or if the [Executable](#page-11-3) is only used during development time.

transition reports triggered by a specific [Process](#page-11-4).c*[\(RS\\_EM\\_00103\)](#page-20-4)*

in Section [7.9](#page-78-0) in a future release of this document.

<span id="page-29-2"></span>behavior of [Execution Management](#page-11-1).

quested by [Execution Management](#page-11-1).

considered to be an exception.

run-time process.c*[\(RS\\_EM\\_00103\)](#page-20-4)*

<span id="page-29-1"></span>[Groups](#page-12-10) can be used (see Section [7.8\)](#page-71-0).

30 of 133

**[SWS\_EM\_01403]**{DRAFT} **Reporting Non-reporting Process** d[Execution Man](#page-11-1)[agement](#page-11-1) shall consider Execution State reporting from a [Non-reporting Pro](#page-11-8)[cess](#page-11-8) as an error. The error reaction is implementation specific.c*[\(RS\\_EM\\_00103\)](#page-20-4)*

*Process States* characterize the lifecycle of a [Process](#page-11-4) from the point of view of [Ex](#page-11-1)[ecution Management](#page-11-1). In other words, they represent [Execution Management](#page-11-1) internal tracking of the *Execution States* (see Section [7.4.1\)](#page-28-1). Note that each [Process](#page-11-4)

**Figure 7.4: Process Lifecycle**

<span id="page-30-7"></span>**[SWS\_EM\_01401] Process Self Reporting** dThe AdaptivePlatform implementation shall only allow a [Process](#page-11-4) to report its own ExecutionState.c*[\(RS\\_EM\\_00103\)](#page-20-4)*

<span id="page-30-3"></span>**[SWS\_EM\_01002] Idle Process State** dThe **Idle** Process State shall be the Process State prior to creation of the [Process](#page-11-4) and to resource allocation.c*[\(RS\\_EM\\_00103\)](#page-20-4)*

<span id="page-30-4"></span>**[SWS\_EM\_01003] Starting Process State** dThe **Starting** Process State shall apply when the [Process](#page-11-4) has been created and resources have been allocated.c*[\(RS\\_EM\\_-](#page-20-4)*

**[SWS\_EM\_01004] Running Process State of Reporting Processes** dThe **Running** Process State shall apply to a [Reporting Process](#page-11-7) after it has reported kRunning

<span id="page-30-1"></span>**[SWS\_EM\_01404] Terminating Process State after Termination Request** dThe **Terminating** [Process State](#page-12-8) shall apply when [Execution Management](#page-11-1) sent

<span id="page-30-2"></span>**[SWS\_EM\_01405] Terminating Process State after Terminating Report** dThe **Terminating** [Process State](#page-12-8) shall apply when the [Reporting Process](#page-11-7) has decided to self-terminate and informed [Execution Management](#page-11-1) by reporting kTerminat-

The kTerminating and kRunning Execution State indications from [Process](#page-11-4) to [Execution Management](#page-11-1) use the ExecutionClient::ReportExecutionState

**[SWS\_EM\_01006] Terminated Process State** dThe **Terminated** Process State shall apply after the [Process](#page-11-4) has terminated and the [Process](#page-11-4) resources have been freed.c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Execution State to [Execution Management](#page-11-1).c*[\(RS\\_EM\\_00103\)](#page-20-4)*

SIGTERM signal to the [Process](#page-11-4).c*[\(RS\\_EM\\_00103,](#page-20-4) [RS\\_EM\\_00011\)](#page-18-5)*

ing Execution State.c*[\(RS\\_EM\\_00103,](#page-20-4) [RS\\_EM\\_00011\)](#page-18-5)*

Schedule **Running** Terminate **Terminating**

is independent and therefore has its own *Process State*.

**Starting** process created, resources allocated

<span id="page-30-0"></span>**7.4.2 Process States**

**Idle** Execute

<span id="page-30-6"></span>API (see Section [8.2.1.3\)](#page-86-2).

*[\(RS\\_EM\\_00103\)](#page-20-4)*

31 of 133

<span id="page-30-5"></span>*[00103\)](#page-20-4)*

AUTOSAR AP R19-11

**Terminated** process resources freed

For [\[SWS\\_EM\\_01006\]](#page-30-6), [Execution Management](#page-11-1) observes the exit status of all [Pro](#page-11-4)[cesses](#page-11-4). The mechanism is implementation dependent but could, for example, use the

From the resource allocation point of view, the **Terminated** Process State is similar to the **Idle** Process State – there is no [Process](#page-11-4) running and no resources are allocated. However from the execution point of view, the **Terminated** Process State is different from **Idle** as it tells [Execution Management](#page-11-1) that the [Process](#page-11-4) has already been executed, terminated and can be now restarted (if needed) as specified in

[Execution Management](#page-11-1) can derive an ordering for the startup and termination of [Processes](#page-11-4) within [State Management](#page-11-5) framework based on the declared [Execu-](#page-11-6)

An [Execution Dependency](#page-11-6) defines the provider of functionality required by a [Pro](#page-11-4)[cess](#page-11-4) necessary for that [Process](#page-11-4) to provide its own functionality. [Execution Man](#page-11-1)[agement](#page-11-1) ensures the dependent [Processes](#page-11-4) are in the state defined by the [Execu-](#page-11-6)

When considering dependencies on [Services](#page-13-6) it is tempting to use [Execution De](#page-11-6)[pendencies](#page-11-6). However general [Service Discovery](#page-13-9) is a better mechanism as services can go ON or OFF at any time and the [Processes](#page-11-4) are expected to cope with this situation. Please note that [Execution Dependencies](#page-11-6) may be used to reduce

[Execution Dependencies](#page-11-6), see [TPS\_MANI\_01041] and [constr\_1606], are config-

Consider a [Process](#page-11-4), DataLogger, which has an [Execution Dependency](#page-11-6) on another [Process](#page-11-4), Storage. For startup this means DataLogger has a [Execution De](#page-11-6)[pendency](#page-11-6) on Storage so the latter is required to be started by [Execution Manage-](#page-11-1)

<span id="page-31-2"></span>**[SWS\_EM\_01050] Start Dependent Processes** dDuring startup of a [Process](#page-11-4), [Ex](#page-11-1)[ecution Management](#page-11-1) shall respect [Execution Dependencies](#page-11-6) by ensuring that any [Processes](#page-11-4) upon which the [Process](#page-11-4) to be started depends have reached the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

requested [Process State](#page-12-8) before starting the [Process](#page-11-4).c*[\(RS\\_EM\\_00100\)](#page-19-3)*

[ment](#page-11-1) before DataLogger so that DataLogger can store its data.

[tion Dependency](#page-11-6) before the [Process](#page-11-4) defining the dependency is started.

POSIX waitpid() API.

[\[SWS\\_EM\\_01066\]](#page-50-1).

<span id="page-31-1"></span>**7.4.3.1 Ordering**

[tion Dependencies](#page-11-6).

service discovery delays.

**Example 7.1**

32 of 133

ured in the [Execution Manifests](#page-12-5).

<span id="page-31-0"></span>**7.4.3 Startup and Termination**

The same [Execution Dependencies](#page-11-6) used to define the startup order are also used to define the termination order. However the situation is reversed as [Execution Man](#page-11-1)[agement](#page-11-1) is required to ensure that dependent [Processes](#page-11-4) are terminated **after** the [Process](#page-11-4) to ensure that the services required remain available until no longer required.

<span id="page-32-2"></span>**[SWS\_EM\_01051] Termination of Processes** dDuring termination of a [Process](#page-11-4), [Ex](#page-11-1)[ecution Management](#page-11-1) shall respect [Execution Dependencies](#page-11-6) by ensuring that any [Processes](#page-11-4) upon which the [Process](#page-11-4) to be terminated depends are not termi-

Consider the same [Process](#page-11-4), DataLogger, as above which has an [Execution De](#page-11-6)[pendency](#page-11-6) on another [Process](#page-11-4), Storage. For termination the [Execution Depen](#page-11-6)[dency](#page-11-6) indicates [Execution Management](#page-11-1) is required to only termination Storage

Note that [\[SWS\\_EM\\_01051\]](#page-32-2) merely requires [Execution Management](#page-11-1) to not terminate the dependent [Processes](#page-11-4) before terminating a [Process](#page-11-4). It is not an error if the

If no [Execution Dependencies](#page-11-6) are specified between two [Processes](#page-11-4) then no

The required dependency information is provided by the [Application](#page-11-2) developer. It is adapted to the specific [Machine](#page-13-4) environment at integration time and made available

[Execution Management](#page-11-1) parses the information and uses it to build the startup sequence to ensure that the required antecedent [Processes](#page-11-4) have reached a certain

[Execution Management](#page-11-1) provides argument passing for a [Process](#page-11-4) containing one or more [StateDependentStartupConfig](#page-112-0) in the role [Process](#page-110-0).[stateDepen](#page-111-0)[dentStartupConfig](#page-111-0). This permits different [Processes](#page-11-4) to be started with different

**[SWS\_EM\_01012] Process Argument Passing** dAt the initiation of startup of a [Pro](#page-11-4)[cess](#page-11-4), the aggregated [StartupOption](#page-112-1)s of the [StartupConfig](#page-111-1) referenced by the [StateDependentStartupConfig](#page-112-0) shall be passed to the [Process](#page-11-4) by [Execution](#page-11-1) [Management](#page-11-1) based on [\[SWS\\_EM\\_01072\]](#page-33-0), [\[SWS\\_EM\\_01073\]](#page-33-1), [\[SWS\\_EM\\_01074\]](#page-33-2),

Note that [\[SWS\\_EM\\_01012\]](#page-32-1) deliberately does not specify the OS mechanism used to start a [Process](#page-11-4), e.g. the exec-family based POSIX interface, as this is ultimately an

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01075\]](#page-33-3), [\[SWS\\_EM\\_01076\]](#page-33-4) and [\[SWS\\_EM\\_01077\]](#page-33-5).c*[\(RS\\_EM\\_00010\)](#page-18-6)*

order is imposed and they can be started or terminated in an arbitrary order.

*Process State* before starting a dependent [Process](#page-110-0) [\[SWS\\_EM\\_01050\]](#page-31-2).

nated before termination of the [Process](#page-11-4).c*[\(RS\\_EM\\_00100\)](#page-19-3)*

after DataLogger so the latter can flush its data during termination.

[Process](#page-11-4) has self-terminated so is not available to be terminated.

**Example 7.2**

in the [Execution Manifest](#page-12-5).

implementation specific property.

<span id="page-32-0"></span>**7.4.3.2 Arguments**

<span id="page-32-1"></span>arguments.

33 of 133

The first argument on the command-line passed by [Execution Management](#page-11-1) is the

**[SWS\_EM\_01072] Process Argument Zero** dArgument 0 shall be set to name of the

[Execution Management](#page-11-1) supports simple arguments that are passed directly to the [Process](#page-110-0) without any additional processing. Please note that [StartupOption](#page-112-1).[op](#page-112-2)[tionName](#page-112-2) will not be passed to the [Process](#page-110-0) if [StartupOption](#page-112-1).[optionKind](#page-112-3) =

**[SWS\_EM\_01073] Simple Arguments** dFor each aggregated [StartupOption](#page-112-1) at position n with [StartupOption](#page-112-1).[optionKind](#page-112-3) = [commandLineSimpleForm](#page-106-1) the nth ar-

[Execution Management](#page-11-1) supports short form arguments which are typically single characters. All short form arguments begin with a single dash (-) which is not included

**[SWS\_EM\_01074] Short form arguments with option value** dFor each aggregated [StartupOption](#page-112-1) at position n with [StartupOption](#page-112-1).[optionKind](#page-112-3) = [commandLi](#page-106-2)[neShortForm](#page-106-2) and with multiplicity of [StartupOption](#page-112-1).[optionArgument](#page-112-4) = 1 the nth argument shall be '-' + [StartupOption](#page-112-1).[optionName](#page-112-2) + ' ' + [StartupOption](#page-112-1)[.](#page-112-4)

Note that requirement [\[SWS\\_EM\\_01074\]](#page-33-2) includes the specification of mandatory

**[SWS\_EM\_01075] Short form Arguments without option value** dFor each aggregated [StartupOption](#page-112-1) at position n with [StartupOption](#page-112-1).[optionKind](#page-112-3) = [comman](#page-106-2)[dLineShortForm](#page-106-2) and with multiplicity of [StartupOption](#page-112-1).[optionArgument](#page-112-4) = 0 the nth argument shall be '-' + [StartupOption](#page-112-1).[optionName](#page-112-2)c*[\(RS\\_EM\\_00010\)](#page-18-6)*

[Execution Management](#page-11-1) supports long form arguments which are typically more meaningful to the user than short-form arguments. To distinguish long form arguments from short form the former begin with a double dash (--) which is not included in the

**[SWS\_EM\_01076] Long form Arguments with option value** dFor each aggregated [StartupOption](#page-112-1) at position n with [StartupOption](#page-112-1).[optionKind](#page-112-3) = [commandLine-](#page-106-3)[LongForm](#page-106-3) and with multiplicity of [StartupOption](#page-112-1).[optionArgument](#page-112-4) = 1 the nth argument shall be '--' + [StartupOption](#page-112-1).[optionName](#page-112-2) + '=' + [StartupOption](#page-112-1)[.](#page-112-4)

<span id="page-33-5"></span>**[SWS\_EM\_01077] Long form Arguments without option value** dFor each aggregated [StartupOption](#page-112-1) at position n with [StartupOption](#page-112-1).[optionKind](#page-112-3) = [comman](#page-106-3)[dLineLongForm](#page-106-3) and with multiplicity of [StartupOption](#page-112-1).[optionArgument](#page-112-4) = 0 the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

nth argument shall be '--' + [StartupOption](#page-112-1).[optionName](#page-112-2)c*[\(RS\\_EM\\_00010\)](#page-18-6)*

gument shall be [StartupOption.](#page-112-1)[optionArgument.](#page-112-4)c*[\(RS\\_EM\\_00010\)](#page-18-6)*

<span id="page-33-0"></span>name of the [Executable](#page-11-3).

[Executable](#page-11-3).c*[\(RS\\_EM\\_00010\)](#page-18-6)*

<span id="page-33-1"></span>[commandLineSimpleForm](#page-106-1) and can be omitted.

<span id="page-33-2"></span>in the [StartupOption](#page-112-1).[optionName](#page-112-2).

[optionArgument](#page-112-4)c*[\(RS\\_EM\\_00010\)](#page-18-6)*

<span id="page-33-4"></span>[StartupOption](#page-112-1).[optionName](#page-112-2).

[optionArgument](#page-112-4)c*[\(RS\\_EM\\_00010\)](#page-18-6)*

34 of 133

<span id="page-33-3"></span>whitespace; this is indicated by ' ' in the requirement text.

[Execution Management](#page-11-1) initializes environment variables for [Processes](#page-11-4). [Process](#page-11-4) specific environment variables are configured in its [Execution Manifest](#page-12-5). [Machine](#page-13-4) specific environment variables are configured in the [Machine Manifest](#page-12-4). During run-

**[SWS\_EM\_02246] Process specific Environment Variables** d[Execution Man](#page-11-1)[agement](#page-11-1) shall prepare environment variables based on the configuration from [Process](#page-110-0).[stateDependentStartupConfig](#page-111-0).[startupConfig](#page-113-2).[environment-](#page-111-2)[Variable](#page-111-2) and pass them during a [Process](#page-11-4) start.c*[\(RS\\_EM\\_00010,](#page-18-6) [RS\\_AP\\_00130\)](#page-18-7)*

<span id="page-34-3"></span>**[SWS\_EM\_02247] Machine specific Environment Variables** d[Execution Man](#page-11-1)[agement](#page-11-1) shall prepare environment variables based on the configuration from [Ma](#page-108-3)[chine](#page-108-3).[environmentVariable](#page-109-0) and pass them during a [Process](#page-11-4) start.c*[\(RS\\_EM\\_-](#page-18-6)*

Please note that AUTOSAR meta model (see [\[4\]](#page-14-5)) uses [TagWithOptionalValue](#page-113-3) for environment variables definition ([TPS\_MANI\_01208] and [TPS\_MANI\_01209]). As explained there, the value ([TagWithOptionalValue](#page-113-3).[value](#page-113-4)) can be omitted as a

**[SWS\_EM\_02249] Missing value from Environment Variable definition** dWhenever [Execution Management](#page-11-1) finds environment variable definition, that have [TagWith-](#page-113-3)[OptionalValue](#page-113-3).[value](#page-113-4) missing, it should use empty string as a value for this envi-

<span id="page-34-4"></span>**[SWS\_EM\_02248] Environment Variables precedence** dWhenever the same environment variable is configured within both the [Execution Manifest](#page-12-5) and the [Ma](#page-12-4)[chine Manifest](#page-12-4) then [Execution Management](#page-11-1) shall use the environment variable

When the [Machine](#page-13-4) is started, [Execution Management](#page-11-1) is launched as the [Ma](#page-13-4)[chine](#page-13-4)'s first process. Other functional clusters and platform-level [Applications](#page-11-2) of the [Adaptive Platform Foundation](#page-13-0) and [Adaptive Platform Services](#page-13-10) are then launched by [Execution Management](#page-11-1). After the [Adaptive Platform](#page-13-0) [Foundation](#page-13-0) and [Adaptive Platform Services](#page-13-10) are up and running, [Execu-](#page-11-1)

Please note that an [Application](#page-11-2) consists of one or more [Executables](#page-11-3). Therefore to launch an [Application](#page-11-2), [Execution Management](#page-11-1) starts [Processes](#page-11-4) as

**[SWS\_EM\_01000] Startup order** dThe startup order of the platform-level [Processes](#page-11-4) shall be determined by [Execution Management](#page-11-1) based on [Machine Manifest](#page-12-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

value from the [Execution Manifest](#page-12-5).c*[\(RS\\_EM\\_00010,](#page-18-6) [RS\\_AP\\_00130\)](#page-18-7)*

[tion Management](#page-11-1) continues to launch user-level [Applications](#page-11-2).

and [Execution Manifest](#page-12-5) information.c*[\(RS\\_EM\\_00100\)](#page-19-3)*

<span id="page-34-5"></span>way of specifying environment variable with empty value.

ronment variable.c*[\(RS\\_EM\\_00010,](#page-18-6) [RS\\_AP\\_00130\)](#page-18-7)*

<span id="page-34-2"></span>time environment variables are accessible via POSIX getenv() command.

<span id="page-34-0"></span>**7.4.3.3 Environment Variables**

*[00010,](#page-18-6) [RS\\_AP\\_00130\)](#page-18-7)*

<span id="page-34-1"></span>**7.4.4 Startup Sequence**

<span id="page-34-6"></span>instances of each [Executable](#page-11-3).

35 of 133

Please see Section [7.2.5.](#page-25-0)

<span id="page-35-0"></span>**7.4.4.1 Execution Dependency**

vices are no longer required.

36 of 133

Figure [7.5](#page-35-1) shows the overall startup sequence.

OS boot

OS starts the Execution Management

The Execution Management reads the processed manifests and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

Processes of Application Executables are instantiated based on the startup order.

<span id="page-35-1"></span>**Figure 7.5: Startup sequence**

[Execution Management](#page-11-1) provides support to the [AUTOSAR Adaptive Platform](#page-13-1) for ordered startup and shutdown of [Applications](#page-11-2). This ensures that [Applica](#page-11-2)[tions](#page-11-2) are started before dependent [Applications](#page-11-2) use the services that they provide and, likewise, that [Applications](#page-11-2) are shutdown only when their provided ser-

The [Execution Dependencies](#page-11-6), see [TPS\_MANI\_01041] and [constr\_1606] , are configured in the [Execution Manifests](#page-12-5), which is created at integration time based

User-level [Applications](#page-11-2) are expected to use the service discovery mechanisms of [Communication Management](#page-12-1) as the primary mechanism for execution sequencing as this is supported both within a [Machine](#page-13-4) and across [Machine](#page-13-4) boundaries. Thus user-level applications should not rely on [Execution Dependencies](#page-11-6) unless strictly necessary. Which [Processes](#page-11-4) are running depends on the current [Function Group](#page-12-3) [States](#page-12-3), including the [Machine State](#page-12-6), see Section [7.5.](#page-39-0) The integrator should ensure that all service dependencies are mapped to State Management configuration,

In real life, specifying a simple dependency to a [Process](#page-11-4) might not be sufficient to ensure that the depending service is actually provided. Since some [Processes](#page-11-4) shall reach a certain *Execution State* (see Section [7.4.1\)](#page-28-1) to be able to offer their services

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

on information provided by the [Application](#page-11-2) developer.

i.e. that all dependent [Processes](#page-11-4) are running when needed.

to other [Processes](#page-11-4), the dependency information shall also refer to *Process State* of the [Process](#page-11-4) specified as dependency. With that in mind, the dependency information may be represented as a pair like: <Process>.<ProcessState>. For more details

**Dependency on Running Process State** In case [Process](#page-11-4) B has a simple depen-

**Dependency on Terminated Process State** In case [Process](#page-11-4) D depends on

the dependency section of [Process](#page-11-4) B's [Execution Manifest](#page-12-5).

[cess](#page-11-4) will not terminate until the next [Function Group](#page-12-2) transition.

dency on [Process](#page-11-4) A, the *Running Process State* of [Process](#page-11-4) A is specified in

When [Process](#page-11-4) B has a Running [Execution Dependency](#page-11-6) to [Process](#page-11-4) A, then [Process](#page-11-4) B will only be started once the [Process](#page-11-4) A reports Running state

[Self-terminating Process](#page-11-9) C, the *Terminated Process State* of [Process](#page-11-4) C is specified in the dependency section of [Process](#page-11-4) D's [Execution Manifest](#page-12-5).

If [Process](#page-11-4) D has Terminated [Execution Dependency](#page-11-6) on [Process](#page-11-4) C, then [Process](#page-11-4) D will only be started once [Process](#page-11-4) C reaches the Terminated state.

If a Terminated [Execution Dependency](#page-11-6) is specified on a non selfterminating [Process](#page-11-4) then it will, by definition, time-out as the mentioned [Pro-](#page-11-4)

**Note:** No use-case has been identified for an [Execution Dependency](#page-11-6) on other Process States, i.e. Idle or Terminating, and therefore these are not supported for

The [version](#page-108-4) information within the [Execution Manifest](#page-12-5) is available for use during integration to ensure that a consuming [Executable](#page-11-3) and its required services are compatible with the producing [Executable](#page-11-3) and its provided services. This also applies to the [Processes](#page-11-4) which are instantiated from these [Executables](#page-11-3). An example for the definition of the version information attached to several [Executables](#page-11-3) can be

**Listing 7.1: Example for Executable versions**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

regarding the *Process States* refer to Section [7.4.2.](#page-30-0)

[Execution Dependency](#page-11-6) configuration.

**<SHORT-NAME>**Executables**</SHORT-NAME>**

**<VERSION>**1.0.3**</VERSION>**

**<VERSION>**1.0.4**</VERSION>**

**<SHORT-NAME>**Diag**</SHORT-NAME> <VERSION>**1.0.0**</VERSION>**

**<SHORT-NAME>**RadarSensorVR**</SHORT-NAME>**

**<SHORT-NAME>**RadarSensorVL**</SHORT-NAME>**

<span id="page-36-0"></span>found in Listing Figure [7.1.](#page-36-0)

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE>**

37 of 133

to the EM.

The following dependency use-cases have been identified:

**<EXECUTABLE>**

**</EXECUTABLE>**

<span id="page-37-0"></span>found in Listing Figure [7.2](#page-37-0)

**</ELEMENTS> </AR-PACKAGE>**

**<PROCESS>**

**REF>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

An example for the definition of the [Execution Dependency](#page-11-6) information can be

**Listing 7.2: Example for Executable dependency**

**<EXECUTABLE-REF DEST=**"EXECUTABLE"**>**/Executables/SensorFusion**</EXECUTABLE-**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVR/ ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVL/ ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/Diag/

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

StartupConfigSet\_AA/SensorFusion\_Startup**</STARTUP-CONFIG-REF>**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

— AUTOSAR CONFIDENTIAL —

ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

**<VERSION>**1.0.2**</VERSION>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF>**

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> </EXECUTION-DEPENDENCYS>**

**</MODE-DEPENDENT-STARTUP-CONFIG>**

38 of 133

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**MODE-DECLARATION-REF>**

**MODE-DECLARATION-REF>**

**MODE-DECLARATION-REF>**

**<MODE-DEPENDENT-STARTUP-CONFIGS> <MODE-DEPENDENT-STARTUP-CONFIG> <EXECUTION-DEPENDENCYS> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**</MODE-DEPENDENT-STARTUP-CONFIGS>**

and shall also cause run time error.

For more information see [\[11\]](#page-14-12).

[Processes](#page-11-8) without further action.

39 of 133

<span id="page-38-0"></span>control a startup or terminate sequence at state transitions.

[Processes](#page-11-4) are only started by [Execution Management](#page-11-1) if they reference a requested [Machine State](#page-12-6) or [Function Group State](#page-12-3), but not because of configured [Execution Dependencies](#page-11-6). [Execution Dependencies](#page-11-6) are only used to

**[SWS\_EM\_01001]**{DRAFT} **Execution Dependency error** dIf [Execution Man](#page-11-1)[agement](#page-11-1) needs to start [Process](#page-11-4) A that depends on another [Process](#page-11-4) B and [Pro](#page-11-4)[cess](#page-11-4) B is not part of the same [Function Group State](#page-12-3) as [Process](#page-11-4) A, then Execution Management shall return an error (and fail to start [Process](#page-11-4) A).c*[\(RS\\_EM\\_00100\)](#page-19-3)*

Let assume that [Process](#page-11-4) "A" depends on the *Running Process State* of a [Process](#page-11-4) "B". At a [Machine State](#page-12-6) transition, [Process](#page-11-4) "A" shall be started, because it references the new [Machine State](#page-12-6). However, [Process](#page-11-4) "B" does not reference that [Ma](#page-12-6)[chine State](#page-12-6), so it is not started. Due to the [Execution Dependency](#page-11-6) between the two [Processes](#page-11-4), [Process](#page-11-4) "A" would never start running in the new [Machine State](#page-12-6) because it waits forever for [Process](#page-11-4) "B". This is considered to be a configuration error

Please note that requirement [\[SWS\\_EM\\_01001\]](#page-38-0) effectively forbids any [Execution](#page-11-6) [Dependencies](#page-11-6) that spans outside of a single [Function Group State](#page-12-3) (or a [Ma](#page-12-6)[chine State](#page-12-6)) definition, see also [constr\_1689]. This is done on purpose, as this kind of dependencies will introduce hidden dependencies between [Function](#page-12-2) [Groups](#page-12-2) and they will not be visible to [State Management](#page-11-5). If dependencies between [Function Groups](#page-12-2) needs to be expressed (e.g. mapping software could have dependency on GPS software), then this should be done inside [State Management](#page-11-5).

Unlike a [Reporting Process](#page-11-7), a [Non-reporting Process](#page-11-8) is in Execution State **Running** directly after start. Regardless of whether the Process has completed its initialization phase and is ready to offer its services or not. This means that **Running** Execution Dependencies do not work in combination with [Non-reporting](#page-11-8)

This limitation can be overcome by introducing a companion [Process](#page-11-4), which acts as a representative of the [Non-reporting Process](#page-11-8). The companion waits for availability of the service provided by the [Non-reporting Process](#page-11-8) and reports kRunning to [Execution Management](#page-11-1). The [Processes](#page-11-4) which in fact need the services of the [Non-reporting Process](#page-11-8) can be configured to be dependent on the companion [Process](#page-11-4). Please note that the **Terminated** [Execution Dependency](#page-11-6) is not affected as [Execution Management](#page-11-1) is informed by the [Operating System](#page-12-0) when Non-reporting Processes are **Terminated**. This approach can also be used to

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

communicate a Health State to [Platform Health Management](#page-12-9).

**</PROCESS>**

**Example 7.3**

[State Management](#page-11-5) functional cluster defines the operational state of an [AUTOSAR](#page-13-1) [Adaptive Platform](#page-13-1), while [Execution Management](#page-11-1) performs the transitions be-

The [Execution Manifest](#page-12-5) allows to define in which states the [Processes](#page-11-4) have to run (see [\[4\]](#page-14-5)). As mentioned before, a [Process](#page-11-4) is an instance of an [Executable](#page-11-3), which is part of an [Application](#page-11-2). [State Management](#page-11-5) mechanisms grant full control over the set of [Applications](#page-11-2) to be executed and ensures that [Processes](#page-11-4) are only

**Execution State** – An Execution States characterizes the internal lifecycle of each

**Process State** – Process States are managed by an [Execution Management](#page-11-1) in-

An example for the interaction between these states will be shown in section Section

[Execution Management](#page-11-1) requires that at least one [Function Group](#page-12-2) will be configured for each [Machine](#page-13-4). This [Function Group](#page-12-2) shall have the name "MachineState" and in this document, this particular [Function Group State](#page-12-3) is named [Ma](#page-12-6)[chine State](#page-12-6). [Machine State](#page-12-6) is meant to represent a global state of [Machine](#page-13-4).

The [Function Group](#page-12-2) "MachineState" has several mandatory states (see [\[SWS\\_EM\\_02250\]](#page-41-4), [\[SWS\\_EM\\_01024\]](#page-42-1) and [\[SWS\\_EM\\_01025\]](#page-43-2)) that are also expected to be configured for each machine. Additional [Machine States](#page-12-6) can be defined on a

[Function Group States](#page-12-3) (including [Machine States](#page-12-6)), define the current set of running [Processes](#page-11-4). Each [Application](#page-11-2) can declare in its [Execution Manifests](#page-12-5) in which [Function Group States](#page-12-3) its [Processes](#page-11-4) shall be running. A [ModeDecla](#page-110-1)[ration](#page-110-1) for each required [Machine State](#page-12-6) has to be defined in the [Machine Man-](#page-12-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

executed (and hence resources allocated) when actually needed.

Four different states are relevant for [Execution Management](#page-11-1):

ternal state machine. For details see Section [7.4.2.](#page-30-0)

machine specific basis and are therefore not standardized.

[ifest](#page-12-4) [constr\_1687] [TPS\_MANI\_03194].

started [Process](#page-11-4), see Section [7.4.1](#page-28-1)

**Machine State** – see Section [7.5.2](#page-39-2)

[7.5.4.](#page-46-0)

40 of 133

<span id="page-39-2"></span>**7.5.2 Machine State**

**Function Group State** – see Section [7.5.3](#page-43-1)

<span id="page-39-0"></span>**7.5 State Management**

<span id="page-39-1"></span>**7.5.1 Overview**

tween different states.

[Machine States](#page-12-6) (as well as other [Function Group States](#page-12-3)) are requested by [State Management](#page-11-5). The set of active states is significantly influenced by vehiclewide events and modes. For details on state change management see Section [7.5.5.](#page-47-0)

<span id="page-40-0"></span>**[SWS\_EM\_01032]**{DRAFT} **Machine States configuration** d[Execution Manage](#page-11-1)[ment](#page-11-1) shall obtain configuration of the [Function Group](#page-12-2) "MachineState" from [Ma](#page-12-4)[chine Manifest](#page-12-4) and set-up [Machine States](#page-12-6) management.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

The start-up sequence from initial state Startup to the point where [State Manage](#page-11-5)[ment](#page-11-5), SM, requests the initial running machine state StateXYZ is illustrated in Figure

<span id="page-40-1"></span>**Figure 7.6: Start-up Sequence – from Startup to initial running state StateXYZ**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.7.](#page-41-5) Here, on receipt of the state change request, [Execution Management](#page-11-1) terminates running [Processes](#page-11-4) and then starts [Processes](#page-11-4) active in the new state before

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

confirming the state change to [State Management](#page-11-5).

[7.6.](#page-40-1)

41 of 133

<span id="page-41-5"></span>**Figure 7.7: State Change Sequence – Transition to machine state StateXYZ**

<span id="page-41-4"></span>**[SWS\_EM\_02250]**{DRAFT} **Machine State Startup** d[Execution Management](#page-11-1) shall ensure that Startup state is configured for a [Function Group](#page-12-2) with name "Ma-

**[SWS\_EM\_01023]**{DRAFT} **Self initiation of Machine State Startup transition** [d](#page-11-1) [Execution Management](#page-11-1) shall self initiate the state transition to the Startup [Ma](#page-12-6)[chine State](#page-12-6), as soon as possible after the startup of [Execution Management](#page-11-1).c

Please note that for [Machine State](#page-12-6) transitions, the requirements of section Section

<span id="page-41-2"></span>**[SWS\_EM\_02241]**{DRAFT} **Machine State Startup Completion** dUpon completion of initial (self initiated) [Machine State](#page-12-6) transition to the Startup state, [Execution](#page-11-1) [Management](#page-11-1) shall notify [State Management](#page-11-5) that the Startup state of [Machine](#page-12-6)

<span id="page-41-3"></span>**[SWS\_EM\_02242]**{DRAFT} **Further Function Group State Changes** d[Execution](#page-11-1) [Management](#page-11-1) shall not self initiate any further [Function Group State](#page-12-3) changes

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-41-0"></span>**7.5.2.1 Startup**

*[\(RS\\_EM\\_00101\)](#page-19-4)*

[7.5.5](#page-47-0) apply.

42 of 133

<span id="page-41-1"></span>chineState".c*[\(RS\\_EM\\_00101\)](#page-19-4)*

[State](#page-12-6) has been reached.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

(this includes [Machine State](#page-12-6)) by itself.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

[Execution Management](#page-11-1) will be controlled by other software entities and should not execute any [Function Group State](#page-12-3) changes on its own (with one exception: [\[SWS\\_EM\\_01023\]](#page-41-1)). This creates some expectations towards system configuration. The specification expects that [State Management](#page-11-5) will be configured to run in every [Machine State](#page-12-6) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-13-4). If (for example) system integrator doesn't configure [State Management](#page-11-5) to be started in Startup [Machine State](#page-12-6), then [Ma](#page-13-4)[chine](#page-13-4) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine State](#page-12-6) that doesn't have [State Management](#page-11-5)

Execution Management does not perform shutdown of the Operating System. Instead it is required that at least one [Process](#page-11-4) provides a mechanism to shutdown the Operating System. This [Process](#page-11-4) is expected to be configured to run inside Shutdown [Machine](#page-12-6)

<span id="page-42-1"></span>**[SWS\_EM\_01024]**{DRAFT} **Machine State Shutdown** d[Execution Management](#page-11-1) shall ensure that Shutdown state is configured for a [Function Group](#page-12-2) with name

A request to [Execution Management](#page-11-1) to change the current [Machine State](#page-12-6) to Shutdown is handled the same as any other [Function Group](#page-12-2) state change request. From the point of view of [Execution Management](#page-11-1) all [Function Groups](#page-12-2) are independent and therefore changes to them, can be applied without any side effects. However, from the point of view of [State Management](#page-11-5), where knowledge of the dependencies between different [Function Groups](#page-12-2) exist this may not be true. AUTOSAR assumes that [State Management](#page-11-5) will requests [Machine State](#page-12-6) Shutdown when it's valid to do so; see [\[11\]](#page-14-12) for advice on how to orchestrate shutdown of

As mentioned in Section [7.5.2.1](#page-41-0) AUTOSAR assumes that [State Management](#page-11-5) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons - in which case [State Management](#page-11-5) should remain alive so you can report an error and wait for further instructions. Please note that very purpose of this state is to shutdown [Machine](#page-13-4) (this includes [State Management](#page-11-5)) in a clean manner. Unfortunately this means that at some point [State Management](#page-11-5) will no longer be available to report errors and subsequent errors should be handled

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

configured.

<span id="page-42-0"></span>**7.5.2.2 Shutdown**

the [Machine](#page-13-4).

43 of 133

[State](#page-12-6). See [\[4\]](#page-14-5) [constr\_1618].

"MachineState".c*[\(RS\\_EM\\_00101\)](#page-19-4)*

through implementation specific mechanisms.

Execution Management does not perform restart of the Operating System. To restart the system it is required that at least one [Process](#page-11-4) provide a mechanism to restart the Operating System. This [Process](#page-11-4) is expected to be be configured to run inside

**[SWS\_EM\_01025]**{DRAFT} **Machine State Restart** d[Execution Management](#page-11-1) shall ensure that Restart state is configured for a [Function Group](#page-12-2) with name "Ma-

From the point of view of [Execution Management](#page-11-1), the Restart state of a [Func](#page-12-2)[tion Group](#page-12-2) with name "MachineState" is very similar to a Shutdown state. For the reasons mentioned in Section [7.5.2.2,](#page-42-0) a state transition to Restart is handled the same as any other [Function Group](#page-12-2) state transition; please see [\[11\]](#page-14-12) for advice on

As mentioned in Section [7.5.2.1](#page-41-0) AUTOSAR assumes that [State Management](#page-11-5) will be configured to run in Restart. The reasons for doing so are the same as for Section

If there is a group of functionally coherent [Applications](#page-11-2) installed on the machine, it will be useful to have ability of controlling them together. For that very reason the concept of [Function Groups](#page-12-2) was introduced to [AUTOSAR Adaptive Platform](#page-13-1).

Each [Function Group](#page-12-2) has its own set of [Processes](#page-11-4) and set of states called [Func](#page-12-3)[tion Group States](#page-12-3). Each [Function Group State](#page-12-3) defines which [Processes](#page-11-4) shall be started when [State Management](#page-11-5) requests [Function Group State](#page-12-3) activation from [Execution Management](#page-11-1). Please note that minimal size of a [Function](#page-12-2)

The [Function Groups](#page-12-2) mechanism is very flexible and is intended as a tool used to start and stop [Processes](#page-11-4) of [Applications](#page-11-2). System integrator can assign [Pro](#page-11-4)[cesses](#page-11-4) to a [Function Group State](#page-12-3) and then request it by [State Management](#page-11-5).

In general, [Machine States](#page-12-6) (see Section [7.5.2\)](#page-39-2) are used to control machine lifecycle (startup/shutdown/restart) and [Processes](#page-11-4) of platform level [Applications](#page-11-2), while other [Function Group States](#page-12-3) individually control [Processes](#page-11-4) which belong to groups of functionally coherent user level [Applications](#page-11-2). Please note that this doesn't mean that all [Processes](#page-11-4) of platform level [Applications](#page-11-2) has to be con-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Group](#page-12-2) is one [Process](#page-11-4) and maximum size is implementation limited.

For details on state change management see Section [7.5.5.](#page-47-0)

<span id="page-43-2"></span>Restart [Machine State](#page-12-6). See [\[4\]](#page-14-5) [constr\_1619].

chineState".c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-43-1"></span>**7.5.3 Function Group State**

trolled by [Machine States](#page-12-6).

44 of 133

how to orchestrate restart of the [Machine](#page-13-4).

<span id="page-43-0"></span>**7.5.2.3 Restart**

[7.5.2.2.](#page-42-0)

FG2:Diag

Process State

state

FG2: Off

Figure [7.8](#page-44-0) shows an example of state change sequence where several [Processes](#page-11-4) reference [Machine States](#page-12-6) and [Function Group States](#page-12-3) of two additional [Func](#page-12-2)[tion Groups](#page-12-2) **FG1** and **FG2**. For simplicity, only the three static Process States Idle,

Machine State Startup Running Diagnostics Shutdown

FG2:Running

E

C

FG1:Running

D

FG1:Off

F

different StartupOptions

<span id="page-44-0"></span>**Figure 7.8: State dependent process control**

[nating Process](#page-11-9), i.e. it terminates after executing once.

configured, as described in Section [7.4.4.1](#page-35-0)

• [Process](#page-11-4) **A** references the [Machine State](#page-12-6) Startup. It is a [Self-termi-](#page-11-9)

• [Process](#page-11-4) **B** references [Machine States](#page-12-6) Startup and Running. It depends on the termination of [Process](#page-11-4) **A**, i.e. an [Execution Dependency](#page-11-6) has been

• [Process](#page-11-4) **C** references [Machine State](#page-12-6) Running only. It terminates when [Machine State](#page-12-6) Diagnostics is requested by [State Management](#page-11-5).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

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

45 of 133

AUTOSAR AP R19-11

FG2:Off

t

• [Processes](#page-11-4) **D** and **E** references [Function Group State](#page-12-3) FG1:Running only and there is no [Execution Dependency](#page-11-6) configured between them. [Execu](#page-11-1)[tion Management](#page-11-1) will start and terminate them in an arbitrary order (e.g. in

• [Process](#page-11-4) **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

state transition and starts again, using a different startup configuration.

<span id="page-45-2"></span>reference simultaneously active states should be considered.

System design and integration should ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all [Processes](#page-11-4) which

**[SWS\_EM\_01107]**{DRAFT} **Function Group configuration** d[Execution Manage](#page-11-1)[ment](#page-11-1) shall obtain configuration of the [Function Group](#page-12-2) from the [Machine Mani](#page-12-4)[fest](#page-12-4) to set-up the [Function Group](#page-12-2) specific state management.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

A proper system configuration requires that each [Process](#page-11-4) references in its [Execu](#page-12-5)[tion Manifest](#page-12-5) one or more [Function Group States](#page-12-3) (which can be [Machine](#page-12-6)

<span id="page-45-1"></span>**[SWS\_EM\_01013]**{DRAFT} **Function Group State** d[Execution Management](#page-11-1) shall support the execution of a specific [Process](#page-110-0), depending on the current [Function](#page-12-3) [Group State](#page-12-3) and on information provided in the [Execution Manifests](#page-12-5).c*[\(RS\\_-](#page-19-4)*

Each [Process](#page-110-0) is assigned to one or several startup configurations ([StartupCon](#page-111-1)[fig](#page-111-1)), which each can define the startup behavior in one or several [Function Group](#page-12-3) [States](#page-12-3) (including [Machine States](#page-12-6)). For details see [\[4\]](#page-14-5). By parsing this information from the [Execution Manifests](#page-12-5), [Execution Management](#page-11-1) can determine which [Process](#page-110-0)es need to be launched if a specific [Function Group State](#page-12-3) is entered,

**[SWS\_EM\_01033]**{DRAFT} **Process start-up configuration** dTo enable a [Process](#page-110-0) to be launched in multiple [Function Group States](#page-12-3), [Execution Management](#page-11-1) shall be able to configure the [Process](#page-110-0) start-up on every [Function Group State](#page-12-3) change based on information provided in the [Execution Manifest](#page-12-5).c*[\(RS\\_EM\\_-](#page-18-4)*

**[SWS\_EM\_01109]**{DRAFT} **Misconfigured Process - not assigned to a Function Group** dIn the event of a misconfigured system, [Execution Management](#page-11-1) shall not

<span id="page-45-5"></span>**[SWS\_EM\_02254]**{DRAFT} **Misconfigured Process - assigned to more than one Function Group** dIn the event of a misconfigured system, [Execution Manage](#page-11-1)[ment](#page-11-1) shall not start a [Process](#page-11-4) that references states from more than one [Function](#page-12-2)

Please note AUTOSAR doesn't support the possibility of assigning a single [Process](#page-11-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

start a [Process](#page-11-4) that doesn't reference at least one state.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-45-4"></span>to more than one [Function Group](#page-12-2), see [\[4\]](#page-14-5) ([constr\_1688]).

parallel if possible).

[States](#page-12-6)) of the same [Function Group](#page-12-2).

<span id="page-45-0"></span>and which startup parameters are valid.

<span id="page-45-3"></span>*[00009,](#page-18-4) [RS\\_EM\\_00101\)](#page-19-4)*

[Group](#page-12-2).c*[\(RS\\_EM\\_00101\)](#page-19-4)*

46 of 133

*[EM\\_00101\)](#page-19-4)*

**[SWS\_EM\_01110]**{DRAFT} **Off States** dEach [Function Group](#page-12-2) (including the [Function Group](#page-12-2) "MachineState") has an Off State which shall be used by [Ex](#page-11-1)[ecution Management](#page-11-1) as default [Function Group State](#page-12-3), if no other state was

Please note that [\[SWS\\_EM\\_01110\]](#page-45-4) and [\[SWS\\_EM\\_01023\]](#page-41-1) together define the very first [Function Group](#page-12-2) state transition after the power up. When [Execution Man](#page-11-1)[agement](#page-11-1) starts it performs [Machine State](#page-12-6) transition from the "Off" state (the de-

[Processes](#page-11-4) reference in their [Execution Manifest](#page-12-5) the states in which they want to be executed. A state can be any [Function Group State](#page-12-3), including a [Machine](#page-12-6) [State](#page-12-6). For details see [\[4\]](#page-14-5), especially "State-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.7](#page-41-5) applies to state changes of any [Function Group](#page-12-2) - just replace "MachineState" by the name of the [Function](#page-12-2) [Group](#page-12-2). On receipt of the state change request, [Execution Management](#page-11-1) terminates no longer needed [Processes](#page-11-4) and then starts [Processes](#page-11-4) active in the new [Func](#page-12-3)[tion Group State](#page-12-3) before confirming the state change to [State Management](#page-11-5). For

Figure [7.9](#page-47-1) shows a simplified example for the interaction between different types of states, after [State Management](#page-11-5) functional cluster has requested different [Func](#page-12-3)[tion Group States](#page-12-3) . One can see the state transitions of the [Function Group](#page-12-2) and the Process and Execution States of one [Process](#page-11-4) which references one state of this [Function Group](#page-12-2), ignoring possible delays and dependencies if several [Pro-](#page-11-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

requested.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

fault state) to the "Startup" state.

and "Function Groups" chapter.

details see Section [7.5.5.](#page-47-0)

<span id="page-46-0"></span>**7.5.4 State Interaction**

[cesses](#page-11-4) were involved.

47 of 133

**process**

Process State

allocate resources

<span id="page-47-0"></span>**7.5.5 State Transition**

48 of 133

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

<span id="page-47-1"></span>**Figure 7.9: Interaction between states**

[State Management](#page-11-5) can request to change one or several [Function Group](#page-12-3) [States](#page-12-3) (including the [Machine State](#page-12-6)), using API described in Section [8.2.5.](#page-96-0) StateClient::SetState allows [State Management](#page-11-5) to request several [Func](#page-12-3)[tion Group State](#page-12-3) changes in parallel. If [Machine State](#page-12-6) change is required, the

— AUTOSAR CONFIDENTIAL —

name of the [Function Group](#page-12-2) passed shall be: "MachineState".

**Running**

**Arbitration of input data (e.g. state requests, events) to determine current target states**

vehicle management, error management, diagnostics, authorized applications, etc.

ara::com

SetState(FG1, State2) return SetState(FG1, State3) (success)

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

*Process Lifecycle managed by EM*

*State Transitions managed by EM* AUTOSAR AP R19-11

return (success)

**Terminated** process resources freed

"waitpid" process terminated

confirm

trigger

FG\_B

FG\_A

ON

Process

and [constr\_1689]).

49 of 133

if you need more information on this).

state

dependency

<span id="page-48-0"></span>forbidden dependency

**Figure 7.10: Example configuration for state transition**

Before we specify how internals of a state transition works, let's consider an example configuration illustrated in figure Figure [7.10.](#page-48-0) As we can see [Execution De](#page-11-6)[pendencies](#page-11-6) that spans outside of a [Function Group](#page-12-2) and moreover of a single [Function Group State](#page-12-3) are forbidden. The dependency from [Process](#page-11-4) **B** (inside [Function Group](#page-12-2) *FG\_B*) to [Process](#page-11-4) **A** (inside [Function Group](#page-12-2) *FG\_A*) is forbidden, as it would introduce hidden dependencies between [Function Groups](#page-12-2) that are not visible to [State Management](#page-11-5). If system configuration requires this kind of dependencies, please see [\[11\]](#page-14-12) for advice on how to configure them. Dependencies outside of a single [Function Group State](#page-12-3) definition are forbidden, as they would result in starting a [Process](#page-11-4) that is not configured to run in the given State. For more information on [Execution Dependencies](#page-11-6) see chapter Section [7.4.4.1](#page-35-0) ([\[SWS\\_EM\\_01001\]](#page-38-0)

From the above we can conclude that each [Function Group](#page-12-2) is a separate entity and state transition of one [Function Group](#page-12-2) doesn't have side effects on another [Function Group](#page-12-2). Please note that this is true from the point of view of [Execution](#page-11-1) [Management](#page-11-1) and may differ from the point of view of [State Management](#page-11-5) (see [\[11\]](#page-14-12)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ABC

XYZ

In the following requirements, the term "the [Process](#page-11-4) references a State" means that a [Process](#page-110-0) has in its [Execution Manifest](#page-12-5) an aggregation of [StateDepen](#page-112-0)[dentStartupConfig](#page-112-0) in the role [Process](#page-110-0).[stateDependentStartupConfig](#page-111-0) with an instanceRef to a [ModeDeclaration](#page-110-1) in the role [StateDependentStartupCon-](#page-112-0)

CurrentState is the current (currently active) State, of a [Function Group](#page-12-2) for which the state transition was requested; or the current [Machine State](#page-12-6) if the [Func](#page-12-2)[tion Group](#page-12-2) has "MachineState" name. In short this is a [Function Group](#page-12-3)

RequestedState is the state that will become the CurrentState, once the state

In other words CurrentState is the starting point of the transition, the list of the [Pro](#page-11-4)[cesses](#page-11-4) that should be currently running inside the [Function Group](#page-12-2) (please note the existence of [Self-terminating Processes](#page-11-9)). RequestedState is a destination point of the state transition, the list of the [Processes](#page-11-4) that will be running inside of the [Function Group](#page-12-2) once the state transition finishes successfully (please note the

StartupConfig it is a [StateDependentStartupConfig](#page-112-0) that is aggregated in the

State transition is a complicated process, however it is composed out of three simple

• Terminate all [Processes](#page-11-4) that are currently running and are not needed in the

• Restart all [Processes](#page-11-4) that are currently running and have StartupConfig that

• Start all [Processes](#page-11-4) that are not running currently and are needed in the Re-

Please see Section [7.4.1](#page-28-1) and Section [7.4.2](#page-30-0) for more detail information on how [Exe](#page-11-1)[cution Management](#page-11-1) handles termination and start of [Processes](#page-11-4) (restart is a se-

**[SWS\_EM\_01060]**{DRAFT} **State transition - termination behavior** dOn state transition [Execution Management](#page-11-1) shall terminate all [Processes](#page-11-4) that references the CurrentState in its [Execution Manifest](#page-12-5), but don't references the Requested-State and have [Process State](#page-12-8) different than [Idle or Terminated].c*[\(RS\\_EM\\_-](#page-19-4)*

**[SWS\_EM\_02251]**{DRAFT} **State transition - restart behavior** dOn state transition [Execution Management](#page-11-1) shall terminate all [Processes](#page-11-4) that references the CurrentState in its [Execution Manifest](#page-12-5), but references the RequestedState with different StartupConfig and have [Process State](#page-12-8) different than [Idle or Termi-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

role [Process](#page-110-0).[stateDependentStartupConfig](#page-111-0) for a given [Process](#page-11-4).

differs between the CurrentState and the RequestedState

[fig](#page-112-0).[functionGroupState](#page-112-5) that belongs to that State.

existence of [Self-terminating Processes](#page-11-9)).

[State](#page-12-3) or [Machine State](#page-12-6).

transition finishes successfully.

RequestedState

questedState

nated].c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-49-0"></span>quence of termination and start).

logical steps:

<span id="page-49-1"></span>*[00101\)](#page-19-4)*

50 of 133

Please note that [\[SWS\\_EM\\_02251\]](#page-49-1) only request a termination of [Processes](#page-11-4), the start part will fall under [\[SWS\\_EM\\_01066\]](#page-50-1) requirement thus making the restart complete.

[Execution Management](#page-11-1) monitors the time required by each [Process](#page-11-4) to terminate. The default value of the [Process](#page-11-4) termination timeout is defined by the system integrator in the [Machine Manifest](#page-12-4), see [TPS\_MANI\_03151]. This value may be overwritten in the startup configuration of individual [Processes](#page-11-4) by defining the termination

**[SWS\_EM\_01065]**{DRAFT} **State transition - Process termination timeout monitoring** d[Execution Management](#page-11-1) shall monitor the time required by the [Process](#page-11-4) to terminate (the time needed by the [Process](#page-11-4) to reach the Terminated [Process](#page-12-8)

<span id="page-50-3"></span>**[SWS\_EM\_02255]**{DRAFT} **State transition - Process termination timeout reaction** dIn case a [Process](#page-11-4) termination timeout occurred, [Execution Management](#page-11-1) shall request the [Operating System](#page-12-0) to terminate the underlying process.c*[\(RS\\_-](#page-19-4)*

On multi-process POSIX platforms, this could be achieved using a SIGKILL signal.

<span id="page-50-4"></span>**[SWS\_EM\_02258]**{DRAFT} **State transition - Process termination timeout reporting** dWhen the termination of a [Process](#page-11-4) resulted in the timeout, [Execution Man-](#page-11-1)

• Report error code back to [State Management](#page-11-5) to indicate that the State

Note that in [\[SWS\\_EM\\_01065\]](#page-50-0), [\[SWS\\_EM\\_02255\]](#page-50-3) and n [\[SWS\\_EM\\_02258\]](#page-50-4), [Pro](#page-11-4)[cess](#page-11-4) termination timeout monitoring applies to all termination sequences including

**[SWS\_EM\_01066]**{DRAFT} **State transition - start behavior** dOn state transition [Execution Management](#page-11-1) shall start all [Processes](#page-11-4) that references the RequestedState in its [Execution Manifest](#page-12-5) and have [Process State](#page-12-8) that is [Idle or

[Execution Management](#page-11-1) monitors the time required by each [Process](#page-11-4) to start. The start-up timeout is defined per [Process](#page-11-4) startup configuration by the system integrator

<span id="page-50-2"></span>**[SWS\_EM\_02253]**{DRAFT} **State transition - Process start-up timeout monitoring** d[Execution Management](#page-11-1) shall monitor the time required by the [Process](#page-11-4) to startup (the time between [Execution Management](#page-11-1) requesting process creation from the operating system and the [Process](#page-11-4) successfully reporting the Running [Process](#page-12-8)

[Execution Management](#page-11-1) monitors the time required by each [Process](#page-11-4) to start. The value of the [Process](#page-11-4) start-up timeout is defined by the system integrator in the [Ex](#page-12-5)[ecution Manifest](#page-12-5), see [TPS\_MANI\_03149]. Please note that startup time for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-50-0"></span>timeout parameter in the [Execution Manifest](#page-12-5), see [TPS\_MANI\_01278].

[State](#page-12-8)).c*[\(RS\\_EM\\_00101\)](#page-19-4)*

[agement](#page-11-1) shall perform following actions:

change request cannot be fulfilled.

in the [Execution Manifest](#page-12-5), see [TPS\_MANI\_01277].

*[EM\\_00101\)](#page-19-4)*

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-50-1"></span>self-termination.

Terminated].c*[\(RS\\_EM\\_00101\)](#page-19-4)*

[State](#page-12-8)).c*[\(RS\\_EM\\_00101\)](#page-19-4)*

51 of 133

[Non-reporting Processes](#page-11-8) is zero because [Non-reporting Processes](#page-11-8) immediately switch from [Process State](#page-12-8) **Idle** to **Running** skipping the **Starting** state.

<span id="page-51-2"></span>**[SWS\_EM\_02260]**{DRAFT} **State transition - Process start-up timeout reaction** dIn case a [Process](#page-11-4) start-up timeout occurred, [Execution Management](#page-11-1) shall request [Process](#page-11-4) termination. If [Process](#page-11-4) doesn't terminate as requested, [Execu](#page-11-1)[tion Management](#page-11-1) shall request the [Operating System](#page-12-0) to terminate the underlying process. After the process is terminated, the [Process](#page-11-4) shall be restarted a numberOfRestartAttempts number of times until success or final fail.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-51-1"></span>**[SWS\_EM\_02259]**{DRAFT} **State transition - Process start-up timeout reporting** dWhen the start-up of a [Process](#page-11-4) resulted in the timeout, [Execution Management](#page-11-1)

• Report error code back to [State Management](#page-11-5) to indicate that the State

When starting new [Processes](#page-11-4), [Execution Management](#page-11-1) is obligated to perform dependency resolution. When doing so it may came across a configuration where [Process](#page-11-4) B depends on [Process](#page-11-4) A, but [Process](#page-11-4) A needs to be restarted during

FG2:Off FG2:Fallback Function Group 2

Process State

<span id="page-51-3"></span>**Figure 7.11: Dependency resolution during state change**

— AUTOSAR CONFIDENTIAL —

FG2:Running

shall perform following actions:

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

State

A

B

<span id="page-51-0"></span>52 of 133

change request cannot be fulfilled.

Idle Running Terminated

Idle Running Terminated

state change. Please see Figure [7.11](#page-51-3) for more details.

AUTOSAR AP R19-11

t

dependency on process A "Running"

different StartupOptions

A B

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**[SWS\_EM\_02245]**{DRAFT} **Dependency resolution during state change** d[Exe](#page-11-1)[cution Management](#page-11-1) shall ensure that [Execution Dependency](#page-11-6) resolution is performed against the [Processes](#page-11-4) that are configured for RequestedState.c*[\(RS\\_EM\\_-](#page-19-4)*

Please note that [\[SWS\\_EM\\_02245\]](#page-51-0) doesn't bring new functionality to state transition. It merely ensures that [\[SWS\\_EM\\_02251\]](#page-49-1) and [\[SWS\\_EM\\_01066\]](#page-50-1) are performed on [Process](#page-11-4) A, before [\[SWS\\_EM\\_01066\]](#page-50-1) is performed on [Process](#page-11-4) B. If this order is not ensured then [\[SWS\\_EM\\_02245\]](#page-51-0) could not be satisfied as [Process](#page-11-4) A will be a

Description of [Function Group State](#page-12-3) transition in this chapter may give impression that, it is required to first stop all [Processes](#page-11-4) that are not needed in Requested-State, before you can start any of the [Processes](#page-11-4) that are needed. Please note that this is not the case. Step by step approach of this chapter was chosen to introduce as much clarity as possible, when describing [Function Group State](#page-12-3) transition. Implementers are free to parallelize as much steps (needed for state transition) as possible

**[SWS\_EM\_01067]**{DRAFT} **Finish of a successful state transition** dWhen all operation required for a state transition has been performed successfully, [Execution](#page-11-1) [Management](#page-11-1) shall consider the transition to be complete, set the CurrentState to the RequestedState and report success back to [State Management](#page-11-5).c*[\(RS\\_EM\\_-](#page-19-4)*

**[SWS\_EM\_02297]**{DRAFT} **StateClient usage restriction** dAdaptivePlatform implementation shall only allow [State Management](#page-11-5) to use interface implemented

If not protected [StateClient](#page-12-11) can be used to destabilise [Machine](#page-13-4), see Section [8.2.5](#page-96-0)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Process](#page-11-4) that is configured for CurrentState and not for RequestedState.

*[00101\)](#page-19-4)*

<span id="page-52-1"></span>*[00101\)](#page-19-4)*

53 of 133

for more details.

<span id="page-52-0"></span>for a particular implementation.

in [StateClient](#page-12-11) class.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-53-0"></span>**7.6 Application Recovery Actions**

[Execution Management](#page-11-1) is responsible for the state dependent management of [Process](#page-11-4) start/stop, so it has to have the special right to start and stop [Processes](#page-11-4).

The [Platform Health Management](#page-12-9) monitors [Processes](#page-11-4) and could trigger a [Re](#page-12-12)[covery Action](#page-12-12) in case any [Process](#page-11-4) behaves not within the specified parameters.

The [Recovery Actions](#page-12-12) are defined by the integrator based on the software architecture requirements for the [Platform Health Management](#page-12-9) and configured in the

**Figure 7.12: Adaptive Platform - Recovery Action Architecture**

<span id="page-53-2"></span>**[SWS\_EM\_02257]**{DRAFT} **Recovery Action API Security** dThe AdaptivePlatform implementation shall only allow [Platform Health Management](#page-12-9) to use the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Process State Information and RecoveryAction APIs.c*[\(RS\\_EM\\_00013\)](#page-19-5)*

<span id="page-53-1"></span>**7.6.1 Overview**

[Execution Manifest](#page-12-5).

54 of 133

<span id="page-54-0"></span>**7.6.2 Process State Information**

<span id="page-54-1"></span>**7.6.2.1 Get Process States Information**

<span id="page-54-2"></span>**7.6.2.2 Process State Transition Event**

<span id="page-54-3"></span>**7.6.3 Recovery Actions**

<span id="page-54-4"></span>**7.6.3.1 Process Restart**

[agement](#page-12-9).c*[\(RS\\_EM\\_00013\)](#page-19-5)*

<span id="page-54-5"></span>**7.6.3.2 Enter Unrecoverable State**

<span id="page-54-13"></span>[ment](#page-12-9).c*[\(RS\\_EM\\_00013\)](#page-19-5)*

complex.

55 of 133

<span id="page-54-10"></span>**[SWS\_EM\_02076]**{DRAFT} **Get Process States Information** d[Execution Man](#page-11-1)[agement](#page-11-1) shall provide an inter functional cluster interface for [Platform Health](#page-12-9) [Management](#page-12-9) to receive a list of all currently running [Process](#page-11-4)es.c*[\(RS\\_EM\\_00013\)](#page-19-5)*

<span id="page-54-11"></span>**[SWS\_EM\_02077]**{DRAFT} **Process State Transition Event** d[Execution Man](#page-11-1)[agement](#page-11-1) shall call an inter functional cluster interface provided by [Platform Health](#page-12-9)

<span id="page-54-6"></span>**[SWS\_EM\_01016]**{DRAFT} **Process Restart** d[Execution Management](#page-11-1) shall provide an inter functional cluster interface to restart a specific [Process](#page-11-4) on the request

<span id="page-54-7"></span>**[SWS\_EM\_01062]**{DRAFT} **Process Restart Behavior** d[Execution Management](#page-11-1) shall restart a specific [Process](#page-11-4) on the request from the [Platform Health Man-](#page-12-9)

<span id="page-54-8"></span>**[SWS\_EM\_01063]**{DRAFT} **Process Restart Failed** d[Execution Management](#page-11-1) shall return an error code to the requester of the [Process](#page-11-4) restart when the [Process](#page-11-4)

<span id="page-54-9"></span>**[SWS\_EM\_01064]**{DRAFT} **Process Restart Successful** dWhen [Execution Man](#page-11-1)[agement](#page-11-1) succeeds with restarting the [Process](#page-11-4), a success code shall be returned to

Remark: The Process Restart IFC API is a powerfull but also a critical API. The integrator should be sure about all consequences when using this API. Usually such an API could be used to restart the State Manager, all other scenarious might become

<span id="page-54-12"></span>**[SWS\_EM\_02261]**{DRAFT} **Enter Unrecoverable State** d[Execution Management](#page-11-1) shall provide an inter functional cluster interface to force [Execution Management](#page-11-1) to switch to the Unrecoverable State on the request from [Platform Health Manage-](#page-12-9)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Management](#page-12-9) to report [Process](#page-11-4) state changes.c*[\(RS\\_EM\\_00013\)](#page-19-5)*

from the [Platform Health Management](#page-12-9).c*[\(RS\\_EM\\_00013\)](#page-19-5)*

restart could not be finished successfully.c*[\(RS\\_EM\\_00013\)](#page-19-5)*

the requester of the [Process](#page-11-4) restart.c*[\(RS\\_EM\\_00013\)](#page-19-5)*

**[SWS\_EM\_02262]**{DRAFT} **Enter Unrecoverable State Behavior** dThe Machine will

The implementation of an Enter Unrecoverable State request could trigger the following

• call a "pre-cleanup action" to inform others about the switch to the Unrecoverable

• call a "post-cleanup action" to set the machine in a physically known state, the machine will NOT return from this State. However as explained in the limitation

**–** for error reporting to the driver via the cluster display (Level 1,2)

• the [Adaptive Application](#page-13-2) machine will NOT return from this State

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• to set the machine in a physically known state (switch the HW in a safe and stable

never return from this Unrecoverable State.c*[\(RS\\_EM\\_00013\)](#page-19-5)*

above this is an example and NOT prescriptive.

• information another machine about the status

**–** to activate a backup functionality (Level 4,5)

actions:

Examples:

state)

56 of 133

State

• shutdown all processes

pre-cleanup action (optional):

post-cleanup action (mandatory):

<span id="page-56-0"></span>**7.7 Deterministic Execution**

event-driven or cyclic; i.e. time-driven.

the behavior in the absence of errors.

given deadline (a point in time).

ways produces the same output.

depends on the system and on the safety goals.

calculation. For details see [7.7.2.](#page-58-0)

In real-time systems, deterministic execution often means, that a calculation of a given set of input data always produces a consistent output within a bounded time, i.e. the

In the context of [Execution Management](#page-11-1), the term "calculation" can apply to execution of a thread, a [Process](#page-11-4), or a group of [Processes](#page-11-4). The calculation can be

It is also worthwhile to note that determinism must be distinguished from other nonfunctional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines

There are multiple elements in determinism and here we distinguish them as follows:

• Time Determinism: The output of the calculation is always produced before a

• Data Determinism: Given the same input and internal state, the calculation al-

• Full Determinism: Combination of Time and Data Determinism as defined above.

In particular, deterministic behavior is important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

Expected use cases of the [AUTOSAR Adaptive Platform](#page-13-1) where such determinism

• Software Lockstep: To execute ASIL C/D applications with high computing performance demands, specific measures, such as software lockstep are required, due to high transient hardware error rates of high performance microprocessors. Software lockstep is a technique where the calculation is done redundantly through two different execution paths and the results are compared. To make the redundant calculations comparable, software lockstep requires a fully deterministic

• Reuse of verified software: The deterministic subsystem shows the same behavior on different platforms which satisfy the performance and resource needs of the subsystem, regardless of other differences in each environment, such as existence of unrelated applications. Examples include the different development and simulation platforms. Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem is deployed on and don't need to be repeated.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-56-1"></span>**7.7.1 Determinism**

behavior is reproducible.

is required include:

57 of 133

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve this, sufficient and guaranteed computing resources (processor time, memory, service response times etc.) should be assigned to the software entities that perform the calculation. For more information on resources see

Non-deterministic "best-effort" [Processes](#page-11-4) can request guaranteed minimum resources for basic functionality, and additionally can have maximum resources specified for monitoring purposes. However, if Time Determinism is requested, the resources must be guaranteed at any time, i.e. minimum and maximum resources are identical.

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this must be treated as an error and recovery actions must be initiated. In nondeterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can be tolerated and mitigated without dedicated error

Fully-Deterministic behavior additionally requires Data Determinism, however in many

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results always need to be exactly

A common approach to verify Data Determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent. Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-57-0"></span>**7.7.1.1 Time Determinism**

chapter [7.8.](#page-71-0)

management.

cases Time Determinism is sufficient.

the same, assuming the same initial internal state.

requiring the use of dedicated hardware.

<span id="page-57-1"></span>**7.7.1.2 Data Determinism**

<span id="page-57-2"></span>**7.7.1.3 Full Determinism**

58 of 133

Determinism must be guaranteed.

Currently, only Full Deterministic behavior of one [Process](#page-11-4) is supported. Determinism of a cluster of [Processes](#page-11-4) on one or even several machines needs extensions of the

Non-deterministic behavior may arise from different reasons; for example insufficient computing resources, or uncoordinated access of data, potentially by multiple threads running on multiple processor cores. The order in which the threads access such data

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculations, sporadic unrelated events, race conditions, deviating random numbers etc., i.e. for the same input and initial conditions it always produces the same result within

As explained in [7.7.1,](#page-56-1) future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specify mechanisms which support deterministic multithread execution to support high performance software lockstep so-

• Safety goals for Highly Automated Driving (HAD) systems can be up to ASIL D.

• High Performance Computing (HPC) demands can only be met by non automotive-grade, e.g. consumer electronics (CE), microprocessors, which have high transient hardware error rates compared to automotive-grade microcontrollers. Most likely no such microprocessor is available for ASIL above B, at

• To deal with high error rates, ASIL C/D HAD applications require specific measures, in particular software lockstep, where execution is done redundantly

• To make these redundant calculations comparable, software lockstep requires a

• To meet HPC demands, highly predictable and reliable multi-threading must be

Figure [7.13](#page-59-0) shows a simplified example for a possible software lockstep architecture.

Two redundant [Processes](#page-11-4), which run in an internal cycle, get in each cycle the same input data via regular interfaces of [Communication Management](#page-12-1) and produce (in

[Execution Management](#page-11-1) provides [DeterministicClient](#page-12-13) APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the absence of errors) the same results, due to full deterministic execution.

through two different paths and the result is compared to detect errors.

[Communication Management](#page-12-1), which have not been specified yet.

will affect the result, which makes it non-deterministic ("race condition").

<span id="page-58-0"></span>**7.7.2 Redundant Deterministic Execution**

lutions. Here are some additional rationales behind it:

least for the parts relevant to the design.

fully deterministic calculation as defined in [7.7.1.3.](#page-57-2)

a given time.

supported

59 of 133

random numbers. In case of software lockstep, the [DeterministicClient](#page-12-13) interacts with an optional software lockstep framework to ensure identical behavior of the redundantly executed [Processes](#page-11-4). [DeterministicClient](#page-12-13) interacts with [Commu-](#page-12-1)

For each execution cycle, the software lockstep framework synchronizes input data in cooperation with [Communication Management](#page-12-1), makes sure that random numbers and activation time stamps are identical for the redundantly executed [Processes](#page-11-4), synchronizes triggering of execution, and compares the output to detect failures (e.g. transient processor core or memory errors due to radiation) in one of the redundant [Processes](#page-11-4). This infrastructure layer can span over multiple hardware instances and

Details of the software lockstep framework are out of scope of the Adaptive Platform specification. The interaction with [DeterministicClient](#page-12-13) and [Communication](#page-12-1) [Management](#page-12-1) depends on hardware architecture and specific platform design and is a USP of platform providers; so this can only be partly specified in later releases.

user process

input data output data

synchronization with activation cycle

**DeterministicClient**

**software lockstep framework synchronize input and redundant execution, compare output**

<span id="page-59-0"></span>**redundant** user process

**Figure 7.13: Software Lockstep in a typical data flow processing**

In case of restart of one of the [Processes](#page-11-4) as an error recovery action due to errors detected when comparing the results, the internal states (i.e. internal memory) need to be resynchronized. To do so, both redundant [Processes](#page-11-4) might need to be re-

The [AUTOSAR Adaptive Platform](#page-13-1) needs to provide some library functions to support redundant deterministic execution with sufficient isolation. The library functions [\(](#page-12-13)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**DeterministicClient**

synchronization with activation cycle

**Communication Management** 

**Communication Management**

Figure [7.14](#page-60-0) zooms into one of the redundantly executed [Processes](#page-11-4).

[DeterministicClient](#page-12-13)) run in the context of the user [Process](#page-11-4).

[nication Management](#page-12-1) to synchronize data handling with cycle activation.

is implementation specific.

details not yet specified

60 of 133

initialized or even restarted.

data flow

user process producing data

AUTOSAR AP R19-11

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

<span id="page-60-0"></span>**Figure 7.14: Cyclic Deterministic Execution**

Cyclic [Process](#page-11-4) behavior is controlled by a wait point API. The API returns a code to control the process mode (register services/ service discovery/ init/ run/ terminate). The execution is triggered by the [DeterministicClient](#page-12-13), depending on a defined period or on received events. Within a [Process](#page-11-4), all input data is available via ara::com (polling-based access only) when execution starts and is stable over one execution

The workload can be deployed to a worker pool API, which allows deterministic execution of a set of container elements (e.g. data sets), which are processed in parallel by the same runnable object (i.e. application function). The runnable object is not allowed to exchange any information while it is running, i.e. it doesn't access data which can be altered by other instances of the runnable object to avoid race conditions. The runnable object instances can physically run in parallel or sequentially in any order. For details

Additional [DeterministicClient](#page-12-13) APIs provide random numbers and activiation time stamps. Common HAD algorithms use particle filters which require random numbers. If used from within the worker pool, the random numbers are assigned to specific container elements to allow deterministic redundant execution. The activation time stamps don't change until the [Process](#page-11-4) reaches its next wait point. For deterministic redundant execution, random number seeds and time stamps need to be synchronized.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::com ara::com

details not yet specified

**user process**

WaitForNextActivation()

cycle. For details see [7.7.3.1.](#page-62-0)

For details see [7.7.3.3](#page-66-0) and [7.7.3.4.](#page-66-1)

see [7.7.3.2.](#page-64-0)

61 of 133

Terminate

Run

Service Discovery Init

Services

AUTOSAR AP R19-11

workers joining

At the end of the execution cycle, the [Process](#page-11-4) returns to the wait point and waits for

The APIs of [DeterministicClient](#page-12-13) are standardized and provide abstraction of the application deployment on the actual hardware. The implementation is vendor specific and needs to be configured at integration time individually for each [Process](#page-11-4) which

The [DeterministicClient](#page-12-13) Class is only local to the [Process](#page-11-4). Therefore, there is

Different variants of the [DeterministicClient](#page-12-13) might work in a software lockstep environment or stand-alone, to support cyclic execution and deterministic worker pools.

**Figure 7.15: Deterministic Execution Interface**

This section describes the APIs shown in Figure [7.14,](#page-60-0) and how they need to be used by a [Process](#page-11-4) to execute deterministically, so the [Process](#page-11-4) can be transparently inte-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

currently no security concern foreseen for this API.

<span id="page-61-0"></span>**7.7.3 Cyclic Deterministic Execution**

grated into a software lockstep environment.

62 of 133

the next activation.

uses it.

<span id="page-62-0"></span>**7.7.3.1 Control of Cyclic Execution**

Client::WaitForNextActivation.

<span id="page-62-2"></span>[cesses](#page-11-4) in case they are executed redundantly.

ter each of the following sequential steps:

budget needs to be assigned.

no dedicated budget needs to be assigned.

[7.7.3.5\)](#page-67-0) needs to be assigned to the "Init" cycle.

wait for the next activation.

*[\(RS\\_EM\\_00052\)](#page-19-6)*

*[\(RS\\_EM\\_00052\)](#page-19-6)*

assigned.

63 of 133

<span id="page-62-1"></span>execution of the main thread code within a [Process](#page-11-4).

[Execution Management](#page-11-1) provides an API to trigger and control recurring, i.e. cyclic

**[SWS\_EM\_01301] Cyclic Execution** d[Execution Management](#page-11-1) shall provide a blocking wait point API DeterministicClient::WaitForNextActivation.c

After the [Process](#page-11-4) has been started by [Execution Management](#page-11-1), it reports ExecutionState kRunning (see [7.4.1\)](#page-28-1) and calls Deterministic-

The [Process](#page-11-4) executes one cycle when Deterministic-Client::WaitForNextActivation returns and then calls the API again to

A return value controls the internal lifecycle (e.g. init, run, terminate) of the [Process](#page-11-4), see Figure [7.14.](#page-60-0) The return codes are used to synchronize the behavior of two [Pro-](#page-11-4)

shall return a code to control the execution mode of the calling [Process](#page-11-4). Possible codes are kRegisterServices, kServiceDiscovery, kInit, kRun, and kTerminate.c

The [Process](#page-11-4) returns to DeterministicClient::WaitForNextActivation af-

**Register Services** – The [Process](#page-11-4) registers its communication services, i.e. the ser-

**Service Discovery** – The [Process](#page-11-4) does communication service discovery. This

**Init** – The [Process](#page-11-4) initializes its internal data structures. The worker pool (see

**Run** – The [Process](#page-11-4) performs one cycle of its normal cyclic execution. This can be

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[7.7.3.2\)](#page-64-0) can be accessed once or several time sequentially. A budget (see

repeated indefinitely. The worker pool (see [7.7.3.2\)](#page-64-0) can be accessed once or several times sequentially within a cycle. A budget (see [7.7.3.5\)](#page-67-0) needs to be

vices it offers via [Communication Management](#page-12-1). This should be the only occasion for performing service registering. No other functionality should be performed in this step to limit resource consumption and runtime, so no dedicated

should be the only occasion for performing service discovery, except a service needs to be replaced later (see ([\[SWS\\_EM\\_01304\]](#page-63-1)). No other functionality should be performed in this step to limit resource consumption and runtime, so

**[SWS\_EM\_01302] Cyclic Execution Control** dDeterministicClient::WaitForNextActivation

**Terminate** – The [Process](#page-11-4) prepares to terminate. The actual termination is performed according to [\[SWS\\_EM\\_01404\]](#page-30-1) or [\[SWS\\_EM\\_01405\]](#page-30-2), see section [7.4.2.](#page-30-0)

<span id="page-63-0"></span>**[SWS\_EM\_01303] Cyclic Execution Control Sequence** dThe return code of DeterministicClient::WaitForNextActivation shall follow this sequence: kRegisterServices, kServiceDiscovery, kInit, kRun, and kTerminate. Only the code kRun can

<span id="page-63-1"></span>**[SWS\_EM\_01304] Service Modification** dIn case a service which is accessed by the [Process](#page-11-4) needs to be replaced (e.g. due to unavailability) while the kRun cycles are executed, DeterministicClient::WaitForNextActivation shall return kServiceDiscovery once immediately after Deterministic-Client::WaitForNextActivation is called, and then continue with the normal

The service discovery update needs to be triggered by [Communication Manage](#page-12-1)[ment](#page-12-1) in an implementation specific way. Because the service discovery update runs in addition to the kRun execution within a kRun cycle, the worst case execution time estimation and budget assignment need to consider that kRun and kServiceDiscovery

The point in time when DeterministicClient::WaitForNextActivation returns with kRegisterServices, kServiceDiscovery, kInit, kRun (first kRun cycle only, otherwise see below) or kTerminate is implementation specific. In case of redundant

The activation behavior of the kRun-cycles can be realized by [Execution Manage](#page-11-1)[ment](#page-11-1) together with the [Communication Management](#page-12-1) as required by the safety con-

• Periodic activation means that Deterministic-Client::WaitForNextActivation returns periodically based on a defined

• Event-triggered activation means that Deterministic-Client::WaitForNextActivation returns based on the communicationevent-triggers that are configured for the [Process](#page-11-4) from the outside via [Communication Management](#page-12-1), e.g. by external units, events generated due to the arrival of data or timer events. Details are out of scope of the Adaptive

shall return with kRun when a configurable cycle time "cycleTimeValue" (see [De](#page-106-4)[terministicClient](#page-106-4)) has been reached since the last return with kRun (except the kRun-cycle needs to be interrupted or terminated by the implementation specific

— AUTOSAR CONFIDENTIAL —

<span id="page-63-2"></span>**[SWS\_EM\_01351] Execution Cycle Time** dDeterministicClient::WaitForNextActivation

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

might run sequentially within the configured execution cycle time (see below).

be returned repeatedly, i.e. more than once.c*[\(RS\\_EM\\_00052\)](#page-19-6)*

execution, the sequences need to be synchronized.

cept. Execution can be triggered via two distinct mechanisms.

kRun cycle.c*[\(RS\\_EM\\_00052\)](#page-19-6)*

period.

64 of 133

Platform specification.

<span id="page-63-3"></span>activation control).c*[\(RS\\_EM\\_00052\)](#page-19-6)*

**[SWS\_EM\_01352]**{DRAFT} **Execution Cycle Timeout** dIf the [Process](#page-11-4) calls DeterministicClient::WaitForNextActivation within a kRun cycle after the configured cycle time "cycleTimeValue" has been exceeded since the last activation, [Plat](#page-12-9)[form Health Management](#page-12-9) shall be notified about the timeout to initiate appropriate

<span id="page-64-1"></span>**[SWS\_EM\_01353]**{DRAFT} **Event-triggered Cycle Activation** dIf the configured cycle time "cycleTimeValue" is zero, Deterministic-Client::WaitForNextActivation shall be triggered by [Communication](#page-12-1) [Management](#page-12-1) to start the next kRun cycle. The trigger conditions are implementation

This cyclic behavior can be used in a software lockstep environment to initialize and trigger execution of redundant [Processes](#page-11-4) and compare the results after a cycle has finished. For redundant execution, the execution behavior and its budget (activation timing, computing time, computing resources) should be explicitly visible at integration

[Execution Management](#page-11-1) together with [Communication Management](#page-12-1) initiates service discovery so that in total the behavior is deterministic. Optionally, e.g. if necessary for a software lockstep implementation, all input data as received via [Communi](#page-12-1)[cation Management](#page-12-1) should be available when a cycle starts and guaranteed to be

<span id="page-64-2"></span>**[SWS\_EM\_01305] Worker Pool** d[Execution Management](#page-11-1) shall provide a blocking API DeterministicClient::RunWorkerPool to run a deterministic worker pool

The worker pool is triggered by the main-thread of the [Process](#page-11-4) in a sequential order. DeterministicClient::RunWorkerPool is blocking and therefore there is no parallelism between the main-thread and the worker pool. The user [Process](#page-11-4) is not allowed to create threads on its own by using normal POSIX mechanisms to avoid the risk of

DeterministicClient::RunWorkerPool registers a "worker" runnable object, along with its parameter object. The parameter contains a set of objects, which are processed in parallel by the same runnable object invoked from multiple workers (e.g. based on POSIX threads) in the pool (see Figure [7.16\)](#page-65-0). This means, the deterministic worker pool is used to process a set of container elements, which are the parameters to the worker. Each element in the container represents a job to be computed. The deterministic distribution of the elements to individual workers is done by using the

**[SWS\_EM\_01306] Processing Container Objects** dDeterministicClient::RunWorkerPool shall sequentially (using the iterator of input parameter "container") call a method workerRunnable(...) (input parameter

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

specific and evaluated by [Communication Management](#page-12-1).c*[\(RS\\_EM\\_00052\)](#page-19-6)*

time to configure [Execution Management](#page-11-1) accordingly.

to be used within the [Process](#page-11-4) execution cycle.c*[\(RS\\_EM\\_00053\)](#page-19-7)*

recovery actions.c*[\(RS\\_EM\\_00052\)](#page-19-6)*

deterministically consistent.

inducing indeterministic behavior.

<span id="page-64-0"></span>**7.7.3.2 Worker Pool**

<span id="page-64-3"></span>container iterator.

65 of 133

2

nd set of container elements

"runnableObj") on every element of "container", by using a worker pool of size

The implementation and size of the worker pool (i.e. number of threads) is hidden from the user. The Integrator decides about the size and the implementation and configures a parameter "numberOfWorkers" (see [DeterministicClient](#page-106-4)). The distribution of

> <span id="page-65-0"></span>worker runnable object

**Figure 7.16: Worker Pool Usage**

If the number of required container elements exceeds the number of workers (threads) in the deterministic worker pool, [Execution Management](#page-11-1) can use the worker pool several times sequentially (with unrestricted interleaving), which shall be transparent

To achieve Data Determinism, the parallel workers need to satisfy certain implementation properties, e.g. no exchange of data is allowed between the instances of the runnable object which are processed by the workers. For details see [\[12\]](#page-14-13). Other, more complex solutions which allow interaction between the workers would be possible, but they increase complexity, reduce utilization and transparency, and are error-prone re-

The worker pool runs within the [Process](#page-11-4) context of the caller of this API. It is designed as part of [Execution Management](#page-11-1) to guarantee the deterministic behavior by incor-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

porating it in the DeterministicClient::WaitForNextActivation cycle.

the worker threads to processor cores is left to the Operating System.

iterator

1 st set of container elements

worker pool worker worker worker worker

"numberOfWorkers".c*[\(RS\\_EM\\_00053\)](#page-19-7)*

parameter object (container)

to the user of the worker pool.

garding the deterministic behavior.

66 of 133

An example for the implementation of a worker runnable object can be found in [\[12\]](#page-14-13).

object would be the Kalman-filter).

<span id="page-66-0"></span>**7.7.3.3 Random Numbers**

deterministic redundant execution.

<span id="page-66-3"></span>in a lockstep environment (see [7.7.2\)](#page-58-0).

<span id="page-66-1"></span>**7.7.3.4 Time Stamps**

67 of 133

The aim is to abstract the data processing as far as possible, irrespective of the actual number of available parallel execution paths. Example: a task with N similar subtasks (e.g. N Kalman-filters). The task is assigned to the worker pool and the worker pool processes it using a given worker runnable object (in this example the worker runnable

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (worker runnable objects) could add unnecessary complexity and can lead to extremely heterogeneous runtime utilization, as each worker may have different computing time. This would complicate the planning

<span id="page-66-2"></span>**[SWS\_EM\_01308] Random Numbers** d[Execution Management](#page-11-1) shall provide an API DeterministicClient::GetRandom which provides "Deterministic" random numbers. 'Deterministic" means, that the provided random numbers are identical for [Processes](#page-11-4) which are executed redundantly, including within runnable objects being

If used from within DeterministicClient::RunWorkerPool, the random numbers are assigned to specific container elements, using the container iterator, to allow

The provision of the seeds for the pseudo random numbers generation is designed as part of [Execution Management](#page-11-1) to guarantee the deterministic behavior by incorpo-

Implementations of [DeterministicClient](#page-12-13) which do not need to support redundant

The deterministic user [Process](#page-11-4) might need timing information while cyclically (see [7.7.3.1\)](#page-62-0) processing its input data in the kRun cycle. The used time value may have an influence on the calculated results. Therefore, [Execution Management](#page-11-1) returns deterministic timestamps that represent the points in time when the current cycle was activated and when the next cycle will be activated, if this value is known. The timestamps are required to be identical for [Processes](#page-11-4) which are executed redundantly, e.g.

**[SWS\_EM\_01310] Get Activation Time** d[Execution Management](#page-11-1) shall provide an API DeterministicClient::GetActivationTime which provides a deterministic timestamp that represents the point in time when the current kRun cycle was activated by DeterministicClient::WaitForNextActivation (see

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

rating it in the DeterministicClient::WaitForNextActivation cycle.

execution can provide standard random numbers without specific properties.

of resource deployment, which is necessary for black-box integration.

processed by a worker pool (see [\[SWS\\_EM\\_01305\]](#page-64-2)).c*[\(RS\\_EM\\_00053\)](#page-19-7)*

[\[SWS\\_EM\\_01301\]](#page-62-1)). Deterministic means, that the timestamps are identical for [Pro](#page-11-4)[cesses](#page-11-4) which are executed redundantly. Subsequent calls within a cycle shall always

<span id="page-67-1"></span>**[SWS\_EM\_01311] Activation Time Unknown** dIf Deterministic-Client::GetActivationTime is called from outside a kRun cycle, [Execution](#page-11-1)

<span id="page-67-2"></span>**[SWS\_EM\_01312] Get Next Activation Time** d[Execution Management](#page-11-1) shall provide an API DeterministicClient::GetNextActivationTime which provides a deterministic timestamp that represents the point in time when the next kRun cycle will be activated by DeterministicClient::WaitForNextActivation (see [\[SWS\\_EM\\_01301\]](#page-62-1)). Deterministic means, that the timestamps are identical for [Pro](#page-11-4)[cesses](#page-11-4) which are executed redundantly. Subsequent calls within a cycle shall always

<span id="page-67-3"></span>**[SWS\_EM\_01313] Next Activation Time Unknown** dIn case the next activation time is not known when calling DeterministicClient::GetNextActivationTime, e.g. because of non-equidistant event-triggered activation, [Execution Management](#page-11-1)

To ensure Time Determinism (see [7.7.1.1\)](#page-57-0), i.e. to make sure that a cyclic deterministic execution within a [Process](#page-11-4) (see [7.7.3.1\)](#page-62-0) is finished at a given deadline we need:

• The integrator needs to assign appropriate resources to the [Process](#page-11-4).

now out of scope of the Adaptive Platform specification.

• [Execution Management](#page-11-1) supports deterministic multithreading to meet high

• The integrator needs to assign appropriate scheduling policies. Details and options other than standard POSIX scheduling policies (see [\[SWS\\_EM\\_01014\]](#page-75-1)) heavily depend on the used Operating System, are vendor specific, and are for

• The integrator needs to configure deadline monitoring, possibly execution budget monitoring, and appropriate recovery actions in case of violations. For more

To make sure that all [Processes](#page-11-4) which use the [Deterministic-](#page-12-13)[Client](#page-12-13) APIs get enough computing resources and can finish their cycle in time, it is in particular important to know when the worker pool (DeterministicClient::RunWorkerPool) is needed within a kInit and kRun DeterministicClient::WaitForNextActivation cycle. Also, a good computing resource utilization can only be achieved if usage of the workers (i.e. of available cores) can be distributed evenly over time. If the application code is known to the integrator, it should not be a problem to analyze the behavior and configure the system accordingly. However, if third party "black box" applications are delivered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

return the same value.c*[\(RS\\_EM\\_00053\)](#page-19-7)*

return the same value.c*[\(RS\\_EM\\_00053\)](#page-19-7)*

<span id="page-67-0"></span>**7.7.3.5 Real-Time Resources**

shall return kNotAvailable.c*[\(RS\\_EM\\_00053\)](#page-19-7)*

performance demand, see [7.7.3.2](#page-64-0)

details on resources see [7.8.](#page-71-0)

68 of 133

[Management](#page-11-1) shall return kNotAvailable.c*[\(RS\\_EM\\_00053\)](#page-19-7)*

integration, their resource demands need to be described in a standardized way, so the integrator has a rough idea about the distribution of resource consumption within a

To describe budget needs within the kInit and kRun cycle, we use a normalized value [NormalizedInstruction](#page-110-2) to specifiy runtime consumption on the target system.

[NormalizedInstruction](#page-110-2) does not reflext the actual number of code instructions,

The following parameters ([DeterministicClientResource](#page-107-1), see [TPS\_MANI\_- 01200] in [\[4\]](#page-14-5)) are relevant for describing the computing time budget needs of a [Pro-](#page-11-4)

The parameters are needed to be specified twice per [Process](#page-11-4) which uses [Deter](#page-12-13)[ministicClient](#page-12-13), once for the kInit cycle and once for the kRun cycles ([Determin-](#page-107-2)

This is the normalized runtime consumption on the target system within one cycle, assuming the "worst-case" runtime where the workers would be executed

Defines how much faster the calculations within one cycle can be finished if *numberOfWorkers* (see [7.7.3.2\)](#page-64-0) are physically available, i.e. if enough cores were

This is the normalized sequential runtime at the beginning of the cycle (which mostly cannot be parallelized), before the main usage of the worker pool starts.

This is the normalized sequential runtime at the end of the cycle (which mostly

cannot be parallelized), after the main usage of the worker pool has ended.

The [Process](#page-11-4) uses the worker pool mainly in the middle of the cycle. The first 100 (normalized) instructions are mostly sequential, the next 275 instructions have a benefit when using the worker pool, and the last 125 instructions are mostly sequential again.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

available on the machine to perform parallel execution of all workers.

DeterministicClient::WaitForNextActivation-cycle.

but allows the description of comparative resource needs.

[NormalizedInstruction](#page-110-2) = runtime in sec \* clock frequency in Hz

[cess](#page-11-4) which uses DeterministicClient::RunWorkerPool.

[isticClientResourceNeeds](#page-107-2), and [TPS\_MANI\_01199]).

• *speedup* = sequental runtime / parallelized runtime

• *sequentialInstructionsBegin* [NormalizedInstructions]

• *sequentialInstructionsEnd* [NormalizedInstructions]

The average speedup, over the complete 500 instructions is 1.3.

• *numberOfInstructions* [NormalizedInstructions]

sequentially.

**Examples**

**Example 7.4**

69 of 133

end of cycle

end of cycle

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

NormalizedInstructions

thread

• *numberOfInstructions* = 500

• *sequentialInstructionsBegin* = 100

• *sequentialInstructionsEnd* = 125

100

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 200

• *sequentialInstructionsEnd* = 0

• *numberOfWorkers* = 2

0 375 500

0 200

**Figure 7.18: No benefit from worker pool**

— AUTOSAR CONFIDENTIAL —

main thread

workers main

**Figure 7.17: Worker pool used in middle of cycle**

The [Process](#page-11-4) runs sequentially throughout most of the cycle and does not benefit in using the worker pool, i.e. the overhead of using the worker pool compensates the

• *numberOfWorkers* = 2

main thread

• *speedup* = 1.3

begin of cycle

**Example 7.5**

parallelization gain.

• *speedup* = 1

begin of cycle

**Example 7.6**

70 of 133

AUTOSAR AP R19-11

NormalizedInstructions

end of cycle

The [Process](#page-11-4) fully utilizes the worker pool throughout the cycle.

0 200

**Figure 7.19: Full utilization of worker pool**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

workers

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 0

• *sequentialInstructionsEnd* = 0

• *numberOfWorkers* = 3

• *speedup* = 2.9

begin of cycle

71 of 133

AUTOSAR AP R19-11

NormalizedInstructions

Despite the correct behavior of a particular [Adaptive Application](#page-13-2) in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [\[RS\\_EM\\_00002\]](#page-18-8). As [AUTOSAR Adaptive Platform](#page-13-1) also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key property to

However, [AUTOSAR Adaptive Platform](#page-13-1) cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly

In addition, it is important to consider that [Execution Management](#page-11-1) is only responsible for the correct configuration of the [Machine](#page-13-4). However, enforcing the associated restrictions is usually done by either the [Operating System](#page-12-0) or another [Applica-](#page-11-2)

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to [Processes](#page-11-4). The re-

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the [Processes](#page-11-4) need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the preintegration stage of the [Execution Manifest](#page-12-5)) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific task, e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-71-0"></span>**7.8 Resource Limitation**

depends on the used Operating System.

[tion](#page-11-2) like the Persistency service.

<span id="page-71-1"></span>**7.8.1 Resource Configuration**

out of scope for this specification.

• Application Developer

72 of 133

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

group of [Processes](#page-11-4).

[7.8.3.1.](#page-74-1)

73 of 133

context.

• Integrator

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the [Processes](#page-11-4) to be configured. The integrator should assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-11-5) configuration, see section [7.5.](#page-39-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running [Processes](#page-11-4), assuming they are actually used by the [Processes](#page-11-4), several

**–** Assignment of resource criticality to [Processes](#page-11-4), depending on safety and

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of [Processes](#page-11-4) with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical [Processes](#page-11-4) might not. For details see section

**–** If the summarized maximum RAM needs of all [Processes](#page-11-4), which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical [Processes](#page-11-4) cannot just be removed without compromising the [Process](#page-11-4). However, it should be ensured that [Processes](#page-11-4) with high criticality have ready access to their maximum resources at any time, while lower criticality [Processes](#page-11-4) need to share the remaining resources. For details see [7.8.3.4.](#page-76-0)

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a [ResourceGroup](#page-12-10). It may have several properties configured to enable restricting [Applications](#page-11-2) running in the group. Subsequently, each [Process](#page-11-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

is required to belong to a [ResourceGroup](#page-12-10), clarifying how the [Application](#page-11-2) will be

**[SWS\_EM\_02102]**{DRAFT} **Memory control** d[Execution Management](#page-11-1) shall configure the maximum amount of RAM available globally for all [Processes](#page-11-4) belonging to each [ResourceGroup](#page-12-10) when defined in the configuration, before loading a [Process](#page-11-4)

If a [ResourceGroup](#page-12-10) does not have a configured RAM limit, then the [Processes](#page-11-4) are

**[SWS\_EM\_02103]**{DRAFT} **CPU usage control** d[Execution Management](#page-11-1) shall configure the maximum amount of CPU time available globally for all [Processes](#page-11-4) belonging to each [ResourceGroup](#page-12-10) when defined in the configuration, before loading a

If [ResourceGroup](#page-12-10) does not have a configured CPU usage limit, then the [Processes](#page-11-4)

As far as technically possible, the resources which are actually used by a [Process](#page-11-4) should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.8.3.1.](#page-74-1) For RAM monitoring see [7.8.3.4.](#page-76-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

• Detection of misbehavior of the monitored [Process](#page-11-4) to initiate appropriate recovery actions, like [Process](#page-11-4) restart or state change, to maintain the provided

• Protection of other parts of the system by isolating the erroneous [Processes](#page-11-4)

• The resource limit violation or deadline miss is considered a failure and recovery actions may need to be initiated. Therefore the specific violation gets reported to the Platform Health Management, which then starts recovery actions which have been configured beforehand. This will be the standard option for deterministic

For [Processes](#page-11-4) which are attempting to exceed their configured maximum resource

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

<span id="page-73-1"></span>constrained at the system level.

<span id="page-73-0"></span>**7.8.2 Resource Monitoring**

from this [ResourceGroup](#page-12-10).c*[\(RS\\_EM\\_00005\)](#page-18-9)*

are provided by Platform Health Management.

subsystems (see [7.7.1\)](#page-56-1).

74 of 133

Resource monitoring can serve several purposes, e.g.

functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

needs (see [7.8.1\)](#page-71-1), one of the following alternatives is valid:

[Process](#page-11-4) from this [ResourceGroup](#page-12-10).c*[\(RS\\_EM\\_00005\)](#page-18-9)*

<span id="page-73-2"></span>only bound by their implicit memory limit.

• For [Processes](#page-11-4) without hard deadlines, resource violations sometimes can be mitigated without dedicated error recovery actions, e.g. by interrupting execution

• If the OS provides a way to limit resource consumption of a [Process](#page-11-4) or a group of [Processes](#page-11-4) by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed [Processes](#page-11-4). When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a process by its threads. Generally speaking, [Operat](#page-12-0)[ing System](#page-12-0)s use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

<span id="page-74-3"></span>**[SWS\_EM\_02104]**{DRAFT} **Core affinity** d[Execution Management](#page-11-1) shall configure the Core affinity of the [Process](#page-11-4) initial thread restricting it to a sub-set of cores in the

Requirement [\[SWS\\_EM\\_02104\]](#page-74-3) permits the initial thread (the "main" thread of the process) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the [Operating System](#page-12-0) the sub-set could be a single core. If the [Operating](#page-12-0) [System](#page-12-0) does not support binding to specific cores then the only supported sub-set is

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and continue at a later point in time.

[AUTOSAR Adaptive Platform](#page-13-1).

maximum resource needs are guaranteed.

<span id="page-74-1"></span>**7.8.3.1 CPU Usage**

<span id="page-74-2"></span>**7.8.3.2 Core Affinity**

system.c*[\(RS\\_EM\\_00008\)](#page-18-10)*

the entire set of cores.

75 of 133

<span id="page-74-0"></span>**7.8.3 Application-level Resource configuration**

can be configured by [Execution Management](#page-11-1).

Currently available POSIX-compliant [Operating System](#page-12-0)s offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the [AUTOSAR](#page-13-1) [Adaptive Platform](#page-13-1) to enforce a particular scheduling strategy for an entire pro-

**[SWS\_EM\_01014]**{DRAFT} **Scheduling policy** d[Execution Management](#page-11-1) shall support the configuration of the scheduling policy when launching a [Process](#page-110-0), based

For the detailed definitions of these policies, refer to [\[13\]](#page-14-14). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It should not be assumed that the scheduling behavior is compatible between different [AUTOSAR Adaptive Platform](#page-13-1) implementations, except that it is

• **[SWS\_EM\_01041]**{DRAFT} **Scheduling FIFO** d[Execution Management](#page-11-1) shall be able to configure FIFO scheduling using policy SCHED\_FIFO.c*[\(RS\\_EM\\_-](#page-18-8)*

<span id="page-75-4"></span>• **[SWS\_EM\_01042]**{DRAFT} **Scheduling Round-Robin** d[Execution Man](#page-11-1)[agement](#page-11-1) shall be able to configure round-robin scheduling using policy

<span id="page-75-5"></span>• **[SWS\_EM\_01043]**{DRAFT} **Scheduling Other** d[Execution Management](#page-11-1) shall be able to configure non real-time scheduling using policy SCHED\_OTHER.c

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. While the aim is to limit CPU time for a process, schedul-

Note that while [Execution Management](#page-11-1) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the [Process](#page-11-4) itself

**[SWS\_EM\_01015]**{DRAFT} **Scheduling priority** d[Execution Management](#page-11-1) shall support the configuration of a scheduling priority when launching a [Process](#page-110-0), based

The available priority range and actual meaning of the scheduling priority depends on the selected scheduling policy, see [constr\_1692], [TPS\_MANI\_01061] and [TPS\_-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

on information provided by the [Execution Manifest](#page-12-5).c*[\(RS\\_EM\\_00002\)](#page-18-8)*

on information provided by the [Execution Manifest](#page-12-5).c*[\(RS\\_EM\\_00002\)](#page-18-8)*

be configured individually, depending on the chosen OS.

<span id="page-75-3"></span>a non real-time scheduling policy in a given implementation.

<span id="page-75-0"></span>**7.8.3.3 Scheduling**

<span id="page-75-1"></span>cess, but only for its first thread.

*[00002\)](#page-18-8)*

SCHED\_RR.c*[\(RS\\_EM\\_00002\)](#page-18-8)*

<span id="page-75-2"></span>to properly configure secondary threads.

*[\(RS\\_EM\\_00002\)](#page-18-8)*

ing policies apply to threads.

MANI\_01188] in [\[4\]](#page-14-5).

76 of 133

**7.8.3.3.1 Resource Management**

deterministic and best-effort subsystems.

<span id="page-76-0"></span>**7.8.3.4 Memory Budget and Monitoring**

respective [Process](#page-11-4) execution.

77 of 133

*[\(RS\\_EM\\_00005\)](#page-18-9)*

where monitoring is a voluntary, configured property.

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as error, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

To guarantee Full Determinism for the entire system, it is important to ensure Freedom

**[SWS\_EM\_02106]**{DRAFT} **ResourceGroup assignment** d[Execution Manage](#page-11-1)[ment](#page-11-1) shall configure the [Process](#page-11-4) according to its [ResourceGroup](#page-12-10) membership.c

To render a function, a [Process](#page-11-4) requires the availability of some amount of memory for its usage (mainly code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and

While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a range of memory that was previously unused should now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the [Process](#page-11-4) under scope, to make it available to

[Execution Management](#page-11-1) should ensure that the entire memory range that deterministic [Processes](#page-11-4) may be using is available at the start and for the whole duration of the

In order to provide sufficient memory at the beginning of the execution of a [Process](#page-11-4),

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of processes cannot adversely affect the behavior of other processes.

<span id="page-76-1"></span>from Interference, which the [ResourceGroup](#page-12-10) contribute to ensure.

provide them to other [Processes](#page-11-4) when the memory is no longer used.

other [Processes](#page-11-4). This is detrimental to an overall system determinism.

Applications not configured to be deterministic may be mapped on-demand.

<span id="page-76-2"></span>some properties may need to be defined for each [Process](#page-11-4).

**[SWS\_EM\_02107]**{DRAFT} **Maximum heap** d[Execution Management](#page-11-1) shall con-

Heap memory is used for dynamic memory allocation inside a [Process](#page-11-4) e.g. through

**[SWS\_EM\_02108]**{DRAFT} **Maximum system memory usage** d[Execution Man](#page-11-1)[agement](#page-11-1) shall configure the Maximum system memory usage of the [Process](#page-11-4).c*[\(RS\\_-](#page-18-9)*

System memory can be used to create extra resources like file handles or semaphores,

**[SWS\_EM\_02109]**{DRAFT} **Process pre-mapping** d[Execution Management](#page-11-1) shall pre-map a [Process](#page-11-4) if required by the corresponding [Execution Manifest](#page-12-5).c

Fully pre-mapping a [Process](#page-11-4) ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This helps providing Time Determinism during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be corrupted and part

The working folder of a process is not defined by configuration but rather is deliberately left as an implementation-specific element. The required PSE51 POSIX profile does not define that an (Adaptive) [Application](#page-11-2) may use the path or file argument for any function using a file pathname (e.g., open), instead only to specify the name of the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

figure the Maximum heap usage for the [Process](#page-11-4).c*[\(RS\\_EM\\_00005\)](#page-18-9)*

<span id="page-77-1"></span>malloc()/free() and new/delete.

<span id="page-77-2"></span>as well as creating new threads.

of the [Process](#page-11-4) may not be loadable anymore.

object without any file system semantics implied.

*[EM\\_00005\)](#page-18-9)*

*[\(RS\\_EM\\_00005\)](#page-18-9)*

<span id="page-77-0"></span>**7.8.3.5 Working Folder**

78 of 133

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

The model adopted for Execution Management is outlined in [\[14\]](#page-14-15).

scope of this document and are not further addressed.

<span id="page-78-0"></span>**7.9 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

AUTOSAR Adaptive Platform.

native behavior in case of deviations.

<span id="page-78-3"></span>**7.9.3 Threat Model**

79 of 133

chine and Process Life Cycle Management.

<span id="page-78-1"></span>**7.9.1 Introduction**

tolerance.

<span id="page-78-2"></span>**7.9.2 Scope**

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

80 of 133

From a security perspective, it is essential that all software executed on the Adaptive Platform is trusted, i.e. the integrity and authenticity of the software is ensured. [Execution Management](#page-11-1) - as the entity responsible for [Process](#page-11-4) creation - shall

A key requirement for a trusted Adaptive Platform is a Trust Anchor on the [Machine](#page-13-4) that is authentic by definition (hence that alternative name, "root of trust"). A Trust Anchor is often realized as a public key stored in a secure environment, e.g. in nonmodifiable persistent memory or in an HSM. The trust has to be passed to [Execution](#page-11-1) [Management](#page-11-1) by appropriate means, e.g. by a chain of trust. If the [Machine](#page-13-4) does not

<span id="page-80-2"></span>exhibit a Trust Anchor, it cannot be ensured that the Adaptive Platform is trusted.

[\[SWS\\_EM\\_02308\]](#page-83-1), [\[SWS\\_EM\\_02309\]](#page-83-2).c*[\(RS\\_EM\\_00014\)](#page-19-0)*

functionalities or a trusted third-party process

functionalities or a trusted third-party process

<span id="page-80-7"></span>[cution Manifests](#page-12-5) are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

A [Trusted Platform](#page-13-7) can be realized e.g. (but not limited to) by

• Verification of the complete Ramdisk by the Bootloader

**[SWS\_EM\_02299]**{DRAFT} **Availability of a Trust Anchor** dIf there is no Trust Anchor available on the [Machine](#page-13-4), the following requirements may be ignored: [\[SWS\\_EM\\_02300\]](#page-80-3), [\[SWS\\_EM\\_02301\]](#page-80-4), [\[SWS\\_EM\\_02302\]](#page-80-5), [\[SWS\\_EM\\_02303\]](#page-80-6), [\[SWS\\_EM\\_02304\]](#page-80-7), [\[SWS\\_EM\\_02305\]](#page-82-1), [\[SWS\\_EM\\_02306\]](#page-82-2), [\[SWS\\_EM\\_02307\]](#page-83-0),

There are many ways to verify the integrity and authenticity of the Adaptive Platform.

• Verification of individual [Executables](#page-11-3) and data files, e.g. using OS-

• Verification of individual memory pages upon being loaded, e.g. using OS-

<span id="page-80-3"></span>**[SWS\_EM\_02300]**{DRAFT} **Integrity and Authenticity of processed [Machine](#page-12-4) [Manifest](#page-12-4)** d[Execution Management](#page-11-1) shall ensure that the integrity and authentic-

<span id="page-80-4"></span>**[SWS\_EM\_02301]**{DRAFT} **Integrity and Authenticity of each [Executable](#page-11-3)** d[Exe](#page-11-1)[cution Management](#page-11-1) shall ensure that for every [Process](#page-11-4) that is about to be started, the integrity and authenticity of the [Executable](#page-11-3) itself are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-80-5"></span>**[SWS\_EM\_02302]**{DRAFT} **Integrity and Authenticity of shared objects** d[Execu](#page-11-1)[tion Management](#page-11-1) shall ensure that for every [Process](#page-11-4) that is about to be started, the integrity and authenticity of each related shared object are checked.c*[\(RS\\_EM\\_-](#page-19-0)*

**[SWS\_EM\_02303]**{DRAFT} **Integrity and Authenticity of processed [Execution](#page-12-5) [Manifests](#page-12-5)** d[Execution Management](#page-11-1) shall ensure that for every [Process](#page-11-4) that is about to be started, the integrity and authenticity of its corresponding processed [Exe-](#page-12-5)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ity of the processed [Machine Manifest](#page-12-4) are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-80-0"></span>**7.10 Security**

take over this task.

<span id="page-80-6"></span>*[00014\)](#page-19-0)*

81 of 133

<span id="page-80-1"></span>**7.10.1 Trusted Platform**

**[SWS\_EM\_02304]**{DRAFT} **Integrity and Authenticity of processed [Service](#page-12-7) [Instance Manifests](#page-12-7)** d[Execution Management](#page-11-1) shall ensure that for every [Pro](#page-11-4)[cess](#page-11-4) that is about to be started, the integrity and authenticity of its corresponding

• [Executables](#page-11-3): Modifying the Executable itself allows an attacker to execute ar-

• Manifests: [Machine Manifests](#page-12-4), [Execution Manifests](#page-12-5) and [Service](#page-12-7) [Instance Manifests](#page-12-7) describe what and how something should be executed

• Shared Objects: Shared objects contain [Executable](#page-11-3) code that is executed within the context of the [Process](#page-11-4). A modified shared object could consequently

In order to establish a [Trusted Platform](#page-13-7), it must be ensured that only trusted software is launched. Therefore, a system designer has to ensure that [Execution Man](#page-11-1)[agement](#page-11-1) is started authentically. For instance, this could be realized by a chain of trust

[Execution Management](#page-11-1) in turn shall ensure that all [Executable](#page-11-3) code on the Adaptive Platform is authenticated before being executed. The complete authenticated

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

processed [Service Instance Manifests](#page-12-7) are checked.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

and are thus an obvious attack vector on the Adaptive Platform;

bitrary code on the machine;

be used to compromise the system.

as described in [\[15\]](#page-15-1).

82 of 133

start-up sequence looks like this:

From a security perspective, the rationale for choosing these items is as follows:

Trust Anchor authenticates and starts Bootloader

Bootloader authenticates and starts OS

OS authenticates and starts Execution Management

Execution Management authenticates the Processed Manifests, reads them and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

After successful authentication of Execution Manifest and Application Executables, processes of Application Executables are instantiated based on the startup order.

**Figure 7.21: Authenticated start-up sequence**

The integrity and authenticity of persistent data stored by applications is not considered here. The [Functional Cluster](#page-13-5) Persistency takes care of the integrity of this data.

If the integrity and authenticity has been verified successfully, the system shall continue with its regular start-up process. If the integrity and authenticity check has failed, however, [Execution Management](#page-11-1) shall offer a configuration option on how to proceed

**[SWS\_EM\_02305]**{DRAFT} **Failed authenticity checks** d[Execution Management](#page-11-1) shall offer two modes for handling failed authenticity checks: Monitoring Mode and

The configuration of the two modes is done via the [Machine Manifest](#page-12-4). The configuration option shall only be processed after the integrity and authenticity of the [Machine](#page-12-4)

**[SWS\_EM\_02306]**{DRAFT} **Machine Manifest** d[Execution Management](#page-11-1) shall stop the start-up sequence of the Adaptive Platform if the integrity or authenticity check

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of the processed [Machine Manifest](#page-12-4) has failed.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-82-0"></span>**7.10.1.1 Handling of failed authenticity checks**

<span id="page-82-1"></span>with the start-up process.

Strict Mode.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

<span id="page-82-2"></span>[Manifest](#page-12-4) have been verified.

83 of 133

In Monitoring Mode, the integrity and authenticity checks are performed, but the startup process is not affected. Hence, the Adaptive Platform starts up even if the file

Monitoring Mode is useful when the integrator wants the system to keep running, even if the platform is not considered trusted. In this case, the integrator might use additional measures outside the scope of Adaptive AUTOSAR, like e.g. restricted key access

Monitoring Mode is also useful during development phase, when frequent changes on the Adaptive Platform are performed and keeping the authentication tag (e.g. signa-

In Strict Mode, the Adaptive Platform ensures that no [Processes](#page-11-4) are executed, where the integrity and authenticity of the corresponding [Executable](#page-11-3), manifests or linked

**[SWS\_EM\_02307]**{DRAFT} **Strict Mode - Execution manifest** dIn Strict Mode, [Ex](#page-11-1)[ecution Management](#page-11-1) shall not initiate the execution of an Executable if the integrity or authenticity check of the corresponding processed [Execution Manifest](#page-12-5) has

**[SWS\_EM\_02308]**{DRAFT} **Strict Mode - Service Instance manifests** dIn Strict Mode, [Execution Management](#page-11-1) shall not initiate the execution of an Executable if the integrity or authenticity check of at least one of the corresponding processed [Ser-](#page-12-7)

<span id="page-83-2"></span>**[SWS\_EM\_02309]**{DRAFT} **Strict Mode - Executables** dIn Strict Mode, [Execution](#page-11-1) [Management](#page-11-1) shall execute code only if its integrity and authenticity check was suc-

Executable code can be provided by executables, but also by shared objects that are

Example: Consider an Adaptive Platform in Strict Mode. [Execution Management](#page-11-1) has started several [Executables](#page-11-3) after successfully verifying the integrity and authenticity of the [Executable](#page-11-3), its related shared objects and its processed [Execution](#page-12-5) [Manifest](#page-12-5). Now, [Execution Management](#page-11-1) wants to start another [Executable](#page-11-3), where the authenticity check has failed. [Execution Management](#page-11-1) does not launch this [Executable](#page-11-3), because it is not trusted. The other [Executables](#page-11-3) that passed the authenticity check may however continue to run. When [Execution Management](#page-11-1) attempts to start another [Executable](#page-11-3) it can be started as long as all authenticity checks

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[vice Instance Manifests](#page-12-7) has failed.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

**7.10.1.1.1 Monitoring Mode**

system has been compromised.

tures) valid is a tedious task.

**7.10.1.1.2 Strict Mode**

<span id="page-83-0"></span>library could not be verified.

<span id="page-83-1"></span>failed.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

cessful.c*[\(RS\\_EM\\_00014\)](#page-19-0)*

linked by the executable.

are passed.

84 of 133

when using an HSM that supports this feature.

Management, it reports ExecutionState kRunning.

acknowledges the request (by reporting k Terminating to Execution Management.

<span id="page-84-0"></span>**8 API specification**

<span id="page-84-1"></span>**8.1 Type Definitions**

<span id="page-84-5"></span>**[SWS\_EM\_02000]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint8\_t

*Values:*

c*[\(RS\\_EM\\_00103\)](#page-20-4)*

ported by it.

85 of 133

<span id="page-84-3"></span>**8.1.2 ActivationReturnType**

<span id="page-84-4"></span>**[SWS\_EM\_02201]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint8\_t

*Symbol:* ara::exec::ActivationReturnType

*Scope:* namespace ara::exec

*Symbol:* ara::exec::ExecutionState *Scope:* namespace ara::exec

*Header file:* #include "ara/exec/execution\_client.h"

*Syntax:* enum class ExecutionState : uint8\_t {...};

*Description:* Defines the internal states of a Process (see 7.3.1). Scoped Enumeration of uint8\_t .

Please note that ExecutionState includes only states reportable by the [Process](#page-11-4) to [Execution Management](#page-11-1) and therefore does not include enumerations e.g. the "Initializing" state mentioned in figure [7.3](#page-28-4) and [7.9,](#page-47-1) which are an implied states for [Execu](#page-11-1)[tion Management](#page-11-1). The Initializing state starts when [Process](#page-11-4) is first scheduled (so no code executed yet) and ends when kRunning is reported ([\[SWS\\_EM\\_01004\]](#page-30-5)). The Terminating state starts when [Process](#page-11-4) first reports kTerminating or termination is requested by [Execution Management](#page-11-1) and ends when the [Process](#page-11-4) terminates ([\[SWS\\_EM\\_01404\]](#page-30-1) and [\[SWS\\_EM\\_01405\]](#page-30-2)). For the reasons mentioned, [Execution](#page-11-1) [Management](#page-11-1) assumes that [Process](#page-11-4) is in initializing state until kRunning will be re-

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kRunning= 0 After a Process has been started by Execution

kTerminating= 1 On receipt of SIGTERM, a Reporting Process

<span id="page-84-2"></span>**8.1.1 ExecutionState**

services(this must be the only occasion for

discovery (this must be the only occasion for

performing service registering)

performing service discovery)

4

kTerminate= 4 application shall terminate

*Description:* Defines the return codes for WaitForNextActivation operations. Scoped Enumeration of uint8\_t .

*Syntax:* enum class ActivationTimeStampReturnType : uint8\_t {...};

*Description:* Defines the return codes for "get activation timestamp" operations. Scoped Enumeration of

The Execution State API provides the functionality for a [Process](#page-11-4) to report its state to

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kNotAvailable= 1 –

kRegisterServices= 0 application shall register communication

kServiceDiscovery= 1 application shall do communication service

kInit= 2 application shall initialize its internal data structures (once) kRun= 3 application shall perform its normal operation

*Syntax:* enum class ActivationReturnType : uint8\_t {...};

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-85-0"></span>**8.1.3 ActivationTimeStampReturnType**

*Symbol:* ara::exec::ActivationTimeStampReturnType

*Values:* kSuccess= 0 –

*Header file:* #include "ara/exec/deterministic\_client.h"

uint8\_t .

<span id="page-85-3"></span>**[SWS\_EM\_02202]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint8\_t

<span id="page-85-1"></span>**8.2 Class Definitions**

<span id="page-85-2"></span>**8.2.1 ExecutionClient class**

<span id="page-85-4"></span>the [Execution Management](#page-11-1).

**[SWS\_EM\_02001]**{DRAFT} d

c*[\(RS\\_EM\\_00053\)](#page-19-7)*

86 of 133

*Scope:* namespace ara::exec

*Values:*

c*[\(RS\\_EM\\_00052\)](#page-19-6)*

*Kind:* class

c*[\(RS\\_EM\\_00103\)](#page-20-4)*

*Symbol:* ara::exec::ExecutionClient *Scope:* namespace ara::exec

*Syntax:* class ExecutionClient final {...};

*Description:* Class to implement operations on Execution Client. .

*Header file:* #include "ara/exec/execution\_client.h"

<span id="page-86-0"></span>**8.2.1.1 ExecutionClient::ExecutionClient**

*Scope:* class ara::exec::ExecutionClient *Syntax:* ExecutionClient () noexcept;

*Header file:* #include "ara/exec/execution\_client.h"

<span id="page-86-1"></span>**8.2.1.2 ExecutionClient::~ExecutionClient**

*Scope:* class ara::exec::ExecutionClient *Syntax:* ~ExecutionClient () noexcept;

*Header file:* #include "ara/exec/execution\_client.h" *Description:* Destructor of the Execution Client instance. .

<span id="page-86-2"></span>**8.2.1.3 ExecutionClient::ReportExecutionState**

*Symbol:* ara::exec::ExecutionClient::~ExecutionClient()

*Symbol:* ara::exec::ExecutionClient::ExecutionClient()

*Description:* Constructor that creates the Execution Client. .

*Notes:* Constructor for ExecutionClient which opens the Execution Management communication

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

instance of this class to report its state

channel (e.g. POSIX FIFO) for reporting the Execution State. Each Process shall create an

<span id="page-86-5"></span>**[SWS\_EM\_02030]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-86-3"></span>**[SWS\_EM\_02002]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-86-4"></span>**[SWS\_EM\_02003]**{DRAFT} d

c*[\(RS\\_EM\\_00103\)](#page-20-4)*

87 of 133

c*[\(RS\\_EM\\_00103\)](#page-20-4)*

an ErrorCode containing either one of the specified

errors or a void-value.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-87-0"></span>**8.2.2 DeterministicClient class**

*Symbol:* ara::exec::DeterministicClient *Scope:* namespace ara::exec

*Syntax:* class DeterministicClient {...}; *Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-87-1"></span>**8.2.2.1 DeterministicClient::DeterministicClient**

*Symbol:* ara::exec::DeterministicClient::DeterministicClient()

*Syntax:* DeterministicClient () const noexcept;

*Scope:* class ara::exec::DeterministicClient

*Description:* Class to implement operations on Deterministic Client .

c*[\(RS\\_EM\\_00103\)](#page-20-4)*

**[SWS\_EM\_02210]** d

c*[\(RS\\_EM\\_00052\)](#page-19-6)*

<span id="page-87-3"></span>**[SWS\_EM\_02211]** d

88 of 133

*Kind:* function

*Exception Safety:* noexcept

*Kind:* class

*Scope:* class ara::exec::ExecutionClient

*Header file:* #include "ara/exec/execution\_client.h"

const noexcept;

*Symbol:* ara::exec::ExecutionClient::ReportExecutionState(ExecutionState state)

*Parameters (in):* state Value of the Execution State

*Errors:* ara::exec::ExecErrc::kGeneralError if some unspecified error occurred

*Description:* Interface for a Process to report its internal state to Execution Management.

<span id="page-87-2"></span>for cyclic deterministic execution has to instantiate this class.

*Syntax:* ara::core::Result<void> ReportExecutionState (ExecutionState state)

*Return value:* ara::core::Result< void > An instance of ara::core::Result. The instance holds

The DeterministicClient class provides the functionality for an [Application](#page-11-2) to run a cyclic deterministic execution, see [7.7.3.](#page-61-0) Each [Process](#page-110-0) which needs support

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4

channel (e.g. POSIX FIFO) to access a wait point for cyclic execution, a worker pool,

*Description:* Constructor for DeterministicClient which opens the Execution Management communication

deterministic random numbers and time stamps .

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-88-0"></span>**8.2.2.2 DeterministicClient::~DeterministicClient**

*Symbol:* ara::exec::DeterministicClient::~DeterministicClient()

*Syntax:* ~DeterministicClient () const noexcept;

<span id="page-88-1"></span>**8.2.2.3 DeterministicClient::WaitForNextActivation**

*Symbol:* ara::exec::DeterministicClient::WaitForNextActivation()

*Syntax:* ActivationReturnType WaitForNextActivation () const noexcept;

*Description:* Blocks and returns with a process control value when the next activation is triggered by the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Scope:* class ara::exec::DeterministicClient

*Return value:* ActivationReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

Runtime .

<span id="page-88-2"></span>**8.2.2.4 DeterministicClient::RunWorkerPool**

*Scope:* class ara::exec::DeterministicClient

*Header file:* #include "ara/exec/deterministic\_client.h" *Description:* Destructor of the Deterministic Client instance .

c*[\(RS\\_EM\\_00052,](#page-19-6) [RS\\_EM\\_00053\)](#page-19-7)*

<span id="page-88-3"></span>**[SWS\_EM\_02215]** d

<span id="page-88-4"></span>**[SWS\_EM\_02216]** d

c*[\(RS\\_EM\\_00052\)](#page-19-6)*

<span id="page-88-5"></span>**[SWS\_EM\_02220]** d

89 of 133

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00052,](#page-19-6) [RS\\_EM\\_00053\)](#page-19-7)*

worker-Runnable (...), which will be called on every

interface with - begin() - end() - operator\*()

*Symbol:* ara::exec::DeterministicClient::RunWorkerPool(Worker &runnableObj, Container &container)

*Syntax:* Void RunWorkerPool (Worker &runnableObj, Container &container) const

*Description:* Uses a worker pool to call a method Worker::workerRunnable (...) for every element of the

*Return value:* uint64\_t uint64\_t 64 bit uniform distributed pseudo random

*Description:* This returns 'Deterministic' random numbers. Deterministic' means, that the returned random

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

*Parameters (in):*

c*[\(RS\\_EM\\_00053\)](#page-19-7)*

<span id="page-89-2"></span>**[SWS\_EM\_02225]** d

c*[\(RS\\_EM\\_00053\)](#page-19-7)*

<span id="page-89-3"></span>**[SWS\_EM\_02230]** d

90 of 133

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* Void –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-89-0"></span>**8.2.2.5 DeterministicClient::GetRandom**

*Symbol:* ara::exec::DeterministicClient::GetRandom()

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-89-1"></span>**8.2.2.6 DeterministicClient::GetActivationTime**

*Syntax:* uint64\_t GetRandom () const noexcept;

*Scope:* class ara::exec::DeterministicClient

*Kind:* function

*Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-19-7)*

<span id="page-90-2"></span>**[SWS\_EM\_02235]** d

*DIRECTION NOT DEFINED*

c*[\(RS\\_EM\\_00053\)](#page-19-7)*

91 of 133

*Kind:* function

*Exception Safety:* noexcept

<span id="page-90-1"></span>**8.2.3 FunctionGroup class**

**[SWS\_EM\_02263]**{DRAFT} d

*Symbol:* ara::exec::DeterministicClient::GetActivationTime(TimeStamp)

*Syntax:* ActivationTimeStampReturnType GetActivationTime (TimeStamp) const

*Description:* This provides the timestamp that represents the point in time when the activation was triggered

*Syntax:* ActivationTimeStampReturnType GetNextActivationTime (TimeStamp) const

*Description:* This provides the timestamp that represents the point in time when the next activation will be

will also be provided within redundantly executed RefES{Process} .

An instance of this class will represent [Function Group](#page-12-2) defined inside meta-model (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, it's internal value

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

triggered by \ARApiRef{DeterministicClient::WaitForNextActivation}() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value

by \DeterministicClient::WaitForNextActivation() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be

TimeStamp –

provided within redundantly executed Processes .

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* ActivationTimeStampReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-90-0"></span>**8.2.2.7 DeterministicClient::GetNextActivationTime**

*Scope:* class ara::exec::DeterministicClient

noexcept;

*Return value:* ActivationTimeStampReturnType –

*Header file:* #include "ara/exec/deterministic\_client.h"

<span id="page-90-3"></span>stay bounded to it for entire lifetime of a object.

*Symbol:* ara::exec::DeterministicClient::GetNextActivationTime(TimeStamp)

TimeStamp –

*Kind:* class

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

*Symbol:* ara::exec::FunctionGroup *Scope:* namespace ara::exec

<span id="page-91-0"></span>**8.2.3.1 FunctionGroup::Preconstruct**

*Scope:* class ara::exec::FunctionGroup

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-91-1"></span>**8.2.3.2 FunctionGroup::FunctionGroup**

<span id="page-91-3"></span>**[SWS\_EM\_02265]**{DRAFT} d

*Description:* Pre construction method for FunctionGroup.

<span id="page-91-2"></span>**[SWS\_EM\_02264]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

92 of 133

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

*Syntax:* class FunctionGroup {...}; *Header file:* #include "ara/exec/state\_client.h"

an object.

*Description:* Class representing Function Group defined in meta-model (ARXML).

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of

*Symbol:* ara::exec::FunctionGroup::Preconstruct(ara::core::StringView metaModelIdentifier)

(ara::core::StringView metaModelIdentifier) noexcept;

where path separator is '/'.

error.

ara::exec::ExecErrc::kMetaModelError if metaModelIdentifier passed is incorrect (e.g.

This method shall validate/verify meta-model path passed and perform any operation that could

FunctionGroup can be constructed, or ExecErrc

FunctionGroupState identifier has been passed).

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

ara::exec::ExecErrc::kGeneralError if any other error occurs.

— AUTOSAR CONFIDENTIAL —

fail and are expected to be performed in constructor.

*Return value:* Result< FunctionGroup::CtorToken > a construction token from which an instance of

*Syntax:* static Result<FunctionGroup::CtorToken> Preconstruct

*Kind:* function

*Exception Safety:* noexcept

<span id="page-92-2"></span>**[SWS\_EM\_02266]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

*Scope:* class ara::exec::FunctionGroup

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-92-0"></span>**8.2.3.3 FunctionGroup::~FunctionGroup**

*Scope:* class ara::exec::FunctionGroup *Syntax:* ~FunctionGroup () noexcept;

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-92-1"></span>**8.2.3.4 FunctionGroup::operator==**

*Scope:* class ara::exec::FunctionGroup

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-92-3"></span>**[SWS\_EM\_02267]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

93 of 133

*Symbol:* ara::exec::FunctionGroup::~FunctionGroup()

*Description:* Destructor of the FunctionGroup instance.

*Symbol:* ara::exec::FunctionGroup::operator==(FunctionGroup const &other)

*Syntax:* bool operator== (FunctionGroup const &other) const noexcept;

*Parameters (in):* other FunctionGroup instance to compare this one with. *Return value:* bool true in case both FunctionGroups are representing

5

— AUTOSAR CONFIDENTIAL —

exactly the same meta-model element, false

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

otherwise.

*Description:* Constructor that creates FunctionGroup instance.

*Notes:* Please note that token is destructed during object construction!

*Symbol:* ara::exec::FunctionGroup::FunctionGroup(FunctionGroup::CtorToken &&token)

*Syntax:* FunctionGroup (FunctionGroup::CtorToken &&token) noexcept; *Parameters (in):* token representing pre-constructed object.

exactly the same meta-model element, true

otherwise.

4

*Description:* eq operator to compare with other FunctionGroup instance.

*Symbol:* ara::exec::FunctionGroup::operator!=(FunctionGroup const &other)

*Description:* uneq operator to compare with other FunctionGroup instance.

<span id="page-93-3"></span>nal value stay bounded to it for entire lifetime of a object.

*Syntax:* bool operator!= (FunctionGroup const &other) const noexcept;

*Parameters (in):* other FunctionGroup instance to compare this one with. *Return value:* bool false in case both FunctionGroups are representing

An instance of this class will represent [Function Group State](#page-12-3) defined inside metamodel (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, it's inter-

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-93-0"></span>**8.2.3.5 FunctionGroup::operator!=**

*Scope:* class ara::exec::FunctionGroup

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-93-1"></span>**8.2.4 FunctionGroupState class**

**[SWS\_EM\_02269]**{DRAFT} d

*Symbol:* ara::exec::FunctionGroupState

*Header file:* #include "ara/exec/state\_client.h"

*Syntax:* class FunctionGroupState {...};

an object.

*Description:* Class representing Function Group State defined in meta-model (ARXML).

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Scope:* namespace ara::exec

*Kind:* class

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

94 of 133

<span id="page-93-2"></span>**[SWS\_EM\_02268]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-94-0"></span>**8.2.4.1 FunctionGroupState::Preconstruct**

*Scope:* class ara::exec::FunctionGroupState

*Return value:* ara::core::Result< FunctionGroup

*Header file:* #include "ara/exec/state\_client.h"

State::CtorToken >

*Description:* Pre construction method for FunctionGroupState.

<span id="page-94-1"></span>**8.2.4.2 FunctionGroupState::FunctionGroupState**

*Scope:* class ara::exec::FunctionGroupState

*Header file:* #include "ara/exec/state\_client.h"

*Description:* Constructor that creates FunctionGroupState instance.

*Notes:* Please note that token is destructed during object construction!

*Symbol:* ara::exec::FunctionGroupState::Preconstruct(FunctionGroup const &functionGroup,

*Syntax:* static ara::core::Result<FunctionGroupState::CtorToken> Preconstruct

ara::exec::ExecErrc::kGeneralError if any other error occurs.

*Symbol:* ara::exec::FunctionGroupState::FunctionGroupState(FunctionGroupState::CtorToken &&token)

*Syntax:* FunctionGroupState (FunctionGroupState::CtorToken &&token) noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Parameters (in):* token representing pre-constructed object.

fail and are expected to be performed in constructor.

(FunctionGroup const &functionGroup, ara::core::StringView metaModel

metaModelIdentifier stringified meta model identifier (short name path)

connected with.

ErrorDomain error.

where path separator is '/'.

a construction token from which an instance of FunctionGroupState can be constructed, or Exec

FunctionGroup identifier has been passed).

functionGroup the Function Group instance the state shall be

ara::exec::ExecErrc::kMetaModelError if metaModelIdentifier passed is incorrect (e.g.

This method shall validate/verify meta-model path passed and perform any operation that could

ara::core::StringView metaModelIdentifier)

Identifier) noexcept;

<span id="page-94-2"></span>**[SWS\_EM\_02270]**{DRAFT} d *Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-94-3"></span>**[SWS\_EM\_02271]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

95 of 133

representing exactly the same meta-model element,

<span id="page-95-0"></span>**8.2.4.3 FunctionGroupState::~FunctionGroupState**

*Symbol:* ara::exec::FunctionGroupState::~FunctionGroupState()

*Symbol:* ara::exec::FunctionGroupState::operator==(FunctionGroupState const &other)

*Description:* eq operator to compare with other FunctionGroupState instance.

*Symbol:* ara::exec::FunctionGroupState::operator!=(FunctionGroupState const &other)

*Syntax:* bool operator!= (FunctionGroupState const &other) const noexcept; 5

— AUTOSAR CONFIDENTIAL —

*Syntax:* bool operator== (FunctionGroupState const &other) const noexcept; *Parameters (in):* other FunctionGroupState instance to compare this one

*Return value:* bool true in case both FunctionGroupStates are

with.

false otherwise.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Scope:* class ara::exec::FunctionGroupState *Syntax:* ~FunctionGroupState () noexcept;

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-95-1"></span>**8.2.4.4 FunctionGroupState::operator==**

*Scope:* class ara::exec::FunctionGroupState

*Header file:* #include "ara/exec/state\_client.h"

<span id="page-95-2"></span>**8.2.4.5 FunctionGroupState::operator!=**

*Scope:* class ara::exec::FunctionGroupState

*Description:* Destructor of the FunctionGroup instance.

<span id="page-95-3"></span>**[SWS\_EM\_02272]**{DRAFT} d *Kind:* function

*Exception Safety:* noexcept

<span id="page-95-4"></span>**[SWS\_EM\_02273]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-95-5"></span>**[SWS\_EM\_02274]**{DRAFT} d

*Kind:* function

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

96 of 133

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

representing exactly the same meta-model element,

4 *Parameters (in):* other FunctionGroupState instance to compare this one

Class used to perform [Function Group](#page-12-2) state management operation needed during lifetime of a [Machine](#page-13-4). [State Management](#page-11-5) during its own lifetime will need to start and stop software, that is intended to run on a [Machine](#page-13-4) managed by it. This can be achieved by performing state transition of a [Function Group](#page-12-2) to which required software is assigned. Integrator will assign software to run in a particular state (of [Function Group](#page-12-2)) and [State Management](#page-11-5) can start it, by requesting [Execution](#page-11-1) [Management](#page-11-1) to perform state transition (of this [Function Group](#page-12-2)) to the mentioned state. [Execution Management](#page-11-1) will then start mentioned software and report transition result back to [State Management](#page-11-5). Please note that stopping software can be done in similar way (i.e. [Function Group](#page-12-2) state transition, to a state in which software

*Description:* Class representing connection to Execution Management that is used to request Function

*Notes:* StateClient opens communication channel to Execution Management (e.g. POSIX FIFO). Each

— AUTOSAR CONFIDENTIAL —

Process that intends to perform state management, shall create an instance of this class and it

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Group state transitions (or other operations).

shall have rights to use it.

*Return value:* bool false in case both FunctionGroupStates are

*Description:* uneq operator to compare with other FunctionGroupState instance.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-96-0"></span>**8.2.5 StateClient class**

<span id="page-96-2"></span>is not configured to be run).

*Kind:* class

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

97 of 133

**[SWS\_EM\_02275]**{DRAFT} d

*Symbol:* ara::exec::StateClient *Scope:* namespace ara::exec

<span id="page-96-1"></span>**8.2.5.1 StateClient::StateClient**

<span id="page-96-3"></span>**[SWS\_EM\_02276]**{DRAFT} d

*Syntax:* class StateClient {...}; *Header file:* #include "ara/exec/state\_client.h"

*Header file:* #include "ara/exec/state\_client.h"

with.

true otherwise.

a specific Function Group. Execution Management will perform state transition from the current state to

the state identified by this parameter.

returns ExecErrorDomain error.

was cancelled by a newer request

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Kind:* function

*Exception Safety:* noexcept

<span id="page-97-0"></span>**8.2.5.2 StateClient::~StateClient**

<span id="page-97-2"></span>**[SWS\_EM\_02277]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-97-1"></span>**8.2.5.3 StateClient::SetState**

<span id="page-97-3"></span>**[SWS\_EM\_02278]**{DRAFT} d

*Scope:* class ara::exec::StateClient

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

98 of 133

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

*Symbol:* ara::exec::StateClient::StateClient() *Scope:* class ara::exec::StateClient *Syntax:* StateClient () noexcept;

*Header file:* #include "ara/exec/state\_client.h"

*Symbol:* ara::exec::StateClient::~StateClient()

*Header file:* #include "ara/exec/state\_client.h" *Description:* Destructor of the State Client instance.

*Symbol:* ara::exec::StateClient::SetState(FunctionGroupState const &state)

const noexcept;

*Syntax:* ara::core::Future<void> SetState (FunctionGroupState const &state)

*Parameters (in):* state representing meta-model definition of a state inside

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it

*Errors:* ara::exec::ExecErrc::kCancelled if transition to the requested Function Group state

5

— AUTOSAR CONFIDENTIAL —

*Scope:* class ara::exec::StateClient *Syntax:* ~StateClient () noexcept;

*Description:* Constructor that creates State Client instance.

after a software update, given functionGroup doesn't

if StateClient can't communicate with Execution

Management (e.g. IPC link is down)

4

ara::exec::ExecErrc::kGeneralError if any other error occurs.

Asynchronous nature of StateClient::SetState makes the returned ara::core::Future dependable on lifetime of the instance from which it was received. It is expected that once state change request is received by [Execution](#page-11-1) [Management](#page-11-1), it will be processed independently of lifetime of the instance from which it was requested. Once finished it is implementation specific if answer will arrive on the

Since [Execution Management](#page-11-1) allows to change direction of the ongoing [Function](#page-12-2) [Group](#page-12-2) state transition, it may happen (especially in misconfigured system, or during the development phase) that some of StateClient::SetState requests will be issued by mistake. It is in the best interest of [Execution Management](#page-11-1) to inform requester (instance of StateClient) of the ongoing transition, that it had been canceled

<span id="page-98-2"></span>**[SWS\_EM\_02298]**{DRAFT} **Canceling ongoing state transition** dWhen [Execu](#page-11-1)[tion Management](#page-11-1) receives StateClient::SetState request for a [Function](#page-12-2) [Group](#page-12-2) that is already under state transition. [Execution Management](#page-11-1) shall cancel the ongoing state transition, by sending kCancelled transition result to requestor,

Please note that [\[SWS\\_EM\\_02298\]](#page-98-2) merely ensures that [Execution Management](#page-11-1) first informs requester of the ongoing transition (instance of StateClient) about cancellation, before informing new requester that the new request has been accepted. Both requesters could be the same instance of StateClient. There are no other requirements or assumtions on order in which requests from State-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::exec::ExecErrc::kCommunication

*Description:* Method to request state transition for a single Function Group.

Error

*Header file:* #include "ara/exec/state\_client.h"

by a newer request as soon as possible.

Client::SetState are processed.

<span id="page-98-1"></span>**[SWS\_EM\_02279]**{DRAFT} d

99 of 133

before accepting new request.c*[\(RS\\_EM\\_00101\)](#page-19-4)*

<span id="page-98-0"></span>**8.2.5.4 StateClient::GetInitialMachineStateTransitionResult**

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

corresponding future.

transition.

ara::exec::ExecErrc::kFailed if transition to the requested Function Group state failed ara::exec::ExecErrc::kInvalidArguments if arguments passed doesn't appear to be valid (e.g.

This method will request Execution Management to perform state transition and return immediately. Returned ara::core::Future can be used to determine result of requested

exist anymore)

returns ExecErrorDomain error.

was cancelled by a newer request

Management (e.g. IPC link is down)

if StateClient can't communicate with Execution

ara::exec::ExecErrc::kCancelled if transition to the requested Function Group state

ara::exec::ExecErrc::kFailed if transition to the requested Function Group state failed

This method allows State Management to retrieve result of a transition specified by SWS\_ EM\_01023 and SWS\_EM\_02241. Please note that this transition happens once per machine life cycle, thus result delivered by this method shall not change (unless machine is started

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

c*[\(RS\\_EM\\_00101\)](#page-19-4)*

100 of 133

*Scope:* class ara::exec::StateClient

Error

*Header file:* #include "ara/exec/state\_client.h"

again).

*Symbol:* ara::exec::StateClient::GetInitialMachineStateTransitionResult()

ara::exec::ExecErrc::kCommunication

Client::GetInitialMachineStateTransitionResult.

*Description:* Method to retrieve result of Machine State initial transition to Startup state.

const noexcept;

*Syntax:* ara::core::Future<void> GetInitialMachineStateTransitionResult ()

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it

ara::exec::ExecErrc::kGeneralError if any other error occurs.

Please note that concerns about returned ara::core::Future from StateClient::SetState apply for State-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The [Execution Management](#page-11-1) cluster implements an error handling based on ara::core::Result. The errors supported by the [Execution Management](#page-11-1) clus-

*Syntax:* enum class ExecErrc : ara::core::ErrorDomain::CodeType {...};

*Description:* Defines an enumeration class for the Execution Management error codes.

*Syntax:* class ExecException : public Exception {...};

*Description:* Defines a class for exceptions to be thrown by the Execution Management.

— AUTOSAR CONFIDENTIAL —

kGeneralError= 1 Some unspecified error occurred kInvalidArguments= 2 Invalid argument was passed kCommunicationError= 3 Communication error occurred

kMetaModelError= 4 Wrong meta model identifier passed to a function kCancelled= 5 Transition to the requested Function Group state

kFailed= 6 Transition to the requested Function Group state failed

was cancelled by a newer request

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-100-0"></span>**8.3 Errors**

*Values:*

ter are listed in section [8.3.1.](#page-100-1)

<span id="page-100-3"></span>**[SWS\_EM\_02281]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::exec::ExecErrc *Scope:* namespace ara::exec

<span id="page-100-2"></span>**8.3.2 ExecException type**

<span id="page-100-4"></span>**[SWS\_EM\_02282]**{DRAFT} d

*Symbol:* ara::exec::ExecException *Scope:* namespace ara::exec *Base class:* ara::core::Exception

*Kind:* class

101 of 133

<span id="page-100-1"></span>**8.3.1 Execution Management error codes**

*Underlying type:* ara::core::ErrorDomain::CodeType

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00122,](#page-18-11) [RS\\_AP\\_00127\)](#page-18-12)*

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00122,](#page-18-11) [RS\\_AP\\_00127\)](#page-18-12)*

<span id="page-101-0"></span>**8.3.2.1 ExecException::ExecException**

*Scope:* class ara::exec::ExecException

<span id="page-101-1"></span>**8.3.3 GetExecErrorDomain function**

*Symbol:* ara::exec::GetExecErrorDomain()

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00132\)](#page-18-3)*

data)

*Description:* Returns a reference to the global ExecErrorDomain object.

*Scope:* namespace ara::exec

<span id="page-101-4"></span>**[SWS\_EM\_02290]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-101-2"></span>**8.3.4 MakeErrorCode function**

*Scope:* namespace ara::exec

<span id="page-101-5"></span>**[SWS\_EM\_02291]**{DRAFT} d

*Kind:* function

102 of 133

*Header file:* #include "ara/exec/exec\_error\_domain.h"

*Symbol:* ara::exec::ExecException::ExecException(ara::core::ErrorCode errorCode)

*Parameters (in):* errorCode The error code.

*Description:* Constructs a new ExecException object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00132\)](#page-18-3)*

*Syntax:* explicit ExecException (ara::core::ErrorCode errorCode) noexcept;

*Syntax:* ara::core::ErrorDomain const& GetExecErrorDomain () noexcept;

*Return value:* ara::core::ErrorDomain const & Return a reference to the global ExecErrorDomain

*Symbol:* ara::exec::MakeErrorCode(ara::exec::ExecErrc code, ara::core::ErrorDomain::SupportDataType

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::core::ErrorDomain::SupportDataType data) noexcept;

*Syntax:* ara::core::ErrorCode MakeErrorCode (ara::exec::ExecErrc code,

*Parameters (in):* code Error code number.

object.

<span id="page-101-3"></span>**[SWS\_EM\_02283]**{DRAFT} d *Kind:* function

*Exception Safety:* noexcept

4

The error handling requires an ara::core::ErrorDomain, which can be used to

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Return value:* ara::core::ErrorCode An ErrorCode object.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00132\)](#page-18-3)*

*Syntax:* class ExecErrorDomain final : public ErrorDomain {...};

*Description:* Defines a class representing the Execution Management error domain.

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Creates an instance of ErrorCode.

<span id="page-102-3"></span>check the errors returned via ara::core::Result.

*Exception Safety:* noexcept

<span id="page-102-0"></span>**8.3.5 ExecErrorDomain type**

**[SWS\_EM\_02284]**{DRAFT} d

<span id="page-102-2"></span>**[SWS\_EM\_02286]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

103 of 133

*Symbol:* ara::exec::ExecErrorDomain *Scope:* namespace ara::exec *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0300ULL

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00122,](#page-18-11) [RS\\_AP\\_00127\)](#page-18-12)*

<span id="page-102-1"></span>**8.3.5.1 ExecErrorDomain::ExecErrorDomain**

*Scope:* class ara::exec::ExecErrorDomain *Syntax:* ExecErrorDomain () noexcept;

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Constructs a new ExecErrorDomain object.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00132\)](#page-18-3)*

*Symbol:* ara::exec::ExecErrorDomain::ExecErrorDomain()

*Kind:* class

data Vendor defined data associated with the error.

<span id="page-103-0"></span>**8.3.5.2 ExecErrorDomain::Name**

*Symbol:* ara::exec::ExecErrorDomain::Name() *Scope:* class ara::exec::ExecErrorDomain

*Header file:* #include "ara/exec/exec\_error\_domain.h"

<span id="page-103-6"></span>c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00132\)](#page-18-3)*

terminated string "Exec".c*[\(RS\\_AP\\_00128\)](#page-18-15)*

<span id="page-103-1"></span>**8.3.5.3 ExecErrorDomain::Message**

*Scope:* class ara::exec::ExecErrorDomain

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Description:* Returns the message associated with errorCode.

<span id="page-103-2"></span>**8.3.5.4 ExecErrorDomain::ThrowAsException**

*Scope:* class ara::exec::ExecErrorDomain

<span id="page-103-4"></span>**[SWS\_EM\_02288]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-103-5"></span>**[SWS\_EM\_02289]**{DRAFT} d

*Kind:* function

104 of 133

*Syntax:* char const\* Name () const noexcept override;

*Description:* Returns a string constant associated with ExecErrorDomain.

*Symbol:* ara::exec::ExecErrorDomain::Message(CodeType errorCode)

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130,](#page-18-7) [RS\\_AP\\_00132\)](#page-18-3)*

*Return value:* char const \* The name of the error domain.

**[SWS\_EM\_02292]**{DRAFT} dExecErrorDomain::Name shall return the NULL-

*Syntax:* char const\* Message (CodeType errorCode) const noexcept override;

*Return value:* char const \* The message associated with the error code.

*Symbol:* ara::exec::ExecErrorDomain::ThrowAsException(ara::core::ErrorCode const &errorCode)

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-103-3"></span>**[SWS\_EM\_02287]**{DRAFT} d *Kind:* function

*Exception Safety:* noexcept

4 *Syntax:* void ThrowAsException (ara::core::ErrorCode const &errorCode) const

*Description:* Creates a new instance of ExecException from errorCode and throws it as a C++ exception.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

noexcept(false) override; *Parameters (in):* errorCode The error to throw.

*Return value:* None

105 of 133

*Exception Safety:* noexcept(false)

*Header file:* #include "ara/exec/exec\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-18-13) [RS\\_AP\\_00121,](#page-18-14) [RS\\_AP\\_00130\)](#page-18-7)*

This chapter lists all provided and required service interfaces of the Execution Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-105-0"></span>**9 Service Interfaces**

There are no service interfaces defined in this release.

agement.

106 of 133

<span id="page-106-0"></span>**A Mentioned Manifest Elements**

*Enumeration* **CommandLineOptionKindEnum**

*Literal Description*

commandLineLong

<span id="page-106-2"></span>commandLineShort

<span id="page-106-1"></span>commandLine SimpleForm

numberOf

107 of 133

<span id="page-106-3"></span>Form

Form

<span id="page-106-5"></span>**Tags:**atp.Status=draft

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

Long form of command line option. Example: <nowiki>–version=1.0 • **–** help</nowiki> **Tags:**atp.EnumerationLiteralIndex=1

Short form of command line option.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=DeterministicClients

*Element*, *Referrable*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

Example: <nowiki>-v 1.0 • h</nowiki>

the program.

*Class* **DeterministicClient**

**Tags:**

atp.Status=draft

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This enum defines the different styles how the command line option appears in the command line.

<span id="page-106-4"></span>**Table A.1: CommandLineOptionKindEnum**

*Note* The meta-class DeterministicClient provides the ability to support the deterministic execution of one or

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

cycleTimeValue TimeValue 0..1 attr This attribute represents the cycle time for execution of a

Workers PositiveInteger 0..1 attr Number of independent workers that process data-sets.

**Table A.2: DeterministicClient**

— AUTOSAR CONFIDENTIAL —

more processes with specific configuration parameters for DeterministicClient library functions.

In this case the command line option does not have any formal structure. Just the value is passed to

DeterministicClient activation cycle.

Size of the worker pool shall be decided based on availability of resources like processor cores or memory.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-107-1"></span>consumption on the target system within one DeterministicClient::WaitForNextActivation cycle, assuming the "worst-case" runtime where the workers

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

hardware

108 of 133

**Tags:**atp.Status=draft

*Class* **DeterministicClientResourceNeeds**

library functions. **Tags:**atp.Status=draft

initResource [DeterministicClient](#page-107-1)

runResource [DeterministicClient](#page-107-1)

*Class* **Executable**

[Resource](#page-107-1)

[Resource](#page-107-1)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Note* This meta-class specifies computing resource needs of DeterministicClient library functions.

[NormalizedInstruction](#page-110-2) 0..1 attr This attribute represents the normalized runtime

[NormalizedInstruction](#page-110-2) 0..1 attr Normalized sequential runtime at the beginning of the

[NormalizedInstruction](#page-110-2) 0..1 attr WaitForNextActivation cycle (which mostly cannot be

ended.

speedup Float 0..1 attr This attribute defines how much faster the calculations

<span id="page-107-2"></span>**Table A.3: DeterministicClientResource**

*Note* This meta-class specifies process and cycle specific computing resource needs of DeterministicClient

Platform String 0..1 attr This attribute represents a textual identification of the

<span id="page-107-0"></span>**Table A.4: DeterministicClientResourceNeeds**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

target platform.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr This represents the computing resource needs of a

0..1 aggr This represents the computing resource needs of a

DeterministicClient::WaitForNextActivation kInit cycle.

DeterministicClient::WaitForNextActivation kRun cycle.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

4

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

Granularity TimeValue 0..1 attr This attribute describes the minimum timer resolution

platform implementation.

the enclosing Executable.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-108-5"></span>**Tags:**atp.Status=draft

context.

0..1 attr Version of the executable.

**Table A.5: Executable**

*Note* This enumeration provides options for controlling of how an Executable reports its execution state to

<span id="page-108-2"></span>The Executable shall not report its execution state to the Execution Management.

The Executable shall report its execution state to the Execution Management.

<span id="page-108-3"></span>**Table A.6: ExecutionStateReportingBehaviorEnum**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

*Class* **Executable**

minimumTimer

<span id="page-108-0"></span>reporting Behavior

rootSw Component Prototype

**Tags:**

atp.Status=draft

[ExecutionState](#page-108-5) [ReportingBehavior](#page-108-5)

RootSwComponent Prototype

*Enumeration* **ExecutionStateReportingBehaviorEnum**

the Execution Management **Tags:**atp.Status=draft

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest

[Enum](#page-108-5)

<span id="page-108-4"></span>version StrongRevisionLabel String

*Literal Description*

*Class* **Machine**

doesNotReport ExecutionState

reportsExecution

<span id="page-108-1"></span>State

109 of 133

*Note* This meta-class represents an executable program.

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

given Machine with respect to the launching and

variables that shall be added to the environment defined

atp.Splitkey=shortName, variationPoint.shortLabel

4

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

[TagWithOptionalValue](#page-113-3) \* aggr This aggregation represents the collection of environment

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

implementing. **Tags:**atp.Status=draft

**Tags:**

**Tags:**

processor Processor 1..\* aggr This represents the collection of processors owned by the

5

— AUTOSAR CONFIDENTIAL —

resources of the machine. **Stereotypes:** atpUriDef **Tags:**atp.Status=draft

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

atp.Splitkey=shortName atp.Status=draft

configuration settings to crypto module entities.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

atp.Splitkey=shortName atp.Status=draft

enclosing machine. **Tags:**atp.Status=draft

termination of applications. **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

on the level of the enclosing Machine.

atp.Splitkey=environmentVariable

\* aggr This aggregation represents the collection of function groups of the enclosing Machine. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Configuration of Adaptive Autosar module instances that

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

hwElement HwElement \* ref This reference is used to describe the hardware

machineDesign MachineDesign <sup>1</sup> ref Reference to the MachineDesign this Machine is

*Note* Machine that represents an Adaptive Autosar Software Stack.

atp.ManifestKind=MachineManifest

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=Machines

*Class* **Machine**

default Application Timeout

<span id="page-109-0"></span>environment Variable

module

secure Communication Deployment

110 of 133

**Tags:**

functionGroup ModeDeclarationGroup Prototype

Instantiation AdaptiveModule

Instantiation

SecureCommunication

Deployment

atp.Status=draft

1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

4

<span id="page-110-1"></span>**Table A.7: Machine**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model.

<span id="page-110-2"></span>**Table A.8: ModeDeclaration**

*Note* This meta-class is used to describe runtime budget needs on the target system within Deterministic

<span id="page-110-0"></span>**Table A.9: NormalizedInstruction**

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

5

— AUTOSAR CONFIDENTIAL —

reference.

**Tags:**atp.Status=draft

design-time representation for the Process that owns the

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Client::WaitForNextActivation cycles. NormalizedInstructions does not reflect the actual number of code instructions, but allows the description of comparative resource needs. NormalizedInstructions is used for

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Class* **Machine**

*Class* **ModeDeclaration**

*Referrable*

*Primitive* **NormalizedInstruction**

**Tags:**

**Tags:**

atp.Status=draft

*Class* **Process**

111 of 133

atp.Status=draft

xml.xsd.pattern=[1-9][0-9]\* xml.xsd.type=string

TrustedPlatform ExecutableLaunch BehaviorEnum

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.ManifestKind=ExecutionManifest,MachineManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

configuration of computing resources at integration time. NormalizedInstruction = runtime in sec \* clock frequency in Hz

xml.xsd.customType=NORMALIZED-INSTRUCTION

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=Processes

*Note* This meta-class provides information required to execute the referenced executable.

trustedPlatform Executable LaunchBehavior

4

executable [Executable](#page-107-0) 0..1 ref Reference to executable that is executed in the process.

Path UriString 0..1 attr This attribute defines the destination file to which the

ProcessDesc String 0..1 attr This attribute can be used to describe the logTrace

RestartAttempts PositiveInteger 0..1 attr This attribute defines how often a process shall be

preMapping Boolean 0..1 attr This attribute describes whether the executable is

<span id="page-111-1"></span>**Table A.10: Process**

5

— AUTOSAR CONFIDENTIAL —

ProcessId String 0..1 attr This attribute identifies the process in the log and trace

[DeterministicClient](#page-106-4) 0..1 ref This reference adds further execution characteristics for

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

restarted if the start fails.

preloaded into the memory.

**Tags:**atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

[TagWithOptionalValue](#page-113-3) \* aggr This aggregation represents the collection of environment

environment prior to launch. **Tags:**atp.Status=draft

0..1 attr This attribute represents the ability to define the

0..1 aggr Set of Process States that are defined for the process.

existing, start once

</nowiki>

more detail.

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

\* attr This attribute defines the destination of log messages

ProcessId that is used in the log and trace message in

<nowiki>numberOfRestartAttempts = "0" OR Attribute not

numberOfRestartAttempts = "1", start a second time

variables that shall be added to the respective Process's

scheduling policy for the initial thread of the application.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Class* **Process**

LogLevel LogTraceDefaultLog

Mode LogTraceLogMode Enum

Machine ModeDeclarationGroup Prototype

<span id="page-111-0"></span>[Config](#page-112-0)

**Tags:**

Policy SchedulingPolicyKind Enum

atp.Status=draft

*Class* **StartupConfig**

[StateDependentStartup](#page-112-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Note* This meta-class represents a reusable startup configuration for processes..

LevelEnum

deterministic Client

logTraceDefault

logTraceFile

logTraceLog

logTrace

logTrace

numberOf

processState

stateDependent StartupConfig

<span id="page-111-2"></span>environment Variable

scheduling

112 of 133

launching and terminating the process depending on the

1 attr This attribute specifies the style how the command line options appear in the command line.

> referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the referencing process is started.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

[ModeDeclaration](#page-110-1) \* iref This represent the applicable functionGroupMode.

5

— AUTOSAR CONFIDENTIAL —

4

timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-112-1"></span>**Table A.11: StartupConfig**

*Note* This meta-class represents a single startup option consisting of option name and an optional argument.

<span id="page-112-0"></span>**Table A.12: StartupOption**

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

Dependency ExecutionDependency \* aggr This attribute defines that all processes that are

application itself.

StartupConfig. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Priority Integer 0..1 attr This is the scheduling priority requested by the

startupOption [StartupOption](#page-112-1) \* aggr Applicable startup options

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

optionArgument String 0..1 attr This attribute defines option value.

<span id="page-112-2"></span>optionName String 0..1 attr This attribute defines option name.

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

*Class* **StartupConfig**

*Class* **StartupOption**

*Base ARObject*

**Tags:**

<span id="page-112-3"></span>optionKind [CommandLineOption](#page-106-5) [KindEnum](#page-106-5)

<span id="page-112-4"></span>atp.Status=draft

*Class* **StateDependentStartupConfig**

atp.Status=draft

states. **Tags:**

*Base ARObject*

execution

<span id="page-112-5"></span>functionGroup State

113 of 133

scheduling

consumption boundaries on a per-process-startup-config

4

Consumption ResourceConsumption 0..1 aggr This aggregation provides the ability to define resource

<span id="page-113-2"></span>startupConfig [StartupConfig](#page-111-1) 1 ref Reference to a reusable startup configuration with startup

<span id="page-113-3"></span>**Table A.13: StateDependentStartupConfig**

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary information that is attached to a model element. Please note that keys without a value are allowed.

**Table A.14: TagWithOptionalValue**

<span id="page-113-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-84-0) and [9\)](#page-105-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

provider. Additional interfaces, parameters and return values can be added.

resourceGroup ResourceGroup <sup>1</sup> ref Reference to an applicable resource group.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWithOptionalValue

**Tags:**atp.ManifestKind=ServiceInstanceManifest

<span id="page-113-4"></span>value String 0..1 attr Defines the corresponding value.

*Attribute Type Mult. Kind Note*

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

key String <sup>1</sup> attr Defines a key.

basis.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

parameters.

*Class* **StateDependentStartupConfig**

*Class* **TagWithOptionalValue**

*Base ARObject*

<span id="page-113-1"></span>**B.1 Overview**

114 of 133

resource

**Figure B.1: Interfaces between Functional Clusters**

— AUTOSAR CONFIDENTIAL —

Name Description Requirements

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-114-0"></span>**B.2 Interface Tables**

115 of 133

<span id="page-114-1"></span>**B.2.1 Get Process States Information**

*Intended users* Platform Health Man-

*Name proposal* \*GetProcessStates\*

agement

The Execution Management provides an interface to receive a list of the currently running processes. With this information the Platform Health Management can identify, based on Manifest information, if an how each process should be

This polling API could be e.g. called once after startup and maintained by the information received via the reporting API specified in Platform Health Management.

monitored.

**Table B.1: Get Process States Information**

Name Description Requirements

This is a "Recovery Action"

normal operation. Therfore any actual return always indicate

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

an error.

Name Description Requirements

This is a "Recovery Action"

**Table B.2: Enter Unrecoverable State Request**

— AUTOSAR CONFIDENTIAL —

**Functionality** Get information about

**Return value** Operation succeeded

<span id="page-115-0"></span>**B.2.2 Enter Unrecoverable State Request**

*Intended users* Platform Health Management

*Name proposal* \*EnterUnrecoverableState\* **Functionality** Requests a change to a

processes

**Parameters (in)** None **Parameters (inout)** None

**Parameters (in)** None **Parameters (inout)** None **Parameters (out)** None

<span id="page-115-1"></span>**B.2.3 Process Restart Request**

*Intended users* Platform Health Man-

*Name proposal* \*ProcessRestart\*

116 of 133

agement

cesses

currently running pro-

**Parameters (out)** Processes List of Currently running processes.

Execution Management is busy and cannot provide requested information general error

Unrecoverable State and stops all currently running

**Return value** Operation failed This API will never return in

AUTOSAR AP R19-11

[\[SWS\\_EM\\_02076\]](#page-54-10)

[\[SWS\\_EM\\_02261\]](#page-54-12) [\[SWS\\_EM\\_02262\]](#page-54-13)

Restart a specific Process on the request from the Platform Health

cess to be restarted. Not the PID

general error Process could not be restarted [\[SWS\\_EM\\_01063\]](#page-54-8)

because this will change.

Management.

**Return value** Operation succeeded [\[SWS\\_EM\\_01064\]](#page-54-9)

**Table B.3: Process Restart Request**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-116-1"></span>**C.1 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Parameters (in)** Process identifier Unique named identifier of the Pro-

<span id="page-116-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 17-10**

<span id="page-116-2"></span>**C.1.1 Added Traceables in 17-10**

[\[SWS\\_EM\\_01001\]](#page-38-0) Execution Dependency error

[SWS\_EM\_01061] OverrideState API interrupt [\[SWS\\_EM\\_01062\]](#page-54-7) RestartProcess behaviour [\[SWS\\_EM\\_01107\]](#page-45-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-45-3) State References

[SWS\_EM\_01111] No reference to Off State

[SWS\_EM\_02041] ResetCause Enumeration

[\[SWS\\_EM\\_01016\]](#page-54-6) RestartProcess API [SWS\_EM\_01018] OverrideState API

[\[SWS\\_EM\\_01032\]](#page-40-0) Machine States

[\[SWS\\_EM\\_01110\]](#page-45-4) Off States

117 of 133

[SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

**Number Heading**

**Functionality** Request to restart a

**Parameters (inout)** None **Parameters (out)** None

Process

AUTOSAR AP R19-11

[\[SWS\\_EM\\_01016\]](#page-54-6) [\[SWS\\_EM\\_01062\]](#page-54-7)

[\[SWS\\_EM\\_01016\]](#page-54-6)

4

**Table C.1: Added Traceables in 17-10**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02044] Machine State change in progress

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02070] ApplicationReturnType Enumeration

[SWS\_EM\_02073] Retrieving Function Group State

[\[SWS\\_EM\\_01013\]](#page-45-1) Machine State and Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-117-0"></span>**C.1.2 Changed Traceables in 17-10**

[\[SWS\\_EM\\_01014\]](#page-75-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-75-2) Scheduling priority

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-41-1) Machine State Startup

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-34-6) Startup order [\[SWS\\_EM\\_01002\]](#page-30-3) Idle Process State [\[SWS\\_EM\\_01003\]](#page-30-4) Starting Process State [\[SWS\\_EM\\_01004\]](#page-30-5) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-30-6) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-32-1) Application Argument Passing

[SWS\_EM\_02049] State change failed [SWS\_EM\_02050] State change successful

[SWS\_EM\_02056] State change failed [SWS\_EM\_02057] State change successful

[SWS\_EM\_02071]

[\[SWS\\_EM\\_NA\]](#page-20-1)

118 of 133

4

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01050\]](#page-31-2) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-32-2) Shutdown Application Executables

[SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System

[\[SWS\\_EM\\_02002\]](#page-86-3) ApplicationClient::~ApplicationClient API [\[SWS\\_EM\\_02003\]](#page-86-4) ApplicationClient::ReportApplicationState API

[\[SWS\\_EM\\_02030\]](#page-86-5) ApplicationClient::ApplicationClient API

**Table C.2: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_01026] State change [SWS\_EM\_01028] GetState API

[\[SWS\\_EM\\_01041\]](#page-75-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-75-5) Scheduling Other

[SWS\_EM\_01056] State Manager

[\[SWS\\_EM\\_02001\]](#page-85-4)

[SWS\_EM\_02006]

119 of 133

[\[SWS\\_EM\\_01042\]](#page-75-4) Scheduling Round-Robin

[SWS\_EM\_01053] Application State Running [\[SWS\\_EM\\_01055\]](#page-28-2) Application State Termination

[\[SWS\\_EM\\_01060\]](#page-49-0) State change behavior

[\[SWS\\_EM\\_02000\]](#page-84-5) ApplicationState Enumeration

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API

[SWS\_EM\_02031] Application State Reporting

[\[SWS\\_EM\\_01024\]](#page-42-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-43-2) Machine State Restart

[\[SWS\\_EM\\_01030\]](#page-27-1) Start of Application execution [\[SWS\\_EM\\_01033\]](#page-45-0) Application start-up configuration

[SWS\_EM\_01034] Deny State change request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

<span id="page-119-0"></span>**C.1.3 Deleted Traceables in 17-10**

<span id="page-119-1"></span>**C.1.4 Added Constraints in 17-10**

<span id="page-119-2"></span>**C.1.5 Changed Constraints in 17-10**

<span id="page-119-3"></span>**C.1.6 Deleted Constraints in 17-10**

<span id="page-119-5"></span>**C.2.1 Added Traceables in 18-03**

[SWS\_EM\_01044] Machine States Identification

[\[SWS\\_EM\\_01063\]](#page-54-8) Process Restart Failed [\[SWS\\_EM\\_01064\]](#page-54-9) Process Restart Successful

**Number Heading**

[SWS\_EM\_00017] Application Processes

[SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01029] SetMachineState API

[SWS\_EM\_01052] Application State Initializing [SWS\_EM\_01057] Machine State Change arbitration

**Table C.3: Deleted Traceables in 17-10**

<span id="page-119-4"></span>**C.2 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-03**

[\[SWS\\_EM\\_01065\]](#page-50-0) Shutdown state timeout monitoring behavior

**Number Heading**

[SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_99999]

none

none

none

120 of 133

4

**Number Heading**

[\[SWS\\_EM\\_01066\]](#page-50-1) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-52-0) Confirm State Changes [SWS\_EM\_01068] Report start-up timeout

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-33-0) Application Argument Zero

[\[SWS\\_EM\\_01073\]](#page-33-1) Simple Arguments

[\[SWS\\_EM\\_01301\]](#page-62-1) Cyclic Execution

[\[SWS\\_EM\\_01308\]](#page-66-2) Random Numbers [\[SWS\\_EM\\_01310\]](#page-66-3) Get Activation Time

[\[SWS\\_EM\\_01305\]](#page-64-2) Worker Pool

[\[SWS\\_EM\\_01302\]](#page-62-2) Cyclic Execution Control

[\[SWS\\_EM\\_01311\]](#page-67-1) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-67-2) Get Next Activation Time

[SWS\_EM\_02058] State Transition Timeout

[\[SWS\\_EM\\_02106\]](#page-76-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-77-1) Maximum system memory usage

[\[SWS\\_EM\\_02201\]](#page-84-4) ActivationReturnType Enumeration

[\[SWS\\_EM\\_02202\]](#page-85-3) ActivationTimeStampReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-87-3) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-88-3) DeterministicClient::~DeterministicClient API [\[SWS\\_EM\\_02216\]](#page-88-4) DeterministicClient::WaitForNextActivation API

[\[SWS\\_EM\\_02220\]](#page-88-5) DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-89-2) DeterministicClient::GetRandom API

[\[SWS\\_EM\\_02230\]](#page-89-3) DeterministicClient::GetActivationTime API

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02102\]](#page-73-1) Memory control [\[SWS\\_EM\\_02103\]](#page-73-2) CPU usage control

[\[SWS\\_EM\\_02107\]](#page-76-2) Maximum heap

[\[SWS\\_EM\\_02109\]](#page-77-2) Process pre-mapping

[\[SWS\\_EM\\_02104\]](#page-74-3) Core affinity

[\[SWS\\_EM\\_02210\]](#page-87-2)

121 of 133

[\[SWS\\_EM\\_01313\]](#page-67-3) Next Activation Time Unknown

[SWS\_EM\_01070] Acknowledgement of termination request [\[SWS\\_EM\\_01071\]](#page-28-3) Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-33-2) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-33-3) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-33-4) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-33-5) Long form Arguments without option value

4

**Table C.4: Added Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02235\]](#page-90-2) DeterministicClient::GetNextActivationTime API

**Number Heading**

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-34-6) Startup order

<span id="page-121-0"></span>**C.2.2 Changed Traceables in 18-03**

[\[SWS\\_EM\\_01002\]](#page-30-3) Idle Process State [\[SWS\\_EM\\_01003\]](#page-30-4) Starting Process State [\[SWS\\_EM\\_01004\]](#page-30-5) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-30-6) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-32-1) Application Argument Passing

[\[SWS\\_EM\\_01014\]](#page-75-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-75-2) Scheduling priority [\[SWS\\_EM\\_01016\]](#page-54-6) Restart Process [SWS\_EM\_01018] Override State

[\[SWS\\_EM\\_01023\]](#page-41-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-42-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-43-2) Machine State Restart

[SWS\_EM\_01028] Get State Information [\[SWS\\_EM\\_01030\]](#page-27-1) Start of Process execution [\[SWS\\_EM\\_01032\]](#page-40-0) Machine States Obtainment [\[SWS\\_EM\\_01033\]](#page-45-0) Application start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-75-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-75-5) Scheduling Other

122 of 133

[\[SWS\\_EM\\_01051\]](#page-32-2) Shutdown Processes

[\[SWS\\_EM\\_01042\]](#page-75-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-31-2) Start Dependent Processes

[SWS\_EM\_01026] State Change

[\[SWS\\_EM\\_01001\]](#page-38-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-45-1) Machine State and Function Group State

4

**Table C.5: Changed Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-45-4) Off States

[\[SWS\\_EM\\_02001\]](#page-85-4)

[\[SWS\\_EM\\_NA\]](#page-20-1)

[SWS\_EM\_02006]

123 of 133

[SWS\_EM\_01053] Application State Running

[SWS\_EM\_01061] Override State Interrupt [\[SWS\\_EM\\_01062\]](#page-54-7) Restart Process Behavior [\[SWS\\_EM\\_01107\]](#page-45-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-45-3) State References

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful

<span id="page-122-0"></span>**C.2.3 Deleted Traceables in 18-03**

[SWS\_EM\_01056] State Manager [SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_01017] Application Binary Name

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API [SWS\_EM\_02031] Application State Reporting [SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

**Number Heading**

[\[SWS\\_EM\\_01055\]](#page-28-2) Initiation of Process termination [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-49-0) Shutdown state change behavior

4

**Table C.6: Deleted Traceables in 18-03**

<span id="page-123-3"></span>**C.3 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-10**

**Number Heading**

[SWS\_EM\_02071]

none

none

none

none

124 of 133

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-123-0"></span>**C.2.4 Added Constraints in 18-03**

<span id="page-123-1"></span>**C.2.5 Changed Constraints in 18-03**

<span id="page-123-2"></span>**C.2.6 Deleted Constraints in 18-03**

<span id="page-123-4"></span>**C.3.1 Added Traceables in 18-10**

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

<span id="page-124-0"></span>**C.3.2 Changed Traceables in 18-10**

[\[SWS\\_EM\\_01001\]](#page-38-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-45-1) Machine State and Function Group State

[\[SWS\\_EM\\_01004\]](#page-30-5) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-32-1) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-75-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-75-2) Scheduling priority [SWS\_EM\_01018] Override State

[SWS\_EM\_01026] State Change

[\[SWS\\_EM\\_01023\]](#page-41-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-42-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-43-2) Machine State Restart

[SWS\_EM\_01028] Get State Information

[\[SWS\\_EM\\_01041\]](#page-75-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-75-5) Scheduling Other

[\[SWS\\_EM\\_01042\]](#page-75-4) Scheduling Round-Robin

[SWS\_EM\_01053] Execution State Running

[\[SWS\\_EM\\_01066\]](#page-50-1) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-52-0) Confirm State Changes

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-33-0) Process Argument Zero

125 of 133

[\[SWS\\_EM\\_01060\]](#page-49-0) Shutdown state change behavior

[\[SWS\\_EM\\_01033\]](#page-45-0) Process start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01065\]](#page-50-0) Shutdown state timeout monitoring behavior

[SWS\_EM\_01070] Acknowledgement of termination request [\[SWS\\_EM\\_01071\]](#page-28-3) Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-33-2) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-33-3) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-33-4) Long form Arguments with option value

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-34-6) Startup order

4

**Table C.7: Changed Traceables in 18-10**

**Table C.8: Deleted Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-45-4) Off States

[\[SWS\\_EM\\_02001\]](#page-85-4)

[\[SWS\\_EM\\_02210\]](#page-87-2) [\[SWS\\_EM\\_NA\]](#page-20-1)

none

none

none

126 of 133

[\[SWS\\_EM\\_01077\]](#page-33-5) Long form Arguments without option value

[\[SWS\\_EM\\_01107\]](#page-45-2) Function Group configuration [\[SWS\\_EM\\_01109\]](#page-45-3) Misconfigured Process instances

[\[SWS\\_EM\\_02000\]](#page-84-5) ExecutionState Enumeration

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[\[SWS\\_EM\\_02109\]](#page-77-2) Process pre-mapping

<span id="page-125-0"></span>**C.3.3 Deleted Traceables in 18-10**

[SWS\_EM\_01044] Machine States Identification

[SWS\_EM\_01108] Function Group State [SWS\_EM\_01111] No reference to Off State

<span id="page-125-1"></span>**C.3.4 Added Constraints in 18-10**

<span id="page-125-2"></span>**C.3.5 Changed Constraints in 18-10**

<span id="page-125-3"></span>**C.3.6 Deleted Constraints in 18-10**

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-86-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-86-4) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-86-5) ExecutionClient::ExecutionClient API

[SWS\_EM\_02070] ExecutionReturnType Enumeration

<span id="page-126-0"></span>**C.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 19-03**

[SWS\_EM\_02252] State transition - Process termination timeout reporting [\[SWS\\_EM\\_02253\]](#page-50-2) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02255\]](#page-50-3) State transition - Process termination timeout reaction [SWS\_EM\_02256] State transition - Process start-up timeout reaction

[\[SWS\\_EM\\_01023\]](#page-41-1) Self initiation of Machine State Startup transition

[\[SWS\\_EM\\_01065\]](#page-50-0) State transition - Process termination timeout monitoring

[\[SWS\\_EM\\_01109\]](#page-45-3) Misconfigured Process - not assigned to a Function Group

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[\[SWS\\_EM\\_01060\]](#page-49-0) State transition - termination behavior

[\[SWS\\_EM\\_01067\]](#page-52-0) Finish of a successful state transition

[SWS\_EM\_01400] Execution Dependency resolution

[\[SWS\\_EM\\_01066\]](#page-50-1) State transition - start behavior

[\[SWS\\_EM\\_02254\]](#page-45-5) Misconfigured Process - assigned to more than one Function Group

**Table C.9: Added Traceables in R19-03**

<span id="page-126-1"></span>**C.4.1 Added Traceables in R19-03**

[\[SWS\\_EM\\_02250\]](#page-41-4) Machine State Startup

<span id="page-126-2"></span>**C.4.2 Changed Traceables in R19-03**

[\[SWS\\_EM\\_01013\]](#page-45-1) Function Group State [\[SWS\\_EM\\_01014\]](#page-75-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-75-2) Scheduling priority

[\[SWS\\_EM\\_01024\]](#page-42-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-43-2) Machine State Restart

[\[SWS\\_EM\\_01001\]](#page-38-0) Execution Dependency error [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-32-1) Process Argument Passing

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-45-4) Off States

[\[SWS\\_EM\\_02000\]](#page-84-5) [\[SWS\\_EM\\_02001\]](#page-85-4) [\[SWS\\_EM\\_02201\]](#page-84-4) [\[SWS\\_EM\\_02202\]](#page-85-3)

127 of 133

[\[SWS\\_EM\\_02251\]](#page-49-1) State transition - restart behavior

**Number Heading**

4

**Table C.10: Changed Traceables in R19-03**

**Table C.11: Deleted Traceables in R19-03**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

<span id="page-127-0"></span>**C.4.3 Deleted Traceables in R19-03**

<span id="page-127-1"></span>**C.4.4 Added Constraints in R19-03**

<span id="page-127-2"></span>**C.4.5 Changed Constraints in R19-03**

<span id="page-127-3"></span>**C.4.6 Deleted Constraints in R19-03**

none

none

none

128 of 133

**Number Heading**

[\[SWS\\_EM\\_02241\]](#page-41-2) Machine State Startup Completion

[SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [\[SWS\\_EM\\_02002\]](#page-86-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-86-4) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-86-5) ExecutionClient::ExecutionClient API [SWS\_EM\_02070] ExecutionReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-87-3) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-88-3) DeterministicClient::~DeterministicClient API [\[SWS\\_EM\\_02216\]](#page-88-4) DeterministicClient::WaitForNextActivation API

[\[SWS\\_EM\\_02220\]](#page-88-5) DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-89-2) DeterministicClient::GetRandom API

[\[SWS\\_EM\\_02230\]](#page-89-3) DeterministicClient::GetActivationTime API [\[SWS\\_EM\\_02235\]](#page-90-2) DeterministicClient::GetNextActivationTime API

[\[SWS\\_EM\\_02245\]](#page-51-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-34-2) Process specific Environment Variables

[\[SWS\\_EM\\_02210\]](#page-87-2)

<span id="page-128-0"></span>**C.5 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 19-11**

[\[SWS\\_EM\\_01404\]](#page-30-1) Terminating Process State after Termination Request [\[SWS\\_EM\\_01405\]](#page-30-2) Terminating Process State after Terminating Report

[\[SWS\\_EM\\_02258\]](#page-50-4) State transition - Process termination timeout reporting [\[SWS\\_EM\\_02259\]](#page-51-1) State transition - Process start-up timeout reporting [\[SWS\\_EM\\_02260\]](#page-51-2) State transition - Process start-up timeout reaction

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-128-1"></span>**C.5.1 Added Traceables in R19-11**

[\[SWS\\_EM\\_01401\]](#page-30-7) Process Self Reporting

[\[SWS\\_EM\\_01402\]](#page-29-0) Implicit Running Process State [\[SWS\\_EM\\_01403\]](#page-29-1) Reporting Non-reporting Process

[\[SWS\\_EM\\_02257\]](#page-53-2) Recovery Action API Security

[\[SWS\\_EM\\_02261\]](#page-54-12) Enter Unrecoverable State

[\[SWS\\_EM\\_02262\]](#page-54-13) Enter Unrecoverable State Behavior

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-86-3) [\[SWS\\_EM\\_02003\]](#page-86-4) [\[SWS\\_EM\\_02030\]](#page-86-5) [\[SWS\\_EM\\_02211\]](#page-87-3) [\[SWS\\_EM\\_02215\]](#page-88-3) [\[SWS\\_EM\\_02216\]](#page-88-4) [\[SWS\\_EM\\_02220\]](#page-88-5) [\[SWS\\_EM\\_02225\]](#page-89-2) [\[SWS\\_EM\\_02230\]](#page-89-3) [\[SWS\\_EM\\_02235\]](#page-90-2)

[\[SWS\\_EM\\_02263\]](#page-90-3) [\[SWS\\_EM\\_02264\]](#page-91-2) [\[SWS\\_EM\\_02265\]](#page-91-3) [\[SWS\\_EM\\_02266\]](#page-92-2) [\[SWS\\_EM\\_02267\]](#page-92-3) [\[SWS\\_EM\\_02268\]](#page-93-2) [\[SWS\\_EM\\_02269\]](#page-93-3) [\[SWS\\_EM\\_02270\]](#page-94-2) [\[SWS\\_EM\\_02271\]](#page-94-3) [\[SWS\\_EM\\_02272\]](#page-95-3) [\[SWS\\_EM\\_02273\]](#page-95-4) [\[SWS\\_EM\\_02274\]](#page-95-5) [\[SWS\\_EM\\_02275\]](#page-96-2)

129 of 133

4

**Number Heading**

[\[SWS\\_EM\\_02297\]](#page-52-1) StateClient usage restriction

[\[SWS\\_EM\\_02299\]](#page-80-2) Availability of a Trust Anchor

[\[SWS\\_EM\\_02305\]](#page-82-1) Failed authenticity checks

[\[SWS\\_EM\\_02309\]](#page-83-2) Strict Mode - Executables

[\[SWS\\_EM\\_01001\]](#page-38-0) Execution Dependency error

<span id="page-129-0"></span>**C.5.2 Changed Traceables in R19-11**

[\[SWS\\_EM\\_01002\]](#page-30-3) Idle Process State

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-34-6) Startup order

130 of 133

[\[SWS\\_EM\\_02307\]](#page-83-0) Strict Mode - Execution manifest

[\[SWS\\_EM\\_02308\]](#page-83-1) Strict Mode - Service Instance manifests

[\[SWS\\_EM\\_02306\]](#page-82-2) Machine Manifest

[\[SWS\\_EM\\_02298\]](#page-98-2) Canceling ongoing state transition

[\[SWS\\_EM\\_02300\]](#page-80-3) Integrity and Authenticity of processed [Machine Manifest](#page-12-4)

[\[SWS\\_EM\\_02303\]](#page-80-6) Integrity and Authenticity of processed [Execution Manifests](#page-12-5)

[\[SWS\\_EM\\_02304\]](#page-80-7) Integrity and Authenticity of processed [Service Instance Manifests](#page-12-7)

**Table C.12: Added Traceables in R19-11**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02301\]](#page-80-4) Integrity and Authenticity of each [Executable](#page-11-3) [\[SWS\\_EM\\_02302\]](#page-80-5) Integrity and Authenticity of shared objects

[\[SWS\\_EM\\_02276\]](#page-96-3) [\[SWS\\_EM\\_02277\]](#page-97-2) [\[SWS\\_EM\\_02278\]](#page-97-3) [\[SWS\\_EM\\_02279\]](#page-98-1) [\[SWS\\_EM\\_02281\]](#page-100-3) [\[SWS\\_EM\\_02282\]](#page-100-4) [\[SWS\\_EM\\_02283\]](#page-101-3) [\[SWS\\_EM\\_02284\]](#page-102-3) [\[SWS\\_EM\\_02286\]](#page-102-2) [\[SWS\\_EM\\_02287\]](#page-103-3) [\[SWS\\_EM\\_02288\]](#page-103-4) [\[SWS\\_EM\\_02289\]](#page-103-5) [\[SWS\\_EM\\_02290\]](#page-101-4) [\[SWS\\_EM\\_02291\]](#page-101-5) [\[SWS\\_EM\\_02292\]](#page-103-6)

4

**Number Heading**

[\[SWS\\_EM\\_01003\]](#page-30-4) Starting Process State

[\[SWS\\_EM\\_01013\]](#page-45-1) Function Group State [\[SWS\\_EM\\_01014\]](#page-75-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-75-2) Scheduling priority [\[SWS\\_EM\\_01016\]](#page-54-6) Process Restart

[\[SWS\\_EM\\_01024\]](#page-42-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-43-2) Machine State Restart

[\[SWS\\_EM\\_01032\]](#page-40-0) Machine States configuration [\[SWS\\_EM\\_01033\]](#page-45-0) Process start-up configuration

[\[SWS\\_EM\\_01042\]](#page-75-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-31-2) Start Dependent Processes [\[SWS\\_EM\\_01051\]](#page-32-2) Termination of Processes

[\[SWS\\_EM\\_01062\]](#page-54-7) Process Restart Behavior [\[SWS\\_EM\\_01063\]](#page-54-8) Process Restart Failed [\[SWS\\_EM\\_01064\]](#page-54-9) Process Restart Successful

[\[SWS\\_EM\\_01055\]](#page-28-2) Initiation of Process termination

[\[SWS\\_EM\\_01066\]](#page-50-1) State transition - start behavior

[\[SWS\\_EM\\_01072\]](#page-33-0) Process Argument Zero [\[SWS\\_EM\\_01073\]](#page-33-1) Simple Arguments

[\[SWS\\_EM\\_01107\]](#page-45-2) Function Group configuration

[\[SWS\\_EM\\_01110\]](#page-45-4) Off States

131 of 133

[\[SWS\\_EM\\_01067\]](#page-52-0) Finish of a successful state transition

[\[SWS\\_EM\\_01074\]](#page-33-2) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-33-3) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-33-4) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-33-5) Long form Arguments without option value

[\[SWS\\_EM\\_01071\]](#page-28-3) Premature Termination of a Reporting Process

[\[SWS\\_EM\\_01060\]](#page-49-0) State transition - termination behavior

[\[SWS\\_EM\\_01065\]](#page-50-0) State transition - Process termination timeout monitoring

[\[SWS\\_EM\\_01109\]](#page-45-3) Misconfigured Process - not assigned to a Function Group

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01041\]](#page-75-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-75-5) Scheduling Other

[\[SWS\\_EM\\_01006\]](#page-30-6) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-32-1) Process Argument Passing

[\[SWS\\_EM\\_01004\]](#page-30-5) Running Process State of Reporting Processes

[\[SWS\\_EM\\_01023\]](#page-41-1) Self initiation of Machine State Startup transition

[\[SWS\\_EM\\_01030\]](#page-27-1) Restriction of process creation right for Processes

4

**Number Heading**

[\[SWS\\_EM\\_01301\]](#page-62-1) Cyclic Execution

[\[SWS\\_EM\\_01302\]](#page-62-2) Cyclic Execution Control

[\[SWS\\_EM\\_01304\]](#page-63-1) Service Modification

[\[SWS\\_EM\\_01308\]](#page-66-2) Random Numbers [\[SWS\\_EM\\_01310\]](#page-66-3) Get Activation Time

[\[SWS\\_EM\\_01305\]](#page-64-2) Worker Pool

[\[SWS\\_EM\\_01303\]](#page-63-0) Cyclic Execution Control Sequence

[\[SWS\\_EM\\_01306\]](#page-64-3) Processing Container Objects

[\[SWS\\_EM\\_01313\]](#page-67-3) Next Activation Time Unknown

[\[SWS\\_EM\\_01353\]](#page-64-1) Event-triggered Cycle Activation [\[SWS\\_EM\\_02076\]](#page-54-10) Get Process States Information [\[SWS\\_EM\\_02077\]](#page-54-11) Process State Transition Event

[\[SWS\\_EM\\_02106\]](#page-76-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-77-1) Maximum system memory usage

[\[SWS\\_EM\\_02241\]](#page-41-2) Machine State Startup Completion [\[SWS\\_EM\\_02242\]](#page-41-3) Further Function Group State Changes [\[SWS\\_EM\\_02243\]](#page-29-2) Handling Execution State Running [\[SWS\\_EM\\_02244\]](#page-29-3) Handling Execution State Terminating

[\[SWS\\_EM\\_02245\]](#page-51-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-34-2) Process specific Environment Variables [\[SWS\\_EM\\_02247\]](#page-34-3) Machine specific Environment Variables [\[SWS\\_EM\\_02248\]](#page-34-4) Environment Variables precedence

[\[SWS\\_EM\\_02249\]](#page-34-5) Missing value from Environment Variable definition

[\[SWS\\_EM\\_02253\]](#page-50-2) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02254\]](#page-45-5) Misconfigured Process - assigned to more than one Function Group

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01311\]](#page-67-1) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-67-2) Get Next Activation Time

[\[SWS\\_EM\\_01351\]](#page-63-2) Execution Cycle Time [\[SWS\\_EM\\_01352\]](#page-63-3) Execution Cycle Timeout

[\[SWS\\_EM\\_02102\]](#page-73-1) Memory control [\[SWS\\_EM\\_02103\]](#page-73-2) CPU usage control

[\[SWS\\_EM\\_02107\]](#page-76-2) Maximum heap

[\[SWS\\_EM\\_02109\]](#page-77-2) Process pre-mapping

[\[SWS\\_EM\\_02250\]](#page-41-4) Machine State Startup

132 of 133

[\[SWS\\_EM\\_02251\]](#page-49-1) State transition - restart behavior

[\[SWS\\_EM\\_02104\]](#page-74-3) Core affinity

4

**Table C.13: Changed Traceables in R19-11**

[\[SWS\\_EM\\_02255\]](#page-50-3) State transition - Process termination timeout reaction

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[SWS\_EM\_02252] State transition - Process termination timeout reporting [SWS\_EM\_02256] State transition - Process start-up timeout reaction

**Table C.14: Deleted Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01070] Acknowledgement of termination request

[SWS\_EM\_01400] Execution Dependency resolution

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful [SWS\_EM\_02058] State Transition Timeout

<span id="page-132-1"></span>**C.5.4 Added Constraints in R19-11**

<span id="page-132-2"></span>**C.5.5 Changed Constraints in R19-11**

<span id="page-132-3"></span>**C.5.6 Deleted Constraints in R19-11**

none

none

none

133 of 133

**Number Heading**

**Number Heading**

<span id="page-132-0"></span>**C.5.3 Deleted Traceables in R19-11**

[SWS\_EM\_01018] Enter Safe State [SWS\_EM\_01026] State Change

[SWS\_EM\_01028] Get State Information

[SWS\_EM\_01005] Terminating Process State

[SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01053] Execution State Running [SWS\_EM\_01061] Enter Safe State Behavior