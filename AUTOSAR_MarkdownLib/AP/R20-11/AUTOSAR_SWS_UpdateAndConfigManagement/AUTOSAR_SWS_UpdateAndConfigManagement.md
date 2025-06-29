• Classic Plaftorm update specification

• Refactored UCM Master API • Simplified UCM Master State

• Detailed campaign history

• Introduced UCM Master concept • Software Package state machine updated for processing while

• Reviewed UCM State Machine • Added new security analysis

• Changed Document Status from

• Updating Package Management

• New requirements for robustness

• Fixing errors in chapter Service

• Improving specification item atomicity

for UCM Master

Machine

information

streaming

appendix

Final to published

state machine

against reset

Interfaces

1 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Configuration Management

**Document Title** Specification of Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

Management

• Updated interaction other functional clusters like PER and EMO/SM • Introduction of vehicle package

• Extended and updated service

• Introduction of Software Package • Introduction to securing update

distribution

interface

process

2 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

• Initial release

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other functional clusters](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-25-0) 26

[7.1 UCM](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.1 Software Cluster lifecycle](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26 [7.1.2 Technical Overview](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.2.1 Software Package Management](#page-27-0) . . . . . . . . . . . 28 [7.1.2.2 Runtime dependencies](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.1.2.3 Update scope and State Management](#page-30-1) . . . . . . . . 31 [7.1.3 Transferring Software Packages](#page-31-0) . . . . . . . . . . . . . . . . 32 [7.1.4 Processing of Software Packages from a stream](#page-36-0) . . . . . . . 37 [7.1.5 Processing Software Packages](#page-37-0) . . . . . . . . . . . . . . . . . 38 [7.1.6 Activation and Rollback](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [7.1.6.1 Activation](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.6.2 Rollback](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.1.6.3 Boot options](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.1.6.4 Finishing activation](#page-42-1) . . . . . . . . . . . . . . . . . . . 43 [7.1.7 Status Reporting](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.1.8 Robustness against reset](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [7.1.8.1 Boot monitoring](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48 [7.1.9 History](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.10 Version Reporting](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.1.11 Securing Software Updates](#page-48-1) . . . . . . . . . . . . . . . . . . . 49 [7.1.12 Functional cluster lifecycle](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [7.1.12.1 Shutdown behaviour](#page-49-1) . . . . . . . . . . . . . . . . . . 50

[7.2 UCM Master](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

4 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[4.1 Known Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Interfaces to Adaptive State Management](#page-12-1) . . . . . . . . . . . . . . . . 13 [5.2 UCM service over ara::com](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Interfaces to Adaptive Crypto Interface](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [5.4 Interfaces to Identity and Access Management](#page-13-0) . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Further applicable specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

Management

[7.2.1 UCM Master Functional Cluster lifecycle](#page-50-1) . . . . . . . . . . . 51 [7.2.2 Technical Overview](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.2.3 UCM Master general behaviour](#page-51-0) . . . . . . . . . . . . . . . . 52 [7.2.4 UCM identification](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.2.5 UCM Master Software Packages transfer or streaming](#page-52-1) . . . . 53 [7.2.6 Adaptive Applications interacting with UCM Master](#page-54-0) . . . . . . 55 [7.2.6.1 OTA Client](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.2.6.2 Vehicle Driver Interface](#page-55-0) . . . . . . . . . . . . . . . . 56 [7.2.6.3 Vehicle State Manager](#page-56-0) . . . . . . . . . . . . . . . . . 57 [7.2.6.4 Flashing Adapter](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [7.2.7 Non Adaptive Platform update](#page-58-0) . . . . . . . . . . . . . . . . . 59 [7.2.7.1 D-PDU API implementation support](#page-58-1) . . . . . . . . . 59 [7.2.7.2 Not required D-PDU API concepts](#page-59-0) . . . . . . . . . . 60 [7.2.7.3 Not required D-PDU API functions](#page-59-1) . . . . . . . . . . 60 [7.2.8 Status reporting](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.2.8.1 States](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.2.8.2 States Transitions](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [7.2.9 Campaign Reporting](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [7.2.10 Content of Vehicle Package](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [7.2.11 Vehicle update security and confidentiality](#page-69-0) . . . . . . . . . . 70

[8 API specification](#page-70-0) 71

[9 Service Interfaces](#page-71-0) 72

5 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[9.1 Type definitions](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.1 UCMIdentifierType](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.2 TransferIdType](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.3 SwNameType](#page-71-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.4 SwNameVectorType](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [9.1.5 StrongRevisionLabelString](#page-72-1) . . . . . . . . . . . . . . . . . . . 73 [9.1.6 SwNameVersionType](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . 73 [9.1.7 SwNameVersionVectorType](#page-72-3) . . . . . . . . . . . . . . . . . . . 73 [9.1.8 ByteVectorType](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [9.1.9 SwPackageStateType](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74 [9.1.10 SwPackageInfoType](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . 74 [9.1.11 SwPackageInfoVectorType](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [9.1.12 SwDescType](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.1.13 SwDescVectorType](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . 76 [9.1.14 SwClusterStateType](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . 76 [9.1.15 SwClusterInfoType](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . 76 [9.1.16 SwClusterInfoVectorType](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [9.1.17 PackageManagerStatusType](#page-76-1) . . . . . . . . . . . . . . . . . . 77 [9.1.18 ActionType](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.1.19 ResultType](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.1.20 GetHistoryType](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.1.21 GetHistoryVectorType](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.22 CampaignHistoryType](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . 79

Management

[9.1.23 CampaignErrorType](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.24 CampaignFailureType](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.25 UCMStepErrorType](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.26 SoftwarePackageStepType](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 [9.1.27 HistoryVectorType](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.28 CampaignStateType](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.29 TransferStateType](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.30 SafetyPolicyType](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.2 Provided Service Interfaces](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . 83 [9.2.1 Package Management](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [9.2.2 Vehicle Package Management](#page-89-0) . . . . . . . . . . . . . . . . . 90 [9.2.3 Vehicle Driver Application Interface](#page-96-0) . . . . . . . . . . . . . . 97 [9.2.4 Vehicle State Manager](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 [9.3 Required Interface](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [9.3.1 State Management Update Request](#page-101-1) . . . . . . . . . . . . . . 102 [9.4 Application Errors](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [9.4.1 Application Error Domain](#page-101-3) . . . . . . . . . . . . . . . . . . . . 102 [9.4.1.1 UCMErrorDomain](#page-101-4) . . . . . . . . . . . . . . . . . . . 102

[10 Sequence diagrams](#page-103-0) 104

[A Mentioned Manifest Elements](#page-110-0) 111

[B Interfaces to other Functional Clusters \(informative\)](#page-117-0) 118

[C Packages distribution within vehicle detailed sequence examples](#page-118-0) 119

[D Security Analysis of Installation and Update](#page-126-0) 127

6 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[D.1 Securing Software Package](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . 127

[C.1 Collect information of present Software Clusters in vehicle](#page-118-1) . . . . . . . 119 [C.2 Action computation](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [C.2.1 Pull package from Backend into vehicle](#page-119-0) . . . . . . . . . . . . 120 [C.2.2 Push package from backend into vehicle](#page-119-1) . . . . . . . . . . . 120 [C.3 Packages transfer from backend into targeted UCM](#page-121-0) . . . . . . . . . . . 122 [C.4 Package processing](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [C.5 Package activation](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [C.6 Package rollback](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [C.7 Campaign reporting](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126

[B.1 Overview](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [B.2 Interfaces Tables](#page-117-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [B.2.1 UCM update notification](#page-117-3) . . . . . . . . . . . . . . . . . . . . . 118

[10.1 Update process](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2 Data transmission](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.3 Package processing](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.4 Activation](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [10.5 Failing activation](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [10.6 UCM Master simplified vehicle update](#page-109-0) . . . . . . . . . . . . . . . . . . 110

Management

[D.2 Securing Calls to UCM](#page-126-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [D.3 Suppressing Call to UCM](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . 128 [D.4 Resource Starvation](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [D.5 Zombie Sessions](#page-127-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128

[E History of Constraints and Specification Items](#page-129-0) 130

7 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[to AUTOSAR Release R19-11.](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . 130 [E.1.1 Added Traceables in R19-11](#page-129-2) . . . . . . . . . . . . . . . . . . 130 [E.1.2 Changed Traceables in R19-11](#page-132-0) . . . . . . . . . . . . . . . . . 133 [E.1.3 Deleted Traceables in R19-11](#page-132-1) . . . . . . . . . . . . . . . . . 133 [E.1.4 Added Constraints in R19-11](#page-133-0) . . . . . . . . . . . . . . . . . . 134 [E.1.5 Changed Constraints in R19-11](#page-133-1) . . . . . . . . . . . . . . . . 134 [E.1.6 Deleted Constraints in R19-11](#page-133-2) . . . . . . . . . . . . . . . . . 134

[E.1 Constraint and Specification Item History of this document according](#page-129-1)

Management

<span id="page-7-0"></span>**1 Introduction and functional overview**

dynamic nature of the [AUTOSAR Adaptive Platform](#page-8-1).

• Receiving and buffering software updates

• Validating the outcome of a software update

Management does not have to be located on the same ECU.

for:

tion

ure

above.

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-8-1) Services. Update and Configuration Management has the responsibility of installing, updating and removing software on an [AUTOSAR Adaptive Platform](#page-8-1) in a safe and secure way while not sacrificing the

The Update and Configuration Management functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-8-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1), the Update and Configuration Management is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined

In order to allow flexibility in how Update and Configuration Management is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster Update and Configuration

8 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

<span id="page-8-20"></span><span id="page-8-15"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration VCI Vehicle Communication Interface

<span id="page-8-28"></span><span id="page-8-27"></span>RDF Root Description File MDF Module Description File

technical term. And to refer to the correct document.

<span id="page-8-22"></span><span id="page-8-14"></span><span id="page-8-9"></span><span id="page-8-5"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-1"></span>Adaptive Application see [\[1\]](#page-9-3) AUTOSAR Glossary Application see [\[1\]](#page-9-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-9-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-9-3) AUTOSAR Glossary Electronic Control Unit see [\[1\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-9-3) AUTOSAR Glossary Manifest see [\[1\]](#page-9-3) AUTOSAR Glossary Executable see [\[1\]](#page-9-3) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-9-3) AUTOSAR Glossary Machine see [\[1\]](#page-9-3) AUTOSAR Glossary Service see [\[1\]](#page-9-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-9-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-9-3) AUTOSAR Glossary

**Term Description**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the UCM module

<span id="page-8-12"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-8-23"></span>OTA Client OTA Client is an Adaptive Application in communication with Backend Over The Air

<span id="page-8-24"></span>D-PDU API Diagnostic Protocol Data Unit Application Programming Interface

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

campaign in a vehicle

<span id="page-8-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

<span id="page-8-21"></span>Backend Backend is a server hosting Software Packages

<span id="page-8-26"></span><span id="page-8-25"></span>MVCI Modular Vehicle Communication Interface

<span id="page-8-18"></span><span id="page-8-17"></span><span id="page-8-8"></span><span id="page-8-7"></span><span id="page-8-6"></span>Execution Management see [\[2\]](#page-9-4) AUTOSAR Execution Management MachineFG see [\[2\]](#page-9-4) AUTOSAR Execution Management State Management see [\[3\]](#page-9-5) AUTOSAR State Management Function Group see [\[3\]](#page-9-5) AUTOSAR State Management

<span id="page-8-13"></span><span id="page-8-11"></span><span id="page-8-10"></span>Software Cluster see [\[1\]](#page-9-3) AUTOSAR Glossary Software Package see [\[1\]](#page-9-3) AUTOSAR Glossary Vehicle Package see [\[1\]](#page-9-3) AUTOSAR Glossary

<span id="page-8-19"></span><span id="page-8-16"></span>Communication Management see [\[4\]](#page-9-6) AUTOSAR Communication Management

**Table 2.1: Reference to Technical Terms**

9 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-9-11"></span>[9] Specification of Manifest

<span id="page-9-13"></span>[11] Specification of Persistency

<span id="page-9-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-9-1)

AUTOSAR\_SWS\_Persistency

<span id="page-9-4"></span>[2] Specification of Execution Management

AUTOSAR\_SWS\_StateManagement

<span id="page-9-5"></span>[3] Specification of State Management

AUTOSAR\_SWS\_Cryptography

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-6"></span>[4] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-9-7"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-9-8"></span>[6] Specification of Cryptography for Adaptive Platform

<span id="page-9-9"></span>[7] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR\_SWS\_PlatformHealthManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-12"></span>[10] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-9-10"></span>[8] Requirements on Update and Configuration Management

<span id="page-9-14"></span>[12] Specification of Platform Health Management for Adaptive Platform

10 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

Management

<span id="page-10-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-8-2).

AUTOSAR provides a general specification [\[5\]](#page-9-7) which is also applicable for [UCM](#page-8-2). The specification RS General shall be considered as additional and required specification

11 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-11-0"></span>**4 Constraints and assumptions**

[UCM](#page-8-2) is not responsible to initiate the update process. [UCM](#page-8-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR](#page-8-1)

The [UCM](#page-8-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-8-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-8-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-8-1). [UCM](#page-8-2) can update [Adaptive Applications](#page-8-4), the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters and the under-

The [UCM](#page-8-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The [UCM](#page-8-2) do not support update of [ECU](#page-8-5)s not supporting ARA::COM or UDS with aligned

12 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Adaptive Platforms](#page-8-1) or [AUTOSAR Classic Platforms](#page-8-3) within the vehicle.

have to be transferred to [UCM](#page-8-2) by using the provided ara::com interface.

<span id="page-11-1"></span>**4.1 Known Limitations**

lying OS.

tween [UCM](#page-8-2) and its user.

diagnostic flash sequence support.

No restrictions to applicability.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

Management

<span id="page-12-0"></span>**5 Dependencies to other functional clusters**

middleware.

Software Package A

SoftwareCluster Executables

Data Manifests

Software Package Manifest

Authentication tag

Signed container

The [UCM](#page-8-2) functional cluster expose services to client applications via the ara::com

UCM Client

ara::com

Posix

<span id="page-12-1"></span>**5.1 Interfaces to Adaptive State Management**

the newly installed, updated or removed software.

[State Management](#page-8-7)), before starting the update.

<span id="page-12-3"></span>**5.3 Interfaces to Adaptive Crypto Interface**

integrity and authenticity and to decrypt confidential update data.

<span id="page-12-2"></span>**5.2 UCM service over ara::com**

**Figure 5.1: [UCM](#page-8-2) dependencies to other [Functional Clusters](#page-8-6).**

[UCM](#page-8-2) relies on [State Management](#page-8-7) and its provided UpdateRequest Service Interface to perform the necessary Function Group state changes needed to activate

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine state, by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The Adaptive Application accessing the [UCM](#page-8-2), should make sure that the platform is switched to this state (using interfaces from

The [UCM](#page-8-2) shall provide a service interface over ara::com using methods and fields.

[UCM](#page-8-2) uses Crypto Interface for [AUTOSAR Adaptive Platform](#page-8-1) [\[6\]](#page-9-8) to verify package

13 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

AUTOSAR AP R20-11

Dependencies to Functional Clusters

Identity & Access Management

Persistency Crypto API State Management

<span id="page-13-0"></span>**5.4 Interfaces to Identity and Access Management**

interface [PackageManagement](#page-82-2).

Identity and Access Management [\[7\]](#page-9-9) controls the [UCM](#page-8-2)'s Clients access to [UCM](#page-8-2)'s service

14 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

[\[SWS\\_UCM\\_00202\]](#page-48-2)

[\[SWS\\_UCM\\_00242\]](#page-41-1)

[\[SWS\\_UCM\\_00001\]](#page-37-1) [\[SWS\\_UCM\\_00017\]](#page-44-0) [\[SWS\\_UCM\\_00073\]](#page-82-3) [\[SWS\\_UCM\\_00099\]](#page-31-1) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00137\]](#page-37-2) [\[SWS\\_UCM\\_00165\]](#page-36-1) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00240\]](#page-42-2)

[\[SWS\\_UCM\\_00004\]](#page-48-3) [\[SWS\\_UCM\\_00038\]](#page-73-3) [\[SWS\\_UCM\\_00039\]](#page-73-4) [\[SWS\\_UCM\\_00040\]](#page-74-2) [\[SWS\\_UCM\\_00071\]](#page-71-5) [\[SWS\\_UCM\\_00077\]](#page-75-3) [\[SWS\\_UCM\\_00078\]](#page-75-4) [\[SWS\\_UCM\\_00079\]](#page-76-2) [\[SWS\\_UCM\\_00112\]](#page-29-0) [\[SWS\\_UCM\\_00130\]](#page-30-2) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00174\]](#page-72-4) [\[SWS\\_UCM\\_00175\]](#page-72-5) [\[SWS\\_UCM\\_00176\]](#page-72-6) [\[SWS\\_UCM\\_00177\]](#page-72-7) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00185\]](#page-48-4) [\[SWS\\_UCM\\_00186\]](#page-74-3) [\[SWS\\_UCM\\_00187\]](#page-75-5) [\[SWS\\_UCM\\_00190\]](#page-29-1) [\[SWS\\_UCM\\_01114\]](#page-81-2)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-29-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-48-5)

[\[SWS\\_UCM\\_00017\]](#page-44-0) [\[SWS\\_UCM\\_00165\]](#page-36-1) [\[SWS\\_UCM\\_00257\]](#page-31-2)

<span id="page-14-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[8\]](#page-9-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software on [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

version information for an [AUTOSAR Adaptive](#page-8-1)

support a Trusted Platform.

coordinate and control multiple sets of [Applications](#page-8-9).

<span id="page-14-5"></span>**[RS\_EM\_00014]** [Execution Management](#page-8-8) shall

<span id="page-14-2"></span>**[RS\_UCM\_00001]** [UCM](#page-8-2) shall support installing new

<span id="page-14-4"></span>**[RS\_SM\_00001]** [State Management](#page-8-7) shall

<span id="page-14-1"></span>**[RS\_UCM\_00002]** [UCM](#page-8-2) shall support reporting

<span id="page-14-3"></span>**[RS\_UCM\_00003]** [UCM](#page-8-2) shall support updating

Platform

installed software on Adaptive

15 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Platform](#page-8-1)

Management

[\[SWS\\_UCM\\_00001\]](#page-37-1) [\[SWS\\_UCM\\_00137\]](#page-37-2) [\[SWS\\_UCM\\_00165\]](#page-36-1) [\[SWS\\_UCM\\_00184\]](#page-30-3)

[\[SWS\\_UCM\\_00001\]](#page-37-1) [\[SWS\\_UCM\\_00137\]](#page-37-2)

[\[SWS\\_UCM\\_00028\]](#page-35-0) [\[SWS\\_UCM\\_00038\]](#page-73-3) [\[SWS\\_UCM\\_00039\]](#page-73-4) [\[SWS\\_UCM\\_00040\]](#page-74-2) [\[SWS\\_UCM\\_00077\]](#page-75-3) [\[SWS\\_UCM\\_00078\]](#page-75-4) [\[SWS\\_UCM\\_00079\]](#page-76-2) [\[SWS\\_UCM\\_00136\]](#page-101-5) [\[SWS\\_UCM\\_00200\]](#page-37-3) [\[SWS\\_UCM\\_00209\]](#page-35-1) [\[SWS\\_UCM\\_00230\]](#page-38-0) [\[SWS\\_UCM\\_00250\]](#page-35-2)

[\[SWS\\_UCM\\_00026\]](#page-40-2) [\[SWS\\_UCM\\_00027\]](#page-40-3) [\[SWS\\_UCM\\_00120\]](#page-30-4) [\[SWS\\_UCM\\_00136\]](#page-101-5) [\[SWS\\_UCM\\_00161\]](#page-39-0) [\[SWS\\_UCM\\_00201\]](#page-40-4) [\[SWS\\_UCM\\_00231\]](#page-38-1) [\[SWS\\_UCM\\_00232\]](#page-38-2) [\[SWS\\_UCM\\_00260\]](#page-44-1)

[\[SWS\\_UCM\\_00005\]](#page-41-2) [\[SWS\\_UCM\\_00024\]](#page-39-1) [\[SWS\\_UCM\\_00107\]](#page-40-5) [\[SWS\\_UCM\\_00110\]](#page-41-3) [\[SWS\\_UCM\\_00111\]](#page-46-0) [\[SWS\\_UCM\\_00126\]](#page-46-1) [\[SWS\\_UCM\\_00127\]](#page-47-3) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00146\]](#page-46-2) [\[SWS\\_UCM\\_00155\]](#page-46-3) [\[SWS\\_UCM\\_00162\]](#page-46-4) [\[SWS\\_UCM\\_00163\]](#page-46-5) [\[SWS\\_UCM\\_00164\]](#page-47-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00264\]](#page-46-6)

**Requirement Description Satisfied by**

persistent data owned by uninstalled software is deleted

[Package](#page-8-10) authenticity and integrity using strong cryptographic techniques

dependencies are fulfilled

mechanism in case of failed

16 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

software on [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

<span id="page-15-0"></span>**[RS\_UCM\_00004]** [UCM](#page-8-2) shall support uninstalling

<span id="page-15-3"></span>**[RS\_UCM\_00005]** [UCM](#page-8-2) shall make sure that

<span id="page-15-2"></span>**[RS\_UCM\_00006]** [UCM](#page-8-2) shall verify [Software](#page-8-10)

<span id="page-15-1"></span>**[RS\_UCM\_00007]** [UCM](#page-8-2) shall check that software

<span id="page-15-4"></span>**[RS\_UCM\_00008]** [UCM](#page-8-2) shall support a recovery

update process

Management

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-29-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-48-5)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-29-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-48-5)

[\[SWS\\_UCM\\_00029\]](#page-38-3) [\[SWS\\_UCM\\_00038\]](#page-73-3) [\[SWS\\_UCM\\_00039\]](#page-73-4) [\[SWS\\_UCM\\_00040\]](#page-74-2) [\[SWS\\_UCM\\_00077\]](#page-75-3) [\[SWS\\_UCM\\_00078\]](#page-75-4) [\[SWS\\_UCM\\_00079\]](#page-76-2) [\[SWS\\_UCM\\_00104\]](#page-38-4) [\[SWS\\_UCM\\_00136\]](#page-101-5) [\[SWS\\_UCM\\_00207\]](#page-34-0) [\[SWS\\_UCM\\_00209\]](#page-35-1) [\[SWS\\_UCM\\_00213\]](#page-36-3) [\[SWS\\_UCM\\_01306\]](#page-68-0)

[\[SWS\\_UCM\\_00030\]](#page-48-6) [\[SWS\\_UCM\\_00038\]](#page-73-3) [\[SWS\\_UCM\\_00039\]](#page-73-4) [\[SWS\\_UCM\\_00040\]](#page-74-2) [\[SWS\\_UCM\\_00077\]](#page-75-3) [\[SWS\\_UCM\\_00078\]](#page-75-4) [\[SWS\\_UCM\\_00079\]](#page-76-2) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00185\]](#page-48-4) [\[SWS\\_UCM\\_00186\]](#page-74-3) [\[SWS\\_UCM\\_00187\]](#page-75-5) [\[SWS\\_UCM\\_00191\]](#page-25-3) [\[SWS\\_UCM\\_00192\]](#page-25-4) [\[SWS\\_UCM\\_00193\]](#page-25-5) [\[SWS\\_UCM\\_00194\]](#page-25-6) [\[SWS\\_UCM\\_00195\]](#page-26-1) [\[SWS\\_UCM\\_00196\]](#page-26-2) [\[SWS\\_UCM\\_00197\]](#page-26-3) [\[SWS\\_UCM\\_00198\]](#page-26-4) [\[SWS\\_UCM\\_00199\]](#page-26-5)

[\[SWS\\_UCM\\_00038\]](#page-73-3) [\[SWS\\_UCM\\_00039\]](#page-73-4) [\[SWS\\_UCM\\_00040\]](#page-74-2) [\[SWS\\_UCM\\_00069\]](#page-36-2) [\[SWS\\_UCM\\_00077\]](#page-75-3) [\[SWS\\_UCM\\_00078\]](#page-75-4) [\[SWS\\_UCM\\_00079\]](#page-76-2) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1)

**Requirement Description Satisfied by**

[Software Packages](#page-8-10) downloaded for [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

software versions which have been installed and will be

activated when new versions are

<span id="page-16-1"></span>**[RS\_UCM\_00010]** [UCM](#page-8-2) shall support reporting of

<span id="page-16-0"></span>**[RS\_UCM\_00011]** [UCM](#page-8-2) shall support reporting

activated

<span id="page-16-2"></span>**[RS\_UCM\_00012]** [UCM](#page-8-2) shall check the consistency

[Package](#page-8-10)

of transferred [Software](#page-8-10)

17 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

[\[SWS\\_UCM\\_00007\]](#page-33-0) [\[SWS\\_UCM\\_00008\]](#page-34-1) [\[SWS\\_UCM\\_00010\]](#page-34-2) [\[SWS\\_UCM\\_00087\]](#page-34-3) [\[SWS\\_UCM\\_00088\]](#page-33-1) [\[SWS\\_UCM\\_00092\]](#page-35-3) [\[SWS\\_UCM\\_00098\]](#page-35-4) [\[SWS\\_UCM\\_00136\]](#page-101-5) [\[SWS\\_UCM\\_00140\]](#page-33-2) [\[SWS\\_UCM\\_00145\]](#page-34-4) [\[SWS\\_UCM\\_00206\]](#page-34-5) [\[SWS\\_UCM\\_00217\]](#page-37-4) [\[SWS\\_UCM\\_00243\]](#page-34-6) [\[SWS\\_UCM\\_01011\]](#page-52-2) [\[SWS\\_UCM\\_01012\]](#page-53-0)

[\[SWS\\_UCM\\_00136\]](#page-101-5) [\[SWS\\_UCM\\_00204\]](#page-34-7) [\[SWS\\_UCM\\_00205\]](#page-34-8) [\[SWS\\_UCM\\_00211\]](#page-35-5) [\[SWS\\_UCM\\_00243\]](#page-34-6)

[\[SWS\\_UCM\\_00020\]](#page-42-3) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1)

[\[SWS\\_UCM\\_00184\]](#page-30-3)

[\[SWS\\_UCM\\_00021\]](#page-35-6) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00259\]](#page-42-4)

**Requirement Description Satisfied by**

process and store the [Software Package](#page-8-10) and

amount of data has been transferred for the [Software](#page-8-10)

processing has finished

updating the persistent data storage for an Adaptive

application has been installed,

18 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

updated or uninstalled

data after [Software Package](#page-8-10)

associated data

enough resources to receive,

<span id="page-17-1"></span>**[RS\_UCM\_00013]** [UCM](#page-8-2) shall check that it has

<span id="page-17-2"></span>**[RS\_UCM\_00014]** [UCM](#page-8-2) shall check that correct

[Package](#page-8-10)

<span id="page-17-4"></span>**[RS\_UCM\_00015]** [UCM](#page-8-2) shall remove all unneeded

<span id="page-17-0"></span>**[RS\_UCM\_00017]** [UCM](#page-8-2) shall support installing and

Application

<span id="page-17-3"></span>**[RS\_UCM\_00018]** [UCM](#page-8-2) shall announce when an

Management

[\[SWS\\_UCM\\_00007\]](#page-33-0) [\[SWS\\_UCM\\_00008\]](#page-34-1) [\[SWS\\_UCM\\_00010\]](#page-34-2) [\[SWS\\_UCM\\_00031\]](#page-71-6) [\[SWS\\_UCM\\_00075\]](#page-35-7) [\[SWS\\_UCM\\_00087\]](#page-34-3) [\[SWS\\_UCM\\_00088\]](#page-33-1) [\[SWS\\_UCM\\_00092\]](#page-35-3) [\[SWS\\_UCM\\_00093\]](#page-35-8) [\[SWS\\_UCM\\_00098\]](#page-35-4) [\[SWS\\_UCM\\_00140\]](#page-33-2) [\[SWS\\_UCM\\_00145\]](#page-34-4) [\[SWS\\_UCM\\_00148\]](#page-35-9) [\[SWS\\_UCM\\_00203\]](#page-34-9) [\[SWS\\_UCM\\_00204\]](#page-34-7) [\[SWS\\_UCM\\_00205\]](#page-34-8) [\[SWS\\_UCM\\_00206\]](#page-34-5) [\[SWS\\_UCM\\_00208\]](#page-34-10) [\[SWS\\_UCM\\_00212\]](#page-36-4) [\[SWS\\_UCM\\_00214\]](#page-36-5) [\[SWS\\_UCM\\_00215\]](#page-36-6) [\[SWS\\_UCM\\_00216\]](#page-36-7)

[\[SWS\\_UCM\\_00003\]](#page-38-5) [\[SWS\\_UCM\\_00167\]](#page-37-5) [\[SWS\\_UCM\\_00233\]](#page-39-2) [\[SWS\\_UCM\\_00234\]](#page-39-3) [\[SWS\\_UCM\\_00235\]](#page-39-4) [\[SWS\\_UCM\\_00236\]](#page-39-5) [\[SWS\\_UCM\\_00237\]](#page-39-6) [\[SWS\\_UCM\\_00238\]](#page-41-4) [\[SWS\\_UCM\\_00239\]](#page-42-5)

[\[SWS\\_UCM\\_00022\]](#page-40-6) [\[SWS\\_UCM\\_00025\]](#page-40-7) [\[SWS\\_UCM\\_00094\]](#page-42-6) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00241\]](#page-41-5) [\[SWS\\_UCM\\_00259\]](#page-42-4) [\[SWS\\_UCM\\_00260\]](#page-44-1)

[\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1)

[\[SWS\\_UCM\\_00018\]](#page-38-6) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00220\]](#page-38-7)

**Requirement Description Satisfied by**

transfers multiple [Software](#page-8-10)

<span id="page-18-0"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

[Packages](#page-8-10)

<span id="page-18-1"></span>**[RS\_UCM\_00020]** [UCM](#page-8-2) shall support cancellation of

<span id="page-18-3"></span>**[RS\_UCM\_00021]** [UCM](#page-8-2) shall support atomic

<span id="page-18-4"></span>**[RS\_UCM\_00022]** [UCM](#page-8-2) shall support logging of the

<span id="page-18-2"></span>**[RS\_UCM\_00023]** [UCM](#page-8-2) shall provide an interface to

an update or install operation

activation of installed or updated

update or installation process

read progress of the update

19 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Software Clusters](#page-8-11)

Management

[\[SWS\\_UCM\\_00019\]](#page-43-1) [\[SWS\\_UCM\\_00044\]](#page-76-3) [\[SWS\\_UCM\\_00080\]](#page-44-2) [\[SWS\\_UCM\\_00081\]](#page-44-3) [\[SWS\\_UCM\\_00083\]](#page-44-4) [\[SWS\\_UCM\\_00084\]](#page-44-5) [\[SWS\\_UCM\\_00085\]](#page-45-0) [\[SWS\\_UCM\\_00086\]](#page-43-2) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00147\]](#page-47-5) [\[SWS\\_UCM\\_00149\]](#page-44-6) [\[SWS\\_UCM\\_00150\]](#page-44-7) [\[SWS\\_UCM\\_00151\]](#page-44-8) [\[SWS\\_UCM\\_00152\]](#page-44-9) [\[SWS\\_UCM\\_00153\]](#page-44-10) [\[SWS\\_UCM\\_00154\]](#page-45-1) [\[SWS\\_UCM\\_00166\]](#page-36-8) [\[SWS\\_UCM\\_00168\]](#page-37-6) [\[SWS\\_UCM\\_00169\]](#page-37-7) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00258\]](#page-31-3)

[\[SWS\\_UCM\\_00007\]](#page-33-0) [\[SWS\\_UCM\\_00008\]](#page-34-1) [\[SWS\\_UCM\\_00010\]](#page-34-2) [\[SWS\\_UCM\\_00031\]](#page-71-6) [\[SWS\\_UCM\\_00032\]](#page-73-5) [\[SWS\\_UCM\\_00087\]](#page-34-3) [\[SWS\\_UCM\\_00088\]](#page-33-1) [\[SWS\\_UCM\\_00092\]](#page-35-3) [\[SWS\\_UCM\\_00098\]](#page-35-4) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00140\]](#page-33-2) [\[SWS\\_UCM\\_00145\]](#page-34-4) [\[SWS\\_UCM\\_00165\]](#page-36-1) [\[SWS\\_UCM\\_00166\]](#page-36-8) [\[SWS\\_UCM\\_00167\]](#page-37-5) [\[SWS\\_UCM\\_00168\]](#page-37-6) [\[SWS\\_UCM\\_00169\]](#page-37-7) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00217\]](#page-37-4) [\[SWS\\_UCM\\_00219\]](#page-38-8) [\[SWS\\_UCM\\_00243\]](#page-34-6)

**Requirement Description Satisfied by**

read the state of [UCM](#page-8-2)

<span id="page-19-0"></span>**[RS\_UCM\_00024]** [UCM](#page-8-2) shall provide an interface to

<span id="page-19-1"></span>**[RS\_UCM\_00025]** [UCM](#page-8-2) shall support receiving of

[Software Package](#page-8-10) data

20 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

[\[SWS\\_UCM\\_00017\]](#page-44-0) [\[SWS\\_UCM\\_00044\]](#page-76-3) [\[SWS\\_UCM\\_00122\]](#page-28-0) [\[SWS\\_UCM\\_00184\]](#page-30-3) [\[SWS\\_UCM\\_00218\]](#page-37-8) [\[SWS\\_UCM\\_00219\]](#page-38-8) [\[SWS\\_UCM\\_00240\]](#page-42-2) [\[SWS\\_UCM\\_00257\]](#page-31-2) [\[SWS\\_UCM\\_00258\]](#page-31-3) [\[SWS\\_UCM\\_00261\]](#page-45-2) [\[SWS\\_UCM\\_00262\]](#page-45-3) [\[SWS\\_UCM\\_00263\]](#page-45-4)

[\[SWS\\_UCM\\_00157\]](#page-47-6) [\[SWS\\_UCM\\_00158\]](#page-47-7)

[\[SWS\\_UCM\\_00100\]](#page-31-4) [\[SWS\\_UCM\\_00245\]](#page-28-1)

[\[SWS\\_UCM\\_00101\]](#page-31-5) [\[SWS\\_UCM\\_00245\]](#page-28-1)

[\[SWS\\_UCM\\_00107\]](#page-40-5) [\[SWS\\_UCM\\_00111\]](#page-46-0) [\[SWS\\_UCM\\_00126\]](#page-46-1) [\[SWS\\_UCM\\_00127\]](#page-47-3) [\[SWS\\_UCM\\_00146\]](#page-46-2) [\[SWS\\_UCM\\_00155\]](#page-46-3) [\[SWS\\_UCM\\_00162\]](#page-46-4) [\[SWS\\_UCM\\_00163\]](#page-46-5) [\[SWS\\_UCM\\_00164\]](#page-47-4) [\[SWS\\_UCM\\_00260\]](#page-44-1) [\[SWS\\_UCM\\_00264\]](#page-46-6)

[\[SWS\\_UCM\\_00103\]](#page-48-7)

[\[SWS\\_UCM\\_00115\]](#page-47-8) [\[SWS\\_UCM\\_00131\]](#page-82-4) [\[SWS\\_UCM\\_00132\]](#page-77-3) [\[SWS\\_UCM\\_00133\]](#page-77-4) [\[SWS\\_UCM\\_00134\]](#page-77-5) [\[SWS\\_UCM\\_00135\]](#page-78-3) [\[SWS\\_UCM\\_00160\]](#page-47-9) [\[SWS\\_UCM\\_00181\]](#page-90-0) [\[SWS\\_UCM\\_00182\]](#page-96-1) [\[SWS\\_UCM\\_00183\]](#page-100-1) [\[SWS\\_UCM\\_00190\]](#page-29-1) [\[SWS\\_UCM\\_01177\]](#page-80-3) [\[SWS\\_UCM\\_01178\]](#page-81-3)

[\[SWS\\_UCM\\_01101\]](#page-54-2) [\[SWS\\_UCM\\_01102\]](#page-54-3) [\[SWS\\_UCM\\_01103\]](#page-54-4) [\[SWS\\_UCM\\_01120\]](#page-56-1) [\[SWS\\_UCM\\_01218\]](#page-64-1) [\[SWS\\_UCM\\_01304\]](#page-69-1)

**Requirement Description Satisfied by**

recover from unexpected

underlying Operating System

arbitrary previous version of an Adaptive Application or the

reporting version information of

21 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

a complete vehicle

return [UCM](#page-8-2)'s action history

updated software during

Functional Clusters

new [Software Packages](#page-8-10), updates and removal of existing Software Packages sequentially

<span id="page-20-0"></span>**[RS\_UCM\_00026]** [UCM](#page-8-2) shall process installation of

<span id="page-20-5"></span>**[RS\_UCM\_00027]** [UCM](#page-8-2) shall be able to safely

<span id="page-20-1"></span>**[RS\_UCM\_00028]** [UCM](#page-8-2) shall support updating

interruption.

<span id="page-20-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-20-4"></span>**[RS\_UCM\_00030]** [UCM](#page-8-2) shall be able to verify the

activation

<span id="page-20-6"></span>**[RS\_UCM\_00031]** [UCM](#page-8-2) shall prevent installation of

<span id="page-20-3"></span>**[RS\_UCM\_00032]** [UCM](#page-8-2) shall provide an interface to

<span id="page-20-7"></span>**[RS\_UCM\_00033]** [UCM Master](#page-8-12) shall support

Adaptive Platform

Management

[\[SWS\\_UCM\\_00251\]](#page-78-4) [\[SWS\\_UCM\\_00252\]](#page-78-5) [\[SWS\\_UCM\\_00253\]](#page-79-2) [\[SWS\\_UCM\\_00254\]](#page-80-4) [\[SWS\\_UCM\\_00255\]](#page-80-5) [\[SWS\\_UCM\\_00256\]](#page-79-3) [\[SWS\\_UCM\\_01247\]](#page-66-1) [\[SWS\\_UCM\\_01248\]](#page-66-2) [\[SWS\\_UCM\\_01266\]](#page-66-3) [\[SWS\\_UCM\\_01267\]](#page-66-4) [\[SWS\\_UCM\\_01268\]](#page-66-5) [\[SWS\\_UCM\\_01269\]](#page-67-1)

[\[SWS\\_UCM\\_00178\]](#page-89-1) [\[SWS\\_UCM\\_00210\]](#page-63-0) [\[SWS\\_UCM\\_01006\]](#page-52-3) [\[SWS\\_UCM\\_01007\]](#page-53-1) [\[SWS\\_UCM\\_01008\]](#page-53-2) [\[SWS\\_UCM\\_01009\]](#page-53-3) [\[SWS\\_UCM\\_01013\]](#page-53-4) [\[SWS\\_UCM\\_01119\]](#page-54-5) [\[SWS\\_UCM\\_01121\]](#page-58-2) [\[SWS\\_UCM\\_01122\]](#page-58-3) [\[SWS\\_UCM\\_01123\]](#page-58-4) [\[SWS\\_UCM\\_01124\]](#page-58-5) [\[SWS\\_UCM\\_01125\]](#page-59-2) [\[SWS\\_UCM\\_01126\]](#page-59-3) [\[SWS\\_UCM\\_01127\]](#page-59-4) [\[SWS\\_UCM\\_01128\]](#page-59-5) [\[SWS\\_UCM\\_01129\]](#page-59-6) [\[SWS\\_UCM\\_01130\]](#page-59-7) [\[SWS\\_UCM\\_01131\]](#page-60-0) [\[SWS\\_UCM\\_01132\]](#page-60-1) [\[SWS\\_UCM\\_01133\]](#page-60-2) [\[SWS\\_UCM\\_01134\]](#page-60-3) [\[SWS\\_UCM\\_01204\]](#page-62-1) [\[SWS\\_UCM\\_01205\]](#page-50-3)

**Requirement Description Satisfied by**

[UCM Master](#page-8-12)'s action history

software update in a vehicle across multiple [Electronic](#page-8-5)

22 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Control Unit](#page-8-5)s

<span id="page-21-1"></span>**[RS\_UCM\_00034]** [UCM Master](#page-8-12) shall record all

<span id="page-21-0"></span>**[RS\_UCM\_00035]** [UCM Master](#page-8-12) shall coordinate

Management

[\[SWS\\_UCM\\_CONSTR\\_00003\]](#page-55-1) [\[SWS\\_UCM\\_CONSTR\\_00005\]](#page-56-2) [\[SWS\\_UCM\\_CONSTR\\_00006\]](#page-56-3) [\[SWS\\_UCM\\_CONSTR\\_00009\]](#page-56-4) [\[SWS\\_UCM\\_CONSTR\\_00010\]](#page-36-9) [\[SWS\\_UCM\\_CONSTR\\_00011\]](#page-57-1)

[\[SWS\\_UCM\\_00009\]](#page-52-4) [\[SWS\\_UCM\\_00173\]](#page-71-7) [\[SWS\\_UCM\\_01005\]](#page-52-5) [\[SWS\\_UCM\\_01007\]](#page-53-1) [\[SWS\\_UCM\\_01008\]](#page-53-2) [\[SWS\\_UCM\\_01009\]](#page-53-3) [\[SWS\\_UCM\\_01010\]](#page-53-5) [\[SWS\\_UCM\\_01015\]](#page-53-6) [\[SWS\\_UCM\\_01016\]](#page-53-7)

[\[SWS\\_UCM\\_01207\]](#page-63-1) [\[SWS\\_UCM\\_01209\]](#page-63-2) [\[SWS\\_UCM\\_01212\]](#page-63-3) [\[SWS\\_UCM\\_01213\]](#page-63-4) [\[SWS\\_UCM\\_01214\]](#page-63-5) [\[SWS\\_UCM\\_01215\]](#page-63-6) [\[SWS\\_UCM\\_01216\]](#page-63-7) [\[SWS\\_UCM\\_01217\]](#page-63-8) [\[SWS\\_UCM\\_01218\]](#page-64-1) [\[SWS\\_UCM\\_01219\]](#page-64-2) [\[SWS\\_UCM\\_01220\]](#page-64-3) [\[SWS\\_UCM\\_01221\]](#page-64-4) [\[SWS\\_UCM\\_01222\]](#page-64-5) [\[SWS\\_UCM\\_01227\]](#page-64-6) [\[SWS\\_UCM\\_01228\]](#page-64-7) [\[SWS\\_UCM\\_01229\]](#page-64-8) [\[SWS\\_UCM\\_01234\]](#page-64-9) [\[SWS\\_UCM\\_01236\]](#page-65-0) [\[SWS\\_UCM\\_01239\]](#page-65-1) [\[SWS\\_UCM\\_01240\]](#page-65-2) [\[SWS\\_UCM\\_01241\]](#page-65-3) [\[SWS\\_UCM\\_01242\]](#page-65-4) [\[SWS\\_UCM\\_01243\]](#page-65-5) [\[SWS\\_UCM\\_01244\]](#page-65-6) [\[SWS\\_UCM\\_01245\]](#page-65-7) [\[SWS\\_UCM\\_01246\]](#page-66-6) [\[SWS\\_UCM\\_01270\]](#page-66-7) [\[SWS\\_UCM\\_01271\]](#page-66-8) [\[SWS\\_UCM\\_01303\]](#page-68-1) [\[SWS\\_UCM\\_01305\]](#page-68-2)

**Requirement Description Satisfied by**

<span id="page-22-0"></span>**[RS\_UCM\_00036]** [UCM Master](#page-8-12) shall use platform

communication services for

23 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

interacting with [UCM](#page-8-2) subordinates

Management

[\[SWS\\_UCM\\_CONSTR\\_00003\]](#page-55-1) [\[SWS\\_UCM\\_CONSTR\\_00004\]](#page-55-3) [\[SWS\\_UCM\\_CONSTR\\_00005\]](#page-56-2) [\[SWS\\_UCM\\_CONSTR\\_00006\]](#page-56-3) [\[SWS\\_UCM\\_CONSTR\\_00007\]](#page-56-7) [\[SWS\\_UCM\\_CONSTR\\_00008\]](#page-56-8) [\[SWS\\_UCM\\_CONSTR\\_00009\]](#page-56-4)

[\[SWS\\_UCM\\_00180\]](#page-96-2) [\[SWS\\_UCM\\_01105\]](#page-55-4) [\[SWS\\_UCM\\_01107\]](#page-55-5) [\[SWS\\_UCM\\_01117\]](#page-55-2) [\[SWS\\_UCM\\_01118\]](#page-55-6) [\[SWS\\_UCM\\_01120\]](#page-56-1) [\[SWS\\_UCM\\_01222\]](#page-64-5) [\[SWS\\_UCM\\_01228\]](#page-64-7) [\[SWS\\_UCM\\_01234\]](#page-64-9)

[\[SWS\\_UCM\\_00200\]](#page-37-3) [\[SWS\\_UCM\\_01001\]](#page-51-2) [\[SWS\\_UCM\\_01221\]](#page-64-4) [\[SWS\\_UCM\\_01301\]](#page-68-3) [\[SWS\\_UCM\\_01302\]](#page-68-4)

[\[SWS\\_UCM\\_01017\]](#page-53-8) [\[SWS\\_UCM\\_01203\]](#page-62-2) [\[SWS\\_UCM\\_01205\]](#page-50-3) [\[SWS\\_UCM\\_01265\]](#page-62-3)

[\[SWS\\_UCM\\_00179\]](#page-100-2) [\[SWS\\_UCM\\_01004\]](#page-51-1) [\[SWS\\_UCM\\_01109\]](#page-56-5) [\[SWS\\_UCM\\_01110\]](#page-56-6) [\[SWS\\_UCM\\_01117\]](#page-55-2) [\[SWS\\_UCM\\_01222\]](#page-64-5) [\[SWS\\_UCM\\_01228\]](#page-64-7) [\[SWS\\_UCM\\_01229\]](#page-64-8) [\[SWS\\_UCM\\_01234\]](#page-64-9) [\[SWS\\_UCM\\_01240\]](#page-65-2) [\[SWS\\_UCM\\_01244\]](#page-65-6) [\[SWS\\_UCM\\_01245\]](#page-65-7) [\[SWS\\_UCM\\_01246\]](#page-66-6)

**Requirement Description Satisfied by**

safe to perform any modification

<span id="page-23-2"></span>**[RS\_UCM\_00037]** [UCM Master](#page-8-12) shall ensure it is

<span id="page-23-3"></span>**[RS\_UCM\_00038]** [UCM Master](#page-8-12) shall interact with driver

<span id="page-23-0"></span>**[RS\_UCM\_00039]** [UCM Master](#page-8-12) shall prevent

<span id="page-23-1"></span>**[RS\_UCM\_00042]** [UCM Master](#page-8-12) shall provide an

update campaign

processing of compromised [Vehicle Packages](#page-8-13)

interface to read the state of an

24 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

to the vehicle

Management

[\[SWS\\_UCM\\_00179\]](#page-100-2) [\[SWS\\_UCM\\_00180\]](#page-96-2) [\[SWS\\_UCM\\_00210\]](#page-63-0) [\[SWS\\_UCM\\_01001\]](#page-51-2) [\[SWS\\_UCM\\_01003\]](#page-51-3) [\[SWS\\_UCM\\_01006\]](#page-52-3) [\[SWS\\_UCM\\_01014\]](#page-53-9) [\[SWS\\_UCM\\_01015\]](#page-53-6) [\[SWS\\_UCM\\_01016\]](#page-53-7) [\[SWS\\_UCM\\_01201\]](#page-62-4) [\[SWS\\_UCM\\_01207\]](#page-63-1) [\[SWS\\_UCM\\_01209\]](#page-63-2) [\[SWS\\_UCM\\_01212\]](#page-63-3) [\[SWS\\_UCM\\_01228\]](#page-64-7) [\[SWS\\_UCM\\_01301\]](#page-68-3) [\[SWS\\_UCM\\_01302\]](#page-68-4) [\[SWS\\_UCM\\_01303\]](#page-68-1) [\[SWS\\_UCM\\_01305\]](#page-68-2)

**Requirement Description Satisfied by**

software update campaign according to the [Vehicle](#page-8-13) [Package](#page-8-13)'s [Manifest](#page-8-14)

25 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-24-0"></span>**[RS\_UCM\_00043]** [UCM Master](#page-8-12) shall orchestrate a

Management

RevertProcessedSwPackages,Finish (from ROLLED-BACK)

RevertProcessedSwPackages

ProcessSwPackage

<span id="page-25-0"></span>**7 Functional specification**

**ADDED PRESENT**

Finish (from ACTIVATED)

ProcessSwPackage

These states are reported with [GetSwClusterInfo](#page-85-0) method.

**UPDATED**

<span id="page-25-7"></span>**Figure 7.1: State Machine for a [Software Cluster](#page-8-11)**

The state machine in Fig. [7.1](#page-25-7) describes the life-cycle states of a [Software Cluster](#page-8-11).

<span id="page-25-3"></span>**[SWS\_UCM\_00191]**{DRAFT} **[Software Cluster](#page-8-11) life-cycle state kAdded** dA [Software Cluster](#page-8-11) state shall be kAdded after the [Software Cluster](#page-8-11) is successfully processed with [ProcessSwPackage](#page-86-0) method call on the [AUTOSAR Adaptive](#page-8-1) [Platform](#page-8-1) and if it was not previously present in the [AUTOSAR Adaptive Plat-](#page-8-1)

<span id="page-25-4"></span>**[SWS\_UCM\_00192]**{DRAFT} **[Software Cluster](#page-8-11) life-cycle state transition from kAdded to kPresent** dA [Software Cluster](#page-8-11) state shall change from kAdded to kPresent after a successful activation of a newly added [Software Cluster](#page-8-11) with

<span id="page-25-5"></span>**[SWS\_UCM\_00193]**{DRAFT} **[Software Cluster](#page-8-11) life-cycle state transition from kUpdated to kPresent** dA [Software Cluster](#page-8-11) state shall change from kUpdated to kPresent after a successful activation of the updated [Software Cluster](#page-8-11) with

<span id="page-25-6"></span>**[SWS\_UCM\_00194]**{DRAFT} **[Software Cluster](#page-8-11) life-cycle state transition from kRemoved to kPresent** dA [Software Cluster](#page-8-11) state shall change from kRemoved to kPresent after a successful call to [RevertProcessedSwPackages](#page-87-0) method (in case the [Software Cluster](#page-8-11) was previously requested to be removed by [Pro](#page-86-0)[cessSwPackage](#page-86-0) method call) or [Finish](#page-83-0) method (in case a [Software Cluster](#page-8-11) being removed has to be rolled back after a failing activation).c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

26 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Finish

RevertProcessedSwPackages,Finish (from ROLLED-BACK)

<span id="page-25-2"></span>**7.1.1 Software Cluster lifecycle**

<span id="page-25-1"></span>**7.1 UCM**

Initial

[form](#page-8-1).c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

[Finish](#page-83-0) method call.c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

[Finish](#page-83-0) method call.c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

ProcessSwPackage

Management

AUTOSAR AP R20-11

**REMOVED**

Finish (from ACTIVATED)

Final

<span id="page-26-1"></span>**[SWS\_UCM\_00195]**{DRAFT} **[Software Cluster](#page-8-11) life-cycle state kUpdated** dA [Software Cluster](#page-8-11) state shall be kUpdated after a successful processing of the updated [Software Cluster](#page-8-11) with [ProcessSwPackage](#page-86-0) method call.c*[\(RS\\_UCM\\_-](#page-16-0)*

<span id="page-26-2"></span>**[SWS\_UCM\_00196]**{DRAFT} **[Software Cluster](#page-8-11) life-cycle state kRemoved** dA [Software Cluster](#page-8-11) state shall be kRemoved after successful completion of method [ProcessSwPackage](#page-86-0) which involves the removal of the existed [Software Clus-](#page-8-11)

<span id="page-26-3"></span>**[SWS\_UCM\_00197]**{DRAFT} **End of [Software Cluster](#page-8-11) life-cycle state from state kAdded** dA [Software Cluster](#page-8-11) shall reach the end of its life-cycle from kAdded after a successful removal of a newly added [Software Cluster](#page-8-11) with [Re](#page-87-0)[vertProcessedSwPackages](#page-87-0) method call (in case the [Software Cluster](#page-8-11) was previously requested to be added by [ProcessSwPackage](#page-86-0) method call) or [Finish](#page-83-0) method call (in case the newly added [Software Cluster](#page-8-11) has to be rolled back after

<span id="page-26-4"></span>**[SWS\_UCM\_00198]**{DRAFT} **End of [Software Cluster](#page-8-11) life-cycle state from state kRemoved** dA [Software Cluster](#page-8-11) shall reach the end of its life-cycle if it is successfully removed with a [Finish](#page-83-0) method call and the [Software Cluster](#page-8-11) is in

<span id="page-26-5"></span>**[SWS\_UCM\_00199]**{DRAFT} **Reporting of [Software Cluster](#page-8-11) reaching end of life-cycle** dAny [Software Cluster](#page-8-11) reaching the end of its life-cycle shall not be

One of the declared goals of [AUTOSAR Adaptive Platform](#page-8-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-8-1), [UCM](#page-8-2) is responsible to perform software

The [UCM](#page-8-2) [Functional Cluster](#page-8-6) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-8-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-8-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-8-1), but

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-8-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-8-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-8-1) and how package processing is controlled. In

27 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

modifications on the machine and to retain consistency of the whole system.

*[00011\)](#page-16-0)*

[ter](#page-8-11).c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

a failing activation).c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

state kRemoved.c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

<span id="page-26-0"></span>**7.1.2 Technical Overview**

also remote clients are possible.

particular [UCM](#page-8-2) does not expose diagnostic services.

reported by [UCM](#page-8-2) any more.c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

Management

As shown in Figure [7.2,](#page-27-1) wether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-8-2). The UCM Client abstracts the use case from the [UCM](#page-8-2) and forwards the data stream and sequence control commands to the [UCM](#page-8-2). Later in this document the term UCM Client is used to cover both roles:

**Diagnostic** DoIP socket

«optional»

«optional»

**Manager (DM)**

<span id="page-27-1"></span>**Figure 7.2: Architecture overview for diagnostic use case**

• [Software Package](#page-8-10) transfer: A phase in which, one or several [Software](#page-8-10) [Packages](#page-8-10) are transferred from the [UCM](#page-8-2)'s Client Application to the internal buffer

• [Software Package](#page-8-10) processing: A phase in which the [UCM](#page-8-2) performs the operation (kInstall, kUpdate, kRemove) on the relevant [SoftwareCluster](#page-111-0). For

• Activation: A phase in which the [UCM](#page-8-2) checks the dependencies of the [Soft](#page-111-0)[wareCluster](#page-111-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-111-0)s can be executed properly (via [State Management](#page-8-7)) prior to finishing the update. For further information see

28 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Vehicle**

«device» **Adaptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**Diagnostic Application / OTA Client**

The [UCM](#page-8-2) update sequence consists three different phases:

of the [UCM](#page-8-2). For further information see chapter [7.1.3.](#page-31-0)

«ServiceProvider» **UCM**

<span id="page-27-0"></span>**7.1.2.1 Software Package Management**

further information see chapter [7.1.5.](#page-37-0)

chapter [7.1.6](#page-40-0)

Diagnostic Application and OTA Client.

Management

AUTOSAR AP R20-11

**Server**

Cloud

**Diagnostic Client**

<span id="page-28-0"></span>**[SWS\_UCM\_00122] [Software Package](#page-8-10) utilization** dThe unit for deployment that the [UCM](#page-8-2) shall take as input is called [Software Package](#page-8-10), see [\[1\]](#page-9-3). Each [Software](#page-8-10)

• 'Sub'-[SoftwareCluster](#page-111-0) : It is a [SoftwareCluster](#page-111-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-111-0) : It is a [SoftwareCluster](#page-111-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-111-0)s, which thus

A [SoftwareCluster](#page-111-0) can be of the following categories expressed by the attribute

• APPLICATION\_LAYER: the [SoftwareCluster](#page-111-0) can be removed by UCM

• PLATFORM\_CORE: the [SoftwareCluster](#page-111-0) cannot be removed as it would break

• PLATFORM: the [SoftwareCluster](#page-111-0) is part of the platform software and can be

<span id="page-28-1"></span>**[SWS\_UCM\_00245]**{DRAFT} **Software Cluster category** d[UCM](#page-8-2) shall not remove a [SoftwareCluster](#page-111-0) that has category set to PLATFORM\_CORE.c*[\(RS\\_UCM\\_00028,](#page-20-1)*

A [Software Package](#page-8-10) has to be modelled as a so-called [SoftwareCluster](#page-111-0) which describes the content of a [Software Package](#page-8-10) that is downloaded or uploaded to the

The term [Software Package](#page-8-10) is used for the "physical", uploadable [Software](#page-8-10) [Package](#page-8-10) that is processed by [UCM](#page-8-2) whereas the term [SoftwareCluster](#page-111-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-111-0) is define by references to all required model elements. The [SoftwareCluster](#page-111-0) and the related model elements define the content of the manifest that is part of the [Software](#page-8-10) [Package](#page-8-10). The [Software Package](#page-8-10) format and the update scope are described in

Each [Software Package](#page-8-10) addresses a single [SoftwareCluster](#page-111-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-111-0)

29 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-10) shall address a single [SoftwareCluster](#page-111-0).c*[\(RS\\_UCM\\_00026\)](#page-20-0)*

address, containing processes, executables and further elements

**7.1.2.1.1 Software Package**

form a logical group.

[SoftwareCluster](#page-111-0).[category](#page-111-1) :

[AUTOSAR Adaptive Platform](#page-8-1), see [\[9\]](#page-9-11).

**7.1.2.1.2 Content of a Software Package**

[ter](#page-111-0)) as the example sketched in Figure [7.3.](#page-29-3)

chapter "Content of a [Software Package](#page-8-10)" as well as in [\[10\]](#page-9-12).

the system.

removed

*[RS\\_UCM\\_00029\)](#page-20-2)*

A [SoftwareCluster](#page-111-0) can act in two roles:

Management

Software Package A

SoftwareCluster Executables

Data

Manifests

Software Package Manifest

<span id="page-29-3"></span>Authentication tag

**Figure 7.3: [Software Package](#page-8-10) content description**

A single [Software Package](#page-8-10) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-8-4), kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1). An exemplary implementation of the adaptive workflow with [Software Pack](#page-8-10)[ages](#page-8-10) can be seen in chapter Methodology and Manifest in [\[10\]](#page-9-12). For more details on

<span id="page-29-0"></span>**[SWS\_UCM\_00112] [Software Cluster](#page-8-11) and version** d[SoftwareCluster](#page-111-0)'s manifest shall include a name and a version following description of [StrongRevisionLa-](#page-114-0)

<span id="page-29-2"></span>**[SWS\_UCM\_CONSTR\_00001]** dIf any content (for instance an executable or persistent data) of an already installed [SoftwareCluster](#page-111-0) is modified by an incoming [Software Package](#page-8-10), then the version number of the incoming [SoftwareCluster](#page-111-0) indicated in the [Software Package](#page-8-10) shall be higher than the version number of the already installed [SoftwareCluster](#page-111-0).c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_-](#page-16-0)*

If the constraint is violated, an error will be raised according to [\[SWS\\_UCM\\_00103\]](#page-48-7).

A higher version number is achieved by an increment of the MajorVersion, the Mi-

If there is a need to downgrade a failing [SoftwareCluster](#page-111-0) (for instance, malfunction in the field that was not detected at activation), it will therefore be needed to repackage the same old [SoftwareCluster](#page-111-0) that was properly working with an higher version

<span id="page-29-1"></span>**[SWS\_UCM\_00190]**{DRAFT} **Reinstallation of older [Software Cluster](#page-8-11) version than previously removed** dNew [Software Cluster](#page-8-11)s getting installed shall be compared with the history of all installed [Software Cluster](#page-8-11)s to prevent installation of

30 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

the [Software Package](#page-8-10) class, you can refer to [SoftwarePackage](#page-113-0)

[belString](#page-114-0).c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

norVersion, or the PatchVersion.

*[00011\)](#page-16-0)*

number.

Signed container

Management

a [Software Cluster](#page-8-11) with a lower or equal version than previously installed.c*[\(RS\\_-](#page-14-1)*

<span id="page-30-2"></span>**[SWS\_UCM\_00130] [Software Cluster](#page-8-11) and version error** dIf [SoftwareClus](#page-111-0)[ter](#page-111-0)'s manifest does not contain any [SoftwareCluster](#page-111-0).[version](#page-113-1) as specified in [\[SWS\\_UCM\\_00112\]](#page-29-0) [\[SWS\\_UCM\\_00190\]](#page-29-1), [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-15)

Updating and rolling back of persisted data is handled completely by the application using persistency without involvement of [UCM](#page-8-2). A detailed explanation can be found in the Persistency Specification [\[11\]](#page-9-13). An exception here is the removal of persistent data

<span id="page-30-3"></span>**[SWS\_UCM\_00184]**{DRAFT} **Persistent data clean-up after Software Cluster removal** d[UCM](#page-8-2) shall remove persistent data of a removed [SoftwareCluster](#page-111-0) by aggregating the information given in the application manifest, namely PersistencyKeyValueStorage.uri and PersistencyFileStorage.uri, in order to leave the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1) and the file system clean.c*[\(RS\\_UCM\\_00026,](#page-20-0) [RS\\_UCM\\_00017,](#page-17-0)*

For more details, please refer to [SWS\_PER\_00397] in Persistency Specification [\[11\]](#page-9-13).

Processes within a [SoftwareCluster](#page-111-0) can have functional dependencies toward

<span id="page-30-4"></span>**[SWS\_UCM\_00120]**{DRAFT} **Runtime dependencies check** d[UCM](#page-8-2) shall check runtime dependencies before the activation of the new software version. This action is

The rationale is, if [UCM](#page-8-2) has to process several [Software Packages](#page-8-10), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-8-10)

[Software Package](#page-8-10) processed by [UCM](#page-8-2) can contain [Adaptive Applications](#page-8-4), updates to [AUTOSAR Adaptive Platform](#page-8-1) itself or to the underlying OS. Update type

31 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Dependencies are described in the [SoftwareCluster](#page-111-0) metamodel, see [\[9\]](#page-9-11).

done in the context of [Activate](#page-82-5).c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

<span id="page-30-1"></span>**7.1.2.3 Update scope and State Management**

depends on the content of the [Software Package](#page-8-10).

process but must be fulfilled before changes can be activated.

*[UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00032\)](#page-20-3)*

[InvalidPackageManifest](#page-102-0).c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

**7.1.2.1.3 Applications Persisted Data**

after a [SoftwareCluster](#page-111-0) is removed.

<span id="page-30-0"></span>**7.1.2.2 Runtime dependencies**

other [SoftwareCluster](#page-111-0)s.

*[RS\\_UCM\\_00004\)](#page-15-0)*

Management

<span id="page-31-1"></span>**[SWS\_UCM\_00099]**{DRAFT} **Update of [Adaptive Application](#page-8-4)** d[UCM](#page-8-2) shall be

<span id="page-31-4"></span>**[SWS\_UCM\_00100]**{DRAFT} **Update of [Functional Clusters](#page-8-6)** d[UCM](#page-8-2) shall be able to update all [Functional Clusters](#page-8-6), including [UCM](#page-8-2) itself.c*[\(RS\\_UCM\\_00028\)](#page-20-1)*

<span id="page-31-5"></span>**[SWS\_UCM\_00101]**{DRAFT} **Update of Host** d[UCM](#page-8-2) shall be able to update the un-

Definition of an updatable state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into a predefined state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block

<span id="page-31-2"></span>**[SWS\_UCM\_00257]**{DRAFT} **Update session** dTo confirm the system is in an updatable state, [UCM](#page-8-2) shall start an update session by calling [State Management](#page-8-7) UpdateRequest Service Interface StartUpdateSession method after its dependency check triggered by [Activate](#page-82-5) method call.c*[\(RS\\_UCM\\_00026,](#page-20-0) [RS\\_UCM\\_00003\)](#page-14-3)*

<span id="page-31-3"></span>**[SWS\_UCM\_00258]**{DRAFT} **Update session rejected** dIf [State Management](#page-8-7) UpdateRequest Service Interface StartUpdateSession method call raises error kRejected, [UCM](#page-8-2) shall transition from kActivating to kReady states and [Ac](#page-82-5)[tivate](#page-82-5) method call shall return [ApplicationError](#page-8-15) [UpdateSessionRejected](#page-102-1).c

If update session could be recurrently rejected, it is up to implementer to cache the dependency check result in order to avoid unnecessary computation and compute it

During the update session, the minimum applications required for the Update process should be executed. This way system is more robust, more resources are free and user is blocked from using applications, of which failure could cause safety risk to the

Update of some components require a Machine reset to be performed. These components should be configured to be part of [Function Group](#page-8-16) [MachineFG](#page-8-17), as the update sequence of [Function Group](#page-8-16) [MachineFG](#page-8-17) includes a [Machine](#page-8-18) reset. [Ex](#page-8-8)[ecution Management](#page-8-8), [State Management](#page-8-7), [Communication Management](#page-8-19) and [UCM](#page-8-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on [Function Group](#page-8-16)

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

32 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

derlying OS hosting the [AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00029\)](#page-20-2)*

using functionality which might be interrupted by the update sequence.

*[\(RS\\_UCM\\_00026,](#page-20-0) [RS\\_UCM\\_00024\)](#page-19-0)*

[MachineFG](#page-8-17) can be found in [State Management](#page-8-7).

<span id="page-31-0"></span>**7.1.3 Transferring Software Packages**

only once.

user.

able to update [Adaptive Applications](#page-8-4)c*[\(RS\\_UCM\\_00001\)](#page-14-2)*

Management

ProcessSwPackage

Cancel, ProcessingError, RevertProcessedSwPackages

RevertProcessedSwPackages

D eleteTransfer

Finish,

Each [Software Package](#page-8-10) gets its own state as soon as it is being transferred to [UCM](#page-8-2). The state machines in Fig. [7.4](#page-32-0) and Fig. [7.5](#page-33-3) specify the lifecycle of a [Software](#page-8-10) [Package](#page-8-10) that is transferred to and processed by [UCM](#page-8-2). During this lifecycle, a [Soft-](#page-8-10)

The [UCM](#page-8-2) has the possibility to keep the [Software Package](#page-8-10) in kTransferred states in case it failed and retry later: transferring [Software Package](#page-8-10) can be costly, if it is authenticated, there could be no reason to delete it if the update has not been

**TRANSFERRING TRANSFERRED PROCESSING**

Final

[ProcessSwPackageDone]

**Figure 7.4: State Machine representing [Software Packages](#page-8-10) lifecycle, with storing op-**

33 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

DeleteTransfer

[ware Package](#page-8-10) is uniquely identified with an [id](#page-89-2) that [UCM](#page-8-2) provides to the client.

Cancel, RevertProcessedSwPackages

TransferExit

successfully finished.

TransferStart

**PROCESSING\_STREAM**

ProcessSwPackage

D eleteTransfer

<span id="page-32-0"></span>TransferData, TransferExit

TransferData

Initial

**tion**

Management

AUTOSAR AP R20-11

**PROCESSED**

[ProcessSwPackageDone]

ProcessSwPackage

RevertProcessedSwPackages

RevertProcessedSwPackages,

Finish,

Cancel, ProcessingError

D eleteTransfer

**TRANSFERRING TRANSFERRED PROCESSING**

TransferExit

D eleteTransfer

Cancel, RevertProcessedSwPackages Final

[ProcessSwPackageDone]

**Figure 7.5: State Machine representing [Software Packages](#page-8-10) lifecycle, without storing**

<span id="page-33-0"></span>**[SWS\_UCM\_00007] Data transfer at any time** d[UCM](#page-8-2) shall provide support to transfer [Software Packages](#page-8-10) at any time when [UCM](#page-8-2) is running. Transferring is decoupled from the [UCM](#page-8-2) Package Management states.c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0)*

<span id="page-33-1"></span>**[SWS\_UCM\_00088] Preparation of data transfer** dData transfer shall be prepared with the method [TransferStart](#page-89-3). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-8-2) assigns an [id](#page-89-2) for the [Software](#page-8-10) [Package](#page-8-10) to be transferred.c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0) [RS\\_UCM\\_00025\)](#page-19-1)*

<span id="page-33-2"></span>**[SWS\_UCM\_00140] [UCM](#page-8-2) insufficient memory** d[TransferStart](#page-89-3) method shall raise the [ApplicationError](#page-8-15) [InsufficientMemory](#page-102-2) if the [UCM](#page-8-2) buffer has not enough resources to store the corresponding [Software Package](#page-8-10).c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_-](#page-18-0)*

While a [Software Package](#page-8-10) is being transferred, if [UCM](#page-8-2) receives a subsequent [TransferStart](#page-94-0) call targeting another [Software Package](#page-8-10), [UCM](#page-8-2) should make sure that the sum of the size of both [Software Package](#page-8-10)s (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-8-2) buffer. Otherwise, the [TransferStart](#page-94-0) should raise the [ApplicationError](#page-8-15) [Insufficient-](#page-102-2)[Memory](#page-102-2) and the newly requested transmission should be rejected as described above.

34 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

DeleteTransfer

Initial

**option**

*[RS\\_UCM\\_00025\)](#page-19-1)*

*[UCM\\_00019,](#page-18-0) [RS\\_UCM\\_00025\)](#page-19-1)*

TransferStart

**PROCESSING\_STREAM**

<span id="page-33-3"></span>TransferData, TransferExit

ProcessSwPackage

TransferData

Management

AUTOSAR AP R20-11

**PROCESSED**

[ProcessSwPackageDone]

<span id="page-34-1"></span>**[SWS\_UCM\_00008] Executing the data transfer** dAfter preparing of the data transfer, the transmission of the [Software Package](#page-8-10) block-wise shall be supported by the method [TransferData](#page-87-1).c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0) [RS\\_UCM\\_00025\)](#page-19-1)*

<span id="page-34-6"></span>**[SWS\_UCM\_00243]**{DRAFT} **Too big block size received by UCM** dIn the case the received block size with [TransferData](#page-87-1) exceeds the block size returned by [Trans](#page-89-3)[ferStart](#page-89-3) for the same TransferId, [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-15) [Incor-](#page-101-6)

<span id="page-34-9"></span>**[SWS\_UCM\_00203]**{DRAFT} **[TransferData](#page-87-1) InvalidTransferId** dTransferData shall raise the error [ApplicationError](#page-8-15) [InvalidTransferId](#page-102-3) in case an invalid TransferId (An ID that was not initiated by TransferStart or marked invalid by DeleteTransfer

<span id="page-34-4"></span>**[SWS\_UCM\_00145] Sequential order of data transfer** dThe method [Transfer-](#page-87-1)[Data](#page-87-1) shall support the parameter [blockCounter](#page-87-2) that shall start with 0x01 and be incremented by one for each subsequent block.c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0)*

<span id="page-34-7"></span>**[SWS\_UCM\_00204]**{DRAFT} **[TransferData](#page-87-1) IncorrectBlock** dTransferData shall raise [ApplicationError](#page-8-15) [IncorrectBlock](#page-101-7) upon receipt of a block counter value that is successfully transmitted to [UCM](#page-8-2) before or upon receipt of an unexpected block

<span id="page-34-8"></span>**[SWS\_UCM\_00205]**{DRAFT} **[TransferData](#page-87-1) IncorrectSize** dIn case the transferred Software package size exceeds the provided size in [TransferStart](#page-89-3), TransferData shall raise [ApplicationError](#page-8-15) [IncorrectSize](#page-102-4)c*[\(RS\\_UCM\\_00014,](#page-17-2) [RS\\_-](#page-18-0)*

<span id="page-34-5"></span>**[SWS\_UCM\_00206]**{DRAFT} **[TransferData](#page-87-1) InsufficientMemory** dTransferData shall raise the error [ApplicationError](#page-8-15) [InsufficientMemory](#page-102-2) if resources to store the [Software Package](#page-8-10) ceased to exist during the transfer operation.c*[\(RS\\_-](#page-17-1)*

<span id="page-34-0"></span>**[SWS\_UCM\_00207]**{DRAFT} **[TransferData](#page-87-1) BlockInconsistent** dTransferData shall raise the error [ApplicationError](#page-8-15) [BlockInconsistent](#page-101-8) in case Consistency

<span id="page-34-2"></span>**[SWS\_UCM\_00010] End of data transfer** dAfter transmission of a [Software Pack](#page-8-10)[age](#page-8-10) is completed, the transmission can be finished with method [TransferExit](#page-88-0).c

<span id="page-34-10"></span>**[SWS\_UCM\_00208]**{DRAFT} **[TransferData](#page-87-1) OperationNotPermitted** dCalling TransferData after calling [TransferExit](#page-88-0) for a specific TransferId shall raise the error

<span id="page-34-3"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred** dDuring [Transfer-](#page-88-0)[Exit](#page-88-0) [UCM](#page-8-2) shall check if all blocks of the [Software Package](#page-8-10) have been transferred according to the [size](#page-89-4) parameter of [TransferStart](#page-89-3). If not [UCM](#page-8-2) shall return [Ap](#page-8-15)[plicationError](#page-8-15) [InsufficientData](#page-102-6).c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0) [RS\\_-](#page-19-1)*

35 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5)c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

[rectBlockSize](#page-101-6).c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00014,](#page-17-2) [RS\\_UCM\\_00025\)](#page-19-1)*

or RevertProcessedSwPackages) is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

counter value.c*[\(RS\\_UCM\\_00014,](#page-17-2) [RS\\_UCM\\_00019\)](#page-18-0)*

check for transferred block fails.c*[\(RS\\_UCM\\_00012\)](#page-16-2)*

*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0) [RS\\_UCM\\_00025\)](#page-19-1)*

*[RS\\_UCM\\_00025\)](#page-19-1)*

*[UCM\\_00019\)](#page-18-0)*

*[UCM\\_00025\)](#page-19-1)*

*[UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019\)](#page-18-0)*

Management

<span id="page-35-1"></span>**[SWS\_UCM\_00209]**{DRAFT} **[TransferData](#page-87-1) PackageInconsistent** dTransferData shall raise the error [ApplicationError](#page-8-15) [PackageInconsistent](#page-102-7) in case the [Soft-](#page-8-10)

<span id="page-35-3"></span>**[SWS\_UCM\_00092] Software Package integrity** dDuring [TransferExit](#page-88-0) [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-15) [PackageInconsistent](#page-102-7) if the Software Package integrity check fails. This Software Package integrity check may be realized by the [UCM](#page-8-2) via a Software Package Checksum check or via other mechanisms.c*[\(RS\\_UCM\\_00013,](#page-17-1)*

<span id="page-35-0"></span>**[SWS\_UCM\_00028]**{DRAFT} **[Software Package](#page-8-10) Authentication** d[UCM](#page-8-2) shall check authentication of the [Software Package](#page-8-10) or the transferred block before pro-

<span id="page-35-2"></span>**[SWS\_UCM\_00250]**{DRAFT} **[TransferData](#page-87-1) AuthenticationFailed** dTransferData shall raise the error [ApplicationError](#page-8-15) [AuthenticationFailed](#page-101-9) in case the au-

[Software Package](#page-8-10) contains authentication and integrity tags, which are used during

<span id="page-35-4"></span>**[SWS\_UCM\_00098]**{DRAFT} **[Software Package](#page-8-10) Authentication failure** d[UCM](#page-8-2) shall raise the [ApplicationError](#page-8-15) [AuthenticationFailed](#page-101-9), if the [Software](#page-8-10) [Package](#page-8-10) authentication check fails.c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00019,](#page-18-0) [RS\\_UCM\\_-](#page-19-1)*

<span id="page-35-7"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel** dHandling of multiple data

If [UCM](#page-8-2) provide enough buffering resources for [Software Packages](#page-8-10), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1)) of [Software Packages](#page-8-10) described by the state kProcessing is

<span id="page-35-6"></span>**[SWS\_UCM\_00021] Deleting transferred [Software Packages](#page-8-10)** d[UCM](#page-8-2) shall provide a method [DeleteTransfer](#page-83-1) that shall delete the targeted [Software Package](#page-8-10) and free the resources reserved to store that [Software Package](#page-8-10).c*[\(RS\\_UCM\\_00018\)](#page-17-3)*

<span id="page-35-8"></span>**[SWS\_UCM\_00093]**{OBSOLETE} **Transfer sequence** dFor each [Software Pack](#page-8-10)[age](#page-8-10) [UCM](#page-8-2) shall ensure that [TransferStart](#page-89-3), [TransferData](#page-87-1) and [TransferExit](#page-88-0)

<span id="page-35-9"></span>**[SWS\_UCM\_00148] Transfer sequence order** dCalling [TransferExit](#page-88-0) without calling [TransferData](#page-87-1) at least once or after [TransferExit](#page-88-0) is called for a specific TransferID, shall raise the [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5).c*[\(RS\\_UCM\\_-](#page-18-0)*

<span id="page-35-5"></span>**[SWS\_UCM\_00211]**{DRAFT} **[TransferData](#page-87-1) TransferInterrupted** dTransferData shall raise the error [ApplicationError](#page-8-15) [TransferInterrupted](#page-102-8) if transfer has

36 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

been interrupted with a higher priority protocol.c*[\(RS\\_UCM\\_00014\)](#page-17-2)*

the transfer sequence to authenticate the content of the [Software Package](#page-8-10).

thentication of the [Software Package](#page-8-10) fails.c*[\(RS\\_UCM\\_00006\)](#page-15-2)*

transfers in parallel shall be supported by [UCM](#page-8-2).c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

[ware Package](#page-8-10) integrity check fails.c*[\(RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00012\)](#page-16-2)*

*[RS\\_UCM\\_00019,](#page-18-0) [RS\\_UCM\\_00025\)](#page-19-1)*

cessing it.c*[\(RS\\_UCM\\_00006\)](#page-15-2)*

further detailed in Sect. [7.1.5.](#page-37-0)

had been used.c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

*[00025\)](#page-19-1)*

*[00019\)](#page-18-0)*

Management

<span id="page-36-4"></span>**[SWS\_UCM\_00212]**{DRAFT} **[TransferExit](#page-88-0) InvalidTransferId** dTransferExit shall raise the error [ApplicationError](#page-8-15) [InvalidTransferId](#page-102-3) in case an invalid Trans-

<span id="page-36-2"></span>**[SWS\_UCM\_00069]**{DRAFT} **Report information on [Software Packages](#page-8-10)** d[UCM](#page-8-2) shall provide a method [GetSwPackages](#page-85-1) of the interface service [PackageManage](#page-82-2)[ment](#page-82-2) to provide the [Software Packages](#page-8-10)' identifiers, names, versions, states, con-

If [Software Package](#page-8-10) is in kTransferring state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-85-1)[Packages](#page-85-1) should return empty values except for TransferID, ConsecutiveBytesRe-

<span id="page-36-3"></span>**[SWS\_UCM\_00213]**{DRAFT} **[TransferExit](#page-88-0) InvalidPackageManifest** dTransferExit shall raise the error [ApplicationError](#page-8-15) [InvalidPackageMan-](#page-102-0)

<span id="page-36-5"></span>**[SWS\_UCM\_00214]**{DRAFT} **[DeleteTransfer](#page-83-1) InvalidTransferId** dDeleteTransfer shall raise the error [ApplicationError](#page-8-15) [InvalidTransferId](#page-102-3) in case an invalid

<span id="page-36-6"></span>**[SWS\_UCM\_00215]**{DRAFT} **[DeleteTransfer](#page-83-1) OperationNotPermitted** dCalling DeleteTransfer during processing or during the processing stream shall raise the er-

<span id="page-36-7"></span>**[SWS\_UCM\_00216]**{DRAFT} **Validity of TransferId** dThe TransferId of a [Software](#page-8-10) [Package](#page-8-10) shall be invalidated for further use when it reaches final lifecycle state.c*[\(RS\\_-](#page-18-0)*

<span id="page-36-9"></span>**[SWS\_UCM\_CONSTR\_00010]**{DRAFT} **UCM Client update sequence** dAny [UCM](#page-8-2) Client should confirm that [UCM](#page-8-2) is in kIdle [CurrentStatus](#page-82-6) state before starting any

It is also possible to process a [Software Package](#page-8-10) while the transfer is still ongoing.

<span id="page-36-1"></span>**[SWS\_UCM\_00165]**{DRAFT} **Processing from stream** dThe UCM may support calling [ProcessSwPackage](#page-86-0) directly from stream without waiting to receive the [Soft](#page-8-10)[ware Package](#page-8-10) completely.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00003,](#page-14-3) [RS\\_UCM\\_00004,](#page-15-0)*

<span id="page-36-8"></span>**[SWS\_UCM\_00166]**{DRAFT} **Processing from stream state** dIf UCM supports processing from stream and is in state kIdle or kReady, the method [ProcessSwPack](#page-86-0)[age](#page-86-0) for a [Software Package](#page-8-10) in state kTransferring shall set this [Software](#page-8-10)

37 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-10) to state kProcessingStream.c*[\(RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00025\)](#page-19-1)*

ror [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5).c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

secutive bytes received and consecutive blocks received.c*[\(RS\\_UCM\\_00010\)](#page-16-1)*

ceived and ConsecutiveBlocksReceived at this particular state.

[ifest](#page-102-0) upon receival of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-16-2)*

TransferId is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

update (transfer/process/activate).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

The following requirements apply for this use case.

<span id="page-36-0"></span>**7.1.4 Processing of Software Packages from a stream**

*[UCM\\_00019\)](#page-18-0)*

*[RS\\_UCM\\_00025\)](#page-19-1)*

ferId is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-18-0)*

Management

<span id="page-37-5"></span>**[SWS\_UCM\_00167]**{DRAFT} **Cancelling streamed packages** dAll temporary and processed data of a [Software Package](#page-8-10) in state kProcessingStream shall be re-

<span id="page-37-6"></span>**[SWS\_UCM\_00168]**{DRAFT} **Transferring while processing from stream** d[Soft](#page-8-10)[ware Package](#page-8-10) state shall remain in kProcessingStream when [TransferData](#page-87-1) is

<span id="page-37-7"></span>**[SWS\_UCM\_00169]**{DRAFT} **Finishing transfer while processing from stream** [d](#page-8-10) [Software Package](#page-8-10) state shall be set to kProcessed when [TransferExit](#page-88-0) is called and the [Software Package](#page-8-10) is completely processed.c*[\(RS\\_UCM\\_00024,](#page-19-0)*

<span id="page-37-3"></span>**[SWS\_UCM\_00200]**{DRAFT} **Failing authentication** d[UCM](#page-8-2) shall delete the [Soft](#page-8-10)[ware Package](#page-8-10) if authentication is failing at [TransferExit](#page-88-0) or [ProcessSwPackage](#page-86-0)

In contrast to package transmission, only one [Software Package](#page-8-10) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-8-10) to describe the tasks [UCM](#page-8-2) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-8-2) is the same in any case. For an update of an existing application, the [Software Package](#page-8-10) can contain only

<span id="page-37-1"></span>**[SWS\_UCM\_00001] Starting the package processing** d[UCM](#page-8-2) shall provide a method [ProcessSwPackage](#page-86-0) to process transferred [Software Package](#page-8-10). [id](#page-86-1) corresponding to [Software Package](#page-8-10) shall be provided for this method.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_-](#page-15-0)*

<span id="page-37-2"></span>**[SWS\_UCM\_00137] Processing several update [Software Packages](#page-8-10)** d[UCM](#page-8-2) shall support processing of several [Software Packages](#page-8-10), not in parallel, by calling method [ProcessSwPackage](#page-86-0) several times in sequence.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_-](#page-15-0)*

<span id="page-37-4"></span>**[SWS\_UCM\_00217]**{DRAFT} **[ProcessSwPackage](#page-86-0) InsufficientMemory** d[Pro](#page-86-0)[cessSwPackage](#page-86-0) method shall raise the [ApplicationError](#page-8-15) [InsufficientMem](#page-102-2)[ory](#page-102-2) if the UCM buffer has not enough resources to process the corresponding [Soft-](#page-8-10)

<span id="page-37-8"></span>**[SWS\_UCM\_00218]**{DRAFT} **[ProcessSwPackage](#page-86-0) InvalidTransferId** d[ProcessS](#page-86-0)[wPackage](#page-86-0) shall raise the error [ApplicationError](#page-8-15) [InvalidTransferId](#page-102-3) in case

38 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

partial data, e.g. just an updated version of the execution manifest.

[ware Package](#page-8-10).c*[\(RS\\_UCM\\_00013,](#page-17-1) [RS\\_UCM\\_00025\)](#page-19-1)*

an invalid TransferId is sent by the client.c*[\(RS\\_UCM\\_00026\)](#page-20-0)*

moved if [Cancel](#page-83-2) is called.c*[\(RS\\_UCM\\_00020,](#page-18-1) [RS\\_UCM\\_00025\)](#page-19-1)*

called.c*[\(RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00025\)](#page-19-1)*

call.c*[\(RS\\_UCM\\_00039,](#page-23-0) [RS\\_UCM\\_00006\)](#page-15-2)*

<span id="page-37-0"></span>**7.1.5 Processing Software Packages**

*[UCM\\_00004,](#page-15-0) [RS\\_UCM\\_00005\)](#page-15-3)*

*[UCM\\_00004,](#page-15-0) [RS\\_UCM\\_00005\)](#page-15-3)*

*[RS\\_UCM\\_00025\)](#page-19-1)*

Management

<span id="page-38-8"></span>**[SWS\_UCM\_00219]**{DRAFT} **[ProcessSwPackage](#page-86-0) OperationNotPermitted** d[Pro](#page-86-0)[cessSwPackage](#page-86-0) shall raise the error [ApplicationError](#page-8-15) [OperationNotPermit](#page-102-5)[ted](#page-102-5) in case the processing of the specified [Software Package](#page-8-10) is already done, or in case the processed [Software Package](#page-8-10) action is update or removal of a non-existing software cluster or in case streaming is not possible.c*[\(RS\\_UCM\\_00025,](#page-19-1) [RS\\_UCM\\_-](#page-20-0)*

<span id="page-38-6"></span>**[SWS\_UCM\_00018] Providing Progress Information** d[UCM](#page-8-2) shall provide a method [GetSwProcessProgress](#page-85-2) to query the progress of executing the [ProcessSwPack](#page-86-0)[age](#page-86-0) method call for provided TransferId. Parameter [progress](#page-85-3) shall be set to a value representing the progress between 0% and 100% (0x00 ... 0x64).c*[\(RS\\_UCM\\_00023\)](#page-18-2)*

<span id="page-38-7"></span>**[SWS\_UCM\_00220]**{DRAFT} **[GetSwProcessProgress](#page-85-2) InvalidTransferId** dGetSwProcessProgress shall raise the error [ApplicationError](#page-8-15) [Invalid-](#page-102-3)[TransferId](#page-102-3) in case an invalid TransferId is sent by the client.c*[\(RS\\_UCM\\_00023\)](#page-18-2)*

<span id="page-38-3"></span>**[SWS\_UCM\_00029] Consistency Check of Manifest** d[UCM](#page-8-2) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [ApplicationError](#page-8-15)

<span id="page-38-4"></span>**[SWS\_UCM\_00104] Consistency Check of processed Package** d[UCM](#page-8-2) shall raise the [ApplicationError](#page-8-15) [ProcessedSoftwarePackageInconsistent](#page-102-9) if integrity check of the processed [Software Packages](#page-8-10) fails. This operation is realized by the [UCM](#page-8-2) to verify that it did not corrupt any files during the processing. This integrity check may be realized by the [UCM](#page-8-2) by checking the payload Checksum or by any other mech-

<span id="page-38-0"></span>**[SWS\_UCM\_00230]**{DRAFT} **[ProcessSwPackage](#page-86-0) AuthenticationFailed** dProcessSwPackage shall raise the error [ApplicationError](#page-8-15) [Authentica](#page-101-9)[tionFailed](#page-101-9) in case the authentication of the [Software Package](#page-8-10) fails.c*[\(RS\\_-](#page-15-2)*

When AuthenticationFailed error is raised it is up to client to decide if a deleteTransfer will be called or not. The behavior may vary depending on the life cycle meaning R&D

<span id="page-38-1"></span>**[SWS\_UCM\_00231]**{DRAFT} **[ProcessSwPackage](#page-86-0) IncompatibleDelta** dProcessSwPackage shall raise the error [ApplicationError](#page-8-15) [Incompati-](#page-102-10)

<span id="page-38-2"></span>**[SWS\_UCM\_00232]**{DRAFT} **[ProcessSwPackage](#page-86-0)** dIf [ApplicationError](#page-8-15) [In](#page-102-10)[compatibleDelta](#page-102-10) is raised, [UCM](#page-8-2) shall terminate the processing and shall delete the

<span id="page-38-5"></span>**[SWS\_UCM\_00003] Cancelling the package processing** d[UCM](#page-8-2) shall provide a method [Cancel](#page-83-2) to cancel the running package processing. [UCM](#page-8-2) shall then abort the current package processing task, undo any changes and free any reserved resources.c

39 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[bleDelta](#page-102-10) if delta package dependency fails at processing.c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

software package blocks that has been transferred.c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

[InvalidPackageManifest](#page-102-0) if it finds discrepancies there.c*[\(RS\\_UCM\\_00012\)](#page-16-2)*

During package processing, the progress is provided.

*[00026\)](#page-20-0)*

anisms.c*[\(RS\\_UCM\\_00012\)](#page-16-2)*

phase or on the field phase.

*[UCM\\_00006\)](#page-15-2)*

*[\(RS\\_UCM\\_00020\)](#page-18-1)*

Management

<span id="page-39-2"></span>**[SWS\_UCM\_00233]**{DRAFT} **[Cancel](#page-83-2) Operation CancelFailed** dCancel shall raise the error [ApplicationError](#page-8-15) [CancelFailed](#page-101-10) in case cancelling of processing of a

<span id="page-39-3"></span>**[SWS\_UCM\_00234]**{DRAFT} **[Cancel](#page-83-2) OperationNotPermitted** dCancel shall raise the error [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5) in case the targeted [Software Package](#page-8-10) processing has not yet started or has been already finished.c

<span id="page-39-4"></span>**[SWS\_UCM\_00235]**{DRAFT} **[Cancel](#page-83-2) InvalidTransferId** dCancel shall raise the error [ApplicationError](#page-8-15) [InvalidTransferId](#page-102-3) in case an invalid TransferId is sent by

<span id="page-39-1"></span>**[SWS\_UCM\_00024] Revert all processed [Software Packages](#page-8-10)** d[UCM](#page-8-2) shall provide a method [RevertProcessedSwPackages](#page-87-0) to revert all changes done with [Pro-](#page-86-0)

The main difference between a [RevertProcessedSwPackages](#page-87-0) and a [Rollback](#page-87-3) is that the former can only be performed before the successful activation of the targeted [Software Package](#page-8-10)(s) while the latter can only be performed after such activation.

<span id="page-39-5"></span>**[SWS\_UCM\_00236]**{DRAFT} **[RevertProcessedSwPackages](#page-87-0) NotAbleToRevert-Packages** d[RevertProcessedSwPackages](#page-87-0) shall raise the error [Application-](#page-8-15)[Error](#page-8-15) [NotAbleToRevertPackages](#page-102-11) in case reverting of processed [Software](#page-8-10)

<span id="page-39-6"></span>**[SWS\_UCM\_00237]**{DRAFT} **[RevertProcessedSwPackages](#page-87-0) OperationNotPermitted** d[RevertProcessedSwPackages](#page-87-0) method call shall raise the error [Applica](#page-8-15)[tionError](#page-8-15) [OperationNotPermitted](#page-102-5) in case the processed [Software Pack](#page-8-10)[age](#page-8-10)s are successfully activated or it is called at other states than kReady ([Soft](#page-8-10)[ware Package](#page-8-10)(s) are finished being processed) or kProcessing states.c*[\(RS\\_-](#page-18-1)*

Depending on the capabilities of [UCM](#page-8-2) and of the updated target, [Cancel](#page-83-2) and [Revert-](#page-87-0)[ProcessedSwPackages](#page-87-0) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-86-0). For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a

<span id="page-39-0"></span>**[SWS\_UCM\_00161] Check Software Package version compatibility against [UCM](#page-8-2) version** dAt ProcessSwPackage, TransferData or TransferExit calls, UCM shall raise [ApplicationError](#page-8-15) [IncompatiblePackageVersion](#page-102-12) if the version for the [Soft](#page-8-10)[ware Package](#page-8-10) transferred or to be processed is not compatible with the current ver-

The [Software Package](#page-8-10) is generated by a tooling including a packager which version could not match with the [UCM](#page-8-2) version, leading to manifest interpretation issues for

40 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Software Package](#page-8-10) to restore a stable version of the application.

[Software Package](#page-8-10) fails.c*[\(RS\\_UCM\\_00020\)](#page-18-1)*

*[\(RS\\_UCM\\_00020\)](#page-18-1)*

*[UCM\\_00020\)](#page-18-1)*

instance.

sion of [UCM](#page-8-2)c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

the client.c*[\(RS\\_UCM\\_00020\)](#page-18-1)*

[cessSwPackage](#page-86-0).c*[\(RS\\_UCM\\_00008\)](#page-15-4)*

[Package](#page-8-10)s have failed.c*[\(RS\\_UCM\\_00020\)](#page-18-1)*

Management

[UCM](#page-8-2) should notify the activation or rollback of [Software Packages](#page-8-10) to other [Func](#page-8-6)[tional Clusters](#page-8-6) of the [AUTOSAR Adaptive Platform](#page-8-1). Vendor specific solution dictates to which modules this information is available, in which form and if this is done

The [SoftwareCluster](#page-111-0) state kPresent does not express whether a [Soft-](#page-111-0)

<span id="page-40-5"></span>**[SWS\_UCM\_00107] Activated state** d[UCM](#page-8-2) state kActivated shall express that new version of updated [SoftwareCluster](#page-111-0) is verified.c*[\(RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_-](#page-20-4)*

The state management on the level of execution is handled by the [UCM](#page-8-2)'s client control-

[UCM](#page-8-2) has to be able to update several [SoftwareCluster](#page-111-0)s for an update campaign. However, these [SoftwareCluster](#page-111-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-8-2) splits the activation action

<span id="page-40-2"></span>**[SWS\_UCM\_00026] Dependency Check** dAt activation (i.e. after [Activate](#page-82-5) method is called), [UCM](#page-8-2) shall perform a dependency check to ensure that all the [Software](#page-8-10) [Packages](#page-8-10) having dependencies toward each other have been processed successfully, otherwise return [ApplicationError](#page-8-15) [MissingDependencies](#page-102-13).c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

<span id="page-40-3"></span>**[SWS\_UCM\_00027] Delta Package activation** dApplicable version of [Soft](#page-111-0)[wareCluster](#page-111-0) on which to apply delta shall be included into related [SoftwarePack-](#page-113-0)

<span id="page-40-4"></span>**[SWS\_UCM\_00201]**{DRAFT} **Delta Package dependency error** dThe [Activate](#page-82-5) method of the service interface shall raise the error [IncompatibleDelta](#page-102-10) if version present in [SoftwarePackage](#page-113-0)'s deltaPackageApplicableVersion attribute does not correspond to the version already present in the [AUTOSAR Adaptive Plat-](#page-8-1)

<span id="page-40-7"></span>**[SWS\_UCM\_00025] Activation of [SoftwareCluster](#page-111-0)s** d[UCM](#page-8-2) shall offer method [Ac](#page-82-5)[tivate](#page-82-5) to enable execution of any pending changes from the previously processed

After [Activate](#page-82-5), the new set of [SoftwareCluster](#page-111-0)s can be started. Activation covers

<span id="page-40-6"></span>**[SWS\_UCM\_00022] Shared Activation of [Software Packages](#page-8-10)** d[UCM](#page-8-2) shall activate all the processed [Software Packages](#page-8-10) when [Activate](#page-82-5) is called.c*[\(RS\\_UCM\\_-](#page-18-3)*

41 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[age](#page-113-0)'s deltaPackageApplicableVersion attribute.c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

directly when change is done or when change is executed.

[wareCluster](#page-111-0) is currently executed or not.

from the general package processing.

<span id="page-40-0"></span>**7.1.6 Activation and Rollback**

<span id="page-40-1"></span>**7.1.6.1 Activation**

ling the update process.

[form](#page-8-1).c*[\(RS\\_UCM\\_00007\)](#page-15-1)*

*[00021\)](#page-18-3)*

[Software Packages](#page-8-10).c*[\(RS\\_UCM\\_00021\)](#page-18-3)*

all the processed [Software Packages](#page-8-10) for all the clients.

*[00030\)](#page-20-4)*

Management

The activation method could lead to a full system reset. When [Software Package](#page-8-10) updates underlying OS, [AUTOSAR Adaptive Platform](#page-8-1) or any [Adaptive Appli](#page-8-4)[cation](#page-8-4) which is configured to be part of [Function Group](#page-8-16) [MachineFG](#page-8-17), the execution of updated software occurs through system reset by calling [State Management](#page-8-7) UpdateRequest Service Interface ResetMachine method. Meta-data of [Software](#page-8-10)

The [UCM](#page-8-2) does not trigger the restart of processed software. This needs to be performed by the client application. This is due to the fact that such restart might need to be synchronized between several Platforms/ECUs (e.g. during an update campaign where several dependent [Software Packages](#page-8-10) from several ECUs have to be updated).

In principle, it is possible to activate multiple versions of the same [SoftwareCluster](#page-111-0) in one activation step. This could be useful for example with delta package updates but does not apply to firmware updates. The specification does not prohibit to create this kind of chained updates. The decision to use chained updates should be based on safety aspects and the applicability of the underlying update technology, if the update is for a classic or an adaptive platform, if a file system is involved or if the used platform

<span id="page-41-5"></span>**[SWS\_UCM\_00241]**{DRAFT} **[Activate](#page-82-5) OperationNotPermitted** dActivate shall raise the error [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5) in case the [UCM](#page-8-2)

<span id="page-41-1"></span>**[SWS\_UCM\_00242]**{DRAFT} **[Activate](#page-82-5) PreActivationFailed** dActivate shall raise the error [ApplicationError](#page-8-15) [PreActivationFailed](#page-102-14) in case of activation state

<span id="page-41-2"></span>**[SWS\_UCM\_00005] Rollback to the software prior to Finish the update process** [d](#page-8-2) [UCM](#page-8-2) shall provide a method [Rollback](#page-87-3) to recover from an activation that went wrong.c

Rollback can be called in the case of A/B partitions or [UCM](#page-8-2) uses some other solution to

<span id="page-41-3"></span>**[SWS\_UCM\_00110] Rolling-back the software update** dAt kRolling-Back state, [UCM](#page-8-2) shall disable the changes done by the software update by calling [State Manage](#page-8-7)[ment](#page-8-7) UpdateRequest Service Interface PrepareRollback method for each [Func](#page-8-16)[tion Group](#page-8-16) of the processed [Software Cluster](#page-8-11) in the update session. Then [UCM](#page-8-2) shall call [State Management](#page-8-7) UpdateRequest Service Interface ResetMachine method if any [Software Cluster](#page-8-11) requires a machine reboot to be rolled

<span id="page-41-4"></span>**[SWS\_UCM\_00238]**{DRAFT} **[Rollback](#page-87-3) NotAbleToRollback** dRollback shall raise the error [ApplicationError](#page-8-15) [NotAbleToRollback](#page-102-15) in case failure has occurred

42 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

transition failure from [State Management](#page-8-7) side.c*[\(RS\\_SM\\_00001\)](#page-14-4)*

maintain backups of updated or removed [Software Packages](#page-8-10).

[Package](#page-8-10) defines the activation method.

state is not kReady.c*[\(RS\\_UCM\\_00021\)](#page-18-3)*

even support it.

<span id="page-41-0"></span>**7.1.6.2 Rollback**

*[\(RS\\_UCM\\_00008\)](#page-15-4)*

back.c*[\(RS\\_UCM\\_00008\)](#page-15-4)*

during Rollback.c*[\(RS\\_UCM\\_00020\)](#page-18-1)*

Management

<span id="page-42-5"></span>**[SWS\_UCM\_00239]**{DRAFT} **[Rollback](#page-87-3) OperationNotPermitted** dRollback shall raise the error [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5) in case [UCM](#page-8-2) current

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-8-2) state and this is managed by the [UCM](#page-8-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[2\]](#page-9-4) might be started before [UCM](#page-8-2). In this case there can't be direct interface between [UCM](#page-8-2) and Execution Management [\[2\]](#page-9-4) to define which versions of software would be executed. Instead this would be controlled through persistent controls

<span id="page-42-6"></span>**[SWS\_UCM\_00094] Management of executable software** d[UCM](#page-8-2) shall manage which version of software is available for the Execution Management [\[2\]](#page-9-4) to launch.c*[\(RS\\_-](#page-18-3)*

During the kActivating state [UCM](#page-8-2) modifies the [Boot options](#page-8-20) so that in the next restart for the updated software the new versions will be executed. In the kRolling-Back state, [UCM](#page-8-2) modifies the [Boot options](#page-8-20) so that in the next restart of the updated

<span id="page-42-4"></span>**[SWS\_UCM\_00259]**{DRAFT} **Ending the update session** d[UCM](#page-8-2) shall call [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface StopUpdateSession method when [UCM](#page-8-2) is entering the kCleaning-up state.c*[\(RS\\_UCM\\_00021,](#page-18-3) [RS\\_UCM\\_00018\)](#page-17-3)*

<span id="page-42-3"></span>**[SWS\_UCM\_00020]**{DRAFT} **Finishing the packages activation** d[UCM](#page-8-2) shall provide a method [Finish](#page-83-0) to commit all the changes and clean up all temporary data of the

[UCM](#page-8-2) should also remove [Software Packages](#page-8-10), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-8-10)

<span id="page-42-2"></span>**[SWS\_UCM\_00240]**{DRAFT} **[Finish](#page-83-0) OperationNotPermitted** dFinish shall raise the error [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5) in case there are no activated nor rolled-back [Software Packages](#page-8-10) pending finalization (i.e [UCM](#page-8-2) state is not

For [UCM](#page-8-2) to be able to free all unneeded resources while processing the [Finish](#page-83-0) request, it is up to the vendor and platform specific implementation to make sure that

43 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kActivated nor kRolledBack.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00026\)](#page-20-0)*

obsolete versions of changed [SoftwareCluster](#page-111-0)s aren't executed anymore.

state is not kActivated nor kVerifying.c*[\(RS\\_UCM\\_00020\)](#page-18-1)*

which are referred as [Boot options](#page-8-20) in this document.

software the original versions will be executed.

packages processed.c*[\(RS\\_UCM\\_00015\)](#page-17-4)*

<span id="page-42-1"></span>**7.1.6.4 Finishing activation**

<span id="page-42-0"></span>**7.1.6.3 Boot options**

*[UCM\\_00021\)](#page-18-3)*

[Packages](#page-8-10).

Management

Once [Software Packages](#page-8-10) are transferred to [UCM](#page-8-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-8-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-8-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-8-2) can be queried using the field [CurrentStatus](#page-82-6). The state

<span id="page-43-1"></span>**[SWS\_UCM\_00019] Status Field of Package Management** dThe global state of [UCM](#page-8-2)

<span id="page-43-3"></span>**Figure 7.6: State Machine for the package processing using service interface: [Package-](#page-82-2)**

[UCM](#page-8-2) supported method calls for each value of field [CurrentStatus](#page-82-6) are shown in Fig.

<span id="page-43-2"></span>**[SWS\_UCM\_00086] Unsupported method calls** dUnsupported method calls shall

44 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

raise the [ApplicationError](#page-8-15) [OperationNotPermitted](#page-102-5).c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

shall be provided using the field [CurrentStatus](#page-82-6)c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

<span id="page-43-0"></span>**7.1.7 Status Reporting**

specified in the [7.1.5](#page-37-0) and [7.1.6.](#page-40-0)

machine for [CurrentStatus](#page-82-6) is shown in Fig. [7.6.](#page-43-3)

order.

**[Management](#page-82-2)**

[7.6.](#page-43-3)

Management

<span id="page-44-2"></span>**[SWS\_UCM\_00080] Idle state of Package Management** dkIdle shall be the default

<span id="page-44-7"></span>**[SWS\_UCM\_00150] Cancellation of a Software Package processing** d[ProcessS](#page-86-0)[wPackage](#page-86-0) method shall raise the [ApplicationError](#page-8-15) [ProcessSwPackageCan](#page-102-16)[celled](#page-102-16) if the [Cancel](#page-83-2) method has been called during the processing of a [Software](#page-8-10)

<span id="page-44-6"></span>**[SWS\_UCM\_00149] Return to the Idle state from Processing state** dkIdle state shall be set when [ProcessSwPackage](#page-86-0) returns with error code [ProcessSwPackage-](#page-102-16)[Cancelled](#page-102-16) and if no other [Software Packages](#page-8-10) were previously processed during

<span id="page-44-8"></span>**[SWS\_UCM\_00151] Entering the Ready state of Package Management after a Cancel call** dIf [ProcessSwPackage](#page-86-0) has been cancelled, it shall return error code ProcessSwPackageCancelled and set state to kReady only if at least one other [Software Package](#page-8-10) was previously processed during this processing operation.c

<span id="page-44-3"></span>**[SWS\_UCM\_00081] Processing state of Package Management** dkProcessing state shall be set only if [ProcessSwPackage](#page-86-0) has been called. This shall only be possible, if [CurrentStatus](#page-82-6) is reported as kIdle or kReady.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

<span id="page-44-0"></span>**[SWS\_UCM\_00017] Sequential [Software Package](#page-8-10) Processing** dOnce method [ProcessSwPackage](#page-86-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-8-15) [ServiceBusy](#page-102-17) as long as [CurrentSta](#page-82-6)[tus](#page-82-6) is different than kIdle or kReady.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00003,](#page-14-3) [RS\\_-](#page-20-0)*

<span id="page-44-4"></span>**[SWS\_UCM\_00083] Entering the Ready state of Package Management after a successful processing operation** dkReady state shall be set after a [Software](#page-8-10)

<span id="page-44-9"></span>**[SWS\_UCM\_00152] Entering the Ready state of Package Management after a missing dependency** dkReady state shall be set when [Activate](#page-82-5) fails due to an

<span id="page-44-5"></span>**[SWS\_UCM\_00084]**{DRAFT} **Entering the kActivating state of Package Management** dkActivating shall be set when [Activate](#page-82-5) is called. This triggers the dependency check and returns [ApplicationError](#page-8-15) [MissingDependencies](#page-102-13) if this check

<span id="page-44-10"></span>**[SWS\_UCM\_00153]**{DRAFT} **Action in kActivating state of Package Management** dWhen kActivating is set and after the [State Management](#page-8-7) UpdateRequest Service Interface StartUpdateSession method call by [UCM](#page-8-2), the [UCM](#page-8-2) shall call the [State Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate method

<span id="page-44-1"></span>**[SWS\_UCM\_00260]**{DRAFT} **PrepareUpdate, VerifyUpdate and PrepareRollback orders** d[UCM](#page-8-2) shall compute the order of the [State Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback method

45 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-10) processing has been completed successfully.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

[ApplicationError](#page-8-15) [MissingDependencies](#page-102-13).c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

for each [Function Groups](#page-8-16) to eventually stop them.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

state.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

[Package](#page-8-10).c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

*[\(RS\\_UCM\\_00024\)](#page-19-0)*

*[UCM\\_00026\)](#page-20-0)*

fails.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

this processing operation.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

Management

calls from the dependency model included in the [Software Cluster](#page-8-11) manifests.c

<span id="page-45-2"></span>**[SWS\_UCM\_00261]**{DRAFT} **PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls** dCalls to [State Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback methods shall not

<span id="page-45-3"></span>**[SWS\_UCM\_00262]**{DRAFT} **Update preparation rejected** dIf any one of the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate method call returns error kRejected too many times or for too long (implementation specific thresholds), [UCM](#page-8-2) shall transition from kActivating to kReady states.c*[\(RS\\_UCM\\_00026\)](#page-20-0)*

<span id="page-45-4"></span>**[SWS\_UCM\_00263]**{DRAFT} **Update preparation failure** dIf any one of the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate method returns error kPrepareFailed, [UCM](#page-8-2) shall transition from kActivating to kReady states.c

<span id="page-45-1"></span>**[SWS\_UCM\_00154]**{DRAFT} **Entering the Verifying state of Package Management** dkVerifying shall be set when the dependency check have been performed successfully (all dependencies are satisfied) and that the preparation of the [Soft](#page-8-11)[ware Clusters](#page-8-11) by the [State Management](#page-8-7) has been successfully performed.c

The machine could most likely be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected [Function Groups](#page-8-16) or the platform could be restarted. Immediately after the processed [Software Package](#page-8-10) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like [Functional Cluster](#page-8-6) Platform Health Manager [\[12\]](#page-9-14) is running and user can be protected from any issues caused by the update after the update has finished.

An update could most likely require to reparse the manifests if a machine reset is not needed. It is up to implementer to define if the most suitable timing is after performing the atomic activation of the [Software Clusters](#page-8-11) (switching A/B partition, changing symlinks, etc.) or being triggered by the [State Management](#page-8-7) after the first call of [State Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate method.

<span id="page-45-0"></span>**[SWS\_UCM\_00085]**{DRAFT} **Entering the kActivated state of Package Management** dkActivated state shall be set when the machine or all impacted [Function](#page-8-16) [Groups](#page-8-16) (the ones related to the processed [Software Package](#page-8-10)) have been successfully restarted and verified indicated by successful return of [State Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate method calls.c*[\(RS\\_UCM\\_00024\)](#page-19-0)*

kVerifying state gives the client controlling the update process a chance to perform verification test by calling [State Management](#page-8-7) UpdateRequest Service Interface [SWS\_SM\_91017] VerifyUpdate method, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive](#page-8-1)

46 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Platforms](#page-8-1) and still perform a [Rollback](#page-87-3) if verification indicates the need for it.

*[\(RS\\_UCM\\_00007,](#page-15-1) [RS\\_UCM\\_00021,](#page-18-3) [RS\\_UCM\\_00030\)](#page-20-4)*

be concurrent.c*[\(RS\\_UCM\\_00026\)](#page-20-0)*

*[\(RS\\_UCM\\_00026\)](#page-20-0)*

*[\(RS\\_UCM\\_00024\)](#page-19-0)*

Management

If the system check is successful, the client can decide either to [Rollback](#page-87-3) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-83-0) so that the changes of processed software become permanent. By calling [Finish](#page-83-0) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-83-0) succeeds (including the clean-up), the current [Cur-](#page-82-6)

For [Rollback](#page-87-3) the update software needs to be deactivated and possibly reactivated from original version, e.g. self-update of [UCM](#page-8-2). For this reason [Rollback](#page-87-3) is also performed through two states, similarly as activation. Calling [Rollback](#page-87-3) sets [UCM](#page-8-2) into kRollingBack state where original software version is made executable and where original software is activated by the [State Management](#page-8-7). This is started by calling [State Management](#page-8-7) UpdateRequest Service Interface [SWS\_SM\_91017] PrepareRollback method for each [Software Cluster](#page-8-11). On success, [UCM](#page-8-2) goes to kRolled-Back state. In this state all the changes introduced during update process

<span id="page-46-1"></span>**[SWS\_UCM\_00126]**{DRAFT} **Entering the kRolling-Back state after a Rollback call** dThe state kRolling-Back shall be set when [Rollback](#page-87-3) is called.c*[\(RS\\_UCM\\_-](#page-15-4)*

<span id="page-46-3"></span>**[SWS\_UCM\_00155]**{DRAFT} **Entering the kRolling-Back state after a failure in the kVerifying state** dThe state kRolling-Back shall be set if any of the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate method calls returns the result kVerifyFailed, indicating an internal error in [UCM](#page-8-2).c*[\(RS\\_UCM\\_-](#page-15-4)*

<span id="page-46-6"></span>**[SWS\_UCM\_00264]**{DRAFT} **Update verification rejected** dIf any one of the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate returns error kRejected too many times or for too long (implementation specific thresholds), [UCM](#page-8-2) shall

<span id="page-46-0"></span>**[SWS\_UCM\_00111]**{DRAFT} **Entering the kRolled-Back state** dThe state kRolled-Back shall be set after all calls to [State Management](#page-8-7) UpdateRequest Service Interface PrepareRollback have returned successfully.c*[\(RS\\_UCM\\_00008,](#page-15-4)*

<span id="page-46-2"></span>**[SWS\_UCM\_00146] Entering the Cleaning-up state after a Finish call** dThe state kCleaning-up shall be set when [Finish](#page-83-0) is called and the [UCM](#page-8-2) starts to perform

<span id="page-46-4"></span>**[SWS\_UCM\_00162] Entering the Cleaning-up state after a [RevertProcessedSw-](#page-87-0)[Packages](#page-87-0) call** dThe state kCleaning-up shall be set when [RevertProcessedSw-](#page-87-0)[Packages](#page-87-0) is called in kProcessing or kReady states and the [UCM](#page-8-2) starts to perform

<span id="page-46-5"></span>**[SWS\_UCM\_00163] Action in Cleaning-up state** dWhen kCleaning-up state is set, the [UCM](#page-8-2) shall clean up all data of the processed packages that are not needed any-

47 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

transition to kRolling-Back state.c*[\(RS\\_UCM\\_00030,](#page-20-4) [RS\\_UCM\\_00008\)](#page-15-4)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

more.c*[\(RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

have been deactivated and can be cleaned by calling [Finish](#page-83-0).

[rentStatus](#page-82-6) changes to kIdle.

*[00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

*[00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

*[RS\\_UCM\\_00030\)](#page-20-4)*

Management

<span id="page-47-4"></span>**[SWS\_UCM\_00164] Cleaning up of Software Packages** dIn kCleaning-up state, the [UCM](#page-8-2) may remove (from the UCM buffer for instance) the "physical" Software Package (e.g. zip file) that was used to transport the the SoftwareCluster to the [UCM](#page-8-2).c

<span id="page-47-3"></span>**[SWS\_UCM\_00127] Finishing update sequence** dkIdle shall be set when [Finish](#page-83-0) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started.c*[\(RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

<span id="page-47-5"></span>**[SWS\_UCM\_00147] Return to the Idle state from Cleaning-up state** dkIdle state shall be set when the Clean-up operation has been completed successfully.c*[\(RS\\_-](#page-19-0)*

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-8-2) needs to be

<span id="page-47-6"></span>**[SWS\_UCM\_00157] Detection of reset** dAt start up [UCM](#page-8-2) shall identify if uncontrolled

<span id="page-47-7"></span>**[SWS\_UCM\_00158] Cleanup of interrupted actions** dAfter an uncontrolled reset, [UCM](#page-8-2) shall check non volatile memory integrity, recover processed artifacts in case it is corrupted and resume interrupted actions in order to return the system into a state

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-8-2) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset

<span id="page-47-8"></span>**[SWS\_UCM\_00115]**{DRAFT} **History** d[UCM](#page-8-2) shall provide a method [GetHistory](#page-83-3) to retrieve all actions that have been performed by [UCM](#page-8-2) when exiting kVerifying state

<span id="page-47-9"></span>**[SWS\_UCM\_00160]**{DRAFT} **Processing results records** d[UCM](#page-8-2) shall save activation time and activation result of processed [Software Packages](#page-8-10) in the history.c*[\(RS\\_-](#page-20-3)*

48 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

from where [UCM](#page-8-2) can continue serving its Clients.c*[\(RS\\_UCM\\_00027\)](#page-20-5)*

from a specific time window input parameter.c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

*[\(RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00030\)](#page-20-4)*

<span id="page-47-0"></span>**7.1.8 Robustness against reset**

reset occurred.c*[\(RS\\_UCM\\_00027\)](#page-20-5)*

<span id="page-47-1"></span>**7.1.8.1 Boot monitoring**

<span id="page-47-2"></span>**7.1.9 History**

*[UCM\\_00032\)](#page-20-3)*

robust against interruptions like power downs.

or modify the boot options to trigger a rollback.

*[UCM\\_00024\)](#page-19-0)*

Management

<span id="page-48-3"></span>**[SWS\_UCM\_00004] Report software information** d[UCM](#page-8-2) shall provide a method [GetSwClusterInfo](#page-85-0) of the interface service [PackageManagement](#page-82-2) to provide the identifiers and versions of the [SoftwareCluster](#page-111-0)s that are in state kPresent.c*[\(RS\\_-](#page-14-1)*

<span id="page-48-6"></span>**[SWS\_UCM\_00030] Report changes** d[UCM](#page-8-2) shall provide a method [GetSwCluster-](#page-84-0)[ChangeInfo](#page-84-0) of the interface service [PackageManagement](#page-82-2) to provide the identifiers and versions of the [SoftwareCluster](#page-111-0) that are in state kAdded, kUpdated or kRe-

<span id="page-48-4"></span>**[SWS\_UCM\_00185]**{DRAFT} **Provide Software Cluster general information** [d](#page-8-2) [UCM](#page-8-2) shall provide a method [GetSwClusterDescription](#page-85-4) to return the version, type approval, license and release notes of the [SoftwareCluster](#page-111-0) that are in state kPre-

[UCM](#page-8-2) provides service interface using ara::com. There is no authentication of the

<span id="page-48-7"></span>**[SWS\_UCM\_00103]**{DRAFT} **Update to older [Software Cluster](#page-8-11) version than currently present** dIn order to avoid an attacker to install an old [Software Clus](#page-8-11)[ter](#page-8-11) version having known security flaws, [UCM](#page-8-2) shall prohibit its processing. In case of such attempt, [UCM](#page-8-2) [TransferExit](#page-88-0) shall raise the [ApplicationError](#page-8-15) [OldVer](#page-102-18)[sion](#page-102-18), keep within history this tentative and delete old [Software Package](#page-8-10).c*[\(RS\\_-](#page-20-6)*

<span id="page-48-5"></span>**[SWS\_UCM\_CONSTR\_00002]**{DRAFT} **UCM confidential information handling** dThe methods [GetSwClusterInfo](#page-85-0), [GetSwClusterChangeInfo](#page-84-0), [GetHistory](#page-83-3), [GetSwClusterDescription](#page-85-4) and [GetSwPackages](#page-85-1) shall only be mapped via ara:- :com to a secure endpoint using secure communication channel providing confiden-

<span id="page-48-2"></span>**[SWS\_UCM\_00202]**{DRAFT} **Trusted Platform compliance** d[UCM](#page-8-2) shall ensure that after provisioning updates, all the necessary changes to maintain the Trusted Platform

The authentication tag of the Trusted Platform corresponding to the updated/removed/added executable files should also be updated/removed/added. See also Chap-

49 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ter 7.10 of the Execution Management [\[2\]](#page-9-4) for details on the Trusted Platform.

For authentication of the [Software Package](#page-8-10), you can refer to [7.1.3](#page-31-0)

tiality protection.c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011\)](#page-16-0)*

<span id="page-48-0"></span>**7.1.10 Version Reporting**

moved.c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

sent.c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00011\)](#page-16-0)*

<span id="page-48-1"></span>**7.1.11 Securing Software Updates**

client in [UCM](#page-8-2)'s update sequence.

are carried out.c*[\(RS\\_EM\\_00014\)](#page-14-5)*

*[UCM\\_00002\)](#page-14-1)*

*[UCM\\_00031\)](#page-20-6)*

Management

<span id="page-49-0"></span>**7.1.12 Functional cluster lifecycle**

There are no requirements of shutdown behaviour from [UCM](#page-8-2) functional cluster.

50 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-49-1"></span>**7.1.12.1 Shutdown behaviour**

Management

<span id="page-50-0"></span>**7.2 UCM Master**

<span id="page-50-2"></span>**7.2.2 Technical Overview**

instances.

<span id="page-50-1"></span>**7.2.1 UCM Master Functional Cluster lifecycle**

<span id="page-50-3"></span>**[SWS\_UCM\_01205]**{DRAFT} **[UCM Master](#page-8-12) internal state persistency** d[UCM Mas](#page-8-12)[ter](#page-8-12) shall persist its state to be able to resume on-going update campaign after an

[UCM Master](#page-8-12) objective is to provide a standard Adaptive Autosar solution to safely and

[UCM Master](#page-8-12) receives packages from [Backend](#page-8-21) or Diagnostic tool, parses and interprets the [Vehicle Package](#page-8-13), transfers or streams [Software Packages](#page-8-10) to suitable targets ([UCM](#page-8-2) subordinate or Diagnostic Application) and orchestrates the processing, activations and eventual rollbacks. All these actions are what is called a campaign which [UCM Master](#page-8-12) is coordinating. The [UCM](#page-8-2) of the machines in the same network of a [UCM Master](#page-8-12), candidates target of a campaign, are referred to as [UCM](#page-8-2) subordinates.

**Figure 7.7: Example of [UCM Master](#page-8-12) architecture overview within a vehicle**

The [UCM Master](#page-8-12) could be considered as a set of add-on features that could enrich any [UCM](#page-8-2) instance. Therefore, as per the [UCM](#page-8-2) APIs, the [UCM Master](#page-8-12) APIs are part of the [Adaptive Platform Services](#page-8-22). [UCM](#page-8-2) and [UCM Master](#page-8-12) have separate service

The [OTA Client](#page-8-23) establishes a communication between [Backend](#page-8-21) and [UCM Master](#page-8-12) so that they can exchange information of the installed [Software Clusters](#page-8-11) in the

51 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

securely update a complete vehicle Over The Air or by a Diagnostic Tester.

intended or unintended reboot.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00042\)](#page-23-1)*

Management

vehicle and the [Software Clusters](#page-8-11) available in the [Backend](#page-8-21). This communication could be triggered by [OTA Client](#page-8-23) with a scheduler and [UCM Master](#page-8-12) to request the updates in case of newly available [Software Clusters](#page-8-11) (pull case) or by [Back](#page-8-21)[end](#page-8-21) to push, for instance, an important security update to a fleet of vehicles (push case). The computation to find new [Software Clusters](#page-8-11) versions and resolution of dependencies between [Software Clusters](#page-8-11) can be either done at [UCM Master](#page-8-12) or

Vehicle Driver interface [Adaptive Application](#page-8-4) is required if it is needed during an update campaign to interact with vehicle human driver through for instance Human-Machine Interface. Download of packages from a [Backend](#page-8-21) could have various financial costs for the driver depending of communication types, so consent from driver

Vehicle State Manager [Adaptive Application](#page-8-4) is required if it is needed during an update campaign to control the vehicle state for safety purposes. For instance, it could be required for safety to have standing still vehicle, shut-off engine, closed doors, etc.

The [UCM Master](#page-8-12) acts as a client of the service interface offered by the [UCM](#page-8-2) subordinates, already specified in [UCM](#page-8-2). However, the [UCM Master](#page-8-12) also offers three different service interfaces to [OTA Client](#page-8-23), Vehicle Driver interface and Vehicle State Manager respectively. [UCM Master](#page-8-12) aggregates [UCM](#page-8-2) subordinates states and can report

An [UCM Master](#page-8-12) receives a [Vehicle Package](#page-8-13) and transfers or streams [Software](#page-8-10) [Package](#page-8-10)(s) to the [UCM](#page-8-2) subordinates for an [AUTOSAR Adaptive Platform](#page-8-1) [Soft](#page-8-11)[ware Cluster](#page-8-11) update. A [Vehicle Package](#page-8-13) contains instructions for orchestrating updates between [ECUs](#page-8-5). The [UCM Master](#page-8-12) provides information about [ECUs](#page-8-5) in the

<span id="page-51-2"></span>**[SWS\_UCM\_01001]**{DRAFT} **[UCM Master](#page-8-12) processes [Vehicle Package](#page-8-13)** dAn [UCM](#page-8-12) [Master](#page-8-12) shall receive a [Vehicle Package](#page-8-13) and transfers corresponding [Software](#page-8-10)

<span id="page-51-3"></span>**[SWS\_UCM\_01003]**{DRAFT} **[UCM Master](#page-8-12) checks states of [UCM](#page-8-2) subordinates** dAn [UCM Master](#page-8-12) shall check the status of its [UCM](#page-8-2) subordinates to make sure no interfering

[UCM Master](#page-8-12) should for instance make sure that there is no ongoing diagnostic updates before starting an update campaign by checking the reported state(s) of the [UCM](#page-8-2)

<span id="page-51-1"></span>**[SWS\_UCM\_01004]**{DRAFT} **Only one [UCM Master](#page-8-12) shall be active per network domain** dAs [UCM Master](#page-8-12) is distributing [Software Packages](#page-8-10) and coordinating [UCM](#page-8-2) subordinates, no other [UCM Master](#page-8-12) shall be active within a network domain in order

52 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-10)(s) to its [UCM](#page-8-2) subordinates.c*[\(RS\\_UCM\\_00039,](#page-23-0) [RS\\_UCM\\_00043\)](#page-24-0)*.

before starting an [UCM](#page-8-2) activation or during its processing.

its status field to a [Backend](#page-8-21) through its [OTA Client](#page-8-23).

vehicle, installed software and update campaign resolution.

update is currently ongoing.c*[\(RS\\_UCM\\_00043\)](#page-24-0)*

subordinate(s) to be idle.

<span id="page-51-0"></span>**7.2.3 UCM Master general behaviour**

[Backend](#page-8-21).

could be suitable.

Management

to avoid any interferences and guaranty success of an update campaign.c*[\(RS\\_UCM\\_-](#page-23-2)*

For [UCM Master](#page-8-12) to distribute [Software Packages](#page-8-10) to other [UCM](#page-8-2) subordinates, [UCM](#page-8-12) [Master](#page-8-12) has to identify [UCM](#page-8-2) subordinates in vehicle. This identification could be at boot or later but at least before any communication with [Backend](#page-8-21) are engaged. Each [UCM](#page-8-2) has a unique identifier in [Vehicle Package](#page-8-13) ucmModuleInstantiation called identifier to help [UCM Master](#page-8-12) transferring packages to targeted [UCM](#page-8-2)s. To get such identifier, [UCM Master](#page-8-12) will perform first a service discovery through ara::com to get all [UCM](#page-8-2)s service instances available. Then [UCM Master](#page-8-12) will call [GetId](#page-84-1) method for each [UCM](#page-8-2) subordinates returning each corresponding ucmModuleInstantiation identifiers.

<span id="page-52-4"></span>**[SWS\_UCM\_00009]**{DRAFT} **[UCM](#page-8-2) exposing its identifier** d[UCM](#page-8-2) shall provide a method [GetId](#page-84-1) returning its ucmModuleInstantiation identifier.c*[\(RS\\_UCM\\_00036\)](#page-22-0)*

If an [ECU](#page-8-5) hosting [UCM](#page-8-2) subordinate is replaced physically, it will register its services to the registry at boot up and [UCM Master](#page-8-12) will be able to communicate with [UCM](#page-8-2)

<span id="page-52-5"></span>**[SWS\_UCM\_01005]**{DRAFT} **[UCM Master](#page-8-12) is discovering [UCM](#page-8-2)s in vehicle** d[UCM](#page-8-12) [Master](#page-8-12) shall continuously look for [UCM](#page-8-2) service instances (use of StartFindService()

If a [UCM Master](#page-8-12) is failing, another inactive [UCM Master](#page-8-12) could be used or activated

Default (at boot) Master/Subordinate hierarchy or priority could be optionally overwritten for each campaign based on [Vehicle Package](#page-8-13) content at the condition [OTA](#page-8-23)

[UCM Master](#page-8-12) has generally same transfer API as [UCM](#page-8-2) in order to simplify implementation and reuse code as much as possible (could be shared library between [UCM](#page-8-2) and

<span id="page-52-3"></span>**[SWS\_UCM\_01006]**{DRAFT} **Start transfer of a [Vehicle Package](#page-8-13) to [UCM Mas](#page-8-12)[ter](#page-8-12)** d[UCM Master](#page-8-12) shall provide method [TransferVehiclePackage](#page-95-0) via ARA::COM to [OTA Client](#page-8-23).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)* It is necessary to distinguish [Vehicle Package](#page-8-13) (UCM Master specific) from [Software Packages](#page-8-10) transfer.

<span id="page-52-2"></span>**[SWS\_UCM\_01011]**{DRAFT} **[TransferVehiclePackage](#page-95-0) InsufficientMemory** [d](#page-95-0) [TransferVehiclePackage](#page-95-0) method shall raise the [ApplicationError](#page-8-15) [Insuf](#page-102-2)[ficientMemory](#page-102-2) if the UCM buffer has not enough resources to process the corre-

53 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*[00037\)](#page-23-2)*

subordinate(s).

by [OTA Client](#page-8-23).

[UCM Master](#page-8-12)).

call).c*[\(RS\\_UCM\\_00036\)](#page-22-0)*

[Client](#page-8-23) could properly parse [Vehicle Package](#page-8-13)s.

sponding Vehicle Package.c*[\(RS\\_UCM\\_00013\)](#page-17-1)*

<span id="page-52-1"></span>**7.2.5 UCM Master Software Packages transfer or streaming**

<span id="page-52-0"></span>**7.2.4 UCM identification**

Management

<span id="page-53-0"></span>**[SWS\_UCM\_01012]**{DRAFT} **[TransferVehiclePackage](#page-95-0) InsufficientComputationPower** d[TransferVehiclePackage](#page-95-0) method shall raise the error [Applica](#page-8-15)[tionError](#page-8-15) [InsufficientComputationPower](#page-102-19) if there is no enough computational

<span id="page-53-1"></span>**[SWS\_UCM\_01007]**{DRAFT} **Start transfer of a [Software Package](#page-8-10) to [UCM Mas](#page-8-12)[ter](#page-8-12)** d[UCM Master](#page-8-12) shall provide method [TransferStart](#page-94-0) via ARA::COM to [OTA](#page-8-23)

<span id="page-53-9"></span>**[SWS\_UCM\_01014]**{DRAFT} **Packages transferring sequence** d[TransferStart](#page-94-0) method shall raise the [ApplicationError](#page-8-15) [UnexpectedPackage](#page-101-11) if the [Software](#page-8-10) [Package](#page-8-10) name parameter was not a value of the [RequestedPackage](#page-90-1) field.c*[\(RS\\_-](#page-24-0)*

<span id="page-53-2"></span>**[SWS\_UCM\_01008]**{DRAFT} **Transfer data of a [Vehicle Package](#page-8-13) or [Software](#page-8-10) [Package](#page-8-10) to [UCM Master](#page-8-12)** d[UCM Master](#page-8-12) shall provide method [TransferData](#page-93-0) via

<span id="page-53-4"></span>**[SWS\_UCM\_01013]**{DRAFT} **Too big block size received by [UCM Master](#page-8-12)** dIn the case the received block size with [TransferData](#page-93-0) exceeds the block size returned by [TransferStart](#page-94-0) or [TransferVehiclePackage](#page-95-0) for the same TransferId, [UCM](#page-8-12) [Master](#page-8-12) shall raise the [ApplicationError](#page-8-15) [IncorrectBlockSize](#page-101-6).c*[\(RS\\_UCM\\_-](#page-21-0)*

<span id="page-53-3"></span>**[SWS\_UCM\_01009]**{DRAFT} **Exit the transfer of a [Vehicle Package](#page-8-13) or [Soft](#page-8-10)[ware Package](#page-8-10) to [UCM Master](#page-8-12)** d[UCM Master](#page-8-12) shall provide method [TransferExit](#page-94-1)

<span id="page-53-6"></span>**[SWS\_UCM\_01015]**{DRAFT} **Invalid Vehicle Package manifest** d[TransferExit](#page-94-1) shall raise the error [InvalidPackageManifest](#page-102-0) when a Vehicle Package manifest is

<span id="page-53-7"></span>**[SWS\_UCM\_01016]**{DRAFT} **Invalid Package Manifest** d[UCM Master](#page-8-12) shall raise the error [InvalidPackageManifest](#page-102-0) in case a manifest file is not compliant with the

<span id="page-53-5"></span>**[SWS\_UCM\_01010]**{DRAFT} **Delete a [Vehicle Package](#page-8-13) transferred to [UCM](#page-8-12) [Master](#page-8-12)** d[UCM Master](#page-8-12) shall provide method [DeleteTransfer](#page-91-0) via ARA::COM to

<span id="page-53-8"></span>**[SWS\_UCM\_01017]**{DRAFT} **RequestedPackage field** d[UCM Master](#page-8-12) shall provide the field [RequestedPackage](#page-90-1) containing the requested [Software Package](#page-8-10) name and version as defined in update campaign. Changing this field is a notification for the [OTA Client](#page-8-23) to start transfer of the requested [Software Package](#page-8-10).c*[\(RS\\_UCM\\_-](#page-23-1)*

[OTA Client](#page-8-23) does not know what [Software Packages](#page-8-10) should be transferred in a given campaign contained in a [Vehicle Package](#page-8-13). [OTA Client](#page-8-23) can know what [Software Package](#page-8-10) is expected to be transferred by subscribing to [UCM Master](#page-8-12)'s [RequestedPackage](#page-90-1) field. Version is added to support campaigns which need an update path for a [Software Package](#page-8-10) requiring an intermediate update to a transitional

54 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

not compliant with the Autosar schema.c*[\(RS\\_UCM\\_00036,](#page-22-0) [RS\\_UCM\\_00043\)](#page-24-0)*

ARA::COM to [OTA Client](#page-8-23).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00036\)](#page-22-0)*

via ARA::COM to [OTA Client](#page-8-23).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00036\)](#page-22-0)*

AUTOSAR schema.c*[\(RS\\_UCM\\_00036,](#page-22-0) [RS\\_UCM\\_00043\)](#page-24-0)*

[OTA Client](#page-8-23).c*[\(RS\\_UCM\\_00036\)](#page-22-0)*

resources to initiate the transfer.c*[\(RS\\_UCM\\_00013\)](#page-17-1)*

[Client](#page-8-23).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00036\)](#page-22-0)*

*[UCM\\_00043\)](#page-24-0)*

*[00035\)](#page-21-0)*

*[00042\)](#page-23-1)*

Management

version. In this case the version parameter makes it unambiguous which package

In order to have interoperability between several vendors platforms, [Adaptive Ap](#page-8-4)[plications](#page-8-4) interacting with [UCM Master](#page-8-12) via ara::com like [OTA Client](#page-8-23), Vehicle State Manager or Vehicle Driver Interface have their APIs specified. However, their

[OTA Client](#page-8-23) is an [Adaptive Application](#page-8-4) that sets communication channel between [Backend](#page-8-21) and [UCM Master](#page-8-12). It uses the [UCM Master](#page-8-12) as a service provider via ARA::COM. The communication between [Backend](#page-8-21) and [OTA Client](#page-8-23) is abstracted and details like protocol are out of scope for this specification document. [OTA Client](#page-8-23) shall make sure [Backend](#page-8-21) is providing the right information and packages to the vehicle

<span id="page-54-2"></span>**[SWS\_UCM\_01101]**{DRAFT} **Provide information of installed [Software Clus](#page-8-11)[ters](#page-8-11) in vehicle** d[UCM Master](#page-8-12) shall provide a method [GetSwClusterInfo](#page-92-0) to return information of all [Software Cluster](#page-8-11) present in the vehicle.c*[\(RS\\_UCM\\_00033\)](#page-20-7)*

[UCM Master](#page-8-12) can aggregate [Software Cluster](#page-8-11) information from several [UCM](#page-8-2)s within a vehicle and returns the result to a [Backend](#page-8-21) which can compute if there is any new [Software Cluster](#page-8-11) available and decide to send to [UCM Master](#page-8-12) through

<span id="page-54-3"></span>**[SWS\_UCM\_01102]**{DRAFT} **Get information of available [Software Clusters](#page-8-11) in [Backend](#page-8-21)** d[UCM Master](#page-8-12) shall provide a method [SwPackageInventory](#page-92-1) which argument contains information about [Software Cluster](#page-8-11)s present in [Backend](#page-8-21) for the

<span id="page-54-4"></span>**[SWS\_UCM\_01103]**{DRAFT} **Inform [Backend](#page-8-21) of needed [Software Clusters](#page-8-11) for an update** dOn [SwPackageInventory](#page-92-1) call, [UCM Master](#page-8-12) shall compare the supplied list of available [Software Cluster](#page-8-11)s in the [Backend](#page-8-21) for the vehicle to its own internal information of present [Software Cluster](#page-8-11)s in the vehicle and return the list

The [OTA Client](#page-8-23) uses this returned [Software Cluster](#page-8-11)s list to request the selected

<span id="page-54-5"></span>**[SWS\_UCM\_01119]**{DRAFT} **Report information of [Software Packages](#page-8-10)** d[UCM](#page-8-12) [Master](#page-8-12) shall provide a method [GetSwPackages](#page-92-2) to return the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of

55 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

version shall be transferred as both have the same name assigned.

detailed behaviours are out of scope for this specification document.

by identifying the vehicle, by for instance sending VIN to [Backend](#page-8-21).

of [Software Cluster](#page-8-11)s selected for update.c*[\(RS\\_UCM\\_00033\)](#page-20-7)*

<span id="page-54-0"></span>**7.2.6 Adaptive Applications interacting with UCM Master**

<span id="page-54-1"></span>**7.2.6.1 OTA Client**

[OTA Client](#page-8-23) a [Vehicle Package](#page-8-13).

vehicle.c*[\(RS\\_UCM\\_00033\)](#page-20-7)*

packages to the [Backend](#page-8-21).

[Software Packages](#page-8-10).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

Management

Vehicle driver interface could be required by legal constrains or communication cost consideration. To support mandatory safety and security critical updates, driver inter-

• Requesting transfer, processing or activation permission from vehicle driver

vehicle in order to proceed to next step into the update campaign

• Notifying vehicle driver of safety and security measures he has to apply to the

<span id="page-55-4"></span>**[SWS\_UCM\_01105]**{DRAFT} **Interaction of [UCM Master](#page-8-12) with Vehicle Driver** d[UCM](#page-8-12) [Master](#page-8-12) shall provide a method [DriverApproval](#page-98-0) in order to receive the confirmation

The Vehicle Driver Interface [Adaptive Application](#page-8-4) could adapt its notification content related to safety by subscribing to the UCM Master's [SafetyPolicy](#page-97-0) field.

<span id="page-55-2"></span>**[SWS\_UCM\_01117]**{DRAFT} **UCM Master [SafetyState](#page-97-1) field** d[UCM Master](#page-8-12) shall provide to vehicle driver interface the [SafetyState](#page-97-1) field.c*[\(RS\\_UCM\\_00038,](#page-23-3) [RS\\_-](#page-23-2)*

[UCM Master](#page-8-12) can notify vehicle driver with [SafetyState](#page-97-1) field if the vehicle safety is

<span id="page-55-6"></span>**[SWS\_UCM\_01118]**{DRAFT} **UCM Master waiting for vehicle driver approval** dIn the case approval from driver is requested as configured in [VehiclePack](#page-115-0)[age](#page-115-0), [UCM Master](#page-8-12) shall wait for [DriverApproval](#page-98-0) method with parameter [Ap](#page-98-1)[proval](#page-98-1)=True before transitioning state from kVehiclePackageTransferring to kSoftwarePackage\_Transferring, kSoftwarePackage\_Transferring to

<span id="page-55-1"></span>**[SWS\_UCM\_CONSTR\_00003]**{DRAFT} **Exclusive use of Vehicle Driver Interface** dSoftware Integrator shall ensure that only one [Adaptive Application](#page-8-4) is using the

For example, the integrator may restrict the access of Vehicle Driver Interface from [UCM Master](#page-8-12) by configuring the Identity and Access Management functional cluster

<span id="page-55-5"></span>**[SWS\_UCM\_01107]**{DRAFT} **[UCM Master](#page-8-12) provides progress information to Vehicle Driver** d[UCM Master](#page-8-12) shall provide to Vehicle Driver Interface [Adaptive Ap](#page-8-4)[plication](#page-8-4) methods [GetSwTransferProgress](#page-99-0) and [GetSwProcessProgress](#page-99-1) in order for [UCM Master](#page-8-12) to inform progress of respectively update campaign's transfer

<span id="page-55-3"></span>**[SWS\_UCM\_CONSTR\_00004]**{DRAFT} **Unsupported safety policy by Vehicle driver interface** dIn the case [SafetyPolicy](#page-97-0) field is not a supported safety policy Vehicle driver interface, it shall call the method [DriverApproval](#page-98-0) with parameter SafeToUpdate=False and [SafetyPolicy](#page-98-2)='notSupportedSafetyPolicy'.c*[\(RS\\_-](#page-23-2)*

56 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

breached during the update, by for instance popping-up a message.

kProcessing or kProcessing to kActivating.c*[\(RS\\_UCM\\_00038\)](#page-23-3)*

[UCM Master](#page-8-12)'s Vehicle Driver Interface.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

<span id="page-55-0"></span>**7.2.6.2 Vehicle Driver Interface**

of the vehicle driver's approval.c*[\(RS\\_UCM\\_00038\)](#page-23-3)*

action can be used for:

*[UCM\\_00037\)](#page-23-2)*

accordingly.

*[UCM\\_00037\)](#page-23-2)*

and processing.c*[\(RS\\_UCM\\_00038\)](#page-23-3)*

Management

<span id="page-56-1"></span>**[SWS\_UCM\_01120]**{DRAFT} **Provide [Software Packages](#page-8-10) general information** [d](#page-8-12) [UCM Master](#page-8-12) shall provide a method [GetSwPackageDescription](#page-99-2) to return the description of each [Software Packages](#page-8-10) that are part of current campaign and that are

Vehicle State Manager is collecting states from the several vehicle [ECU](#page-8-5)s and informs [UCM Master](#page-8-12) when the safety state computed based on the safety policy referred in the [Vehicle Package](#page-8-13) is changing. If the safety policy is not met, the [UCM Master](#page-8-12)

• Inform vehicle driver that the safety conditions are not met to continue the update

<span id="page-56-5"></span>**[SWS\_UCM\_01109]**{DRAFT} **[UCM Master](#page-8-12) provides a safety policy interface** d[UCM](#page-8-12) [Master](#page-8-12) shall provide a field [SafetyPolicy](#page-100-3) for which values are available in [Vehi-](#page-115-0)

<span id="page-56-6"></span>**[SWS\_UCM\_01110]**{DRAFT} **[UCM Master](#page-8-12) SafetyState method** d[UCM Master](#page-8-12) shall provide a method [SafetyState](#page-100-4) to get informed of vehicle state changes.c*[\(RS\\_-](#page-23-2)*

<span id="page-56-2"></span>**[SWS\_UCM\_CONSTR\_00005]**{DRAFT} **Safety state change** dVehicle State Manager Adaptive Application shall call [SafetyState](#page-100-4) method provided by [UCM Master](#page-8-12)

<span id="page-56-4"></span>**[SWS\_UCM\_CONSTR\_00009]**{DRAFT} **Safety policy change** dVehicle State Manager Adaptive Application shall call [SafetyState](#page-100-4) method provided by [UCM Master](#page-8-12) when the field [SafetyPolicy](#page-100-3) is changing.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

<span id="page-56-3"></span>**[SWS\_UCM\_CONSTR\_00006]**{DRAFT} **Exclusive use of Vehicle State Manager** dSystem Integrator shall ensure that Vehicle State Manager is the exclusive user of the

For example, the integrator may restrict the access to Vehicle State Manager in config-

<span id="page-56-7"></span>**[SWS\_UCM\_CONSTR\_00007]**{DRAFT} **Unsupported safety policy by Vehicle State Manager** dIn the case the requested [SafetyPolicy](#page-100-3) field is not supported by Vehicle State Manager, it shall call [SafetyState](#page-100-4) method with parameter [SafeToUp](#page-101-12)[date](#page-101-12)=False and [SafetyPolicy](#page-100-5)='notSupportedSafetyPolicy'.c*[\(RS\\_UCM\\_00037\)](#page-23-2)*

<span id="page-56-8"></span>**[SWS\_UCM\_CONSTR\_00008]**{DRAFT} **Switching vehicle into update mode** dVehicle State Manager shall change vehicle's state and its [ECUs](#page-8-5) in the right update

This vehicle state change could be triggered based on UCM Master State Machine.

57 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

mode in order to avoid any timeout issues during update.c*[\(RS\\_UCM\\_00037\)](#page-23-2)*

when the safety state is changing.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

uring the Identity and Access Management functional cluster accordingly.

[SafetyState](#page-100-4) method.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

contained in [Vehicle Package](#page-8-13).c*[\(RS\\_UCM\\_00033,](#page-20-7) [RS\\_UCM\\_00038\)](#page-23-3)*

• postpone, pause or cancel the update until policy is met

<span id="page-56-0"></span>**7.2.6.3 Vehicle State Manager**

[clePackage](#page-115-0).c*[\(RS\\_UCM\\_00037\)](#page-23-2)*

can for instance decide to:

*[UCM\\_00037\)](#page-23-2)*

Management

Flashing Adapter is an application that is used in the case [UCM Master](#page-8-12) is updating a [AUTOSAR Classic Platform](#page-8-3) or any platform that can be flashed using diagnostic. It contains OEM specific diagnostic sequences and communicates via ara::com with the [UCM Master](#page-8-12) and the [AUTOSAR Adaptive Platform](#page-8-1), and uses an implementation of diagnostic protocol data unit application programming interface ([D-PDU API](#page-8-24))

<span id="page-57-1"></span>**[SWS\_UCM\_CONSTR\_00011]**{DRAFT} **Flashing Adapter provided interface** dFlashing Adapter shall provide the same ara::com service interface as [UCM](#page-8-2)

58 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

to communicate with Classic ECUs over the Vehicle Bus.

([\[SWS\\_UCM\\_00131\]](#page-82-4)).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

<span id="page-57-0"></span>**7.2.6.4 Flashing Adapter**

Management

<span id="page-58-0"></span>**7.2.7 Non Adaptive Platform update**

protocol module implementations.

are optional.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

optional.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

optional.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

<span id="page-58-2"></span>**[SWS\_UCM\_01121]**{DRAFT} **Adaptive Platform interface provided for Flashing Adapter** dThe interface provided by the [AUTOSAR Adaptive Platform](#page-8-1) in order to update non AUTOSAR Platform should comply with ISO 22900-2:2017 ([D-PDU API](#page-8-24)) but as this standard's coverage is wide, it is allowed to implement a reduced API that is needed to update for instance a [AUTOSAR Classic Platform](#page-8-3).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

The implementation of the [D-PDU API](#page-8-24) is processing binary data from the Flashing Adapter and do all of the required session, transport and network layer handling to send and receive the data on the physical vehicle bus with respect to the underlying protocols. The reason of using ISO 22900-2:2017 is to ensure that the specific Flashing Adapter from any vehicle or tool manufacturer can operate on a common software interface and can easily exchange [MVCI](#page-8-25) (Modular Vehicle Communication Interface)

In the case the targeted ECU by an update does not have the capability to switch between current and new [Software Cluster](#page-8-11), the vehicle package campaign should foresee to download not only the new version but also the currently installed version of the Software Cluster to be updated in order to make possible a rollback from the new version to the old version of the [Software Cluster](#page-8-11). The location to store the current [Software Package](#page-8-10) could be the Flashing Adapter but ultimately it has to be

<span id="page-58-3"></span>**[SWS\_UCM\_01122]**{DRAFT} **Supported physical layers by [D-PDU API](#page-8-24) implementation** dISO\_11898\_2\_DWCAN (Dual Wire CAN), ISO\_11898\_3\_DWFTCAN (Dual Wire CAN Fault tolerant), SAE\_J2411\_SWCAN (Single Wire CAN) and IEEE\_802\_3(Ethernet) physical layers shall be supported if their respective physical vehicle bus is available inside the ECU, all other physical layers present in [D-PDU API](#page-8-24)

<span id="page-58-4"></span>**[SWS\_UCM\_01123]**{DRAFT} **Supported application layers by [D-PDU API](#page-8-24) implementation** dISO\_15765\_3 (Unified diagnostic services, UDS on CAN, ISO withdrawn UDS), ISO\_14229\_3 (Unified diagnostic services on CAN implementation, UDSon-CAN) and ISO\_14229\_5 (Unified diagnostic services on Internet Protocol implementation, UDSonIP) application layers shall be supported if their respective application layer is available inside the ECU, all other application layers present in [D-PDU API](#page-8-24) are

<span id="page-58-5"></span>**[SWS\_UCM\_01124]**{DRAFT} **Supported protocols by [D-PDU API](#page-8-24) implementation** dISO UDS on CAN with Application layer ISO\_15765\_3, ISO UDS on CAN with Application layer ISO\_14229\_3 (UDSonCAN) and ISO UDS on DoIP with Application layer ISO\_14229\_5 (UDSonIP) protocols shall be supported, all other protocols are

59 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

available to Flashing Adapter in order to flash it in case of a rollback.

<span id="page-58-1"></span>**7.2.7.1 D-PDU API implementation support**

Management

These protocols are present in 'Table B.2 - Standard protocol combination list' of ISO

Dynamic Link Libraries for Windows operating system are not required. The Windows installation process out of ISO 22900-2:2017(E) chapter 8.7.2 is not applicable to the

<span id="page-59-2"></span>**[SWS\_UCM\_01125]**{DRAFT} **Separation of [D-PDU API](#page-8-24)-Software with the [MVCI](#page-8-25) protocol module firmware** dA [D-PDU API](#page-8-24) implementation may be split at OSI-Layer 4 into a [D-PDU API](#page-8-24) implementation on OSI-Layer 5 (usually in the PC itself) and the

<span id="page-59-3"></span>**[SWS\_UCM\_01126]**{DRAFT} **Root description file ([RDF](#page-8-27))** dWithin an [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1), only one [D-PDU API](#page-8-24) implementation is required for [UCM](#page-8-2), therefore the [D-PDU API](#page-8-24) implementation may not use the [D-PDU API](#page-8-24) root descrip-

The only instance of the [D-PDU API](#page-8-24) within a [Software Cluster](#page-8-11) can be statically

<span id="page-59-4"></span>**[SWS\_UCM\_01127]**{DRAFT} **Module Description File ([MDF](#page-8-28))** dThe [D-PDU API](#page-8-24) implementation should not implement a protocol description file.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

<span id="page-59-5"></span>**[SWS\_UCM\_01128]**{DRAFT} **Symbolic names and IDs** dThe Flashing Adapter may operate the [D-PDU API](#page-8-24) without using symbolic names and IDs during runtime. If the use case excludes frequent changes to the [MDF](#page-8-28)s, simple Flashing Adapter may even hardcode (e.g. in a header file) all necessary IDs and operate the [D-PDU API](#page-8-24) without

<span id="page-59-6"></span>**[SWS\_UCM\_01129]**{DRAFT} **SAE J2534-1 and RP 1210a compatibility** d[D-PDU](#page-8-24) [API](#page-8-24) implementation may not be compatible to SAE J2534-1 and RP 1210a.c*[\(RS\\_-](#page-21-0)*

<span id="page-59-7"></span>**[SWS\_UCM\_01130]**{DRAFT} **ComPrimitives in RawMode** d[D-PDU API](#page-8-24) implemen-

PDULockResource() and PDUUnlockResource() are used to lock and unlock exclusive access to a ComLogicalLink in case of parallel usage of the [D-PDU API](#page-8-24) implementation by multiple applications on the same physical communication link. Flashing of

60 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

tation may not implement the IOCTL filter data structure.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

The supported protocol module types are fixed in the [UCM](#page-8-2) use case.

The Adaptive Platform does not need any migration path.

<span id="page-59-1"></span>**7.2.7.3 Not required D-PDU API functions**

[AUTOSAR Adaptive Platform](#page-8-1) which is using POSIX Operating System.

[VCI](#page-8-26)-Module on OSI-Layers 3 and 4 (usually the [VCI](#page-8-26) itself).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

22900-2:2017(E).

<span id="page-59-0"></span>**7.2.7.2 Not required D-PDU API concepts**

tion file (RDF).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

linked with the Flashing Adapter.

symbolic names.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

*[UCM\\_00035\)](#page-21-0)*

Management

a Classic ECU always requires some exclusive access and should be handled in the

<span id="page-60-0"></span>**[SWS\_UCM\_01131]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_RESET)** dThe parameter PDU\_IOCTL\_RESET may not be implemented in [D-PDU API](#page-8-24) implementation so the call of PDUIoCtl(PDU\_IOCTL\_RESET) shall return the error code

<span id="page-60-1"></span>**[SWS\_UCM\_01132]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER),**

dThe call of PDUIoCtl() with the parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER shall

The parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER are intended for the PassThru-Mode for comprimitives and therefore an implementation is not required for the Flashing Adapter.

<span id="page-60-2"></span>**[SWS\_UCM\_01133]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK)** dThe IOCTL command PDU\_IOCTL\_SEND\_BREAK shall return

The IOCTL command PDU\_IOCTL\_SEND\_BREAK is used to send a break signal on the ComLogicalLink. A break signal can only be sent on certain physical layers (e.g. SAE J1850 VPW physical links and UART physical links) which are not supported by

<span id="page-60-3"></span>**[SWS\_UCM\_01134]**{DRAFT} **Not used [D-PDU API](#page-8-24) function return codes** dThe return codes PDU\_ERR\_CABLE\_UNKNOWN, PDU\_ERR\_RSC\_LOCKED, PDU\_ERR\_RSC\_NOT\_LOCKED, PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE may not be implemented into the

There is no cable attached to the ECU and therefore no cable detection return code

Locking is not required for the Flashing Adapter, therefore PDU\_ERR\_RSC\_LOCKED

61 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

There is no separation of [D-PDU API](#page-8-24)-Software with the [MVCI](#page-8-25) protocol module firmware required in the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1), so PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

[D-PDU API](#page-8-24) of the [AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE return codes could not occur.

and PDU\_ERR\_RSC\_NOT\_LOCKED return code could not occur.

return the error code PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

**PDUIoCtl(PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_STOP\_MSG\_FILTER)**

[AUTOSAR Adaptive Platform](#page-8-1) itself.

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

PDU\_ERR\_CABLE\_UNKNOWN could occur.

[UCM](#page-8-2).

Management

**TRANSFERRING**

[InvalidManifest | LackResources | FailedDependency]

cancelCampaign() [InvalidManifest]

cancelCampaign(), UCMMaster.deleteTransfer()

**VEHICLEPACKAGE\_TRANSFERRING** do / VehiclePackageReceiving

transferData()

Choice

DriverApproval() [not (InvalidManifest & LackResources & FailedDependency)]

All SWPs transferred, DriverApproval(), Start Processing first SWP

transferExit()

[UCM Master](#page-8-12) supports a mechanism to provide the state of an update campaign typically to [OTA Client](#page-8-23), Vehicle Driver Application and Vehicle State

> Campaign start

transferVehiclePackage()

Campaign aborted

Campaign successful

**VEHICLE\_CHECKING** do / VehicleSanityCheck **UPDATING**

transferData()

cancelCampaign()

All Packages processed successfully, DriverApproval() [All SoftwarePackageStates == kProcessed]

<span id="page-61-1"></span>**Figure 7.8: Campaign State Machine (CampaignState field)**

62 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[VehicleChecksSuccessful && All CurrentStatus==Idle]

<span id="page-61-0"></span>**7.2.8 Status reporting**

**IDLE**

Campaign failed

**CANCELLING** do / Cancelling

[All CurrentStatus==Idle]

**ACTIVATING**

All CurrentStatus == Activated

cancelCampaign(), VehicleChecksFailed

do / UCM.Activate()

cancelCampaign(), ActivationFailure

**SYNCING** do / ComputeUpdates

[SyncingDone]

stm Manager

Initial

UCMMaster Stat.<sup>e</sup> Machine

SwPackageInventory(), GetSwClusterInfo()

Management

AUTOSAR AP R20-11

Transfer finished

**SOFTWAREPACKAGE\_TRANSFERRING** do / DistributeSoftwarePackages

> Update start

**PROCESSING** do / ProcessingSoftwarePackages

transferData()

Campaign start

Campaign aborted

transferVehiclePackage()

Campaign Update start

Transfer finished

**TRANSFERRING**

**UPDATING**

Campaign failed

**Figure 7.9: Campaign State Machine for OTA Client ([TransferState](#page-90-2) field)**

<span id="page-62-4"></span>**[SWS\_UCM\_01201]**{DRAFT} **Sequential orchestration of campaigns** d[UCM Mas](#page-8-12)[ter](#page-8-12) shall orchestrate at most a single campaign at any one time.c*[\(RS\\_UCM\\_00043\)](#page-24-0)*

<span id="page-62-3"></span>**[SWS\_UCM\_01265]**{DRAFT} **TransferState field** d[UCM Master](#page-8-12) shall provide the state of a campaign over the [TransferState](#page-90-2) field of the [UCM Master](#page-8-12)'s VehiclePack-

<span id="page-62-2"></span>**[SWS\_UCM\_01203]**{DRAFT} **CampaignState field** d[UCM Master](#page-8-12) shall provide the state of a campaign over the [CampaignState](#page-96-3) field of the [UCM Master](#page-8-12) Provided-Port.c*[\(RS\\_UCM\\_00042\)](#page-23-1)* There is an overview of the campaign state machine in Fig.

<span id="page-62-1"></span>**[SWS\_UCM\_01204]**{DRAFT} **Initial state** dkIdle shall be the initial state at [UCM](#page-8-12)

63 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ageManagement service interface.c*[\(RS\\_UCM\\_00042\)](#page-23-1)*

[7.8](#page-61-1) detailing UCM Master campaign states and transitions.

[Master](#page-8-12) startup if no recovery is required.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

successful

stm UCMMaster State Machine for OTA Client

**SYNCING** do / ComputeUpdates

**IDLE**

[SyncingDone]

**CANCELLING**

[All CurrentStatus==Idle]

do / Cancelling

<span id="page-62-0"></span>**7.2.8.1 States**

Initial

SwPackageInventory(), GetSwClusterInfo()

Management

<span id="page-63-1"></span>**[SWS\_UCM\_01207]**{DRAFT} **Trigger on kSoftwarePackage\_Transferring state** dOn transition to kSoftwarePackage\_Transferring state and if all UCM subordinates part of the campaign are in kIdle state, [UCM Master](#page-8-12) shall start or resume transferring ([TransferStart](#page-89-3) and [TransferData](#page-87-1) as well as [TransferExit](#page-88-0) if no streaming required) the software packages to the UCM subordinates according to

<span id="page-63-2"></span>**[SWS\_UCM\_01209]**{DRAFT} **Trigger on kProcessing state** dOn transition to kProcessing state, [UCM Master](#page-8-12) shall start or resume processing the software packages ([ProcessSwPackage](#page-86-0)) ready for processing according to the campaign orches-

<span id="page-63-0"></span>**[SWS\_UCM\_00210]**{DRAFT} **Transferring of software packages on kProcessing state** dIf [UCM Master](#page-8-12) is in kProcessing state, [UCM Master](#page-8-12) shall transfer [Software Packages](#page-8-10) to the UCM subordinates according to the campaign orches-

<span id="page-63-3"></span>**[SWS\_UCM\_01212]**{DRAFT} **Trigger on kActivating state** dOn transition to kActivating state, [UCM Master](#page-8-12) shall activate the software ([Activate](#page-82-5)) according to

<span id="page-63-4"></span>**[SWS\_UCM\_01213]**{DRAFT} **Trigger on kVehicleChecking state** dOn transition to kVehicleChecking state, [UCM Master](#page-8-12) shall first perform checks (OEM specific)

[UCM Master](#page-8-12) may be responsible for performing post-activation checks, interfacing with an application performing such checks, confirming backend is still reachable and

<span id="page-63-5"></span>**[SWS\_UCM\_01214]**{DRAFT} **Final action on kVehicleChecking state** dIf [UCM](#page-8-12) [Master](#page-8-12) is in kVehicleChecking state and the post-activation checks (OEM specific) are successful, [UCM Master](#page-8-12) shall secondly commit ([Finish](#page-83-0)) the software on all

<span id="page-63-6"></span>**[SWS\_UCM\_01215]**{DRAFT} **Trigger on kRollingBack state** dOn transition to kRollingBack state, [UCM Master](#page-8-12) shall first rollback (RollingBack) the software

<span id="page-63-7"></span>**[SWS\_UCM\_01216]**{DRAFT} **Final action on kRollingBack state** dIf [UCM Mas](#page-8-12)[ter](#page-8-12) is in kRollingBack state and the rollback of software on all UCM subordinates is successful (successful RollingBack and transition from kRollingBack to kRolledBack), [UCM Master](#page-8-12) shall secondly commit ([Finish](#page-83-0)) the software on all

<span id="page-63-8"></span>**[SWS\_UCM\_01217]**{DRAFT} **Monitoring of UCM subordinates** d[UCM Master](#page-8-12) shall monitor the state of the UCM subordinates during a campaign.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

64 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)*

the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)*

to assess the post-activation state of the vehicle.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

UCM subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

UCM subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

on all UCM subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

tration.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)*

tration.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)*

further updates are still possible.

Management

<span id="page-64-1"></span>**[SWS\_UCM\_01218]**{DRAFT} **Transition from kIdle state to kSyncing state** dIf [UCM Master](#page-8-12) is in kIdle state, [UCM Master](#page-8-12) shall enter the kSyncing state on a request to [GetSwClusterInfo](#page-92-0) or [SwPackageInventory](#page-92-1).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_-](#page-20-7)*

<span id="page-64-2"></span>**[SWS\_UCM\_01219]**{DRAFT} **Transition from kSyncing state to kIdle state** dIf [UCM Master](#page-8-12) is in kSyncing state, [UCM Master](#page-8-12) shall enter the kIdle state on com-

<span id="page-64-3"></span>**[SWS\_UCM\_01220]**{DRAFT} **Transition from kIdle state to kVehiclePackage-Transferring state** dIf [UCM Master](#page-8-12) is in kIdle state, [UCM Master](#page-8-12) shall enter the kVehiclePackageTransferring state on successful completion of [TransferVe-](#page-95-0)

<span id="page-64-4"></span>**[SWS\_UCM\_01221]**{DRAFT} **Transition from kVehiclePackageTransferring state to kIdle state** dIf [UCM Master](#page-8-12) is in kVehiclePackageTransferring state, [UCM Master](#page-8-12) shall enter the kIdle state on unsuccessful completion of [Transfer-](#page-94-1)[Exit](#page-94-1) ([Vehicle Package](#page-8-13)) or successful completion of [DeleteTransfer](#page-91-0) ([Vehicle](#page-8-13)

<span id="page-64-5"></span>**[SWS\_UCM\_01222]**{DRAFT} **Transition from kVehiclePackageTransferring state to kSoftwarePackage\_Transferring state** dIf [UCM Master](#page-8-12) is in kVehiclePackageTransferring state, [UCM Master](#page-8-12) shall enter the kSoftwarePackage\_Transferring state on successful completion of [TransferExit](#page-94-1) ([Vehicle](#page-8-13)

<span id="page-64-6"></span>**[SWS\_UCM\_01227]**{DRAFT} **Transition from kSoftwarePackage\_Transferring state to kIdle state** dIf [UCM Master](#page-8-12) is in kSoftwarePackage\_Transferring state, [UCM Master](#page-8-12) shall enter the kIdle state on successful cancellation re-

<span id="page-64-7"></span>**[SWS\_UCM\_01228]**{DRAFT} **Transition from kSoftwarePackage\_Transferring state to kProcessing state** dIf [UCM Master](#page-8-12) is in kSoftwarePackage\_- Transferring state, all [Software Packages](#page-8-10) are ready for processing (transfer is complete without errors) or at least one [Software Package](#page-8-10) started being processed by [ProcessSwPackage](#page-86-0) call according to the campaign orchestration, [UCM Master](#page-8-12) shall enter the kProcessing state.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037,](#page-23-2) [RS\\_UCM\\_-](#page-23-3)*

<span id="page-64-8"></span>**[SWS\_UCM\_01229]**{DRAFT} **SafetyPolicy while processing stream** dIn the case there is transition from kSoftwarePackage\_Transferring state to kProcessing state, the SafetyPolicy for kProcessing state shall apply even though there are [Software Packages](#page-8-10) transferring.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)* Integrator should make sure in this use case that safety policy for Processing will also cover

<span id="page-64-9"></span>**[SWS\_UCM\_01234]**{DRAFT} **Transition from kProcessing state to kActivating state** dIf [UCM Master](#page-8-12) is in kProcessing state and all software packages of the

65 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-13)).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037,](#page-23-2) [RS\\_UCM\\_00038\)](#page-23-3)*

quest ([CancelCampaign](#page-90-3)) and completion.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

pletion of [GetSwClusterInfo](#page-92-0) or [SwPackageInventory](#page-92-1).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

<span id="page-64-0"></span>**7.2.8.2 States Transitions**

[hiclePackage](#page-95-0).c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

*[00038,](#page-23-3) [RS\\_UCM\\_00043\)](#page-24-0)*

safety approach of transferring.

[Package](#page-8-13)).c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00039\)](#page-23-0)*

*[UCM\\_00033\)](#page-20-7)*

Management

campaign have been successfully (successful [ProcessSwPackage](#page-86-0)) processed and all UCM subordinates part to the campaign are in the kReady state, [UCM Master](#page-8-12) shall enter the kActivating state.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037,](#page-23-2) [RS\\_UCM\\_-](#page-23-3)*

<span id="page-65-0"></span>**[SWS\_UCM\_01236]**{DRAFT} **Transition from kProcessing state to kIdle state** dIf [UCM Master](#page-8-12) is in kProcessing state, [UCM Master](#page-8-12) shall enter the kIdle state on successful cancellation request ([CancelCampaign](#page-90-3)) and completion.c*[\(RS\\_UCM\\_-](#page-21-0)*

<span id="page-65-1"></span>**[SWS\_UCM\_01239]**{DRAFT} **Transition from kActivating state to kCancelling state** dIf [UCM Master](#page-8-12) is in kActivating state, [UCM Master](#page-8-12) shall enter the kCancelling state if any UCM subordinates part of the campaign unsuccessfully (unsuccessful [Activate](#page-82-5) and transition from kVerifying to kRollingBack)

<span id="page-65-2"></span>**[SWS\_UCM\_01240]**{DRAFT} **Transition from kActivating state to kVehicleChecking state** dIf [UCM Master](#page-8-12) is in kActivating state, [UCM Master](#page-8-12) shall enter the kVehicleChecking state if all UCM subordinates part of the campaign successfully (successful [Activate](#page-82-5) and transition from kVerifying to kActivated)

<span id="page-65-3"></span>**[SWS\_UCM\_01241]**{DRAFT} **Transition from kVehicleChecking state to kRollingBack state** dIf [UCM Master](#page-8-12) is in kVehicleChecking state and the post-activation checks (OEM specific) are unsuccessful, [UCM Master](#page-8-12) shall enter the

<span id="page-65-4"></span>**[SWS\_UCM\_01242]**{DRAFT} **Transition from kVehicleChecking state to kIdle state** dIf [UCM Master](#page-8-12) is in kVehicleChecking state and all UCM subordinates part of the campaign transitioned from kCleaningUp to kIdle, [UCM Master](#page-8-12) shall enter

<span id="page-65-5"></span>**[SWS\_UCM\_01243]**{DRAFT} **Transition from kRollingBack state to kIdle state** dIf [UCM Master](#page-8-12) is in kRollingBack state and all UCM subordinates part of the campaign transitioned from kCleaningUp to kIdle, [UCM Master](#page-8-12) shall enter the kIdle

<span id="page-65-6"></span>**[SWS\_UCM\_01244]**{DRAFT} **Cancellation of an update campaign shall be possible** d[UCM Master](#page-8-12) shall provide method [CancelCampaign](#page-90-3) to any of its client to cancel

[CancelCampaign](#page-90-3) method could be used at garage to unlock a blocked update. Details on action by [UCM Master](#page-8-12), like cleaning up the several [UCM](#page-8-2)s, changing [AUTOSAR](#page-8-1)

<span id="page-65-7"></span>**[SWS\_UCM\_01245]**{DRAFT} **Cancellation during activation shall be possible** [d](#page-8-12) [UCM Master](#page-8-12) shall provide method [CancelCampaign](#page-90-3) to any of its client to cancel

66 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

from kTransferring or kProcessing.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

[Adaptive Platform](#page-8-1) states, etc. are implementation specific.

from kActivating.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

*[00038\)](#page-23-3)*

*[00035\)](#page-21-0)*

completed activation.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

kRollingBack state.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

the kIdle state.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

state.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

completed activation.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

Management

In case an update campaign was cancelled, a new update campaign could use again the already transferred [Software Packages](#page-8-10). [UCM Master](#page-8-12) could list transferred

<span id="page-66-6"></span>**[SWS\_UCM\_01246]**{DRAFT} **Unreachable UCM during update campaign** dIn case a [UCM](#page-8-2) is not reachable by [UCM Master](#page-8-12) during an update campaign (from kTransferring or kUpdating), [UCM Master](#page-8-12) shall cancel and go back to kIdle.c*[\(RS\\_-](#page-21-0)*

<span id="page-66-7"></span>**[SWS\_UCM\_01270]**{DRAFT} **New campaign disabling** d[UCM Master](#page-8-12) shall remain in kIdle when a [CancelCampaign](#page-90-3) method has been called with [DisableCampaign](#page-90-4)

<span id="page-66-8"></span>**[SWS\_UCM\_01271]**{DRAFT} **New campaign enabling** d[UCM Master](#page-8-12) shall provide a method [AllowCampaign](#page-91-1) to any of its client to reallow new campaign after a [CancelCampaign](#page-90-3) method was called with [DisableCampaign](#page-90-4) parameter set.c*[\(RS\\_-](#page-21-0)*

After campaign is finished (finish method has been sent to all [UCM](#page-8-2) subordinates), [UCM Master](#page-8-12) should report to [Backend](#page-8-21) server status of the vehicle, with for instance

<span id="page-66-1"></span>**[SWS\_UCM\_01247] Method to read History Report** d[UCM Master](#page-8-12) shall provide a method [GetCampaignHistory](#page-91-2) to retrieve all actions that have been performed by [UCM Master](#page-8-12) when exiting state kUpdating from a specific time window.c*[\(RS\\_UCM\\_-](#page-21-1)*

<span id="page-66-2"></span>**[SWS\_UCM\_01248] Content of History Report** d[UCM Master](#page-8-12) shall save activation time and activation result of processed [Vehicle Packages](#page-8-13) in the history.c*[\(RS\\_-](#page-21-1)*

<span id="page-66-3"></span>**[SWS\_UCM\_01266]**{DRAFT} **Subordinate Not Available On The Network** d[UCM](#page-8-12) [Master](#page-8-12) shall record persistently the error SubordinateNotAvailableOnTheNetwork in case one of the UCM subordinate involved in the current campaign stops offering its service interface and later report it with [GetCampaignHistory](#page-91-2).c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

<span id="page-66-4"></span>**[SWS\_UCM\_01267]**{DRAFT} **Vehicle State Manager Communication Error** d[UCM](#page-8-12) [Master](#page-8-12) shall record persistently the error VehicleStateManagerCommunicationError in case the communication with Vehicle State Manager is not possible and later report

<span id="page-66-5"></span>**[SWS\_UCM\_01268]**{DRAFT} **Vehicle Driver Interface Communication Error** d[UCM](#page-8-12) [Master](#page-8-12) shall record persistently the error VehicleDriverInterfaceCommunicationError in case the communication with Vehicle Driver Interface is no longer possible and later

67 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

updated information of [Software Clusters](#page-8-11) present in vehicle.

it with [GetCampaignHistory](#page-91-2).c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

report it with [GetCampaignHistory](#page-91-2).c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

[Software Packages](#page-8-10) by calling the [UCM](#page-8-2) subordinates with [GetSwPackages](#page-85-1).

*[UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00037\)](#page-23-2)*

parameter set.c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

<span id="page-66-0"></span>**7.2.9 Campaign Reporting**

*[UCM\\_00035\)](#page-21-0)*

*[00034\)](#page-21-1)*

*[UCM\\_00034\)](#page-21-1)*

Management

Software Package B

Software Package Manifest

Software Package manifest B

Signed container

SoftwareCluster Executables

Data

<span id="page-67-1"></span>**[SWS\_UCM\_01269]**{DRAFT} **Campaign cancellation history** dIf [CancelCampaign](#page-90-3) method is called, [UCM Master](#page-8-12) shall record persistently this event to later report it with

Manifests Manifests

Authentication tag Authentication tag

[GetCampaignHistory](#page-91-2).c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

Software Package A

SoftwareCluster Executables

Data

Software Package Manifest

Vehicle Package

contains only one [Vehicle Package](#page-8-13) [Manifest](#page-8-14).

Signed container

Software Package manifest A

OEM authentication tag

Vehicle Package manifest

**Figure 7.10: Vehicle package overview**

A [Vehicle Package](#page-8-13) is typically assembled by an OEM [Backend](#page-8-21). A [Vehicle](#page-8-13) [Package](#page-8-13) has to be modelled as a so-called [VehiclePackage](#page-115-0) which describes the content of the [Vehicle Package](#page-8-13). It contains a collection of [Software Pack](#page-8-10)[age](#page-8-10) [Manifest](#page-8-14)s extracted from [Backend](#page-8-21) packages stored in the [Backend](#page-8-21) database. These [Software Package](#page-8-10)s have to be modelled as a so-called [SoftwarePack](#page-113-0)[age](#page-113-0) which describes the content of the [Software Package](#page-8-10). A [Vehicle Package](#page-8-13)

It is possible that within an update campaign, several [Machine](#page-8-18) or [ECU](#page-8-5)s need to be updated/installed/removed by groups. Some [Software Clusters](#page-8-11) could require reboot of [Machine](#page-8-18) or [ECU](#page-8-5), some just a restart of [Adaptive Application](#page-8-4) or nothing (waiting passively for next reboot) to get activated. To optimize a campaign or fulfil dependencies, it could be required to activate [Software Clusters](#page-8-11) one after the other or several at once. To support all possible campaigns, the [Vehicle Pack](#page-8-13)[age](#page-8-13) includes a model describing this coordination. It also contains a way to identify

68 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Signed container

<span id="page-67-0"></span>**7.2.10 Content of Vehicle Package**

Management

the several involved [UCM](#page-8-2)s for packages distribution within the vehicle and potentially

You can find below for information purpose a description of the information that must

• Repository: uri, repository or diagnostic address, for history, tracking and security

• Vehicle Driver notifications: it might be needed to ask vehicle driver if [UCM Mas](#page-8-12)[ter](#page-8-12) can start transferring [Software Packages](#page-8-10), processing it and activating it

• Safety policy: safety policy index to be used as argument to subscribe a field to vehicle safety manager. With this field, [UCM Master](#page-8-12) will be informed at any time

• Campaign orchestration: You can refer to [\[9\]](#page-9-11) for more details. This campaign model allows to group activation of several [UCM](#page-8-2)s and group [Software Pack-](#page-8-10)

<span id="page-68-3"></span>**[SWS\_UCM\_01301]**{DRAFT} **[Vehicle Package](#page-8-13) authentication** d[Vehicle](#page-8-13) [Package](#page-8-13) shall be authenticated by [UCM Master](#page-8-12) before any transfer of [Software](#page-8-10)

<span id="page-68-4"></span>**[SWS\_UCM\_01302]**{DRAFT} **[Vehicle Package](#page-8-13) authentication failure** dIn case [Vehicle Package](#page-8-13) authentication fails at [TransferExit](#page-94-1) call, [UCM Master](#page-8-12) shall raise the [ApplicationError](#page-8-15) [AuthenticationFailed](#page-101-9).c*[\(RS\\_UCM\\_00039,](#page-23-0) [RS\\_-](#page-24-0)*

<span id="page-68-1"></span>**[SWS\_UCM\_01303]**{DRAFT} **Dependencies between [Software Packages](#page-8-10)** d[UCM](#page-8-12) [Master](#page-8-12) shall check dependencies based on [Vehicle Package](#page-8-13) [Manifest](#page-8-14)s and [Software Packages](#page-8-10) [Manifest](#page-8-14)s before an transfer of [Software Packages](#page-8-10).c

<span id="page-68-2"></span>**[SWS\_UCM\_01305]**{DRAFT} **[Vehicle Package](#page-8-13) format** d[Vehicle Package](#page-8-13) shall contain [Vehicle Package](#page-8-13) manifest and [Software Packages](#page-8-10) manifests of ARXML

<span id="page-68-0"></span>**[SWS\_UCM\_01306]**{DRAFT} **[TransferExit](#page-94-1) Invalid package manifest** d[Trans](#page-94-1)[ferExit](#page-94-1) shall raise the error [ApplicationError](#page-8-15)[InvalidPackageManifest](#page-102-0)

69 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

but also inform him of the necessary safety requirements if applicable.

overwriting default [UCM Master](#page-8-12) for this specific campaign.

be contained in Vehicle Package manifest:

• Vehicle description: vehicle description

of campaign if vehicle safety is met or not.

[ages](#page-8-10) processing and transferring.

*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)*

format.c*[\(RS\\_UCM\\_00035,](#page-21-0) [RS\\_UCM\\_00043\)](#page-24-0)*

upon receive of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-16-2)*

[Packages](#page-8-10).c*[\(RS\\_UCM\\_00039,](#page-23-0) [RS\\_UCM\\_00043\)](#page-24-0)*

• [UCM Master](#page-8-12) identifiers list: defines backup [UCM Master](#page-8-12)s

purposes

*[UCM\\_00043\)](#page-24-0)*

Management

<span id="page-69-0"></span>**7.2.11 Vehicle update security and confidentiality**

vate or confidential information.

*[\(RS\\_UCM\\_00033\)](#page-20-7)*

The methods GetSwClusterInfo, SwPackageInventory and GetHistory could use pri-

<span id="page-69-1"></span>**[SWS\_UCM\_01304]**{DRAFT} **Confidential information protection** dThe methods [GetSwClusterInfo](#page-92-0), [SwPackageInventory](#page-92-1) and [GetCampaignHistory](#page-91-2) shall only be called over secure communication channel providing confidentiality protection.c

70 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-70-0"></span>**8 API specification**

There are no APIs defined in this release.

71 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-71-0"></span>**9 Service Interfaces**

This chapter lists all types provided by the [UCM](#page-8-2).

*Description* UCM Module Instantiation Identifier.

*Description* Represents a handle identifier used to reference a particular transfer request.

*Description* SoftwareCluster or SoftwarePackage shortName attribute inherited from referrable meta

72 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-71-1"></span>**9.1 Type definitions**

<span id="page-71-2"></span>**9.1.1 UCMIdentifierType**

<span id="page-71-7"></span>**[SWS\_UCM\_00173]**{DRAFT} d

*Kind* STRING *Derived from* -

<span id="page-71-6"></span>**[SWS\_UCM\_00031]**{DRAFT} d

<span id="page-71-9"></span>*Name* TransferIdType *Kind* ARRAY *Array size* 16 *Subelements* uint8\_t

c*[\(RS\\_UCM\\_00019,](#page-18-0) [RS\\_UCM\\_00025\)](#page-19-1)*

<span id="page-71-5"></span>**[SWS\_UCM\_00071]**{DRAFT} d

*Name* SwNameType *Kind* STRING *Derived from* -

<span id="page-71-8"></span>Class.

c*[\(RS\\_UCM\\_00036\)](#page-22-0)*

<span id="page-71-3"></span>**9.1.2 TransferIdType**

*Derived from* -

<span id="page-71-4"></span>**9.1.3 SwNameType**

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

<span id="page-71-10"></span>*Name* UCMIdentifierType

Management

<span id="page-72-0"></span>**9.1.4 SwNameVectorType**

<span id="page-72-4"></span>**[SWS\_UCM\_00174]**{DRAFT} d

*Kind* VECTOR *Subelements* [SwNameType](#page-71-8)

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

*Name* SwNameVectorType

<span id="page-72-1"></span>**9.1.5 StrongRevisionLabelString**

<span id="page-72-8"></span>*Name* StrongRevisionLabelString

<span id="page-72-5"></span>**[SWS\_UCM\_00175]**{DRAFT} d

*Kind* STRING *Derived from* -

<span id="page-72-2"></span>**9.1.6 SwNameVersionType**

<span id="page-72-6"></span>**[SWS\_UCM\_00176]**{DRAFT} d

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

*Name* SwNameVersionType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-71-8)

<span id="page-72-3"></span>**9.1.7 SwNameVersionVectorType**

<span id="page-72-7"></span>**[SWS\_UCM\_00177]**{DRAFT} d

*Description* Represents a dynamic size array of Software Cluster names.

*Description* Primitive type representing SoftwareCluster (SoftwarePackage) version.

<span id="page-72-9"></span>Version [StrongRevisionLabelString](#page-72-8)

*Description* Represents the information of a Software Package (Software Cluster) name and version.

73 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

*Name* SwNameVersionVectorType

*Description* Represents a dynamic size array of Software Name and Version

*Subelements* [SwNameVersionType](#page-72-9)

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

<span id="page-73-0"></span>**9.1.8 ByteVectorType**

*Derived from* -

<span id="page-73-1"></span>**9.1.9 SwPackageStateType**

<span id="page-73-3"></span>**[SWS\_UCM\_00038]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-73-2"></span>**9.1.10 SwPackageInfoType**

<span id="page-73-4"></span>**[SWS\_UCM\_00039]**{DRAFT} d

<span id="page-73-6"></span>*Name* SwPackageStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

kProcessingStream 0x04 Software package is being processed from a stream.

kProcessed 0x03 Software package processing finished.

kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-2)*

74 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

c*[\(RS\\_UCM\\_00025\)](#page-19-1)*

*[UCM\\_00012\)](#page-16-2)*

<span id="page-73-5"></span>**[SWS\_UCM\_00032]**{DRAFT} d

<span id="page-73-7"></span>*Name* ByteVectorType *Kind* VECTOR *Subelements* uint8\_t

*Description* Byte vector representing raw data.

<span id="page-73-8"></span>Management

*Name* SwPackageInfoType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-71-8)

*Derived from* -

<span id="page-74-0"></span>**9.1.11 SwPackageInfoVectorType**

*Name* SwPackageInfoVectorType

*Subelements* [SwPackageInfoType](#page-74-4)

<span id="page-74-2"></span>**[SWS\_UCM\_00040]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*[UCM\\_00012\)](#page-16-2)*

*[UCM\\_00012\)](#page-16-2)*

<span id="page-74-1"></span>**9.1.12 SwDescType**

<span id="page-74-3"></span>**[SWS\_UCM\_00186]**{DRAFT} d

*Derived from* -

*Name* SwDescType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-71-8)

<span id="page-74-4"></span>Version [StrongRevisionLabelString](#page-72-8)

ConsecutiveBytesReceived uint64\_t ConsecutiveBlocksReceived uint64\_t

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-2)*

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-2)*

<span id="page-74-5"></span>Version [StrongRevisionLabelString](#page-72-8)

5

75 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

TypeApproval string License string ReleaseNotes string Size uint64\_t

TransferID [TransferIdType](#page-71-9)

<span id="page-74-6"></span>State [SwPackageStateType](#page-73-6)

*Description* Represents the information of a Software Package.

*Description* Represents a dynamic size array of Software Packages

Management

4 *Description* Contains general information related to SoftwareCluster that can be used by Vehicle

<span id="page-75-7"></span>Driver Application or Human Interface.

*Description* Represents a dynamic size array of SoftwareCluster description

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-2)*

76 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdated 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that has been removed.

<span id="page-75-6"></span>and installation has finished.

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00011\)](#page-16-0)*

*Name* SwDescVectorType

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00011\)](#page-16-0)*

*Name* SwClusterStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-75-0"></span>**9.1.13 SwDescVectorType**

<span id="page-75-5"></span>**[SWS\_UCM\_00187]**{DRAFT} d

*Kind* VECTOR *Subelements* [SwDescType](#page-74-5)

<span id="page-75-1"></span>**9.1.14 SwClusterStateType**

<span id="page-75-3"></span>**[SWS\_UCM\_00077]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-75-2"></span>**9.1.15 SwClusterInfoType**

<span id="page-75-4"></span>**[SWS\_UCM\_00078]**{DRAFT} d

*[UCM\\_00012\)](#page-16-2)*

*Derived from* -

Management

*Name* SwClusterInfoType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-71-8)

<span id="page-76-0"></span>**9.1.16 SwClusterInfoVectorType**

*Name* SwClusterInfoVectorType

*Subelements* [SwClusterInfoType](#page-76-4)

<span id="page-76-1"></span>**9.1.17 PackageManagerStatusType**

*Name* PackageManagerStatusType *Kind* TYPE\_REFERENCE

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

<span id="page-76-3"></span>**[SWS\_UCM\_00044]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-76-2"></span>**[SWS\_UCM\_00079]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*Derived from* -

*[UCM\\_00012\)](#page-16-2)*

*[UCM\\_00012\)](#page-16-2)*

<span id="page-76-4"></span>Version [StrongRevisionLabelString](#page-72-8)

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-2)*

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-2)*

kIdle 0x00 UCM is ready to start processing if software packages are present. kReady 0x01 UCM has processed one or several packages and waits for additional

kProcessing 0x02 UCM is currently in the middle of processing a Software Package, i.e.

kActivating 0x03 UCM is performing the dependency check and preparing the activation

kActivated 0x04 Software changes introduced with processed Software Packages has

5

77 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-76-5"></span>packages, activation or reversion of processed packages.

a client has called ProcessSwPackage.

of the processed Software packages.

been activated and executed.

<span id="page-76-6"></span>State [SwClusterStateType](#page-75-6)

*Description* Represents the information of a SoftwareCluster.

*Description* Represents a dynamic size array of SoftwareClusters

Management

4 kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

kCleaningUp 0x07 Making sure that the system is in a clean state.

c*[\(RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00026\)](#page-20-0)*

<span id="page-77-3"></span>**[SWS\_UCM\_00132]**{DRAFT} d

*Name* ActionType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

kUpdate 0x00 Update of a SoftwareCluster.

kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

<span id="page-77-0"></span>**9.1.18 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

<span id="page-77-1"></span>**9.1.19 ResultType**

c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

<span id="page-77-2"></span>**9.1.20 GetHistoryType**

<span id="page-77-5"></span>**[SWS\_UCM\_00134]**{DRAFT} d

<span id="page-77-4"></span>**[SWS\_UCM\_00133]**{DRAFT} d

<span id="page-77-7"></span>*Name* ResultType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kFailed 0x01 UCM's action failed.

kSuccessfull 0x00 UCM's action was successful.

78 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kVerifying 0x08 UCM (via State Management) is checking that the processed

been deactivated and original software is executed.

<span id="page-77-6"></span>packages have been properly restarted.

Management

*Name* GetHistoryType *Kind* STRUCTURE *Subelements* Time uint64\_t

*Derived from* -

<span id="page-78-0"></span>**9.1.21 GetHistoryVectorType**

<span id="page-78-3"></span>**[SWS\_UCM\_00135]**{DRAFT} d

*Kind* VECTOR

<span id="page-78-1"></span>**9.1.22 CampaignHistoryType**

<span id="page-78-4"></span>**[SWS\_UCM\_00251]**{DRAFT} d

*Derived from* -

<span id="page-78-2"></span>**9.1.23 CampaignErrorType**

<span id="page-78-5"></span>**[SWS\_UCM\_00252]**{DRAFT} d

c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

*Kind* STRUCTURE

*Description* Campaign history

*Name* CampaignHistoryType

*Subelements* CampaignError [CampaignErrorType](#page-79-4)

<span id="page-78-8"></span>HistoryVector [HistoryVectorType](#page-80-6)

79 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Derived from* -

c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

*Name* GetHistoryVectorType

*Subelements* [GetHistoryType](#page-78-6)

*Description* Represents a list of UCM actions

c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

<span id="page-78-6"></span>Name [SwNameType](#page-71-8)

<span id="page-78-7"></span>Action [ActionType](#page-77-6) Resolution [ResultType](#page-77-7)

Version [StrongRevisionLabelString](#page-72-8)

*Description* Time refers to the activation time of the software cluster. It is represented in milliseconds of UCM's action resolution since 01.01.1970 (UTC).

Management

*Name* CampaignErrorType *Kind* STRUCTURE

*Description* Campaign Error

<span id="page-79-0"></span>**9.1.24 CampaignFailureType**

<span id="page-79-3"></span>**[SWS\_UCM\_00256]**{DRAFT} d

*Derived from* uint8\_t *Description* Campaign failure

*Name* CampaignFailureType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kUCMError 0x01 UCM error

kCampaignCancelled 0x06 Campaign was cancelled

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

kInvalidVehiclePackage

kVehicleStateManager CommunicationError

kVehicleDriverInterface CommunicationError

c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

<span id="page-79-1"></span>**9.1.25 UCMStepErrorType**

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

*Description* UCM Error

<span id="page-79-2"></span>**[SWS\_UCM\_00253]**{DRAFT} d

*Name* UCMStepErrorType *Kind* STRUCTURE

*Subelements* id [UCMIdentifierType](#page-71-10)

kSubordinateNotAvailableOn

Manifest

TheNetwork

*Subelements* CampaignFailure [CampaignFailureType](#page-79-5)

<span id="page-79-4"></span>UCMStepError [UCMStepErrorType](#page-79-6)

<span id="page-79-5"></span>0x02 Vehicle Package manifest is invalid

<span id="page-79-6"></span>SoftwarePackageStep [SoftwarePackageStepType](#page-80-7)

80 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ReturnedError uint8\_t

0x04 Communication error with Vehicle State Manager

0x05 Communication error with Vehicle Driver Interface

0x03 UCM subordinate not reachable

Management

<span id="page-80-0"></span>**9.1.26 SoftwarePackageStepType**

*Name* SoftwarePackageStepType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* UCM Software Package step at which error occured

kTransfer 0x00 Software Package transfer kProcess 0x01 Software Package processing kPreActivate 0x02 Software Cluster pre activation kVerify 0x03 Software Cluster verification

<span id="page-80-5"></span>**[SWS\_UCM\_00255]**{DRAFT} d

*Derived from* uint8\_t

c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

<span id="page-80-1"></span>**9.1.27 HistoryVectorType**

*Derived from* -

<span id="page-80-2"></span>**9.1.28 CampaignStateType**

<span id="page-80-3"></span>**[SWS\_UCM\_01177]**{DRAFT} d

*Derived from* uint8\_t

*Name* CampaignStateType *Kind* TYPE\_REFERENCE

*Description* Represents the status of Campaign. *Range / Symbol Limit Description*

c*[\(RS\\_UCM\\_00034\)](#page-21-1)*

<span id="page-80-4"></span>**[SWS\_UCM\_00254]**{DRAFT} d

*Name* HistoryVectorType *Kind* STRUCTURE

*Description* History of an UCM

*Subelements* id [UCMIdentifierType](#page-71-10)

<span id="page-80-6"></span>HistoryVector [GetHistoryVectorType](#page-78-7)

kIdle 0x00 UCM Master is ready to start a software update campaign.

kSyncing 0x01 UCM master is providing the list of installed SWCLs (GetSwCluster

5

81 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-80-8"></span>Info) or computing the list of SWCLs to install (SwPackageInventory).

<span id="page-80-7"></span>Management

4

subordinates. kProcessing 0x04 The processing of software packages on UCM subordinates is

0x03 UCM Master is transferring software packages to the UCM

<span id="page-81-4"></span>ongoing. The transferring of software packages may still occur.

kVehiclePackageTransferring 0x02 A vehicle package is being transferred to UCM Master.

kActivating 0x05 The activation of SWCLs on UCM subordinates is ongoing. kVehicleChecking 0x06 UCM Master is performing post-activation checks (OEM specific). kCancelling 0x07 UCM Master is rolling-back the activated SWCLs on the UCM subordinates.

*Description* Represents the state of an update from OTA Client perspective.

kIdle 0x00 UCM Master is ready to start a software update campaign. kTransferring 0x01 Vehicle or Software Packages are being transferred. kUpdating 0x02 Software Clusters are being updated in the vehicle.

kCancelling 0x03 An error occurred, campaign is being cancelled, reverting changes.

82 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kSoftwarePackage\_ Transferring

c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

c*[\(RS\\_UCM\\_00032\)](#page-20-3)*

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

<span id="page-81-1"></span>**9.1.30 SafetyPolicyType**

<span id="page-81-2"></span>**[SWS\_UCM\_01114]**{DRAFT} d

*Kind* STRING *Derived from* -

<span id="page-81-5"></span>*Name* SafetyPolicyType

*Description* The type of the Safety Policy.

<span id="page-81-0"></span>**9.1.29 TransferStateType**

<span id="page-81-3"></span>**[SWS\_UCM\_01178]**{DRAFT} d

*Derived from* uint8\_t

*Name* TransferStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

Management

<span id="page-82-0"></span>**9.2 Provided Service Interfaces**

This chapter lists all provided service interfaces of the [UCM](#page-8-2).

*Kind* ProvidedPort *Interface* [PackageManagement](#page-82-2)

Activate cannot be performed because of missing dependencies.

Start of an update session was rejected by State Management

The operation is not supported in the current context.

Error during preActivation step.

Error during verification step.

83 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-82-1"></span>**9.2.1 Package Management**

<span id="page-82-3"></span>**[SWS\_UCM\_00073]**{DRAFT} d

*Name* PackageManagement

<span id="page-82-4"></span>**[SWS\_UCM\_00131]**{DRAFT} d

<span id="page-82-2"></span>*Name* PackageManagement *NameSpace* ara::ucm::pkgmgr

*Description* The current status of UCM. *Type* [PackageManagerStatusType](#page-76-5)

*Description* This method activates the processed components.

<span id="page-82-5"></span>[MissingDe](#page-102-13)[pendencies](#page-102-13)

[UpdateSes](#page-102-1)[sionRejected](#page-102-1)

[PreActiva](#page-102-14)[tionFailed](#page-102-14)

[Verifica](#page-102-20)[tionFailed](#page-102-20)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

<span id="page-82-6"></span>*Field* CurrentStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Method* Activate

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

Port

*Description Variation*

c*[\(RS\\_UCM\\_00001\)](#page-14-2)*

Service Interface

Management

*Method* Cancel

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* Finish

*FireAndForget* false

*Method* GetHistory

*FireAndForget* false

<span id="page-83-2"></span>id

*Variation*

[Invalid-](#page-102-3)[TransferId](#page-102-3)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

*Method* DeleteTransfer

id

*Variation*

[Invalid-](#page-102-3)[TransferId](#page-102-3)

<span id="page-83-0"></span>[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

<span id="page-83-3"></span>timestampGE

*FireAndForget* false

*Direction* IN

*Description* Delete a transferred Software Package.

*Direction* IN

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-71-9)

[CancelFailed](#page-101-10) Cancel failed.

*Type* [TransferIdType](#page-71-9)

The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

<span id="page-83-1"></span>The operation is not supported in the current context.

The operation is not supported in the current context.

The operation is not supported in the current context.

5

84 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

4

*Description* The history of all actions that have been performed by UCM.

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

85 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-84-0"></span>returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdated or kRemoved.

*Type* uint64\_t

*Type* uint64\_t

*Description* Latest timestamp (exclusive)

*Type* [GetHistoryVectorType](#page-78-7)

*Description* UCM Module Instantiation Identifier.

is extended in the course of processing Software Packages.

*Type* [SwClusterInfoVectorType](#page-76-6)

*Type* [UCMIdentifierType](#page-71-10)

*Direction* IN

*Direction* IN

<span id="page-84-1"></span>*Direction* OUT

*Direction* OUT

*Variation*

timestampLT

*Parameter*

*Parameter*

*Method* GetId

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Variation*

history

*Variation*

*Description* Get the UCM Instance Identifier.

*Variation*

*Method* GetSwClusterChangeInfo

SwInfo

*Variation*

*Direction* OUT

id

Management

*Method* GetSwClusterDescription

<span id="page-85-4"></span>SwCluster

*Variation*

*Method* GetSwClusterInfo

*Method* GetSwPackages

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

SwInfo

*Variation*

Packages

*Variation*

*Method* GetSwProcessProgress

id

*Variation*

<span id="page-85-3"></span>progress

*Direction* IN

*FireAndForget* false

*Parameter*

<span id="page-85-0"></span>*Direction* OUT

<span id="page-85-1"></span>*Direction* OUT

<span id="page-85-2"></span>*Direction* OUT

*FireAndForget* false

*Parameter*

*Description* This method returns the general information of the Software Clusters present in the platform

*Description* List of SoftwareClusters present in the platform.

*Description* List of installed SoftwareClusters that are in state kPresent.

*Type* [SwDescVectorType](#page-75-7)

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-76-6)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-74-6)

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-71-9)

*Description* The Transfer ID of the Software Package.

for "'No information available"'

5

86 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

Management

4

*Description* The Transfer ID of the Software Package which should be processed.

<span id="page-86-0"></span>The Transfer ID is invalid.

Package authentication failed.

Delta package dependency check failed.

Insufficient memory to perform operation.

Package manifest could not be read.

The Transfer ID is invalid.

has to be rejected.

with the current version of UCM or UCM Master.

The operation is not supported in the current context.

The version of the Software or Vehicle Package to be processed is not compatible

Insufficient computation power to perform the requested operation.

The processing operation has been interrupted by a Cancel() call.

The processed Software Package integrity check has failed.

[ServiceBusy](#page-102-17) Another processing is already ongoing and therefore the current processing request

87 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Type* uint8\_t

*Direction* OUT

*Description* Process a previously transferred Software Package.

*Type* [TransferIdType](#page-71-9)

*Variation*

[Invalid-](#page-102-3)[TransferId](#page-102-3)

*Method* ProcessSwPackage

<span id="page-86-1"></span>id

*Variation*

*Direction* IN

[Authentica](#page-101-9)[tionFailed](#page-101-9)

[Incompati](#page-102-10)[bleDelta](#page-102-10)

[Incompati](#page-102-12)[blePackageV](#page-102-12)[ersion](#page-102-12)

[Insuffi](#page-102-19)[cientCompu](#page-102-19)[tationPower](#page-102-19)

[Insuffi](#page-102-2)[cientMemory](#page-102-2)

[Invalid-](#page-102-3)[TransferId](#page-102-3)

[ProcessSw-](#page-102-16)[PackageCan](#page-102-16)[celled](#page-102-16)

[Processed-](#page-102-9)[Soft](#page-102-9)[warePack](#page-102-9)[ageInconsis-](#page-102-9)

[tent](#page-102-9)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

[InvalidPack](#page-102-0)[ageManifest](#page-102-0)

*FireAndForget* false

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

Management

*Method* RevertProcessedSwPackages

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

<span id="page-87-3"></span>[NotAble-](#page-102-15)[ToRollback](#page-102-15)

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-71-9)

*Type* [ByteVectorType](#page-73-7)

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

[NotAbleToRe](#page-102-11)[vertPackages](#page-102-11)

*FireAndForget* false

*Method* Rollback

*Method* TransferData

id

*Variation*

*Variation*

<span id="page-87-2"></span>blockCounter

*Variation*

[Incorrect-](#page-101-7)[Block](#page-101-7)

[Incorrect-](#page-101-6)[BlockSize](#page-101-6)

[Authentica](#page-101-9)[tionFailed](#page-101-9)

[BlockIncon](#page-101-8)[sistent](#page-101-8)

data

*FireAndForget* false

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

<span id="page-87-0"></span>RevertProcessedSwPackages failed.

*Description* Rollback the system to the state before the packages were processed.

Rollback failed.

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

VehiclePackage.

Package authentication failed.

The same block number is received twice.

Consistency check for transferred block failed.

5

88 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The size of the block exceeds the provided block size from TransferStart or Transfer

The operation is not supported in the current context.

<span id="page-87-1"></span>The operation is not supported in the current context.

Management

The version of the Software or Vehicle Package to be processed is not compatible

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

Activate cannot be performed because of missing dependencies.

The operation is not supported in the current context.

Insufficient computation power to perform the requested operation.

4

Insufficient memory to perform operation.

The operation is not supported in the current context.

The Transfer ID is invalid.

Package integrity check failed.

<span id="page-88-0"></span>Transfer has been interrupted.

*Description* Transfer ID of the currently running request.

Package authentication failed.

with the current version of UCM or UCM Master.

data size provided with TransferStart call.

Package manifest could not be read.

The Transfer ID is invalid.

Package integrity check failed.

89 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[OldVersion](#page-102-18) Software Package version is too old.

with the current version of UCM or UCM Master.

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* TransferExit

id

*Variation*

*Direction* IN

[Authentica](#page-101-9)[tionFailed](#page-101-9)

[Incompati](#page-102-12)[blePackageV](#page-102-12)[ersion](#page-102-12)

[Insuffi](#page-102-6)[cientData](#page-102-6)

[Invalid-](#page-102-3)[TransferId](#page-102-3)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

[MissingDe](#page-102-13)[pendencies](#page-102-13)

[PackageIn](#page-102-7)[consistent](#page-102-7)

[InvalidPack](#page-102-0)[ageManifest](#page-102-0)

*FireAndForget* false

[Incompati](#page-102-12)[blePackageV](#page-102-12)[ersion](#page-102-12)

[Incorrect-](#page-102-4)[Size](#page-102-4)

[Insuffi](#page-102-19)[cientCompu](#page-102-19)[tationPower](#page-102-19)

[Insuffi](#page-102-2)[cientMemory](#page-102-2)

[Invalid-](#page-102-3)[TransferId](#page-102-3)

[PackageIn](#page-102-7)[consistent](#page-102-7)

[TransferIn](#page-102-8)[terrupted](#page-102-8)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-71-9)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

Start.

Management

*Description* Start the transfer of a Software Package. The size of the Software Package to be transferred to UCM

*Description* Size (in bytes) of the Software Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-17-4) [RS\\_UCM\\_00018,](#page-17-3) [RS\\_UCM\\_00021,](#page-18-3) [RS\\_UCM\\_-](#page-18-4)*

This chapter lists all provided service interfaces of the [UCM Master](#page-8-12) to OTA Client

90 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*[00022,](#page-18-4) [RS\\_UCM\\_00023,](#page-18-2) [RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00025,](#page-19-1) [RS\\_UCM\\_00032\)](#page-20-3)*

Insufficient computation power to perform the requested operation.

ProcessSwPackage, DeleteTransfer.

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-71-9)

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

<span id="page-89-3"></span>must be provided. UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

*Method* TransferStart

<span id="page-89-4"></span>size

<span id="page-89-2"></span>id

*Variation*

*Variation*

BlockSize

*Variation*

[Insuffi](#page-102-19)[cientCompu](#page-102-19)[tationPower](#page-102-19)

[Insuffi](#page-102-2)[cientMemory](#page-102-2)

<span id="page-89-0"></span>**9.2.2 Vehicle Package Management**

<span id="page-89-1"></span>**[SWS\_UCM\_00178]**{DRAFT} d

Adaptive Application.

Port

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

Management

*Name* VehiclePackageManagement

<span id="page-90-0"></span>**[SWS\_UCM\_00181]**{DRAFT} d

*Type* [TransferStateType](#page-81-4)

<span id="page-90-1"></span>*Field* RequestedPackage

*Type* [SwNameVersionType](#page-72-9)

*NameSpace* ara::ucm::pkgmgr

<span id="page-90-2"></span>*Field* TransferState

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*Field* SafetyState

*Method* CancelCampaign

<span id="page-90-4"></span><span id="page-90-3"></span>DisableCampaign

*Type* bool

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

<span id="page-90-5"></span>*Name* VehiclePackageManagement

*Description* The current status of Campaign from an OTA Client perspective.

*Description* Vehicle state computed by the Vehicle State Manager Adaptive Application.

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

5

91 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* To forbid new campaign

*Description* Software Package to be transfered to UCM Master.

*Description Variation*

c*[\(RS\\_UCM\\_00035\)](#page-21-0)*

Service Interface

*Kind* ProvidedPort *Interface* [VehiclePackageManagement](#page-90-5)

Management

4

<span id="page-91-1"></span>The operation is not supported in the current context.

The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM Master.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

<span id="page-91-2"></span>The operation is not supported in the current context.

5

92 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Variation*

[Invalid-](#page-102-3)[TransferId](#page-102-3)

*Description* To allow a new campaign to start

*Description* Delete a transferred Software or Vehicle Package.

*Type* [TransferIdType](#page-71-9)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

*Method* AllowCampaign

*Method* DeleteTransfer

<span id="page-91-0"></span>id

*Variation*

[Invalid-](#page-102-3)[TransferId](#page-102-3)

timestampGE

*Variation*

timestampLT

*Variation*

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

*Method* GetCampaignHistory

*FireAndForget* false

*Direction* IN

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Direction* IN

[CancelFailed](#page-101-10) Cancel failed.

Management

4

*Description* The history of all actions that have been performed by UCM Master.

*Description* List of installed SoftwareClusters that are in state kPresent.

*Description* This method returns the Software Packages that are part of current campaign handled by UCM Master.

*Description* List of available Software Packages in Backend corresponding to VIN.

*Description* List of Software Packages to be sent to UCM Master.

5

93 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Direction* IN CampaignHistory

<span id="page-92-0"></span>*Direction* OUT

<span id="page-92-2"></span>*Direction* OUT

<span id="page-92-1"></span>*Direction* OUT

AvailableSoftwarePackages

*Direction* IN RequiredSoftwarePackages

*Variation*

*Method* GetSwClusterInfo

*Method* GetSwPackages

*FireAndForget* false

*Parameter*

*Description*

*Parameter*

*FireAndForget* false

SwInfo

*Variation*

Packages

*Variation*

*Variation*

*Method* SwPackageInventory

*FireAndForget* false

*Parameter*

*Parameter*

*Type* [CampaignHistoryType](#page-78-8)

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-76-6)

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-74-6)

*Type* [SwNameVersionVectorType](#page-73-8)

*Type* [SwNameVersionVectorType](#page-73-8)

Management

4

*Variation*

*Method* TransferData

id

*Variation*

*Variation*

blockCounter

*Variation*

[Incorrect-](#page-101-7)[Block](#page-101-7)

[Incorrect-](#page-101-6)[BlockSize](#page-101-6)

[Authentica](#page-101-9)[tionFailed](#page-101-9)

[BlockIncon](#page-101-8)[sistent](#page-101-8)

[Incompati](#page-102-12)[blePackageV](#page-102-12)[ersion](#page-102-12)

[Incorrect-](#page-102-4)[Size](#page-102-4)

[Insuffi](#page-102-19)[cientCompu](#page-102-19)[tationPower](#page-102-19)

[Insuffi](#page-102-2)[cientMemory](#page-102-2)

[Invalid-](#page-102-3)[TransferId](#page-102-3)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

data

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

<span id="page-93-0"></span>*Direction* OUT

*Description* Transfer ID. *Type* [TransferIdType](#page-71-9)

*Type* [ByteVectorType](#page-73-7)

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

*Description* Block-wise transfer of a Software or Vehicle Package to UCM Master.

*Description* Data block of the Software or Vehicle Package.

*Description* Block counter value of the current block.

VehiclePackage.

Start.

Package authentication failed.

The same block number is received twice.

Consistency check for transferred block failed.

with the current version of UCM or UCM Master.

Insufficient memory to perform operation.

5

94 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The operation is not supported in the current context.

The Transfer ID is invalid.

The size of the block exceeds the provided block size from TransferStart or Transfer

The version of the Software or Vehicle Package to be processed is not compatible

The size of the Software or Vehicle Package exceeds the provided size in Transfer

Insufficient computation power to perform the requested operation.

Management

4

Package integrity check failed.

<span id="page-94-1"></span>Transfer has been interrupted.

*Description* Transfer ID of the currently running request.

Package authentication failed.

with the current version of UCM or UCM Master.

data size provided with TransferStart call.

Package manifest could not be read.

The Transfer ID is invalid.

<span id="page-94-0"></span>Package integrity check failed.

*Description* Start the transfer of a Software Package. The name of the Software Package to be transferred to UCM

available in the Vehicle Package and its contained Software Package Manifests.

5

95 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[OldVersion](#page-102-18) Software Package version is too old.

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

Activate cannot be performed because of missing dependencies.

Master must be provided. UCM Master will generate a Transfer ID for subsequent calls to TransferData, TransferExit, DeleteTransfer. Size of Software Package to be used to transfer to UCM subordinate is

*Description* Software Package Short Name of the Software Package to be transferred.

The operation is not supported in the current context.

*Description* Finish the transfer of a Software or Vehicle Package to UCM Master.

*Type* [TransferIdType](#page-71-9)

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Method* TransferExit

id

*Variation*

*Direction* IN

[Authentica](#page-101-9)[tionFailed](#page-101-9)

[Incompati](#page-102-12)[blePackageV](#page-102-12)[ersion](#page-102-12)

[Insuffi](#page-102-6)[cientData](#page-102-6)

[Invalid-](#page-102-3)[TransferId](#page-102-3)

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

*Method* TransferStart

*FireAndForget* false

*Parameter* id

[MissingDe](#page-102-13)[pendencies](#page-102-13)

[PackageIn](#page-102-7)[consistent](#page-102-7)

SoftwarePackageName

*Direction* IN

*Variation*

*Type* [SwNameType](#page-71-8)

[InvalidPack](#page-102-0)[ageManifest](#page-102-0)

*FireAndForget* false

[PackageIn](#page-102-7)[consistent](#page-102-7)

[TransferIn](#page-102-8)[terrupted](#page-102-8)

Management

4

*Description* Size of the blocks to be received with TransferData method.

<span id="page-95-0"></span>Insufficient memory to perform operation.

*Description* Start the transfer of a Vehicle Package. The size of the Vehicle Package to be transferred to UCM Master

*Description* Size (in bytes) of the Vehicle Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

5

96 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The Software Package name does not correspond to the RequestedPackage field

New campaigns are disabled, calling AllowCampaign will enable new campaigns.

Insufficient computation power to perform the requested operation.

must be provided. UCM Master will generate a Transfer ID for subsequent calls to TransferData, Transfer

*Description* Return TransferId. *Type* [TransferIdType](#page-71-9)

*Variation*

BlockSize

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*FireAndForget* false

*Variation*

[Unexpected-](#page-101-11)[Package](#page-101-11)

[Insuffi](#page-102-19)[cientCompu](#page-102-19)[tationPower](#page-102-19)

[Insuffi](#page-102-2)[cientMemory](#page-102-2)

*Method* TransferVehiclePackage

size

id

*Variation*

*Variation*

BlockSize

*Variation*

[NewCam](#page-101-13)[paignDis](#page-101-13)[abled](#page-101-13)

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

value.

Exit, ProcessSwPackage, DeleteTransfer.

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-71-9)

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

Management

4

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-17-4) [RS\\_UCM\\_00018,](#page-17-3) [RS\\_UCM\\_00021,](#page-18-3) [RS\\_UCM\\_-](#page-18-4)*

This chapter lists all provided service interfaces of the [UCM Master](#page-8-12) to the Vehicle

*Kind* ProvidedPort *Interface* [VehicleDriverApplication](#page-96-4)

*Description* Flag to inform Adaptive Application if approval from Vehicle Driver is required at current state based on

<span id="page-96-3"></span>5

97 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*[00022,](#page-18-4) [RS\\_UCM\\_00023,](#page-18-2) [RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00025,](#page-19-1) [RS\\_UCM\\_00032\)](#page-20-3)*

Insufficient memory to perform operation.

*Application Errors*

Port

*Description Variation*

Service Interface

[Insuffi](#page-102-2)[cientMemory](#page-102-2)

<span id="page-96-0"></span>**9.2.3 Vehicle Driver Application Interface**

Driver Adaptive Application.

<span id="page-96-2"></span>**[SWS\_UCM\_00180]**{DRAFT} d

*Name* VehicleDriverApplication

c*[\(RS\\_UCM\\_00038,](#page-23-3) [RS\\_UCM\\_00043\)](#page-24-0)*

<span id="page-96-4"></span>Vehicle Package Manifest.

<span id="page-96-1"></span>**[SWS\_UCM\_00182]**{DRAFT} d

*Name* VehicleDriverApplication

*Field* ApprovalRequired

*Field* CampaignState

*Type* [CampaignStateType](#page-80-8)

*Description* The current status of Campaign.

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

Management

4

*Description* Safety policy from the Vehicle Package to be computed by the Vehicle State Manager Adaptive

*Description* Vehicle state computed by the Vehicle State Manager Adaptive Application.

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

The Transfer ID is invalid.

The operation is not supported in the current context.

98 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* To forbid new campaign

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*Field* SafetyPolicy

*Field* SafetyState

*Method* CancelCampaign

DisableCampaign

*Variation*

[Invalid-](#page-102-3)[TransferId](#page-102-3)

*Description* To allow a new campaign to start

[Opera](#page-102-5)[tionNotPer](#page-102-5)[mitted](#page-102-5)

*Method* AllowCampaign

*FireAndForget* false

*Type* bool

*Direction* IN

[CancelFailed](#page-101-10) Cancel failed.

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

<span id="page-97-1"></span><span id="page-97-0"></span>Application.

*Type* [SafetyPolicyType](#page-81-5)

Management

*Description* Called by Adaptive Application to inform UCM Master of the driver's notification resolution (approve or

*Description* Safety policy computed by the Vehicle State Manager Adaptive Application

*Description* The history of all actions that have been performed by UCM Master.

99 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* Driver's notification resolution

*Type* [SafetyPolicyType](#page-81-5)

*Description* Getter method to retrieve all actions that have been performed by UCM Master.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryType](#page-78-8)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

*Direction* OUT

*Method* DriverApproval

*FireAndForget* false

*Parameter*

*Parameter*

<span id="page-98-0"></span>reject)

<span id="page-98-1"></span>Approval

*Variation*

<span id="page-98-2"></span>SafetyPolicy

*Variation*

timestampGE

*Variation*

timestampLT

*Variation*

history

*Variation*

*Method* GetCampaignHistory

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Type* bool

*Direction* IN

*Direction* IN

Management

*Method* GetSwClusterDescription

*Variation*

*Method* GetSwPackageDescription

Packages

*Variation*

*Method* GetSwProcessProgress

progress

*Variation*

*Method* GetSwTransferProgress

progress

*Variation*

SoftwareClusterDescriptions

*Direction* OUT

<span id="page-99-2"></span>handled by UCM Master.

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

*Type* [SwDescVectorType](#page-75-7)

*Description* List of Software Packages. *Type* [SwDescVectorType](#page-75-7)

*Description* Get the progress (0 - 100%) of the currently package processing.

*Description* Get the progress (0 - 100%) of the currently package transferring.

<span id="page-99-1"></span>for "'No information available"'

<span id="page-99-0"></span>for "'No information available"'

100 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Description* This method returns the general information of the Software Clusters present in the Adaptive Platform

*Description* This method returns the general information of the Software Packages that are part of current campaign

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

*Description* The progress of the current package transferring (0% - 100%). 0x00 ... 0x64, 0xFF

*Description* List of SoftwareClusters general information

Management

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-17-4) [RS\\_UCM\\_00018,](#page-17-3) [RS\\_UCM\\_00021,](#page-18-3) [RS\\_UCM\\_-](#page-18-4)*

This chapter lists all provided service interfaces of the [UCM Master](#page-8-12) to the Vehicle

*Kind* ProvidedPort *Interface* [VehicleStateManager](#page-100-6)

*Description* Safety policy from the Vehicle Package to be computed by the Vehicle State Manager Adaptive

*Description* Method called by Vehicle State Manager Adaptive Application when safety state is changed

*Description* Safety policy computed by the Vehicle State Manager Adaptive Application

5

101 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*[00022,](#page-18-4) [RS\\_UCM\\_00023,](#page-18-2) [RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00025,](#page-19-1) [RS\\_UCM\\_00032\)](#page-20-3)*

<span id="page-100-0"></span>**9.2.4 Vehicle State Manager**

<span id="page-100-2"></span>**[SWS\_UCM\_00179]**{DRAFT} d

*Name* VehicleStateManager

Port

*Description Variation*

Service Interface

State Manager Adaptive Application.

c*[\(RS\\_UCM\\_00037,](#page-23-2) [RS\\_UCM\\_00043\)](#page-24-0)*

<span id="page-100-6"></span><span id="page-100-3"></span>Application.

<span id="page-100-5"></span><span id="page-100-4"></span>SafetyPolicy

*Variation*

*Type* [SafetyPolicyType](#page-81-5)

<span id="page-100-1"></span>**[SWS\_UCM\_00183]**{DRAFT} d

*Name* VehicleStateManager

*Type* [SafetyPolicyType](#page-81-5)

*Field* SafetyPolicy

*Method* SafetyState

*FireAndForget* false

*HasGetter* true *HasNotifier* true *HasSetter* false Management

4

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-4) [RS\\_UCM\\_00010,](#page-16-1) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-17-4) [RS\\_UCM\\_00018,](#page-17-3) [RS\\_UCM\\_00021,](#page-18-3) [RS\\_UCM\\_-](#page-18-4)*

[UCM](#page-8-2) requires the UpdateRequest Service Interface [SWS\_SM\_91017] provided by

NewCampaignDisabled 31 New campaigns are disabled, calling AllowCampaign will enable new campaigns.

IncorrectBlockSize 30 The size of the block exceeds the provided block size from Transfer

<span id="page-101-10"></span>5

102 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-101-13"></span><span id="page-101-11"></span><span id="page-101-7"></span>RequestedPackage field value.

<span id="page-101-9"></span><span id="page-101-8"></span><span id="page-101-6"></span>Start or TransferVehiclePackage.

UnexpectedPackage 32 The Software Package name does not correspond to the

IncorrectBlock 2 The same block number is received twice.

BlockInconsistent 25 Consistency check for transferred block failed.

AuthenticationFailed 8 Package authentication failed.

*[00022,](#page-18-4) [RS\\_UCM\\_00023,](#page-18-2) [RS\\_UCM\\_00024,](#page-19-0) [RS\\_UCM\\_00025,](#page-19-1) [RS\\_UCM\\_00032\)](#page-20-3)*

<span id="page-101-12"></span>*Direction* IN SafeToUpdate

*Type* bool

*Direction* OUT

<span id="page-101-1"></span>**9.3.1 State Management Update Request**

This section lists all application errors of the [UCM](#page-8-2).

*Name Code Description*

CancelFailed 16 Cancel failed.

*Variation*

<span id="page-101-0"></span>**9.3 Required Interface**

<span id="page-101-2"></span>**9.4 Application Errors**

<span id="page-101-4"></span>**9.4.1.1 UCMErrorDomain**

<span id="page-101-5"></span>**[SWS\_UCM\_00136]**{DRAFT} d

<span id="page-101-3"></span>**9.4.1 Application Error Domain**

[State Management](#page-8-7)

*Parameter*

*Description* Vehicle safety state

Management

<span id="page-102-12"></span><span id="page-102-10"></span><span id="page-102-4"></span>not compatible with the current version of UCM or UCM Master.

<span id="page-102-15"></span><span id="page-102-13"></span><span id="page-102-11"></span><span id="page-102-6"></span><span id="page-102-3"></span><span id="page-102-2"></span><span id="page-102-0"></span>match expected data size provided with TransferStart call.

4

IncompatiblePackageVersion 24 The version of the Software or Vehicle Package to be processed is

IncorrectSize 3 The size of the Software or Vehicle Package exceeds the provided

InsufficientComputationPower 28 Insufficient computation power to perform the requested operation. InsufficientData 6 TransferExit has been called but total transferred data size does not

MissingDependencies 21 Activate cannot be performed because of missing dependencies.

ProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. ProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. ServiceBusy 12 Another processing is already ongoing and therefore the current

UpdateSessionRejected 33 Start of an update session was rejected by State Management

c*[\(RS\\_UCM\\_00006,](#page-15-2) [RS\\_UCM\\_00007,](#page-15-1) [RS\\_UCM\\_00012,](#page-16-2) [RS\\_UCM\\_00013,](#page-17-1) [RS\\_-](#page-17-2)*

103 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-102-20"></span><span id="page-102-18"></span><span id="page-102-17"></span><span id="page-102-16"></span><span id="page-102-14"></span><span id="page-102-9"></span><span id="page-102-8"></span><span id="page-102-7"></span><span id="page-102-5"></span><span id="page-102-1"></span>processing request has to be rejected.

OperationNotPermitted 5 The operation is not supported in the current context.

<span id="page-102-19"></span>size in TransferStart.

IncompatibleDelta 29 Delta package dependency check failed.

InsufficientMemory 1 Insufficient memory to perform operation. InvalidPackageManifest 13 Package manifest could not be read.

NotAbleToRevertPackages 15 RevertProcessedSwPackages failed.

OldVersion 9 Software Package version is too old.

PackageInconsistent 7 Package integrity check failed.

TransferInterrupted 26 Transfer has been interrupted.

PreActivationFailed 19 Error during preActivation step. VerificationFailed 27 Error during verification step.

InvalidTransferId 4 The Transfer ID is invalid.

NotAbleToRollback 18 Rollback failed.

*[UCM\\_00014\)](#page-17-2)*

Management

«ServiceProvider» :UCM

**Data transmission**

**Processing**

**Activation**

**Figure 10.1: Sequence diagram showing the update process**

104 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-103-0"></span>**10 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-103-1"></span>**10.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

Management

«ServiceProvi... :External Reference

<span id="page-104-0"></span>**10.2 Data transmission**

**loop for each segment of a Software Package**

:TransferExitReturnType

**Figure 10.2: Sequence diagram showing the data transmission**

105 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

TransferExit(TransferId): TransferExitReturnType

:TransferDataReturnType

TransferData(TransferId, ByteVectorType, blockCounter): TransferDataReturnType

TransferStart(PackageSize)

:TransferId, BlockSize

Diagnostic Application (OEM specific)

**loop for each Software Package**

Management

AUTOSAR AP R20-11

checkTransferredPackage()

storeData (byteVector)

106 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-105-0"></span>Management

CurrentStatus= :PROCESSING

**Figure 10.3: Sequence diagram showing the package processing** 107 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**10.3 Package processing**

Management

SM *(from Actors)*

Reparsing is draft, to be further specified in next release Could also be done by Core SM after first Verify() call.

Machine reset is optional and defined in SWP Manifest

UCM waiting for other UCM subs to get activated, coordinated by UCM Master with finish()

Verifying

Symlinks or A/B switch()

Reparse Manifests() :Prepared

PrepareUpdate(vector<FunctionGroup>)

ResetMachine()

:Verified

VerifyUpdate(vector<FunctionGroup>)

Ready

UCM sub 1 *(from Actors)*

**loop for each SoftwareCluster**

**loop for each SoftwareCluster**

**alt ReparseManifest**

[Reset]

Activate()

[No Reset]

:Activation success

Finish()

Activating

DependencyCheck()

:ReadyForUpdate

StartUpdateSession()

Activated

Cleaning-up

**Figure 10.4: Sequence diagram showing the activation process**

108 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

StopUpdateSession()

<span id="page-107-0"></span>**10.4 Activation**

UCM master *(from Actors)* Management

SM *(from Actors)*

RollingBack

Verifying

Symlinks or A/B switch()

Reparse Manifests() :Prepared

ResetMachine()

PrepareUpdate(vector<FunctionGroup>)

Ready

UCM sub 1 *(from Actors)*

**loop for each SoftwareCluster**

**loop for each SoftwareCluster**

:VerificationFailed

RollBack()

[No Reset]

Activate()

**alt Machine Reset** [Reset]

**loop for each SoftwareCluster**

**alt Machine Reset** [Reset] [No Reset]

Finish()

Activating

DependencyCheck()

:ReadyForUpdate

StartUpdateSession()

RolledBack Cleaning-up

**Figure 10.5: Sequence diagram showing an activation failing**

109 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Reparse Manifest()

Symlinks or A/B switch()

ResetMachine()

StopUpdateSession()

:Failed

VerifyUpdate(vector<FunctionGroup>)

PrepareRollBack(vector<FunctionGroup>)

<span id="page-108-0"></span>**10.5 Failing activation**

UCM master *(from Actors)* Management

UCM master *(from Actors)*

<span id="page-109-0"></span>**10.6 UCM Master simplified vehicle update**

Syncing()

:TransferState = SYNCING

transferExit()

:TransferState=TRANSFERRING

transferStart()

:RequestedPackage=SWPName

transferData()

transferExit()

:TransferState=UPDATING

GetCampaignHistory() :TransferState = IDLE

TransferVehiclePackage()

:TransferState=IDLE

Vehicle State Manager *(from Actors)*

:CampaignState=VEHICLEPACKAGE\_TRANSFERRING

:CampaignState=SOFTWAREPACKAGE\_TRANSFERRING

DriverApproval(Approval, SafetyPolicy)

SafetyState(SafetyPolicy, State)

:SafetyPolicy

:ApprovalRequired

:SafetyPolicy

:CampaignState=ACTIVATING

:CampaignState = VEHICLE\_CHECKING

**Figure 10.6: Sequence diagram showing vehicle update**

110 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

DriverApproval(Approval, SafetyPolicy)

:ApprovalRequired

:SafetyPolicy

:ApprovalRequired

:SafetyPolicy

DriverApproval(Approval, SafetyPolicy)

:CampaignState = PROCESSING

SafetyPolicy(SafetyPolicy, State))

:SafetyPolicy

SafetyState(SafetyPolicy, State)

:SafetyPolicy

Driver Interface *(from Actors)*

OTA Client *(from Actors)* CampaignState = IDLE

Management

AUTOSAR AP R20-11

UCM sub 1 *(from Actors)*

DriverOK and VehicleSafe()

DriverOK and VehicleSafe()

ProcessSwPackage()

:CurrentStatus=READY

transferStart()

transferExit()

transferData()

:CurrentStatus=ACTIVATED|ROLLINBACK

DriverOK and VehicleSafe()

clean-up and vehicle checks()

Finish()

Activate()

Processing()

Dependency check and Verifying()

<span id="page-110-0"></span>**A Mentioned Manifest Elements**

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

VehicleRolloutStep, ViewMap, VlanConfig

5

111 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Attribute Type Mult. Kind Note*

Chapter is generated.

*Class Identifiable* (abstract)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-110-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApplicationEndpoint, ApplicationError, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, Autosar OperationArgumentInstance, AutosarVariableInstance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoService Mapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, DeterministicClient ResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, Dlt Message, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2End EventProtectionProps, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, *FrameTriggering*, GeneralParameter, GlobalSupervision, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, I SignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, Mode DeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduToFrameMapping, PduTriggering, *PersistencyDeploymentElement*, *Persistency InterfaceElement*, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleError Reaction, ProcessDesignToMachineDesignMapping, ProcessToMachineMapping, Processor, Processor Core, PskIdentityToKeySlotMapping, RecoveryNotification, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, RestResourceDef, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, RptContainer, Rpt ExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, *Sdg Attribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, *SecureComProps*, Secure CommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElementMapping*, ServiceInterfaceElementSecure ComConfig, ServiceInterfaceMapping, *ServiceMethodDeployment*, *ServiceNeeds*, SignalService TranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, Someip EventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StartupConfig, StaticSocketConnection, StructuredReq, SupervisionCheckpoint, SwGenericAxisParam Type, SwServiceArg, SwcServiceDependency, SystemMapping, SystemMemoryUsage, *TimeBase Resource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, TpAddress, TraceableTable, Traceable Text, *TracedFailure*, *TransformationProps*, TransformationPropsToServiceInterfaceElementMapping, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy,

Management

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-111-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-111-0"></span>**Table A.1: Identifiable**

5

112 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class* **SoftwareCluster**

Management

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

**Stereotypes:** atpSplitable

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Splitkey=containedARElement

considered in the context of a SoftwareCluster.

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

atp.Splitkey=containedPackageElement

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable

ClusterDesigns applicable for the enclosing Software

atp.Splitkey=conflictsTo atp.Status=draft

allowed to use it **Tags:**atp.Status=draft

**Tags:**

**Tags:**

**Tags:**

Process \* ref This reference represent the processes contained in the

**Tags:**

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

5

113 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

atp.Status=draft

atp.Status=draft

enclosing SoftwareCluster. **Tags:**atp.Status=draft

atp.Splitkey=dependsOn atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

FibexElement \* ref This allows for referencing FibexElements that need to be

ARElement \* ref This reference represents the collection of model

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

4

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-110-1)*, *MultilanguageReferrable*, *Packageable*

shall contain all software and configuration for a given purpose.

atp.recommendedPackage=SoftwareClusters

*Class* **SoftwareCluster**

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

**Tags:**

Prototype

conflictsTo SoftwareCluster

atp.Status=draft

*Element*, *Referrable*

ModeDeclarationGroup

DependencyFormula

UploadablePackage

DependencyFormula

Element

dependsOn SoftwareCluster

*Attribute Type Mult. Kind Note*

Management

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

0..1 ref This reference represents the definition of the diagnostic

\* ref This reference identifies AdaptiveModuleInstantiations

atp.Splitkey=moduleInstantiation

extract applicable to the referencing SoftwareCluster

a license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

may be specific for a given country.

1 attr This attribute can be used to describe a version

**Stereotypes:** atpSplitable

atp.Splitkey=diagnosticAddress

**Tags:**

atp.Status=draft

**Tags:**atp.Status=draft

respective license. **Tags:**atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

**Tags:**atp.Status=draft

AUTOSAR vendor list.

vendor's signature. **Tags:**atp.Status=draft

**Tags:**

4

license Documentation \* ref This attribute allows for the inclusion of the the full text of

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-113-0"></span>**Table A.2: SoftwareCluster**

vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

*Class* **SoftwareCluster**

Set

SoftwareCluster DiagnosticAddress

DiagnosticContribution

AdaptiveModule Instantiation

CryptoService Certificate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-110-1)*, *MultilanguageReferrable*, *Packageable*

5

114 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-113-1"></span>version [StrongRevisionLabel](#page-114-0) [String](#page-114-0)

*Class* **SoftwarePackage**

**Tags:**

actionType SoftwarePackageAction TypeEnum

atp.Status=draft

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

diagnostic Address

diagnostic Extract

module Instantiation

vendor Signature Management

SoftwareCluster for which the enclosing SoftwarePackage

4

packagerId PositiveInteger 1 attr This attribute identifies Id of the organization that provides

PositiveInteger 1 attr This size represents the size of the compressed Software Package.

RevisionLabelString 1 attr This attribute identifies the maximum supported version of

RevisionLabelString 1 attr This attribute identifies the minimum supported version of

Boolean 1 attr Reboot the platform after the verification of the activated software.

ModeDeclaration \* iref The referenced function group states shall be established

Boolean 1 attr Reboot the platform before the switch to the activated software.

PositiveInteger 1 attr This attribute gives an indication about the storage that

softwareCluster [SoftwareCluster](#page-111-0) 1 ref This reference identifies the SoftwareCluster that belongs

verify (ordered) ModeDeclaration \* iref The referenced function group states shall be established

<span id="page-114-0"></span>**Table A.3: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

5

115 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

packager's signature. **Tags:**atp.Status=draft

activated software. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

has to be available on the target.

FunctionGroupSetInstanceRef

FunctionGroupSetInstanceRef

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

for the switch between the already installed and the

**InstanceRef implemented by:**FunctionGroupStateIn

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

ARElements cannot aggregate each other.

for the verification of the activated software.

**InstanceRef implemented by:**FunctionGroupStateIn

1 ref This reference identifies the certificate that represents the

*Class* **SoftwarePackage**

[String](#page-114-0)

[StrongRevisionLabel](#page-114-0)

CryptoService Certificate

*Primitive* **StrongRevisionLabelString**

compressed Software PackageSize

deltaPackage Applicable Version

maximum SupportedUcm Version

minimum SupportedUcm Version

packager Signature

postVerification Reboot

preActivate (ordered)

preActivation Reboot

uncompressed SoftwareCluster

Size

Management

4

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-115-0"></span>**Table A.4: StrongRevisionLabelString**

*Note* This meta-class represents the ability to define a vehicle package for executing an update campaign.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-110-1)*, *MultilanguageReferrable*, *Packageable*

repository UriString 0..1 attr This attribute identifies the repository where the Vehicle

ucm UcmDescription \* aggr This aggregation represents the UcmDescriptions to be

VehicleRolloutStep \* aggr This represents the rollout qualification.

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=VehiclePackages

4

\* aggr This aggregation provides the ability to configure the necessary driver notifications.

1 ref This reference identifies the certificate that represents the

considered in the context of the VehiclePackage.

take over the master role if the master goes down.

**Tags:**atp.Status=draft

packager's signature. **Tags:**atp.Status=draft

Package is stored.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

UcmDescription \* ref This reference lists the fallback order of Ucms that can

Documentation 0..1 ref This reference identifies the vehicle description.

**Table A.5: VehiclePackage**

5

116 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm *Note* This meta-class represents the ability to define a definition of a UCM instantiation.

*Base ARObject*, *AdaptiveModuleInstantiation*, *[Identifiable](#page-110-1)*, *MultilanguageReferrable*, *NonOsModule*

*Primitive* **StrongRevisionLabelString**

atp.Status=draft

xml.xsd.type=string

**Tags:**

*Class* **VehiclePackage**

driver Notification

packager Signature

rollout Qualification (ordered)

ucmMaster Fallback (ordered)

vehicle Description **Tags:**

atp.Status=draft

VehicleDriver Notification

CryptoService Certificate

*Class* **UcmModuleInstantiation**

**Tags:**atp.Status=draft

*Instantiation*, *Referrable Attribute Type Mult. Kind Note*

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

Management

number of parallel transfers that the Ucm on the enclosing

4

**Table A.6: UcmModuleInstantiation**

117 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

PositiveInteger 0..1 attr This attribute supports the configuration of the maximum

Machine is allowed to create.

identifier String 1 attr This represents the identification of a UCM.

*Class* **UcmModuleInstantiation**

maxNumberOf Parallel Transfers

Management

<span id="page-117-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

118 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-70-0) can also be used for interaction between Functional Clusters.

<span id="page-117-1"></span>**B.1 Overview**

provider.

<span id="page-117-2"></span>**B.2 Interfaces Tables**

<span id="page-117-3"></span>**B.2.1 UCM update notification**

might depend e.g. on the used Operating System.

Management

<span id="page-118-0"></span>**C Packages distribution within vehicle detailed**

UCM master *(from Actors)*

<span id="page-118-1"></span>**C.1 Collect information of present Software Clusters in vehicle**

From a regular basis, UCM master and [UCM](#page-8-2) can collect information of present [Soft](#page-8-11)[ware Clusters](#page-8-11) from the other [AUTOSAR Adaptive Platform](#page-8-1)s of the vehicle in order to be used later when communicating with [Backend](#page-8-21) and then determine if there

**Figure C.1: Collect information of Software Clusters present in vehicle from several**

In order to find out if there is a new update available from [Backend](#page-8-21) or the need to install or remove a [Software Cluster](#page-8-11), vehicle and [Backend](#page-8-21) have to share their current status and either [Backend](#page-8-21) or vehicle have to compute what [UCM Master](#page-8-12) actions are

[Backend](#page-8-21) will have the possibility to push a package into the vehicle when communi-

Communication trial between [Backend](#page-8-21) and UCM master can be done on driver's re-

119 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Adaptive platform A Adaptive platform B

:SwClusterInfoVector

GetSwClusterInfo()

**sequence examples**

are new actions (update, remove, install) required.

Diagnostic tool *(from Actors)*

**AUTOSAR Adaptive Platforms**

<span id="page-118-2"></span>**C.2 Action computation**

quest or from a scheduler.

cation is established, for instance for security purpose.

needed.

**sd** [UseCase] 1. Determine installed SWCL in vehicle [Determine installed SWCL in vehicle]

Management

AUTOSAR AP R20-11

UCM slave 1 *(from Actors)*

<span id="page-119-0"></span>**C.2.1 Pull package from Backend into vehicle**

**sd** [UseCase] 2.1 Pull package from backend [2.1 Pull package from backend]

OTA Client could regularly (scheduler or diag trigger) establish connection with backend and update whole vehicle installed SWCluters

Once connection is set with OTA Client, Backend is sending its inventory based on VIN already communicated by OTA client

transferExit(transferId)

:transferExitReturn

<span id="page-119-1"></span>**C.2.2 Push package from backend into vehicle**

transferData(transferId, block, blockCounter)

:transferId

:transferDataReturn

:TransferState=Transferring

:SwNameVersionVector

:TransferState=IDLE

SwPackageInventory(SwNameVersionVector)

:TransferState=IDLE

TransferVehiclePackage(Size)

OTA Client *(from Actors)*

**loop**

Case where vehicle is computing the difference between [Software Cluster](#page-8-11)s ver-

UCM master *(from Actors)*

**opt Optional**

Adaptive Platform A Adaptive Platform B Adaptive Platform C

:SwClusterInfoVector

MergeSwClusterInfoVectors()

GetSwClusterInfo()

ComputeUpdates()

UCM sub 1 *(from Actors)*

UCM Master computes what SWCLs should be updated

:SwClusterInfoVector

GetSwClusterInfo()

Backend sends Vehicle Package

ComputeDependencies()

**Figure C.2: Pull package from backend**

Case where [Backend](#page-8-21) is computing the difference between [Software Cluster](#page-8-11)s ver-

120 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

sions that are present in vehicle and the ones available in [Backend](#page-8-21).

sions that are present in vehicle and the ones available in [Backend](#page-8-21).

Management

UCM sub 2 *(from Actors)*

UCM sub 1 *(from Actors)*

:SwClusterInfoVector

GetSwClusterInfo()

Backend is requesting installed SWClusters in vehicle

GetSwClusterInfo()

:SwClusterInfoVector

Backend sends Vehicle Package

ComputeDependencies()

**Figure C.3: Push package from backend**

121 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

MergeSwClusterInfoVectors()

**sd** [UseCase] 2.2 pushed package from backend [2.2 pushed package from backend]

GetSwClusterInfo()

:TransferState=IDLE

transferExit(transferId)

:transferExitReturn

:transferDataReturn

transferData(transferId, block, blockCounter)

transferVehiclePackage(Size)

BackendComputeUpdatesAndDependencies()

:transferId

:TransferState=Transferring

:SwClusterInfoVector

OTA Client *(from Actors)*

**loop**

UCM master *(from Actors)*

**opt Optionnal**

Management

UCM sub 2 *(from Actors)*

Adaptive platform CAdpative platform <sup>B</sup>

UCM sub 2 *(from Actors)*

Counter argument for efficient resume

GetSwClusterDescription()

:SwDescVectorType

If upgrade, Check InstalledVersion < NewVersion

checkAvailableMemory()

PackageAuthentication(PackageSignature)

ConsistencyCheck(Checksum)

PackageAuthentication (PackageSignature)

CheckVersion (Version, PreviousVersion)

CheckAvailableMemory()

UCM sub 1 *(from Actors)*

<span id="page-121-0"></span>**C.3 Packages transfer from backend into targeted UCM**

UCM master *(from Actors)*

**opt Vehicle Safety condition**

SafetyState(True, SafetyPolicy)

subcribe(SafetyPolicy)

WaitApproval()

:SwDescVectorType GetSwClusterDescription()

Get Metadata from Vehicle Package Manifest()

:transferExitReturn

transferExit(transferId1)

:transferDataReturn

transferData(transferId1, block, blockCounter)

TransferStart(SWCLPackageASize)

:transferId1

:transferDataReturn

**Figure C.4: Stream packages blocks from backend into targeted UCM**

122 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

transferExit(TransferId2)

:transferId2

TransferStart(SWCLPackageBSize)

transferData(transferId2, Block, BlockCounter)

transferExitReturn()

Vehicle State Manager *(from Actors)*

ManifestAuthentication(Signature)

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

TemporaryStoreVehiclePackageManifest()

Adaptive Platform A **sd** [UseCase] 3 Distribute Software packages to UCM slaves [3 Distribute Software packages to UCM slaves]

:CampaignState=VehiclePackage\_Transferring

Driver Interface *(from Actors)*

transferData(transferId, block, blockCounter)

:TransferState = Transferring

:transferId

:transferDataReturn

:transferExitReturn

transferExit(transferId)

:TransferState = IDLE

TransferVehiclePackage(Size)

**opt Driver notification**

GetSwClusterDescription()

subscribe(SafetyPolicy)

:CampaignState = VehiclePackage\_Transferring

:SwDescVectorType

GetSwPackagesDescription()

:ApprovalRequired==True

:CampaignState = VehiclePackage\_Transferring

OTA Client *(from Actors)*

**loop transfer blocks**

**par Transfers**

**loop Streaming of package A**

**loop Streaming of package B**

**opt Progress check**

:TransferExitReturn

:transferDataReturn

transferData(transferId2, Block, BlockCounter)

transferExit(transferId2)

:transferId2

:RequestedPackage == SWCLPackageBName

TransferStart(SWCLPackageBName)

:transferExitReturn

:TransferState=Updating

:CampaignState=Processing

GetSwTransferProgress()

:Progress

:transferDataReturn

transferExit(transferId1)

:transferId

transferData(transferId1, block, BlockCounter)

TransferStart(SWCLPackageAName)

:RequestedPackage == SWCLPackageAName

:SafetyState=True

:CampaignState = SoftwarePackage\_Transferring

:SwDescVectorType

DriverApproval(Approval, SafetyPolicy)

Management

CheckSWCLAvailableMemory (SWCLPayloadSize) PackageIntegrityCheck()

ManifestConsistencyCheck()

ParseActionFromManifest()

UCM sub 1 *(from Actors)*

UCM sub 2 *(from Actors)*

CheckSWCLAvailableMemory (SWCLPayloadSize)

ManifestConsistencyCheck()

ParseActionFromManifest()

PackageIntegrityCheck()

<span id="page-122-0"></span>**C.4 Package processing**

Driver Interface *(from Actors)*

**sd** [UseCase] 4 Software packages processing [4 Software packages processing]

**opt Vehicle driver notification for processing**

:Progress

DriverApproval(True, SafetyPolicy) GetSwProcessProgress()

:ApprovalRequired==True

:SafetyState=True

:CampaignState = Processing

:SafetyState=False

:CampaignState = SoftwarePackage\_Transferring

:CampaignState = SoftwarePackage\_Transferring

UCM master *(from Actors)*

**par Processes packages**

**opt Vehicle safety state**

subscribe(SafetyPolicy)

WaitApproval()

SafetyState(False, SafetyPolicy)

SafetyState(True, SafetyPolicy)

Wait for Safe conditions()

**opt Check on-going processing**

**opt Check on-going processing**

:progress=100

GetProcessProgress(transferId1): ProcessingStatusType

:ProcessSwPackageReturn

GetProcessProgress(transferId2): ProcessingStatusType

:progress=100

**Figure C.5: Packages processing by UCMs**

123 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ProcessSwPackage(transferId2): ProcessSwPackageReturnType

GetSwPackages(SwInfoName2): SwClusterInfoVectorType

GetSwPackages(): SwClusterInfoVectorType

ProcessSwPackage(transferId1): ProcessSwPackageReturnType

**loop Until Progress = 100**

:CampaignState = Activating

**loop Until Progress = 100**

Vehicle State Manager *(from Actors)*

Subscribe(CurrentStatus)

:CurrentStatus=ready

ParseVehiclePackageManifest(): CampaignOrchestration, Dependencies

CheckVehicleSWCLDependencies (VehiclePackageDependencies)

Management

Sw restart activation

DefineActivationMethod (Manifest or ActionMethod)

CheckPackageDependencies (SWCLDependencies)

stopOldSWCLIfNeeded()

startNewSWCLIfNeeded()

Partition activation

CheckPackageDependencies(SWCLDependencies)

swapPartitionAndSyncThem()

DefineActivationMethod(Manifest or ActionMethod)

UCM sub 2 *(from Actors)*

<span id="page-123-0"></span>**C.5 Package activation**

Driver Interface *(from Actors)*

**opt Optional Action**

ApprovalRequired=True()

:CampaignState=Processing

DriverApproval(True, SafetyPolicy)

:CampaignState=Processing

:CampaignState=Activating

:CampaignState=IDLE

:CampaignState=Vehicle\_Checking

**sd** [UseCase] 5 Software packages activation [5 Software packages activation]

UCM master *(from Actors)*

**par Activations could be performed in parallel**

**opt Check Vehicle Safety conditions before/during activation**

ApplyPolicy(SafetyPolicy): SafeToUpdate

:SafeToUpdate=True

WaitApproval()

:CurrentStatus = ACTIVATING

Activate(ActivationMethod)

:CurrentStatus = VERIFYING

:VehicleState

:0

:CurrentStatus = ACTIVATED

Subscribe(CurrentStatus)

:READY

:CurrentStatus = CLEANING\_UP

Finish()

:CurrentStatus = IDLE

VehicleChecks()

Activate(ActivationMethod)

:CurrentStatus = ACTIVATING

:0

:CurrentStatus = VERIFYING

Finish()

:CurrentStatus = ACTIVATED

:CurrentStatus = IDLE

**Figure C.6: Packages activation by UCMs**

124 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

:CurrentStatus = CLEANING\_UP

:READY

Subscribe(CurrentStatus)

UCM sub 1 *(from Actors)*

Vehicle State Manager *(from Actors)*

Management

UCM sub 1 *(from Actors)*

Verifying if Failing

:CurrentStatus = VERIFYING

:CurrentStatus = ROLLING-BACK

:CurrentStatus = ACTIVATING

Activate(CampaignOrchestration)

:CurrentStatus = ROLLED-BACK

:CurrentStatus = CLEANING\_UP

**Figure C.7: Packages rollback by UCMs**

125 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Finish()

Subscribe(CurrentStatus)

:READY

<span id="page-124-0"></span>**C.6 Package rollback sd** [UseCase] 5.1 Software clusters rollback [5.1 Software clusters rollback]

> OTA Client *(from Actors)*

Driver Interface *(from Actors)*

UCM master *(from Actors)*

:CampaignState=IDLE

:TransferState=Idle

:TransferState=Cancelling

:CampaignState=Cancelling

:CampaignState=Activating

Management

CheckPackageDependencies (SWCLDependencies)

DefineActivationMethod (Manifest or ActionMethod)

UCM sub 1 *(from Actors)*

Subscribe(CurrentStatus)

GetHistory(timeStampGE, timeStampLT)

:IDLE

:GetHistoryReturnType

GetHistory(timeStampGE, timeStampLT)

CampaignAggregation()

CampaignJudgement()

UCM master *(from Actors)*

:CampaignState=IDLE

**opt**

**par Checking UCM slaves states**

:IDLE

Subscribe(CurrentStatus)

:GetHistoryReturnType

**opt Check UCM state**

<span id="page-125-0"></span>**C.7 Campaign reporting sd** [UseCase] 6 Campaign reporting [6 Campaign reporting]

> Driver Interface *(from Actors)*

**opt Optional Action**

getCampaignHistory(timeFrom, timeTo)

:CampaignHistoryType

:CampaignHistoryType

**Figure C.8: Campaign reporting to backend**

126 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

GetCampaignHistory(timeForm, timeTo)

OTA Client *(from Actors)* Management

UCM sub 2 *(from Actors)*

<span id="page-126-0"></span>**D Security Analysis of Installation and Update**

the selected topics:

channel.

be installed.

<span id="page-126-2"></span>**D.2 Securing Calls to UCM**

tion, is additionally required.

<span id="page-126-1"></span>**D.1 Securing Software Package**

Package after the authentication is done at TransferExit.

This chapter presents a summary for the security analysis of the UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice on

UCM is responsible for applying changes of the platform and applications contained in the Software Packages it receives. Therefore, integrity and authenticity of Software Packages are critical to protect system integrity. It shall be ensured that the Software Packages are neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that Software Package resides in UCM before being activated shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Software

Information disclosure is another security threat category that might be applicable to Software Packages. Packages that contain sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and authenticity when being persisted or transmitted over a communication

Another aspect of protecting Software Update Packages is their freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Update Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can

UCM provides a very critical functionality in the platform that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to UCM, meaning only legitimate callers should be allowed to reach the UCM service interface. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the UCM interface shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of communica-

127 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

Moreover, some API methods of the UCM interface returns sensitive information about the platform. This subset (GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwPackages) shall be protected against information disclosure and should only be

A similar reasoning is applicable for securing the communication between UCM Master and its clients. Regarding protection against information disclosure, GetSwClusterInfo, SwPackageInventory and GetHistory for UCM Master shall only be called over confi-

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to UCM. The attack could block the calls to or the response from UCM. In both cases the caller of the service may assume that UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both UCM and the UCM Client consider reporting security events when same calls repeatedly received at UCM or calls repeatedly fail at the caller side. This information could potentially be picked up by Intrusion Detection Systems or Anomaly

According to the current specification, the available resources for transferring a Software Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. This scenario is also applicable to UCM Master when receiving data from its client. A similar case is possible for processing of Software Package, as the resources are only checked at the beginning but not reserved. In this regard, a solution could be to reserve the necessary resources for the Software Package transfer or processing from the beginning to prevent attacks aiming

At the same time, reserving the resources might provide opportunity to the attacker in other scenarios. The specification allows transferring multiple Software Packages in parallel. Consequently, a misbehaving or compromised client can open unlimited number of transfer sessions causing UCM to run out of resources. To cope with this

The AUTOSAR specification does not enforce any expiry time for the established transfer sessions. As a result, the resources that are hold by an ongoing session will not

128 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

scenario, a threshold for the number of parallel transfer sessions can be defined.

reachable over a channel that provides confidentiality.

<span id="page-127-0"></span>**D.3 Suppressing Call to UCM**

dential channels.

Detection Systems.

at such scenarios.

<span id="page-127-2"></span>**D.5 Zombie Sessions**

<span id="page-127-1"></span>**D.4 Resource Starvation**

Management

be released no matter how long time it takes. At the same time, in certain cases it may take a long time for larger software packages to be transferred to UCM or UCM Master, especially when they are received from external sources with weak connectivity on-the-fly. However, a timeout may be considered for such a transfer to prevent attackers from mounting denial of service attacks by long term allocation of resources.

129 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-129-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R19-11.**

<span id="page-129-2"></span>**E.1.1 Added Traceables in R19-11**

[\[SWS\\_UCM\\_00009\]](#page-52-4) [UCM](#page-8-2) exposing its identifier

[\[SWS\\_UCM\\_00163\]](#page-46-5) Action in Cleaning-up state

[\[SWS\\_UCM\\_00166\]](#page-36-8) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-37-5) Cancelling streamed packages

[\[SWS\\_UCM\\_00165\]](#page-36-1) Processing from stream

[SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing [\[SWS\\_UCM\\_00173\]](#page-71-7) UCMIdentifierType table [\[SWS\\_UCM\\_00174\]](#page-72-4) SwNameVectorType table

[\[SWS\\_UCM\\_00210\]](#page-63-0)

[\[SWS\\_UCM\\_00175\]](#page-72-5) StrongRevisionLabelString table [\[SWS\\_UCM\\_00176\]](#page-72-6) SwNameVersionType table

[\[SWS\\_UCM\\_00177\]](#page-72-7) SwNameVersionVectorType table

[\[SWS\\_UCM\\_00179\]](#page-100-2) RequiredPort VehicleStateManager [\[SWS\\_UCM\\_00180\]](#page-96-2) RequiredPort VehicleDriverApplication

ing state

[\[SWS\\_UCM\\_00178\]](#page-89-1) ProvidedPort VehiclePackageManagement

[\[SWS\\_UCM\\_00181\]](#page-90-0) ProvidedInterface VehiclePackageManagement [\[SWS\\_UCM\\_00182\]](#page-96-1) RequiredInterface VehicleDriverApplication [\[SWS\\_UCM\\_00183\]](#page-100-1) RequiredInterface VehicleStateManager

Transferring of software packages on kProcessApproving or kProcess-

5

130 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[\[SWS\\_UCM\\_00164\]](#page-47-4) Cleaning up of Software Packages

[\[SWS\\_UCM\\_00168\]](#page-37-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-37-7) Finishing transfer while processing from stream

[SWS\_UCM\_00105] UCM confidential information handling

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-129-1"></span>**E.1 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00161\]](#page-39-0) Check Software Package version compatibility against [UCM](#page-8-2) version

[\[SWS\\_UCM\\_00162\]](#page-46-4) Entering the Cleaning-up state after a RevertProcessedSwPackages call

Management

4

Start transfer of a [Vehicle Package](#page-8-13) or [Software Package](#page-8-10)to [UCM Mas-](#page-8-12)

[UCM Master](#page-8-12) shall be able to set the safety policy to be computed by Vehicle

[\[SWS\\_UCM\\_01001\]](#page-51-2) [UCM Master](#page-8-12) processes [Vehicle Package](#page-8-13) [SWS\_UCM\_01002] [UCM Master](#page-8-12) shall provide UCM services [\[SWS\\_UCM\\_01003\]](#page-51-3) [UCM Master](#page-8-12) checks states of [UCM](#page-8-2) subordinates

[\[SWS\\_UCM\\_01005\]](#page-52-5) [UCM Master](#page-8-12) is discovering [UCM](#page-8-2)s in vehicle [\[SWS\\_UCM\\_01006\]](#page-52-3) [Vehicle Package](#page-8-13) transfer to [UCM Master](#page-8-12)

[\[SWS\\_UCM\\_01105\]](#page-55-4) Interaction of [UCM Master](#page-8-12) with Vehicle Driver

[SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

State Manager [SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

[SWS\_UCM\_01113] Switching vehicle into update mode

[SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain

[\[SWS\\_UCM\\_01201\]](#page-62-4) Sequential orchestration of campaigns

[\[SWS\\_UCM\\_01205\]](#page-50-3) [UCM Master](#page-8-12) internal state persistency [SWS\_UCM\_01206] Trigger on kTransferApproving state

[SWS\_UCM\_01211] Trigger on kActivateApproving state

[\[SWS\\_UCM\\_01207\]](#page-63-1) Trigger on kTransferring state [SWS\_UCM\_01208] Trigger on kProcessApproving state

[\[SWS\\_UCM\\_01209\]](#page-63-2) Trigger on kProcessing state

[\[SWS\\_UCM\\_01212\]](#page-63-3) Trigger on kActivating state

[\[SWS\\_UCM\\_01114\]](#page-81-2) SafetyPolicyType table

[\[SWS\\_UCM\\_01177\]](#page-80-3) CampaignStateType table

[\[SWS\\_UCM\\_01203\]](#page-62-2) CampaignState field

[\[SWS\\_UCM\\_01204\]](#page-62-1) Initial state

[ter](#page-8-12)

[\[SWS\\_UCM\\_01004\]](#page-51-1) Only one [UCM Master](#page-8-12) shall be active per network domain

[\[SWS\\_UCM\\_01008\]](#page-53-2) Transfer data of a [Vehicle Package](#page-8-13) to [UCM Master](#page-8-12) [\[SWS\\_UCM\\_01009\]](#page-53-3) Exit the transfer of a [Vehicle Package](#page-8-13) to [UCM Master](#page-8-12) [\[SWS\\_UCM\\_01010\]](#page-53-5) Delete a [Vehicle Package](#page-8-13) transferred to [UCM Master](#page-8-12)

[\[SWS\\_UCM\\_01101\]](#page-54-2) Provide information of installed [Software Clusters](#page-8-11) in vehicle [\[SWS\\_UCM\\_01102\]](#page-54-3) Get information of available [Software Clusters](#page-8-11) in [Backend](#page-8-21) [\[SWS\\_UCM\\_01103\]](#page-54-4) Inform [Backend](#page-8-21) of needed [Software Clusters](#page-8-11) for an update

[\[SWS\\_UCM\\_01107\]](#page-55-5) [UCM Master](#page-8-12) provides progress information to Vehicle Driver

[\[SWS\\_UCM\\_01109\]](#page-56-5) Vehicle State Manager shall provide to [UCM Master](#page-8-12) a safety state

5

131 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

**Number Heading**

[\[SWS\\_UCM\\_01007\]](#page-53-1)

[\[SWS\\_UCM\\_01110\]](#page-56-6)

Management

4

[\[SWS\\_UCM\\_01220\]](#page-64-3) Transition from kIdle state to kVehiclePackageTransferring state [\[SWS\\_UCM\\_01221\]](#page-64-4) Transition from kVehiclePackageTransferring state to kIdle state

[SWS\_UCM\_01223] Transition from kVehiclePackageTransferring state to kTransferAp-

[SWS\_UCM\_01224] Transition from kTransferApproving state to kTransferring state

[SWS\_UCM\_01226] Transition from kTransferring state to kTransferApproving state

[SWS\_UCM\_01230] Transition from kTransferring state to kProcessApproving state [SWS\_UCM\_01231] Transition from kProcessApproving state to kProcessing state

[SWS\_UCM\_01233] Transition from kProcessing state to kProcessApproving state

[SWS\_UCM\_01235] Transition from kProcessing state to kActivateApproving state

[SWS\_UCM\_01237] Transition from kActivateApproving state to kActivating state

5

132 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[\[SWS\\_UCM\\_01228\]](#page-64-7) Transition from kTransferring state to kProcessing state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[\[SWS\\_UCM\\_01234\]](#page-64-9) Transition from kProcessing state to kActivating state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state [\[SWS\\_UCM\\_01239\]](#page-65-1) Transition from kActivating state to kRollingBack state [\[SWS\\_UCM\\_01240\]](#page-65-2) Transition from kActivating state to kVehicleChecking state [\[SWS\\_UCM\\_01241\]](#page-65-3) Transition from kVehicleChecking state to kRollingBack state

[\[SWS\\_UCM\\_01242\]](#page-65-4) Transition from kVehicleChecking state to kIdle state [\[SWS\\_UCM\\_01243\]](#page-65-5) Transition from kRollingBack state to kIdle state [\[SWS\\_UCM\\_01244\]](#page-65-6) Cancellation of an update campaign shall be possible

[\[SWS\\_UCM\\_01245\]](#page-65-7) Cancellation during activation shall be possible [\[SWS\\_UCM\\_01246\]](#page-66-6) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01247\]](#page-66-1) Method to read History Report [\[SWS\\_UCM\\_01248\]](#page-66-2) Content of History Report

[\[SWS\\_UCM\\_01236\]](#page-65-0) Transition from kProcessing state to kIdle state

[\[SWS\\_UCM\\_01227\]](#page-64-6) Transition from kTransferring state to kIdle state

Transition from kVehiclePackageTransferring state to kTransfer-

**Number Heading**

[\[SWS\\_UCM\\_01222\]](#page-64-5)

[\[SWS\\_UCM\\_01213\]](#page-63-4) Trigger on kVehicleChecking state [\[SWS\\_UCM\\_01214\]](#page-63-5) Final action on kVehicleChecking state

[\[SWS\\_UCM\\_01218\]](#page-64-1) Transition from kIdle state to kSyncing state [\[SWS\\_UCM\\_01219\]](#page-64-2) Transition from kSyncing state to kIdle state

[\[SWS\\_UCM\\_01215\]](#page-63-6) Trigger on kRollingBack state [\[SWS\\_UCM\\_01216\]](#page-63-7) Final action on kRollingBack state [\[SWS\\_UCM\\_01217\]](#page-63-8) Monitoring of UCM subordinates

ring state

proving state

[\[SWS\\_UCM\\_01229\]](#page-64-8) SafetyPolicy while processing stream

Management

4

**Table E.1: Added Traceables in R19-11**

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-29-2)[STR\\_00001\]](#page-29-2)

[\[SWS\\_UCM\\_01301\]](#page-68-3) [Vehicle Package](#page-8-13) authentication

[\[SWS\\_UCM\\_01304\]](#page-69-1) Confidential information protection

[\[SWS\\_UCM\\_00003\]](#page-38-5) Cancelling the package processing

[\[SWS\\_UCM\\_00018\]](#page-38-6) Providing Progress Information

[\[SWS\\_UCM\\_00111\]](#page-46-0) Entering the Rolled-back state [\[SWS\\_UCM\\_00112\]](#page-29-0) [Software Cluster](#page-8-11) and version

[\[SWS\\_UCM\\_00027\]](#page-40-3) Delta Package activation [\[SWS\\_UCM\\_00071\]](#page-71-5) SwNameType table

[\[SWS\\_UCM\\_00017\]](#page-44-0) Sequential [Software Package](#page-8-10) Processing

[\[SWS\\_UCM\\_00081\]](#page-44-3) Processing state of Package Management

[\[SWS\\_UCM\\_00104\]](#page-38-4) Consistency Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-30-2) [Software Cluster](#page-8-11) and version error

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-46-1) Entering the RollingBack state after a Rollback call

[\[SWS\\_UCM\\_00146\]](#page-46-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00149\]](#page-44-6) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00103\]](#page-48-7) Update to older [Software Cluster](#page-8-11) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-44-8) Entering the Ready state of Package Management after a Cancel call [\[SWS\\_UCM\\_00155\]](#page-46-3) Entering the RollingBack state after a failure in the Verifying state

**Table E.2: Changed Traceables in R19-11**

**Table E.3: Deleted Traceables in R19-11**

133 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-132-0"></span>**E.1.2 Changed Traceables in R19-11**

**Number Heading**

[SWS\_UCM\_00102] Update state

<span id="page-132-1"></span>**E.1.3 Deleted Traceables in R19-11**

[SWS\_UCM\_00012] Log message retrieving [SWS\_UCM\_00114] ActivateOptionType table

**Number Heading**

[SWS\_UCM\_00144] Log error

[\[SWS\\_UCM\\_01302\]](#page-68-4) [Vehicle Package](#page-8-13) authentication failure [\[SWS\\_UCM\\_01303\]](#page-68-1) Dependencies between [Software Packages](#page-8-10) Management

<span id="page-133-0"></span>**E.1.4 Added Constraints in R19-11**

<span id="page-133-1"></span>**E.1.5 Changed Constraints in R19-11**

<span id="page-133-2"></span>**E.1.6 Deleted Constraints in R19-11**

134 of 134 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

none

none

none

Management