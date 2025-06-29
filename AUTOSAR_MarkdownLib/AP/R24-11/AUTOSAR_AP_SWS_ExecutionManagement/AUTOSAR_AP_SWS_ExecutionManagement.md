• Requirements for deterministic execution

thread-safety information, return values)

• Requirements for deterministic execution

• The right to create child processes can

• Added support for standardized trace

FunctionGroup, C++ Core Guidelines

• Clarification of Unrecoverable State

• API Refinement (ExecutionClient termination handler, remove

• Added support for Function Group

• API refinement (define lifetime of arguments, error codes, removed

• Added clarification on Execution

be configured by integrator

<span id="page-0-0"></span>**Document Title** Specification of Execution

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 721

Management

**Document Change History**

are removed

access control

Dependencies

points

5

1 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

compliance)

are set to obsolete

• Clarification on error handling during Function Group State transition

• Changes to [ara::exec::ExecErrc](#page-121-0)

• Clarification on interaction between Platform Health Management and

• Clarified handling of unexpected

• [ara::exec::StateClient](#page-111-0) API updated (constructor token removed)

• Invalid state transitions identified and

API and behaviour clarified

Management API and semantics

• Update process lifecycle (terminating

• Added Deterministic Synchronization

Management API and semantics

• Added support for non-reporting

• Introduced support for trusted platform

• Execution Management API uses Core

• Changed Document Status from Final to

• Refinement of State Management

• Document structure modified to reflect

• Further refinement of State

• ara::exec::DeterministicClient

Execution Management

Process termination

handling defined

report optional)

• EM-PHM interaction

• Further refinement of State

support

Processes

published

semantics

5

2 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

current template

types

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Release

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-03-29 19-03

2019-11-28 R19-11 AUTOSAR

• Refinement of Deterministic Execution

• Updated Application Recovery Actions

• Updated Process lifecycle to clarify Process and Execution States

• Deterministic Execution

• Fault Tolerance elaboration

• State Management elaboration, introduction of Function Groups

• Recovery actions for Platform Health

• Resource limitation and deterministic

• Resource Limitation

• State Management

Management

execution

• Initial release

3 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and abbreviations](#page-11-0) 12

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other Functional Clusters](#page-16-0) 17

[6 Requirements Tracing](#page-19-0) 20

[7 Functional specification](#page-23-0) 24

5 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Further applicable specification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Known Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[5.1 Provided Interfaces](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Required Interfaces](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[6.1 Not applicable requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 Functional Cluster Lifecyle](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Startup](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Shutdown](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.3 Restart](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2 Technical Overview](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Executable](#page-24-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2 Modelled Process](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.3 Execution Manifest](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.4 Machine Manifest](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.5 Manifest Format](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 Execution Management Responsibilities](#page-27-0) . . . . . . . . . . . . . . . . . 28 [7.3.1 Error handling](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4 Process Lifecycle Management](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1 Execution State](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1.1 Initialization](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1.2 Termination](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.1.3 Unexpected Termination](#page-32-0) . . . . . . . . . . . . . . . . 33 [7.4.1.4 Application Reporting](#page-33-0) . . . . . . . . . . . . . . . . . 34 [7.4.2 Process States](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4.2.1 Synchronization with Platform Health Management](#page-35-0) . 36 [7.4.3 Trace Process State Transitions](#page-36-0) . . . . . . . . . . . . . . . . 37 [7.4.4 Startup and Termination](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [7.4.4.1 Execution Dependency](#page-37-1) . . . . . . . . . . . . . . . . . 38 [7.4.4.2 Signal Mask](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44

[1.1 What is Execution Management](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-10-2) . . . . . . . . . . . . 11

**Contents**

[7.4.4.3 Arguments](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.4.4 Environment Variables](#page-45-0) . . . . . . . . . . . . . . . . . 46 [7.4.5 Machine Startup Sequence](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [7.5 State Management](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.1 Overview](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.2 Machine State](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5.2.1 Startup](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.5.2.2 Shutdown/Restart](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [7.5.3 Function Group State](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . 58 [7.5.4 State Interaction](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.5.5 State Transition](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6 Resource Limitation](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.6.1 Resource Configuration](#page-75-1) . . . . . . . . . . . . . . . . . . . . . 76 [7.6.2 Resource Monitoring](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78 [7.6.3 Application-level Resource Configuration](#page-78-0) . . . . . . . . . . . 79 [7.6.3.1 CPU Usage](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . 79 [7.6.3.2 Core Affinity](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . 79 [7.6.3.3 Scheduling](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [7.6.3.4 Memory Budget and Monitoring](#page-81-0) . . . . . . . . . . . . 82 [7.6.3.5 Working Folder](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84

[7.7 Fault Tolerance](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.1 Introduction](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.2 Scope](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.3 Threat Model](#page-84-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.4 Execution Management internal Error handling](#page-85-0) . . . . . . . . 86 [7.8 Security](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.8.1 Trusted Platform](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.8.1.1 Handling of failed authenticity checks](#page-89-0) . . . . . . . . . 90 [7.8.2 Identity and Access Management](#page-92-0) . . . . . . . . . . . . . . . 93

[8 API specification](#page-93-0) 94

[8.1 Type Definitions](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.1.1 ExecutionState](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.1.2 ExecutionError](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.1.3 ExecutionErrorEvent](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.1.3.1 ExecutionErrorEvent::executionError](#page-95-1) . . . . . . . . . 96 [8.1.3.2 ExecutionErrorEvent::functionGroup](#page-96-0) . . . . . . . . . 97

[8.2 Class Definitions](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.1 ExecutionClient class](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.1.1 ExecutionClient::ExecutionClient](#page-97-0) . . . . . . . . . . . 98 [8.2.1.2 ExecutionClient::Create](#page-98-0) . . . . . . . . . . . . . . . . 99 [8.2.1.3 ExecutionClient::~ExecutionClient](#page-98-1) . . . . . . . . . . 99

[8.2.1.4 ExecutionClient::ExecutionClient \(deleted Copy](#page-99-0)

[8.2.1.5 ExecutionClient::operator= \(deleted Copy assign-](#page-99-1)

6 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[Constructor\)](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . 100

[ment operator\)](#page-99-1) . . . . . . . . . . . . . . . . . . . . . 100

[8.2.1.6 ExecutionClient::ExecutionClient \(use of default](#page-100-0)

[8.2.1.7 ExecutionClient::operator= \(use of default move as-](#page-100-1)

[8.2.3.2 FunctionGroupState::FunctionGroupState \(Copy](#page-107-1)

[8.2.3.3 FunctionGroupState::FunctionGroupState \(Move](#page-108-0)

[8.2.3.4 FunctionGroupState::operator= \(Copy assignment](#page-108-1)

[8.2.3.5 FunctionGroupState::operator= \(Move assignment](#page-109-0)

[8.2.4.5 StateClient::operator= \(deleted Copy assignment op-](#page-114-1)

[8.2.4.6 StateClient::StateClient \(use of default move con-](#page-114-2)

[8.2.4.7 StateClient::operator= \(use of default move assign-](#page-115-0)

[8.3 Log and Trace Messages](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4 Errors](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.4.1 Execution Management error codes](#page-121-2) . . . . . . . . . . . . . . 122 [8.4.2 ExecException class](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . 123

7 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[8.2.4.8 StateClient::SetState](#page-115-1) . . . . . . . . . . . . . . . . . . 116 [8.2.4.9 StateClient::GetInitialMachineStateTransitionResult](#page-117-0) . 118 [8.2.4.10 StateClient::GetExecutionError](#page-118-0) . . . . . . . . . . . . 119

[8.2.3.6 FunctionGroupState::~FunctionGroupState](#page-109-1) . . . . . 110 [8.2.3.7 FunctionGroupState::operator==](#page-110-0) . . . . . . . . . . . 111 [8.2.3.8 FunctionGroupState::operator!=](#page-110-1) . . . . . . . . . . . . 111 [8.2.4 StateClient class](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.2.4.1 StateClient::StateClient](#page-112-0) . . . . . . . . . . . . . . . . 113 [8.2.4.2 StateClient::Create](#page-112-1) . . . . . . . . . . . . . . . . . . . 113 [8.2.4.3 StateClient::~StateClient](#page-113-0) . . . . . . . . . . . . . . . . 114 [8.2.4.4 StateClient::StateClient \(deleted Copy Constructor\)](#page-114-0) . 115

[8.2.1.8 ExecutionClient::ReportExecutionState](#page-101-0) . . . . . . . . 102 [8.2.2 FunctionGroup class](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . 102 [8.2.2.1 FunctionGroup::FunctionGroup](#page-102-0) . . . . . . . . . . . . 103 [8.2.2.2 FunctionGroup::FunctionGroup \(Default Constructor\)](#page-102-1) 103 [8.2.2.3 FunctionGroup::FunctionGroup \(Copy Constructor\)](#page-103-0) . 104 [8.2.2.4 FunctionGroup::FunctionGroup \(Move Constructor\)](#page-103-1) . 104 [8.2.2.5 FunctionGroup::operator= \(Copy assignment operator\)1](#page-104-0)05 [8.2.2.6 FunctionGroup::operator= \(Move assignment operator\)1](#page-104-1)05 [8.2.2.7 FunctionGroup::~FunctionGroup](#page-105-0) . . . . . . . . . . . 106 [8.2.2.8 FunctionGroup::operator==](#page-105-1) . . . . . . . . . . . . . . 106 [8.2.2.9 FunctionGroup::operator!=](#page-106-0) . . . . . . . . . . . . . . . 107 [8.2.3 FunctionGroupState class](#page-106-1) . . . . . . . . . . . . . . . . . . . . 107 [8.2.3.1 FunctionGroupState::FunctionGroupState](#page-107-0) . . . . . . 108

[move constructor\)](#page-100-0) . . . . . . . . . . . . . . . . . . . 101

[signment\)](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . 101

[Constructor\)](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . 108

[Constructor\)](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . 109

[operator\)](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . 109

[operator\)](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . 110

[erator\)](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 115

[structor\)](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . . 115

[ment\)](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[8.4.2.1 ExecException::ExecException](#page-123-0) . . . . . . . . . . . . 124 [8.4.3 GetExecErrorDomain function](#page-123-1) . . . . . . . . . . . . . . . . . 124 [8.4.4 MakeErrorCode function](#page-124-0) . . . . . . . . . . . . . . . . . . . . 125 [8.4.5 ExecErrorDomain class](#page-124-1) . . . . . . . . . . . . . . . . . . . . . 125 [8.4.5.1 ExecErrorDomain::ExecErrorDomain](#page-125-0) . . . . . . . . . 126 [8.4.5.2 ExecErrorDomain::Name](#page-125-1) . . . . . . . . . . . . . . . 126 [8.4.5.3 ExecErrorDomain::Message](#page-126-0) . . . . . . . . . . . . . . 127 [8.4.5.4 ExecErrorDomain::ThrowAsException](#page-126-1) . . . . . . . . 127

[9 Service Interfaces](#page-127-0) 128

[A Mentioned Manifest Elements](#page-128-0) 129

[B Platform Extension Interfaces \(normative\)](#page-138-0) 139

[C Change history of AUTOSAR traceable items](#page-139-0) 140

[lease R24-11](#page-139-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [C.1.1 Added Specification Items in R24-11](#page-139-2) . . . . . . . . . . . . . . 140 [C.1.2 Changed Specification Items in R24-11](#page-139-3) . . . . . . . . . . . . 140 [C.1.3 Deleted Specification Items in R24-11](#page-143-0) . . . . . . . . . . . . . 144 [C.1.4 Added Constraints in R24-11](#page-145-0) . . . . . . . . . . . . . . . . . . 146 [C.1.5 Changed Constraints in R24-11](#page-145-1) . . . . . . . . . . . . . . . . 146 [C.1.6 Deleted Constraints in R24-11](#page-145-2) . . . . . . . . . . . . . . . . . 146

[lease R23-11](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [C.2.1 Added Specification Items in R23-11](#page-146-1) . . . . . . . . . . . . . . 147 [C.2.2 Changed Specification Items in R23-11](#page-147-0) . . . . . . . . . . . . 148 [C.2.3 Deleted Specification Items in R23-11](#page-150-0) . . . . . . . . . . . . . 151 [C.2.4 Added Constraints in R23-11](#page-150-1) . . . . . . . . . . . . . . . . . . 151 [C.2.5 Changed Constraints in R23-11](#page-150-2) . . . . . . . . . . . . . . . . 151 [C.2.6 Deleted Constraints in R23-11](#page-151-0) . . . . . . . . . . . . . . . . . 152

[lease R22-11](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [C.3.1 Added Specification Items in R22-11](#page-151-2) . . . . . . . . . . . . . . 152 [C.3.2 Changed Specification Items in R22-11](#page-151-3) . . . . . . . . . . . . 152 [C.3.3 Deleted Specification Items in R22-11](#page-154-0) . . . . . . . . . . . . . 155 [C.3.4 Added Constraints in R22-11](#page-154-1) . . . . . . . . . . . . . . . . . . 155 [C.3.5 Changed Constraints in R22-11](#page-154-2) . . . . . . . . . . . . . . . . 155 [C.3.6 Deleted Constraints in R22-11](#page-154-3) . . . . . . . . . . . . . . . . . 155

[lease R21-11](#page-154-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [C.4.1 Added Specification Items in R21-11](#page-154-5) . . . . . . . . . . . . . . 155 [C.4.2 Changed Specification Items in R21-11](#page-155-0) . . . . . . . . . . . . 156 [C.4.3 Deleted Specification Items in R21-11](#page-156-0) . . . . . . . . . . . . . 157 [C.4.4 Added Constraints in R21-11](#page-157-0) . . . . . . . . . . . . . . . . . . 158 [C.4.5 Changed Constraints in R21-11](#page-157-1) . . . . . . . . . . . . . . . . 158

[C.1 Traceable item history of this document according to AUTOSAR Re-](#page-139-1)

[C.2 Traceable item history of this document according to AUTOSAR Re-](#page-146-0)

[C.3 Traceable item history of this document according to AUTOSAR Re-](#page-151-1)

[C.4 Traceable item history of this document according to AUTOSAR Re-](#page-154-4)

8 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[C.4.6 Deleted Constraints in R21-11](#page-157-2) . . . . . . . . . . . . . . . . . 158

[lease R20-11](#page-157-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [C.5.1 Added Specification Items in R20-11](#page-157-4) . . . . . . . . . . . . . . 158 [C.5.2 Changed Specification Items in R20-11](#page-159-0) . . . . . . . . . . . . 160 [C.5.3 Deleted Specification Items in R20-11](#page-160-0) . . . . . . . . . . . . . 161 [C.5.4 Added Constraints in R20-11](#page-160-1) . . . . . . . . . . . . . . . . . . 161 [C.5.5 Changed Constraints in R20-11](#page-160-2) . . . . . . . . . . . . . . . . 161 [C.5.6 Deleted Constraints in R20-11](#page-160-3) . . . . . . . . . . . . . . . . . 161

[lease R19-11](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [C.6.1 Added Specification Items in R19-11](#page-161-1) . . . . . . . . . . . . . . 162 [C.6.2 Changed Specification Items in R19-11](#page-163-0) . . . . . . . . . . . . 164 [C.6.3 Deleted Specification Items in R19-11](#page-165-0) . . . . . . . . . . . . . 166 [C.6.4 Added Constraints in R19-11](#page-165-1) . . . . . . . . . . . . . . . . . . 166 [C.6.5 Changed Constraints in R19-11](#page-165-2) . . . . . . . . . . . . . . . . 166 [C.6.6 Deleted Constraints in R19-11](#page-166-0) . . . . . . . . . . . . . . . . . 167

[lease 19-03](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [C.7.1 Added Specification Items in R19-03](#page-166-2) . . . . . . . . . . . . . . 167 [C.7.2 Changed Specification Items in R19-03](#page-166-3) . . . . . . . . . . . . 167 [C.7.3 Deleted Specification Items in R19-03](#page-167-0) . . . . . . . . . . . . . 168 [C.7.4 Added Constraints in R19-03](#page-167-1) . . . . . . . . . . . . . . . . . . 168 [C.7.5 Changed Constraints in R19-03](#page-168-0) . . . . . . . . . . . . . . . . 169 [C.7.6 Deleted Constraints in R19-03](#page-168-1) . . . . . . . . . . . . . . . . . 169

[lease 18-10](#page-168-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [C.8.1 Added Specification Items in 18-10](#page-168-3) . . . . . . . . . . . . . . 169 [C.8.2 Changed Specification Items in 18-10](#page-168-4) . . . . . . . . . . . . . 169 [C.8.3 Deleted Specification Items in 18-10](#page-170-0) . . . . . . . . . . . . . . 171 [C.8.4 Added Constraints in 18-10](#page-170-1) . . . . . . . . . . . . . . . . . . . 171 [C.8.5 Changed Constraints in 18-10](#page-170-2) . . . . . . . . . . . . . . . . . 171 [C.8.6 Deleted Constraints in 18-10](#page-170-3) . . . . . . . . . . . . . . . . . . 171

[lease 18-03](#page-170-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [C.9.1 Added Specification Items in 18-03](#page-170-5) . . . . . . . . . . . . . . 171 [C.9.2 Changed Specification Items in 18-03](#page-172-0) . . . . . . . . . . . . . 173 [C.9.3 Deleted Specification Items in 18-03](#page-173-0) . . . . . . . . . . . . . . 174 [C.9.4 Added Constraints in 18-03](#page-174-0) . . . . . . . . . . . . . . . . . . . 175 [C.9.5 Changed Constraints in 18-03](#page-174-1) . . . . . . . . . . . . . . . . . 175 [C.9.6 Deleted Constraints in 18-03](#page-174-2) . . . . . . . . . . . . . . . . . . 175

[lease 17-10](#page-174-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [C.10.1 Added Specification Items in 17-10](#page-174-4) . . . . . . . . . . . . . . 175 [C.10.2 Changed Specification Items in 17-10](#page-175-0) . . . . . . . . . . . . . 176 [C.10.3 Deleted Specification Items in 17-10](#page-177-0) . . . . . . . . . . . . . . 178

[C.5 Traceable item history of this document according to AUTOSAR Re-](#page-157-3)

[C.6 Traceable item history of this document according to AUTOSAR Re-](#page-161-0)

[C.7 Traceable item history of this document according to AUTOSAR Re-](#page-166-1)

[C.8 Traceable item history of this document according to AUTOSAR Re-](#page-168-2)

[C.9 Traceable item history of this document according to AUTOSAR Re-](#page-170-4)

[C.10 Traceable item history of this document according to AUTOSAR Re-](#page-174-3)

9 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[C.10.4 Added Constraints in 17-10](#page-177-1) . . . . . . . . . . . . . . . . . . . 178 [C.10.5 Changed Constraints in 17-10](#page-177-2) . . . . . . . . . . . . . . . . . 178 [C.10.6 Deleted Constraints in 17-10](#page-177-3) . . . . . . . . . . . . . . . . . . 178

[lease 17-03](#page-177-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.11.1 Added Specification Items in 17-03](#page-177-5) . . . . . . . . . . . . . . 178 [C.11.2 Changed Specification Items in 17-03](#page-179-0) . . . . . . . . . . . . . 180 [C.11.3 Deleted Specification Items in 17-03](#page-179-1) . . . . . . . . . . . . . . 180 [C.11.4 Added Constraints in 17-03](#page-179-2) . . . . . . . . . . . . . . . . . . . 180 [C.11.5 Changed Constraints in 17-03](#page-179-3) . . . . . . . . . . . . . . . . . 180 [C.11.6 Deleted Constraints in 17-03](#page-179-4) . . . . . . . . . . . . . . . . . . 180

[C.11 Traceable item history of this document according to AUTOSAR Re-](#page-177-4)

10 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-10-0"></span>**1 Introduction and functional overview**

tional cluster within the [Adaptive Platform Foundation](#page-12-1).

perform run-time scheduling of applications.

<span id="page-10-1"></span>**1.1 What is Execution Management**

[AUTOSAR Adaptive Platform](#page-12-3).

[cation Management](#page-12-8).

This document is the software specification of the [Execution Management](#page-12-0) func-

[Execution Management](#page-12-0) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of applications. [Execution Management](#page-12-0) works with, and configures, the [Operating System](#page-12-2) to

Section [7](#page-23-0) describes how [Execution Management](#page-12-0) concepts are realized within the

[Execution Management](#page-12-0) is the functional cluster within the [Adaptive Platform](#page-12-1) [Foundation](#page-12-1) that is responsible for platform initialization and the startup and shutdown of [Modelled Processes](#page-12-4). [Modelled Processes](#page-12-4) are self-contained, e.g. have internal control of thread creation. [Execution Management](#page-12-0) performs these tasks using information contained within one or more [Manifest](#page-12-5) content such as when and how [Executables](#page-12-6) should be started. [Execution Management](#page-12-0) also provides sup-

The set of programming interfaces to the [Adaptive Applications](#page-12-7) is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include

[Execution Management](#page-12-0), in common with other applications is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-12-0) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and user-level applications. Therefore, Execution Management has no standardized dependencies. The launching order of applications is derived by [Execution Management](#page-12-0) according to the specification defined in this

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-12-8) functional cluster [\[1\]](#page-13-2) of the [Adaptive Platform](#page-12-1) [Foundation](#page-12-1). In order to use the Adaptive AUTOSAR Services, the functional clusters in the [Adaptive Platform Foundation](#page-12-1) must be properly initialized beforehand. Please refer to the respective specifications regarding more information on [Communi-](#page-12-8)

11 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

document to ensure proper startup of the [AUTOSAR Adaptive Platform](#page-12-3).

port for State Management (see Section [7.5\)](#page-49-0) and Security (Section [7.8\)](#page-87-0).

<span id="page-10-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

those of [Execution Management](#page-12-0) specified in Section [8.](#page-93-0)

A type of [Modelled Process](#page-12-4) with an associated [Executable](#page-12-6) where [reportingBehavior](#page-128-1) is omitted ([TPS\_MANI\_01279] [\[2\]](#page-13-3)) or set to [reportsExecutionState](#page-129-0). A [Reporting Pro](#page-11-1)[cess](#page-11-1) is expected to report its Execution State to [Execution](#page-12-0)

A type of [Modelled Process](#page-12-4) with an associated [Executable](#page-12-6) where [reportingBehavior](#page-128-1) is set to [doesNotReportExecu](#page-129-1)[tionState](#page-129-1) ([TPS\_MANI\_01279] [\[2\]](#page-13-3)). Please note that the *Nonreporting Process* was **not** developed for the [AUTOSAR Adap](#page-12-3)[tive Platform](#page-12-3) and for this reason it is not using [Adaptive](#page-12-9) [Platform Services](#page-12-9). For example, it is not using [ara::](#page-97-1) [exec::ExecutionClient](#page-97-1) API and therefore cannot report *Execution State* to [Execution Management](#page-12-0). In general, this type of a process is intended to allow integration of a software that cannot be modified for use with the [AUTOSAR Adaptive](#page-12-3)

A type of [Reporting Process](#page-11-1) that is associated with [Non-re](#page-11-2)[porting Process](#page-11-2) and used to determine when functionality expected from [Non-reporting Process](#page-11-2) is available. Whenever functional dependencies on [Non-reporting Processes](#page-11-2) exist, the integrator can configure proxy [Execution Depen](#page-12-10)[dencies](#page-12-10) on the [Companion Process](#page-11-3) and make the [Compan](#page-11-3)[ion Process](#page-11-3) [kRunning](#page-94-3) reporting conditional on monitored

A type of [Modelled Process](#page-12-4) that has [terminationBehav](#page-135-0)[ior](#page-135-0) configured to [processIsSelfTerminating](#page-137-0). This type of [Modelled Process](#page-12-4) is allowed to self initiate termination procedure (i.e. just terminate with exit status EXIT\_SUCCESS), or wait for [Execution Management](#page-12-0) to initiate termination procedure

The event consumed by [Execution Management](#page-12-0) when a [Modelled Process](#page-12-4) terminates without justified reason, for ex-

• termination before reporting [kRunning](#page-94-3).

• termination without prior request where [termination-](#page-135-0)[Behavior](#page-135-0) is configured to [processIsNotSelfTermi-](#page-137-1)

Please note that every [Unexpected Self-termination](#page-11-4) is also an [Unexpected Termination](#page-11-5), so requirements for the

The event consumed by [Execution Management](#page-12-0) when a [Modelled Process](#page-12-4) terminates with exit status other than 0 (EXIT\_SUCCESS). Any kind of unhandled signal will result in an [Unexpected Termination](#page-11-5) and thus a non 0 exit status.

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

**Term Description**

<span id="page-11-1"></span>Reporting Process

<span id="page-11-2"></span>Non-reporting Process

<span id="page-11-3"></span>Companion Process

<span id="page-11-6"></span>Self-terminating Process

<span id="page-11-4"></span>Unexpected Self-termination

<span id="page-11-5"></span>Unexpected Termination

The glossary below includes acronyms and abbreviations relevant to this document.

[Management](#page-12-0).

[Platform](#page-12-3).

via SIGTERM.

[nating](#page-137-1).

later apply here as well.

12 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

ample:

[Non-reporting Process](#page-11-2).

Any state of a [Function Group](#page-12-11), which is not modelled. A [Function Group](#page-12-11) is in an [Undefined Function Group](#page-12-12) [State](#page-12-12) during state transition, if a state transition failed or if an [Unexpected Termination](#page-11-5) or [Unexpected Self-ter-](#page-11-4)

[State Management](#page-12-13) interface to [Execution Management](#page-12-0) to support [Function Group State](#page-12-14) and [Machine State](#page-12-15) man-

A state entered by [Execution Management](#page-12-0) in response to a situation that it cannot resolve. In the state, [Execution Man](#page-12-0)[agement](#page-12-0) stops taking any further actions, terminates all processes managed by [Execution Management](#page-12-0) and provides a

facility for further project-specific handling.

**Table 2.1: Technical Terms**

The following technical terms used in this document are defined in the corresponding

<span id="page-12-8"></span>Communication Management see [\[1\]](#page-13-2) Specification of Communication Management

<span id="page-12-14"></span><span id="page-12-11"></span><span id="page-12-10"></span><span id="page-12-4"></span><span id="page-12-0"></span>Modelled Process see [\[3\]](#page-13-4) Requirements on Execution Management Execution Dependency see [\[3\]](#page-13-4) Requirements on Execution Management Execution Management see [\[3\]](#page-13-4) Requirements on Execution Management Function Group see [\[3\]](#page-13-4) Requirements on Execution Management Function Group State see [\[3\]](#page-13-4) Requirements on Execution Management Machine State see [\[3\]](#page-13-4) Requirements on Execution Management Process State see [\[3\]](#page-13-4) Requirements on Execution Management Operating System see [\[4\]](#page-13-5) Requirements on Operating System Interface

<span id="page-12-23"></span><span id="page-12-21"></span><span id="page-12-19"></span><span id="page-12-15"></span><span id="page-12-13"></span><span id="page-12-2"></span>State Management see [\[5\]](#page-13-6) Requirements of State Management Execution Manifest see [\[6\]](#page-13-7) Methodology for Adaptive Platform Machine Manifest see [\[6\]](#page-13-7) Methodology for Adaptive Platform Service Instance Manifest see [\[6\]](#page-13-7) Methodology for Adaptive Platform

<span id="page-12-29"></span><span id="page-12-22"></span><span id="page-12-18"></span><span id="page-12-16"></span><span id="page-12-9"></span><span id="page-12-7"></span><span id="page-12-6"></span><span id="page-12-5"></span><span id="page-12-3"></span><span id="page-12-1"></span>Adaptive Application see [\[8\]](#page-13-9) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[8\]](#page-13-9) AUTOSAR Glossary Adaptive Platform Foundation see [\[8\]](#page-13-9) AUTOSAR Glossary Adaptive Platform Services see [\[8\]](#page-13-9) AUTOSAR Glossary Manifest see [\[8\]](#page-13-9) AUTOSAR Glossary Executable see [\[8\]](#page-13-9) AUTOSAR Glossary Functional Cluster see [\[8\]](#page-13-9) AUTOSAR Glossary Machine see [\[8\]](#page-13-9) AUTOSAR Glossary Processed Manifest see [\[8\]](#page-13-9) AUTOSAR Glossary Process see [\[8\]](#page-13-9) AUTOSAR Glossary Service see [\[8\]](#page-13-9) AUTOSAR Glossary Service Interface see [\[8\]](#page-13-9) AUTOSAR Glossary Service Discovery see [\[8\]](#page-13-9) AUTOSAR Glossary Trusted Platform see [\[8\]](#page-13-9) AUTOSAR Glossary

<span id="page-12-25"></span><span id="page-12-20"></span>Platform Health Management see [\[7\]](#page-13-8) Specification of Platform Health Management

**Table 2.2: Reference to Technical Terms**

<span id="page-12-24"></span><span id="page-12-17"></span>13 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-12-26"></span>PLATFORM\_CORE see [\[2\]](#page-13-3) TPS Manifest Specification

[mination](#page-11-4) happened.

agement.

<span id="page-12-12"></span>Undefined Function Group State

document mentioned in the table below.

**Term Description**

<span id="page-12-28"></span>StateClient

<span id="page-12-27"></span>Unrecoverable State

<span id="page-13-0"></span>**3 Related documentation**

<span id="page-13-3"></span>[2] Specification of Manifest

<span id="page-13-2"></span>[1] Specification of Communication Management

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-13-5"></span>[4] Requirements on Operating System Interface AUTOSAR\_AP\_RS\_OperatingSystemInterface

AUTOSAR\_AP\_RS\_StateManagement

<span id="page-13-8"></span>[7] Specification of Platform Health Management

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-13-11"></span>[10] Explanation of Adaptive Platform Software Architecture

<span id="page-13-13"></span>[12] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

<span id="page-13-14"></span>[13] Standard for Information Technology–Portable Operating System Interface

<span id="page-13-15"></span>[14] Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, 'Basic Concepts and Taxonomy of Dependable and Secure Computing', IEEE Transac-

14 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-13-4"></span>[3] Requirements on Execution Management

<span id="page-13-6"></span>[5] Requirements of State Management

<span id="page-13-7"></span>[6] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

<span id="page-13-12"></span>[11] Specification of State Management

AUTOSAR\_FO\_RS\_Safety

<span id="page-13-10"></span>[9] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_AP\_SWS\_StateManagement

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

AUTOSAR\_AP\_SWS\_CommunicationManagement

[agement](#page-12-0) are:

<span id="page-13-9"></span>[8] Glossary

Platform

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

The main documents that serve as input for the specification of the [Execution Man-](#page-12-0)

tions on Dependable and Secure Computing, Vol. 1, No. 1, January-March 2004

AUTOSAR provides a core specification [\[9\]](#page-13-10) which is also applicable for [Execution](#page-12-0) [Management](#page-12-0). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for imple-

15 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-14-1"></span>[15] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<span id="page-14-3"></span>[17] Specification of Execution Management

<span id="page-14-0"></span>**3.2 Further applicable specification**

mentation of [Execution Management](#page-12-0).

<span id="page-14-2"></span>[16] Explanation of Identity and Access Management

AUTOSAR\_AP\_SWS\_ExecutionManagement

AUTOSAR\_AP\_EXP\_IdentityAndAccessManagement

<span id="page-15-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of [Execution Management](#page-12-0) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-12-3) with the intent to provide an indication how [Execution Management](#page-12-0) within the context of the [AUTOSAR Adaptive](#page-12-3)

The following functionality is mentioned within this document but is not fully specified

• Section [7.6](#page-75-0) Resource Limitation and Section [7.7](#page-84-0) Fault Tolerance have been expanded in this release, but are not complete. In particular the contents will be expanded with more properties and formal requirements in the next release.

• Thread safety and reentrancy of ara::exec API was not considered in this release.

Section [6.1](#page-22-0) details requirements from [Execution Management](#page-12-0) Requirement Specification [\[3\]](#page-13-4) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-12-0) will evolve in future re-

The functionality described above is subject to modification and will be considered for

16 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-15-1"></span>**4.1 Known Limitations**

in this release:

[Platform](#page-12-3) will evolve in future releases.

leases of the [AUTOSAR Adaptive Platform](#page-12-3).

inclusion in a future release of this document.

<span id="page-16-0"></span>**5 Dependencies to other Functional Clusters**

provided in [\[10\]](#page-13-11).

«aapFunctionalClust... State Management

<span id="page-16-2"></span>daemon-based

+ Create()

daemon-based

<span id="page-16-1"></span>**5.1 Provided Interfaces**

«aapFunctionalClust... Platform Health Management daemon-based

tional Clusters within the AUTOSAR Adaptive Platform.

tional Clusters within the AUTOSAR Adaptive Platform.

«aapAPI,aapNativeInterface» StateClient

«use»

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

+ ReportExecutionState(ExecutionState): Result

<span id="page-16-3"></span>daemon-based

daemon-based

+ Create(function) + GetExecutionError()

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-16-1) ["Provided Interfaces"](#page-16-1) lists the interfaces provided by [Execution Management](#page-12-0) to other Functional Clusters. Section [5.2](#page-17-0) ["](#page-17-0)

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» Execution Management

**Figure 5.1: Interfaces provided by Execution Management to other Functional Clusters**

Figure [5.1](#page-16-2) shows the interfaces provided by [Execution Management](#page-12-0) to other Func-

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

«aapRequiredPort»

«aapFunctionalCluster» Execution Management

**Figure 5.2: Interfaces provided by Execution Management to State Management**

Figure [5.2](#page-16-3) shows the interfaces provided by [Execution Management](#page-12-0) to [State](#page-12-13) [Management](#page-12-13). [Table](#page-0-0) [5.1](#page-0-0) provides a complete list of interfaces provided to other Func-

17 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

+ Create()

«aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use» «use» «use»

«aapFunctionalClust... Diagnostic Management

«aapFunctionalClust... Update and Configuration Management daemon-based

daemon-based

[Required Interfaces"](#page-17-0) lists the interfaces required by [Execution Management](#page-12-0).

AUTOSAR AP R24-11

«aapFunctionalClust... Time Synchronization

daemon-based

«aapAPI,aapNativeInterface» FunctionGroupState

+ Create()

«use» «use»

Diagnostic Management daemon process(es).

report the state of its daemon process to Execution

This interface shall be used by the daemon process(es) inside Update and Configuration Management to report their execution state to Execution Management.

This interface shall be used by the daemon process(es) inside Vehicle Update and Configuration Management to report their execution state to Execution

Diagnostic Management This interface is used to report the status of the

Platform Health Management Platform Health Management uses this interface to

State Management process(es).

report the state of its daemon process.

Management. State Management This interface shall be used to report the state of the

Time Synchronization Time Synchronization shall use this interface to

Management.

State Management This interface shall be used to request

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Execution Management

«aapAPI,aapPortInterface» SupervisedEntity + ReportCheckpoint()

«use» «use» «use» «aapRequiredPort»

> «aapFunctionalClust... Platform Health Management daemon-based

<span id="page-17-1"></span>**Figure 5.3: Interfaces required by Execution Management from other Functional Clusters**

Figure [5.3](#page-17-1) shows the interfaces required by [Execution Management](#page-12-0) from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.2](#page-0-0) provides a complete list of required interfaces from other Functional Clusters within the AUTOSAR

18 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

FunctionGroupStates.

FunctionGroupState transitions.

FunctionGroupState transitions.

«aapInternal» Multi-Process System Interface + SetProcessConfiguration() + StartProcess() + TerminateProcess()

Operating System

*Interface Functional Cluster Purpose*

[ExecutionClient](#page-97-1)

[FunctionGroup](#page-106-2)

Adaptive Platform.

<span id="page-17-0"></span>**5.2 Required Interfaces**

[State](#page-106-2)

Update and Configuration

Vehicle Update and Configuration

[FunctionGroup](#page-102-2) State Management This interface shall be used to construct

[StateClient](#page-111-0) State Management This interface shall be used to request

Management

Management

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

«aapAPI,aapNativeInterf... Logger

enable supervision of its process(es) by Platform

*Functional Cluster Interface Purpose*

Platform Health Management

Log and Trace Logger Execution Management shall use this interface to log

**Table 5.2: Interfaces required from other Functional Clusters**

19 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

standardized messages.

Health Management.

SupervisedEntity Execution Management shall use this interface to

[\[SWS\\_EM\\_02560\]](#page-97-2) [\[SWS\\_EM\\_02561\]](#page-112-2)

[\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02560\]](#page-97-2) [\[SWS\\_EM\\_02561\]](#page-112-2)

[\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02283\]](#page-123-2) [\[SWS\\_EM\\_02286\]](#page-125-2) [\[SWS\\_EM\\_02287\]](#page-125-3) [\[SWS\\_EM\\_02288\]](#page-126-2) [\[SWS\\_EM\\_02289\]](#page-126-3) [\[SWS\\_EM\\_02290\]](#page-123-3) [\[SWS\\_EM\\_02291\]](#page-124-2) [\[SWS\\_EM\\_02542\]](#page-118-1) [\[SWS\\_EM\\_02560\]](#page-97-2) [\[SWS\\_EM\\_02561\]](#page-112-2)

[\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02283\]](#page-123-2) [\[SWS\\_EM\\_02288\]](#page-126-2) [\[SWS\\_EM\\_02289\]](#page-126-3) [\[SWS\\_EM\\_02291\]](#page-124-2) [\[SWS\\_EM\\_02542\]](#page-118-1) [\[SWS\\_EM\\_02560\]](#page-97-2) [\[SWS\\_EM\\_02561\]](#page-112-2)

[\[SWS\\_EM\\_02284\]](#page-124-3) [\[SWS\\_EM\\_02541\]](#page-94-4)

[\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02542\]](#page-118-1)

[\[SWS\\_EM\\_02000\]](#page-94-5) [\[SWS\\_EM\\_02269\]](#page-106-3)

[\[SWS\\_EM\\_02246\]](#page-45-1) [\[SWS\\_EM\\_02247\]](#page-45-2) [\[SWS\\_EM\\_02248\]](#page-46-1) [\[SWS\\_EM\\_02249\]](#page-45-3) [\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02282\]](#page-122-1) [\[SWS\\_EM\\_02283\]](#page-123-2) [\[SWS\\_EM\\_02284\]](#page-124-3) [\[SWS\\_EM\\_02286\]](#page-125-2) [\[SWS\\_EM\\_02287\]](#page-125-3) [\[SWS\\_EM\\_02288\]](#page-126-2) [\[SWS\\_EM\\_02289\]](#page-126-3) [\[SWS\\_EM\\_02290\]](#page-123-3) [\[SWS\\_EM\\_02291\]](#page-124-2)

[\[SWS\\_EM\\_02000\]](#page-94-5) [\[SWS\\_EM\\_02002\]](#page-98-3) [\[SWS\\_EM\\_02272\]](#page-109-2) [\[SWS\\_EM\\_02277\]](#page-113-1)

[\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02279\]](#page-117-1)

[\[SWS\\_EM\\_02003\]](#page-101-2) [\[SWS\\_EM\\_02276\]](#page-112-3) [\[SWS\\_EM\\_02542\]](#page-118-1) [\[SWS\\_EM\\_02562\]](#page-98-2)

[\[SWS\\_EM\\_02562\]](#page-98-2)

[\[SWS\\_EM\\_02562\]](#page-98-2)

[\[SWS\\_EM\\_02544\]](#page-95-2)

[\[SWS\\_EM\\_02546\]](#page-96-3)

[\[SWS\\_EM\\_02284\]](#page-124-3)

[\[SWS\\_EM\\_02562\]](#page-98-2)

[\[SWS\\_EM\\_02281\]](#page-121-3)

[\[SWS\\_EM\\_02586\]](#page-102-3)

5

20 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-8"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++14

<span id="page-19-4"></span>**[RS\_AP\_00129]** Public types defined by functional

<span id="page-19-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-19-2"></span>**[RS\_AP\_00134]** noexcept behavior of class

destructors

<span id="page-19-14"></span>**[RS\_AP\_00137]** Connecting run-time interface with model

<span id="page-19-15"></span>**[RS\_AP\_00138]** Return type of asynchronous function calls

<span id="page-19-13"></span>**[RS\_AP\_00139]** Return type of synchronous function calls

memory allocation

The following tables reference the requirements specified in [\[3\]](#page-13-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-19-9"></span>**[RS\_AP\_00119]** Return values / application errors [\[SWS\\_EM\\_02003\]](#page-101-2) [\[SWS\\_EM\\_02276\]](#page-112-3)

<span id="page-19-10"></span>**[RS\_AP\_00120]** Method and Function names [\[SWS\\_EM\\_02003\]](#page-101-2) [\[SWS\\_EM\\_02276\]](#page-112-3)

<span id="page-19-11"></span>**[RS\_AP\_00121]** Parameter names [\[SWS\\_EM\\_02003\]](#page-101-2) [\[SWS\\_EM\\_02276\]](#page-112-3)

<span id="page-19-5"></span>**[RS\_AP\_00122]** Type names [\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02282\]](#page-122-1)

<span id="page-19-7"></span>**[RS\_AP\_00124]** Variable names [\[SWS\\_EM\\_02544\]](#page-95-2) [\[SWS\\_EM\\_02545\]](#page-95-3)

<span id="page-19-16"></span><span id="page-19-3"></span>**[RS\_AP\_00125]** Enumerator and constant names [\[SWS\\_EM\\_02000\]](#page-94-5) [\[SWS\\_EM\\_02281\]](#page-121-3) **[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02282\]](#page-122-1)

<span id="page-19-12"></span>**[RS\_AP\_00128]** Error reporting [\[SWS\\_EM\\_02003\]](#page-101-2) [\[SWS\\_EM\\_02278\]](#page-115-2)

clusters shall be designed to allow implementation without dynamic

represent a rich and modern programming environment

**Requirement Description Satisfied by**

<span id="page-19-6"></span>**[RS\_AP\_00116]** Header file name [\[SWS\\_EM\\_02544\]](#page-95-2)

[\[SWS\\_EM\\_02002\]](#page-98-3) [\[SWS\\_EM\\_02272\]](#page-109-2) [\[SWS\\_EM\\_02277\]](#page-113-1) [\[SWS\\_EM\\_02325\]](#page-107-2) [\[SWS\\_EM\\_02330\]](#page-108-2) [\[SWS\\_EM\\_02331\]](#page-108-3) [\[SWS\\_EM\\_02332\]](#page-109-3) [\[SWS\\_EM\\_02563\]](#page-99-2) [\[SWS\\_EM\\_02564\]](#page-99-3) [\[SWS\\_EM\\_02565\]](#page-114-3) [\[SWS\\_EM\\_02566\]](#page-114-4) [\[SWS\\_EM\\_02567\]](#page-115-3) [\[SWS\\_EM\\_02568\]](#page-114-5) [\[SWS\\_EM\\_02580\]](#page-100-2)

[\[SWS\\_EM\\_02322\]](#page-103-2) [\[SWS\\_EM\\_02327\]](#page-104-2)

[\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02557\]](#page-96-4)

[\[SWS\\_EM\\_02001\]](#page-97-3) [\[SWS\\_EM\\_02263\]](#page-101-3) [\[SWS\\_EM\\_02269\]](#page-106-3) [\[SWS\\_EM\\_02275\]](#page-111-2) [\[SWS\\_EM\\_02282\]](#page-122-1) [\[SWS\\_EM\\_02284\]](#page-124-3)

[\[SWS\\_EM\\_02560\]](#page-97-2) [\[SWS\\_EM\\_02561\]](#page-112-2) [\[SWS\\_EM\\_02566\]](#page-114-4) [\[SWS\\_EM\\_02567\]](#page-115-3) [\[SWS\\_EM\\_02580\]](#page-100-2) [\[SWS\\_EM\\_02581\]](#page-100-3)

[\[SWS\\_EM\\_02330\]](#page-108-2) [\[SWS\\_EM\\_02332\]](#page-109-3)

[\[SWS\\_EM\\_02269\]](#page-106-3) [\[SWS\\_EM\\_02275\]](#page-111-2) [\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02282\]](#page-122-1) [\[SWS\\_EM\\_02284\]](#page-124-3) [\[SWS\\_EM\\_02290\]](#page-123-3) [\[SWS\\_EM\\_02291\]](#page-124-2) [\[SWS\\_EM\\_02541\]](#page-94-4)

[\[SWS\\_EM\\_02569\]](#page-119-1) [\[SWS\\_EM\\_02570\]](#page-119-2) [\[SWS\\_EM\\_02571\]](#page-120-0) [\[SWS\\_EM\\_02572\]](#page-120-1)

[\[SWS\\_EM\\_01014\]](#page-79-1) [\[SWS\\_EM\\_01015\]](#page-80-0) [\[SWS\\_EM\\_01041\]](#page-79-2) [\[SWS\\_EM\\_01042\]](#page-80-1)

[\[SWS\\_EM\\_02102\]](#page-77-1) [\[SWS\\_EM\\_02103\]](#page-77-2) [\[SWS\\_EM\\_02106\]](#page-81-1) [\[SWS\\_EM\\_02108\]](#page-81-2)

[\[SWS\\_EM\\_01033\]](#page-60-0) [\[SWS\\_EM\\_02559\]](#page-27-1)

[\[SWS\\_EM\\_01012\]](#page-44-1) [\[SWS\\_EM\\_01072\]](#page-44-2) [\[SWS\\_EM\\_01078\]](#page-45-4) [\[SWS\\_EM\\_02246\]](#page-45-1) [\[SWS\\_EM\\_02247\]](#page-45-2) [\[SWS\\_EM\\_02248\]](#page-46-1)

[\[SWS\\_EM\\_02544\]](#page-95-2)

[\[SWS\\_EM\\_02557\]](#page-96-4)

[\[SWS\\_EM\\_01043\]](#page-80-2)

[\[SWS\\_EM\\_02109\]](#page-82-0)

[\[SWS\\_EM\\_02104\]](#page-78-3)

[\[SWS\\_EM\\_02249\]](#page-45-3)

5

21 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02581\]](#page-100-3)

4

<span id="page-20-7"></span>**[RS\_AP\_00140]** Usage of "final specifier" [\[SWS\\_EM\\_02282\]](#page-122-1) [\[SWS\\_EM\\_02544\]](#page-95-2)

<span id="page-20-12"></span>**[RS\_AP\_00144]** Availability of a named constructor [\[SWS\\_EM\\_02276\]](#page-112-3) [\[SWS\\_EM\\_02562\]](#page-98-2)

**Requirement Description Satisfied by**

<span id="page-20-13"></span>**[RS\_AP\_00145]** Availability of special member functions

<span id="page-20-14"></span>**[RS\_AP\_00147]** Classes that are created with an

<span id="page-20-9"></span>**[RS\_AP\_00149]** Error handling for non-initialized

<span id="page-20-10"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-20-15"></span>**[RS\_AP\_00153]** Assignment operators should restrict "this" to lvalues

<span id="page-20-8"></span>**[RS\_AP\_00155]** Avoidance of cluster-specific

<span id="page-20-16"></span>**[RS\_AP\_00156]** Naming conventions for L&T Context ID

<span id="page-20-4"></span>**[RS\_EM\_00002]** Execution Management shall set-up

<span id="page-20-2"></span>**[RS\_EM\_00005]** Execution Management shall support

processes.

processor cores.

each process it starts.

<span id="page-20-3"></span>**[RS\_EM\_00008]** Execution Management shall support

<span id="page-20-0"></span>**[RS\_EM\_00009]** Execution Management shall control

<span id="page-20-1"></span>**[RS\_EM\_00010]** Execution Management shall support

initialization functions

Modelled Process.

one process for the execution of each

the configuration of OS resource budgets for process and groups of

the binding of all threads of a given process to a specified set of

the right to create child process for

multiple instances of Executables.

Functional Cluster

<span id="page-20-17"></span><span id="page-20-5"></span>**[RS\_AP\_00142]** Handling of unsuccessful operations [\[SWS\\_EM\\_02281\]](#page-121-3) **[RS\_AP\_00143]** Use 32-bit integral types by default [\[SWS\\_EM\\_02000\]](#page-94-5)

> InstanceSpecifier as an argument are not copyable, but at most movable.

intended to be used by AUTOSAR Applications and Functional Clusters

<span id="page-20-11"></span>**[RS\_AP\_00151]** C++ Core Guidelines [\[SWS\\_EM\\_02331\]](#page-108-3) [\[SWS\\_EM\\_02332\]](#page-109-3)

<span id="page-20-6"></span>**[RS\_AP\_00154]** Internal namespaces [\[SWS\\_EM\\_02001\]](#page-97-3) [\[SWS\\_EM\\_02263\]](#page-101-3)

[\[SWS\\_EM\\_01006\]](#page-35-1) [\[SWS\\_EM\\_01404\]](#page-35-2)

[\[SWS\\_EM\\_02299\]](#page-87-2) [\[SWS\\_EM\\_02300\]](#page-87-3) [\[SWS\\_EM\\_02301\]](#page-87-4) [\[SWS\\_EM\\_02302\]](#page-88-0) [\[SWS\\_EM\\_02303\]](#page-88-1) [\[SWS\\_EM\\_02305\]](#page-89-1) [\[SWS\\_EM\\_02306\]](#page-90-0) [\[SWS\\_EM\\_02307\]](#page-91-0) [\[SWS\\_EM\\_02308\]](#page-91-1) [\[SWS\\_EM\\_02309\]](#page-91-2)

[\[SWS\\_EM\\_02300\]](#page-87-3) [\[SWS\\_EM\\_02301\]](#page-87-4) [\[SWS\\_EM\\_02302\]](#page-88-0) [\[SWS\\_EM\\_02303\]](#page-88-1) [\[SWS\\_EM\\_02305\]](#page-89-1) [\[SWS\\_EM\\_02306\]](#page-90-0) [\[SWS\\_EM\\_02400\]](#page-92-1) [\[SWS\\_EM\\_02556\]](#page-90-1)

[\[SWS\\_EM\\_01000\]](#page-46-2) [\[SWS\\_EM\\_01001\]](#page-40-0) [\[SWS\\_EM\\_01050\]](#page-39-0) [\[SWS\\_EM\\_01051\]](#page-39-1) [\[SWS\\_EM\\_CONSTR\\_00001\]](#page-39-2) [\[SWS\\_EM\\_CONSTR\\_01744\]](#page-38-0)

[\[SWS\\_EM\\_01023\]](#page-55-0) [\[SWS\\_EM\\_01032\]](#page-50-0) [\[SWS\\_EM\\_01033\]](#page-60-0) [\[SWS\\_EM\\_01060\]](#page-67-0) [\[SWS\\_EM\\_01065\]](#page-67-1) [\[SWS\\_EM\\_01066\]](#page-68-0) [\[SWS\\_EM\\_01067\]](#page-72-0) [\[SWS\\_EM\\_01110\]](#page-60-1) [\[SWS\\_EM\\_02241\]](#page-55-1) [\[SWS\\_EM\\_02245\]](#page-71-0) [\[SWS\\_EM\\_02250\]](#page-54-1) [\[SWS\\_EM\\_02251\]](#page-67-2) [\[SWS\\_EM\\_02253\]](#page-68-1) [\[SWS\\_EM\\_02255\]](#page-67-3) [\[SWS\\_EM\\_02258\]](#page-67-4) [\[SWS\\_EM\\_02259\]](#page-69-0) [\[SWS\\_EM\\_02260\]](#page-68-2) [\[SWS\\_EM\\_02263\]](#page-101-3) [\[SWS\\_EM\\_02266\]](#page-105-2) [\[SWS\\_EM\\_02267\]](#page-105-3) [\[SWS\\_EM\\_02268\]](#page-106-4) [\[SWS\\_EM\\_02269\]](#page-106-3) [\[SWS\\_EM\\_02272\]](#page-109-2) [\[SWS\\_EM\\_02273\]](#page-110-2) [\[SWS\\_EM\\_02274\]](#page-110-3) [\[SWS\\_EM\\_02275\]](#page-111-2) [\[SWS\\_EM\\_02276\]](#page-112-3) [\[SWS\\_EM\\_02277\]](#page-113-1) [\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02280\]](#page-69-1) [\[SWS\\_EM\\_02295\]](#page-64-0) [\[SWS\\_EM\\_02296\]](#page-63-0) [\[SWS\\_EM\\_02297\]](#page-73-0) [\[SWS\\_EM\\_02298\]](#page-63-1) [\[SWS\\_EM\\_02310\]](#page-69-2) [\[SWS\\_EM\\_02312\]](#page-70-0) [\[SWS\\_EM\\_02315\]](#page-72-1) [\[SWS\\_EM\\_02316\]](#page-73-1) [\[SWS\\_EM\\_02321\]](#page-102-4) [\[SWS\\_EM\\_02322\]](#page-103-2) [\[SWS\\_EM\\_02324\]](#page-107-3) [\[SWS\\_EM\\_02325\]](#page-107-2) [\[SWS\\_EM\\_02327\]](#page-104-2) [\[SWS\\_EM\\_02328\]](#page-103-3) [\[SWS\\_EM\\_02329\]](#page-104-3) [\[SWS\\_EM\\_02330\]](#page-108-2) [\[SWS\\_EM\\_02331\]](#page-108-3) [\[SWS\\_EM\\_02332\]](#page-109-3) [\[SWS\\_EM\\_02541\]](#page-94-4) [\[SWS\\_EM\\_02542\]](#page-118-1) [\[SWS\\_EM\\_02543\]](#page-118-2) [\[SWS\\_EM\\_02544\]](#page-95-2) [\[SWS\\_EM\\_02545\]](#page-95-3) [\[SWS\\_EM\\_02546\]](#page-96-3) [\[SWS\\_EM\\_02549\]](#page-57-1) [\[SWS\\_EM\\_02552\]](#page-69-3) [\[SWS\\_EM\\_02555\]](#page-55-2) [\[SWS\\_EM\\_02561\]](#page-112-2) [\[SWS\\_EM\\_02583\]](#page-55-3) [\[SWS\\_EM\\_02584\]](#page-74-0) [\[SWS\\_EM\\_02585\]](#page-74-1)

[\[SWS\\_EM\\_02586\]](#page-102-3) [\[SWS\\_EM\\_CONSTR\\_02556\]](#page-49-3)

[\[SWS\\_EM\\_CONSTR\\_02557\]](#page-50-1) [\[SWS\\_EM\\_CONSTR\\_02558\]](#page-57-2) [\[SWS\\_EM\\_CONSTR\\_02559\]](#page-57-3) [\[SWS\\_EM\\_CONSTR\\_02560\]](#page-74-2)

5

22 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02556\]](#page-90-1)

4

**Requirement Description Satisfied by**

self-initiated graceful shutdown of

integrity and authenticity monitoring.

the ordered startup and shutdown of

State Management functionality.

<span id="page-21-0"></span>**[RS\_EM\_00011]** Execution Management shall support

processes.

a Trusted Platform.

<span id="page-21-3"></span>**[RS\_EM\_00014]** Execution Management shall support

<span id="page-21-4"></span>**[RS\_EM\_00015]** Execution Management shall support

<span id="page-21-1"></span>**[RS\_EM\_00100]** Execution Management shall support

processes.

<span id="page-21-2"></span>**[RS\_EM\_00101]** Execution Management shall support

[\[SWS\\_EM\\_01002\]](#page-34-1) [\[SWS\\_EM\\_01003\]](#page-34-2) [\[SWS\\_EM\\_01004\]](#page-34-3) [\[SWS\\_EM\\_01006\]](#page-35-1) [\[SWS\\_EM\\_01055\]](#page-31-1) [\[SWS\\_EM\\_01210\]](#page-35-3) [\[SWS\\_EM\\_01211\]](#page-36-1) [\[SWS\\_EM\\_01212\]](#page-36-2) [\[SWS\\_EM\\_01309\]](#page-32-1) [\[SWS\\_EM\\_01314\]](#page-32-2) [\[SWS\\_EM\\_01401\]](#page-30-3) [\[SWS\\_EM\\_01402\]](#page-35-4) [\[SWS\\_EM\\_01403\]](#page-34-4) [\[SWS\\_EM\\_01404\]](#page-35-2) [\[SWS\\_EM\\_02000\]](#page-94-5) [\[SWS\\_EM\\_02001\]](#page-97-3) [\[SWS\\_EM\\_02002\]](#page-98-3) [\[SWS\\_EM\\_02003\]](#page-101-2) [\[SWS\\_EM\\_02243\]](#page-33-1) [\[SWS\\_EM\\_02558\]](#page-27-2) [\[SWS\\_EM\\_02560\]](#page-97-2) [\[SWS\\_EM\\_02562\]](#page-98-2) [\[SWS\\_EM\\_02563\]](#page-99-2) [\[SWS\\_EM\\_02564\]](#page-99-3) [\[SWS\\_EM\\_02565\]](#page-114-3) [\[SWS\\_EM\\_02566\]](#page-114-4) [\[SWS\\_EM\\_02567\]](#page-115-3) [\[SWS\\_EM\\_02568\]](#page-114-5) [\[SWS\\_EM\\_02577\]](#page-32-3) [\[SWS\\_EM\\_02578\]](#page-43-1) [\[SWS\\_EM\\_02579\]](#page-44-3) [\[SWS\\_EM\\_02580\]](#page-100-2) [\[SWS\\_EM\\_02581\]](#page-100-3) [\[SWS\\_EM\\_02582\]](#page-31-2)

[\[SWS\\_EM\\_02034\]](#page-86-2) [\[SWS\\_EM\\_02547\]](#page-28-1)

[\[SWS\\_EM\\_02569\]](#page-119-1) [\[SWS\\_EM\\_02570\]](#page-119-2) [\[SWS\\_EM\\_02571\]](#page-120-0) [\[SWS\\_EM\\_02572\]](#page-120-1) [\[SWS\\_EM\\_02573\]](#page-36-3) [\[SWS\\_EM\\_02574\]](#page-37-2) [\[SWS\\_EM\\_02575\]](#page-37-3) [\[SWS\\_EM\\_02576\]](#page-37-4)

[\[SWS\\_EM\\_02400\]](#page-92-1)

[\[SWS\\_EM\\_02548\]](#page-29-0)

4

**Requirement Description Satisfied by**

process lifecycle management.

identification of processes during

standardized trace points throughout

<span id="page-22-2"></span>**[RS\_EM\_00150]** Error Handling. [\[SWS\\_EM\\_02032\]](#page-86-0) [\[SWS\\_EM\\_02033\]](#page-86-1)

**Table 6.1: Requirements Tracing**

*Upstream requirements:* RS\_AP\_00111, RS\_AP\_00115, RS\_AP\_00135, RS\_AP\_00148, RS\_-

dThese requirements are not applicable as they are not within the scope of this re-

23 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

AP\_00141, RS\_AP\_00146, RS\_EM\_00151, RS\_EM\_NA

<span id="page-22-1"></span>**[RS\_EM\_00103]** Execution Management shall support

<span id="page-22-4"></span>**[RS\_EM\_00111]** Execution Management shall assist

<span id="page-22-3"></span>**[RS\_EM\_00152]** Execution Management shall support

<span id="page-22-0"></span>**6.1 Not applicable requirements**

<span id="page-22-5"></span>**[SWS\_EM\_NA]**

lease.c

Machine runtime.

the state transitions.

<span id="page-23-0"></span>**7 Functional specification**

including the start of applications.

transition behavior.

applications.

[cess](#page-12-16).

[Execution Management](#page-12-0) is a functional cluster contained in the [Adaptive Plat](#page-12-1)[form Foundation](#page-12-1). [Execution Management](#page-12-0) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-12-0) works in conjunction with the Operating System. In particular, [Execution Management](#page-12-0) is responsible for configuring the Operating System to

• Section [7.2](#page-24-4) presents an introduction to key terms within [Execution Manage](#page-12-0)[ment](#page-12-0) focusing on the relationship between application, [Executable](#page-12-6), and [Mod](#page-12-4)[elled Process](#page-12-4). With the latter, we refer to an instance of the meta-model describing a process, it will eventually be realized by an operating system [Pro-](#page-12-16)

• Section [7.3](#page-27-0) covers the core [Execution Management](#page-12-0) run-time responsibilities

• Section [7.4](#page-30-0) describes the lifecycle of applications including [Modelled Process](#page-12-4)

• Section [7.5](#page-49-0) covers several topics related to State Management within [Execu](#page-12-0)[tion Management](#page-12-0) including [Function Group](#page-12-11) state management and state

• Section [7.6](#page-75-0) describes how [Execution Management](#page-12-0) supports resource management including the limitation of usage of CPU and memory by an application.

• Section [7.7](#page-84-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

• Section [7.8](#page-87-0) covers the topic of [Trusted Platform](#page-12-17), i.e. ensuring the integrity

24 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of applications.

state transitions and startup / shutdown sequences.

realized within [Execution Management](#page-12-0).

and authenticity of applications.

This chapter describes the functional behavior of [Execution Management](#page-12-0).

[Execution Manifest](#page-12-19), see Section [7.2.3](#page-26-0) and [\[2\]](#page-13-3), and [Service In](#page-12-20)[stance Manifest](#page-12-20) (not used by Ex-

Processed Manifests, stored in a platform-specific format which is efficiently readable at [Machine](#page-12-18) startup.

The Execution Management uses contents of the processed Manifests to start up and configure each [Pro-](#page-12-16)

ecution Management).

[cess](#page-12-16) individually.

<span id="page-24-0"></span>**7.1 Functional Cluster Lifecyle**

<span id="page-24-1"></span>**7.1.1 Startup**

See Section [7.5.2.1.](#page-54-0)

<span id="page-24-2"></span>**7.1.2 Shutdown**

<span id="page-24-3"></span>**7.1.3 Restart**

See Section [7.5.2.2.](#page-56-0)

See Section [7.5.2.2.](#page-56-0)

<span id="page-24-5"></span>**7.2.1 Executable**

Development and Integration

Deployment and Removal

<span id="page-24-4"></span>**7.2 Technical Overview**

[cutable](#page-12-6), and [Modelled Process](#page-12-4).

one or more [Executables](#page-12-6) [TPS\_MANI\_01010] [\[2\]](#page-13-3).

**process Step Software Meta Information**

Linked, configured and calibrated binary for deployment onto the target [Machine](#page-12-18). The binary might contain code which was generated at integra-

Binary installed on the target [Ma](#page-12-18)[chine](#page-12-18). Previous version (if any) re-

The lifecycle of [Executables](#page-12-6) usually consists of:

tion time.

moved.

binary.

Execution [Process](#page-12-16) started as instance of the

This chapter presents a short summary of the relationship between application, [Exe-](#page-12-6)

An [Executable](#page-12-6) is a software unit which is part of an application. It has exactly one entry point (main function) [SWS\_OSI\_01001]. An application can be implemented in

**Table 7.1: Executable Lifecycle**

25 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[Executables](#page-12-6) which belong to the same [Adaptive Application](#page-12-7) might need to be deployed to different [Machines](#page-12-18), e.g. to one high performance [Machine](#page-12-18) and one high

<span id="page-25-1"></span>**Figure 7.1: Executable Lifecycle from deployment to execution**

A [Modelled Process](#page-12-4) is an instance of an [Executable](#page-12-6). On the [AUTOSAR Adap](#page-12-3)[tive Platform](#page-12-3), a [Modelled Process](#page-12-4) is realized at run-time as an OS process. For details on how [Execution Management](#page-12-0) starts and stops [Processes](#page-12-16) see Sec-

[Execution Management](#page-12-0) treats all [Executables](#page-12-6) and the derived [Modelled Pro-](#page-12-4)

**Remark:** In this release of this document it is mostly assumed that [Processes](#page-12-16) are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-12-0) [Management](#page-12-0) only starts and terminates the [Processes](#page-12-16) and while the [Processes](#page-12-16) are running, [Execution Management](#page-12-0) only interacts with the [Processes](#page-12-16) by provid-

26 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[cesses](#page-12-4) the same way, independent of application boundaries.

ing [State Management](#page-12-13) mechanisms (see Section [7.5\)](#page-49-0).

Figure [7.1](#page-25-1) shows the lifecycle of an [Executable](#page-12-6) from deployment to execution.

safety [Machine](#page-12-18).

<span id="page-25-0"></span>**7.2.2 Modelled Process**

tion [7.4.](#page-30-0)

An [Execution Manifest](#page-12-19) is created together with a [Service Instance Mani](#page-12-20)[fest](#page-12-20) (not used by Execution Management) at design time and deployed onto a [Ma-](#page-12-18)

The [Execution Manifest](#page-12-19) specifies the deployment related information of an [Ex](#page-128-2)[ecutable](#page-128-2) and describes in a standardized way the machine specific configuration of [Modelled Process](#page-12-4) properties (startup parameters, resource group assignment,

The [Execution Manifest](#page-12-19) is bundled with the actual executable code in order to

Each instance of an [Executable](#page-12-6) binary, i.e. each started [Process](#page-12-16), is individually configurable, with the option to use a different configuration set per [Machine State](#page-12-15) or per [Function Group State](#page-12-14) (see Section [7.5](#page-49-0) and [TPS\_MANI\_01012], [TPS\_-

To perform its necessary actions, [Execution Management](#page-12-0) imposes a number of requirements on the content of the [Machine Manifest](#page-12-21) and [Execution Manifest](#page-12-19).

For more information regarding the [Execution Manifest](#page-12-19) specification please see

The [Machine Manifest](#page-12-21) is also created at integration time for a specific [Machine](#page-12-18) and is deployed like [Execution Manifests](#page-12-19) whenever its contents change. The [Machine Manifest](#page-12-21) holds all configuration information which cannot be assigned to a specific [Executable](#page-12-6) or its instances (the [Modelled Processes](#page-12-4)), i.e. which is not already covered by an [Execution Manifest](#page-12-19) or a [Service Instance Mani-](#page-12-20)

The contents of a [Machine Manifest](#page-12-21) includes the configuration of [Machine](#page-12-18) prop-

The [Execution Manifests](#page-12-19) and the [Machine Manifest](#page-12-21) can be transformed from the original standardized ARXML into a platform-specific format (called [Processed](#page-12-22) [Manifest](#page-12-22)), which is efficiently readable at [Machine](#page-12-18) startup. The format transformation can be done either off board at integration time or at deployment time, or on the

27 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

erties and features (resources, safety, security, etc.). For details see [\[2\]](#page-13-3).

[Machine](#page-12-18) (by Update and Configuration Management) at installation time.

The validation of the configuration is expected to be done by the vendor tooling.

<span id="page-26-0"></span>**7.2.3 Execution Manifest**

scheduling priorities etc.).

<span id="page-26-1"></span>**7.2.4 Machine Manifest**

<span id="page-26-2"></span>**7.2.5 Manifest Format**

[\[2\]](#page-13-3).

[fest](#page-12-20).

[chine](#page-12-18) together with the [Executable](#page-12-6) it is attached to.

support the deployment of the executable code onto the [Machine](#page-12-18).

MANI\_01013], [TPS\_MANI\_01017] and [TPS\_MANI\_01041] [\[2\]](#page-13-3)).

<span id="page-27-0"></span>**7.3 Execution Management Responsibilities**

in the [Machine Manifest](#page-12-21) and [Execution Manifests](#page-12-19).

application.

set to false.c

other processes.c

sures defined in Section [7.8.](#page-87-0)

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

*Upstream requirements:* [RS\\_EM\\_00009](#page-20-0)

the time of process creation (OS feature).

tegrator should consider several aspects:

to fulfill its task? etc.

[Adaptive Platform](#page-12-3).

[Execution Management](#page-12-0) is responsible for all aspects of [Process](#page-12-16) execution management. A [Process](#page-12-16) is a loaded instance of an [Executable](#page-12-6), which is part of an

[Execution Management](#page-12-0) is started as part of the [AUTOSAR Adaptive Platform](#page-12-3)

[Execution Management](#page-12-0) determines when, and possibly in which order, to start or stop [Processes](#page-12-16), i.e. instances of the deployed [Executables](#page-12-6), based on information

[Execution Management](#page-12-0) ensures that the integrity and authenticity of all [Executa](#page-12-6)[bles](#page-12-6) and [Executable](#page-12-6)-related data (e.g. manifests) is checked. In the case of a failed integrity or authenticity check, [Execution Management](#page-12-0) carries out the mea-

<span id="page-27-2"></span>**[SWS\_EM\_02558] Default value for permissionToCreateChildProcess attribute**

dA [Modelled Process](#page-12-4) without a specified [permissionToCreateChildProcess](#page-135-1) attribute shall be considered by [Execution Management](#page-12-0) as though the attribute was

dIf [permissionToCreateChildProcess](#page-135-1) attribute is false then [Execution Man](#page-12-0)[agement](#page-12-0) shall restrict the rights of the created process such that it cannot start / create

The mechanism by which the restriction of [\[SWS\\_EM\\_02559\]](#page-27-1) is implementationspecific, but could be realized by configuring the process capability attribute mask at

Please note that when setting [permissionToCreateChildProcess](#page-135-1) to true, the in-

• the safety and security implications of this configuration. Does this software come from a trusted source? Is this configuration absolutely necessary for the software

• the process that creates child processes is responsible for termination of processes that it creates; processes not started by [Execution Management](#page-12-0) are not controlled by [Execution Management](#page-12-0) and exist outside of [AUTOSAR](#page-12-3)

28 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-27-1"></span>**[SWS\_EM\_02559] Restriction of process creation right for processes**

startup phase and is responsible for starting and terminating [Processes](#page-12-16).

• the system resources used by the child processes are generally unplanned. It is recommended to assign the parent to a dedicated [ResourceGroup](#page-133-0) to limit the

Depending on the [Machine State](#page-12-15) or on any other [Function Group State](#page-12-14), deployed [Executables](#page-12-6) are started during [AUTOSAR Adaptive Platform](#page-12-3) startup or later, however it is not expected that all will begin active work immediately since many [Processes](#page-12-16) will provide services to other [Processes](#page-12-16) and therefore wait and "listen"

[Execution Management](#page-12-0) derives an ordering for startup/shutdown of deployed [Exe](#page-12-6)[cutables](#page-12-6) within the context of Machine and/or Function Group State changes based on declared [Execution Dependencies](#page-12-10) [\[SWS\\_EM\\_01050\]](#page-39-0). The dependencies are

[Execution Management](#page-12-0) is **not** responsible for run-time scheduling of [Processes](#page-12-16) since this is the responsibility of the Operating System [SWS\_OSI\_01003]. However, [Execution Management](#page-12-0) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-12-0) from the [Machine](#page-12-21)

[Execution Management](#page-12-0) does not perform standardized termination handling - the response to receipt of a signal, e.g. SIGTERM, by [Execution Management](#page-12-0) is there-

dAccording to Adaptive Platform Core [\[9\]](#page-13-10), [Execution Management](#page-12-0) shall provide means to obtain information about errors that occurred during API calls. For that rea-

• [ara::exec::ExecException::ExecException](#page-123-4) [\[SWS\\_EM\\_02283\]](#page-123-2)

• [ara::exec::ExecErrorDomain::ExecErrorDomain](#page-125-4) [\[SWS\\_EM\\_02286\]](#page-125-2)

29 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

described in the [Execution Manifests](#page-12-19), see [TPS\_MANI\_01041] [\[2\]](#page-13-3).

impact on memory and CPU usage.

[Manifest](#page-12-21) and [Execution Manifests](#page-12-19).

All API operations can potentially raise errors.

<span id="page-28-1"></span>**[SWS\_EM\_02547] Obtain error information**

son, [Execution Management](#page-12-0) can return the following errors:

• [ara::exec::ExecException](#page-122-2) [\[SWS\\_EM\\_02282\]](#page-122-1)

• [ara::exec::ExecErrorDomain](#page-124-4) [\[SWS\\_EM\\_02284\]](#page-124-3)

• [ara::exec::ExecErrorDomain::Name](#page-125-5) [\[SWS\\_EM\\_02287\]](#page-125-3)

• [ara::exec::ExecErrorDomain::Message](#page-126-4) [\[SWS\\_EM\\_02288\]](#page-126-2)

• [ara::exec::ExecErrc](#page-121-0) [\[SWS\\_EM\\_02281\]](#page-121-3)

*Upstream requirements:* [RS\\_EM\\_00150](#page-22-2)

for incoming service requests.

fore implementation defined.

<span id="page-28-0"></span>**7.3.1 Error handling**

• [ara::exec::GetExecErrorDomain](#page-123-5) [\[SWS\\_EM\\_02290\]](#page-123-3)

dAccording to Adaptive Platform Core [\[9\]](#page-13-10), [Execution Management](#page-12-0) shall provide

• [ara::exec::ExecErrorDomain::ThrowAsException](#page-126-5) [\[SWS\\_EM\\_02289\]](#page-126-3)

30 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-29-0"></span>**[SWS\_EM\_02548] Create error information**

means to create error information as listed below.

• [ara::exec::MakeErrorCode](#page-124-5) [\[SWS\\_EM\\_02291\]](#page-124-2)

*Upstream requirements:* [RS\\_EM\\_00150](#page-22-2)

c

c

Terminate

<span id="page-30-0"></span>**7.4 Process Lifecycle Management**

**Initializing** application data initialization

<span id="page-30-3"></span>**[SWS\_EM\_01401] ExecutionClient usage restriction**

should be invoked, when SIGTERM is delivered?

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

report its own ExecutionState.c

*Execution States* characterizes the internal lifecycle of a [Process](#page-12-16). In other words, they describe it from the point of view of a [Process](#page-12-16) that is executed. The states visible to the [Process](#page-12-16) are defined by the [ara::exec::ExecutionState](#page-94-6) enumeration, see

<span id="page-30-4"></span>**Figure 7.2: Execution States**

The Execution State of a [Process](#page-12-16) is used by [Execution Management](#page-12-0) to construct and maintain the [Process State](#page-12-23) as described in Section [7.4.2.](#page-34-0) Execution State change notifications from a [Process](#page-12-16) result in [Process State](#page-12-23) changes managed by [Execution Management](#page-12-0). The Execution State and [Process State](#page-12-23) are maintained separately so that there is no explicit dependency between a [Process](#page-12-16)'s Execution State and [Execution Management](#page-12-0)'s [Process State](#page-12-23). This allows future evolution of [Process State](#page-12-23) without impacting the internal Execution State of the

dThe [AUTOSAR Adaptive Platform](#page-12-3) implementation shall only allow a [Process](#page-12-16) to

Because [ara::exec::ExecutionClient](#page-97-1) handles the SIGTERM signal (see [\[SWS\\_EM\\_02560\]](#page-97-2), [\[SWS\\_EM\\_02562\]](#page-98-2), or [\[SWS\\_EM\\_02577\]](#page-32-3)), it is not possible to have multiple instances of this class. Creating a second instance of [ara::exec::Ex](#page-97-1)[ecutionClient](#page-97-1) is unnecessary and creates ambiguity. Please consider following scenario, first instance is created with foo() as a termination handler and second instance is created with bar() as a termination handler. Which termination handler

31 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Running** perform main functionality

<span id="page-30-1"></span>**7.4.1 Execution State**

[\[SWS\\_EM\\_02000\]](#page-94-5).

create process allocate resources

[Process](#page-12-16).

<span id="page-30-2"></span>**7.4.1.1 Initialization**

AUTOSAR AP R24-11

**Terminating** store data, free resources, exit

<span id="page-31-2"></span>**[SWS\_EM\_02582] Single instance of ExecutionClient**

to delays in resolution of [Execution Dependencies](#page-12-10).

<span id="page-31-1"></span>**[SWS\_EM\_01055] Initiation of process termination**

ful termination under the control of the [Process](#page-12-16).

thus not attempt to terminate a process that no longer exists.

On receipt of SIGTERM, a [Process](#page-12-16) commences the actual termination.

signal handling in the [Adaptive Application](#page-12-7) (see [\[SWS\\_EM\\_02577\]](#page-32-3)).

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

SIGTERM signal to the [Process](#page-12-16).c

d[ara::exec::ExecutionClient](#page-97-1) shall treat it as a Violation, when additional in-

[Execution Management](#page-12-0) considers [Process](#page-12-16) initialization complete when the [Pro](#page-12-23)[cess State](#page-12-23) Running is reached whether this is achieved implicitly (by a [Non-re](#page-11-2)[porting Process](#page-11-2)) or explicitly through a [Process](#page-12-16) reporting its Execution State.

A [Process](#page-12-16) is required (see [\[SWS\\_EM\\_01004\]](#page-34-3)) to report [kRunning](#page-94-3) state using the [ara::exec::ExecutionClient::ReportExecutionState](#page-101-4) [\[SWS\\_EM\\_02003\]](#page-101-2) method of class [ara::exec::ExecutionClient](#page-97-1), see [\[SWS\\_EM\\_02001\]](#page-97-3). It would typically report after the completion of its initialization, but before [Service Discov](#page-12-24)[ery](#page-12-24) is completed. If the [Process](#page-12-16) were to report [kRunning](#page-94-3) only after [Service Dis](#page-12-24)[covery](#page-12-24) completion, the non-deterministic delays may impact other [Processes](#page-12-16), due

d[Execution Management](#page-12-0) shall initiate [Process](#page-12-16) termination by sending the

Note that from the perspective of [Execution Management](#page-12-0), requirement [\[SWS\\_EM\\_01055\]](#page-31-1) only requests the initiation of the steps necessary for grace-

It is possible that a process that should be terminated according to [\[SWS\\_EM\\_01055\]](#page-31-1), e.g. during the handling of [Execution Dependencies](#page-12-10), is no longer alive. However, as [Execution Management](#page-12-0) can determine the status of child processes it would

[Execution Management](#page-12-0) may send SIGTERM at any time, even before the [Process](#page-12-16) has reported [kRunning](#page-94-3) state and thus the [Process](#page-12-16) is still in the Initializing

[Execution Management](#page-12-0) provides a termination handler to minimize the required

32 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

stance is being created.c

<span id="page-31-0"></span>**7.4.1.2 Termination**

[Process State](#page-12-23).

<span id="page-32-3"></span>**[SWS\_EM\_02577] Call of Termination Handler**

dOn receipt of SIGTERM [ara::exec::ExecutionClient](#page-97-1) shall invoke the termina-

Please note the API defines the execution context of the termination handler to be a background thread which is maintained by the [ara::exec::ExecutionClient](#page-97-1). It is not executed in a signal handler context, therefore usage of POSIX and ara APIs is

During the Terminating state, the [Process](#page-12-16) is expected to save persistent data and free all internally used resources. The [Process](#page-12-16) indicates completion of the Termi-

[Execution Management](#page-12-0) as the parent [Process](#page-12-16) can detect termination of the child [Process](#page-12-16) and take the appropriate platform-specific actions such as processing execution dependencies that rely on the Terminated state and thus ensure that there is

d[Execution Management](#page-12-0) shall treat a [Modelled Process](#page-12-4) without specified [ter](#page-135-0)[minationBehavior](#page-135-0) as a [Process](#page-12-16) that terminates only on request by [Execution](#page-12-0)

dIn case of [Unexpected Termination](#page-11-5) outside a state transition resulting from previous request from [ara::exec::StateClient::SetState](#page-115-4), [Execution Manage-](#page-12-0)

2. Set the [Function Group State](#page-12-14) (of the [Function Group](#page-12-11) to which the relevant [Modelled Process](#page-12-4) was mapped) to [Undefined Function Group](#page-12-12)

3. Call *undefinedStateCallback* defined by [ara::exec::StateClient](#page-111-0) with

33 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

tion handler defined by [ara::exec::ExecutionClient::Create](#page-98-4).c

not restricted (potential restrictions in the contract of ara APIs still apply).

nating state by termination with exit status 0 (EXIT\_SUCCESS).

no overlap between these [Processes](#page-12-16) when both are running.

<span id="page-32-2"></span>**[SWS\_EM\_01314] Default value for terminationBehavior**

<span id="page-32-1"></span>**[SWS\_EM\_01309] Unexpected Termination of a process**

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

<span id="page-32-0"></span>**7.4.1.3 Unexpected Termination**

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

[ment](#page-12-0) shall perform the following actions:

1. log event, if logging is activated

[ara::exec::ExecutionErrorEvent](#page-95-4).

[Management](#page-12-0).c

[State](#page-12-12).

c

If the [State Management](#page-12-13) decides to invoke the [ara::exec::StateClient::](#page-118-3) [GetExecutionError](#page-118-3) interface, after receiving the *undefinedStateCallback* [\[SWS\\_EM\\_01309\]](#page-32-1) or inside the callback, the [ara::exec::ExecutionErrorEvent](#page-95-4) will contain the same information as provided by the *undefinedStateCallback*. This is guaranteed by [\[SWS\\_EM\\_02542\]](#page-118-1). Please note that [\[SWS\\_EM\\_01309\]](#page-32-1) also applies

Correct *Execution State* reporting performed by [Processes](#page-12-16) is a part of consistent

d[Execution Management](#page-12-0) shall return [kInvalidTransition](#page-121-4) when a [Process](#page-12-16) reports Execution State [kRunning](#page-94-3) (using the method [ara::exec::Execution-](#page-101-4)[Client::ReportExecutionState](#page-101-4)) and the [Process](#page-12-16) is not in [Process State](#page-12-23)

To prevent denial-of-service attacks on [Execution Management](#page-12-0) an implementation could rate-limit acceptance of Execution State reports or could request the Operating System to terminate the underlying process. However such reactions are not standard-

[Execution Management](#page-12-0) differentiates between two types of [Processes](#page-12-16): [Report](#page-11-1)[ing Processes](#page-11-1) and [Non-reporting Processes](#page-11-2). [Reporting Processes](#page-11-1) are considered to be the normal form of [Processes](#page-12-16) and [Non-reporting Processes](#page-11-2)

[Non-reporting Processes](#page-11-2) can be used to support running [Executables](#page-12-6) which have not been designed with the [AUTOSAR Adaptive Platform](#page-12-3) in mind. For example, if an [Executable](#page-12-6) is available as binary only, if it is not feasible to patch its source

The implicit transition to Running [Process State](#page-12-23) is described by [\[SWS\\_EM\\_01402\]](#page-35-4)

In safety related systems the system designer has to use [Non-reporting Process](#page-11-2) functionality with care. Such [Processes](#page-12-16) will probably not provide safety critical functionality and will not be monitored by [Platform Health Management](#page-12-25) but still they might influence other safety related [Processes](#page-12-16) and therefore can introduce a safety risk. To isolate [Non-reporting Processes](#page-11-2) from safety critical parts [Resource-](#page-133-0)

An attempt to report *Execution State* by a [Non-reporting Process](#page-11-2) is considered

34 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

code or if the [Executable](#page-12-6) is only used during development time.

for [Unexpected Self-termination](#page-11-4).

behavior of [Execution Management](#page-12-0).

<span id="page-33-1"></span>**[SWS\_EM\_02243] Handling Execution State Running**

<span id="page-33-0"></span>**7.4.1.4 Application Reporting**

Starting.c

ized.

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

are considered to be an exception.

[Group](#page-133-0) can be used (see Section [7.6\)](#page-75-0).

an error by [Execution Management](#page-12-0).

<span id="page-34-4"></span>**[SWS\_EM\_01403] Reporting Non-reporting Process**

Violation when invoked by a [Non-reporting Process](#page-11-2).c

[States](#page-12-23), which are not in conflict/not replacing the existing ones.

**Starting** process created, resources allocated

<span id="page-34-1"></span>**[SWS\_EM\_01002] Idle Process State** *Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

[Process](#page-12-16) and to resource allocation.c

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

and resources have been allocated.c

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

<span id="page-34-2"></span>**[SWS\_EM\_01003] Starting Process State**

d[ara::exec::ExecutionClient::ReportExecutionState](#page-101-4) shall treat it as a

[Process States](#page-12-23) characterize the lifecycle of a [Process](#page-12-16) from the point of view of [Execution Management](#page-12-0). In other words, [Process States](#page-12-23) represent the [Exe](#page-12-0)[cution Management](#page-12-0) internal tracking of the *Execution States* (see Section [7.4.1\)](#page-30-1) and hence there is no need for a standardized type. Note that each [Process](#page-12-16) is independent and therefore has its own [Process State](#page-12-23). [Process State](#page-12-23) is used by [Execution Management](#page-12-0) to resolve Execution Dependencies, manage timeouts, etc.

Additionally to the existing values for the [Process State](#page-12-23) (Idle, Starting, Running, Terminating, Terminated), the implementation may define its own [Process](#page-12-23)

**Figure 7.3: process Lifecycle**

dThe Idle [Process State](#page-12-23) shall be the [Process State](#page-12-23) prior to creation of the

dThe Starting [Process State](#page-12-23) shall apply when the [Process](#page-12-16) has been created

dThe Running [Process State](#page-12-23) shall apply to a [Reporting Process](#page-11-1) after it has

35 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-34-3"></span>**[SWS\_EM\_01004] Running Process State of Reporting Processes**

reported [kRunning](#page-94-3) Execution State to [Execution Management](#page-12-0).c

Schedule **Running** Terminate **Terminating**

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

<span id="page-34-0"></span>**7.4.2 Process States**

**Idle** Execute

AUTOSAR AP R24-11

**Terminated** process resources freed

<span id="page-35-4"></span>**[SWS\_EM\_01402] Implicit Running Process State**

dFor [Non-reporting Process](#page-11-2) the transition from Starting to Running [Process](#page-12-23) [State](#page-12-23) shall implicitly apply after [Execution Management](#page-12-0) has allocated the required

dThe Terminating [Process State](#page-12-23) shall apply when [Execution Management](#page-12-0)

dThe Terminated [Process State](#page-12-23) shall apply after the [Process](#page-12-16) has terminated

For [\[SWS\\_EM\\_01006\]](#page-35-1), [Execution Management](#page-12-0) observes the exit status of all [Pro](#page-12-16)[cesses](#page-12-16). The mechanism is implementation dependent but could, for example, use the

From the resource allocation point of view, the Terminated [Process State](#page-12-23) is similar to the Idle [Process State](#page-12-23) – there is no [Process](#page-12-16) running and no resources are allocated. However from the execution point of view, the Terminated [Process](#page-12-23) [State](#page-12-23) is different from Idle as it tells [Execution Management](#page-12-0) that the [Process](#page-12-16) has already been executed, terminated and can be now restarted (if needed) as specified in [\[SWS\\_EM\\_01066\]](#page-68-0). The distinction between [Process State](#page-12-23) Idle and Terminated is relevant for resolving [Execution Dependencies](#page-12-10) to [Self-terminat-](#page-11-6)

[Platform Health Management](#page-12-25) requires [Process State](#page-12-23) information for starting

[Platform Health Management](#page-12-25) needs the information that a Supervised [Process](#page-12-16) reported Execution State [kRunning](#page-94-3) ([\[SWS\\_EM\\_01004\]](#page-34-3)) to start Alive Supervision.

<span id="page-35-3"></span>**[SWS\_EM\_01210] Report "kRunning received event" to Platform Health Manage-**

d[Execution Management](#page-12-0) shall inform [Platform Health Management](#page-12-25) if a Su-

36 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-35-2"></span>**[SWS\_EM\_01404] Terminating Process State after Termination Request**

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

sent SIGTERM signal to the [Process](#page-12-16).c

[ing Processes](#page-11-6) (see Section [7.4.4.1\)](#page-37-1).

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

and stopping of Supervisions. For details see [\[7\]](#page-13-8).

<span id="page-35-0"></span>**7.4.2.1 Synchronization with Platform Health Management**

pervised [Process](#page-12-16) has reported Execution State [kRunning](#page-94-3).c

POSIX waitpid() API.

**ment**

resources and created the run-time process.c

*Upstream requirements:* [RS\\_EM\\_00103,](#page-22-1) [RS\\_EM\\_00011](#page-21-0)

<span id="page-35-1"></span>**[SWS\_EM\_01006] Terminated Process State**

and the [Process](#page-12-16) resources have been freed.c

*Upstream requirements:* [RS\\_EM\\_00103,](#page-22-1) [RS\\_EM\\_00011](#page-21-0)

[Platform Health Management](#page-12-25) needs the information that termination of a Supervised [Process](#page-12-16) will be initiated ([\[SWS\\_EM\\_01055\]](#page-31-1)) to stop Intra-process Supervisions.

<span id="page-36-1"></span>**[SWS\_EM\_01211] Report "initiating process termination" event to Platform**

d[Execution Management](#page-12-0) shall inform [Platform Health Management](#page-12-25) when a

[Platform Health Management](#page-12-25) needs the information that a Supervised [Process](#page-12-16) is terminated ([\[SWS\\_EM\\_01006\]](#page-35-1)) to supervise [Self-terminating Processes](#page-11-6).

<span id="page-36-2"></span>**[SWS\_EM\_01212] Report "process terminated" event to Platform Health Man-**

d[Execution Management](#page-12-0) shall inform [Platform Health Management](#page-12-25) when a

Hint: Which [Processes](#page-12-16) are Supervised by [Platform Health Management](#page-12-25) can be determined by referring to the configuration of [Platform Health Management](#page-12-25).

The above notifications are provided through Inter-Functional Cluster Interface(s) between [Execution Management](#page-12-0) and [Platform Health Management](#page-12-25). As such

If [Execution Management](#page-12-0) is used in Safety Critical Platform, then it is suggested to use Alive/Logical/Deadline supervision(s) and report their checkpoints appropriately to

The timing behavior of [Processes](#page-12-16) is a mandatory part of the lifecycle of an application. Wrong timing and timing shortages in [Processes](#page-12-16) can lead to unexpected behavior or failures. Therefore it is important to provide a way to trace [Process](#page-12-16) lifetime events within the [Execution Management](#page-12-0). The following trace points are introduced

dWhenever [Execution Management](#page-12-0) has created a process (see [\[SWS\\_EM\\_01003\]](#page-34-2)), [Execution Management](#page-12-0) shall log a DltMessage of type

37 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

to be able to do a timing analysis of an application based on its [Processes](#page-12-16).

<span id="page-36-3"></span>**[SWS\_EM\_02573] State Transition logging – process created**

interfaces are vendor-specific, their definition (signature) is not standardized.

**Health Management**

**agement**

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

Supervised [Process](#page-12-16) is terminated.c

[Platform Health Management](#page-12-25).

<span id="page-36-0"></span>**7.4.3 Trace Process State Transitions**

*Upstream requirements:* [RS\\_EM\\_00152](#page-22-3)

[ProcessCreated](#page-119-3).c

Supervised [Process](#page-12-16) termination is about to be initiated.c

<span id="page-37-2"></span>**[SWS\_EM\_02574] State Transition logging – process kRunning received**

<span id="page-37-3"></span>**[SWS\_EM\_02575] State Transition logging – process termination request**

<span id="page-37-4"></span>**[SWS\_EM\_02576] State Transition logging – process terminated**

[Management](#page-12-0) shall log a DltMessage of type [ProcessTerminated](#page-120-3).c

down only when their provided services are no longer required.

i.e. that all dependent [Processes](#page-12-16) are running when needed.

the [Process](#page-12-16) defining the dependency is started.

dWhenever [Execution Management](#page-12-0) has received a kRunning (see [\[SWS\\_EM\\_02003\]](#page-101-2)), [Execution Management](#page-12-0) shall log a DltMessage of type

dWhenever [Execution Management](#page-12-0) is requesting a process to be terminated (see [\[SWS\\_EM\\_01055\]](#page-31-1)), [Execution Management](#page-12-0) shall log a DltMessage of type [Pro-](#page-120-2)

dWhenever a process terminates (independent of a success return result), [Execution](#page-12-0)

[Execution Management](#page-12-0) can derive an ordering for the startup and termination of [Processes](#page-12-16) within [State Management](#page-12-13) framework based on the declared [Execu](#page-12-10)[tion Dependencies](#page-12-10). This ensures that applications are started before dependent applications use the services that they provide and, likewise, that applications are shut-

The [Execution Dependencies](#page-12-10), see [TPS\_MANI\_01041] [\[2\]](#page-13-3) and [constr\_1606] [\[2\]](#page-13-3), are configured in the [Execution Manifests](#page-12-19), which is created at integration time based on information provided by the application developer. An [Execution Depen](#page-12-10)[dency](#page-12-10) defines the provider of functionality required by a [Process](#page-12-16) necessary for that [Process](#page-12-16) to provide its own functionality. [Execution Management](#page-12-0) ensures the dependent [Processes](#page-12-16) are in the state defined by the [Execution Dependency](#page-12-10) before

User-level applications are expected to use the service discovery mechanisms of [Com](#page-12-8)[munication Management](#page-12-8) as the primary mechanism for execution sequencing as this is supported both within a [Machine](#page-12-18) and across [Machine](#page-12-18) boundaries. Thus userlevel applications should not rely on [Execution Dependencies](#page-12-10) unless strictly necessary. Which [Processes](#page-12-16) are running depends on the current [Function Group](#page-12-14) [States](#page-12-14), including the [Machine State](#page-12-15), see Section [7.5.](#page-49-0) The integrator should ensure that all service dependencies are mapped to the State Management configuration,

38 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00152](#page-22-3)

*Upstream requirements:* [RS\\_EM\\_00152](#page-22-3)

*Upstream requirements:* [RS\\_EM\\_00152](#page-22-3)

<span id="page-37-0"></span>**7.4.4 Startup and Termination**

<span id="page-37-1"></span>**7.4.4.1 Execution Dependency**

[ProcessKRunningReceived](#page-119-4).c

[cessTerminationRequest](#page-120-2).c

In real life, specifying a simple dependency to a [Process](#page-12-16) might not be sufficient to ensure that the depending service is actually provided. Since some [Processes](#page-12-16) shall reach a certain *Execution State* (see Section [7.4.1\)](#page-30-1) to be able to offer their services to other [Processes](#page-12-16), the dependency information shall also refer to [Process State](#page-12-23) of the [Process](#page-12-16) specified as dependency. With that in mind, the dependency information may be represented as a pair like: <process>.<processState>. For more details

**Dependency on Running Process State** In case [Process](#page-12-16) B has a simple depen-

**Dependency on Terminated Process State** In case [Process](#page-12-16) D depends on

in the dependency section of [Process](#page-12-16) B's [Execution Manifest](#page-12-19).

dency on [Process](#page-12-16) A, the Running [Process State](#page-12-23) of [Process](#page-12-16) A is specified

When [Process](#page-12-16) B has a Running [Execution Dependency](#page-12-10) to [Process](#page-12-16) A, then [Process](#page-12-16) B will only be started once the [Process](#page-12-16) A achieves Running

[Self-terminating Process](#page-11-6) C, the Terminated [Process State](#page-12-23) of [Pro](#page-12-16)[cess](#page-12-16) C is specified in the dependency section of [Process](#page-12-16) D's [Execution](#page-12-19)

If [Process](#page-12-16) D has Terminated [Execution Dependency](#page-12-10) on [Process](#page-12-16) C, then [Process](#page-12-16) D will only be started once [Process](#page-12-16) C reaches the Terminated state.

A Terminated [Execution Dependency](#page-12-10) specified on a non self-terminating [Process](#page-12-16) is considered to be a configuration error as this would indicate a dependency that can only be fulfilled at the next group transition

**Note:** No use-case has been identified for an [Execution Dependency](#page-12-10) on other [Process States](#page-12-23), i.e. Idle or Terminating, and therefore these are not supported for [Execution Dependency](#page-12-10) configuration. See also [\[SWS\\_EM\\_CONSTR\\_01744\]](#page-38-0).

<span id="page-38-0"></span>**[SWS\_EM\_CONSTR\_01744] Definition of process state in the context of the Exe-**

dThe target [ModeDeclaration](#page-130-0) referenced in the role [ExecutionDependency](#page-128-3)[.](#page-128-4)

• It shall be owned by a [ModeDeclarationGroup](#page-130-1) that is referenced by a [Mod](#page-131-0)[eDeclarationGroupPrototype](#page-131-0) (in the role [type](#page-131-1)) that in turn shall be aggre-

• The [shortName](#page-133-1)s of the encapsulated [ModeDeclaration](#page-130-0)s shall only be one of

39 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

regarding the [Process States](#page-12-23) refer to Section [7.4.2.](#page-34-0)

[Process State](#page-12-23).

[\[SWS\\_EM\\_CONSTR\\_00001\]](#page-39-2)

*Upstream requirements:* [RS\\_EM\\_00100](#page-21-1)

gated by a [Process](#page-131-2).

the following values:

**–** Running

[processState](#page-128-4) shall fulfill the following conditions:

[Manifest](#page-12-19).

**cution Dependency**

The following dependency use-cases have been identified:

<span id="page-39-2"></span>**[SWS\_EM\_CONSTR\_00001] Modeling execution dependency for the Termi-**

dA Terminated [ModeDeclaration](#page-130-0) referenced in the [Process](#page-131-2).[stateDepen](#page-132-0)[dentStartupConfig](#page-132-0).[executionDependency](#page-136-0) shall only be allowed if the process referenced in the [stateDependentStartupConfig](#page-132-0).[executionDependency](#page-136-0) has [StartupConfig](#page-135-2).[terminationBehavior](#page-135-0) set to [processIsSelfTerminating](#page-137-0).c

Consider a [Process](#page-12-16), *DataLogger*, which has an [Execution Dependency](#page-12-10) on another [Process](#page-12-16), *Storage*. For startup this means *DataLogger* has a [Execution](#page-12-10) [Dependency](#page-12-10) on *Storage* so the latter is required to be started by [Execution Man-](#page-12-0)

[Processes](#page-12-16) are only started by [Execution Management](#page-12-0) if they reference a requested [Machine State](#page-12-15) or [Function Group State](#page-12-14), but not because of configured [Execution Dependencies](#page-12-10). [Execution Dependencies](#page-12-10) are only used to control a startup or terminate sequence at state transitions. Note that the scope of [Ex](#page-12-10)[ecution Dependency](#page-12-10) resolution is limited to one [Function Group State](#page-12-14) only

dDuring startup of a [Process](#page-12-16), [Execution Management](#page-12-0) shall respect [Execution](#page-12-10) [Dependencies](#page-12-10) by ensuring that each [Process](#page-12-16) upon which the [Process](#page-12-16) to be started depends have reached its requested [Process State](#page-12-23) (at some previous point

The same [Execution Dependencies](#page-12-10) used to define the startup order are also used to define the termination order. However the situation is reversed as [Execution Man](#page-12-0)[agement](#page-12-0) is required to ensure that dependent [Processes](#page-12-16) are terminated **after** the [Process](#page-12-16) to ensure that the services required remain available until no longer required.

dDuring termination of a [Process](#page-12-16), [Execution Management](#page-12-0) shall respect [Execu](#page-12-10)[tion Dependencies](#page-12-10) by ensuring that each [Process](#page-12-16) upon which the [Process](#page-12-16) to

40 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

be terminated depends is not terminated before termination of the [Process](#page-12-16).c

in time) during the current state transition before starting the [Process](#page-12-16).c

[agement](#page-12-0) before *DataLogger* so that *DataLogger* can store its data.

**–** Terminated

*Upstream requirements:* [RS\\_EM\\_00100](#page-21-1)

(see [constr\_1689] [\[2\]](#page-13-3) and [\[SWS\\_EM\\_02245\]](#page-71-0)).

<span id="page-39-0"></span>**[SWS\_EM\_01050] Start Dependent processes**

<span id="page-39-1"></span>**[SWS\_EM\_01051] Termination of processes**

*Upstream requirements:* [RS\\_EM\\_00100](#page-21-1)

*Upstream requirements:* [RS\\_EM\\_00100](#page-21-1)

c

**nated state**

**Example 7.1**

Consider the same [Process](#page-12-16), *DataLogger*, as above which has an [Execution De](#page-12-10)[pendency](#page-12-10) on another [Process](#page-12-16), *Storage*. For termination the [Execution Depen](#page-12-10)[dency](#page-12-10) indicates [Execution Management](#page-12-0) is required to only terminate *Storage* after

Note that [\[SWS\\_EM\\_01051\]](#page-39-1) merely requires [Execution Management](#page-12-0) to not terminate the dependent [Processes](#page-12-16) before terminating a [Process](#page-12-16). It is not an error if the

If no [Execution Dependencies](#page-12-10) are specified between two [Processes](#page-12-16) then no

• *StorageConsistencyChecker*, a self-terminating [Process](#page-12-16), it requires *Storage*

• *ConfigReader*, a service [Process](#page-12-16), it requires that the *StorageConsistency-*

For startup this means [Execution Management](#page-12-0) should start *Storage* and wait till it reports [kRunning](#page-94-3), then [Execution Management](#page-12-0) should start *StorageConsistencyChecker* and wait till it terminates and only then start *ConfigReader*. For termination the [Execution Dependency](#page-12-10) indicates that [Execution Management](#page-12-0) can terminate *Storage* and *ConfigReader* simultaneously because *StorageConsistency-Checker* is already terminated and *ConfigReader* does not have a direct dependency on *Storage*. If *ConfigReader* has to be terminated before *Storage*, then this can be achieved by adding a direct [Execution Dependency](#page-12-10) between *ConfigReader* and

The required dependency information is provided by the application developer. It is adapted to the specific [Machine](#page-12-18) environment at integration time and made available

[Execution Management](#page-12-0) parses the information and uses it to build the startup sequence to ensure that the required antecedent [Processes](#page-12-16) have reached a certain

dIf [Execution Management](#page-12-0) needs to start [Process](#page-12-16) A that depends on another [Process](#page-12-16) B and [Process](#page-12-16) B is not part of the same [Function Group State](#page-12-14) as [Process](#page-12-16) A, then Execution Management shall consider this as an Error and fail to

41 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[Process State](#page-12-23) before starting a dependent [Process](#page-12-16) [\[SWS\\_EM\\_01050\]](#page-39-0).

order is imposed and they can be started or terminated in an arbitrary order.

*DataLogger* so the latter can flush its data during termination.

[Process](#page-12-16) has self-terminated so is not available to be terminated.

• *Storage*, a service [Process](#page-12-16) without any dependencies;

*Checker* has reached [Process State](#page-12-23) Terminated;

to be in [Process State](#page-12-23) Running;

**Example 7.2**

**Example 7.3**

*Storage*.

Consider three [Processes](#page-12-16):

in the [Execution Manifest](#page-12-19).

<span id="page-40-0"></span>**[SWS\_EM\_01001] Execution Dependency error**

*Upstream requirements:* [RS\\_EM\\_00100](#page-21-1)

start [Process](#page-12-16) A.c

Let assume that [Process](#page-12-16) "A" depends on the Running [Process State](#page-12-23) of a [Pro](#page-12-16)[cess](#page-12-16) "B". At a [Machine State](#page-12-15) transition, [Process](#page-12-16) "A" shall be started, because it references the new [Machine State](#page-12-15). However, [Process](#page-12-16) "B" does not reference that [Machine State](#page-12-15), so it is not started. Due to the [Execution Dependency](#page-12-10) between the two [Processes](#page-12-16), [Process](#page-12-16) "A" would never start running in the new [Machine](#page-12-15) [State](#page-12-15) because it waits forever for [Process](#page-12-16) "B". This is considered to be a configura-

Please note that requirement [\[SWS\\_EM\\_01001\]](#page-40-0) effectively forbids any [Execution](#page-12-10) [Dependencies](#page-12-10) that spans outside of a single [Function Group State](#page-12-14) (or a [Ma](#page-12-15)[chine State](#page-12-15)) definition, see also [constr\_1689] [\[2\]](#page-13-3). This is done on purpose, as this kind of dependencies will introduce hidden dependencies between [Function](#page-12-11) [Groups](#page-12-11) or [Function Group States](#page-12-14) and they will not be visible to [State Man](#page-12-13)[agement](#page-12-13). For an illustration on which [Execution Dependencies](#page-12-10) are permitted see Figure [7.13.](#page-65-0) If dependencies between [Function Groups](#page-12-11) need to be expressed (e.g. mapping software could have dependency on GPS software), then this should be

Unlike a [Reporting Process](#page-11-1), a [Non-reporting Process](#page-11-2) is in [Process State](#page-12-23) Running directly after start. Regardless of whether the process has completed its initialization phase and is ready to offer its services or not. This means that Running [Execution Dependencies](#page-12-10) are immediately satisfied and thus do not achieve the original semantics when specified for a [Non-reporting Processes](#page-11-2) without further

This limitation can be overcome by introducing a [Companion Process](#page-11-3), which acts as a representative of the [Non-reporting Process](#page-11-2). The [Companion Process](#page-11-3) waits for availability of the service provided by the [Non-reporting Process](#page-11-2) and reports [kRunning](#page-94-3) to [Execution Management](#page-12-0). The [Processes](#page-12-16) which in fact need the services of the [Non-reporting Process](#page-11-2) can be configured to be dependent on the [Companion Process](#page-11-3). Please note that the Terminated [Execution Depen](#page-12-10)[dency](#page-12-10) is not affected as [Execution Management](#page-12-0) is informed by the [Operating](#page-12-2) [System](#page-12-2) when [Non-reporting Processes](#page-11-2) are Terminated. Please see Figure

42 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

done inside [State Management](#page-12-13). For more information see [\[11\]](#page-13-12).

**Example 7.4**

action.

[7.4](#page-42-0) for more details.

tion error and shall also cause run time error.

<span id="page-42-0"></span>**Figure 7.4: Execution dependencies on Non-reporting Process**

[State](#page-12-23) as per [\[SWS\\_EM\\_01402\]](#page-35-4).

[kRunning](#page-94-3) state.

[Process](#page-12-16) **C**.

• [Non-reporting Process](#page-11-2) (and [Self-terminating Process](#page-11-6)) **A** references FG1:Running. This process is started first (as it doesn't have any [Execu](#page-12-10)[tion Dependencies](#page-12-10) configured) and automatically enters **Running** [Process](#page-12-23)

• [Companion Process](#page-11-3) **B** is started after [Non-reporting Process](#page-11-2) **A** (please note that **A** and **B** are also standard AUTOSAR [Processes](#page-12-16)) enter **Running** state. [Process](#page-12-16) **B** can use project specific method to assess if [Process](#page-12-16) **A** is fully functional and signal this to [Execution Management](#page-12-0) by reporting (or not)

• [Process](#page-12-16) **C** is started when (and only when) [Process](#page-12-16) **B** enters **Running** [Pro](#page-12-23)[cess State](#page-12-23) (i.e. reports [kRunning](#page-94-3)). Please note this [Execution Depen](#page-12-10)[dency](#page-12-10) will work independently from reporting / non-reporting configuration of

43 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

• [Process](#page-12-16) **D** has **Terminated** [Execution Dependency](#page-12-10) configured on [Self-](#page-11-6) [-terminating Process](#page-11-6) (and [Non-reporting Process](#page-11-2)) **A**. As mentioned

[AUTOSAR Adaptive Platform](#page-12-3) is defining a POSIX based system for applications this includes POSIX signals. Signal handling is not a trivial task. Therefore interaction with POSIX signals is limited to a necessary minimum in [AUTOSAR Adaptive Plat](#page-12-3)[form](#page-12-3). The only reason for POSIX signal interaction is [Execution Management](#page-12-0)'s

[Execution Management](#page-12-0) starts [Processes](#page-12-16) with a well defined signal mask to avoid the situation of threads having an undefined signal mask (e.g. threads created by ara).

d[Execution Management](#page-12-0) shall start [Reporting Processes](#page-11-1) with a signal mask

The set of unblocked POSIX signals provided in [\[SWS\\_EM\\_02578\]](#page-43-1) are raised by the OS when an error occurs where there is no reasonable way to continue program execution. According to POSIX, ignoring these signals would lead to undefined behavior. If one of these signals occurs, the default signal handling action, in this case abnormal termination, is performed. Note also that the two POSIX signals SIGSTOP and

[Adaptive Application](#page-12-7) make use of [ara::exec::ExecutionClient](#page-97-1) which im-

[Non-reporting Processes](#page-11-2) won't use the [ara::exec::ExecutionClient](#page-97-1) and will implement their own signal handling. For such applications [Execution Manage-](#page-12-0)

44 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

plements catching the SIGTERM signal (see [\[SWS\\_EM\\_02577\]](#page-32-3)).

earlier this works out of the box (no special action needed here).

[Process](#page-12-16) termination request (see [\[SWS\\_EM\\_01055\]](#page-31-1)).

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

SIGKILL cannot be caught or blocked.

[ment](#page-12-0) prepares an empty signal mask.

having all POSIX signals blocked except of:

<span id="page-43-1"></span>**[SWS\_EM\_02578] Initial signal mask for Reporting Process**

<span id="page-43-0"></span>**7.4.4.2 Signal Mask**

• SIGABRT

• SIGBUS

• SIGFPE

• SIGILL

• SIGSEGV

c

<span id="page-44-3"></span>**[SWS\_EM\_02579] Initial signal mask for Non-Reporting process**

d[Execution Management](#page-12-0) shall start [Non-reporting Processes](#page-11-2) with an empty

[Execution Management](#page-12-0) provides argument passing for a [Process](#page-12-16) containing one or more [StateDependentStartupConfig](#page-136-1) in the role [Process](#page-131-2).[stateDepen](#page-132-0)[dentStartupConfig](#page-132-0). This permits different [Processes](#page-12-16) to be started with different

dAt the initiation of startup of a [Process](#page-12-16), the aggregated [ProcessArgument](#page-132-1) of the [StartupConfig](#page-135-2) referenced by the [StateDependentStartupConfig](#page-136-1) shall be passed to the [Process](#page-12-16) by [Execution Management](#page-12-0) based on [\[SWS\\_EM\\_01072\]](#page-44-2)

Note that [\[SWS\\_EM\\_01012\]](#page-44-1) deliberately does not specify the OS mechanism used to start a [Process](#page-12-16), e.g. the exec-family based POSIX interface, as this is ultimately an

The first argument passed by [Execution Management](#page-12-0) is the name of the [Exe-](#page-12-6)

[Execution Management](#page-12-0) supports passing arguments to a [Process](#page-12-16) in the same way that a shell passes command line arguments to a POSIX process. [Execution](#page-12-0) [Management](#page-12-0) assigns each [argument](#page-132-2).argument to an element in the argv[] array, starting at element index 1, and passes this to the [Process](#page-12-16) main() function. [Pro](#page-132-1)[cessArgument](#page-132-1) ordering is used to preserve the semantics of an (option, argument) pair such as "-b value", where the "-b" argument must precede the "value" argument. This method supports the short form and long form argument passing con-

45 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00103](#page-22-1)

<span id="page-44-1"></span>**[SWS\_EM\_01012] Process Argument Passing**

*Upstream requirements:* [RS\\_EM\\_00010](#page-20-1)

and [\[SWS\\_EM\\_01078\]](#page-45-4).c

implementation specific property.

<span id="page-44-2"></span>**[SWS\_EM\_01072] process Argument Zero**

ventions typically used in POSIX environments.

dArgument 0 shall be set to name of the [Executable](#page-12-6).c

*Upstream requirements:* [RS\\_EM\\_00010](#page-20-1)

signal mask.c

arguments.

[cutable](#page-12-6).

<span id="page-44-0"></span>**7.4.4.3 Arguments**

<span id="page-45-4"></span>**[SWS\_EM\_01078] Process Argument strings**

d[ProcessArgument](#page-132-1).[argument](#page-132-2) shall be passed to the [Process](#page-12-16) in order with the first

The order in which the defined [ProcessArgument](#page-132-1) are passed is defined by the or-

[Execution Management](#page-12-0) initializes environment variables for [Processes](#page-12-16). [Process](#page-12-16) specific environment variables are configured in its [Execution Manifest](#page-12-19). [Machine](#page-12-18) specific environment variables are configured in the [Machine Manifest](#page-12-21). During run-

d[Execution Management](#page-12-0) shall prepare environment variables based on the configuration from [Process](#page-131-2).[stateDependentStartupConfig](#page-132-0).[startupConfig](#page-136-2).[envi-](#page-135-4)

d[Execution Management](#page-12-0) shall prepare environment variables based on the configuration from [Machine](#page-129-2).[environmentVariable](#page-130-2) and pass them during a [Process](#page-12-16)

Please note that AUTOSAR meta model uses [TagWithOptionalValue](#page-136-3) for environment variables definition ([TPS\_MANI\_01208] and [TPS\_MANI\_01209] [\[2\]](#page-13-3)). As explained there, the value ([TagWithOptionalValue](#page-136-3).[value](#page-136-4)) can be omitted as a way

dWhenever [Execution Management](#page-12-0) finds environment variable definition, that has [TagWithOptionalValue](#page-136-3).[value](#page-136-4) missing, it should use empty string as a value for

46 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-45-3"></span>**[SWS\_EM\_02249] Missing value from Environment Variable definition**

time environment variables are accessible via POSIX getenv() command.

[ProcessArgument](#page-132-1).[argument](#page-132-2) starting at Process Argument 1.c

dered [StartupConfig](#page-135-2).[processArgument](#page-135-3) aggregation.

<span id="page-45-1"></span>**[SWS\_EM\_02246] process specific Environment Variables**

[ronmentVariable](#page-135-4) and pass them during a [Process](#page-12-16) start.c

<span id="page-45-2"></span>**[SWS\_EM\_02247] Machine specific Environment Variables**

*Upstream requirements:* [RS\\_EM\\_00010,](#page-20-1) [RS\\_AP\\_00130](#page-19-1)

*Upstream requirements:* [RS\\_EM\\_00010,](#page-20-1) [RS\\_AP\\_00130](#page-19-1)

of specifying environment variable with empty value.

*Upstream requirements:* [RS\\_EM\\_00010,](#page-20-1) [RS\\_AP\\_00130](#page-19-1)

this environment variable.c

*Upstream requirements:* [RS\\_EM\\_00010](#page-20-1)

<span id="page-45-0"></span>**7.4.4.4 Environment Variables**

start.c

<span id="page-46-1"></span>**[SWS\_EM\_02248] Environment Variables precedence**

the environment variable value from the [Execution Manifest](#page-12-19).c

dWhenever the same environment variable is configured within both the [Execution](#page-12-19) [Manifest](#page-12-19) and the [Machine Manifest](#page-12-21) then [Execution Management](#page-12-0) shall use

[Execution Management](#page-12-0) is the [AUTOSAR Adaptive Platform](#page-12-3)'s first process. When ready, [Execution Management](#page-12-0) initiates the [Machine State](#page-12-15) transition from the Off state (the default state before EM is started) to the Startup state ([\[SWS\\_EM\\_01023\]](#page-55-0), [\[SWS\\_EM\\_02250\]](#page-54-1)). During the transition, [Execution Manage](#page-12-0)[ment](#page-12-0) requests startup of processes that exist in the Startup [Machine State](#page-12-15).

After the necessary state transition conditions have been met (see Section [7.5.5](#page-62-0) and Section [7.5.2.1\)](#page-54-0), [Execution Management](#page-12-0) reports [Machine State](#page-12-15) Startup transition confirmation to [State Management](#page-12-13) ([\[SWS\\_EM\\_02241\]](#page-55-1)). At that point, [Exe](#page-12-0)[cution Management](#page-12-0) hands over responsibility for [Function Group](#page-12-11) state manage-

On a [Machine](#page-12-18), which can be any group of resources, i.e. a physical environment, a virtualized environment over a hypervisor, or an OS-level virtualization (container), [Ex](#page-12-0)[ecution Management](#page-12-0) is not necessarily the first process launched; Other processes needed by the system may exist, such as an [Operating System](#page-12-2) init process, or an [Operating System](#page-12-2) Micro-kernel user-level processes like drivers, filesystem, etc. All of these processes might be started and managed outside of the context of the

Please note that an application consists of one or more [Executables](#page-12-6). Therefore to launch an application, [Execution Management](#page-12-0) starts [Processes](#page-12-16) as instances of

dThe startup order of the platform-level [Processes](#page-12-16) shall be determined by [Execu](#page-12-0)[tion Management](#page-12-0) based on [Machine Manifest](#page-12-21) and [Execution Manifest](#page-12-19) in-

47 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

ment (i.e. initiation of state change requests) to [State Management](#page-12-13).

*Upstream requirements:* [RS\\_EM\\_00010,](#page-20-1) [RS\\_AP\\_00130](#page-19-1)

<span id="page-46-0"></span>**7.4.5 Machine Startup Sequence**

[AUTOSAR Adaptive Platform](#page-12-3).

<span id="page-46-2"></span>**[SWS\_EM\_01000] Startup order** *Upstream requirements:* [RS\\_EM\\_00100](#page-21-1)

Figure [7.5](#page-47-0) shows the overall startup sequence.

Please see Section [7.2.3.](#page-26-0)

each [Executable](#page-12-6).

formation.c

State Change

<span id="page-47-0"></span>**Figure 7.5: Startup sequence**

48 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Figure 7.6: AUTOSAR Adaptive Platform Boundary**

49 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[State Management](#page-12-13) functional cluster defines the operational state of an [AUTOSAR](#page-12-3) [Adaptive Platform](#page-12-3), while [Execution Management](#page-12-0) performs the transitions be-

The [Execution Manifest](#page-12-19) allows to define in which states the [Modelled Pro](#page-12-4)[cesses](#page-12-4) have to run (see [\[2\]](#page-13-3)). As mentioned before, a [Modelled Process](#page-12-4) is an instance of an [Executable](#page-12-6), which is part of an [Adaptive Application](#page-12-7). [State](#page-12-13) [Management](#page-12-13) mechanisms grant full control over the set of applications to be executed and ensures that [Processes](#page-12-16) are only executed (and hence resources allocated) when

**Execution State** – An Execution States characterizes the internal lifecycle of each

**Process State** – [Process States](#page-12-23) are managed by an [Execution Management](#page-12-0)

An example for the interaction between these states will be shown in section Section

d[Execution Management](#page-12-0) requires that exactly one [Function Group](#page-12-11) with the name "MachineFG" is configured for each [Machine](#page-12-18). This [Function Group](#page-12-11) has

50 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Four different states are relevant for [Execution Management](#page-12-0):

internal state machine. For details see Section [7.4.2.](#page-34-0)

started [Process](#page-12-16), see Section [7.4.1](#page-30-1)

**Machine State** – see Section [7.5.2](#page-49-2)

**Function Group State** – see Section [7.5.3](#page-57-0)

<span id="page-49-3"></span>**[SWS\_EM\_CONSTR\_02556] Mandatory states**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

<span id="page-49-0"></span>**7.5 State Management**

<span id="page-49-1"></span>**7.5.1 Overview**

actually needed.

[7.5.4.](#page-61-0)

<span id="page-49-2"></span>**7.5.2 Machine State**

several mandatory states:

• **Off**,

• **Verify**,

<span id="page-49-4"></span>• **Startup**,

• **Restart**.

c

• **Shutdown**, and

tween different states.

In order to clarify the required contents of the "MachineFG" function group and its type, the ARXML model AUTOSAR\_MOD\_GeneralDefinition\_MachineFG.arxml (avail-

Additional [Machine States](#page-12-15) can be defined on a machine specific basis and are

The [Execution Manifest](#page-12-19) defines the relation between processes and [Function](#page-12-14) [Group States](#page-12-14). Therefore it is possible to determine the set of executed processes for each [Function Group State](#page-12-14). A [Function Group State](#page-12-14) is modeled by means

In the API, a [Function Group](#page-12-11) is represented by the class [ara::exec::Func](#page-102-2)[tionGroup](#page-102-2), see [\[SWS\\_EM\\_02263\]](#page-101-3) and a [Function Group State](#page-12-14) by the class [ara::exec::FunctionGroupState](#page-106-2), see [\[SWS\\_EM\\_02269\]](#page-106-3). Class [ara::exec::](#page-111-0) [StateClient](#page-111-0) performs state management during the lifetime of a [Machine](#page-12-18), see

[Machine States](#page-12-15) (as well as other [Function Group States](#page-12-14)) are requested by [State Management](#page-12-13). The set of active states is significantly influenced by vehiclewide events and modes. For details on state change management see Section [7.5.5.](#page-62-0)

d[Execution Management](#page-12-0) shall obtain the configuration of [Machine States](#page-12-15) from [Function Group](#page-12-11) "MachineFG" within the [SoftwareCluster](#page-134-0) with category

dThe function-Group that represents the Machine Function Group group (see [\[SWS\\_EM\\_CONSTR\\_02556\]](#page-49-3)) shall only be referenced in the role claimedFunction-

Please note that according to [constr\_1788] [\[2\]](#page-13-3) there must be exactly one [Soft-](#page-134-0)

The start-up sequence from initial state Startup to the point where [State Manage](#page-12-13)[ment](#page-12-13), SM, requests the initial running machine state StateXYZ is illustrated in Figure

51 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-50-1"></span>**[SWS\_EM\_CONSTR\_02557] Scope of machine Function Group**

Group by a [SoftwareCluster](#page-134-0) of category [PLATFORM\\_CORE](#page-12-26).c

[wareCluster](#page-134-0) with category [PLATFORM\\_CORE](#page-12-26) on each machine.

of [ModeDeclaration](#page-130-0), see [TPS\_MANI\_03145] and [TPS\_MANI\_03194] [\[2\]](#page-13-3).

able in MOD\_GeneralDefinitions) provides a definition.

<span id="page-50-0"></span>**[SWS\_EM\_01032] Machine States configuration**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

therefore not standardized.

[\[SWS\\_EM\\_02275\]](#page-111-2).

[PLATFORM\\_CORE](#page-12-26).c

[7.7.](#page-51-0)

<span id="page-51-0"></span>**Figure 7.7: Start-up Sequence – from Startup to initial running state StateXYZ**

A successful Function Group state change sequence is illustrated in Figure [7.8.](#page-52-0) Here, on receipt of the state change request, [Execution Management](#page-12-0) terminates running [Processes](#page-12-16) and then starts [Processes](#page-12-16) active in the new state before confirming the

52 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

state change to [State Management](#page-12-13).

<span id="page-52-0"></span>**Figure 7.8: State Change Sequence - Success**

Figure [7.9](#page-53-0) shows a Function Group state change which is continued even if a termination timeout happens. Figure [7.10](#page-54-2) shows a Function Group state change which is

53 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

aborted because of a start-up timeout.

<span id="page-53-0"></span>**Figure 7.9: State Change Sequence - Termination Timeout**

54 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-54-2"></span>**Figure 7.10: State Change Sequence - Start-up Timeout**

There are more cases which lead to failure during Function Group state change, which are not illustrated here. For details see Section [7.5.5](#page-62-0) "State Transition" and Section

d[Execution Management](#page-12-0) shall enter [Unrecoverable State](#page-12-27) if [Execution](#page-12-0) [Management](#page-12-0) is not able to parse the [Startup](#page-49-4) state information of [Function Group](#page-12-11)

[Execution Management](#page-12-0) depends on the existence of a [Startup](#page-49-4) state [\[SWS\\_EM\\_CONSTR\\_02556\]](#page-49-3). However, at run time the state may not be available to [Execution Management](#page-12-0) for a number of reasons (e.g. misconfigured development system, corrupted file system, memory errors etc.). While these situations may not be common, to avoid implementation specific behavior, [Execution Management](#page-12-0)

55 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[8.2.4.8](#page-115-1) "StateClient::SetState".

<span id="page-54-1"></span>**[SWS\_EM\_02250] Machine State Startup**

should have standardized reaction to them.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

<span id="page-54-0"></span>**7.5.2.1 Startup**

"MachineFG".c

<span id="page-55-0"></span>**[SWS\_EM\_01023] Self initiation of Machine State Startup transition**

<span id="page-55-2"></span>**[SWS\_EM\_02555] Failure in Machine State Startup transition**

d[Execution Management](#page-12-0) shall self initiate the state transition to the Startup [Ma-](#page-12-15)

Please note that for [Machine State](#page-12-15) transitions, the requirements of section Section

d[Execution Management](#page-12-0) shall enter [Unrecoverable State](#page-12-27) in the event of failed

A failure in transition to Startup [Machine State](#page-12-15) is considered as a serious problem. In that event [Execution Management](#page-12-0) can't be sure what level of functionality is available and if a failed state transition can be handled by [State Management](#page-12-13). It is worth to note that the [State Management](#page-12-13) itself can be unavailable or its functionality

dUpon completion of initial (self initiated) [Machine State](#page-12-15) transition to the Startup state, [Execution Management](#page-12-0) shall make the result of that transition available to [State Management](#page-12-13) through [ara::exec::StateClient::GetInitialMa-](#page-117-2)

d[ara::exec::StateClient::GetInitialMachineStateTransitionResult](#page-117-2) shall return [kInvalidMetaModelIdentifier](#page-121-5) if the calling [Process](#page-12-16) has no

Please note that the notification in [\[SWS\\_EM\\_02241\]](#page-55-1) is not done via broadcast message but has to be requested by [State Management](#page-12-13) via the [ara::exec::State-](#page-117-2)

The function [ara::exec::StateClient::GetInitialMachineStateTransi](#page-117-2)[tionResult](#page-117-2) retrieves the result of the Machine State's initial transition to the Startup state. After the Startup state is reached (as described by [\[SWS\\_EM\\_02241\]](#page-55-1)) [Execu](#page-12-0)[tion Management](#page-12-0) does not initiate any further [Function Group State](#page-12-14) changes (this includes [Machine State](#page-12-15)). Instead such changes are requested by [State](#page-12-13)

56 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

can be very limited at that point in time.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[chineStateTransitionResult](#page-117-2) API.c

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

<span id="page-55-1"></span>**[SWS\_EM\_02241] Machine State Startup Completion**

<span id="page-55-3"></span>**[SWS\_EM\_02583] Machine State Startup transition result access**

[FunctionGroupPortMapping](#page-129-3) to [Function Group](#page-12-11) "MachineFG".c

[Client::GetInitialMachineStateTransitionResult](#page-117-2) API.

[Management](#page-12-13) and then performed by [Execution Management](#page-12-0).

transition to the Startup [Machine State](#page-12-15).c

[chine State](#page-12-15).c

[7.5.5](#page-62-0) apply.

[Execution Management](#page-12-0) will be controlled by other software entities and should not execute any [Function Group State](#page-12-14) changes on its own (with one exception: [\[SWS\\_EM\\_01023\]](#page-55-0)). This creates some expectations towards system configuration. The specification expects that [State Management](#page-12-13) will be configured to run in every [Machine State](#page-12-15) (this includes Startup, Shutdown and Restart) [SWS\_SM\_- CONSTR\_00001] [\[11\]](#page-13-12). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Ma](#page-12-18)[chine](#page-12-18). If (for example) system integrator doesn't configure [State Management](#page-12-13) to be started in Startup [Machine State](#page-12-15), then [Machine](#page-12-18) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine](#page-12-15)

The possibility that the [Machine State](#page-12-15) transition to the Startup state is never reached shall be taken into account. In this case the [State Management](#page-12-13) can interrupt the Startup state transition and request e.g. a recovery state using the [ara::](#page-115-4) [exec::StateClient::SetState](#page-115-4) interface. The [ara::exec::StateClient::](#page-117-2) [GetInitialMachineStateTransitionResult](#page-117-2) would return the value [kOpera-](#page-121-6)

[Execution Management](#page-12-0) does not perform shutdown/restart of the [Machine](#page-12-18) to avoid embedding project-specific behavior within [Execution Management](#page-12-0). Instead a project-specific actor is expected to provide a mechanism to shutdown/restart the [Machine](#page-12-18), such as, a standalone process that is configured to be started by [Execu](#page-12-0)[tion Management](#page-12-0) during transition to the Shutdown / Restart [Machine State](#page-12-15) or a process started in Startup [Machine State](#page-12-15) that waits for a signal before shutting down the [Machine](#page-12-18). This approach enables the control of both WHEN and HOW shutdown/restart occurs to be managed in a project-specific manner. See [constr\_-

Requirements [\[SWS\\_EM\\_02241\]](#page-55-1) and [\[SWS\\_EM\\_01023\]](#page-55-0) dictate a dependency by [Execution Management](#page-12-0) on the presence of the Startup [Machine State](#page-12-15) and [\[SWS\\_EM\\_CONSTR\\_02556\]](#page-49-3) mandates configuration of Startup and Shutdown / Restart [Machine States](#page-12-15). However there is no equivalent requirement on Shutdown or Restart [Machine States](#page-12-15) as their omission does not prevent [Execution](#page-12-0) [Management](#page-12-0) from starting. Therefore, the response by [Execution Management](#page-12-0) to

A request to [Execution Management](#page-12-0) to change the current [Machine State](#page-12-15) to either Shutdown or Restart is handled the same as any other [Function Group](#page-12-11) state change request. From the point of view of [Execution Management](#page-12-0) all [Function](#page-12-11) [Group](#page-12-11)s are independent and therefore changes to them, can be applied without any

However, from the point of view of [State Management](#page-12-13), where knowledge of the dependencies between different Function Groups exist this may not be true. AUTOSAR

57 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[State](#page-12-15) that doesn't have [State Management](#page-12-13) configured.

[tionCanceled](#page-121-6).

<span id="page-56-0"></span>**7.5.2.2 Shutdown/Restart**

1618] and [constr\_1619] [\[2\]](#page-13-3).

side effects.

this misconfiguration is implementation-specific.

assumes that [State Management](#page-12-13) will requests "MachineFG" Shutdown or Restart when it's valid to do so; see [\[11\]](#page-13-12) for advice on how to orchestrate shutdown of the

Please note it is system integrator's responsibility to carefully consider when system shutdown / restart should be requested because all [Processes](#page-12-16) which are still running will not be terminated by [Execution Management](#page-12-0), which means that they will not be

As mentioned in Section [7.5.2.1,](#page-54-0) AUTOSAR assumes that [State Management](#page-12-13) will be configured to run in Shutdown and Restart. State transition is not a trivial system change and it can fail for a number of reasons - in which case [State Management](#page-12-13) should remain alive to report errors and wait for further instructions. Please note that the purpose of entering the Shutdown or Restart state is to shutdown or restart the

dIn the context of one [Machine](#page-129-2), at least one [Process](#page-131-2) shall have a [stateDe](#page-132-0)[pendentStartupConfig](#page-132-0).[functionGroupState](#page-136-5) that has the [shortName](#page-133-1) Shut-

dIn the context of one [Machine](#page-129-2), at least one [Process](#page-131-2) shall have a [stateDepen](#page-132-0)[dentStartupConfig](#page-132-0).[functionGroupState](#page-136-5) that has the [shortName](#page-133-1) Restart.c

d[Execution Management](#page-12-0) shall refuse a request to change "MachineFG" [Func-](#page-12-14)

If there is a group of applications installed on the machine, it will be useful to have ability of controlling them coherently. For that very reason the concept of [Function](#page-12-11)

Each [Function Group](#page-12-11) has its own set of [Processes](#page-12-16) and set of states called [Func](#page-12-14)[tion Group States](#page-12-14). Each [Function Group State](#page-12-14) defines which [Processes](#page-12-16) shall be started when [State Management](#page-12-13) requests [Function Group State](#page-12-14) acti-

58 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[Machine](#page-12-18) (this includes [State Management](#page-12-13)) in a clean manner.

[tion Group State](#page-12-14) to Off with error [kInvalidTransition](#page-121-4).c

[Groups](#page-12-11) was introduced to [AUTOSAR Adaptive Platform](#page-12-3).

<span id="page-57-2"></span>**[SWS\_EM\_CONSTR\_02558] Ability to shut down**

<span id="page-57-3"></span>**[SWS\_EM\_CONSTR\_02559] Ability to restart**

<span id="page-57-1"></span>**[SWS\_EM\_02549] MachineFG.Off handling**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

vation from [Execution Management](#page-12-0).

<span id="page-57-0"></span>**7.5.3 Function Group State**

[Machine](#page-12-18).

down.c

able to persist their data.

The [Function Groups](#page-12-11) mechanism is very flexible and is intended as a tool used to start and stop [Processes](#page-12-16) of applications. System integrator can assign [Processes](#page-12-16) to a [Function Group State](#page-12-14) and then request it by [State Management](#page-12-13). For de-

A [Modelled Process](#page-12-4) may not be assigned to more than one [Function Group](#page-12-11) [constr\_1688] [\[2\]](#page-13-3). To see why this constraint is required consider the contrary a [Mod](#page-12-4)[elled Process](#page-12-4) mapped to two states in two [Function Groups](#page-12-11). The [Modelled](#page-12-4) [Process](#page-12-4) is now running in the two states and a [Function Group State](#page-12-14) transition in either state would require the [Process](#page-12-16) to be terminated. This termination would violate the integrity of the second [Function Group State](#page-12-14) and hence the constraint

In general, [Machine States](#page-12-15) (see Section [7.5.2\)](#page-49-2) are used to control machine lifecycle (startup/shutdown/restart) and [Processes](#page-12-16) of platform level applications, while other [Function Group States](#page-12-14) individually control [Processes](#page-12-16) which belong to groups of user-level applications. Please note that this doesn't mean that all [Processes](#page-12-16) of

Figure [7.11](#page-59-0) shows an example of state change sequence where several [Pro](#page-12-16)[cesses](#page-12-16) reference [Machine States](#page-12-15) and [Function Group States](#page-12-14) of two additional [Function Groups](#page-12-11) **FG1** and **FG2**. For simplicity, only the three static [Process](#page-12-23)

59 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

platform level applications have to be controlled by [Machine States](#page-12-15).

[States](#page-12-23) Idle, Running, and Terminated are shown for each process.

tails on state change management see Section [7.5.5.](#page-62-0)

exists to prevent this situation.

<span id="page-59-0"></span>**Figure 7.11: State dependent process control**

[nating Process](#page-11-6), i.e. it terminates after executing once.

[7.4.4.1](#page-37-1)

parallel if possible).

• [Process](#page-12-16) **A** references the [Machine State](#page-12-15) Startup. It is a [Self-termi-](#page-11-6)

• [Process](#page-12-16) **B** references [Machine States](#page-12-15) Startup and Running from different [StateDependentStartupConfigs](#page-136-1) [constr\_10411]. Multiple startup configurations are required as the process depends on the termination of [Process](#page-12-16) **A**, i.e. an [Execution Dependency](#page-12-10) has been configured, as described in Section

• [Process](#page-12-16) **C** references [Machine State](#page-12-15) Running only. It terminates when [Machine State](#page-12-15) Diagnostics is requested by [State Management](#page-12-13).

• [Processes](#page-12-16) **D** and **E** references [Function Group State](#page-12-14) FG1:Running only and there is no [Execution Dependency](#page-12-10) configured between them. [Execu](#page-12-0)[tion Management](#page-12-0) will start and terminate them in an arbitrary order (e.g. in

60 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

• [Process](#page-12-16) **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

• [Process](#page-12-16) **G** references FG2:Running and FG2:Fallback similarly to [Pro](#page-12-16)[cess](#page-12-16) **F** however the states are referenced from the same [StateDepen](#page-136-1)[dentStartupConfig](#page-136-1) therefore it is not restarted at the state transition and con-

System design and integration should ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all [Processes](#page-12-16) which

A proper system configuration requires that each [Process](#page-12-16) references in its [Ex](#page-12-19)[ecution Manifest](#page-12-19) one or more [Function Group States](#page-12-14) (which can be [Ma](#page-12-15)[chine States](#page-12-15)) of the same [Function Group](#page-12-11). If a [Process](#page-12-16) doesn't reference any [Function Group States](#page-12-14) it will never be started, for more details please refer to

Each [Modelled Process](#page-12-4) is assigned to one or several startup configurations ([Star](#page-135-2)[tupConfig](#page-135-2)), which each can define the startup behavior in one or several [Function](#page-12-14) [Group States](#page-12-14) (including [Machine States](#page-12-15)). For details see [\[2\]](#page-13-3). By parsing this information from the [Execution Manifests](#page-12-19), [Execution Management](#page-12-0) can determine which [Modelled Processes](#page-12-4) need to be launched if a specific [Function](#page-12-14)

dTo enable a [Modelled Process](#page-12-4) to be launched in multiple [Function Group](#page-12-14) [States](#page-12-14), [Execution Management](#page-12-0) shall be able to configure the [Process](#page-12-16) started on every [Function Group State](#page-12-14) change based on information provided in the [Ex-](#page-12-19)

Please note AUTOSAR doesn't support the possibility of assigning a single [Process](#page-12-16)

dEach [Function Group](#page-12-11) (including the [Function Group](#page-12-11) "MachineFG") has an Off State which shall be used by [Execution Management](#page-12-0) as initial [Function](#page-12-14)

Within any FunctionGroup, including "MachineFG", the "Off" state is mandatory as the initial state [TPS\_MANI\_03195] [\[2\]](#page-13-3) and cannot have [Modelled Processes](#page-12-4)

61 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

reference simultaneously active states should be considered.

[Group State](#page-12-14) is entered, and which startup parameters are valid.

[\[SWS\\_EM\\_01066\]](#page-68-0) and Section [7.5.5](#page-62-0) State Transition.

<span id="page-60-0"></span>**[SWS\_EM\_01033] process start-up configuration** *Upstream requirements:* [RS\\_EM\\_00009,](#page-20-0) [RS\\_EM\\_00101](#page-21-2)

to more than one [Function Group](#page-12-11), see [constr\_1688] [\[2\]](#page-13-3).

state transition and starts again, using a different startup configuration.

tinues execution.

[ecution Manifest](#page-12-19).c

[Group State](#page-12-14).c

<span id="page-60-1"></span>**[SWS\_EM\_01110] Off States**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

mapped according to [constr\_3424] [\[2\]](#page-13-3). [\[SWS\\_EM\\_01110\]](#page-60-1) and [\[SWS\\_EM\\_01023\]](#page-55-0) to-

[Processes](#page-12-16) reference in their [Execution Manifest](#page-12-19) the states in which they want to be executed. A state can be any [Function Group State](#page-12-14), including a [Machine](#page-12-15) [State](#page-12-15). For details see [\[2\]](#page-13-3), especially "State-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.8](#page-52-0) applies to state changes of any [Function Group](#page-12-11) - just replace "MachineFG" by the name of the [Function](#page-12-11) [Group](#page-12-11). On receipt of the state change request, [Execution Management](#page-12-0) terminates no longer needed [Processes](#page-12-16) and then starts [Processes](#page-12-16) active in the new [Func](#page-12-14)[tion Group State](#page-12-14) before confirming the state change to [State Management](#page-12-13). For

Figure [7.12](#page-62-1) shows a simplified example for the interaction between different types of states, after [State Management](#page-12-13) functional cluster has requested different [Func](#page-12-14)[tion Group States](#page-12-14) . One can see the state transitions of the [Function Group](#page-12-11) and the process and Execution States of one [Process](#page-12-16) which references one state of this [Function Group](#page-12-11), ignoring possible delays and dependencies if several [Pro-](#page-12-16)

62 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

gether define the very first [Function Group](#page-12-11) state transition after the power up.

and "Function Groups" chapter.

details see Section [7.5.5.](#page-62-0)

<span id="page-61-0"></span>**7.5.4 State Interaction**

[cesses](#page-12-16) were involved.

<span id="page-62-1"></span>**Figure 7.12: Interaction between states**

[State Management](#page-12-13) can request to change one or several [Function Group](#page-12-14) [States](#page-12-14) (including the [Machine State](#page-12-15)), using API described in Section [8.2.4.](#page-111-1) [ara::](#page-115-4) [exec::StateClient::SetState](#page-115-4) allows [State Management](#page-12-13) to request several [Function Group State](#page-12-14) changes in parallel. If [Machine State](#page-12-15) change is required, [ara::exec::FunctionGroup](#page-102-2) has to be created using an ara::core:: InstanceSpecifier which is mapped to the [ModeDeclarationGroupProto-](#page-131-0)

63 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-62-0"></span>**7.5.5 State Transition**

[type](#page-131-0) representing MachineFG.

<span id="page-63-1"></span>**[SWS\_EM\_02298] Request of a state transition different to the state that the**

dAfter successful validation of a [ara::exec::StateClient::SetState](#page-115-4) call for a [Function Group](#page-12-11) that is already under state transition, [Execution Management](#page-12-0) shall cancel the ongoing [Function Group State](#page-12-14) transition (and set that request's ara::core::Future to [kOperationCanceled](#page-121-6)) before starting the new [Function](#page-12-14) [Group State](#page-12-14) transition (and returning a new ara::core::Future for the new re-

<span id="page-63-0"></span>**[SWS\_EM\_02296] Request of a state transition to a state that the Function Group**

dAfter successful validation of a [ara::exec::StateClient::SetState](#page-115-4) call for a [Function Group](#page-12-11) that is already under state transition, [Execution Management](#page-12-0)

• set the ara::core::Future of the previous request to [kOpera-](#page-121-6)

There is only one situation where a transition to a state could be performed without a previous request. When [Execution Management](#page-12-0) is performing the initial transition to "MachineFG" startup [\[SWS\\_EM\\_01023\]](#page-55-0), State Management can decide to request a different state of "MachineFG". In this situation there is no previous request, so

Before [Execution Management](#page-12-0) cancels an ongoing request according to [\[SWS\\_EM\\_02298\]](#page-63-1) or [\[SWS\\_EM\\_02296\]](#page-63-0) the new request should be assessed as valid,

Please note that [\[SWS\\_EM\\_02298\]](#page-63-1) merely ensures that [Execution Management](#page-12-0) first informs the requester of the ongoing transition (instance of [ara::exec::State-](#page-111-0)[Client](#page-111-0)) about the cancellation, before informing the new requester that the new request has been accepted. Both requesters could be the same instance of [ara::](#page-111-0)

64 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

there is no ara::core::Future, that can be set to [kOperationCanceled](#page-121-6).

**Function Group is already in transition to**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[tionCanceled](#page-121-6) if there is one

• return a new ara::core::Future for the new request

• continue the ongoing [Function Group](#page-12-11) state transition

this includes, but is not limited to, [\[SWS\\_EM\\_02549\]](#page-57-1).

**is already in transition to**

[exec::StateClient](#page-111-0).

quest).c

shall:

c

<span id="page-64-0"></span>**[SWS\_EM\_02295] Request of a state transition to a state that the Function Group**

d[ara::exec::StateClient::SetState](#page-115-4) shall ignore the request and return imme-

Note that an error domain value is not used for [\[SWS\\_EM\\_02295\]](#page-64-0) as this would be interpreted as an error by State Management and thus trigger the associated error

There are no other requirements or assumtions on order in which requests from [ara::](#page-115-4)

Requesting the same [Function Group State](#page-12-14) like before (independently if the previous state request is already finished or still ongoing) shall be prevented, because it might lead to unwanted execution dependencies. When the same [Function Group](#page-12-14) [State](#page-12-14) is to be requested again another state has to be requested before. Please note that [State Management](#page-12-13) can repeat state transition request (to the same state) if previous transition ended with error. This is allowed because a failed state transition

Since [Execution Management](#page-12-0) allows a new [ara::exec::StateClient::Set-](#page-115-4)[State](#page-115-4) call to interrupt an ongoing transition and thus change the destination [Func](#page-12-14)[tion Group State](#page-12-14) of the transition, it may happen (especially in misconfigured system, or during the development phase) that some of [ara::exec::StateClient::](#page-115-4) [SetState](#page-115-4) requests will be issued by mistake. It is in the best interest of [Execution](#page-12-0) [Management](#page-12-0) to inform requester (instance of [ara::exec::StateClient](#page-111-0)) of the ongoing transition, that it had been canceled by a newer request as soon as possible.

65 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**is already in**

handling.

diately with success.c

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[exec::StateClient::SetState](#page-115-4) are processed.

is considered as invalid [Function Group State](#page-12-14).

<span id="page-65-0"></span>**Figure 7.13: Example configuration for state transition**

Before we specify how internals of a state transition works, let's consider an example configuration illustrated in figure Figure [7.13.](#page-65-0) As we can see [Execution De](#page-12-10)[pendencies](#page-12-10) that spans outside of a [Function Group](#page-12-11) and moreover of a single [Function Group State](#page-12-14) are forbidden. The dependency from [Process](#page-12-16) **B** (inside [Function Group](#page-12-11) *FG\_B*) to [Process](#page-12-16) **A** (inside [Function Group](#page-12-11) *FG\_A*) is forbidden, as it would introduce hidden dependencies between [Function Groups](#page-12-11) that are not visible to [State Management](#page-12-13). If system configuration requires this kind of dependencies, please see [\[11\]](#page-13-12) for advice on how to configure them. Dependencies outside of a single [Function Group State](#page-12-14) definition are forbidden, as they would result in starting a [Process](#page-12-16) that is not configured to run in the given State. For more information on [Execution Dependencies](#page-12-10) see Section [7.4.4.1](#page-37-1) ([\[SWS\\_EM\\_01001\]](#page-40-0) and

Please note that [Process](#page-12-16) **B** has different [Execution Dependencies](#page-12-10) in [Func](#page-12-14)[tion Group State](#page-12-14) ABC and [Function Group State](#page-12-14) XYZ. This configuration requires existence of two different startup configurations ([StateDependentStar](#page-136-1)[tupConfig](#page-136-1)), which in turns will mandate [Process](#page-12-16) **B** restart if [State Management](#page-12-13) request [Function Group State](#page-12-14) change from ABC to XYZ. This is enforced by

66 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[constr\_1689] [\[2\]](#page-13-3)).

[\[SWS\\_EM\\_02251\]](#page-67-2).

From the above we can conclude that each [Function Group](#page-12-11) is a separate entity and state transition of one [Function Group](#page-12-11) doesn't have side effects on another [Function Group](#page-12-11). Please note that this is true from the point of view of [Execution](#page-12-0) [Management](#page-12-0) and may differ from the point of view of [State Management](#page-12-13) (see [\[11\]](#page-13-12)

In the following requirements the [Execution Manifest](#page-12-19) of a [Modelled Process](#page-12-4) is the formal modelling of [Process](#page-12-16) startup behaviour and is implemented by means of the aggregation of meta-class [StateDependentStartupConfig](#page-136-1) in the role [Pro-](#page-131-2)

The term "the [Process](#page-12-16) references a State" indicates a [functionGroupState](#page-136-5) that references an instance of [StateDependentStartupConfig](#page-136-1) within the Startup-Config that is applicable for the [Process](#page-12-16) associated with the specific [Function](#page-12-14)

CurrentState is the current (currently active) State of a [Function Group](#page-12-11) for which the state transition was requested; or the current [Machine State](#page-12-15) if the [Func](#page-12-11)[tion Group](#page-12-11) has "MachineFg" name. In short this is a [Function Group State](#page-12-14)

RequestedState is the state that will become the CurrentState, once the state

In other words CurrentState is the starting point of the transition, the list of the [Pro](#page-12-16)[cesses](#page-12-16) that should be currently running inside the [Function Group](#page-12-11) (please note the existence of [Self-terminating Processes](#page-11-6)). RequestedState is a destination point of the state transition, the list of the [Processes](#page-12-16) that will be running inside of the [Function Group](#page-12-11) once the state transition finishes successfully (please note the

StartupConfig is a [StateDependentStartupConfig](#page-136-1) that is aggregated in the

State transition is a complicated process, however it is composed out of three simple

• Terminate all [Processes](#page-12-16) that are currently running and are not needed in the

• Restart all [Processes](#page-12-16) that are currently running and have StartupConfig that

• Start all [Processes](#page-12-16) that are not running currently and are needed in the Re-

Please see Section [7.4.1](#page-30-1) and Section [7.4.2](#page-34-0) for more detail information on how [Exe](#page-12-0)[cution Management](#page-12-0) handles termination and start of [Processes](#page-12-16) (restart is a se-

67 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

role [Process](#page-131-2).[stateDependentStartupConfig](#page-132-0) for a given [Process](#page-12-16).

differs between the CurrentState and the RequestedState

if you need more information on this).

[cess](#page-131-2) ([TPS\_MANI\_01012] [\[2\]](#page-13-3)).

[Group State](#page-12-14).

logical steps:

or [Machine State](#page-12-15).

transition finishes successfully.

RequestedState

questedState

quence of termination and start).

existence of [Self-terminating Processes](#page-11-6)).

<span id="page-67-0"></span>**[SWS\_EM\_01060] State transition - termination behavior**

[Process State](#page-12-23) different than [Idle or Terminated].c

<span id="page-67-2"></span>**[SWS\_EM\_02251] State transition - restart behavior**

dOn state transition [Execution Management](#page-12-0) shall request termination ([\[SWS\\_EM\\_01055\]](#page-31-1)) of each [Process](#page-12-16) that references the CurrentState in its [Execution Manifest](#page-12-19), but does not reference the RequestedState and has a

dOn state transition [Execution Management](#page-12-0) shall terminate all [Processes](#page-12-16) that reference the CurrentState in its [Execution Manifest](#page-12-19), but references the RequestedState with different StartupConfig and have [Process State](#page-12-23) different

Please note that [\[SWS\\_EM\\_02251\]](#page-67-2) only request a termination of [Processes](#page-12-16), the start part will fall under [\[SWS\\_EM\\_01066\]](#page-68-0) requirement thus making the restart complete.

[Execution Management](#page-12-0) monitors the time required by each [Process](#page-12-16) to terminate. The default value of the [Process](#page-12-16) termination timeout is defined by the system integrator in the [Machine Manifest](#page-12-21), see [TPS\_MANI\_03151] [\[2\]](#page-13-3). This value may be overwritten in the startup configuration of individual [Processes](#page-12-16) by defining the termination timeout parameter in the [Execution Manifest](#page-12-19), see [TPS\_MANI\_01278]

<span id="page-67-1"></span>**[SWS\_EM\_01065] State transition - process termination timeout monitoring**

<span id="page-67-3"></span>**[SWS\_EM\_02255] State transition - process termination timeout reaction**

d[Execution Management](#page-12-0) shall monitor the time required by the [Process](#page-12-16) to terminate (the time needed by the [Process](#page-12-16) to reach the Terminated [Process State](#page-12-23)).c

dIn the event of a [Process](#page-12-16) termination timeout (defined by configuration [Startup-](#page-135-2)[Config](#page-135-2).[timeout](#page-136-6)), [Execution Management](#page-12-0) shall request the [Operating Sys-](#page-12-2)

On multi-process POSIX platforms, this could be achieved using a SIGKILL signal.

dWhen the termination of a [Process](#page-12-16) resulted in the timeout, [Execution Manage-](#page-12-0)

68 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-67-4"></span>**[SWS\_EM\_02258] State transition - process termination timeout reporting**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[tem](#page-12-2) to forcibly terminate the underlying process.c

[ment](#page-12-0) shall log the event, if logging is activated.c

than [Idle or Terminated].c

[\[2\]](#page-13-3).

[Execution Management](#page-12-0) continues a state-transition even in the presence of nonterminating processes, since the target [Function Group State](#page-12-14) will be reached as these processes will be killed (see [\[SWS\\_EM\\_02255\]](#page-67-3) and [\[SWS\\_EM\\_01060\]](#page-67-0)). Continuing in case of a timeout on termination assures in particular, that the [Function](#page-12-14) [Group State](#page-12-14) "Off" can always be reached (provided that a process termination on

This is different in case of processes that timeout during start-up (see [\[SWS\\_EM\\_02259\]](#page-69-0)): these processes cannot be forced to start and the [Function](#page-12-14)

dOn state transition [Execution Management](#page-12-0) shall start all [Processes](#page-12-16) that references the RequestedState in its [Execution Manifest](#page-12-19) and have [Process](#page-12-23)

[Execution Management](#page-12-0) monitors the time required by each [Process](#page-12-16) to start. The start-up timeout is defined per [Process](#page-12-16) startup configuration by the system integrator

d[Execution Management](#page-12-0) shall monitor the time required by the [Process](#page-12-16) to startup (the time between [Execution Management](#page-12-0) requesting process creation from the operating system and the [Process](#page-12-16) successfully reporting the Running [Process](#page-12-23)

[Execution Management](#page-12-0) monitors the time required by each [Process](#page-12-16) to start. The value of the [Process](#page-12-16) start-up timeout is defined by the system integrator in the [Ex](#page-12-19)[ecution Manifest](#page-12-19), see [TPS\_MANI\_01277] [\[2\]](#page-13-3). Please note that startup time for [Non-reporting Processes](#page-11-2) is zero because [Non-reporting Processes](#page-11-2) immediately switch from [Process State](#page-12-23) Idle to Running skipping the Starting state.

dIn the event of a [Process](#page-12-16) start-up timeout (defined by configuration [StartupCon](#page-135-2)[fig](#page-135-2).[timeout](#page-136-6)), [Execution Management](#page-12-0) shall attempt to restart the [Process](#page-12-16) up to

[Process](#page-12-16) start-up timeout is caused by a malfunction and therefore Execution Management requests termination of the [Process](#page-12-16) by the operating system (e.g. using

69 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-68-1"></span>**[SWS\_EM\_02253] State transition - process start-up timeout monitoring**

<span id="page-68-2"></span>**[SWS\_EM\_02260] State transition - process start-up timeout reaction**

OS level is always successful).

[Group State](#page-12-14) will not be reached.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[State](#page-12-23) that is [Idle or Terminated].c

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[numberOfRestartAttempts](#page-131-3) times.c

[State](#page-12-23)).c

<span id="page-68-0"></span>**[SWS\_EM\_01066] State transition - start behavior**

in the [Execution Manifest](#page-12-19), see [TPS\_MANI\_01277] [\[2\]](#page-13-3).

SIGKILL) rather than requesting termination through SIGTERM as the [Process](#page-12-16) is

dA restart attempt according to [\[SWS\\_EM\\_02260\]](#page-68-2) shall not fulfill any terminated de-

<span id="page-69-2"></span>**[SWS\_EM\_02310] State transition - process termination after start-up timeout**

dIn case a [Process](#page-12-16) start-up timeout occurred after [Execution Management](#page-12-0) attemted to restart the [Process](#page-12-16) [numberOfRestartAttempts](#page-131-3) times, [Execution](#page-12-0) [Management](#page-12-0) shall request the [Operating System](#page-12-2) to terminate the underlying [Pro-](#page-12-16)

dWhen the start-up of a [Process](#page-12-16) resulted in the timeout, [Execution Management](#page-12-0)

1. Stop the [Function Group State](#page-12-14) transition, so [State Management](#page-12-13) can de-

4. Report [kOperationFailed](#page-121-7) in the [ara::exec::StateClient::SetState](#page-115-4)

5. Report the configured [executionError](#page-135-5) via the [ara::exec::State-](#page-118-3)

dWhen the start-up of a [Process](#page-12-16) results in the failure of an integrity or authenticity check and [strictMode](#page-137-2) is active ([\[SWS\\_EM\\_02305\]](#page-89-1)), [Execution Management](#page-12-0)

1. Stop the [Function Group State](#page-12-14) transition, so [State Management](#page-12-13) can de-

70 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-69-0"></span>**[SWS\_EM\_02259] State transition - process start-up timeout reporting**

3. Set the CurrentState to [Undefined Function Group State](#page-12-12).

<span id="page-69-3"></span>**[SWS\_EM\_02552] State transition - integrity or authenticity check failed**

interface to indicate that the State change request cannot be fulfilled.

assumed to be in an erroneous state.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

2. log event, if logging is activated

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

shall perform following actions:

cide how to proceed.

2. log event, if logging is activated

[Client::GetExecutionError](#page-118-3) interface.

shall perform following actions:

cide how to proceed.

pendencies.c

**reaction**

[cess](#page-12-16).c

c

<span id="page-69-1"></span>**[SWS\_EM\_02280] Effect on Execution Dependency**

3. Set the CurrentState to [Undefined Function Group State](#page-12-12).

cannot be fulfilled.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

c

[Client::GetExecutionError](#page-118-3) interface.

<span id="page-70-0"></span>**[SWS\_EM\_02312] Order of process start-up timeout reaction**

before reporting to [State Management](#page-12-13) [\[SWS\\_EM\\_02259\]](#page-69-0).c

D's [Execution Dependency](#page-12-10). Please see Figure [7.14](#page-71-1) for more details.

4. Report [kIntegrityOrAuthenticityCheckFailed](#page-121-8) in the [ara::exec::](#page-115-4) [StateClient::SetState](#page-115-4) interface to indicate that the State change request

5. Report the configured [executionError](#page-135-5) via the [ara::exec::State-](#page-118-3)

d[Execution Management](#page-12-0) shall perform the terminate reaction [\[SWS\\_EM\\_02310\]](#page-69-2)

When starting new [Processes](#page-12-16), [Execution Management](#page-12-0) is obligated to perform dependency resolution. When doing so it may came across a configuration where [Process](#page-12-16) B depends on [Process](#page-12-16) A, but [Process](#page-12-16) A needs to be restarted during state change. Another example is a configuration where [Process](#page-12-16) D depends on a [Self-terminating Process](#page-11-6) C to be in [Process State](#page-12-23) Terminated. [Process](#page-12-16) C has to be started and terminated in the requested [Function Group State](#page-12-14) to fulfill

71 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Function Group 2

Idle Running Terminated

Idle Running Terminated

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

Idle Running Terminated

Idle Running Terminated

Process State

FG2:Off FG2:Running FG2:Fallback

Self Termination

<span id="page-71-1"></span>**Figure 7.14: Dependency resolution during state change**

d[Execution Management](#page-12-0) shall perform [Execution Dependency](#page-12-10) resolution

Please note that [\[SWS\\_EM\\_02245\]](#page-71-0) doesn't bring new functionality to state transition. It merely ensures that [\[SWS\\_EM\\_02251\]](#page-67-2) and [\[SWS\\_EM\\_01066\]](#page-68-0) are performed on [Process](#page-12-16) A, before [\[SWS\\_EM\\_01066\]](#page-68-0) is performed on [Process](#page-12-16) B. If this order is not ensured then [\[SWS\\_EM\\_02245\]](#page-71-0) could not be satisfied as [Process](#page-12-16) A will be a

72 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[Process](#page-12-16) that is configured for CurrentState and not for RequestedState.

<span id="page-71-0"></span>**[SWS\_EM\_02245] Dependency resolution during state change**

against the [Processes](#page-12-16) that are configured for RequestedState.c

State

A

B

D

C

AUTOSAR AP R24-11

t

dependency on process C "Terminated"

Information Classification: Internal

<sup>A</sup> <sup>B</sup> <sup>C</sup> <sup>D</sup>

different StartupOptions

dependency on process A "Running"

When considering Figure [7.14](#page-71-1) we can imagine a following situation. Should selfterminating [Process](#page-12-16) C indicate it is running, reported [kRunning](#page-94-3) to [Execution](#page-12-0) [Management](#page-12-0), but fails to terminate due to internal misbehaviour (for instance). [Ex](#page-12-0)[ecution Management](#page-12-0) remains unable to detect any fault in [Process](#page-12-16) C (since it previously reported [kRunning](#page-94-3)), consequently it would be unable to start [Process](#page-12-16) D resulting in a deadlock that blocks [Function Group State](#page-12-14) transition from completion. Projects that use Terminated Execution Dependency must handle this situation outside of [Execution Management](#page-12-0), for example this can be done in [State Man-](#page-12-13)

Description of [Function Group State](#page-12-14) transition in this chapter may give impression that, it is required to first stop all [Processes](#page-12-16) that are not needed in Requested-State, before you can start any of the [Processes](#page-12-16) that are needed. Please note that this is not the case. Step by step approach of this chapter was chosen to introduce as much clarity as possible, when describing [Function Group State](#page-12-14) transition. Implementers are free to parallelize as much steps (needed for state transition) as possible

[Execution Management](#page-12-0) considers a state transition has been performed success-

• All [Processes](#page-12-16) expected to terminate have terminated ([\[SWS\\_EM\\_01060\]](#page-67-0))

• All started ([\[SWS\\_EM\\_01066\]](#page-68-0)) or restarted [\[SWS\\_EM\\_02251\]](#page-67-2)) [Reporting](#page-11-1)

Please be aware that [\[SWS\\_EM\\_02315\]](#page-72-1) can also negatively impact the [Function](#page-12-14)

dOn successful completion of a state transition, [Execution Management](#page-12-0) shall set the CurrentState to the RequestedState and report success back to [State](#page-12-13)

<span id="page-72-1"></span>**[SWS\_EM\_02315] Unexpected Termination of processes configured for the Re-**

dIn case of Unexpected Termination of a process configured for the RequestedState,

1. Stop the [Function Group State](#page-12-14) transition, so [State Management](#page-12-13) can de-

73 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

• Dependency resolution ([\[SWS\\_EM\\_02245\]](#page-71-0)) has been performed.

[agement](#page-12-13) .

for a particular implementation.

[Group State](#page-12-14) transition result.

[Management](#page-12-13).c

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

2. log event, if logging is activated

cide how to proceed.

fully when the following have occurred:

[Processes](#page-11-1) have reported [kRunning](#page-94-3).

<span id="page-72-0"></span>**[SWS\_EM\_01067] Actions on Completion State Transition**

**quested State during a Function Group State transition**

[Execution Management](#page-12-0) shall perform the following actions:

3. Set the CurrentState to [Undefined Function Group State](#page-12-12).

[GetExecutionError](#page-118-3) interface.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

cess state ([\[SWS\\_EM\\_02315\]](#page-72-1)).

used as a reaction to an error condition.

<span id="page-73-0"></span>**[SWS\_EM\_02297] StateClient usage restriction**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

STATE\_MANAGEMENT.c

the transition is twofold:

error.

c

[tion](#page-11-4).

is activated.c

4. Report [kUnexpectedTermination](#page-121-9) in the [ara::exec::StateClient::](#page-115-4) [SetState](#page-115-4) interface to indicate that the State change request cannot be fulfilled.

5. Return the configured executionError via the [ara::exec::StateClient::](#page-118-3)

Please note that [\[SWS\\_EM\\_02315\]](#page-72-1) also applies to [Unexpected Self-termina-](#page-11-4)

<span id="page-73-1"></span>**[SWS\_EM\_02316] Unexpected Termination of a process not configured for the**

dIn case of [Unexpected Termination](#page-11-5) of a [Process](#page-12-16) not configured for the RequestedState during a [Function Group State](#page-12-14), [Execution Management](#page-12-0) shall continue the [Function Group State](#page-12-14) transition and log the event, if logging

If [Process](#page-12-16) B depends on the termination of [Process](#page-12-16) A during a [Function Group](#page-12-14) [State](#page-12-14) transition (this means that both are configured for the RequestedState), the transition fails if [Process](#page-12-16) A dies unexpectedly before reaching the Terminated pro-

However if a process is only configured for the CurrentState and it dies unexpectedly during the [Function Group State](#page-12-14) transition, then this doesn't stop the [Func](#page-12-14)[tion Group State](#page-12-14) transition. The [Unexpected Termination](#page-11-5) is logged and normal state transition activities are resumed ([\[SWS\\_EM\\_02316\]](#page-73-1)). The reason to continue

• The [Process](#page-12-16) was already marked to be terminated by [Execution Manage](#page-12-0)[ment](#page-12-0) (it was not configured for the RequestedState). It is irrelevant from the State Management point of view if it terminated as expected or due to an internal

• Transition to the Off state is always guaranteed to be successful and can be

d[StateClient](#page-12-28) API shall treat it as a Violation when invoked by a [Process](#page-12-16) with [Process](#page-131-2).[functionClusterAffiliation](#page-131-4) configured to anything else than

74 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Requested State during a Function Group State transition**

<span id="page-74-0"></span>**[SWS\_EM\_02584] SetState access control**

d[ara::exec::StateClient::SetState](#page-115-4) shall return [kInvalidMetaModelI](#page-121-5)[dentifier](#page-121-5) if the calling [Process](#page-12-16) does not have a [FunctionGroupPortMapping](#page-129-3) to the [Function Group](#page-12-11) associated with the given [Function Group State](#page-12-14).c

If not protected [StateClient](#page-12-28) can be used to destabilise [Machine](#page-12-18), see Section [8.2.4](#page-111-1)

Please note that multiple [Processes](#page-12-16) with [State Management](#page-12-13) responsibilities can be deployed on a single [Machine](#page-12-18). However, to maintain a consistent state of a [Func](#page-12-11)[tion Group](#page-12-11), it is crucial that a [Function Group](#page-12-11) is managed by a single [State](#page-12-13) [Management](#page-12-13) [Process](#page-12-16). If multiple [Processes](#page-12-16) were managing a [Function Group](#page-12-11), it would create ambiguity with regards to which [State Management](#page-12-13) [Process](#page-12-16) is finally responsible. This could potentially lead to an inconsistent state of a [Function](#page-12-11)

<span id="page-74-2"></span>**[SWS\_EM\_CONSTR\_02560] Function Group shall be controlled by a single State**

dA [Function Group](#page-12-11) shall be referenced at most by one [FunctionGroupPortMap-](#page-129-3)

Creating multiple instances of the [StateClient](#page-12-28) class inside a [Process](#page-12-16) is unnecessary and leads to ambiguity in error handling responsibilities. This duplication makes it unclear which [StateClient](#page-12-28) is responsible for the error recovery and should be notified if a [Function Group](#page-12-11) transitions to the [Undefined Function Group State](#page-12-12)

d[ara::exec::StateClient](#page-111-0) shall treat the creation of an additional instance as a

75 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

for more details.

**Management process**

(see [\[SWS\\_EM\\_01309\]](#page-32-1)).

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

<span id="page-74-1"></span>**[SWS\_EM\_02585] Single StateClient instance**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

[Group](#page-12-11).

[ping](#page-129-3).c

violation.c

Despite the correct behavior of a particular [Adaptive Application](#page-12-7) in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [RS\_SAF\_- 10008][\[12\]](#page-13-13). As [AUTOSAR Adaptive Platform](#page-12-3) also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key

However, [AUTOSAR Adaptive Platform](#page-12-3) cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly

In addition, it is important to consider that [Execution Management](#page-12-0) is only responsible for the correct configuration of the [Machine](#page-12-18). However, enforcing the associated restrictions is usually done by either the [Operating System](#page-12-2) or another application

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to [Modelled Processes](#page-12-4).

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the [Modelled Processes](#page-12-4) need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the pre-integration stage of the [Execution Manifest](#page-12-19)) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific

76 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-75-0"></span>**7.6 Resource Limitation**

depends on the used Operating System.

property to maintain.

like the Persistency service.

• CPU time

<span id="page-75-1"></span>**7.6.1 Resource Configuration**

out of scope for this specification.

• Application Developer

The resources considered in this specification are:

• RAM (e.g. for code, data, thread stacks, heap)

Running state and perform its basic functionality.

ceeded at any time, otherwise an error can be assumed.

task, e.g. cycle time, will usually also be configured here.

The following stakeholders are involved in resource management:

However, the exact requirements may depend on the specific use case, e.g.

might vary within a range.

to be considered here.

context.

• Integrator

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the [Modelled Processes](#page-12-4) to be configured. The integrator should assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-12-13) configuration, see Section [7.5.](#page-49-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running [Modelled Processes](#page-12-4), assuming they are actually used

**–** Assignment of resource criticality to [Modelled Processes](#page-12-4), depending on

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of [Processes](#page-12-16) with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical [Processes](#page-12-16) might not. For details see Section

**–** If the summarized maximum RAM needs of all [Processes](#page-12-16), which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical [Processes](#page-12-16) cannot just be removed without compromising the [Process](#page-12-16). However, it should be ensured that [Processes](#page-12-16) with high criticality have ready access to their maximum resources at any time, while lower criticality [Processes](#page-12-16) need to share the remaining resources. For details see Section

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a [ResourceGroup](#page-133-0). It may have several properties configured [t](#page-12-4)o enable restricting applications running in the group. Subsequently, each [Modelled](#page-12-4)

77 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

by the [Modelled Processes](#page-12-4), several steps have to be considered:

safety and functional requirements.

group of [Processes](#page-12-16).

[7.6.3.1.](#page-78-1)

[7.6.3.4.](#page-81-0)

[Process](#page-12-4) is required to belong to a [ResourceGroup](#page-133-0), clarifying how the [Adaptive](#page-12-7)

d[Execution Management](#page-12-0) shall use [ResourceGroup](#page-133-0).[memUsage](#page-133-2) to configure the maximum amount of RAM available for all [Processes](#page-12-16) in the [ResourceGroup](#page-133-0) before

If a [ResourceGroup](#page-133-0) does not have a configured RAM limit, then the [Processes](#page-12-16) are

d[Execution Management](#page-12-0) shall use [ResourceGroup](#page-133-0).[cpuUsage](#page-133-3) to configure the maximum amount of CPU time available for all [Processes](#page-12-16) in each [ResourceGroup](#page-133-0)

If [ResourceGroup](#page-133-0) does not have a configured CPU usage limit, then the processes

Because scheduling is done in very different ways depending on the [Operating](#page-12-2) [System](#page-12-2), the specific algorithm for scheduling as well as limiting the CPU usage is

The intention of [ResourceGroup](#page-133-0) is that limits are never reached and the [Resource-](#page-133-0)[Group](#page-133-0) limits shall be configured by the integrator, based on measurement, not worst-

As far as technically possible, the resources which are actually used by a [Process](#page-12-16) should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see Section [7.6.3.1.](#page-78-1) For RAM monitoring see Section [7.6.3.4.](#page-81-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

78 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

[Application](#page-12-7) will be constrained at the system level.

loading any [Process](#page-12-16) from the [ResourceGroup](#page-133-0).c

before loading any [Process](#page-12-16) from the [ResourceGroup](#page-133-0).c

are provided by [Platform Health Management](#page-12-25).

Resource monitoring can serve several purposes, e.g.

<span id="page-77-1"></span>**[SWS\_EM\_02102] Memory control** *Upstream requirements:* [RS\\_EM\\_00005](#page-20-2)

only bound by their implicit memory limit.

<span id="page-77-2"></span>**[SWS\_EM\_02103] CPU usage control** *Upstream requirements:* [RS\\_EM\\_00005](#page-20-2)

not described [SWS\_OSI\_02002].

<span id="page-77-0"></span>**7.6.2 Resource Monitoring**

case execution time.

• Detection of misbehavior of the monitored [Process](#page-12-16) to maintain the provided

• Protection of other parts of the system by isolating the erroneous [Processes](#page-12-16)

• The resource limit violation is considered as a failure and recovery actions may need to be initiated. Therefore the specific violation gets reported to the [State](#page-12-13)

• If the OS provides a way to limit resource consumption of a [Process](#page-12-16) or a group of [Processes](#page-12-16) by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed [Processes](#page-12-16). When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in

We need to be able to configure minimum, guaranteed resources (RAM, computing

CPU usage is represented in a process by its threads. Generally speaking, [Operat](#page-12-2)[ing System](#page-12-2)s use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

d[Execution Management](#page-12-0) shall configure the Core affinity of the [Process](#page-12-16) initial thread (restricting it to a sub-set of cores in the system) based on the configuration [ProcessToMachineMapping](#page-132-3).[shallRunOn](#page-132-4) and [ProcessToMachineMap-](#page-132-3)

79 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

For [Processes](#page-12-16) which are attempting to exceed their configured maximum resource

functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

[Management](#page-12-13), which then starts recovery actions.

[AUTOSAR Adaptive Platform](#page-12-3).

time) and maximum resources.

<span id="page-78-1"></span>**7.6.3.1 CPU Usage**

<span id="page-78-2"></span>**7.6.3.2 Core Affinity**

[ping](#page-132-3).[shallNotRunOn](#page-132-5).c

<span id="page-78-3"></span>**[SWS\_EM\_02104] Core affinity**

*Upstream requirements:* [RS\\_EM\\_00008](#page-20-3)

<span id="page-78-0"></span>**7.6.3 Application-level Resource Configuration**

can be configured by [Execution Management](#page-12-0).

needs (see Section [7.6.1\)](#page-75-1), one of the following alternatives is valid:

Requirement [\[SWS\\_EM\\_02104\]](#page-78-3) together with [constr\_1677] (which ensures mutual exclusion of [ProcessToMachineMapping](#page-132-3).[shallRunOn](#page-132-4) and [ProcessToMa](#page-132-3)[chineMapping](#page-132-3).[shallNotRunOn](#page-132-5) for a specific process), permits the initial thread (the "main" thread of the process) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the [Operating System](#page-12-2) the sub-set could be a single core. If the [Operating System](#page-12-2) does not support binding to specific cores then

Currently available POSIX compliant [Operating System](#page-12-2)s offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the [AUTOSAR](#page-12-3) [Adaptive Platform](#page-12-3) to enforce a particular scheduling strategy for an entire pro-

d[Execution Management](#page-12-0) shall configure the process scheduling policy (when launching a [Process](#page-12-16)) based on the relevant configuration [StartupConfig](#page-135-2)[.](#page-135-6)

For the detailed definitions of these policies, refer to [\[13\]](#page-13-14). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It should not be assumed that the scheduling behavior is compatible between different [AUTOSAR Adaptive Platform](#page-12-3) implementations, except that it is

d[Execution Management](#page-12-0) shall be able to configure FIFO scheduling using

80 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

the only supported sub-set is the entire set of cores.

be configured individually, depending on the chosen OS.

a non real-time scheduling policy in a given implementation.

<span id="page-79-2"></span>• **[SWS\_EM\_01041] Scheduling FIFO** *Upstream requirements:* [RS\\_EM\\_00002](#page-20-4)

policy SCHED\_FIFO.c

<span id="page-79-0"></span>**7.6.3.3 Scheduling**

cess, but only for its first thread.

[schedulingPolicy](#page-135-6).c

<span id="page-79-1"></span>**[SWS\_EM\_01014] Scheduling policy** *Upstream requirements:* [RS\\_EM\\_00002](#page-20-4)

<span id="page-80-1"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin**

OS there may be more Scheduling Policies configurable.

d[Execution Management](#page-12-0) shall be able to configure round-robin scheduling

d[Execution Management](#page-12-0) shall be able to configure non real-time scheduling

Note that the Scheduling Policies specified here are the minimal set. Depending on the

Note that while [Execution Management](#page-12-0) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the [Process](#page-12-16) itself

d[Execution Management](#page-12-0) shall support the configuration of a scheduling priority when launching a [Process](#page-12-16) based on the relevant configuration [StartupConfig](#page-135-2)[.](#page-135-7)

The available priority range and actual meaning of the scheduling priority depends on the selected scheduling policy, see [constr\_1692] [\[2\]](#page-13-3), [TPS\_MANI\_01061] and [TPS\_-

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as errors, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

81 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

of processes cannot adversely affect the behavior of other processes.

*Upstream requirements:* [RS\\_EM\\_00002](#page-20-4)

<span id="page-80-2"></span>• **[SWS\_EM\_01043] Scheduling Other** *Upstream requirements:* [RS\\_EM\\_00002](#page-20-4)

using policy SCHED\_OTHER.c

to properly configure secondary threads.

<span id="page-80-0"></span>**[SWS\_EM\_01015] Scheduling priority** *Upstream requirements:* [RS\\_EM\\_00002](#page-20-4)

**7.6.3.3.1 Resource Management**

deterministic and best-effort subsystems.

where monitoring is an optional property.

[schedulingPriority](#page-135-7).c

MANI\_01188] [\[2\]](#page-13-3).

using policy SCHED\_RR.c

<span id="page-81-1"></span>**[SWS\_EM\_02106] ResourceGroup assignment**

d[Execution Management](#page-12-0) shall configure the [Process](#page-12-16) according to its [Resource-](#page-133-0)

[Processes](#page-12-16) require memory for their execution (e.g. code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and provide them to other [Processes](#page-12-16) when the memory is no

While this has clear advantages in terms of system flexibility as well as memory efficiency, it also impacts the process performance: when a range of memory that was previously unused should now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the [Process](#page-12-16) under scope, to make it available to other [Processes](#page-12-16). This is

In order to ensure that sufficient memory is available at the start and for the whole duration of the of a [Process](#page-12-16), some properties may need to be defined for each

d[Execution Management](#page-12-0) shall configure the Maximum memory usage of the [Pro](#page-12-16)[cess](#page-12-16) according to the configuration item [Process](#page-131-2).[stateDependentStartupCon-](#page-132-0)

82 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00005](#page-20-2)

<span id="page-81-0"></span>**7.6.3.4 Memory Budget and Monitoring**

detrimental to an overall system determinism.

<span id="page-81-2"></span>**[SWS\_EM\_02108] Maximum memory usage**

[fig](#page-132-0).[resourceConsumption](#page-136-7).[memoryUsage](#page-133-4).c

*Upstream requirements:* [RS\\_EM\\_00005](#page-20-2)

[Group](#page-133-0) membership.c

longer used.

[Process](#page-12-16).

<< Process >>

filesystem, …) Address Space

Process B, which provides basic functionality (e.g. sockets,

> Main Thread Stack Stack<sup>1</sup> … Stack<sup>n</sup>

> > Heap

Process A Maintenance Data

> BSS Data Text/Code

<< Process >>

Address Space

limited

Process A, which should be

Main Thread Stack Stack<sup>1</sup> … Stack<sup>n</sup>

Memory Usage

allocations within the [Process](#page-12-16) providing the file system.

<span id="page-82-0"></span>**[SWS\_EM\_02109] process pre-mapping**

*Upstream requirements:* [RS\\_EM\\_00005](#page-20-2)

to true.c

<<use>>, e.g. open() or socket() via IPC

**Figure 7.15: Memory Usage.**

The [resourceConsumption](#page-136-7).[memoryUsage](#page-133-4) is the amount of memory which can be allocated by the [Process](#page-12-16) itself. Please be aware, depending on the OS and its configuration this does not necessarily contain all the memory the process can allocate within the system. For example in an OS where common functionality like a file system is implemented on process level, the restricted [Process](#page-12-16) might still lead to memory

On POSIX OS the memory limit is typically restricted by the resource RLIMIT\_AS.

d[Execution Management](#page-12-0) shall pre-map a [Process](#page-12-16) if [Process](#page-131-2).[preMapping](#page-131-5) is set

Fully pre-mapping a [Modelled Process](#page-12-4) ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This approach not only supports predictable timing during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be corrupted and part of the [Modelled Process](#page-12-4) may not be loadable anymore.

83 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Does not contain effects on other processes

Heap

BSS Data Text/Code

The working folder of a process is not defined by configuration but rather is deliberately left as an implementation-specific element. The required PSE51 POSIX profile does not define that an [Adaptive Application](#page-12-7) may use the path or file argument for any function using a file pathname (e.g., open), instead only to specify the name of the

The PSE51 POSIX profile does not require the existence of a file system. Consequently, paths in [Adaptive Applications](#page-12-7) merely identify objects (e.g. in calls to open() or stat()). The usage of sub-parts of a given path (e.g. "/data" when

84 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-83-0"></span>**7.6.3.5 Working Folder**

object without any file system semantics implied.

"/data/config.dat" was given) is implementation-defined.

The method of coping with faults within a large-scale software system is termed fault

This section provides context to the application of fault tolerance concepts with respect to [Execution Management](#page-12-0) and perspective on how this contributes in overall plat-

Platform-wide Service Oriented Architecture fault tolerance aspects are outside the

[Execution Management](#page-12-0) has a crucial influence on overall system behavior of the

The effect of erroneous functionality, within [Execution Management](#page-12-0) can have very different severity depending on operational mode and fault type. For example, a fault identified by [Execution Management](#page-12-0) may have a local effect, influencing an inde-

It is therefore necessary not to specify only correct behavior but also to introduce alter-

Such mechanisms address a broad spectrum of concerns that emerge during [Ma-](#page-12-18)

The [AUTOSAR Adaptive Platform](#page-12-3) architecture is composed of two levels; Application and Platform Instance. The application level constitutes cooperative applications intended to satisfy overall system's needs and objectives and represents a service level in vehicle context. The Platform Instance level as a reusable asset providing basic capabilities and platform level services. Fault tolerance within [Execution Management](#page-12-0)

The main threats which leading to incorrect behavior of software - whether application or Platform Instance - is the presence of systematic defects or faults i.e. those incorporated during design phase and remaining dormant untill deployment. Other sources

85 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

pendent process only, or may become a root cause for a [Machine](#page-12-18) wide failure.

The model adopted for [Execution Management](#page-12-0) is outlined in [\[14\]](#page-13-15).

scope of this document and are not further addressed.

<span id="page-84-0"></span>**7.7 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

[AUTOSAR Adaptive Platform](#page-12-3).

native behavior in case of deviations.

[chine](#page-12-18) and [Process](#page-12-16) Life Cycle Management.

is therefore required to handle both levels.

<span id="page-84-3"></span>**7.7.3 Threat Model**

<span id="page-84-1"></span>**7.7.1 Introduction**

tolerance.

<span id="page-84-2"></span>**7.7.2 Scope**

of faults include physical faults, e.g. random hardware failures, that might influence resource allocation and correct execution, and interraction faults which can be a source

**Figure 7.16: General Fault Tolerance scheme.**

From the perspective of [Execution Management](#page-12-0), fault activation occures when resulting [Function Group State](#page-12-14) or combination of such is requested. Due to the different nature of faults, these can lead to various types of deviations from expected functional behavior and finally result in erroneous system functionality either in terms

In general, the implementation of fault tolerance mechanism is based on two consistent steps - Error Detection and subsequent Error Recovery. The major focus of Error Detection during Design Phase activities and thus the focus of Fault Tolerance in this specification is on the analysis of potential Failure Modes and the consequent error

In contrast, Error Recovery consists of actions that should be taken in order to restore the system's state where the system can once again perform correct service delivery. Binding of Error Detection and Recovery Actions should be a subject of platform wide

**Remark:**The remainder of this section is the subject for elaboration for the next release of this specification. Provision for fault-tolerance mechanisms will consider possible faults, how they can lead to errors within [Execution Management](#page-12-0) and the mecha-

From System design point of view it is useful to have an [Execution Management](#page-12-0)/OS internal [Unrecoverable State](#page-12-27), which can be entered by [Execution Manage](#page-12-0)[ment](#page-12-0) when it has no other course of action. The [Unrecoverable State](#page-12-27) is only

86 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

detection mechanisms that should later be incorporated into the implementation.

for incorrect state transition requests.

of correct computational results or timing response.

nisms that are introduced to ensure error detection.

triggered by [Execution Management](#page-12-0).

<span id="page-85-0"></span>**7.7.4 Execution Management internal Error handling**

fault tolerance model.

<span id="page-86-0"></span>**[SWS\_EM\_02032] Behavior on entry to the Unrecoverable State**

<span id="page-86-1"></span>**[SWS\_EM\_02033] Behavior after execution of the pre-cleanup action**

dOn entry to the [Unrecoverable State](#page-12-27),[Execution Management](#page-12-0) shall invoke a

dAfter execution of the pre-cleanup action, all [Processes](#page-12-16) managed by [Execution](#page-12-0)

<span id="page-86-2"></span>**[SWS\_EM\_02034] Behavior after termination of all processes managed by Exe-**

dAfter all processes managed by Execution Management are terminated, a post-

The mechanism for invoking pre- and post-cleanup function is Platform specific. There

It is not possible to give an exhaustive of list of when the [Unrecoverable State](#page-12-27) is entered. Potential examples when the [Unrecoverable State](#page-12-27) should be entered

• The underlying OS is not functioning as expected – for example failure of

• [Execution Management](#page-12-0) has lost the ability to read the processed manifest,

• [Execution Management](#page-12-0) cannot deliver responses (i.e. result of the requested [Function Group](#page-12-11) state transitions) to [State Management](#page-12-13). Essentially [Exe](#page-12-0)[cution Management](#page-12-0) will never respond back to SM for technical reasons.

• Trusted platform configuration cannot be read meaning [Execution Manage-](#page-12-0)

[ment](#page-12-0) does not know it should run in a [strictMode](#page-137-2) or [monitorMode](#page-137-3).

[agement](#page-12-13)'s responsibility to handle system errors (i.e. failed startup attempts).

Note: [Unrecoverable State](#page-12-27) should not be entered if [Execution Management](#page-12-0) can normally communicate with [State Management](#page-12-13) – in this case it is [State Man-](#page-12-13)

87 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

SIGKILL (i.e. [Execution Management](#page-12-0) cannot kill processes).

is no requirement on which actions should be taken at each stage.

*Upstream requirements:* [RS\\_EM\\_00150](#page-22-2)

*Upstream requirements:* [RS\\_EM\\_00150](#page-22-2)

*Upstream requirements:* [RS\\_EM\\_00150](#page-22-2)

i.e. nothing can be started / stopped.

cleanup action shall be called.c

[Management](#page-12-0) shall be shutdown.c

pre-cleanup action.c

**cution Management**

include:

From a security perspective, it is essential that all software executed on the Adaptive Platform is trusted, i.e. the integrity and authenticity of the software is ensured. [Execution Management](#page-12-0) - as the entity responsible for [Process](#page-12-16) creation - has to

A key requirement for a trusted Adaptive Platform is a Trust Anchor on the [Machine](#page-12-18) that is authentic by definition (hence that alternative name, "root of trust"). A Trust Anchor is often realized as a public key stored in a secure environment, e.g. in nonmodifiable persistent memory or in an HSM. The trust has to be passed to [Execution](#page-12-0) [Management](#page-12-0) by appropriate means, e.g. by a chain of trust. If the [Machine](#page-12-18) does not

exhibit a Trust Anchor, it cannot be ensured that the Adaptive Platform is trusted.

dIf there is no Trust Anchor available on the [Machine](#page-12-18), the following requirements may be ignored: [\[SWS\\_EM\\_02300\]](#page-87-3), [\[SWS\\_EM\\_02301\]](#page-87-4), [\[SWS\\_EM\\_02302\]](#page-88-0), [\[SWS\\_EM\\_02303\]](#page-88-1), [\[SWS\\_EM\\_02305\]](#page-89-1), [\[SWS\\_EM\\_02306\]](#page-90-0), [\[SWS\\_EM\\_02307\]](#page-91-0),

There are many ways to verify the integrity and authenticity of the Adaptive Platform.

• Verification of individual [Executables](#page-12-6) and data files, e.g. using OS-

• Verification of individual memory pages upon being loaded, e.g. using OS-

d[Execution Management](#page-12-0) shall ensure that the integrity and authenticity of Machine

d[Execution Management](#page-12-0) shall ensure that for every [Process](#page-12-16) that is about to be

88 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

started, the integrity and authenticity of the [Executable](#page-12-6) itself are checked.c

A [Trusted Platform](#page-12-17) can be realized e.g. (but not limited to) by

<span id="page-87-3"></span>**[SWS\_EM\_02300] Integrity and Authenticity of Machine configuration**

information from the processed [Manifests](#page-12-5) are checked before use.c

<span id="page-87-4"></span>**[SWS\_EM\_02301] Integrity and Authenticity of each [Executable](#page-12-6)**

• Verification of the complete Ramdisk by the Bootloader

functionalities or a trusted third-party process

functionalities or a trusted third-party process

*Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

*Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

<span id="page-87-2"></span>**[SWS\_EM\_02299] Availability of a Trust Anchor**

*Upstream requirements:* [RS\\_EM\\_00014](#page-21-3)

[\[SWS\\_EM\\_02308\]](#page-91-1), [\[SWS\\_EM\\_02309\]](#page-91-2).c

<span id="page-87-0"></span>**7.8 Security**

take over this task.

<span id="page-87-1"></span>**7.8.1 Trusted Platform**

<span id="page-88-0"></span>**[SWS\_EM\_02302] Integrity and Authenticity of shared objects**

d[Execution Management](#page-12-0) shall ensure that for every [Process](#page-12-16) that is about to be started, the integrity and authenticity of each related shared object are checked.c

<span id="page-88-1"></span>**[SWS\_EM\_02303] Integrity and Authenticity of processed Execution Manifest**

d[Execution Management](#page-12-0) shall ensure that for every [Process](#page-12-16) that is about to be started, the integrity and authenticity of its corresponding processed [Manifests](#page-12-5) are

The information validated by [\[SWS\\_EM\\_02303\]](#page-88-1) includes all manifest information, e.g. Service Instance information, and not just the information directly used by [Execution](#page-12-0)

• [Executables](#page-12-6): Modifying the Executable itself allows an attacker to execute ar-

• Manifests: [Machine Manifests](#page-12-21), [Execution Manifests](#page-12-19) and [Service](#page-12-20) [Instance Manifests](#page-12-20) describe what and how something should be executed

• Shared Objects: Shared objects can either contain code that is executed within the context of the [Process](#page-12-16) or data that (potentially) influences the execution of a [Process](#page-12-16) accessing this data. A modified shared object could consequently be

In order to establish a [Trusted Platform](#page-12-17), it must be ensured that only trusted software is launched. Therefore, a system designer has to ensure that [Execution Man](#page-12-0)[agement](#page-12-0) is started authentically. For instance, this could be realized by a chain of trust

[Execution Management](#page-12-0) in turn has to ensure that all [Executable](#page-12-6) code on the Adaptive Platform is authenticated before being executed. The complete authenticated

89 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

From a security perspective, the rationale for choosing these items is as follows:

and are thus an obvious attack vector on the Adaptive Platform;

*Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

*Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

bitrary code on the machine;

used to compromise the system.

**configurations**

checked.c

[Management](#page-12-0).

as described in [\[15\]](#page-14-1).

start-up sequence looks like this:

Trust Anchor authenticates and starts Bootloader

Bootloader authenticates and starts OS

OS authenticates and starts Execution Management

Execution Management authenticates the Processed Manifests, reads them and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

After successful authentication of Execution Manifest and Application Executables, processes of Application Executables are instantiated based on the startup order.

**Figure 7.17: Authenticated start-up sequence**

The integrity and authenticity of persistent data stored by applications is not considered here. The [Functional Cluster](#page-12-29) Persistency takes care of the integrity of this data.

If the integrity and authenticity has been verified successfully, the system has to continue with its regular start-up process. If the integrity and authenticity check has failed, however, [Execution Management](#page-12-0) offers a configuration option on how to proceed

d[Execution Management](#page-12-0) shall select the trusted platform mode based on the value

The configuration of the three modes is done via the [trustedPlatformExe](#page-130-3)[cutableLaunchBehavior](#page-130-3) attribute within the [Processed Manifest](#page-12-22). The configuration option is only allowed to be processed after the integrity and authenticity of the

90 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

of [Machine](#page-129-2).[trustedPlatformExecutableLaunchBehavior](#page-130-3).c

<span id="page-89-0"></span>**7.8.1.1 Handling of failed authenticity checks**

<span id="page-89-1"></span>**[SWS\_EM\_02305] Failed authenticity checks** *Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

relevant [Processed Manifest](#page-12-22) has been verified.

with the start-up process.

These three modes of the [Machine](#page-129-2).[trustedPlatformExecutableLaunchBe-](#page-130-3)

d[Execution Management](#page-12-0) shall stop the start-up sequence of the Adaptive Platform if the integrity or authenticity check of the [Processed Manifest](#page-12-22) containing the [trustedPlatformExecutableLaunchBehavior](#page-130-3) selection has failed and switch

The integrity and authenticity check applies to all trusted platform modes; to do otherwise would leave the system open to attacks that maliciously corrupt the Manifest information. Reaction to a failure is limited as, by definition, no [Adaptive Appli](#page-12-7)[cation](#page-12-7) other than [Execution Management](#page-12-0) are running and hence are restricted to

In [monitorMode](#page-137-3), the integrity and authenticity checks are performed, but the start-up process is not affected. Hence, the Adaptive Platform starts up even if the file system

dIn [monitorMode](#page-137-3), if a check ([\[SWS\\_EM\\_02300\]](#page-87-3), [\[SWS\\_EM\\_02301\]](#page-87-4), [\[SWS\\_EM\\_02302\]](#page-88-0) and [\[SWS\\_EM\\_02303\]](#page-88-1)) fails then [Execution Management](#page-12-0)

[monitorMode](#page-137-3) is useful when the integrator wants the system to keep running, even if the platform is not considered trusted. In this case, the integrator might use additional measures outside the scope of Adaptive AUTOSAR, like e.g. restricted key access

[monitorMode](#page-137-3) is also useful during development phase, when frequent changes on the Adaptive Platform are performed and keeping the authentication tag (e.g. signa-

91 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

shall log the failure and continue regular startup of the Adaptive Platform.c

[havior](#page-130-3) are:

• [monitorMode](#page-137-3)

• [strictMode](#page-137-2)

to the unrecoverable state.c

**7.8.1.1.1 Monitor Mode**

has been compromised.

<span id="page-90-1"></span>**[SWS\_EM\_02556] Monitor Mode**

tures) valid is a tedious task.

• [noTrustedPlatformSupport](#page-137-4)

<span id="page-90-0"></span>**[SWS\_EM\_02306] Launch Behavior Validation** *Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

implementation defined actions such as OS-level logging.

*Upstream requirements:* [RS\\_EM\\_00014,](#page-21-3) [RS\\_EM\\_00015](#page-21-4)

when using an HSM that supports this feature.

In [strictMode](#page-137-2), the Adaptive Platform ensures that no [Processes](#page-12-16) are executed, where the integrity and authenticity of the corresponding [Executable](#page-12-6), manifests or

dIn [strictMode](#page-137-2), [Execution Management](#page-12-0) shall not initiate the execution of an Executable if the integrity or authenticity check of the corresponding processed [Execu-](#page-12-19)

dIn [strictMode](#page-137-2), [Execution Management](#page-12-0) shall not initiate the execution of an Executable if the integrity or authenticity check of at least one of the corresponding pro-

dIn [strictMode](#page-137-2), [Execution Management](#page-12-0) shall start a [Process](#page-12-16) only if the integrity

Executable code can be provided by executables and by statically linked shared objects linked by the executable. [Execution Management](#page-12-0) cannot determine dynamically linked shared objects and thus these needs to be validated through an alternative,

Example: Consider an Adaptive Platform in [strictMode](#page-137-2). [Execution Management](#page-12-0) has started several [Executables](#page-12-6) after successfully verifying the integrity and authenticity of the [Executable](#page-12-6), its related shared objects and its processed [Execution](#page-12-19) [Manifest](#page-12-19). Now, [Execution Management](#page-12-0) wants to start another [Executable](#page-12-6), where the authenticity check has failed. [Execution Management](#page-12-0) does not launch this [Executable](#page-12-6), because it is not trusted. The other [Executables](#page-12-6) that passed the authenticity check may however continue to run. When [Execution Management](#page-12-0) attempts to start another [Executable](#page-12-6) it can be started as long as all authenticity checks

92 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

and authenticity of the corresponding [Executable](#page-12-6) was successfully verified.c

**7.8.1.1.2 Strict Mode**

linked library could not be verified.

*Upstream requirements:* [RS\\_EM\\_00014](#page-21-3)

*Upstream requirements:* [RS\\_EM\\_00014](#page-21-3)

*Upstream requirements:* [RS\\_EM\\_00014](#page-21-3)

implementation specific, mechanism.

are passed.

[tion Manifest](#page-12-19) has failed.c

<span id="page-91-0"></span>**[SWS\_EM\_02307] Strict Mode - Execution manifest**

<span id="page-91-1"></span>**[SWS\_EM\_02308] Strict Mode - Service Instance manifests**

cessed [Service Instance Manifests](#page-12-20) has failed.c

<span id="page-91-2"></span>**[SWS\_EM\_02309] Strict Mode - Executables**

<span id="page-92-0"></span>**7.8.2 Identity and Access Management**

operating system and [Execution Management](#page-12-0).

*Upstream requirements:* [RS\\_EM\\_00111,](#page-22-4) [RS\\_EM\\_00015](#page-21-4)

identifier, a cryptographic token, user ID, etc.

defined.

enforce permissions accordingly.

Following the "Principle of Least Privilege", Identity and Access Management (IAM) [\[16\]](#page-14-2) was introduced in the Adaptive Platform. IAM allows to assign permissions to [Mod](#page-12-4)[elled Processes](#page-12-4) for accessing public Interfaces from Functional Clusters. Hence, [Modelled Processes](#page-12-4) have to be identifiable during runtime in order to lookup and

[Execution Management](#page-12-0) starts [Processes](#page-12-16) based on [Modelled Processes](#page-12-4). Hence [Execution Management](#page-12-0) is able to maintain the association between the two. [Execution Management](#page-12-0) supports IAM by revealing information about this association. This allows IAM to authenticate processes during runtime with the help of the

d[Execution Management](#page-12-0) shall associate the *identity* of a specific [Modelled Pro-](#page-12-4)

The form of identity is implementation specifc but could, for example, be the process

Based on implementation requirements, [Execution Management](#page-12-0) may expose interfaces that allow IAM to retrieve information about the association between [Process](#page-12-16) and [Modelled Process](#page-12-4) identity. The exact form of this interface is implementation

93 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-92-1"></span>**[SWS\_EM\_02400] Properties of IAM-configuration assigned to processes**

[cess](#page-12-4) with the identity of the corresponding [Process](#page-12-16) during [Process](#page-12-16) creation.c

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

94 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-93-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

<span id="page-94-0"></span>**8.1 Type Definitions**

*Kind:* enumeration

*Symbol:* ExecutionState *Underlying type:* std::uint32\_t

<span id="page-94-2"></span>**8.1.2 ExecutionError**

*Kind:* type alias

*Symbol:* ExecutionError

*Scope:* namespace ara::exec

<span id="page-94-5"></span>**[SWS\_EM\_02000] Definition of API enum ara::exec::ExecutionState**

*Syntax:* enum class ExecutionState : std::uint32\_t {...};

*Description:* Defines the internal states of a Process. Scoped Enumeration of uint8\_t .

that [Process](#page-12-16) is in initializing state until [kRunning](#page-94-3) will be reported by it.

<span id="page-94-4"></span>**[SWS\_EM\_02541] Definition of API type ara::exec::ExecutionError**

<span id="page-94-7"></span>5

95 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00122,](#page-19-5) [RS\\_AP\\_00154](#page-20-6)

*Header file:* #include "ara/exec/execution\_error\_event.h"

[AP\\_00129](#page-19-4)

*Header file:* #include "ara/exec/execution\_client.h" *Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec

*Upstream requirements:* [RS\\_EM\\_00103,](#page-22-1) [RS\\_AP\\_00134,](#page-19-2) [RS\\_AP\\_00125,](#page-19-3) [RS\\_AP\\_00143,](#page-20-5) [RS\\_-](#page-19-4)

*Values:* kRunning= 0 After a Process has been started by Execution Management, it

Please note that ExecutionState includes only states reportable by the [Process](#page-12-16) to [Execution Management](#page-12-0) and therefore does not include enumerations e.g. the "Initializing" state mentioned in Figure [7.2](#page-30-4) and Figure [7.12,](#page-62-1) which are an implied states for [Execution Management](#page-12-0). The Initializing state starts when [Process](#page-12-16) is first scheduled (so no code executed yet) and ends when [kRunning](#page-94-3) is reported ([\[SWS\\_EM\\_01004\]](#page-34-3)). The Terminating state starts when termination is requested by [Execution Management](#page-12-0) and ends when the [Process](#page-12-16) terminates ([\[SWS\\_EM\\_01404\]](#page-35-2)). For the reasons mentioned, [Execution Management](#page-12-0) assumes

<span id="page-94-6"></span><span id="page-94-3"></span>reports ExecutionState kRunning.

<span id="page-94-1"></span>**8.1.1 ExecutionState**

d

c

d

4

<span id="page-95-2"></span>**[SWS\_EM\_02544] Definition of API class ara::exec::ExecutionErrorEvent**

<span id="page-95-4"></span>[AP\\_00140,](#page-20-7) [RS\\_AP\\_00154](#page-20-6)

*Description:* Represents an execution error event which happens in a Function Group.

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00116,](#page-19-6) [RS\\_AP\\_00122,](#page-19-5) [RS\\_AP\\_00124,](#page-19-7) [RS\\_-](#page-20-7)

<span id="page-95-3"></span>**[SWS\_EM\_02545] Definition of API variable ara::exec::ExecutionError**

96 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Syntax:* using ExecutionError = std::uint32\_t;

*Header file:* #include "ara/exec/execution\_error\_event.h"

<span id="page-95-1"></span>**8.1.3.1 ExecutionErrorEvent::executionError**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00124](#page-19-7)

*Header file:* #include "ara/exec/execution\_error\_event.h" *Scope:* [struct ara::exec::ExecutionErrorEvent](#page-95-4)

*Syntax:* ExecutionError executionError;

*Description:* The execution error of the Process which unexpectedly terminated .

*Syntax:* struct ExecutionErrorEvent final {...};

*Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec *Symbol:* ExecutionErrorEvent

*Description:* Represents the execution error.

<span id="page-95-0"></span>**8.1.3 ExecutionErrorEvent**

*Kind:* struct

**Event::executionError**

*Kind:* variable

*Symbol:* executionError *Type:* [ExecutionError](#page-94-7)

c

d

c

d

c

<span id="page-96-0"></span>**8.1.3.2 ExecutionErrorEvent::functionGroup**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00124](#page-19-7)

*Header file:* #include "ara/exec/execution\_error\_event.h" *Scope:* [struct ara::exec::ExecutionErrorEvent](#page-95-4)

*Syntax:* FunctionGroup functionGroup;

*Description:* The function group in which the error occurred .

*Upstream requirements:* [RS\\_AP\\_00155,](#page-20-8) [RS\\_AP\\_00149](#page-20-9)

ize and ara::core::Deinitialize APIs.c

**Event::functionGroup**

*Kind:* variable

*Symbol:* functionGroup *Type:* [FunctionGroup](#page-102-2)

<span id="page-96-1"></span>**8.2 Class Definitions**

90022] and [SWS\_CORE\_15005].

<span id="page-96-2"></span>**8.2.1 ExecutionClient class**

the [Execution Management](#page-12-0).

d

c

<span id="page-96-3"></span>**[SWS\_EM\_02546] Definition of API variable ara::exec::ExecutionError**

As specified in [\[9\]](#page-13-10) AUTOSAR Adaptive Platform requires initialization and deinitialization, see [SWS\_CORE\_10001] and [SWS\_CORE\_10002]. Usage of [Execution](#page-12-0) [Management](#page-12-0) API before a call to ara::core::Initialize, or after ara::core:: Deinitialize will result in implementation defined behavior, see [SWS\_CORE\_-

<span id="page-96-4"></span>**[SWS\_EM\_02557] Initialization and deinitialization of Execution Management API**

d[Execution Management](#page-12-0) shall implement all actions necessary for the initialization and deinitialization of ara::exec APIs within the standard ara::core::Initial-

The Execution State API provides the functionality for a [Process](#page-12-16) to report its state to

97 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-97-3"></span>**[SWS\_EM\_02001] Definition of API class ara::exec::ExecutionClient**

*Notes:* To eventually implement the Named Constructor Idiom, the developer may either make the

<span id="page-97-2"></span>**[SWS\_EM\_02560] Definition of API function ara::exec::Execution**

*Upstream requirements:* [RS\\_EM\\_00103,](#page-22-1) [RS\\_AP\\_00114,](#page-19-8) [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_-](#page-19-11)

[AP\\_00121,](#page-19-11) [RS\\_AP\\_00151](#page-20-11)

*Syntax:* ExecutionClient (std::function< void()> terminationHandler)

*Parameters (in):* terminationHandler Callback which is called if ExecutionClient receives SIGTERM

Communication Communication error occurred. --

98 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

(e.g. using std::bind).

InvalidArgument Given terminationHandler doesn't contain a callable function.

signal. The callback is executed in a background thread. A typical implementation of this callback will set a global flag (and potentially unblock other threads) to perform a graceful termination. Lifetime: it is expected that terminationHandler remains callable, during entire lifetime of the ExecutionClient instance. This is especially important if, terminationHandler is bound to an instance of a class

<span id="page-97-1"></span>default constructor private or delete it and define a non-default constructor.

*Upstream requirements:* [RS\\_EM\\_00103,](#page-22-1) [RS\\_AP\\_00154,](#page-20-6) [RS\\_AP\\_00150](#page-20-10)

*Header file:* #include "ara/exec/execution\_client.h" *Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec

<span id="page-97-0"></span>**8.2.1.1 ExecutionClient::ExecutionClient**

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

noexcept(false);

ara::exec::ExecErrc::kNo --

ara::exec::ExecErrc::k

*Description:* Regular constructor for ExecutionClient.

*Syntax:* class ExecutionClient final {...}; *Description:* Class to implement operations on Execution Client.

d

c

d

*Errors:*

c

*Kind:* class

**Client::ExecutionClient**

*Kind:* function

*Exception Safety:* not exception safe *Thread Safety:* implementation defined

*Symbol:* ExecutionClient

<span id="page-98-4"></span>signal. The callback is executed in a background thread. A typical implementation of this callback will set a global flag (and potentially unblock other threads) to perform a graceful termination. Lifetime: it is expected that terminationHandler remains callable, during entire lifetime of the ExecutionClient instance. This is especially important if, terminationHandler is bound to an instance of a class

a result that contains either a ExecutionClient object or an error.

<span id="page-98-0"></span>**8.2.1.2 ExecutionClient::Create**

*Kind:* function

*Return value:* ara::core::Result<

*Thread Safety:* implementation defined

*Exception Safety:* exception safe

**Client::~ExecutionClient**

*Kind:* function

*Exception Safety:* exception safe

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

ExecutionClient >

ara::exec::ExecErrc::kNo --

*Notes:* This named constructor may call a constructor defined by the developer.

*Upstream requirements:* [RS\\_AP\\_00134,](#page-19-2) [RS\\_AP\\_00145,](#page-20-13) [RS\\_EM\\_00103](#page-22-1)

ara::exec::ExecErrc::k

*Description:* Named constructor for ExecutionClient.

<span id="page-98-1"></span>**8.2.1.3 ExecutionClient::~ExecutionClient**

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1) *Syntax:* ~ExecutionClient () noexcept;

d

*Errors:*

c

d

<span id="page-98-2"></span>**[SWS\_EM\_02562] Definition of API function ara::exec::ExecutionClient::Create** *Upstream requirements:* [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00128,](#page-19-12) [RS\\_AP\\_00139,](#page-19-13) [RS\\_-](#page-20-12)

*Syntax:* static ara::core::Result< [ExecutionClient](#page-97-1) > Create (std::function<

*Parameters (in):* terminationHandler Callback which is called if ExecutionClient receives SIGTERM

Communication Communication error occurred. --

<span id="page-98-3"></span>**[SWS\_EM\_02002] Definition of API function ara::exec::Execution**

5

99 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

(e.g. using std::bind).

InvalidArgument Given terminationHandler doesn't contain a callable function.

void()> terminationHandler) noexcept;

[AP\\_00144,](#page-20-12) [RS\\_EM\\_00103](#page-22-1)

4

*Notes:* Since ExecutionClient overtake the responsibility for handling SIGTERM signal, it should reset SIGTERM handler back to its original value, when destructor is called.

<span id="page-99-2"></span>**[SWS\_EM\_02563] Definition of API function ara::exec::Execution**

<span id="page-99-0"></span>**8.2.1.4 ExecutionClient::ExecutionClient (deleted Copy Constructor)**

*Syntax:* ExecutionClient (const ExecutionClient &)=delete;

<span id="page-99-1"></span>**8.2.1.5 ExecutionClient::operator= (deleted Copy assignment operator)**

*Syntax:* [ExecutionClient](#page-97-1) & operator= (const [ExecutionClient](#page-97-1) &)=delete;

<span id="page-99-3"></span>**[SWS\_EM\_02564] Definition of API function ara::exec::Execution**

100 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Description:* Suppress default copy construction for ExecutionClient.

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_EM\\_00103](#page-22-1)

*Description:* Suppress default copy assignment for ExecutionClient.

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

*Thread Safety:* implementation defined *Description:* noexcept destructor

**Client::ExecutionClient**

*Kind:* function

**Client::operator=**

*Kind:* function

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_EM\\_00103](#page-22-1)

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

c

d

c

d

c

<span id="page-100-0"></span>**8.2.1.6 ExecutionClient::ExecutionClient (use of default move constructor)**

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_AP\\_00151,](#page-20-11) [RS\\_EM\\_00103](#page-22-1)

*Syntax:* ExecutionClient (ExecutionClient &&rval) noexcept;

*Description:* Intentional use of default move constructor for ExecutionClient.

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_AP\\_00151,](#page-20-11) [RS\\_EM\\_00103](#page-22-1)

*Description:* Intentional use of default move assignment for ExecutionClient.

<span id="page-100-1"></span>**8.2.1.7 ExecutionClient::operator= (use of default move assignment)**

*Syntax:* [ExecutionClient](#page-97-1) & operator= [\(ExecutionClient](#page-97-1) &&rval) noexcept;

101 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-100-3"></span>**[SWS\_EM\_02581] Definition of API function ara::exec::Execution**

**Client::ExecutionClient**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

*Parameters (in):* rval reference to move

d

c

d

c

**Client::operator=**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

*Parameters (in):* rval reference to move *Return value:* ExecutionClient & the new reference

<span id="page-100-2"></span>**[SWS\_EM\_02580] Definition of API function ara::exec::Execution**

containing either one of the specified errors or a void-value.

Management, e.g. unable to get confirmation that report was

<span id="page-101-0"></span>**8.2.1.8 ExecutionClient::ReportExecutionState**

*Header file:* #include "ara/exec/execution\_client.h" *Scope:* [class ara::exec::ExecutionClient](#page-97-1)

<span id="page-101-4"></span>noexcept;

ara::exec::ExecErrc::kNo --

ara::exec::ExecErrc::k

stays bounded to it for entire lifetime of a object.

*Header file:* #include "ara/exec/function\_group.h" *Forwarding header file:* #include "ara/exec/exec\_fwd.h"

**ExecutionState**

*Kind:* function

*Exception Safety:* exception safe

<span id="page-101-1"></span>**8.2.2 FunctionGroup class**

*Kind:* class

*Thread Safety:* implementation defined

d

*Errors:*

c

d

<span id="page-101-2"></span>**[SWS\_EM\_02003] Definition of API function ara::exec::ExecutionClient::Report**

*Upstream requirements:* [RS\\_EM\\_00103,](#page-22-1) [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_-](#page-19-12)

*Syntax:* ara::core::Result< void > ReportExecutionState [\(ExecutionState](#page-94-6) state)

received. --

state)

An instance of this class will represent [Function Group](#page-12-11) defined inside meta-model (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, its internal value

5

102 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Description:* Interface for a Process to report its internal state to Execution Management.

<span id="page-101-3"></span>**[SWS\_EM\_02263] Definition of API class ara::exec::FunctionGroup**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00154,](#page-20-6) [RS\\_AP\\_00150](#page-20-10)

Communication Communication error between Application and Execution

InvalidTransition Invalid transition request (e.g. to Running when already in Running

*Parameters (in):* state Value representing the current Process state, that should be reported. *Return value:* ara::core::Result< void > An instance of ara::core::Result. The instance holds an ErrorCode

[AP\\_00128,](#page-19-12) [RS\\_AP\\_00139](#page-19-13)

<span id="page-102-2"></span>4

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of an

<span id="page-102-3"></span>**[SWS\_EM\_02586] Definition of API function ara::exec::FunctionGroup::Function**

*Syntax:* FunctionGroup (const ara::core::InstanceSpecifier &instance) noexcept; *Parameters (in):* instance instance specifier to the RPortPrototype of a StateClientInterface.

<span id="page-102-4"></span>**[SWS\_EM\_02321] Definition of API function ara::exec::FunctionGroup::Function**

5

103 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Scope:* namespace ara::exec

*Syntax:* class FunctionGroup final {...};

object.

<span id="page-102-0"></span>**8.2.2.1 FunctionGroup::FunctionGroup**

*Upstream requirements:* [RS\\_AP\\_00137,](#page-19-14) [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

*Description:* Creates an instance of FunctionGroup.

<span id="page-102-1"></span>**8.2.2.2 FunctionGroup::FunctionGroup (Default Constructor)**

*Description:* Class representing Function Group defined in meta-model (ARXML).

*Symbol:* FunctionGroup

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

*Syntax:* FunctionGroup ()=delete;

*Kind:* function

c

**Group**

d

c

**Group**

d

4

<span id="page-103-2"></span>**[SWS\_EM\_02322] Definition of API function ara::exec::FunctionGroup::Function**

*Notes:* To prevent problems with resource allocations during copy operation, this class is non-copyable.

<span id="page-103-3"></span>**[SWS\_EM\_02328] Definition of API function ara::exec::FunctionGroup::Function**

*Parameters (in):* other FunctionGroup instance to move to a newly constructed object.

104 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Notes:* Default constructor is deleted in favour of regular constructor.

<span id="page-103-0"></span>**8.2.2.3 FunctionGroup::FunctionGroup (Copy Constructor)**

*Syntax:* FunctionGroup (const FunctionGroup &other)=delete;

<span id="page-103-1"></span>**8.2.2.4 FunctionGroup::FunctionGroup (Move Constructor)**

*Syntax:* FunctionGroup (FunctionGroup &&other) noexcept;

*Upstream requirements:* [RS\\_AP\\_00147,](#page-20-14) [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

*Description:* Default constructor.

*Kind:* function

*Description:* Copy constructor.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* Move constructor.

c

**Group**

d

c

**Group**

d

c

<span id="page-104-0"></span>**8.2.2.5 FunctionGroup::operator= (Copy assignment operator)**

*Upstream requirements:* [RS\\_AP\\_00147,](#page-20-14) [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

*Description:* Copy assignment operator.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

**Group::operator=**

**Group::operator=**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* Move assignment operator.

*Kind:* function

d

c

d

c

<span id="page-104-2"></span>**[SWS\_EM\_02327] Definition of API function ara::exec::Function**

*Syntax:* [FunctionGroup](#page-102-2) & operator= (const [FunctionGroup](#page-102-2) &other)=delete;

<span id="page-104-1"></span>**8.2.2.6 FunctionGroup::operator= (Move assignment operator)**

*Syntax:* [FunctionGroup](#page-102-2) & operator= [\(FunctionGroup](#page-102-2) &&other) noexcept; *Parameters (in):* other FunctionGroup instance to move to this object.

*Return value:* FunctionGroup & reference to the object on which the move assignment operator was invoked

105 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Notes:* To prevent problems with resource allocations during copy operation, this class is non-copyable.

<span id="page-104-3"></span>**[SWS\_EM\_02329] Definition of API function ara::exec::Function**

<span id="page-105-0"></span>**8.2.2.7 FunctionGroup::~FunctionGroup**

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2) *Syntax:* ~FunctionGroup () noexcept;

*Description:* Destructor of the FunctionGroup instance.

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

**Group::~FunctionGroup**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

<span id="page-105-1"></span>**8.2.2.8 FunctionGroup::operator==**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

**Group::operator==**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

c

d

c

<span id="page-105-2"></span>**[SWS\_EM\_02266] Definition of API function ara::exec::Function**

<span id="page-105-3"></span>**[SWS\_EM\_02267] Definition of API function ara::exec::Function**

*Syntax:* bool operator== (const [FunctionGroup](#page-102-2) &other) const noexcept; *Parameters (in):* other FunctionGroup instance to compare this one with.

*Description:* eq operator to compare with other FunctionGroup instance.

*Return value:* bool true in case both FunctionGroups are representing exactly the

106 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

same meta-model element, false otherwise.

<span id="page-106-0"></span>**8.2.2.9 FunctionGroup::operator!=**

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

*Header file:* #include "ara/exec/function\_group.h" *Scope:* [class ara::exec::FunctionGroup](#page-102-2)

**Group::operator!=**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

<span id="page-106-1"></span>**8.2.3 FunctionGroupState class**

*Kind:* class

d

c

d

c

<span id="page-106-4"></span>**[SWS\_EM\_02268] Definition of API function ara::exec::Function**

*Syntax:* bool operator!= (const [FunctionGroup](#page-102-2) &other) const noexcept; *Parameters (in):* other FunctionGroup instance to compare this one with.

*Description:* uneq operator to compare with other FunctionGroup instance.

nal value stays bounded to it for entire lifetime of a object.

*Header file:* #include "ara/exec/function\_group\_state.h"

*Syntax:* class FunctionGroupState final {...};

*Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec *Symbol:* FunctionGroupState

<span id="page-106-2"></span>object.

*Return value:* bool false in case both FunctionGroups are representing exactly the

An instance of this class will represent [Function Group State](#page-12-14) defined inside metamodel (ARXML). This class is intended to be an implementation specific representation, of information inside meta-model. Once created based on ARXML path, its inter-

<span id="page-106-3"></span>**[SWS\_EM\_02269] Definition of API class ara::exec::FunctionGroupState** *Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00154,](#page-20-6) [RS\\_AP\\_00150,](#page-20-10) [RS\\_AP\\_00129](#page-19-4)

*Description:* Class representing Function Group State defined in meta-model (ARXML).

*Notes:* Once created based on ARXML path, it's internal value stay bounded to it for entire lifetime of an

107 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

same meta-model element, true otherwise.

<span id="page-107-0"></span>**8.2.3.1 FunctionGroupState::FunctionGroupState**

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

*Description:* Creates an instance of FunctionGroupState.

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00145](#page-20-13)

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

**State::FunctionGroupState**

*Kind:* function

*Exception Safety:* exception safe

**State::FunctionGroupState**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* Copy constructor.

*Thread Safety:* implementation defined

d

c

d

c

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

<span id="page-107-3"></span>**[SWS\_EM\_02324] Definition of API function ara::exec::FunctionGroup**

*Syntax:* FunctionGroupState (const [FunctionGroup](#page-102-2) &functionGroup, ara::core::StringView state) noexcept;

<span id="page-107-1"></span>**8.2.3.2 FunctionGroupState::FunctionGroupState (Copy Constructor)**

*Syntax:* FunctionGroupState (const FunctionGroupState &other) noexcept;

108 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Parameters (in):* other FunctionGroupState instance to be copied

<span id="page-107-2"></span>**[SWS\_EM\_02325] Definition of API function ara::exec::FunctionGroup**

*Parameters (in):* functionGroup the FunctionGroup instance the state shall be connected with.

Group State.

state short name of the ModeDeclaration which represents the Function

<span id="page-108-0"></span>**8.2.3.3 FunctionGroupState::FunctionGroupState (Move Constructor)**

*Syntax:* FunctionGroupState (FunctionGroupState &&other) noexcept;

<span id="page-108-1"></span>**8.2.3.4 FunctionGroupState::operator= (Copy assignment operator)**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00153,](#page-20-15) [RS\\_AP\\_00145](#page-20-13)

*Parameters (in):* other FunctionGroupState instance to be copied

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

noexcept;

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00145,](#page-20-13) [RS\\_AP\\_00151](#page-20-11)

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

**State::FunctionGroupState**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* Move constructor.

d

c

d

c

**State::operator=**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* Copy assignment operator.

<span id="page-108-3"></span>**[SWS\_EM\_02331] Definition of API function ara::exec::FunctionGroup**

*Parameters (in):* other FunctionGroupState instance to be moved to a newly constructed object.

<span id="page-108-2"></span>**[SWS\_EM\_02330] Definition of API function ara::exec::FunctionGroup**

*Syntax:* [FunctionGroupState](#page-106-2) & operator= (const [FunctionGroupState](#page-106-2) &other) &

*Return value:* FunctionGroupState & reference to the object on which the copy assignment operator was invoked

109 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-109-0"></span>**8.2.3.5 FunctionGroupState::operator= (Move assignment operator)**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00153,](#page-20-15) [RS\\_AP\\_00145,](#page-20-13) [RS\\_AP\\_00151](#page-20-11)

*Syntax:* [FunctionGroupState](#page-106-2) & operator= [\(FunctionGroupState](#page-106-2) &&other) &

*Parameters (in):* other FunctionGroupState instance to move to this object.

*Return value:* FunctionGroupState & reference to the object on which the move assignment operator was invoked

<span id="page-109-2"></span>**[SWS\_EM\_02272] Definition of API function ara::exec::FunctionGroup**

110 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**State::operator=**

*Kind:* function

*Exception Safety:* exception safe

**State::~FunctionGroupState**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Thread Safety:* implementation defined *Description:* Move assignment operator.

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

noexcept;

<span id="page-109-1"></span>**8.2.3.6 FunctionGroupState::~FunctionGroupState**

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2) *Syntax:* ~FunctionGroupState () noexcept;

*Description:* Destructor of the FunctionGroupState instance.

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00134,](#page-19-2) [RS\\_AP\\_00145](#page-20-13)

d

c

d

c

<span id="page-109-3"></span>**[SWS\_EM\_02332] Definition of API function ara::exec::FunctionGroup**

<span id="page-110-0"></span>**8.2.3.7 FunctionGroupState::operator==**

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

**State::operator==**

**State::operator!=**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

<span id="page-110-1"></span>**8.2.3.8 FunctionGroupState::operator!=**

*Header file:* #include "ara/exec/function\_group\_state.h" *Scope:* [class ara::exec::FunctionGroupState](#page-106-2)

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

d

c

d

c

<span id="page-110-2"></span>**[SWS\_EM\_02273] Definition of API function ara::exec::FunctionGroup**

*Syntax:* bool operator== (const [FunctionGroupState](#page-106-2) &other) const noexcept; *Parameters (in):* other FunctionGroupState instance to compare this one with.

*Description:* eq operator to compare with other FunctionGroupState instance.

*Return value:* bool true in case both FunctionGroupStates are representing exactly the

<span id="page-110-3"></span>**[SWS\_EM\_02274] Definition of API function ara::exec::FunctionGroup**

*Syntax:* bool operator!= (const [FunctionGroupState](#page-106-2) &other) const noexcept; *Parameters (in):* other FunctionGroupState instance to compare this one with.

*Description:* uneq operator to compare with other FunctionGroupState instance.

*Return value:* bool false in case both FunctionGroupStates are representing exactly

111 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

same meta-model element, false otherwise.

the same meta-model element, true otherwise.

Class used to perform [Function Group](#page-12-11) state management operation needed during lifetime of a [Machine](#page-12-18). [State Management](#page-12-13) during its own lifetime will need to start and stop software, that is intended to run on a [Machine](#page-12-18) managed by it. This can be achieved by performing state transition of a [Function Group](#page-12-11) to which required software is assigned. Integrator will assign software to run in a particular state (of [Function Group](#page-12-11)) and [State Management](#page-12-13) can start it, by requesting [Execution](#page-12-0) [Management](#page-12-0) to perform state transition (of this [Function Group](#page-12-11)) to the mentioned state. [Execution Management](#page-12-0) will then start mentioned software and report transition result back to [State Management](#page-12-13). Please note that stopping software can be done in similar way (i.e. [Function Group](#page-12-11) state transition, to a state in which software

<span id="page-111-2"></span>**[SWS\_EM\_02275] Definition of API class ara::exec::StateClient** *Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00154,](#page-20-6) [RS\\_AP\\_00150](#page-20-10)

*Description:* StateClient is an interface of Execution Management that is used by State Management to

*Notes:* StateClient opens communication channel to Execution Management (e.g. POSIX FIFO). Each

112 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-111-0"></span>request transitions between Function Group States or to perform other related operations.

Process that intends to perform state management, should create an instance of this class and it should have rights to use it. To eventually implement the Named Constructor Idiom, the developer may either make the default constructor private or delete it and define a non-default

<span id="page-111-1"></span>**8.2.4 StateClient class**

is not configured to be run).

*Kind:* class

*Symbol:* StateClient

*Header file:* #include "ara/exec/state\_client.h" *Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec

*Syntax:* class StateClient final {...};

constructor.

d

c

changes its state unexpectedly to an Undefined Function Group State, i.e. without previous request by SetState(). The affected FunctionGroup and ExecutionError is provided as an argument to the callback in form of ExecutionErrorEvent Lifetime: it is expected that undefinedStateCallback remains callable, during entire lifetime of the StateClient instance. This is especially important if, undefinedStateCallback is bound to an instance of a class (e.g.

<span id="page-112-0"></span>**8.2.4.1 StateClient::StateClient**

*Kind:* function

*Exception Safety:* not exception safe *Thread Safety:* implementation defined

<span id="page-112-1"></span>**8.2.4.2 StateClient::Create**

*Kind:* function

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

d

*Errors:*

c

d

<span id="page-112-2"></span>**[SWS\_EM\_02561] Definition of API function ara::exec::StateClient::StateClient** *Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00114,](#page-19-8) [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_-](#page-19-11)

*Syntax:* StateClient (std::function< void(const [ara::exec::ExecutionErrorEvent](#page-95-4) &)> undefinedStateCallback) noexcept(false); *Parameters (in):* undefinedStateCallback callback to be invoked by StateClient library if a FunctionGroup

using std::bind).

InvalidArgument Given terminationHandler doesn't contain a callable function.

void(const [ara::exec::ExecutionErrorEvent](#page-95-4) &)> undefinedStateCallback)

Communication communication error occurred --

<span id="page-112-3"></span>**[SWS\_EM\_02276] Definition of API function ara::exec::StateClient::Create**

*Syntax:* static ara::core::Result< [StateClient](#page-111-0) > Create (std::function<

[AP\\_00139,](#page-19-13) [RS\\_AP\\_00144](#page-20-12)

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_-](#page-19-13)

5

113 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[AP\\_00121,](#page-19-11) [RS\\_AP\\_00151](#page-20-11)

ara::exec::ExecErrc::kNo --

ara::exec::ExecErrc::k

*Description:* Regular constructor for StateClient.

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

noexcept;

changes its state unexpectedly to an Undefined Function Group State, i.e. without previous request by SetState(). The affected FunctionGroup and ExecutionError is provided as an argument to the callback in form of ExecutionErrorEvent. Lifetime: it is expected that undefinedStateCallback remains callable, during entire lifetime of the StateClient instance. This is especially important if, undefinedStateCallback is bound to an instance of a class (e.g.

a result that contains either a StateClient object or an error.

4 *Parameters (in):* undefinedStateCallback callback to be invoked by StateClient library if a FunctionGroup

using std::bind).

InvalidArgument Given terminationHandler doesn't contain a callable function.

Communication communication error occurred --

<span id="page-113-1"></span>**[SWS\_EM\_02277] Definition of API function ara::exec::StateClient::~StateClient**

114 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Notes:* This named constructor may call a private constructor defined by the developer.

*Return value:* ara::core::Result< State

*Thread Safety:* implementation defined

<span id="page-113-0"></span>**8.2.4.3 StateClient::~StateClient**

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0) *Syntax:* ~StateClient () noexcept;

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined *Description:* noexcept destructor

*Exception Safety:* exception safe

*Errors:*

c

d

c

Client >

*Description:* Named constructor for StateClient.

ara::exec::ExecErrc::kNo --

*Upstream requirements:* [RS\\_AP\\_00134,](#page-19-2) [RS\\_AP\\_00145,](#page-20-13) [RS\\_EM\\_00101](#page-21-2)

ara::exec::ExecErrc::k

<span id="page-114-0"></span>**8.2.4.4 StateClient::StateClient (deleted Copy Constructor)**

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_EM\\_00103](#page-22-1)

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_EM\\_00103](#page-22-1)

*Description:* Suppress default copy assignment for StateClient.

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

*Syntax:* StateClient (const StateClient &)=delete; *Description:* Suppress default copy construction for StateClient.

<span id="page-114-1"></span>**8.2.4.5 StateClient::operator= (deleted Copy assignment operator)**

*Syntax:* [StateClient](#page-111-0) & operator= (const [StateClient](#page-111-0) &)=delete;

<span id="page-114-2"></span>**8.2.4.6 StateClient::StateClient (use of default move constructor)**

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_AP\\_00151,](#page-20-11) [RS\\_EM\\_00103](#page-22-1)

*Syntax:* StateClient (StateClient &&rval) noexcept;

<span id="page-114-4"></span>**[SWS\_EM\_02566] Definition of API function ara::exec::StateClient::StateClient**

5

115 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-114-5"></span>**[SWS\_EM\_02568] Definition of API function ara::exec::StateClient::operator=**

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

*Kind:* function

*Kind:* function

*Kind:* function

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

d

c

d

c

d

<span id="page-114-3"></span>**[SWS\_EM\_02565] Definition of API function ara::exec::StateClient::StateClient**

4

*Parameters (in):* rval reference to move

*Description:* Intentional use of default move constructor for StateClient.

<span id="page-115-0"></span>**8.2.4.7 StateClient::operator= (use of default move assignment)**

*Syntax:* [StateClient](#page-111-0) & operator= [\(StateClient](#page-111-0) &&rval) noexcept;

*Upstream requirements:* [RS\\_AP\\_00145,](#page-20-13) [RS\\_AP\\_00151,](#page-20-11) [RS\\_EM\\_00103](#page-22-1)

<span id="page-115-3"></span>**[SWS\_EM\_02567] Definition of API function ara::exec::StateClient::operator=**

<span id="page-115-2"></span>**[SWS\_EM\_02278] Definition of API function ara::exec::StateClient::SetState** *Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_-](#page-19-15)

*Syntax:* ara::core::Future< void > SetState (const [FunctionGroupState](#page-106-2) &state)

<span id="page-115-4"></span>5

116 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[AP\\_00138,](#page-19-15) [RS\\_AP\\_00128](#page-19-12)

*Exception Safety:* exception safe

*Kind:* function

*Exception Safety:* exception safe

<span id="page-115-1"></span>**8.2.4.8 StateClient::SetState**

*Kind:* function

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

const noexcept;

*Thread Safety:* implementation defined

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

*Parameters (in):* rval reference to move *Return value:* StateClient & the new reference

*Description:* Intentional use of default move assignment for StateClient.

c

d

c

d

*Thread Safety:* implementation defined

Function Group. Execution Management will perform state transition from the current state to the state identified by this

MachineFG) or the requested Function Group State is invalid (e.g.

if an integrity or authenticity check failed during state transition.

The given Function Group State couldn't be found in the Processed Manifest or Process does not have a mapping to the Function

4 *Parameters (in):* state representing meta-model definition of a state inside a specific

parameter. *Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it returns Exec

*Exception Safety:* exception safe

*Errors:*

c

it was requested.

*Thread Safety:* implementation defined

ara::exec::ExecErrc::k --

ara::exec::ExecErrc::k --

ara::exec::ExecErrc::kNo --

ara::exec::ExecErrc::k --

ara::exec::ExecErrc::k -- IntegrityOrAuthenticity CheckFailed

ara::exec::ExecErrc::k --

*Description:* Method to request state transition for a single Function Group.

ara::exec::ExecErrc::k InvalidMetaModel Identifier

This is enabled by the FunctionGroupState data-type.

ErrorDomain error.

a newer request

IPC link is down)

state transition.

Asynchronous nature of [ara::exec::StateClient::SetState](#page-115-4) makes the returned ara::core::Future dependable on lifetime of the instance from which it was received. It is expected that once state change request is received by [Execution](#page-12-0) [Management](#page-12-0), it will be processed independently of lifetime of the instance from which

Please note that the qualified short names representing FunctionGroups and FunctionGroupStates could be quite long. They can be replaced by implementation specific data types to speed up any checks that have to be performed by the SetState method.

117 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

--

OperationFailed if transition to the requested Function Group state failed

OperationCanceled if transition to the requested Function Group state was cancelled by

Communication if StateClient can't communicate with Execution Management (e.g.

InvalidTransition if transition to the requested state is prohibited (e.g. Off state for

UnexpectedTermination One of the processes terminated in an unexpected way during the

This method will request Execution Management to perform state transition and return immediately. Returned ara::core::Future can be used to determine result of requested transition.

does not exist anymore after a software update)

Group of the requested Function Group State.

<span id="page-117-0"></span>**8.2.4.9 StateClient::GetInitialMachineStateTransitionResult**

[AP\\_00128](#page-19-12)

const noexcept;

ara::exec::ExecErrc::k --

ara::exec::ExecErrc::k --

ara::exec::ExecErrc::kNo --

ara::exec::ExecErrc::k InvalidMetaModel Identifier

again).

[MachineStateTransitionResult](#page-117-2).

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

**chineStateTransitionResult**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

*Errors:*

c

<span id="page-117-1"></span>**[SWS\_EM\_02279] Definition of API function ara::exec::StateClient::GetInitialMa-**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00119,](#page-19-9) [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00138,](#page-19-15) [RS\\_-](#page-19-12)

*Syntax:* ara::core::Future< void > GetInitialMachineStateTransitionResult ()

*Return value:* ara::core::Future< void > void if requested transition is successful, otherwise it returns Exec

<span id="page-117-2"></span>ErrorDomain error.

OperationCanceled StateManagement may decide to cancel SWS\_EM\_01023

Machine update sequence.

OperationFailed if transition to the requested Function Group state failed

IPC link is down)

--

*Notes:* This method allows State Management to retrieve the result of a transition specified by SWS\_

Please note that concerns about returned ara::core::Future from [ara::exec::](#page-115-4) [StateClient::SetState](#page-115-4) apply for [ara::exec::StateClient::GetInitial-](#page-117-2)

118 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Description:* Method to retrieve result of Machine State initial transition to Startup state.

Communication if StateClient can't communicate with Execution Management (e.g.

EM\_01023 and SWS\_EM\_02241. Please note that this transition happens once per machine life cycle, thus the result delivered by this method shall not change (unless machine is started

Process does not have a mapping to MachineFG.

transition and start specific startup sequence. This could happen for number of reasons and one of them could be interrupted

<span id="page-118-0"></span>**8.2.4.10 StateClient::GetExecutionError**

*Header file:* #include "ara/exec/state\_client.h" *Scope:* [class ara::exec::StateClient](#page-111-0)

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

[AP\\_00139](#page-19-13)

*Parameters (in):* functionGroupState Function Group State of interest.

ara::exec::ExecErrc::k --

ara::exec::ExecErrc::kNo --

ara::exec::ExecErrc::k InvalidMetaModel Identifier

<span id="page-118-2"></span>**[SWS\_EM\_02543] Default value for ExecutionError**

[tion Management](#page-12-0) shall report the ExecutionError value 1.c

*Upstream requirements:* [RS\\_EM\\_00101](#page-21-2)

ara::exec::Execution ErrorEvent >

**Error**

*Errors:*

c

d

<span id="page-118-1"></span>**[SWS\_EM\_02542] Definition of API function ara::exec::StateClient::GetExecution**

*Upstream requirements:* [RS\\_EM\\_00101,](#page-21-2) [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_AP\\_00128,](#page-19-12) [RS\\_-](#page-19-13)

*Syntax:* ara::core::Result< [ara::exec::ExecutionErrorEvent](#page-95-4) > GetExecutionError

(const [ara::exec::FunctionGroupState](#page-106-2) &functionGroupState) noexcept;

OperationFailed The Function Group of the given Function Group State is not in an Undefined Function Group State.

Communication if StateClient can't communicate with Execution Management (e.g.

Group of the given Function Group State.

This function will return with error and will not return an ExecutionErrorEvent object, if the

IPC link is down)

--

*Description:* Returns the execution error which changed the Function Group of the given Function Group

dIn case of [Unexpected Termination](#page-11-5) or [Unexpected Self-termination](#page-11-4) of a [Modelled Process](#page-12-4) which does not have an [executionError](#page-135-5) configured, [Execu-](#page-12-0)

119 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Function Group is in a defined Function Group state again.

State to an Undefined Function Group State.

<span id="page-118-3"></span>The execution error which changed the Function Group of the given Function Group State to an Undefined Function Group State.

The given Function Group State couldn't be found in the Processed Manifest or Process does not have a mapping to the Function

uint32 NoUnit

uint8 [encoding UTF-8] NoUnit

uint32 NoUnit

<span id="page-119-0"></span>**8.3 Log and Trace Messages**

*Status:* DRAFT

*Dlt-Message* ProcessCreated

*MessageId* 0x80004001

*MessageType*

*Info*

c

d

d

<span id="page-119-1"></span>**[SWS\_EM\_02569] LogMessage ProcessCreated**

*Upstream requirements:* [RS\\_EM\\_00152,](#page-22-3) [RS\\_AP\\_00156](#page-20-16)

<span id="page-119-3"></span>created a process.

DLT\_TRACE\_VFB

process.

started.

*Status:* DRAFT

*Dlt-Message* ProcessKRunningReceived

process.

DLT\_TRACE\_VFB

processId OS specific PID which has been assigned to the

*MessageId* 0x80004002

*MessageType*

received\_k Running

*Info*

c

processId OS specific PID which has been assigned to the

processName Shortname of the Process element which has been

*Upstream requirements:* [RS\\_EM\\_00152,](#page-22-3) [RS\\_AP\\_00156](#page-20-16)

is\_created is created predefined text

<span id="page-119-2"></span>**[SWS\_EM\_02570] LogMessage ProcessKRunningReceived**

*Description* Message that is sent by the Execution Management right after the Execution Management successfully

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* Message that is sent by the Execution Management when the Execution Management received a k

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

120 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

received kRunning predefined text

<span id="page-119-4"></span>Running from ara::exec::ExecutionClient::ReportExecutionState.

uint32 NoUnit

uint32 NoUnit

<span id="page-120-0"></span>**[SWS\_EM\_02571] LogMessage ProcessTerminationRequest**

*Description* Message that is sent by the Execution Management when the Execution Management requested to

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* Message that is sent by the Execution Management when the Execution Management received an

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

121 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-120-3"></span>EXIT\_SUCCESS or an unexpected termination from the process.

is\_terminated is terminated predefined text

Execution Management requested to terminate predefined text

*Upstream requirements:* [RS\\_EM\\_00152,](#page-22-3) [RS\\_AP\\_00156](#page-20-16)

*Status:* DRAFT

*Dlt-Message* ProcessTerminationRequest

process.

*Status:* DRAFT

*Dlt-Message* ProcessTerminated

*MessageId* 0x80004004

*MessageType*

*Info*

c

*MessageId* 0x80004003

*MessageType*

execution\_ management\_ requested\_to\_ terminate

*Info*

c

d

<span id="page-120-2"></span>terminate a process.

DLT\_TRACE\_VFB

processId OS specific PID which has been assigned to the

<span id="page-120-1"></span>**[SWS\_EM\_02572] LogMessage ProcessTerminated**

*Upstream requirements:* [RS\\_EM\\_00152,](#page-22-3) [RS\\_AP\\_00156](#page-20-16)

DLT\_TRACE\_VFB

process.

processId OS specific PID which has been assigned to the

d

The [Execution Management](#page-12-0) cluster implements an error handling based on ara:: core::Result. The errors supported by the [Execution Management](#page-12-0) cluster are

*Upstream requirements:* [RS\\_AP\\_00130,](#page-19-1) [RS\\_AP\\_00122,](#page-19-5) [RS\\_AP\\_00127,](#page-19-16) [RS\\_AP\\_00154,](#page-20-6) [RS\\_-](#page-19-3)

*Syntax:* enum class ExecErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-121-7"></span><span id="page-121-6"></span>newer request

<span id="page-121-4"></span>reported on time

<span id="page-121-9"></span>occurred

Please note [Execution Management](#page-12-0) intentionally does not consider, a wrong meta model identifier passed to a function, as a violation. Violation handling as required by [\[RS\\_AP\\_00142\]](#page-20-17) leads to [Unexpected Termination](#page-11-5), which would be reported to and handled by [State Management](#page-12-13). Note that for APIs intended to be used by [State Management](#page-12-13) itself, this error handling strategy is not considered to contribute

122 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Description:* Defines an enumeration class for the Execution Management error codes.

kInvalidArgument= 16 Passed argument doesn't appear to be valid.

[AP\\_00125,](#page-19-3) [RS\\_AP\\_00142,](#page-20-17) [RS\\_AP\\_00129,](#page-19-4) [RS\\_AP\\_00149](#page-20-9)

<span id="page-121-0"></span>kNoCommunication= 3 Communication error occurred, e.g. request cannot be send or result cannot be retrieved

kOperationCanceled= 5 Transition to the requested Function Group state was canceled by a

kOperationFailed= 6 Requested operation could not be performed, e.g. Function Group

kInvalidTransition= 9 Invalid transition (e.g. Process attempted to report kRunning, when it was already in a Running Process State)

<span id="page-121-8"></span>requested Function Group state failed

<span id="page-121-10"></span>Wrong meta model identifier passed to a function

state transition cannot be finished because kRunning was not

Integrity or authenticity check for a Process to be spawned in the

Unexpected Termination during a Function Group State transition

<span id="page-121-1"></span>**8.4 Errors**

d

*Values:*

c

listed in Section [8.4.1.](#page-121-2)

*Kind:* enumeration

*Symbol:* ExecErrc

<span id="page-121-2"></span>**8.4.1 Execution Management error codes**

*Header file:* #include "ara/exec/exec\_error\_domain.h"

<span id="page-121-5"></span>kInvalidMetaModel Identifier= 4

kIntegrityOrAuthenticity CheckFailed= 14

kUnexpected Termination= 15

*Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-121-3"></span>**[SWS\_EM\_02281] Definition of API enum ara::exec::ExecErrc**

to robust system design ([State Management](#page-12-13) would be terminated by [\[RS\\_AP\\_-](#page-20-17) [00142\]](#page-20-17)). Therefore ara::exec APIs which are intended to be used by [State Manage](#page-12-13)[ment](#page-12-13) return [kInvalidMetaModelIdentifier](#page-121-5) instead, as this allows implementa-

If a [kNoCommunication](#page-121-10) occurs at [Execution Management](#page-12-0) or [State Manage](#page-12-13)[ment](#page-12-13) level (or communication between both), the system may need to enter an [Un](#page-12-27)[recoverable State](#page-12-27). The internal mechanisms can detect this issue in the moment that a communication attempt occurs. This is not the case for applications that are using the interface of the [ExecutionClient](#page-97-1) or [StateClient](#page-12-28) - they eventually get a communication error in the moment of the API use, i.e. possibly after the actual error occurrence. However, this is not problematic as the recovery options are limited from

*Upstream requirements:* [RS\\_AP\\_00130,](#page-19-1) [RS\\_AP\\_00122,](#page-19-5) [RS\\_AP\\_00127,](#page-19-16) [RS\\_AP\\_00154,](#page-20-6) [RS\\_-](#page-20-10)

*Syntax:* class ExecException final : public ara::core::Exception {...};

123 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Description:* Defines a class for exceptions to be thrown by the Execution Management.

<span id="page-122-1"></span>**[SWS\_EM\_02282] Definition of API class ara::exec::ExecException**

<span id="page-122-2"></span>[AP\\_00150,](#page-20-10) [RS\\_AP\\_00140](#page-20-7)

*Header file:* #include "ara/exec/exec\_error\_domain.h"

*Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec

tion of fallback strategies within [State Management](#page-12-13).

a client side viewpoint.

d

c

<span id="page-122-0"></span>**8.4.2 ExecException class**

*Kind:* class

*Symbol:* ExecException *Base class:* ara::core::Exception

<span id="page-123-0"></span>**8.4.2.1 ExecException::ExecException**

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Scope:* [class ara::exec::ExecException](#page-122-2)

*Parameters (in):* errorCode The error code.

**ception**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

<span id="page-123-1"></span>**8.4.3 GetExecErrorDomain function**

*Scope:* namespace ara::exec

*Return value:* const ara::core::Error

*Thread Safety:* implementation defined

*Exception Safety:* exception safe

*Header file:* #include "ara/exec/exec\_error\_domain.h"

Domain &

*Kind:* function

d

c

d

c

<span id="page-123-2"></span>**[SWS\_EM\_02283] Definition of API function ara::exec::ExecException::ExecEx-**

*Syntax:* explicit ExecException (ara::core::ErrorCode errorCode) noexcept;

<span id="page-123-3"></span>**[SWS\_EM\_02290] Definition of API function ara::exec::GetExecErrorDomain**

*Syntax:* const ara::core::ErrorDomain & GetExecErrorDomain () noexcept;

124 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-123-5"></span><span id="page-123-4"></span>Return a reference to the global ExecErrorDomain object.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_AP\\_00130](#page-19-1)

*Description:* Constructs a new ExecException object containing an error code.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00130,](#page-19-1) [RS\\_AP\\_00154](#page-20-6)

*Description:* Returns a reference to the global ExecErrorDomain object.

<span id="page-124-0"></span>**8.4.4 MakeErrorCode function**

*Kind:* function

*Exception Safety:* exception safe

<span id="page-124-1"></span>**8.4.5 ExecErrorDomain class**

*Kind:* class

*Thread Safety:* implementation defined

*Description:* Creates an instance of ErrorCode.

*Header file:* #include "ara/exec/exec\_error\_domain.h"

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

check the errors returned via ara::core::Result.

<span id="page-124-4"></span>[AP\\_00150](#page-20-10)

*Header file:* #include "ara/exec/exec\_error\_domain.h"

*Forwarding header file:* #include "ara/exec/exec\_fwd.h" *Scope:* namespace ara::exec *Symbol:* ExecErrorDomain *Base class:* ara::core::ErrorDomain

*Scope:* namespace ara::exec

d

c

d

c

<span id="page-124-2"></span>**[SWS\_EM\_02291] Definition of API function ara::exec::MakeErrorCode** *Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_AP\\_00130,](#page-19-1) [RS\\_AP\\_00154](#page-20-6)

*Syntax:* ara::core::ErrorCode MakeErrorCode [\(ara::exec::ExecErrc](#page-121-0) code,

<span id="page-124-5"></span>ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

The error handling requires an ara::core::ErrorDomain, which can be used to

*Upstream requirements:* [RS\\_AP\\_00130,](#page-19-1) [RS\\_AP\\_00122,](#page-19-5) [RS\\_AP\\_00127,](#page-19-16) [RS\\_AP\\_00154,](#page-20-6) [RS\\_-](#page-20-10)

*Syntax:* class ExecErrorDomain final : public ara::core::ErrorDomain {...};

125 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

*Unique ID:* As per [ara::exec::ExecErrorDomain](#page-124-4) in [SWS\_CORE\_90023] *Description:* Defines a class representing the Execution Management error domain.

<span id="page-124-3"></span>**[SWS\_EM\_02284] Definition of API class ara::exec::ExecErrorDomain**

<span id="page-125-0"></span>**8.4.5.1 ExecErrorDomain::ExecErrorDomain**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00130](#page-19-1)

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Scope:* [class ara::exec::ExecErrorDomain](#page-124-4) *Syntax:* ExecErrorDomain () noexcept;

*Description:* Constructs a new ExecErrorDomain object.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00130](#page-19-1)

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Scope:* [class ara::exec::ExecErrorDomain](#page-124-4)

*Return value:* const char \* "Exec".

<span id="page-125-5"></span>*Syntax:* const char \* Name () const noexcept override;

*Description:* Returns a string constant associated with ExecErrorDomain.

**ErrorDomain**

*Kind:* function

<span id="page-125-4"></span>*Exception Safety:* exception safe

*Thread Safety:* implementation defined

<span id="page-125-1"></span>**8.4.5.2 ExecErrorDomain::Name**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

c

d

c

<span id="page-125-2"></span>**[SWS\_EM\_02286] Definition of API function ara::exec::ExecErrorDomain::Exec**

<span id="page-125-3"></span>**[SWS\_EM\_02287] Definition of API function ara::exec::ExecErrorDomain::Name**

126 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-126-0"></span>**8.4.5.3 ExecErrorDomain::Message**

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Scope:* [class ara::exec::ExecErrorDomain](#page-124-4)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with errorCode.

<span id="page-126-1"></span>**8.4.5.4 ExecErrorDomain::ThrowAsException**

*Header file:* #include "ara/exec/exec\_error\_domain.h" *Scope:* [class ara::exec::ExecErrorDomain](#page-124-4)

*Parameters (in):* errorCode The error to throw.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_AP\\_00130](#page-19-1)

<span id="page-126-5"></span>noexcept(false) override;

**main::Message**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

c

d

c

**AsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* implementation defined

<span id="page-126-2"></span>**[SWS\_EM\_02288] Definition of API function ara::exec::ExecErrorDo-**

<span id="page-126-4"></span>*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-126-3"></span>**[SWS\_EM\_02289] Definition of API function ara::exec::ExecErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of ExecException from errorCode and throws it as a C++ exception. As

127 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

exceptions are disabled in the compiler toolchain.

per [SWS\_CORE\_10304], this function does not participate in overload resolution when C++

*Return value:* const char \* The message associated with the error code.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-19-10) [RS\\_AP\\_00121,](#page-19-11) [RS\\_AP\\_00130](#page-19-1)

This chapter lists all provided and required service interfaces of the [Execution Man-](#page-12-0)

128 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-127-0"></span>**9 Service Interfaces**

There are no service interfaces defined in this release.

[agement](#page-12-0).

<span id="page-128-0"></span>**A Mentioned Manifest Elements**

*Note* This meta-class represents an executable program.

*Attribute Type Mult. Kind Note*

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

[ExecutionState](#page-129-4) [ReportingBehavior](#page-129-4)

TraceSwitch Configuration

version StrongRevisionLabel String

*Class* **ExecutionDependency**

*Base ARObject*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Aggregated by* [StateDependentStartupConfig.](#page-136-1)[executionDependency](#page-136-0) *Attribute Type Mult. Kind Note*

aggregates the ExecutionDependency element can be started.

RootSwComponent Prototype

[Enum](#page-129-4)

ImplementationProps

implementation Props

minimumTimer Granularity

<span id="page-128-1"></span>reporting Behavior

rootSw Component Prototype

traceSwitch Configuration

directly in the scope of describing specific meta-model semantics.

<span id="page-128-2"></span>**Tags:** atp.recommendedPackage=Executables

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

*PackageableElement*, *[Referrable](#page-133-5)*, *UploadableDesignElement*, *UploadablePackageElement*

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

<span id="page-128-3"></span>**Table A.1: Executable**

*Note* This element defines a ProcessState in which a dependent process needs to be before the process that

<span id="page-128-4"></span>processState [ModeDeclaration](#page-130-0) 0..1 iref This represent the applicable modeDeclaration that

**Table A.2: ExecutionDependency**

129 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Ref

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

\* aggr Configuration of the MsgId based trace switch **Tags:** atp.Status=draft

represents an ProcessState.

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

**InstanceRef implemented by:** ModeInProcessInstance

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

0..1 ref This reference identifies the applicable function group for which the state change shall be executed.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

ExecutableInstanceRef

the function group state change.

**InstanceRef implemented by:** RPortPrototypeIn

of a given Machine with respect to the launching and

RPortPrototype 0..1 iref This reference identifies the applicable PortPrototype for

*Enumeration* **ExecutionStateReportingBehaviorEnum**

*Aggregated by* [Executable](#page-128-2)[.reportingBehavior](#page-128-1)

*Class* **FunctionGroupPortMapping**

**Tags:**

*Aggregated by* ARPackage.element

functionGroup [ModeDeclarationGroup](#page-131-0) [Prototype](#page-131-0)

atp.Status=draft

*Attribute Type Mult. Kind Note*

*Literal Description*

doesNotReport ExecutionState

reportsExecution

rPortPrototype InExecutable

default Application Timeout

*Class* **Machine**

<span id="page-129-0"></span>State

<span id="page-129-4"></span>the Execution Management

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

atp.recommendedPackage=FunctionGroupPortMappings

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Note* This enumeration provides options for controlling of how an Executable reports its execution state to

<span id="page-129-1"></span>The Executable shall not report its execution state to the Execution Management.

The Executable shall report its execution state to the Execution Management.

<span id="page-129-3"></span>**Table A.3: ExecutionStateReportingBehaviorEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::ExecutionManagement *Note* This class is used to associate a PortPrototype typed by a StateClientInterface with the actual function group to which the state changes communicated over the PortPrototype shall apply.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-133-5)*, *UploadableDeploymentElement*, *UploadablePackageElement*

process [Process](#page-131-2) 0..1 ref This reference identifies the Process of the state client

<span id="page-129-2"></span>**Table A.4: FunctionGroupPortMapping**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-133-5)*, *UploadableDeployment*

5

130 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

EnterExitTimeout 0..1 aggr This aggregation defines a default timeout in the context

termination of applications.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

*Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.recommendedPackage=Machines

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

variables that shall be added to the environment defined

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr Configuration of Adaptive Autosar module instances that

\* aggr Target-configuration of secure communication protocol configuration settings to crypto module entities.

**Tags:** atp.Splitkey=secureCommunication

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

**Tags:** atp.Splitkey=moduleInstantiation.shortName

generating the source code representation of this Mode

mode is active before any mode switches occurred.

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

4

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

processor Processor \* aggr This represents the collection of processors owned by the

<span id="page-130-0"></span>**Table A.5: Machine**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-130-1"></span>**Table A.6: ModeDeclaration**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

initialMode [ModeDeclaration](#page-130-0) 0..1 ref The initial mode of the ModeDeclarationGroup. This

5

131 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Declaration.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-133-5)*, *UploadableDesignElement*,

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

[TagWithOptionalValue](#page-136-3) \* aggr This aggregation represents the collection of environment

implementing.

enclosing machine.

**Stereotypes:** atpSplitable

Deployment.shortName

*Class* **Machine**

AdaptiveModule Instantiation

SecureCommunication

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-130-1)[modeDeclaration](#page-131-6)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

Deployment

<span id="page-130-3"></span>[TrustedPlatform](#page-137-5) [ExecutableLaunch](#page-137-5) [BehaviorEnum](#page-137-5)

*Class* **ModeDeclaration**

*[Referrable](#page-133-5)*

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

<span id="page-130-2"></span>environment Variable

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

Group) supported by a component

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

**Stereotypes:** isOfType

atp.Splitkey=modeDeclaration.shortName, mode

4

<span id="page-131-0"></span>**Table A.7: ModeDeclarationGroup**

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, BswModuleDescription.providedModeGroup, BswModuleDescription.required

<span id="page-131-1"></span>type [ModeDeclarationGroup](#page-130-1) 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-131-2"></span>**Table A.8: ModeDeclarationGroupPrototype**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-133-5)*

*Note* This meta-class provides information required to execute the referenced [Executable](#page-128-2).

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

<span id="page-131-5"></span>preMapping Boolean 0..1 attr This attribute describes whether the executable is

5

132 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

executable [Executable](#page-128-2) \* ref Reference to executable that is executed in the process.

<span id="page-131-6"></span>[ModeDeclaration](#page-130-0) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

ModeGroup, FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, [Process.](#page-131-2)[processStateMachine,](#page-132-6) StateManagementStateNotification.state

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-133-5)*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

<span id="page-131-3"></span>PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

*Class* **ModeDeclarationGroup**

*Class* **ModeDeclarationGroupPrototype**

Machine

*PackageElement*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class* **Process**

<span id="page-131-4"></span>functionCluster Affiliation

numberOf RestartAttempts

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

mode Declaration

This attribute is used to support the modeling of execution dependencies that utilize the condition of process state. Please note that the process states may not be modeled arbitrarily at any stage of the AUTOSAR workflow because the supported states are standardized in the context of the SWS Execution Management [\[17\]](#page-14-3).

0..1 aggr Set of Process States that are defined for the process.

processed by the executable software.

0..1 ref This reference represents the identification of the

ProcessToMachineMapping.

ProcessToMachineMapping.

the mapped process shall not be executing.

the mapped process shall be executing.

0..1 ref This supports the optional case that the process represents a platform module.

Mapping that owns the reference.

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

\* aggr Applicable startup configurations.

4

<span id="page-132-1"></span>**Table A.9: Process**

*Note* This meta-class has the ability to define command line arguments for processing by the Main function.

<span id="page-132-2"></span>argument String 0..1 attr This represents one command-line argument to be

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

<span id="page-132-3"></span>**Table A.10: ProcessArgument**

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

machine [Machine](#page-129-2) 0..1 ref This reference identifies the Machine in the context of the

process [Process](#page-131-2) 0..1 ref This reference identifies the Process in the context of the

<span id="page-132-5"></span>shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-132-4"></span>shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

**Table A.11: ProcessToMachineMapping**

133 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

*Class* **Process**

[ModeDeclarationGroup](#page-131-0)

[StateDependentStartup](#page-136-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

of further properties, e.g. timeouts. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-133-5) Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

MachineDesignMapping

NonOsModule Instantiation

[Prototype](#page-131-0)

<span id="page-132-0"></span>[Config](#page-136-1)

*Aggregated by* [StartupConfig.](#page-135-2)[processArgument](#page-135-3)

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

nonOsModule Instantiation

persistency CentralStorage

URI

*Class* **ProcessArgument**

*Base ARObject*

<span id="page-132-6"></span>processState Machine

stateDependent StartupConfig

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

**Stereotypes:** atpSplitable

capacity on the machine.

**Tags:** atp.Splitkey=memoryUsage.shortName

*Class Referrable* (abstract)

*Class* **ResourceConsumption**

*Class* **ResourceGroup**

Implementation

*Aggregated by* OsModuleInstantiation.resourceGroup

*Base ARObject*

shortName Fragment

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-133-5)*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-133-5)*

<span id="page-133-2"></span>memUsage PositiveInteger 0..1 attr Memory limit in bytes.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-133-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-133-5"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-133-6"></span>**Table A.12: Referrable**

*Aggregated by* EcuResourceEstimation.bswResourceEstimation, EcuResourceEstimation.rteResourceEstimation,

memoryUsage MemoryUsage \* aggr Collection of the memory allocated by the owner.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

<span id="page-133-0"></span>**Table A.13: ResourceConsumption**

*Note* This meta-class represents a resource group that limits the resource usage of a collection of processes.

**Table A.14: ResourceGroup**

134 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-133-3"></span>cpuUsage PositiveInteger 0..1 attr CPU resource limit in percentage of the total CPU

<span id="page-133-4"></span>*Implementation*.resourceConsumption, [StateDependentStartupConfig.](#page-136-1)[resourceConsumption](#page-136-7)

contained in the enclosing SoftwareCluster. Please note that the value of these checksums is only applicable at

**Tags:** atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

> **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=conflictsTo

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=containedARElement

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

0..1 ref This reference identifies the applicable SoftwareCluster

0..1 attr This attribute controls the behavior of the SoftwareCluster

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

DiagnosticDeploymentProps that are applicable for the

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Deployment Props

installation Behavior

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-131-0)

DependencyFormula

UploadablePackage

DependencyFormula

SoftwareCluster DiagnosticDeployment

SoftwareCluster InstallationBehavior

Props

Enum

Element

dependsOn SoftwareCluster

[Prototype](#page-131-0)

conflictsTo SoftwareCluster

**Tags:** atp.recommendedPackage=SoftwareClusters

<span id="page-134-0"></span>shall contain all software and configuration for a given purpose.

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

ArtifactChecksum \* aggr This aggregation carries the checksums for artifacts

the time of configuration. **Stereotypes:** atpSplitable

Checksum.uri

allowed to use it

ARElement \* ref This reference represents the collection of model

FibexElement \* ref This allows for referencing FibexElements that need to be

[Process](#page-131-2) \* ref This reference represent the processes contained in the

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

5

135 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

enclosing SoftwareCluster.

**Stereotypes:** atpUriDef

in terms of installation.

referencing SoftwareCluster.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-133-5)*, *UploadableDeploymentElement*, *UploadablePackageElement*

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

4

license Documentation \* ref This attribute allows for the inclusion of the full text of a

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-135-2"></span>**Table A.15: SoftwareCluster**

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-133-5)*, *UploadableDeploymentElement*, *UploadablePackageElement*

executionError ProcessExecutionError 0..1 ref this reference is used to identify the applicable execution

respective license.

the SoftwareCluster. **Stereotypes:** atpSplitable

AUTOSAR vendor list.

0..1 attr This attribute can be used to describe a version

vendor's signature.

[TagWithOptionalValue](#page-136-3) \* aggr This aggregation represents the collection of environment

error

[ProcessArgument](#page-132-1) \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

5

136 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-135-5"></span>Boolean 0..1 attr This attribute defines if Process is permitted to create

environment prior to launch.

Processes that it creates).

0..1 attr This attribute defines the termination behavior of the

StartupConfig.

application itself.

Process.

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

the creation of multiple paragraphs of test.

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

variables that shall be added to the respective Process's

child Processes. When setting this parameter to true two things should be kept in mind: 1) safety and security implication of this configuration, 2) the fact that Process will assume management responsibilities for child Processes (i.e. it will be responsible for terminating

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

*Class* **SoftwareCluster**

AdaptiveModule Instantiation

CryptoService Certificate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

[TerminationBehavior](#page-137-6)

[Enum](#page-137-6)

*Note* This meta-class represents a reusable startup configuration for processes.. **Tags:** atp.recommendedPackage=StartupConfigs

version StrongRevisionLabel String

*Class* **StartupConfig**

*Aggregated by* ARPackage.element

module Instantiation

vendor Signature

<span id="page-135-4"></span>environment Variable

<span id="page-135-1"></span>permissionTo CreateChild Process

<span id="page-135-3"></span>process Argument (ordered)

<span id="page-135-6"></span>scheduling Policy

<span id="page-135-7"></span>scheduling Priority

<span id="page-135-0"></span>termination Behavior

launching and terminating the process depending on the

referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

**InstanceRef implemented by:** FunctionGroupStateIn

consumption boundaries on a per-process-startup-config

where TagWithOptionalValue is aggregated as splitable. If multiple aggregations define the same value of attribute key then the order in which the value collection is merged might be significant. As an example consider the modeling of the \$PATH environment variable by means of a meta class TagWithOptionalValue. The sequenceOffset describes the relative position of each contribution in the concatenated value. The contributions are sorted in

the referencing process is started.

FunctionGroupSetInstanceRef

4

<span id="page-136-6"></span>timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-136-1"></span>**Table A.16: StartupConfig**

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

<span id="page-136-0"></span>[ExecutionDependency](#page-128-3) \* aggr This attribute defines that all processes that are

[ModeDeclaration](#page-130-0) \* iref This represent the applicable functionGroupMode.

<span id="page-136-7"></span>[ResourceConsumption](#page-133-6) 0..1 aggr This aggregation provides the ability to define resource

basis.

parameters.

Instance.capabilityRecord, RequiredSomeipServiceInstance.capabilityRecord, SdClientConfig.capability

increasing integer order.

resourceGroup [ResourceGroup](#page-133-0) 0..1 ref Reference to an applicable resource group.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWithOptionalValue

<span id="page-136-2"></span>startupConfig [StartupConfig](#page-135-2) 0..1 ref Reference to a reusable startup configuration with startup

<span id="page-136-3"></span>**Table A.17: StateDependentStartupConfig**

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary information that is attached to a model element. Please note that keys without a value are allowed.

*Aggregated by AbstractServiceInstance*.capabilityRecord, [Machine.](#page-129-2)[environmentVariable,](#page-130-2) ProvidedSomeipService

Record, SdServerConfig.capabilityRecord, [StartupConfig.](#page-135-2)[environmentVariable](#page-135-4)

sequenceOffset Integer 0..1 attr The sequenceOffset attribute supports the use case

**Table A.18: TagWithOptionalValue**

137 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-136-4"></span>value String 0..1 attr Defines the corresponding value.

StartupConfig.

*Class* **StartupConfig**

*Class* **StateDependentStartupConfig**

*Aggregated by* [Process](#page-131-2)[.stateDependentStartupConfig](#page-132-0)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

key String 0..1 attr Defines a key.

states.

*Class* **TagWithOptionalValue**

*Base ARObject*

*Base ARObject*

execution Dependency

<span id="page-136-5"></span>functionGroup State

resource Consumption

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Enumeration* **TerminationBehaviorEnum**

*Literal Description*

*Literal Description*

noTrustedPlatform

<span id="page-137-4"></span>Support

<span id="page-137-1"></span>processIsNotSelf Terminating

<span id="page-137-0"></span>processIsSelf Terminating

*Aggregated by* [StartupConfig](#page-135-2)[.terminationBehavior](#page-135-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

<span id="page-137-3"></span>**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=0

<span id="page-137-2"></span>strictMode An Executable shall not launch if the corresponding authentication fails.

*Enumeration* **TrustedPlatformExecutableLaunchBehaviorEnum**

to launch an Executable. *Aggregated by* [Machine](#page-129-2)[.trustedPlatformExecutableLaunchBehavior](#page-130-3)

*Note* This enumeration provides options for controlling of how a Process terminates.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

monitorMode An Executable shall always launch, even if the corresponding authentication fails

<span id="page-137-6"></span>The Process terminates only on request from Execution Management.

The Process is allowed to terminate without request from Execution Management.

<span id="page-137-5"></span>**Table A.19: TerminationBehaviorEnum**

*Note* This enumeration provides options for controlling the behavior of how authentication affects the ability

This value shall be used if there is no TrustedPlatform support on the Machine

**Table A.20: TrustedPlatformExecutableLaunchBehaviorEnum**

138 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-138-0"></span>**B Platform Extension Interfaces (normative)**

This functional cluster does not specify any Platform Extension Interfaces.

139 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-139-0"></span>**C Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R24-11**

<span id="page-139-2"></span>**C.1.1 Added Specification Items in R24-11**

[\[SWS\\_EM\\_02584\]](#page-74-0) SetState access control [\[SWS\\_EM\\_02585\]](#page-74-1) Single StateClient instance

[\[SWS\\_EM\\_02582\]](#page-31-2) Single instance of ExecutionClient

<span id="page-139-3"></span>**C.1.2 Changed Specification Items in R24-11**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[\[SWS\\_EM\\_01033\]](#page-60-0) process start-up configuration [\[SWS\\_EM\\_01050\]](#page-39-0) Start Dependent processes [\[SWS\\_EM\\_01051\]](#page-39-1) Termination of processes

[\[SWS\\_EM\\_01055\]](#page-31-1) Initiation of process termination

[\[SWS\\_EM\\_01066\]](#page-68-0) State transition - start behavior

[\[SWS\\_EM\\_01060\]](#page-67-0) State transition - termination behavior

[\[SWS\\_EM\\_01065\]](#page-67-1) State transition - process termination timeout monitoring

5

140 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01002\]](#page-34-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-34-2) Starting Process State [\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority

[\[SWS\\_EM\\_02583\]](#page-55-3) Machine State Startup transition result access

**Number Heading**

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-46-2) Startup order

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-139-1"></span>**C.1 Traceable item history of this document according to**

[\[SWS\\_EM\\_02586\]](#page-102-3) Definition of API function ara::exec::FunctionGroup::FunctionGroup

**Table C.1: Added Specification Items in R24-11**

4

[\[SWS\\_EM\\_01211\]](#page-36-1) Report "initiating process termination" event to Platform Health Management

[\[SWS\\_EM\\_01210\]](#page-35-3) Report "kRunning received event" to Platform Health Management

[\[SWS\\_EM\\_01212\]](#page-36-2) Report "process terminated" event to Platform Health Management

[\[SWS\\_EM\\_02002\]](#page-98-3) Definition of API function ara::exec::ExecutionClient::~ExecutionClient [\[SWS\\_EM\\_02003\]](#page-101-2) Definition of API function ara::exec::ExecutionClient::ReportExecutionState

Behavior after termination of all processes managed by Execution

[\[SWS\\_EM\\_01404\]](#page-35-2) Terminating Process State after Termination Request [\[SWS\\_EM\\_02000\]](#page-94-5) Definition of API enum ara::exec::ExecutionState

[\[SWS\\_EM\\_02032\]](#page-86-0) Behavior on entry to the Unrecoverable State [\[SWS\\_EM\\_02033\]](#page-86-1) Behavior after execution of the pre-cleanup action

Management

[\[SWS\\_EM\\_02106\]](#page-81-1) ResourceGroup assignment [\[SWS\\_EM\\_02108\]](#page-81-2) Maximum memory usage [\[SWS\\_EM\\_02109\]](#page-82-0) process pre-mapping

[\[SWS\\_EM\\_02250\]](#page-54-1) Machine State Startup

[\[SWS\\_EM\\_02243\]](#page-33-1) Handling Execution State Running

[\[SWS\\_EM\\_02251\]](#page-67-2) State transition - restart behavior

State

[\[SWS\\_EM\\_02245\]](#page-71-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-45-1) process specific Environment Variables [\[SWS\\_EM\\_02247\]](#page-45-2) Machine specific Environment Variables

[\[SWS\\_EM\\_02253\]](#page-68-1) State transition - process start-up timeout monitoring [\[SWS\\_EM\\_02255\]](#page-67-3) State transition - process termination timeout reaction [\[SWS\\_EM\\_02258\]](#page-67-4) State transition - process termination timeout reporting [\[SWS\\_EM\\_02259\]](#page-69-0) State transition - process start-up timeout reporting [\[SWS\\_EM\\_02260\]](#page-68-2) State transition - process start-up timeout reaction [\[SWS\\_EM\\_02263\]](#page-101-3) Definition of API class ara::exec::FunctionGroup

[\[SWS\\_EM\\_02269\]](#page-106-3) Definition of API class ara::exec::FunctionGroupState

[\[SWS\\_EM\\_02266\]](#page-105-2) Definition of API function ara::exec::FunctionGroup::~FunctionGroup [\[SWS\\_EM\\_02267\]](#page-105-3) Definition of API function ara::exec::FunctionGroup::operator== [\[SWS\\_EM\\_02268\]](#page-106-4) Definition of API function ara::exec::FunctionGroup::operator!=

[\[SWS\\_EM\\_02273\]](#page-110-2) Definition of API function ara::exec::FunctionGroupState::operator==

5

141 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Definition of API function ara::exec::FunctionGroupState::~FunctionGroup

[\[SWS\\_EM\\_02102\]](#page-77-1) Memory control [\[SWS\\_EM\\_02103\]](#page-77-2) CPU usage control

[\[SWS\\_EM\\_02104\]](#page-78-3) Core affinity

**Number Heading**

[\[SWS\\_EM\\_02034\]](#page-86-2)

[\[SWS\\_EM\\_02272\]](#page-109-2)

[\[SWS\\_EM\\_01078\]](#page-45-4) Process Argument strings

[\[SWS\\_EM\\_01314\]](#page-32-2) Default value for terminationBehavior [\[SWS\\_EM\\_01401\]](#page-30-3) ExecutionClient usage restriction

4

Definition of API function ara::exec::StateClient::GetInitialMachineState

Request of a state transition to a state that the Function Group is already in

Request of a state transition different to the state that the Function Group is

Unexpected Termination of processes configured for the Requested State

Definition of API function ara::exec::FunctionGroupState::FunctionGroup

Definition of API function ara::exec::FunctionGroupState::FunctionGroup

Unexpected Termination of a process not configured for the Requested State

[\[SWS\\_EM\\_02274\]](#page-110-3) Definition of API function ara::exec::FunctionGroupState::operator!=

[\[SWS\\_EM\\_02283\]](#page-123-2) Definition of API function ara::exec::ExecException::ExecException

[\[SWS\\_EM\\_02287\]](#page-125-3) Definition of API function ara::exec::ExecErrorDomain::Name [\[SWS\\_EM\\_02288\]](#page-126-2) Definition of API function ara::exec::ExecErrorDomain::Message

[\[SWS\\_EM\\_02290\]](#page-123-3) Definition of API function ara::exec::GetExecErrorDomain [\[SWS\\_EM\\_02291\]](#page-124-2) Definition of API function ara::exec::MakeErrorCode

[\[SWS\\_EM\\_02286\]](#page-125-2) Definition of API function ara::exec::ExecErrorDomain::ExecErrorDomain

[\[SWS\\_EM\\_02289\]](#page-126-3) Definition of API function ara::exec::ExecErrorDomain::ThrowAsException

[\[SWS\\_EM\\_02303\]](#page-88-1) Integrity and Authenticity of processed Execution Manifest configurations

[\[SWS\\_EM\\_02310\]](#page-69-2) State transition - process termination after start-up timeout reaction

during a Function Group State transition

during a Function Group State transition [\[SWS\\_EM\\_02321\]](#page-102-4) Definition of API function ara::exec::FunctionGroup::FunctionGroup [\[SWS\\_EM\\_02322\]](#page-103-2) Definition of API function ara::exec::FunctionGroup::FunctionGroup

[\[SWS\\_EM\\_02327\]](#page-104-2) Definition of API function ara::exec::FunctionGroup::operator= [\[SWS\\_EM\\_02328\]](#page-103-3) Definition of API function ara::exec::FunctionGroup::FunctionGroup

5

142 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02276\]](#page-112-3) Definition of API function ara::exec::StateClient::Create

TransitionResult [\[SWS\\_EM\\_02281\]](#page-121-3) Definition of API enum ara::exec::ExecErrc [\[SWS\\_EM\\_02282\]](#page-122-1) Definition of API class ara::exec::ExecException

transition to

already in transition to [\[SWS\\_EM\\_02301\]](#page-87-4) Integrity and Authenticity of each [Executable](#page-12-6) [\[SWS\\_EM\\_02302\]](#page-88-0) Integrity and Authenticity of shared objects

[\[SWS\\_EM\\_02308\]](#page-91-1) Strict Mode - Service Instance manifests

[\[SWS\\_EM\\_02297\]](#page-73-0) StateClient usage restriction

[\[SWS\\_EM\\_02306\]](#page-90-0) Launch Behavior Validation [\[SWS\\_EM\\_02307\]](#page-91-0) Strict Mode - Execution manifest

[\[SWS\\_EM\\_02309\]](#page-91-2) Strict Mode - Executables

State

State

[\[SWS\\_EM\\_02284\]](#page-124-3) Definition of API class ara::exec::ExecErrorDomain

[\[SWS\\_EM\\_02277\]](#page-113-1) Definition of API function ara::exec::StateClient::~StateClient [\[SWS\\_EM\\_02278\]](#page-115-2) Definition of API function ara::exec::StateClient::SetState

**Number Heading**

[\[SWS\\_EM\\_02279\]](#page-117-1)

[\[SWS\\_EM\\_02296\]](#page-63-0)

[\[SWS\\_EM\\_02298\]](#page-63-1)

[\[SWS\\_EM\\_02315\]](#page-72-1)

[\[SWS\\_EM\\_02316\]](#page-73-1)

[\[SWS\\_EM\\_02324\]](#page-107-3)

[\[SWS\\_EM\\_02325\]](#page-107-2)

4

Definition of API function ara::exec::FunctionGroupState::FunctionGroup

[\[SWS\\_EM\\_02329\]](#page-104-3) Definition of API function ara::exec::FunctionGroup::operator= [\[SWS\\_EM\\_02330\]](#page-108-2) Definition of API function ara::exec::FunctionGroupState::operator=

[\[SWS\\_EM\\_02400\]](#page-92-1) Properties of IAM-configuration assigned to processes

[\[SWS\\_EM\\_02552\]](#page-69-3) State transition - integrity or authenticity check failed

[\[SWS\\_EM\\_02559\]](#page-27-1) Restriction of process creation right for processes

[\[SWS\\_EM\\_02557\]](#page-96-4) Initialization and deinitialization of Execution Management API [\[SWS\\_EM\\_02558\]](#page-27-2) Default value for permissionToCreateChildProcess attribute

[\[SWS\\_EM\\_02561\]](#page-112-2) Definition of API function ara::exec::StateClient::StateClient [\[SWS\\_EM\\_02562\]](#page-98-2) Definition of API function ara::exec::ExecutionClient::Create

[\[SWS\\_EM\\_02560\]](#page-97-2) Definition of API function ara::exec::ExecutionClient::ExecutionClient

[\[SWS\\_EM\\_02563\]](#page-99-2) Definition of API function ara::exec::ExecutionClient::ExecutionClient

[\[SWS\\_EM\\_02564\]](#page-99-3) Definition of API function ara::exec::ExecutionClient::operator= [\[SWS\\_EM\\_02565\]](#page-114-3) Definition of API function ara::exec::StateClient::StateClient [\[SWS\\_EM\\_02566\]](#page-114-4) Definition of API function ara::exec::StateClient::StateClient [\[SWS\\_EM\\_02567\]](#page-115-3) Definition of API function ara::exec::StateClient::operator= [\[SWS\\_EM\\_02568\]](#page-114-5) Definition of API function ara::exec::StateClient::operator=

[\[SWS\\_EM\\_02555\]](#page-55-2) Failure in Machine State Startup transition

[\[SWS\\_EM\\_02541\]](#page-94-4) Definition of API type ara::exec::ExecutionError

[\[SWS\\_EM\\_02332\]](#page-109-3) Definition of API function ara::exec::FunctionGroupState::operator=

[\[SWS\\_EM\\_02542\]](#page-118-1) Definition of API function ara::exec::StateClient::GetExecutionError

[\[SWS\\_EM\\_02545\]](#page-95-3) Definition of API variable ara::exec::ExecutionErrorEvent::executionError [\[SWS\\_EM\\_02546\]](#page-96-3) Definition of API variable ara::exec::ExecutionErrorEvent::functionGroup

**Number Heading**

State

[\[SWS\\_EM\\_02543\]](#page-118-2) Default value for ExecutionError

[\[SWS\\_EM\\_02549\]](#page-57-1) MachineFG.Off handling

[\[SWS\\_EM\\_02569\]](#page-119-1) LogMessage ProcessCreated

[\[SWS\\_EM\\_02572\]](#page-120-1) LogMessage ProcessTerminated

[\[SWS\\_EM\\_02577\]](#page-32-3) Call of Termination Handler

[\[SWS\\_EM\\_02570\]](#page-119-2) LogMessage ProcessKRunningReceived [\[SWS\\_EM\\_02571\]](#page-120-0) LogMessage ProcessTerminationRequest

[\[SWS\\_EM\\_02573\]](#page-36-3) State Transition logging – process created

[\[SWS\\_EM\\_02576\]](#page-37-4) State Transition logging – process terminated

[\[SWS\\_EM\\_02578\]](#page-43-1) Initial signal mask for Reporting Process [\[SWS\\_EM\\_02579\]](#page-44-3) Initial signal mask for Non-Reporting process

[\[SWS\\_EM\\_02574\]](#page-37-2) State Transition logging – process kRunning received [\[SWS\\_EM\\_02575\]](#page-37-3) State Transition logging – process termination request

[\[SWS\\_EM\\_02580\]](#page-100-2) Definition of API function ara::exec::ExecutionClient::ExecutionClient

5

143 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02331\]](#page-108-3)

4

**Table C.2: Changed Specification Items in R24-11**

[\[SWS\\_EM\\_02581\]](#page-100-3) Definition of API function ara::exec::ExecutionClient::operator=

[SWS\_EM\_01030] Restriction of process creation right for processes

**Number Heading**

**Number Heading**

<span id="page-143-0"></span>**C.1.3 Deleted Specification Items in R24-11**

[SWS\_EM\_01107] Function Group configuration

[SWS\_EM\_01306] processing Container Objects

[SWS\_EM\_01313] Next Activation Time Unknown

[SWS\_EM\_01322] Calculation of the next cycle

[SWS\_EM\_01327] Return of the wait point API [SWS\_EM\_01328] Immediate return from wait point

[SWS\_EM\_01353] Event-triggered Cycle Activation

[SWS\_EM\_01351] Execution Cycle Time [SWS\_EM\_01352] Execution Cycle Timeout

[SWS\_EM\_01323] Total kRun loop count [SWS\_EM\_01324] Infinite kRun loop

[SWS\_EM\_01320] Number of DeterministicClients

[SWS\_EM\_01325] Synchronization Request Message [SWS\_EM\_01326] Synchronization Response Message

[SWS\_EM\_01321] Minimum number of required synchronization requests

[SWS\_EM\_02201] Definition of API enum ara::exec::ActivationReturnType

[SWS\_EM\_02210] Definition of API class ara::exec::DeterministicClient

[SWS\_EM\_02203] Definition of API type ara::exec::DeterministicClient::TimeStamp

[SWS\_EM\_02211] Definition of API function ara::exec::DeterministicClient::DeterministicClient [SWS\_EM\_02215] Definition of API function ara::exec::DeterministicClient::~DeterministicClient 5

144 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01311] Activation Time Unknown [SWS\_EM\_01312] Get Next Activation Time

[SWS\_EM\_01303] Cyclic Execution Control Sequence

[SWS\_EM\_01302] Cyclic Execution Control

[SWS\_EM\_01304] Service Modification

[SWS\_EM\_01310] Get Activation Time

[SWS\_EM\_01305] Worker Pool

[SWS\_EM\_01013] Function Group State

[SWS\_EM\_01301] Cyclic Execution

4

ara::exec::DeterministicClient::GetNextActivationTime

[SWS\_EM\_02254] Misconfigured process - assigned to more than one Function Group

[Group State](#page-12-14) transition

[Group State](#page-12-14) transition

[SWS\_EM\_02510] Definition of API class ara::exec::WorkerRunnable

[SWS\_EM\_02323] Definition of API function ara::exec::FunctionGroup::Create [SWS\_EM\_02326] Definition of API function ara::exec::FunctionGroupState::Create

[SWS\_EM\_02313] [Unexpected Termination](#page-11-5) of starting [Processes](#page-12-16) during [Function](#page-12-14)

[SWS\_EM\_02511] Definition of API function ara::exec::WorkerRunnable::WorkerRunnable [SWS\_EM\_02512] Definition of API function ara::exec::WorkerRunnable::~WorkerRunnable [SWS\_EM\_02513] Definition of API function ara::exec::WorkerRunnable::WorkerRunnable [SWS\_EM\_02514] Definition of API function ara::exec::WorkerRunnable::WorkerRunnable

[SWS\_EM\_02515] Definition of API function ara::exec::WorkerRunnable::operator=

[SWS\_EM\_02531] Definition of API function ara::exec::WorkerThread::WorkerThread [SWS\_EM\_02532] Definition of API function ara::exec::WorkerThread::~WorkerThread [SWS\_EM\_02533] Definition of API function ara::exec::WorkerThread::WorkerThread [SWS\_EM\_02534] Definition of API function ara::exec::WorkerThread::WorkerThread [SWS\_EM\_02535] Definition of API function ara::exec::WorkerThread::operator= [SWS\_EM\_02540] Definition of API function ara::exec::WorkerThread::GetRandom

**Table C.3: Deleted Specification Items in R24-11**

145 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_02520] Definition of API function ara::exec::WorkerRunnable::Run

[SWS\_EM\_02530] Definition of API class ara::exec::WorkerThread

[SWS\_EM\_02550] Execution Cycle Termination [SWS\_EM\_02551] Missing DeterministicClient

[SWS\_EM\_02314] [Unexpected Termination](#page-11-5) of terminating [Processes](#page-12-16) during [Function](#page-12-14)

[SWS\_EM\_02217] Definition of API function ara::exec::DeterministicClient::WaitForActivation [SWS\_EM\_02221] Definition of API function ara::exec::DeterministicClient::RunWorkerPool [SWS\_EM\_02225] Definition of API function ara::exec::DeterministicClient::GetRandom [SWS\_EM\_02226] Definition of API function ara::exec::DeterministicClient::SetRandomSeed [SWS\_EM\_02231] Definition of API function ara::exec::DeterministicClient::GetActivationTime

**Number Heading**

[SWS\_EM\_02292]

[SWS\_EM\_02236] Definition of API function

Function Group shall be controlled by a single State Management process

**Table C.4: Added Constraints in R24-11**

Modeling execution dependency for the Terminated state

Definition of process state in the context of the Execution Dependency

**Table C.5: Changed Constraints in R24-11**

146 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-145-0"></span>**C.1.4 Added Constraints in R24-11**

<span id="page-145-1"></span>**C.1.5 Changed Constraints in R24-11**

Mandatory states

Ability to shut down

Ability to restart

<span id="page-145-2"></span>**C.1.6 Deleted Constraints in R24-11**

Scope of machine Function Group

**Number Heading**

**Number Heading**

[\[SWS\\_EM\\_-](#page-74-2) [CONSTR\\_-](#page-74-2) [02560\]](#page-74-2)

[\[SWS\\_EM\\_-](#page-39-2) [CONSTR\\_-](#page-39-2) [00001\]](#page-39-2)

[\[SWS\\_EM\\_-](#page-38-0) [CONSTR\\_-](#page-38-0) [01744\]](#page-38-0)

[\[SWS\\_EM\\_-](#page-49-3) [CONSTR\\_-](#page-49-3) [02556\]](#page-49-3)

[\[SWS\\_EM\\_-](#page-50-1) [CONSTR\\_-](#page-50-1) [02557\]](#page-50-1)

[\[SWS\\_EM\\_-](#page-57-2) [CONSTR\\_-](#page-57-2) [02558\]](#page-57-2)

[\[SWS\\_EM\\_-](#page-57-3) [CONSTR\\_-](#page-57-3) [02559\]](#page-57-3)

none

<span id="page-146-0"></span>**C.2 Traceable item history of this document according to**

[SWS\_EM\_02511] Definition of API function ara::exec::WorkerRunnable::WorkerRunnable [SWS\_EM\_02512] Definition of API function ara::exec::WorkerRunnable::~WorkerRunnable [SWS\_EM\_02513] Definition of API function ara::exec::WorkerRunnable::WorkerRunnable [SWS\_EM\_02514] Definition of API function ara::exec::WorkerRunnable::WorkerRunnable

[SWS\_EM\_02515] Definition of API function ara::exec::WorkerRunnable::operator= [SWS\_EM\_02533] Definition of API function ara::exec::WorkerThread::WorkerThread [SWS\_EM\_02534] Definition of API function ara::exec::WorkerThread::WorkerThread [SWS\_EM\_02535] Definition of API function ara::exec::WorkerThread::operator=

[\[SWS\\_EM\\_02558\]](#page-27-2) Default value for permissionToCreateChildProcess attribute

[\[SWS\\_EM\\_02561\]](#page-112-2) Definition of API function ara::exec::StateClient::StateClient [\[SWS\\_EM\\_02562\]](#page-98-2) Definition of API function ara::exec::ExecutionClient::Create

[\[SWS\\_EM\\_02560\]](#page-97-2) Definition of API function ara::exec::ExecutionClient::ExecutionClient

[\[SWS\\_EM\\_02563\]](#page-99-2) Definition of API function ara::exec::ExecutionClient::ExecutionClient

5

147 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02564\]](#page-99-3) Definition of API function ara::exec::ExecutionClient::operator= [\[SWS\\_EM\\_02565\]](#page-114-3) Definition of API function ara::exec::StateClient::StateClient [\[SWS\\_EM\\_02566\]](#page-114-4) Definition of API function ara::exec::StateClient::StateClient [\[SWS\\_EM\\_02567\]](#page-115-3) Definition of API function ara::exec::StateClient::operator= [\[SWS\\_EM\\_02568\]](#page-114-5) Definition of API function ara::exec::StateClient::operator=

[\[SWS\\_EM\\_02559\]](#page-27-1) Restriction of process creation right for processes

[\[SWS\\_EM\\_02569\]](#page-119-1) LogMessage ProcessCreated

[\[SWS\\_EM\\_02572\]](#page-120-1) LogMessage ProcessTerminated

[\[SWS\\_EM\\_02570\]](#page-119-2) LogMessage ProcessKRunningReceived [\[SWS\\_EM\\_02571\]](#page-120-0) LogMessage ProcessTerminationRequest

[\[SWS\\_EM\\_02573\]](#page-36-3) State Transition logging – process created

Request of a state transition to a state that the [Function Group](#page-12-11) is already

Request of a state transition to a state that the [Function Group](#page-12-11) is already

[Unexpected Termination](#page-11-5) of [Processes](#page-12-16) configured for the RequestedState during a [Function Group State](#page-12-14) transition

[Unexpected Termination](#page-11-5) of a [Process](#page-12-16) not configured for the RequestedState during a [Function Group State](#page-12-14) transition

**AUTOSAR Release R23-11**

<span id="page-146-1"></span>**C.2.1 Added Specification Items in R23-11**

in

in transition to

**Number Heading**

[\[SWS\\_EM\\_02556\]](#page-90-1) Monitor Mode

[\[SWS\\_EM\\_02295\]](#page-64-0)

[\[SWS\\_EM\\_02296\]](#page-63-0)

[\[SWS\\_EM\\_02315\]](#page-72-1)

[\[SWS\\_EM\\_02316\]](#page-73-1)

[\[SWS\\_EM\\_02557\]](#page-96-4)

4

[\[SWS\\_EM\\_02580\]](#page-100-2) Definition of API function ara::exec::ExecutionClient::ExecutionClient

**Table C.6: Added Specification Items in R23-11**

[\[SWS\\_EM\\_02581\]](#page-100-3) Definition of API function ara::exec::ExecutionClient::operator=

[\[SWS\\_EM\\_02574\]](#page-37-2) State Transition logging – process kRunning received [\[SWS\\_EM\\_02575\]](#page-37-3) State Transition logging – process termination request

[\[SWS\\_EM\\_02576\]](#page-37-4) State Transition logging – process terminated

[\[SWS\\_EM\\_02578\]](#page-43-1) Initial signal mask for Reporting Process [\[SWS\\_EM\\_02579\]](#page-44-3) Initial signal mask for Non-Reporting process

[\[SWS\\_EM\\_02577\]](#page-32-3) Call of Termination Handler

<span id="page-147-0"></span>**C.2.2 Changed Specification Items in R23-11**

[\[SWS\\_EM\\_01050\]](#page-39-0) Start Dependent processes

[SWS\_EM\_01303] Cyclic Execution Control Sequence

[\[SWS\\_EM\\_01309\]](#page-32-1) [Unexpected Termination](#page-11-5) of a [Process](#page-12-16)

[SWS\_EM\_01306] processing Container Objects

[SWS\_EM\_01302] Cyclic Execution Control

[SWS\_EM\_01304] Service Modification

[SWS\_EM\_01310] Get Activation Time

[SWS\_EM\_01311] Activation Time Unknown [SWS\_EM\_01312] Get Next Activation Time

[SWS\_EM\_01313] Next Activation Time Unknown

[SWS\_EM\_01322] Calculation of the next cycle

[SWS\_EM\_01327] Return of the wait point API [SWS\_EM\_01328] Immediate return from wait point

[SWS\_EM\_01351] Execution Cycle Time

[SWS\_EM\_01323] Total kRun loop count [SWS\_EM\_01324] Infinite kRun loop

[SWS\_EM\_01320] Number of DeterministicClients

[SWS\_EM\_01325] Synchronization Request Message [SWS\_EM\_01326] Synchronization Response Message

[SWS\_EM\_01321] Minimum number of required synchronization requests

5

148 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01305] Worker Pool

[SWS\_EM\_01030] Restriction of process creation right for processes

**Number Heading**

**Number Heading**

[SWS\_EM\_01301] Cyclic Execution

4

[\[SWS\\_EM\\_02002\]](#page-98-3) Definition of API function ara::exec::ExecutionClient::~ExecutionClient [\[SWS\\_EM\\_02003\]](#page-101-2) Definition of API function ara::exec::ExecutionClient::ReportExecutionState

[\[SWS\\_EM\\_02034\]](#page-86-2) After all [Processes](#page-12-16) managed by [Execution Management](#page-12-0) terminated,

[SWS\_EM\_02211] Definition of API function ara::exec::DeterministicClient::DeterministicClient [SWS\_EM\_02215] Definition of API function ara::exec::DeterministicClient::~DeterministicClient [SWS\_EM\_02217] Definition of API function ara::exec::DeterministicClient::WaitForActivation [SWS\_EM\_02221] Definition of API function ara::exec::DeterministicClient::RunWorkerPool [SWS\_EM\_02225] Definition of API function ara::exec::DeterministicClient::GetRandom [SWS\_EM\_02226] Definition of API function ara::exec::DeterministicClient::SetRandomSeed [SWS\_EM\_02231] Definition of API function ara::exec::DeterministicClient::GetActivationTime [SWS\_EM\_02236] Definition of API function ara::exec::DeterministicClient::GetNextActivation

**Number Heading**

[SWS\_EM\_01352] Execution Cycle Timeout

[\[SWS\\_EM\\_02108\]](#page-81-2) Maximum memory usage [\[SWS\\_EM\\_02109\]](#page-82-0) process pre-mapping

Time

State

[\[SWS\\_EM\\_02250\]](#page-54-1) Machine State Startup

[\[SWS\\_EM\\_02272\]](#page-109-2)

[\[SWS\\_EM\\_02279\]](#page-117-1)

[SWS\_EM\_01353] Event-triggered Cycle Activation

[\[SWS\\_EM\\_02000\]](#page-94-5) Definition of API enum ara::exec::ExecutionState [\[SWS\\_EM\\_02001\]](#page-97-3) Definition of API class ara::exec::ExecutionClient

[SWS\_EM\_02201] Definition of API enum ara::exec::ActivationReturnType

[SWS\_EM\_02210] Definition of API class ara::exec::DeterministicClient

[\[SWS\\_EM\\_02263\]](#page-101-3) Definition of API class ara::exec::FunctionGroup

[\[SWS\\_EM\\_02269\]](#page-106-3) Definition of API class ara::exec::FunctionGroupState

[\[SWS\\_EM\\_02276\]](#page-112-3) Definition of API function ara::exec::StateClient::Create

[\[SWS\\_EM\\_02277\]](#page-113-1) Definition of API function ara::exec::StateClient::~StateClient [\[SWS\\_EM\\_02278\]](#page-115-2) Definition of API function ara::exec::StateClient::SetState

[\[SWS\\_EM\\_02275\]](#page-111-2) Definition of API class ara::exec::StateClient

TransitionResult [\[SWS\\_EM\\_02281\]](#page-121-3) Definition of API enum ara::exec::ExecErrc

[\[SWS\\_EM\\_02266\]](#page-105-2) Definition of API function ara::exec::FunctionGroup::~FunctionGroup [\[SWS\\_EM\\_02267\]](#page-105-3) Definition of API function ara::exec::FunctionGroup::operator== [\[SWS\\_EM\\_02268\]](#page-106-4) Definition of API function ara::exec::FunctionGroup::operator!=

[\[SWS\\_EM\\_02273\]](#page-110-2) Definition of API function ara::exec::FunctionGroupState::operator== [\[SWS\\_EM\\_02274\]](#page-110-3) Definition of API function ara::exec::FunctionGroupState::operator!=

5

149 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Definition of API function ara::exec::FunctionGroupState::~FunctionGroup

Definition of API function ara::exec::StateClient::GetInitialMachineState

[SWS\_EM\_02203] Definition of API type ara::exec::DeterministicClient::TimeStamp

[\[SWS\\_EM\\_02032\]](#page-86-0) On entry to the [Unrecoverable State](#page-12-27), [\[SWS\\_EM\\_02033\]](#page-86-1) After execution of the pre-cleanup action,

4

[\[SWS\\_EM\\_02283\]](#page-123-2) Definition of API function ara::exec::ExecException::ExecException

[\[SWS\\_EM\\_02287\]](#page-125-3) Definition of API function ara::exec::ExecErrorDomain::Name [\[SWS\\_EM\\_02288\]](#page-126-2) Definition of API function ara::exec::ExecErrorDomain::Message

[\[SWS\\_EM\\_02290\]](#page-123-3) Definition of API function ara::exec::GetExecErrorDomain [\[SWS\\_EM\\_02291\]](#page-124-2) Definition of API function ara::exec::MakeErrorCode

[Group State](#page-12-14) transition

[Group State](#page-12-14) transition

[\[SWS\\_EM\\_02306\]](#page-90-0) Launch Behavior Validation

State

State

State

[\[SWS\\_EM\\_02286\]](#page-125-2) Definition of API function ara::exec::ExecErrorDomain::ExecErrorDomain

[\[SWS\\_EM\\_02289\]](#page-126-3) Definition of API function ara::exec::ExecErrorDomain::ThrowAsException

[SWS\_EM\_02313] [Unexpected Termination](#page-11-5) of starting [Processes](#page-12-16) during [Function](#page-12-14)

[\[SWS\\_EM\\_02321\]](#page-102-4) Definition of API function ara::exec::FunctionGroup::FunctionGroup [\[SWS\\_EM\\_02322\]](#page-103-2) Definition of API function ara::exec::FunctionGroup::FunctionGroup

[SWS\_EM\_02323] Definition of API function ara::exec::FunctionGroup::Create

[SWS\_EM\_02326] Definition of API function ara::exec::FunctionGroupState::Create [\[SWS\\_EM\\_02327\]](#page-104-2) Definition of API function ara::exec::FunctionGroup::operator= [\[SWS\\_EM\\_02328\]](#page-103-3) Definition of API function ara::exec::FunctionGroup::FunctionGroup [\[SWS\\_EM\\_02329\]](#page-104-3) Definition of API function ara::exec::FunctionGroup::operator= [\[SWS\\_EM\\_02330\]](#page-108-2) Definition of API function ara::exec::FunctionGroupState::operator=

[\[SWS\\_EM\\_02332\]](#page-109-3) Definition of API function ara::exec::FunctionGroupState::operator=

[SWS\_EM\_02531] Definition of API function ara::exec::WorkerThread::WorkerThread [SWS\_EM\_02532] Definition of API function ara::exec::WorkerThread::~WorkerThread [SWS\_EM\_02540] Definition of API function ara::exec::WorkerThread::GetRandom

[\[SWS\\_EM\\_02542\]](#page-118-1) Definition of API function ara::exec::StateClient::GetExecutionError

[\[SWS\\_EM\\_02545\]](#page-95-3) Definition of API variable ara::exec::ExecutionErrorEvent::executionError 5

150 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_02510] Definition of API class ara::exec::WorkerRunnable

[SWS\_EM\_02530] Definition of API class ara::exec::WorkerThread

[\[SWS\\_EM\\_02541\]](#page-94-4) Definition of API type ara::exec::ExecutionError

[\[SWS\\_EM\\_02544\]](#page-95-2) Definition of API class ara::exec::ExecutionErrorEvent

[SWS\_EM\_02520] Definition of API function ara::exec::WorkerRunnable::Run

[SWS\_EM\_02314] [Unexpected Termination](#page-11-5) of terminating [Processes](#page-12-16) during [Function](#page-12-14)

Definition of API function ara::exec::FunctionGroupState::FunctionGroup

Definition of API function ara::exec::FunctionGroupState::FunctionGroup

Definition of API function ara::exec::FunctionGroupState::FunctionGroup

[\[SWS\\_EM\\_02282\]](#page-122-1) Definition of API class ara::exec::ExecException

[\[SWS\\_EM\\_02284\]](#page-124-3) Definition of API class ara::exec::ExecErrorDomain

**Number Heading**

[SWS\_EM\_02292]

[\[SWS\\_EM\\_02324\]](#page-107-3)

[\[SWS\\_EM\\_02325\]](#page-107-2)

[\[SWS\\_EM\\_02331\]](#page-108-3)

4

**Table C.7: Changed Specification Items in R23-11**

[SWS\_EM\_02553] Rejecting a state transition to a state that the FG is already in

[SWS\_EM\_02554] Rejecting a state transition to a state that the FG is already transition to

**Table C.8: Deleted Specification Items in R23-11**

**Table C.9: Added Constraints in R23-11**

151 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02546\]](#page-96-3) Definition of API variable ara::exec::ExecutionErrorEvent::functionGroup

**Number Heading**

**Number Heading**

<span id="page-150-1"></span>**C.2.4 Added Constraints in R23-11**

Mandatory states

Ability to shut down

Ability to restart

<span id="page-150-2"></span>**C.2.5 Changed Constraints in R23-11**

Scope of machine Function Group

**Number Heading**

[\[SWS\\_EM\\_-](#page-49-3) [CONSTR\\_-](#page-49-3) [02556\]](#page-49-3)

[\[SWS\\_EM\\_-](#page-50-1) [CONSTR\\_-](#page-50-1) [02557\]](#page-50-1)

[\[SWS\\_EM\\_-](#page-57-2) [CONSTR\\_-](#page-57-2) [02558\]](#page-57-2)

[\[SWS\\_EM\\_-](#page-57-3) [CONSTR\\_-](#page-57-3) [02559\]](#page-57-3)

none

[SWS\_EM\_02030]

[\[SWS\\_EM\\_02547\]](#page-28-1) Obtain error information [\[SWS\\_EM\\_02548\]](#page-29-0) Create error information [SWS\_EM\_02550] Execution Cycle Termination [SWS\_EM\_02551] Missing DeterministicClient

<span id="page-150-0"></span>**C.2.3 Deleted Specification Items in R23-11**

<span id="page-151-0"></span>**C.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R22-11**

<span id="page-151-2"></span>**C.3.1 Added Specification Items in R22-11**

**Number Heading**

<span id="page-151-1"></span>**C.3 Traceable item history of this document according to**

[\[SWS\\_EM\\_01210\]](#page-35-3) Report "kRunning received event" to Platform Health Management

[\[SWS\\_EM\\_01212\]](#page-36-2) Report "process terminated" event to Platform Health Management

[SWS\_EM\_02554] Rejecting a state transition to a state that the FG is already transition to

Modeling execution dependency for the Terminated state

**Table C.10: Added Specification Items in R22-11**

5

152 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

Definition of process state in the context of the [ExecutionDependency](#page-128-3)

[SWS\_EM\_02553] Rejecting a state transition to a state that the FG is already in

[\[SWS\\_EM\\_02552\]](#page-69-3) State transition - integrity or authenticity check failed

[\[SWS\\_EM\\_02555\]](#page-55-2) Failure in Machine State Startup transition

<span id="page-151-3"></span>**C.3.2 Changed Specification Items in R22-11**

[\[SWS\\_EM\\_01067\]](#page-72-0) Actions on Completion State Transition

[\[SWS\\_EM\\_01314\]](#page-32-2) Default value for [terminationBehavior](#page-135-0) [SWS\_EM\_01320] Number of DeterministicClients

[SWS\_EM\_01321] Minimum number of required synchronization requests

[SWS\_EM\_01013] Function Group State

[\[SWS\\_EM\\_01078\]](#page-45-4) Process Argument strings [SWS\_EM\_01107] Function Group configuration

[SWS\_EM\_01322] Calculation of the next cycle

[SWS\_EM\_01323] Total kRun loop count [SWS\_EM\_01324] Infinite kRun loop

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-60-1) Off States

[\[SWS\\_EM\\_01211\]](#page-36-1) Report "initiating process termination" event to Platform Health Management

none

[\[SWS\\_EM\\_-](#page-39-2) [CONSTR\\_00001\]](#page-39-2)

[\[SWS\\_EM\\_-](#page-38-0) [CONSTR\\_01744\]](#page-38-0)

4

**Number Heading**

[\[SWS\\_EM\\_02000\]](#page-94-5) [\[SWS\\_EM\\_02001\]](#page-97-3) [\[SWS\\_EM\\_02002\]](#page-98-3) [\[SWS\\_EM\\_02003\]](#page-101-2) [SWS\_EM\_02030]

[SWS\_EM\_02201] [SWS\_EM\_02203] [SWS\_EM\_02210] [SWS\_EM\_02211] [SWS\_EM\_02215] [SWS\_EM\_02217] [SWS\_EM\_02221] [SWS\_EM\_02225] [SWS\_EM\_02226] [SWS\_EM\_02231] [SWS\_EM\_02236]

[\[SWS\\_EM\\_02263\]](#page-101-3) [\[SWS\\_EM\\_02266\]](#page-105-2) [\[SWS\\_EM\\_02267\]](#page-105-3) [\[SWS\\_EM\\_02268\]](#page-106-4) [\[SWS\\_EM\\_02269\]](#page-106-3) [\[SWS\\_EM\\_02272\]](#page-109-2) [\[SWS\\_EM\\_02273\]](#page-110-2) [\[SWS\\_EM\\_02274\]](#page-110-3) [\[SWS\\_EM\\_02275\]](#page-111-2) [\[SWS\\_EM\\_02276\]](#page-112-3) [\[SWS\\_EM\\_02277\]](#page-113-1) [\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02279\]](#page-117-1)

[\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02282\]](#page-122-1) [\[SWS\\_EM\\_02283\]](#page-123-2) [\[SWS\\_EM\\_02284\]](#page-124-3) [\[SWS\\_EM\\_02286\]](#page-125-2)

[\[SWS\\_EM\\_01403\]](#page-34-4) Reporting Non-reporting Process

[\[SWS\\_EM\\_02108\]](#page-81-2) Maximum memory usage

[\[SWS\\_EM\\_02241\]](#page-55-1) Machine State Startup Completion

[\[SWS\\_EM\\_02280\]](#page-69-1) Effect on Execution Dependency

[SWS\_EM\_02254] Misconfigured process - assigned to more than one Function Group

5

153 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

4

**Number Heading**

[\[SWS\\_EM\\_02297\]](#page-73-0) StateClient usage restriction

[\[SWS\\_EM\\_02299\]](#page-87-2) Availability of a Trust Anchor [\[SWS\\_EM\\_02306\]](#page-90-0) Launch Behavior Validation

[\[SWS\\_EM\\_02298\]](#page-63-1) Canceling ongoing state transition

[\[SWS\\_EM\\_02400\]](#page-92-1) Properties of IAM-configuration assigned to processes

**Table C.11: Changed Specification Items in R22-11**

154 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02287\]](#page-125-3) [\[SWS\\_EM\\_02288\]](#page-126-2) [\[SWS\\_EM\\_02289\]](#page-126-3) [\[SWS\\_EM\\_02290\]](#page-123-3) [\[SWS\\_EM\\_02291\]](#page-124-2) [SWS\_EM\_02292]

[\[SWS\\_EM\\_02321\]](#page-102-4) [\[SWS\\_EM\\_02322\]](#page-103-2) [SWS\_EM\_02323] [\[SWS\\_EM\\_02324\]](#page-107-3) [\[SWS\\_EM\\_02325\]](#page-107-2) [SWS\_EM\_02326] [\[SWS\\_EM\\_02327\]](#page-104-2) [\[SWS\\_EM\\_02328\]](#page-103-3) [\[SWS\\_EM\\_02329\]](#page-104-3) [\[SWS\\_EM\\_02330\]](#page-108-2) [\[SWS\\_EM\\_02331\]](#page-108-3) [\[SWS\\_EM\\_02332\]](#page-109-3)

[SWS\_EM\_02510] [SWS\_EM\_02520] [SWS\_EM\_02530] [SWS\_EM\_02531] [SWS\_EM\_02532] [SWS\_EM\_02540] [\[SWS\\_EM\\_02541\]](#page-94-4) [\[SWS\\_EM\\_02542\]](#page-118-1) [\[SWS\\_EM\\_02544\]](#page-95-2) [\[SWS\\_EM\\_02545\]](#page-95-3) [\[SWS\\_EM\\_02546\]](#page-96-3)

<span id="page-154-0"></span>**C.3.3 Deleted Specification Items in R22-11**

[SWS\_EM\_02304] Integrity and Authenticity of processed [Service Instance Manifests](#page-12-20)

CONSTR\_1744] Definition of process state in the context of the [ExecutionDependency](#page-128-3)

**Table C.12: Deleted Specification Items in R22-11**

<span id="page-154-4"></span>**C.4 Traceable item history of this document according to**

STR\_1744] Definition of process state in the context of the ExecutionDependency

5

155 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

STR\_0001] Modeling execution dependency for the Terminated state

CONSTR\_0001] Modeling execution dependency for the Terminated state

**Number Heading**

[SWS\_EM\_-

[SWS\_EM\_-

none

none

none

[SWS\_EM\_01308] Random Numbers [SWS\_EM\_02107] Maximum heap

<span id="page-154-1"></span>**C.3.4 Added Constraints in R22-11**

<span id="page-154-2"></span>**C.3.5 Changed Constraints in R22-11**

<span id="page-154-3"></span>**C.3.6 Deleted Constraints in R22-11**

**AUTOSAR Release R21-11**

<span id="page-154-5"></span>**C.4.1 Added Specification Items in R21-11**

[\[SWS\\_EM\\_02547\]](#page-28-1) Obtain error information [\[SWS\\_EM\\_02548\]](#page-29-0) Create error information

**Number Heading**

[SWS\_EM\_CON-

[SWS\_EM\_CON-

4

**Number Heading**

[\[SWS\\_EM\\_02549\]](#page-57-1) MachineFG.Off handling [SWS\_EM\_02551] Missing DeterministicClient [SWS\_EM\_02550] Execution Cycle Termination [SWS\_EM\_01328] Immediate return from wait point

[SWS\_EM\_02323] FunctionGroup::Create

[\[SWS\\_EM\\_02321\]](#page-102-4) FunctionGroup::FunctionGroup

[SWS\_EM\_02326] FunctionGroupState::Create

<span id="page-155-0"></span>**C.4.2 Changed Specification Items in R21-11**

[\[SWS\\_EM\\_01309\]](#page-32-1) Unexpected Termination of a process [\[SWS\\_EM\\_02243\]](#page-33-1) Handling Execution State Running [\[SWS\\_EM\\_01032\]](#page-50-0) Machine States configuration [\[SWS\\_EM\\_02241\]](#page-55-1) Machine State Startup Completion

[\[SWS\\_EM\\_01060\]](#page-67-0) State transition - termination behavior

transition

[SWS\_EM\_01353] Event-triggered Cycle Activation

[SWS\_EM\_01351] Execution Cycle Time [SWS\_EM\_01352] Execution Cycle Timeout

State transition

**Number Heading**

[\[SWS\\_EM\\_02324\]](#page-107-3) FunctionGroupState::FunctionGroupState

[\[SWS\\_EM\\_02322\]](#page-103-2) FunctionGroup::FunctionGroup (Copy Constructor) [\[SWS\\_EM\\_02328\]](#page-103-3) FunctionGroup::FunctionGroup (Move Constructor) [\[SWS\\_EM\\_02327\]](#page-104-2) FunctionGroup::operator= (Copy assignment operator) [\[SWS\\_EM\\_02329\]](#page-104-3) FunctionGroup::operator= (Move assignment operator)

[\[SWS\\_EM\\_02325\]](#page-107-2) FunctionGroupState::FunctionGroupState (Copy Constructor) [\[SWS\\_EM\\_02331\]](#page-108-3) FunctionGroupState::FunctionGroupState (Move Constructor) [\[SWS\\_EM\\_02330\]](#page-108-2) FunctionGroupState::operator= (Copy assignment operator) [\[SWS\\_EM\\_02332\]](#page-109-3) FunctionGroupState::operator= (Move assignment operator)

**Table C.13: Added Specification Items in R21-11**

[SWS\_EM\_02254] Misconfigured process - assigned to more than one Function Group

[SWS\_EM\_02313] Unexpected Termination of starting processes during Function Group State

[SWS\_EM\_02314] Unexpected Termination of terminating processes during Function Group

5

156 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02255\]](#page-67-3) State transition - process termination timeout reaction [\[SWS\\_EM\\_02258\]](#page-67-4) State transition - process termination timeout reporting

4

[\[SWS\\_EM\\_02303\]](#page-88-1) Integrity and Authenticity of processed Execution Manifest configurations

**Table C.14: Changed Specification Items in R21-11**

[SWS\_EM\_02304] Integrity and Authenticity of processed Service Instance Manifests

**Number Heading**

[SWS\_EM\_01308] Random Numbers

[\[SWS\\_EM\\_02102\]](#page-77-1) Memory control [\[SWS\\_EM\\_02103\]](#page-77-2) CPU usage control

[\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [SWS\_EM\_02107] Maximum heap

[\[SWS\\_EM\\_02109\]](#page-82-0) process pre-mapping

[\[SWS\\_EM\\_02305\]](#page-89-1) Failed authenticity checks [\[SWS\\_EM\\_02306\]](#page-90-0) Launch Behavior Validation [\[SWS\\_EM\\_02309\]](#page-91-2) Strict Mode - Executables [\[SWS\\_EM\\_02276\]](#page-112-3) StateClient::StateClient

[\[SWS\\_EM\\_02104\]](#page-78-3) Core affinity

[SWS\_EM\_01313] Next Activation Time Unknown

[\[SWS\\_EM\\_02108\]](#page-81-2) Maximum system memory usage

[\[SWS\\_EM\\_02281\]](#page-121-3) Execution Management error codes

<span id="page-156-0"></span>**C.4.3 Deleted Specification Items in R21-11**

**Number Heading**

[SWS\_EM\_01073] Simple Arguments

[SWS\_EM\_01307] Worker Object

[\[SWS\\_EM\\_02300\]](#page-87-3) Integrity and Authenticity of Machine configuration

[SWS\_EM\_01405] Terminating Process State after Terminating Report

[SWS\_EM\_01109] Misconfigured Process - not assigned to a Function Group

5

157 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

[SWS\_EM\_02202] ActivationTimeStampReturnType

[SWS\_EM\_02264] FunctionGroup::Preconstruct

[SWS\_EM\_02220] DeterministicClient::RunWorkerPool [SWS\_EM\_02230] DeterministicClient::GetActivationTime [SWS\_EM\_02235] DeterministicClient::GetNextActivationTime

[SWS\_EM\_02216] DeterministicClient::WaitForNextActivation

4

**Table C.15: Deleted Specification Items in R21-11**

<span id="page-157-3"></span>**C.5 Traceable item history of this document according to**

[\[SWS\\_EM\\_02310\]](#page-69-2) State transition - process termination after start-up timeout reaction

[SWS\_EM\_02313] Unexpected Termination of starting processes during Function Group State

[SWS\_EM\_02314] Unexpected Termination of terminating processes during Function Group

5

158 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

<span id="page-157-0"></span>**C.4.4 Added Constraints in R21-11**

<span id="page-157-1"></span>**C.4.5 Changed Constraints in R21-11**

<span id="page-157-2"></span>**C.4.6 Deleted Constraints in R21-11**

**AUTOSAR Release R20-11**

<span id="page-157-4"></span>**C.5.1 Added Specification Items in R20-11**

[\[SWS\\_EM\\_01078\]](#page-45-4) Process Argument strings

[\[SWS\\_EM\\_01314\]](#page-32-2) Default value for terminationBehavior [\[SWS\\_EM\\_01309\]](#page-32-1) Unexpected Termination of a process

[SWS\_EM\_02311] Order of process termination timeout reaction

[\[SWS\\_EM\\_02312\]](#page-70-0) Order of process start-up timeout reaction

State transition

[\[SWS\\_EM\\_02280\]](#page-69-1) Effect on Execution Dependency

transition

**Number Heading**

none

none

none

[SWS\_EM\_02265] FunctionGroup::FunctionGroup [SWS\_EM\_02270] FunctionGroupState::Preconstruct

[SWS\_EM\_02271] FunctionGroupState::FunctionGroupState

4

[\[SWS\\_EM\\_02034\]](#page-86-2) After all processes managed by Execution Management terminated,

**Table C.16: Added Specification Items in R20-11**

159 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_01320] Number of DeterministicClients

[SWS\_EM\_01325] Synchronization Request Message [SWS\_EM\_01326] Synchronization Response Message

[\[SWS\\_EM\\_02032\]](#page-86-0) On entry to the Unrecoverable State [\[SWS\\_EM\\_02033\]](#page-86-1) After execution of the pre-cleanup action

[SWS\_EM\_02203] DeterministicClient::TimeStamp

[\[SWS\\_EM\\_02545\]](#page-95-3) ExecutionErrorEvent::executionError [\[SWS\\_EM\\_02546\]](#page-96-3) ExecutionErrorEvent::functionGroup

[\[SWS\\_EM\\_02541\]](#page-94-4) ExecutionError

[\[SWS\\_EM\\_02544\]](#page-95-2) ExecutionErrorEvent

[SWS\_EM\_02510] WorkerRunnable class [SWS\_EM\_02520] WorkerRunnable::Run [SWS\_EM\_02530] WorkerThread class

[SWS\_EM\_02531] WorkerThread::WorkerThread [SWS\_EM\_02532] WorkerThread:: WorkerThread [SWS\_EM\_02540] WorkerThread::GetRandom

[\[SWS\\_EM\\_02542\]](#page-118-1) StateClient::GetExecutionError [\[SWS\\_EM\\_02543\]](#page-118-2) Default value for ExecutionError

[\[SWS\\_EM\\_02290\]](#page-123-3) GetExecErrorDomain [\[SWS\\_EM\\_02291\]](#page-124-2) MakeErrorCode

[SWS\_EM\_02217] DeterministicClient::WaitForActivation [SWS\_EM\_02221] DeterministicClient::RunWorkerPool [SWS\_EM\_02226] DeterministicClient::SetRandomSeed [SWS\_EM\_02231] DeterministicClient::GetActivationTime [SWS\_EM\_02236] DeterministicClient::GetNextActivationTime

[SWS\_EM\_01322] Calculation of the next cycle

[SWS\_EM\_01327] Return of the wait point API

[SWS\_EM\_01323] Total kRun loop count [SWS\_EM\_01324] Infinite kRun loop

[SWS\_EM\_01321] Minimum number of required synchronization requests

[\[SWS\\_EM\\_02400\]](#page-92-1) Properties of IAM-configuration assigned to processes

<span id="page-159-0"></span>**C.5.2 Changed Specification Items in R20-11**

[\[SWS\\_EM\\_02243\]](#page-33-1) Handling Execution State Running

[\[SWS\\_EM\\_01032\]](#page-50-0) Machine States configuration

[\[SWS\\_EM\\_02250\]](#page-54-1) Machine State Startup

[\[SWS\\_EM\\_01067\]](#page-72-0) Confirm State Changes [\[SWS\\_EM\\_02297\]](#page-73-0) StateClient usage restriction

[SWS\_EM\_02202] ActivationTimeStampReturnType

[SWS\_EM\_02220] DeterministicClient::RunWorkerPool [SWS\_EM\_02230] DeterministicClient::GetActivationTime [SWS\_EM\_02235] DeterministicClient::GetNextActivationTime

[SWS\_EM\_02216] DeterministicClient::WaitForNextActivation

[\[SWS\\_EM\\_02000\]](#page-94-5) ExecutionState

[\[SWS\\_EM\\_02263\]](#page-101-3) FunctionGroup class

[SWS\_EM\_02264] FunctionGroup::Preconstruct [SWS\_EM\_02265] FunctionGroup::FunctionGroup [\[SWS\\_EM\\_02266\]](#page-105-2) FunctionGroup:: FunctionGroup [\[SWS\\_EM\\_02267\]](#page-105-3) FunctionGroup::operator== [\[SWS\\_EM\\_02268\]](#page-106-4) FunctionGroup::operator!= [\[SWS\\_EM\\_02269\]](#page-106-3) FunctionGroupState class

[SWS\_EM\_02270] FunctionGroupState::Preconstruct

[\[SWS\\_EM\\_02273\]](#page-110-2) FunctionGroupState::operator== [\[SWS\\_EM\\_02274\]](#page-110-3) FunctionGroupState::operator!=

[SWS\_EM\_02271] FunctionGroupState::FunctionGroupState [\[SWS\\_EM\\_02272\]](#page-109-2) FunctionGroupState:: FunctionGroupState

**Table C.17: Changed Specification Items in R20-11**

160 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

[SWS\_EM\_01405] Terminating Process State after Terminating Report

[\[SWS\\_EM\\_02258\]](#page-67-4) State transition - Process termination timeout reporting [\[SWS\\_EM\\_02260\]](#page-68-2) State transition - Process start-up timeout reaction [\[SWS\\_EM\\_02259\]](#page-69-0) State transition - Process start-up timeout reporting

**Number Heading**

[SWS\_EM\_01073] Simple Arguments

<span id="page-160-0"></span>**C.5.3 Deleted Specification Items in R20-11**

[SWS\_EM\_01024] Machine State Shutdown

[SWS\_EM\_01062] Process Restart Behavior [SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful [SWS\_EM\_02261] Enter Unrecoverable State

[SWS\_EM\_02262] Enter Unrecoverable State Behavior

**Table C.18: Deleted Specification Items in R20-11**

161 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01016] Process Restart

<span id="page-160-1"></span>**C.5.4 Added Constraints in R20-11**

<span id="page-160-2"></span>**C.5.5 Changed Constraints in R20-11**

<span id="page-160-3"></span>**C.5.6 Deleted Constraints in R20-11**

none

none

none

[SWS\_EM\_02257] Recovery Action API Security [SWS\_EM\_02076] Get Process States Information [SWS\_EM\_02077] Process State Transition Event

[SWS\_EM\_01071] Premature Termination of a Reporting Process

[SWS\_EM\_02244] Handling Execution State Terminating

[SWS\_EM\_02242] Further Function Group State Changes

**Number Heading**

<span id="page-161-0"></span>**C.6 Traceable item history of this document according to**

**AUTOSAR Release R19-11**

<span id="page-161-1"></span>**C.6.1 Added Specification Items in R19-11**

[\[SWS\\_EM\\_01401\]](#page-30-3) Process Self Reporting

[\[SWS\\_EM\\_01402\]](#page-35-4) Implicit Running Process State [\[SWS\\_EM\\_01403\]](#page-34-4) Reporting Non-reporting Process

[SWS\_EM\_02257] Recovery Action API Security

[SWS\_EM\_02261] Enter Unrecoverable State

[SWS\_EM\_02262] Enter Unrecoverable State Behavior

[\[SWS\\_EM\\_01404\]](#page-35-2) Terminating Process State after Termination Request [SWS\_EM\_01405] Terminating Process State after Terminating Report

[\[SWS\\_EM\\_02258\]](#page-67-4) State transition - Process termination timeout reporting [\[SWS\\_EM\\_02259\]](#page-69-0) State transition - Process start-up timeout reporting [\[SWS\\_EM\\_02260\]](#page-68-2) State transition - Process start-up timeout reaction

5

162 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-98-3) [\[SWS\\_EM\\_02003\]](#page-101-2) [SWS\_EM\_02030] [SWS\_EM\_02211] [SWS\_EM\_02215] [SWS\_EM\_02216] [SWS\_EM\_02220] [SWS\_EM\_02225] [SWS\_EM\_02230] [SWS\_EM\_02235]

[\[SWS\\_EM\\_02263\]](#page-101-3) [SWS\_EM\_02264] [SWS\_EM\_02265] [\[SWS\\_EM\\_02266\]](#page-105-2) [\[SWS\\_EM\\_02267\]](#page-105-3) [\[SWS\\_EM\\_02268\]](#page-106-4) [\[SWS\\_EM\\_02269\]](#page-106-3) [SWS\_EM\_02270] [SWS\_EM\_02271] [\[SWS\\_EM\\_02272\]](#page-109-2) [\[SWS\\_EM\\_02273\]](#page-110-2) [\[SWS\\_EM\\_02274\]](#page-110-3)

4

**Number Heading**

[\[SWS\\_EM\\_02297\]](#page-73-0) StateClient usage restriction

[\[SWS\\_EM\\_02299\]](#page-87-2) Availability of a Trust Anchor

[\[SWS\\_EM\\_02305\]](#page-89-1) Failed authenticity checks

[\[SWS\\_EM\\_02309\]](#page-91-2) Strict Mode - Executables

[\[SWS\\_EM\\_02307\]](#page-91-0) Strict Mode - Execution manifest

[\[SWS\\_EM\\_02308\]](#page-91-1) Strict Mode - Service Instance manifests

[\[SWS\\_EM\\_02306\]](#page-90-0) Machine Manifest

[\[SWS\\_EM\\_02298\]](#page-63-1) Canceling ongoing state transition

[\[SWS\\_EM\\_02300\]](#page-87-3) Integrity and Authenticity of processed [Machine Manifest](#page-12-21)

[\[SWS\\_EM\\_02303\]](#page-88-1) Integrity and Authenticity of processed [Execution Manifests](#page-12-19)

[SWS\_EM\_02304] Integrity and Authenticity of processed [Service Instance Manifests](#page-12-20)

**Table C.19: Added Specification Items in R19-11**

163 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02301\]](#page-87-4) Integrity and Authenticity of each [Executable](#page-12-6) [\[SWS\\_EM\\_02302\]](#page-88-0) Integrity and Authenticity of shared objects

[\[SWS\\_EM\\_02275\]](#page-111-2) [\[SWS\\_EM\\_02276\]](#page-112-3) [\[SWS\\_EM\\_02277\]](#page-113-1) [\[SWS\\_EM\\_02278\]](#page-115-2) [\[SWS\\_EM\\_02279\]](#page-117-1) [\[SWS\\_EM\\_02281\]](#page-121-3) [\[SWS\\_EM\\_02282\]](#page-122-1) [\[SWS\\_EM\\_02283\]](#page-123-2) [\[SWS\\_EM\\_02284\]](#page-124-3) [\[SWS\\_EM\\_02286\]](#page-125-2) [\[SWS\\_EM\\_02287\]](#page-125-3) [\[SWS\\_EM\\_02288\]](#page-126-2) [\[SWS\\_EM\\_02289\]](#page-126-3) [\[SWS\\_EM\\_02290\]](#page-123-3) [\[SWS\\_EM\\_02291\]](#page-124-2) [SWS\_EM\_02292]

<span id="page-163-0"></span>**C.6.2 Changed Specification Items in R19-11**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Process Argument Passing

[SWS\_EM\_01013] Function Group State [\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority [SWS\_EM\_01016] Process Restart

[SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[\[SWS\\_EM\\_01032\]](#page-50-0) Machine States configuration [\[SWS\\_EM\\_01033\]](#page-60-0) Process start-up configuration

[\[SWS\\_EM\\_01042\]](#page-80-1) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-39-0) Start Dependent Processes [\[SWS\\_EM\\_01051\]](#page-39-1) Termination of Processes

[SWS\_EM\_01062] Process Restart Behavior [SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful

[\[SWS\\_EM\\_01055\]](#page-31-1) Initiation of Process termination

[\[SWS\\_EM\\_01066\]](#page-68-0) State transition - start behavior

[\[SWS\\_EM\\_01072\]](#page-44-2) Process Argument Zero [SWS\_EM\_01073] Simple Arguments

[\[SWS\\_EM\\_01067\]](#page-72-0) Finish of a successful state transition

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value

[SWS\_EM\_01071] Premature Termination of a Reporting Process

[\[SWS\\_EM\\_01060\]](#page-67-0) State transition - termination behavior

[\[SWS\\_EM\\_01065\]](#page-67-1) State transition - Process termination timeout monitoring

5

164 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01041\]](#page-79-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-80-2) Scheduling Other

[\[SWS\\_EM\\_01004\]](#page-34-3) Running Process State of Reporting Processes

[\[SWS\\_EM\\_01023\]](#page-55-0) Self initiation of Machine State Startup transition

[SWS\_EM\_01030] Restriction of process creation right for Processes

[\[SWS\\_EM\\_01002\]](#page-34-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-34-2) Starting Process State

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-46-2) Startup order

4

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-60-1) Off States

[SWS\_EM\_01305] Worker Pool

[SWS\_EM\_01301] Cyclic Execution

[SWS\_EM\_01302] Cyclic Execution Control

[SWS\_EM\_01304] Service Modification

[SWS\_EM\_01308] Random Numbers [SWS\_EM\_01310] Get Activation Time

[SWS\_EM\_01303] Cyclic Execution Control Sequence

[SWS\_EM\_01306] Processing Container Objects

[SWS\_EM\_01313] Next Activation Time Unknown

[SWS\_EM\_01353] Event-triggered Cycle Activation [SWS\_EM\_02076] Get Process States Information [SWS\_EM\_02077] Process State Transition Event

[\[SWS\\_EM\\_02106\]](#page-81-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-81-2) Maximum system memory usage

[\[SWS\\_EM\\_02241\]](#page-55-1) Machine State Startup Completion [SWS\_EM\_02242] Further Function Group State Changes [\[SWS\\_EM\\_02243\]](#page-33-1) Handling Execution State Running [SWS\_EM\_02244] Handling Execution State Terminating

[\[SWS\\_EM\\_02245\]](#page-71-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-45-1) Process specific Environment Variables [\[SWS\\_EM\\_02247\]](#page-45-2) Machine specific Environment Variables [\[SWS\\_EM\\_02248\]](#page-46-1) Environment Variables precedence

[\[SWS\\_EM\\_02249\]](#page-45-3) Missing value from Environment Variable definition

[\[SWS\\_EM\\_02253\]](#page-68-1) State transition - Process start-up timeout monitoring

5

165 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01311] Activation Time Unknown [SWS\_EM\_01312] Get Next Activation Time

[SWS\_EM\_01351] Execution Cycle Time [SWS\_EM\_01352] Execution Cycle Timeout

[\[SWS\\_EM\\_02102\]](#page-77-1) Memory control [\[SWS\\_EM\\_02103\]](#page-77-2) CPU usage control

[SWS\_EM\_02107] Maximum heap

[\[SWS\\_EM\\_02109\]](#page-82-0) Process pre-mapping

[\[SWS\\_EM\\_02250\]](#page-54-1) Machine State Startup

[\[SWS\\_EM\\_02251\]](#page-67-2) State transition - restart behavior

[\[SWS\\_EM\\_02104\]](#page-78-3) Core affinity

[SWS\_EM\_01077] Long form Arguments without option value

[SWS\_EM\_01109] Misconfigured Process - not assigned to a Function Group

[SWS\_EM\_01107] Function Group configuration

4

**Table C.20: Changed Specification Items in R19-11**

[SWS\_EM\_02254] Misconfigured Process - assigned to more than one Function Group

[\[SWS\\_EM\\_02255\]](#page-67-3) State transition - Process termination timeout reaction

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[SWS\_EM\_02252] State transition - Process termination timeout reporting [SWS\_EM\_02256] State transition - Process start-up timeout reaction

**Table C.21: Deleted Specification Items in R19-11**

166 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01070] Acknowledgement of termination request

[SWS\_EM\_01400] Execution Dependency resolution

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful [SWS\_EM\_02058] State Transition Timeout

<span id="page-165-1"></span>**C.6.4 Added Constraints in R19-11**

<span id="page-165-2"></span>**C.6.5 Changed Constraints in R19-11**

none

none

**Number Heading**

**Number Heading**

[SWS\_EM\_01018] Enter Safe State [SWS\_EM\_01026] State Change

[SWS\_EM\_01028] Get State Information

<span id="page-165-0"></span>**C.6.3 Deleted Specification Items in R19-11**

[SWS\_EM\_01005] Terminating Process State

[SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01053] Execution State Running [SWS\_EM\_01061] Enter Safe State Behavior

<span id="page-166-0"></span>**C.6.6 Deleted Constraints in R19-11**

**AUTOSAR Release 19-03**

<span id="page-166-2"></span>**C.7.1 Added Specification Items in R19-03**

[\[SWS\\_EM\\_02251\]](#page-67-2) State transition - restart behavior

<span id="page-166-3"></span>**C.7.2 Changed Specification Items in R19-03**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Process Argument Passing

[SWS\_EM\_01013] Function Group State [\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority

[SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_02252] State transition - Process termination timeout reporting [\[SWS\\_EM\\_02253\]](#page-68-1) State transition - Process start-up timeout monitoring

[\[SWS\\_EM\\_02255\]](#page-67-3) State transition - Process termination timeout reaction [SWS\_EM\_02256] State transition - Process start-up timeout reaction

[\[SWS\\_EM\\_01023\]](#page-55-0) Self initiation of Machine State Startup transition

[\[SWS\\_EM\\_01065\]](#page-67-1) State transition - Process termination timeout monitoring

[SWS\_EM\_01109] Misconfigured Process - not assigned to a Function Group

5

167 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01068] State transition - Process start-up timeout reporting

[\[SWS\\_EM\\_01060\]](#page-67-0) State transition - termination behavior

[\[SWS\\_EM\\_01067\]](#page-72-0) Finish of a successful state transition

[\[SWS\\_EM\\_01066\]](#page-68-0) State transition - start behavior

[SWS\_EM\_02254] Misconfigured Process - assigned to more than one Function Group

**Table C.22: Added Specification Items in R19-03**

[\[SWS\\_EM\\_02250\]](#page-54-1) Machine State Startup

**Number Heading**

**Number Heading**

<span id="page-166-1"></span>**C.7 Traceable item history of this document according to**

none

4

**Table C.23: Changed Specification Items in R19-03**

**Table C.24: Deleted Specification Items in R19-03**

168 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading** [\[SWS\\_EM\\_01110\]](#page-60-1) Off States

[\[SWS\\_EM\\_02000\]](#page-94-5) [\[SWS\\_EM\\_02001\]](#page-97-3) [SWS\_EM\_02201] [SWS\_EM\_02202] [SWS\_EM\_02210]

[SWS\_EM\_01400] Execution Dependency resolution

[\[SWS\\_EM\\_02241\]](#page-55-1) Machine State Startup Completion

<span id="page-167-0"></span>**C.7.3 Deleted Specification Items in R19-03**

[SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [\[SWS\\_EM\\_02002\]](#page-98-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-101-2) ExecutionClient::ReportExecutionState API

[SWS\_EM\_02030] ExecutionClient::ExecutionClient API [SWS\_EM\_02070] ExecutionReturnType Enumeration

[SWS\_EM\_02211] DeterministicClient::DeterministicClient API [SWS\_EM\_02215] DeterministicClient::~DeterministicClient API [SWS\_EM\_02216] DeterministicClient::WaitForNextActivation API

[SWS\_EM\_02220] DeterministicClient::RunWorkerPool API [SWS\_EM\_02225] DeterministicClient::GetRandom API

[SWS\_EM\_02230] DeterministicClient::GetActivationTime API [SWS\_EM\_02235] DeterministicClient::GetNextActivationTime API

<span id="page-167-1"></span>**C.7.4 Added Constraints in R19-03**

none

**Number Heading**

[\[SWS\\_EM\\_02245\]](#page-71-0) Dependency resolution during state change [\[SWS\\_EM\\_02246\]](#page-45-1) Process specific Environment Variables

<span id="page-168-0"></span>**C.7.5 Changed Constraints in R19-03**

<span id="page-168-1"></span>**C.7.6 Deleted Constraints in R19-03**

**AUTOSAR Release 18-10**

<span id="page-168-3"></span>**C.8.1 Added Specification Items in 18-10**

<span id="page-168-4"></span>**C.8.2 Changed Specification Items in 18-10**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[SWS\_EM\_01013] Machine State and Function Group State

[\[SWS\\_EM\\_01004\]](#page-34-3) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority [SWS\_EM\_01018] Override State

[SWS\_EM\_01026] State Change

[\[SWS\\_EM\\_01023\]](#page-55-0) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01028] Get State Information

[\[SWS\\_EM\\_01033\]](#page-60-0) Process start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

169 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-46-2) Startup order

<span id="page-168-2"></span>**C.8 Traceable item history of this document according to**

none

none

none

4

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01065\]](#page-67-1) Shutdown state timeout monitoring behavior

[SWS\_EM\_01070] Acknowledgement of termination request [SWS\_EM\_01071] Initiation of Process self-termination

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

**Number Heading**

[\[SWS\\_EM\\_01041\]](#page-79-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-80-2) Scheduling Other

[\[SWS\\_EM\\_01042\]](#page-80-1) Scheduling Round-Robin

[SWS\_EM\_01053] Execution State Running

[\[SWS\\_EM\\_01066\]](#page-68-0) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-72-0) Confirm State Changes

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-44-2) Process Argument Zero

[SWS\_EM\_01107] Function Group configuration [SWS\_EM\_01109] Misconfigured Process instances

[\[SWS\\_EM\\_02000\]](#page-94-5) ExecutionState Enumeration

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[\[SWS\\_EM\\_02109\]](#page-82-0) Process pre-mapping

[\[SWS\\_EM\\_02002\]](#page-98-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-101-2) ExecutionClient::ReportExecutionState API

[SWS\_EM\_02030] ExecutionClient::ExecutionClient API

[SWS\_EM\_02070] ExecutionReturnType Enumeration

**Table C.25: Changed Specification Items in 18-10**

170 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01110\]](#page-60-1) Off States

[\[SWS\\_EM\\_02001\]](#page-97-3)

[SWS\_EM\_02210] [\[SWS\\_EM\\_NA\]](#page-22-5)

[\[SWS\\_EM\\_01060\]](#page-67-0) Shutdown state change behavior

<span id="page-170-0"></span>**C.8.3 Deleted Specification Items in 18-10**

[SWS\_EM\_01044] Machine States Identification

**Table C.26: Deleted Specification Items in 18-10**

<span id="page-170-4"></span>**C.9 Traceable item history of this document according to**

5

171 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01108] Function Group State [SWS\_EM\_01111] No reference to Off State

<span id="page-170-1"></span>**C.8.4 Added Constraints in 18-10**

<span id="page-170-2"></span>**C.8.5 Changed Constraints in 18-10**

<span id="page-170-3"></span>**C.8.6 Deleted Constraints in 18-10**

**AUTOSAR Release 18-03**

<span id="page-170-5"></span>**C.9.1 Added Specification Items in 18-03**

[SWS\_EM\_01044] Machine States Identification

[\[SWS\\_EM\\_01066\]](#page-68-0) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-72-0) Confirm State Changes [SWS\_EM\_01068] Report start-up timeout

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01065\]](#page-67-1) Shutdown state timeout monitoring behavior

[SWS\_EM\_01070] Acknowledgement of termination request

[SWS\_EM\_01063] Process Restart Failed [SWS\_EM\_01064] Process Restart Successful

**Number Heading**

none

none

none

**Number Heading**

4

**Number Heading**

[SWS\_EM\_01071] Initiation of Process self-termination

[SWS\_EM\_01074] Short form arguments with option value [SWS\_EM\_01075] Short form Arguments without option value [SWS\_EM\_01076] Long form Arguments with option value [SWS\_EM\_01077] Long form Arguments without option value

[\[SWS\\_EM\\_01072\]](#page-44-2) Application Argument Zero

[SWS\_EM\_01073] Simple Arguments

[SWS\_EM\_01301] Cyclic Execution

[SWS\_EM\_01308] Random Numbers [SWS\_EM\_01310] Get Activation Time

[SWS\_EM\_01305] Worker Pool

[SWS\_EM\_01302] Cyclic Execution Control

[SWS\_EM\_01311] Activation Time Unknown [SWS\_EM\_01312] Get Next Activation Time

[SWS\_EM\_02058] State Transition Timeout

[\[SWS\\_EM\\_02106\]](#page-81-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-81-2) Maximum system memory usage

[SWS\_EM\_02201] ActivationReturnType Enumeration

[SWS\_EM\_02202] ActivationTimeStampReturnType Enumeration

[SWS\_EM\_02211] DeterministicClient::DeterministicClient API [SWS\_EM\_02215] DeterministicClient::~DeterministicClient API [SWS\_EM\_02216] DeterministicClient::WaitForNextActivation API

[SWS\_EM\_02220] DeterministicClient::RunWorkerPool API [SWS\_EM\_02225] DeterministicClient::GetRandom API

[SWS\_EM\_02230] DeterministicClient::GetActivationTime API [SWS\_EM\_02235] DeterministicClient::GetNextActivationTime API

**Table C.27: Added Specification Items in 18-03**

172 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02102\]](#page-77-1) Memory control [\[SWS\\_EM\\_02103\]](#page-77-2) CPU usage control

[SWS\_EM\_02107] Maximum heap

[\[SWS\\_EM\\_02109\]](#page-82-0) Process pre-mapping

[\[SWS\\_EM\\_02104\]](#page-78-3) Core affinity

[SWS\_EM\_02210]

[SWS\_EM\_01313] Next Activation Time Unknown

<span id="page-172-0"></span>**C.9.2 Changed Specification Items in 18-03**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[SWS\_EM\_01013] Machine State and Function Group State

[\[SWS\\_EM\\_01002\]](#page-34-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-34-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-34-3) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Application Argument Passing

[\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority [SWS\_EM\_01016] Restart Process [SWS\_EM\_01018] Override State

[\[SWS\\_EM\\_01023\]](#page-55-0) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01028] Get State Information [SWS\_EM\_01030] Start of Process execution [\[SWS\\_EM\\_01032\]](#page-50-0) Machine States Obtainment [\[SWS\\_EM\\_01033\]](#page-60-0) Application start-up configuration [SWS\_EM\_01034] Deny State Change Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-79-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-80-2) Scheduling Other

[\[SWS\\_EM\\_01051\]](#page-39-1) Shutdown Processes [SWS\_EM\_01053] Application State Running

[SWS\_EM\_01061] Override State Interrupt

[\[SWS\\_EM\\_01042\]](#page-80-1) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-39-0) Start Dependent Processes

[\[SWS\\_EM\\_01055\]](#page-31-1) Initiation of Process termination [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-67-0) Shutdown state change behavior

5

173 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_01026] State Change

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-46-2) Startup order

4

**Table C.28: Changed Specification Items in 18-03**

5

174 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-60-1) Off States

[\[SWS\\_EM\\_02001\]](#page-97-3)

[\[SWS\\_EM\\_NA\]](#page-22-5)

[SWS\_EM\_02006]

[SWS\_EM\_02071]

[SWS\_EM\_01062] Restart Process Behavior [SWS\_EM\_01107] Function Group name [SWS\_EM\_01108] Function Group State [SWS\_EM\_01109] State References

[SWS\_EM\_02044] State Change in Progress [SWS\_EM\_02049] State Change Failed

[SWS\_EM\_02050] State Information Success

<span id="page-173-0"></span>**C.9.3 Deleted Specification Items in 18-03**

[SWS\_EM\_01017] Application Binary Name

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API [SWS\_EM\_02031] Application State Reporting [SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02051] Machine State change in progress

**Number Heading**

[SWS\_EM\_01056] State Manager [SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_02056] State Change Failed [SWS\_EM\_02057] State Change Successful

4

**Table C.29: Deleted Specification Items in 18-03**

<span id="page-174-3"></span>**C.10 Traceable item history of this document according to**

5

175 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

[SWS\_EM\_02074] Setting Machine State

<span id="page-174-0"></span>**C.9.4 Added Constraints in 18-03**

<span id="page-174-1"></span>**C.9.5 Changed Constraints in 18-03**

<span id="page-174-2"></span>**C.9.6 Deleted Constraints in 18-03**

**AUTOSAR Release 17-10**

<span id="page-174-4"></span>**C.10.1 Added Specification Items in 17-10**

[\[SWS\\_EM\\_01001\]](#page-40-0) Execution Dependency error

[SWS\_EM\_01061] OverrideState API interrupt [SWS\_EM\_01062] RestartProcess behaviour [SWS\_EM\_01107] Function Group name [SWS\_EM\_01108] Function Group State [SWS\_EM\_01109] State References

[SWS\_EM\_01016] RestartProcess API [SWS\_EM\_01018] OverrideState API

[\[SWS\\_EM\\_01032\]](#page-50-0) Machine States

[\[SWS\\_EM\\_01110\]](#page-60-1) Off States

**Number Heading**

none

none

none

4

**Table C.30: Added Specification Items in 17-10**

5

176 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_01111] No reference to Off State

[SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

[SWS\_EM\_02049] State change failed [SWS\_EM\_02050] State change successful

[SWS\_EM\_02056] State change failed [SWS\_EM\_02057] State change successful

[SWS\_EM\_02071]

[\[SWS\\_EM\\_NA\]](#page-22-5)

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02044] Machine State change in progress

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02070] ApplicationReturnType Enumeration

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

<span id="page-175-0"></span>**C.10.2 Changed Specification Items in 17-10**

[SWS\_EM\_01013] Machine State and Function Group State

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-46-2) Startup order [\[SWS\\_EM\\_01002\]](#page-34-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-34-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-34-3) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Application Argument Passing

4

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01050\]](#page-39-0) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-39-1) Shutdown Application Executables

[SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System

[\[SWS\\_EM\\_02002\]](#page-98-3) ApplicationClient::~ApplicationClient API [\[SWS\\_EM\\_02003\]](#page-101-2) ApplicationClient::ReportApplicationState API

[SWS\_EM\_02030] ApplicationClient::ApplicationClient API

**Table C.31: Changed Specification Items in 17-10**

177 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority

[SWS\_EM\_01026] State change [SWS\_EM\_01028] GetState API

[\[SWS\\_EM\\_01041\]](#page-79-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-80-2) Scheduling Other

[SWS\_EM\_01056] State Manager

[\[SWS\\_EM\\_02001\]](#page-97-3)

[SWS\_EM\_02006]

[\[SWS\\_EM\\_01042\]](#page-80-1) Scheduling Round-Robin

[SWS\_EM\_01053] Application State Running [\[SWS\\_EM\\_01055\]](#page-31-1) Application State Termination

[\[SWS\\_EM\\_01060\]](#page-67-0) State change behavior

[\[SWS\\_EM\\_02000\]](#page-94-5) ApplicationState Enumeration

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API

[SWS\_EM\_02031] Application State Reporting

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-55-0) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart

[SWS\_EM\_01030] Start of Application execution [\[SWS\\_EM\\_01033\]](#page-60-0) Application start-up configuration

[SWS\_EM\_01034] Deny State change request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

<span id="page-177-0"></span>**C.10.3 Deleted Specification Items in 17-10**

[SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01029] SetMachineState API

[SWS\_EM\_01052] Application State Initializing [SWS\_EM\_01057] Machine State Change arbitration

**Table C.32: Deleted Specification Items in 17-10**

<span id="page-177-4"></span>**C.11 Traceable item history of this document according to**

5

178 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

[SWS\_EM\_00017] Application Processes

<span id="page-177-1"></span>**C.10.4 Added Constraints in 17-10**

<span id="page-177-2"></span>**C.10.5 Changed Constraints in 17-10**

<span id="page-177-3"></span>**C.10.6 Deleted Constraints in 17-10**

**AUTOSAR Release 17-03**

<span id="page-177-5"></span>**C.11.1 Added Specification Items in 17-03**

[SWS\_EM\_00017] Application Processes

**Number Heading**

[\[SWS\\_EM\\_01000\]](#page-46-2) Startup order [\[SWS\\_EM\\_01002\]](#page-34-1) Idle Process State

**Number Heading**

[SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_99999]

none

none

none

4

**Number Heading**

[SWS\_EM\_01013] Machine State [\[SWS\\_EM\\_01014\]](#page-79-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-80-0) Scheduling priority

[\[SWS\\_EM\\_01003\]](#page-34-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-34-3) Running Process State [SWS\_EM\_01005] Terminating Process State [\[SWS\\_EM\\_01006\]](#page-35-1) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-44-1) Application Argument Passing

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-55-0) Machine State Startup [SWS\_EM\_01024] Machine State Shutdown [SWS\_EM\_01025] Machine State Restart [SWS\_EM\_01026] Machine State change [SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01028] GetMachineState API [SWS\_EM\_01029] SetMachineState API [SWS\_EM\_01030] Start of Application execution [\[SWS\\_EM\\_01033\]](#page-60-0) Application start-up configuration

[SWS\_EM\_01034] Deny SetMachineState API Request [SWS\_EM\_01035] Machine State Restart behavior [SWS\_EM\_01036] Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01050\]](#page-39-0) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-39-1) Shutdown Application Executables

[SWS\_EM\_01056] Machine State Management Application

[SWS\_EM\_01052] Application State Initializing

[SWS\_EM\_01057] Machine State Change arbitration [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-67-0) Machine State change behavior

[SWS\_EM\_01053] Application State Running [\[SWS\\_EM\\_01055\]](#page-31-1) Application State Termination

[\[SWS\\_EM\\_01041\]](#page-79-2) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-80-2) Scheduling Other

[\[SWS\\_EM\\_02000\]](#page-94-5)

[\[SWS\\_EM\\_01042\]](#page-80-1) Scheduling Round-Robin

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

179 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

4

**Table C.33: Added Specification Items in 17-03**

180 of 180 Document ID 721: AUTOSAR\_AP\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_02031] Application State Reporting

<span id="page-179-0"></span>**C.11.2 Changed Specification Items in 17-03**

<span id="page-179-1"></span>**C.11.3 Deleted Specification Items in 17-03**

<span id="page-179-2"></span>**C.11.4 Added Constraints in 17-03**

<span id="page-179-3"></span>**C.11.5 Changed Constraints in 17-03**

<span id="page-179-4"></span>**C.11.6 Deleted Constraints in 17-03**

[\[SWS\\_EM\\_02001\]](#page-97-3) [\[SWS\\_EM\\_02002\]](#page-98-3) [\[SWS\\_EM\\_02003\]](#page-101-2) [SWS\_EM\_02005] [SWS\_EM\_02006] [SWS\_EM\_02007] [SWS\_EM\_02008] [SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_02030]

[SWS\_EM\_99999] [SWS\_OSI\_01007]

none

none

none

none

none