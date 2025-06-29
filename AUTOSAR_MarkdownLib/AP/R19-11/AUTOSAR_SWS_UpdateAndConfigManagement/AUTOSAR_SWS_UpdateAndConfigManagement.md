• Introduced UCM Master concept • Software Package state machine updated for processing while

• Reviewed UCM State Machine • Added new security analysis

• Changed Document Status from

• Updating Package Management

• New requirements for robustness

• Fixing errors in chapter Service

• Extended and updated service

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

• Introduction of Software Package • Introduction to securing update

• Improving specification item atomicity

• Updated interaction other functional clusters like PER and EMO/SM • Introduction of vehicle package

streaming

appendix

Final to published

state machine

against reset

Interfaces

distribution

interface

process

— AUTOSAR CONFIDENTIAL —

Configuration Management

**Document Title** Specification of Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 122

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

Management

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

2017-10-27 17-10

2 of 122

AUTOSAR Release Management Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 122

writing from the publisher.

Management

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other functional clusters](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-23-0) 24

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[7.1 UCM](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1 Technical Overview](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1.1 Software Package Management](#page-24-0) . . . . . . . . . . . 25 [7.1.1.2 Runtime dependencies](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.1.1.3 Update scope and state management](#page-27-0) . . . . . . . . 28 [7.1.2 Transferring Software Packages](#page-28-0) . . . . . . . . . . . . . . . . 29 [7.1.3 Processing of Software Packages from a stream](#page-31-0) . . . . . . . 32 [7.1.4 Processing Software Packages](#page-31-1) . . . . . . . . . . . . . . . . . 32 [7.1.5 Status Reporting](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.6 Activation and Rollback](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [7.1.6.1 Activation](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.1.6.2 Rollback](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.6.3 Boot options](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.6.4 Finishing activation](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [7.1.7 Robustness against reset](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40 [7.1.7.1 Boot monitoring](#page-39-2) . . . . . . . . . . . . . . . . . . . . . 40 [7.1.8 Logging and history](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.9 Version Reporting](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.10 SoftwareCluster lifecycle](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [7.1.11 Securing Software Updates](#page-41-1) . . . . . . . . . . . . . . . . . . . 42 [7.1.12 Functional cluster lifecycle](#page-42-0) . . . . . . . . . . . . . . . . . . . 43 [7.1.13 Shutdown behaviour](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.2 UCM Master](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Interfaces to Adaptive State Management](#page-12-1) . . . . . . . . . . . . . . . . 13 [5.2 UCM service over ara::com](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Interfaces to Adaptive Crypto Interface](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [5.4 Interfaces to Identity and Access Management](#page-13-0) . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Further applicable specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

4 of 122

Management

[7.2.1 Technical Overview](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.2.2 UCM Master general behaviour](#page-44-0) . . . . . . . . . . . . . . . . 45 [7.2.3 UCM identification](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.2.4 UCM Master Software Packages transfer or streaming](#page-45-1) . . . . 46 [7.2.5 Adaptive Applications interacting with UCM Master](#page-46-0) . . . . . . 47 [7.2.5.1 OTA Client](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.2.5.2 Vehicle Driver Interface](#page-47-0) . . . . . . . . . . . . . . . . 48 [7.2.5.3 Vehicle State Manager](#page-47-1) . . . . . . . . . . . . . . . . . 48 [7.2.6 Status reporting](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.6.1 States](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.2.6.2 States Transitions](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [7.2.7 Campaign Reporting](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . 56 [7.2.8 Content of Vehicle Package](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [7.2.9 Vehicle update security and confidentiality](#page-57-0) . . . . . . . . . . 58

[8 API specification](#page-58-0) 59

[9 Service Interfaces](#page-59-0) 60

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

5 of 122

[9.1 Type definitions](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.1 UCMIdentifierType](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.2 TransferIdType](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.3 SwNameType](#page-59-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.4 SwNameVectorType](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.5 StrongRevisionLabelString](#page-60-1) . . . . . . . . . . . . . . . . . . . 61 [9.1.6 SwNameVersionType](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.7 SwNameVersionVectorType](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [9.1.8 ByteVectorType](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.9 SwPackageStateType](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.10 SwPackageInfoType](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.11 SwPackageInfoVectorType](#page-62-1) . . . . . . . . . . . . . . . . . . . 63 [9.1.12 SwClusterStateType](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.13 SwClusterInfoType](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.14 SwClusterInfoVectorType](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [9.1.15 LogLevelType](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.16 LogEntryType](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.1.17 LogVectorType](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.1.18 PackageManagerStatusType](#page-65-2) . . . . . . . . . . . . . . . . . . 66 [9.1.19 ActionType](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.20 ResultType](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.21 GetHistoryType](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.22 GetHistoryVectorType](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.23 CampaignStateType](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.24 SafetyPolicyType](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.2 Service Interfaces](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.2.1 Provided Service Interfaces](#page-68-2) . . . . . . . . . . . . . . . . . . . 69 [9.2.1.1 Package Management](#page-69-0) . . . . . . . . . . . . . . . . . 70 [9.2.1.2 Vehicle Package Management](#page-77-0) . . . . . . . . . . . . 78

Management

[9.2.2 Required Service Interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [9.2.2.1 Vehicle Driver Application](#page-83-1) . . . . . . . . . . . . . . . 84 [9.2.2.2 Vehicle State Manager](#page-85-0) . . . . . . . . . . . . . . . . . 86

[9.3 Application Errors](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.3.1 Application Error Domain](#page-86-1) . . . . . . . . . . . . . . . . . . . . 87 [9.3.1.1 UCMErrorDomain](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [9.3.1.2 VehicleStateManagerErrorDomain](#page-87-0) . . . . . . . . . . 88 [9.3.1.3 VehicleDriverApplicationErrorDomain](#page-88-0) . . . . . . . . . 89

[10 Sequence diagrams](#page-89-0) 90

[A Not applicable requirements](#page-96-0) 97

[B Mentioned Class Tables](#page-97-0) 98

[C Interfaces to other Functional Clusters \(informative\)](#page-103-0) 104

[D Packages distribution within vehicle detailed sequence examples](#page-104-0) 105

[E Security Analysis of Installation and Update](#page-114-0) 115

[F History of Specification Items](#page-117-0) 118

— AUTOSAR CONFIDENTIAL —

[R19-03.](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [F.1.1 Added Traceables in R19-11](#page-117-2) . . . . . . . . . . . . . . . . . . 118

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[F.1 Specification Item History of this document compared to AUTOSAR](#page-117-1)

6 of 122

[E.1 Securing Software Package](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . 115 [E.2 Securing Calls to UCM](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [E.3 Suppressing Call to UCM](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [E.4 Resource Starvation](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [E.5 Zombie Sessions](#page-115-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[D.1 Collect information of present Software Clusters in vehicle](#page-104-1) . . . . . . . 105 [D.2 Action computation](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [D.2.1 Pull package from Backend into vehicle](#page-105-0) . . . . . . . . . . . . 106 [D.2.2 Push package from backend into vehicle](#page-105-1) . . . . . . . . . . . 106 [D.3 Packages transfer from backend into targeted UCM](#page-107-0) . . . . . . . . . . . 108 [D.4 Package processing](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [D.5 Package activation](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [D.6 Package rollback](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [D.7 Campaign reporting](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114

[C.1 Overview](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [C.2 Interfaces Tables](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [C.2.1 UCM update notification](#page-103-3) . . . . . . . . . . . . . . . . . . . . . 104

[10.1 Update process](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2 Data transmission](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.3 Package processing](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.4 Activation](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.5 UCM Master simplified vehicle update](#page-93-0) . . . . . . . . . . . . . . . . . . 95

Management

[F.1.2 Changed Traceables in R19-11](#page-120-0) . . . . . . . . . . . . . . . . . 121 [F.1.3 Deleted Traceables in R19-11](#page-121-0) . . . . . . . . . . . . . . . . . 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

7 of 122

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

8 of 122

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-8-1) Services. Update and Configuration Management has the responsibility of installing, updating and removing software on an [AUTOSAR Adaptive Platform](#page-8-1) in a safe and secure way while not sacrificing the

The Update and Configuration Management functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-8-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1), the Update and Configuration Management is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined

In order to allow flexibility in how Update and Configuration Management is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster Update and Configuration

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

<span id="page-8-15"></span><span id="page-8-13"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration

technical term. And to refer to the correct document.

<span id="page-8-17"></span><span id="page-8-11"></span><span id="page-8-8"></span><span id="page-8-5"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-1"></span>Adaptive Application see [\[1\]](#page-9-3) AUTOSAR Glossary Application see [\[1\]](#page-9-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-9-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-9-3) AUTOSAR Glossary Electronic Control Unit see [\[1\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-9-3) AUTOSAR Glossary Manifest see [\[1\]](#page-9-3) AUTOSAR Glossary Executable see [\[1\]](#page-9-3) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-9-3) AUTOSAR Glossary Machine see [\[1\]](#page-9-3) AUTOSAR Glossary Service see [\[1\]](#page-9-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-9-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-9-3) AUTOSAR Glossary

<span id="page-8-19"></span><span id="page-8-14"></span><span id="page-8-12"></span>Execution Management see [\[2\]](#page-9-4) AUTOSAR Execution Management kRunning see [\[2\]](#page-9-4) AUTOSAR Execution Management

**Table 2.1: Reference to Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-8-10"></span><span id="page-8-9"></span><span id="page-8-7"></span>Software Cluster see [\[1\]](#page-9-3) AUTOSAR Glossary Software Package see [\[1\]](#page-9-3) AUTOSAR Glossary Vehicle Package see [\[1\]](#page-9-3) AUTOSAR Glossary

9 of 122

**Term Description**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the UCM module

<span id="page-8-6"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-8-18"></span>OTA Client OTA Client is an Adaptive Application in communication with Backend Over The Air

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

campaign in a vehicle

<span id="page-8-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

<span id="page-8-16"></span>Backend Backend is a server hosting Software Packages

Management

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-9-6"></span>[4] Specification of State Management

AUTOSAR\_SWS\_Cryptography

<span id="page-9-11"></span>[9] Specification of Manifest

<span id="page-9-13"></span>[11] Specification of Persistency

<span id="page-9-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-9-1)

10 of 122

AUTOSAR\_SWS\_Persistency

<span id="page-9-4"></span>[2] Specification of Execution Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-5"></span>[3] General Specification of Adaptive Platform

AUTOSAR\_SWS\_StateManagement

<span id="page-9-7"></span>[5] Specification of Cryptography for Adaptive Platform

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-9-9"></span>[7] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-12"></span>[10] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_RS\_SecurityManagement

<span id="page-9-10"></span>[8] Requirements on Update and Configuration Management

<span id="page-9-14"></span>[12] Requirements on Security Management for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-9-8"></span>[6] Specification of Communication Management

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

Management

<span id="page-10-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-8-2).

11 of 122

AUTOSAR provides a general specification [\[3\]](#page-9-5) which is also applicable for [UCM](#page-8-2). The specification SWS General shall be considered as additional and required specification

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-11-0"></span>**4 Constraints and assumptions**

which will be introduced in the next release.

be included into vendor specific meta-data.

tween [UCM](#page-8-2) and its user.

release 20-11.

12 of 122

diagnostic flash sequence support.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

[UCM](#page-8-2) is not responsible to initiate the update process. [UCM](#page-8-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a safe state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR Adap](#page-8-1)[tive Platforms](#page-8-1) or [AUTOSAR Classic Platforms](#page-8-3) within the vehicle. Therefore management of software dependencies between different physical or virtual ECU software platforms is currently out of [UCM](#page-8-2)'s scope but will be managed by the [UCM](#page-8-2) Master

The [UCM](#page-8-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-8-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-8-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-8-1). [UCM](#page-8-2) can update [Adaptive Applications](#page-8-4), the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters and the underlying OS. Distinction between different types of updates, such as safety critical updates vs infotainment updates, isn't addressed in this release. Currently such distinction shall

The [UCM](#page-8-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The [UCM](#page-8-2) do not support update of [ECU](#page-8-5)s not supporting ARA::COM or UDS with aligned

This [UCM Master](#page-8-6) specification release scope is limited to update, install or remove of Adaptive platform [Software Clusters](#page-8-7). It is planned to specify any modification of Classic platform (being FOTA or non FOTA compatible) and non-Autosar platform from

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

have to be transferred to [UCM](#page-8-2) by using the provided ara::com interface.

<span id="page-11-1"></span>**4.1 Limitations**

Management

<span id="page-12-0"></span>**5 Dependencies to other functional clusters**

middleware.

Software Package A

SoftwareCluster Executables

Data Manifests

Software Package Manifest

Authentication tag

the restart of the updated software.

13 of 122

<span id="page-12-2"></span>**5.2 UCM service over ara::com**

<span id="page-12-3"></span>**5.3 Interfaces to Adaptive Crypto Interface**

integrity and authenticity and to decrypt confidential update data.

Signed container

The [UCM](#page-8-2) functional cluster expose services to client applications via the ara::com

UCM Client

ara::com

Posix

<span id="page-12-1"></span>**5.1 Interfaces to Adaptive State Management**

**Figure 5.1: [UCM](#page-8-2) dependencies to other Functional Clusters.**

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine State, for example Update State, or by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The application accessing the [UCM](#page-8-2), should make sure that the platform is switched to this

[UCM](#page-8-2) uses State Management interface field parameter FunctionGroupState to monitor

The [UCM](#page-8-2) shall provide a service interface over ara::com using methods and fields.

[UCM](#page-8-2) uses Crypto Interface for [AUTOSAR Adaptive Platform](#page-8-1) [\[5\]](#page-9-7) to verify package

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

state (using interfaces from State Management [\[4\]](#page-9-6)), before starting the update.

Management

AUTOSAR AP R19-11

Dependencies to Functional Clusters

Identity & Access Management

Persistency Crypto API State Management

<span id="page-13-0"></span>**5.4 Interfaces to Identity and Access Management**

14 of 122

Communication Management,[\[6\]](#page-9-8) uses Identity and Access Management [\[7\]](#page-9-9) to validate the authorization of requests made to [UCM](#page-8-2)'s service interface [PackageManagement](#page-69-1).

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

[\[SWS\\_UCM\\_00102\]](#page-27-1) [\[SWS\\_UCM\\_00124\]](#page-27-2)

[\[SWS\\_UCM\\_00001\]](#page-31-2) [\[SWS\\_UCM\\_00017\]](#page-34-0) [\[SWS\\_UCM\\_00073\]](#page-69-2) [\[SWS\\_UCM\\_00099\]](#page-27-3) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00137\]](#page-31-3) [\[SWS\\_UCM\\_00165\]](#page-31-4) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00004\]](#page-40-2) [\[SWS\\_UCM\\_00038\]](#page-61-3) [\[SWS\\_UCM\\_00039\]](#page-62-2) [\[SWS\\_UCM\\_00040\]](#page-62-3) [\[SWS\\_UCM\\_00071\]](#page-59-5) [\[SWS\\_UCM\\_00077\]](#page-63-2) [\[SWS\\_UCM\\_00078\]](#page-63-3) [\[SWS\\_UCM\\_00079\]](#page-64-2) [\[SWS\\_UCM\\_00105\]](#page-42-2) [\[SWS\\_UCM\\_00112\]](#page-26-1) [\[SWS\\_UCM\\_00130\]](#page-26-2) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00174\]](#page-60-3) [\[SWS\\_UCM\\_00175\]](#page-60-4) [\[SWS\\_UCM\\_00176\]](#page-60-5) [\[SWS\\_UCM\\_00177\]](#page-61-4) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1) [\[SWS\\_UCM\\_01114\]](#page-68-3)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-26-3)

[\[SWS\\_UCM\\_00017\]](#page-34-0) [\[SWS\\_UCM\\_00165\]](#page-31-4)

[\[SWS\\_UCM\\_00001\]](#page-31-2) [\[SWS\\_UCM\\_00137\]](#page-31-3) [\[SWS\\_UCM\\_00165\]](#page-31-4)

[\[SWS\\_UCM\\_00001\]](#page-31-2) [\[SWS\\_UCM\\_00137\]](#page-31-3)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-3"></span>**[RS\_SM\_00001]** State Management shall

<span id="page-14-1"></span>**[RS\_UCM\_00002]** [UCM](#page-8-2) shall support reporting

<span id="page-14-4"></span>**[RS\_UCM\_00003]** [UCM](#page-8-2) shall support updating

Platform

<span id="page-14-5"></span>**[RS\_UCM\_00004]** [UCM](#page-8-2) shall support uninstalling

<span id="page-14-6"></span>**[RS\_UCM\_00005]** [UCM](#page-8-2) shall make sure that

15 of 122

[Platform](#page-8-1)

<span id="page-14-2"></span>**[RS\_UCM\_00001]** [UCM](#page-8-2) shall support installing new

The following tables reference the requirements specified in [\[8\]](#page-9-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

coordinate and control multiple sets of [Applications](#page-8-8).

**Requirement Description Satisfied by**

software on [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

version information for an [AUTOSAR Adaptive](#page-8-1)

installed software on Adaptive

software on [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

persistent data owned by uninstalled software is deleted

— AUTOSAR CONFIDENTIAL —

Management

[\[SWS\\_UCM\\_00028\]](#page-29-0) [\[SWS\\_UCM\\_00038\]](#page-61-3) [\[SWS\\_UCM\\_00039\]](#page-62-2) [\[SWS\\_UCM\\_00040\]](#page-62-3) [\[SWS\\_UCM\\_00077\]](#page-63-2) [\[SWS\\_UCM\\_00078\]](#page-63-3) [\[SWS\\_UCM\\_00079\]](#page-64-2) [\[SWS\\_UCM\\_00136\]](#page-86-3)

[\[SWS\\_UCM\\_00026\]](#page-37-2) [\[SWS\\_UCM\\_00027\]](#page-37-3) [\[SWS\\_UCM\\_00120\]](#page-26-4) [\[SWS\\_UCM\\_00128\]](#page-26-5) [\[SWS\\_UCM\\_00136\]](#page-86-3) [\[SWS\\_UCM\\_00161\]](#page-32-0)

[\[SWS\\_UCM\\_00005\]](#page-38-2) [\[SWS\\_UCM\\_00024\]](#page-32-1) [\[SWS\\_UCM\\_00096\]](#page-39-3) [\[SWS\\_UCM\\_00107\]](#page-37-4) [\[SWS\\_UCM\\_00110\]](#page-38-3) [\[SWS\\_UCM\\_00111\]](#page-36-0) [\[SWS\\_UCM\\_00113\]](#page-26-6) [\[SWS\\_UCM\\_00126\]](#page-36-1) [\[SWS\\_UCM\\_00127\]](#page-36-2) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00142\]](#page-38-4) [\[SWS\\_UCM\\_00146\]](#page-36-3) [\[SWS\\_UCM\\_00155\]](#page-36-4) [\[SWS\\_UCM\\_00162\]](#page-36-5) [\[SWS\\_UCM\\_00163\]](#page-36-6) [\[SWS\\_UCM\\_00164\]](#page-36-7) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00038\]](#page-61-3) [\[SWS\\_UCM\\_00039\]](#page-62-2) [\[SWS\\_UCM\\_00040\]](#page-62-3) [\[SWS\\_UCM\\_00069\]](#page-30-0) [\[SWS\\_UCM\\_00077\]](#page-63-2) [\[SWS\\_UCM\\_00078\]](#page-63-3) [\[SWS\\_UCM\\_00079\]](#page-64-2) [\[SWS\\_UCM\\_00105\]](#page-42-2) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-26-3)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

[Package](#page-8-9) authenticity and integrity using strong cryptographic techniques

dependencies are fulfilled

mechanism in case of failed

<span id="page-15-3"></span>**[RS\_UCM\_00006]** [UCM](#page-8-2) shall verify [Software](#page-8-9)

<span id="page-15-2"></span>**[RS\_UCM\_00007]** [UCM](#page-8-2) shall check that software

<span id="page-15-1"></span>**[RS\_UCM\_00008]** [UCM](#page-8-2) shall support a recovery

<span id="page-15-0"></span>**[RS\_UCM\_00010]** [UCM](#page-8-2) shall support reporting of

16 of 122

[Software Packages](#page-8-9) downloaded for [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

— AUTOSAR CONFIDENTIAL —

update process

Management

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-26-3)

[\[SWS\\_UCM\\_00029\]](#page-32-2) [\[SWS\\_UCM\\_00038\]](#page-61-3) [\[SWS\\_UCM\\_00039\]](#page-62-2) [\[SWS\\_UCM\\_00040\]](#page-62-3) [\[SWS\\_UCM\\_00077\]](#page-63-2) [\[SWS\\_UCM\\_00078\]](#page-63-3) [\[SWS\\_UCM\\_00079\]](#page-64-2) [\[SWS\\_UCM\\_00104\]](#page-32-3) [\[SWS\\_UCM\\_00136\]](#page-86-3)

[\[SWS\\_UCM\\_00007\]](#page-28-1) [\[SWS\\_UCM\\_00008\]](#page-29-1) [\[SWS\\_UCM\\_00010\]](#page-29-2) [\[SWS\\_UCM\\_00087\]](#page-29-3) [\[SWS\\_UCM\\_00088\]](#page-29-4) [\[SWS\\_UCM\\_00091\]](#page-30-1) [\[SWS\\_UCM\\_00092\]](#page-29-5) [\[SWS\\_UCM\\_00098\]](#page-29-6) [\[SWS\\_UCM\\_00136\]](#page-86-3) [\[SWS\\_UCM\\_00140\]](#page-29-7) [\[SWS\\_UCM\\_00145\]](#page-29-8) [\[SWS\\_UCM\\_00156\]](#page-29-9)

[\[SWS\\_UCM\\_00136\]](#page-86-3)

[\[SWS\\_UCM\\_00020\]](#page-39-4) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00011\]](#page-26-7) [\[SWS\\_UCM\\_00113\]](#page-26-6)

[\[SWS\\_UCM\\_00021\]](#page-30-2) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[\[SWS\\_UCM\\_00030\]](#page-40-3) [\[SWS\\_UCM\\_00038\]](#page-61-3) [\[SWS\\_UCM\\_00039\]](#page-62-2) [\[SWS\\_UCM\\_00040\]](#page-62-3) [\[SWS\\_UCM\\_00077\]](#page-63-2) [\[SWS\\_UCM\\_00078\]](#page-63-3) [\[SWS\\_UCM\\_00079\]](#page-64-2) [\[SWS\\_UCM\\_00105\]](#page-42-2) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

**Requirement Description Satisfied by**

of transferred [Software](#page-8-9)

enough resources to receive,

process and store the [Software Package](#page-8-9) and

amount of data has been transferred for the [Software](#page-8-9)

processing has finished

updating the persistent data storage for an Adaptive

application has been installed,

— AUTOSAR CONFIDENTIAL —

updated or uninstalled

data after [Software Package](#page-8-9)

associated data

software versions which have been installed and will be

activated when new versions are

<span id="page-16-0"></span>**[RS\_UCM\_00011]** [UCM](#page-8-2) shall support reporting

activated

<span id="page-16-4"></span>**[RS\_UCM\_00012]** [UCM](#page-8-2) shall check the consistency

[Package](#page-8-9)

<span id="page-16-2"></span>**[RS\_UCM\_00013]** [UCM](#page-8-2) shall check that it has

<span id="page-16-6"></span>**[RS\_UCM\_00014]** [UCM](#page-8-2) shall check that correct

[Package](#page-8-9)

<span id="page-16-5"></span>**[RS\_UCM\_00015]** [UCM](#page-8-2) shall remove all unneeded

<span id="page-16-1"></span>**[RS\_UCM\_00017]** [UCM](#page-8-2) shall support installing and

Application

<span id="page-16-3"></span>**[RS\_UCM\_00018]** [UCM](#page-8-2) shall announce when an

17 of 122

Management

[\[SWS\\_UCM\\_00007\]](#page-28-1) [\[SWS\\_UCM\\_00008\]](#page-29-1) [\[SWS\\_UCM\\_00010\]](#page-29-2) [\[SWS\\_UCM\\_00031\]](#page-59-6) [\[SWS\\_UCM\\_00075\]](#page-30-3) [\[SWS\\_UCM\\_00087\]](#page-29-3) [\[SWS\\_UCM\\_00088\]](#page-29-4) [\[SWS\\_UCM\\_00091\]](#page-30-1) [\[SWS\\_UCM\\_00092\]](#page-29-5) [\[SWS\\_UCM\\_00093\]](#page-30-4) [\[SWS\\_UCM\\_00098\]](#page-29-6) [\[SWS\\_UCM\\_00140\]](#page-29-7) [\[SWS\\_UCM\\_00141\]](#page-30-5) [\[SWS\\_UCM\\_00145\]](#page-29-8) [\[SWS\\_UCM\\_00148\]](#page-30-6) [\[SWS\\_UCM\\_00156\]](#page-29-9)

[\[SWS\\_UCM\\_00003\]](#page-32-4) [\[SWS\\_UCM\\_00167\]](#page-31-5)

[\[SWS\\_UCM\\_00022\]](#page-37-5) [\[SWS\\_UCM\\_00025\]](#page-37-6) [\[SWS\\_UCM\\_00094\]](#page-38-5) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00041\]](#page-64-3) [\[SWS\\_UCM\\_00042\]](#page-65-3) [\[SWS\\_UCM\\_00043\]](#page-65-4) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00143\]](#page-40-4) [\[SWS\\_UCM\\_00170\]](#page-40-5) [\[SWS\\_UCM\\_00171\]](#page-40-6) [\[SWS\\_UCM\\_00172\]](#page-40-7) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00018\]](#page-32-5) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

transfers multiple [Software](#page-8-9)

an update or install operation

update or installation process

read progress of the update

— AUTOSAR CONFIDENTIAL —

activation of installed or updated

<span id="page-17-0"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

[Packages](#page-8-9)

<span id="page-17-1"></span>**[RS\_UCM\_00020]** [UCM](#page-8-2) shall support cancellation of

packages

<span id="page-17-4"></span>**[RS\_UCM\_00022]** [UCM](#page-8-2) shall support logging of the

<span id="page-17-2"></span>**[RS\_UCM\_00023]** [UCM](#page-8-2) shall provide an interface to

18 of 122

<span id="page-17-3"></span>**[RS\_UCM\_00021]** [UCM](#page-8-2) shall support atomic

Management

[\[SWS\\_UCM\\_00019\]](#page-33-1) [\[SWS\\_UCM\\_00044\]](#page-65-5) [\[SWS\\_UCM\\_00080\]](#page-33-2) [\[SWS\\_UCM\\_00081\]](#page-34-1) [\[SWS\\_UCM\\_00082\]](#page-34-2) [\[SWS\\_UCM\\_00083\]](#page-34-3) [\[SWS\\_UCM\\_00084\]](#page-34-4) [\[SWS\\_UCM\\_00085\]](#page-35-0) [\[SWS\\_UCM\\_00086\]](#page-33-3) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00147\]](#page-34-5) [\[SWS\\_UCM\\_00149\]](#page-34-6) [\[SWS\\_UCM\\_00150\]](#page-34-7) [\[SWS\\_UCM\\_00151\]](#page-34-8) [\[SWS\\_UCM\\_00152\]](#page-34-9) [\[SWS\\_UCM\\_00153\]](#page-35-1) [\[SWS\\_UCM\\_00154\]](#page-35-2) [\[SWS\\_UCM\\_00166\]](#page-31-6) [\[SWS\\_UCM\\_00168\]](#page-31-7) [\[SWS\\_UCM\\_00169\]](#page-31-8) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00007\]](#page-28-1) [\[SWS\\_UCM\\_00008\]](#page-29-1) [\[SWS\\_UCM\\_00010\]](#page-29-2) [\[SWS\\_UCM\\_00031\]](#page-59-6) [\[SWS\\_UCM\\_00032\]](#page-61-5) [\[SWS\\_UCM\\_00087\]](#page-29-3) [\[SWS\\_UCM\\_00088\]](#page-29-4) [\[SWS\\_UCM\\_00091\]](#page-30-1) [\[SWS\\_UCM\\_00092\]](#page-29-5) [\[SWS\\_UCM\\_00098\]](#page-29-6) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00140\]](#page-29-7) [\[SWS\\_UCM\\_00145\]](#page-29-8) [\[SWS\\_UCM\\_00156\]](#page-29-9) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1)

[\[SWS\\_UCM\\_00017\]](#page-34-0) [\[SWS\\_UCM\\_00044\]](#page-65-5) [\[SWS\\_UCM\\_00122\]](#page-24-1)

[\[SWS\\_UCM\\_00157\]](#page-39-5) [\[SWS\\_UCM\\_00158\]](#page-39-6)

[\[SWS\\_UCM\\_00100\]](#page-27-4)

[\[SWS\\_UCM\\_00101\]](#page-27-5)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

read the state of [UCM](#page-8-2)

<span id="page-18-4"></span>**[RS\_UCM\_00024]** [UCM](#page-8-2) shall provide an interface to

<span id="page-18-3"></span>**[RS\_UCM\_00025]** [UCM](#page-8-2) shall support efficient

streaming of [Software](#page-8-9)

[Package](#page-8-9) data

<span id="page-18-0"></span>**[RS\_UCM\_00026]** [UCM](#page-8-2) shall process installation of

interruption.

<span id="page-18-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-18-5"></span>**[RS\_UCM\_00027]** [UCM](#page-8-2) shall be able to safely

<span id="page-18-1"></span>**[RS\_UCM\_00028]** [UCM](#page-8-2) shall support updating

19 of 122

new [Software Packages](#page-8-9), updates and removal of existing Software Packages sequentially

recover from unexpected

underlying Operating System

— AUTOSAR CONFIDENTIAL —

Functional Clusters

Management

[\[SWS\\_UCM\\_00096\]](#page-39-3) [\[SWS\\_UCM\\_00107\]](#page-37-4) [\[SWS\\_UCM\\_00108\]](#page-37-7) [\[SWS\\_UCM\\_00111\]](#page-36-0) [\[SWS\\_UCM\\_00126\]](#page-36-1) [\[SWS\\_UCM\\_00127\]](#page-36-2) [\[SWS\\_UCM\\_00146\]](#page-36-3) [\[SWS\\_UCM\\_00155\]](#page-36-4) [\[SWS\\_UCM\\_00162\]](#page-36-5) [\[SWS\\_UCM\\_00163\]](#page-36-6) [\[SWS\\_UCM\\_00164\]](#page-36-7)

[\[SWS\\_UCM\\_00103\]](#page-41-2)

[\[SWS\\_UCM\\_00115\]](#page-40-8) [\[SWS\\_UCM\\_00131\]](#page-69-3) [\[SWS\\_UCM\\_00132\]](#page-66-2) [\[SWS\\_UCM\\_00133\]](#page-66-3) [\[SWS\\_UCM\\_00134\]](#page-67-3) [\[SWS\\_UCM\\_00135\]](#page-67-4) [\[SWS\\_UCM\\_00160\]](#page-40-9) [\[SWS\\_UCM\\_00181\]](#page-77-1) [\[SWS\\_UCM\\_00182\]](#page-84-0) [\[SWS\\_UCM\\_00183\]](#page-85-1) [\[SWS\\_UCM\\_01177\]](#page-67-5)

[\[SWS\\_UCM\\_01101\]](#page-46-2) [\[SWS\\_UCM\\_01102\]](#page-46-3) [\[SWS\\_UCM\\_01103\]](#page-46-4) [\[SWS\\_UCM\\_01218\]](#page-51-1) [\[SWS\\_UCM\\_01304\]](#page-57-1)

[\[SWS\\_UCM\\_01247\]](#page-55-1) [\[SWS\\_UCM\\_01248\]](#page-55-2)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

updated software during

arbitrary previous version of an Adaptive Application or the

reporting version information of

[UCM Master](#page-8-6)'s action history

— AUTOSAR CONFIDENTIAL —

a complete vehicle

return [UCM](#page-8-2)'s action history

<span id="page-19-0"></span>**[RS\_UCM\_00030]** [UCM](#page-8-2) shall be able to verify the

activation

<span id="page-19-2"></span>**[RS\_UCM\_00031]** [UCM](#page-8-2) shall prevent installation of

<span id="page-19-1"></span>**[RS\_UCM\_00032]** [UCM](#page-8-2) shall provide an interface to

<span id="page-19-3"></span>**[RS\_UCM\_00033]** [UCM Master](#page-8-6) shall support

<span id="page-19-4"></span>**[RS\_UCM\_00034]** [UCM Master](#page-8-6) shall record all

20 of 122

Adaptive Platform

Management

[\[SWS\\_UCM\\_00178\]](#page-77-2) [\[SWS\\_UCM\\_00210\]](#page-50-1) [\[SWS\\_UCM\\_01006\]](#page-45-2) [\[SWS\\_UCM\\_01007\]](#page-45-3) [\[SWS\\_UCM\\_01008\]](#page-45-4) [\[SWS\\_UCM\\_01009\]](#page-45-5) [\[SWS\\_UCM\\_01010\]](#page-46-5) [\[SWS\\_UCM\\_01106\]](#page-47-2) [\[SWS\\_UCM\\_01111\]](#page-48-0) [\[SWS\\_UCM\\_01204\]](#page-50-2) [\[SWS\\_UCM\\_01205\]](#page-50-3) [\[SWS\\_UCM\\_01206\]](#page-50-4) [\[SWS\\_UCM\\_01207\]](#page-50-5) [\[SWS\\_UCM\\_01208\]](#page-50-6) [\[SWS\\_UCM\\_01209\]](#page-50-7) [\[SWS\\_UCM\\_01211\]](#page-50-8) [\[SWS\\_UCM\\_01212\]](#page-50-9) [\[SWS\\_UCM\\_01213\]](#page-51-2) [\[SWS\\_UCM\\_01214\]](#page-51-3) [\[SWS\\_UCM\\_01215\]](#page-51-4) [\[SWS\\_UCM\\_01216\]](#page-51-5) [\[SWS\\_UCM\\_01217\]](#page-51-6) [\[SWS\\_UCM\\_01218\]](#page-51-1) [\[SWS\\_UCM\\_01219\]](#page-51-7) [\[SWS\\_UCM\\_01220\]](#page-51-8) [\[SWS\\_UCM\\_01221\]](#page-51-9) [\[SWS\\_UCM\\_01222\]](#page-52-0) [\[SWS\\_UCM\\_01223\]](#page-52-1) [\[SWS\\_UCM\\_01224\]](#page-52-2) [\[SWS\\_UCM\\_01225\]](#page-52-3) [\[SWS\\_UCM\\_01226\]](#page-52-4) [\[SWS\\_UCM\\_01227\]](#page-52-5) [\[SWS\\_UCM\\_01228\]](#page-52-6) [\[SWS\\_UCM\\_01229\]](#page-52-7) [\[SWS\\_UCM\\_01230\]](#page-53-0) [\[SWS\\_UCM\\_01231\]](#page-53-1) [\[SWS\\_UCM\\_01232\]](#page-53-2) [\[SWS\\_UCM\\_01233\]](#page-53-3) [\[SWS\\_UCM\\_01234\]](#page-53-4) [\[SWS\\_UCM\\_01235\]](#page-53-5) [\[SWS\\_UCM\\_01236\]](#page-53-6) [\[SWS\\_UCM\\_01237\]](#page-54-0) [\[SWS\\_UCM\\_01238\]](#page-54-1) [\[SWS\\_UCM\\_01239\]](#page-54-2) [\[SWS\\_UCM\\_01240\]](#page-54-3) [\[SWS\\_UCM\\_01241\]](#page-54-4) [\[SWS\\_UCM\\_01242\]](#page-54-5) [\[SWS\\_UCM\\_01243\]](#page-54-6) [\[SWS\\_UCM\\_01244\]](#page-54-7) [\[SWS\\_UCM\\_01245\]](#page-55-3) [\[SWS\\_UCM\\_01246\]](#page-55-4) [\[SWS\\_UCM\\_01303\]](#page-57-2)

**Requirement Description Satisfied by**

[Control Unit](#page-8-5)s

software update in a vehicle across multiple [Electronic](#page-8-5)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-20-0"></span>**[RS\_UCM\_00035]** [UCM Master](#page-8-6) shall coordinate

21 of 122

Management

[\[SWS\\_UCM\\_00009\]](#page-45-6) [\[SWS\\_UCM\\_00173\]](#page-59-7) [\[SWS\\_UCM\\_01002\]](#page-44-1) [\[SWS\\_UCM\\_01005\]](#page-45-7) [\[SWS\\_UCM\\_01007\]](#page-45-3) [\[SWS\\_UCM\\_01008\]](#page-45-4) [\[SWS\\_UCM\\_01009\]](#page-45-5) [\[SWS\\_UCM\\_01010\]](#page-46-5)

[\[SWS\\_UCM\\_00179\]](#page-85-2) [\[SWS\\_UCM\\_01004\]](#page-44-2) [\[SWS\\_UCM\\_01106\]](#page-47-2) [\[SWS\\_UCM\\_01108\]](#page-47-3) [\[SWS\\_UCM\\_01109\]](#page-48-1) [\[SWS\\_UCM\\_01110\]](#page-48-2) [\[SWS\\_UCM\\_01111\]](#page-48-0) [\[SWS\\_UCM\\_01112\]](#page-48-3) [\[SWS\\_UCM\\_01113\]](#page-48-4) [\[SWS\\_UCM\\_01115\]](#page-87-1) [\[SWS\\_UCM\\_01222\]](#page-52-0) [\[SWS\\_UCM\\_01223\]](#page-52-1) [\[SWS\\_UCM\\_01224\]](#page-52-2) [\[SWS\\_UCM\\_01226\]](#page-52-4) [\[SWS\\_UCM\\_01228\]](#page-52-6) [\[SWS\\_UCM\\_01229\]](#page-52-7) [\[SWS\\_UCM\\_01230\]](#page-53-0) [\[SWS\\_UCM\\_01231\]](#page-53-1) [\[SWS\\_UCM\\_01234\]](#page-53-4) [\[SWS\\_UCM\\_01235\]](#page-53-5) [\[SWS\\_UCM\\_01237\]](#page-54-0) [\[SWS\\_UCM\\_01238\]](#page-54-1) [\[SWS\\_UCM\\_01240\]](#page-54-3) [\[SWS\\_UCM\\_01244\]](#page-54-7) [\[SWS\\_UCM\\_01245\]](#page-55-3) [\[SWS\\_UCM\\_01246\]](#page-55-4)

[\[SWS\\_UCM\\_00180\]](#page-83-2) [\[SWS\\_UCM\\_01105\]](#page-47-4) [\[SWS\\_UCM\\_01107\]](#page-47-5) [\[SWS\\_UCM\\_01116\]](#page-88-1) [\[SWS\\_UCM\\_01206\]](#page-50-4) [\[SWS\\_UCM\\_01208\]](#page-50-6) [\[SWS\\_UCM\\_01211\]](#page-50-8) [\[SWS\\_UCM\\_01222\]](#page-52-0) [\[SWS\\_UCM\\_01223\]](#page-52-1) [\[SWS\\_UCM\\_01224\]](#page-52-2) [\[SWS\\_UCM\\_01228\]](#page-52-6) [\[SWS\\_UCM\\_01230\]](#page-53-0) [\[SWS\\_UCM\\_01231\]](#page-53-1) [\[SWS\\_UCM\\_01234\]](#page-53-4) [\[SWS\\_UCM\\_01235\]](#page-53-5) [\[SWS\\_UCM\\_01237\]](#page-54-0)

[\[SWS\\_UCM\\_01001\]](#page-44-3) [\[SWS\\_UCM\\_01221\]](#page-51-9) [\[SWS\\_UCM\\_01301\]](#page-57-3) [\[SWS\\_UCM\\_01302\]](#page-57-4)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

interacting with [UCM](#page-8-2) subordinates

communication services for

safe to perform any modification

<span id="page-21-1"></span>**[RS\_UCM\_00036]** [UCM Master](#page-8-6) shall use platform

<span id="page-21-2"></span>**[RS\_UCM\_00037]** [UCM Master](#page-8-6) shall ensure it is

<span id="page-21-3"></span>**[RS\_UCM\_00038]** [UCM Master](#page-8-6) shall interact with driver

<span id="page-21-0"></span>**[RS\_UCM\_00039]** [UCM Master](#page-8-6) shall prevent

22 of 122

processing of compromised [Vehicle Packages](#page-8-10)

— AUTOSAR CONFIDENTIAL —

to the vehicle

Management

[\[SWS\\_UCM\\_01203\]](#page-49-1) [\[SWS\\_UCM\\_01205\]](#page-50-3)

[\[SWS\\_UCM\\_00179\]](#page-85-2) [\[SWS\\_UCM\\_00180\]](#page-83-2) [\[SWS\\_UCM\\_00210\]](#page-50-1) [\[SWS\\_UCM\\_01001\]](#page-44-3) [\[SWS\\_UCM\\_01003\]](#page-44-4) [\[SWS\\_UCM\\_01006\]](#page-45-2) [\[SWS\\_UCM\\_01115\]](#page-87-1) [\[SWS\\_UCM\\_01116\]](#page-88-1) [\[SWS\\_UCM\\_01201\]](#page-49-2) [\[SWS\\_UCM\\_01207\]](#page-50-5) [\[SWS\\_UCM\\_01209\]](#page-50-7) [\[SWS\\_UCM\\_01212\]](#page-50-9) [\[SWS\\_UCM\\_01228\]](#page-52-6) [\[SWS\\_UCM\\_01230\]](#page-53-0) [\[SWS\\_UCM\\_01301\]](#page-57-3) [\[SWS\\_UCM\\_01302\]](#page-57-4) [\[SWS\\_UCM\\_01303\]](#page-57-2)

**Requirement Description Satisfied by**

software update campaign according to the [Vehicle](#page-8-10) [Package](#page-8-10)'s [Manifest](#page-8-11)

update campaign

interface to read the state of an

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-22-1"></span>**[RS\_UCM\_00042]** [UCM Master](#page-8-6) shall provide an

<span id="page-22-0"></span>**[RS\_UCM\_00043]** [UCM Master](#page-8-6) shall orchestrate a

23 of 122

Management

<span id="page-23-0"></span>**7 Functional specification**

One of the declared goals of [AUTOSAR Adaptive Platform](#page-8-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-8-1), [UCM](#page-8-2) is responsible to perform software

The [UCM](#page-8-2) [Functional Cluster](#page-8-12) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-8-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-8-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-8-1), but

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-8-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-8-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-8-1) and how package processing is controlled. In

As shown in Figure [7.1,](#page-24-2) wether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-8-2). The UCM Client abstracts the use case from the [UCM](#page-8-2) and forwards the data stream and sequence control commands to the [UCM](#page-8-2). Later in this document the term UCM Client is used to cover both roles:

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

modifications on the machine and to retain consistency of the whole system.

<span id="page-23-1"></span>**7.1 UCM**

<span id="page-23-2"></span>**7.1.1 Technical Overview**

also remote clients are possible.

particular [UCM](#page-8-2) does not expose diagnostic services.

Diagnostic Application and OTA Client.

24 of 122

Management

**Vehicle**

«device» **Adaptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**Diagnostic Application / OTA Client**

The [UCM](#page-8-2) update sequence consists three different phases:

of the [UCM](#page-8-2). For further information see chapter [7.1.2.](#page-28-0)

«ServiceProvider» **UCM**

<span id="page-24-0"></span>**7.1.1.1 Software Package Management**

further information see chapter [7.1.4.](#page-31-1)

chapter [7.1.6](#page-37-0)

25 of 122

**7.1.1.1.1 Software Package**

**Diagnostic** DoIP socket

«optional»

«optional»

**Manager (DM)**

<span id="page-24-2"></span>**Figure 7.1: Architecture overview for diagnostic use case**

• [Software Package](#page-8-9) transfer: A phase in which, one or several [Software](#page-8-9) [Packages](#page-8-9) are transferred from the [UCM](#page-8-2)'s Client Application to the internal buffer

• [Software Package](#page-8-9) processing: A phase in which the [UCM](#page-8-2) performs the operation (kInstall, kUpdate, kRemove) on the relevant [SoftwareCluster](#page-99-0). For

• Activation: A phase in which the [UCM](#page-8-2) checks the dependencies of the [Soft](#page-99-0)[wareCluster](#page-99-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-99-0)s can be executed properly (via State Management [\[4\]](#page-9-6)) prior to finishing the update. For further information see

<span id="page-24-1"></span>**[SWS\_UCM\_00122] [Software Package](#page-8-9) utilization** dThe unit for deployment that the [UCM](#page-8-2) shall take as input is called [Software Package](#page-8-9), see [\[1\]](#page-9-3). Each [Software](#page-8-9)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-9) shall address a single [SoftwareCluster](#page-99-0).c*[\(RS\\_UCM\\_00026\)](#page-18-0)*

Management

AUTOSAR AP R19-11

**Server**

Cloud

**Diagnostic Client**

• 'Sub'-[SoftwareCluster](#page-99-0) : It is a [SoftwareCluster](#page-99-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-99-0) : It is a [SoftwareCluster](#page-99-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-99-0)s, which thus

The two roles are expressed by reserved values of the attribute [SoftwareCluster](#page-99-0)[.](#page-98-0)

A [Software Package](#page-8-9) has to be modelled as a so-called [SoftwareCluster](#page-99-0) which describes the content of a [Software Package](#page-8-9) that has to be uploaded to the

The term [Software Package](#page-8-9) is used for the "physical", uploadable [Software](#page-8-9) [Package](#page-8-9) that is processed by [UCM](#page-8-2) whereas the term [SoftwareCluster](#page-99-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-99-0) is define by references to all required model elements. The [SoftwareCluster](#page-99-0) and the related model elements define the content of the manifest that is part of the [Software](#page-8-9) [Package](#page-8-9). The [Software Package](#page-8-9) format and the update scope are described in

Each [Software Package](#page-8-9) addresses a single [SoftwareCluster](#page-99-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-99-0)

Software Package A

SoftwareCluster Executables

Data

Manifests

Software Package Manifest

<span id="page-25-0"></span>Authentication tag

**Figure 7.2: [Software Package](#page-8-9) content description**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Signed container

address, containing processes, executables and further elements

A [SoftwareCluster](#page-99-0) can act in two roles:

[AUTOSAR Adaptive Platform](#page-8-1), see [\[9\]](#page-9-11).

**7.1.1.1.2 Content of a Software Package**

[ter](#page-99-0)) as example sketched in Figure [7.2.](#page-25-0)

chapter "Content of a [Software Package](#page-8-9)" as well as in [\[10\]](#page-9-12).

form a logical group.

[category](#page-98-0).

26 of 122

Management

A single [Software Package](#page-8-9) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-8-4), kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive](#page-8-1) [Platform](#page-8-1). An exemplary implementation of the adaptive workflow with [Software](#page-8-9)

<span id="page-26-1"></span>**[SWS\_UCM\_00112]**{DRAFT} **[Software Cluster](#page-8-7) and version** d[SoftwareClus](#page-99-0)[ter](#page-99-0)'s manifest shall include a name and a version following semantic versioning 2.0.0 (https://semver.org/). A time stamp shall be trailing the Major.Minor.Patch version.c

**[SWS\_UCM\_CONSTR\_00001]** dIf any content of [SoftwareCluster](#page-99-0) is modified by a [Software Package](#page-8-9), for instance an executable or persistent data, then the version number of [SoftwareCluster](#page-99-0) indicated in the [Software Package](#page-8-9) shall be higher.c

<span id="page-26-2"></span>**[SWS\_UCM\_00130] [Software Cluster](#page-8-7) and version error** dIf [SoftwareClus](#page-99-0)[ter](#page-99-0)'s manifest does not contain any version as specified in [\[SWS\\_UCM\\_00112\]](#page-26-1), [UCM](#page-8-2)

<span id="page-26-7"></span>**[SWS\_UCM\_00011]**{DRAFT} **Updating persisted data** dThe [UCM](#page-8-2) shall be able to create, update or remove any persistency data that is contained in the [Soft-](#page-99-0)

<span id="page-26-6"></span>Further details on the persistent data can be found in Persistency Specification [\[11\]](#page-9-13).

**[SWS\_UCM\_00113]**{DRAFT} **Rollback of persisted data** dThe [UCM](#page-8-2) shall be able to rollback changes done to persistent data during update process.c*[\(RS\\_UCM\\_00017,](#page-16-1)*

Both 'Sub' and 'Root' [SoftwareCluster](#page-99-0) can have execution dependencies toward

<span id="page-26-4"></span>**[SWS\_UCM\_00120]**{DRAFT} **Runtime dependencies check** d[UCM](#page-8-2) shall check runtime dependencies before the activation of the new software version. This action is

The rationale is, if [UCM](#page-8-2) has to process several [Software Packages](#page-8-9), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-8-9)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Dependencies are described in the [SoftwareCluster](#page-99-0) metamodel, see [\[9\]](#page-9-11).

done in the context of [Activate](#page-75-0).c*[\(RS\\_UCM\\_00007\)](#page-15-2)*

<span id="page-26-5"></span>process but must be fulfilled before changes can be activated.

shall raise the [ApplicationError](#page-8-13) [InvalidManifest](#page-87-2).c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

[Packages](#page-8-9) can be seen in chapter Methodology and Manifest in [\[10\]](#page-9-12).

*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011\)](#page-16-0)*

**7.1.1.1.3 Applications Persisted Data**

[wareCluster](#page-99-0).c*[\(RS\\_UCM\\_00017\)](#page-16-1)*

<span id="page-26-0"></span>**7.1.1.2 Runtime dependencies**

other [SoftwareCluster](#page-99-0)s.

*[RS\\_UCM\\_00008\)](#page-15-1)*

27 of 122

<span id="page-26-3"></span>*[\(RS\\_UCM\\_00002\)](#page-14-1)*

Management

**[SWS\_UCM\_00128]**{DRAFT} dIf dependency check fails, [UCM](#page-8-2) shall raise the [Appli](#page-8-13)[cationError](#page-8-13) [MissingDependencies](#page-87-3) and change its state from kActivating to

[Software Package](#page-8-9) processed by [UCM](#page-8-2) can contain [Adaptive Applications](#page-8-4), updates to [AUTOSAR Adaptive Platform](#page-8-1) itself or to the underlying OS. Update type

<span id="page-27-3"></span>**[SWS\_UCM\_00099]**{DRAFT} **Update of [Adaptive Application](#page-8-4)** d[UCM](#page-8-2) shall be

<span id="page-27-4"></span>**[SWS\_UCM\_00100]**{DRAFT} **Update of Functional Clusters** d[UCM](#page-8-2) shall be able to update all Functional Clusters, including [UCM](#page-8-2) itself.c*[\(RS\\_UCM\\_00028\)](#page-18-1)*

<span id="page-27-5"></span>**[SWS\_UCM\_00101]**{DRAFT} **Update of Host** d[UCM](#page-8-2) shall be able to update the un-

Definition of a safe state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into an **update** state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block using

<span id="page-27-1"></span>**[SWS\_UCM\_00102]**{DRAFT} **Update state** dFor the updates of processes associated with Machine State Function Group, [UCM](#page-8-2) shall check that system is set to

In **update** state only the applications required for the Update process are executed. This way system is more robust, more resources are free and user is blocked from

It is the responsibility of the UCM Client to request the transition to **update** state, using

**[SWS\_UCM\_00124]**{DRAFT} **Verify State** dAs minimal check [UCM](#page-8-2) shall check that processed [Software Package](#page-8-9) is able to reach [kRunning](#page-8-14) state. For checking if the updated software can reach the [kRunning](#page-8-14) state, the machine or the related Function Group (depending on what is updated) shall be set into **verify** state.c*[\(RS\\_SM\\_-](#page-14-3)*

After the Dependency Check has been performed successfully, kVerifying state is set (see chapter [7.1.5](#page-33-0) for more details). In this state, it is the responsibility of the UCM Client to request the transition to **verify** state, using suitable interfaces of Adaptive State Management [\[4\]](#page-9-6). Then, State Management [\[4\]](#page-9-6) will return a successful state change only if all the relevant processes have reached the [kRunning](#page-8-14) state. This gives a chance to perform a Rollback if some processes fails to reach the [kRunning](#page-8-14) state.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

derlying OS hosting the [AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00029\)](#page-18-2)*

kReady.c*[\(RS\\_UCM\\_00007\)](#page-15-2)*

**update** state.c*[\(RS\\_SM\\_00001\)](#page-14-3)*

*[00001\)](#page-14-3)*

28 of 122

<span id="page-27-0"></span>**7.1.1.3 Update scope and state management**

depends on the content of the [Software Package](#page-8-9).

able to update [Adaptive Applications](#page-8-4)c*[\(RS\\_UCM\\_00001\)](#page-14-2)*

functionality which might be interrupted by the update sequence.

using applications, of which failure could cause safety risk to the user.

<span id="page-27-2"></span>suitable interfaces of Adaptive State Management [\[4\]](#page-9-6).

Management

Update of some components require a Machine reset to be performed. These components should be configured to be part of Machine State function group, as the update sequence of Machine State function group includes a Machine reset. Execution Manager, State Manager, Communication Manager and [UCM](#page-8-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on Machine State function group

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each [Software Package](#page-8-9) gets its own state as soon as it is being transferred to [UCM](#page-8-2). The state machine in Fig. [7.3](#page-28-2) specifies the lifecycle of a [Software Package](#page-8-9) that is transferred to and processed by [UCM](#page-8-2). During this lifecycle, a [Software Package](#page-8-9) is

TransferExit

DeleteTransfer

Cancel| RevertProcessedSwPackages

**TRANSFERRING TRANSFERRED PROCESSING**

Final

(ProcessSwPackageDone)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Figure 7.3: State Machine for transferring packages using service interface [PackageM-](#page-69-1)**

<span id="page-28-1"></span>**[SWS\_UCM\_00007]**{DRAFT} **Data transfer at any time** d[UCM](#page-8-2) shall provide support to transfer [Software Packages](#page-8-9) at any time when [UCM](#page-8-2) is running. Transferring is

— AUTOSAR CONFIDENTIAL —

DeleteTransfer

ProcessSwPackage

Cancel

DeleteTransfer|Finish| RevertProcessedSwPackages

can be found in State Management [\[4\]](#page-9-6).

<span id="page-28-0"></span>**7.1.2 Transferring Software Packages**

Initial

**[anagement](#page-69-1)**

29 of 122

TransferStart

uniquely identified with an [id](#page-74-0) that [UCM](#page-8-2) provides to the client.

TransferData

**PROCESSING\_STREAM**

<span id="page-28-2"></span>TransferData| TransferExit

ProcessSwPackage

Management

AUTOSAR AP R19-11

**PROCESSED**

(ProcessSwPackageDone)

decoupled from the [UCM](#page-8-2) Package Management states.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_-](#page-17-0)*

**[SWS\_UCM\_00088]**{DRAFT} **Preparation of data transfer** dData transfer shall be prepared with the method [TransferStart](#page-70-0). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-8-2) assigns a [id](#page-74-0) for the [Software](#page-8-9) [Package](#page-8-9) to be transferred.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

<span id="page-29-7"></span>**[SWS\_UCM\_00140]**{DRAFT} **[UCM](#page-8-2) insufficient memory** d[TransferStart](#page-70-0) method shall raise the [ApplicationError](#page-8-13) [InsufficientMemory](#page-87-4) if the [UCM](#page-8-2) buffer has not enough resources to store the corresponding [Software Package](#page-8-9).c*[\(RS\\_UCM\\_-](#page-16-2)*

**[SWS\_UCM\_00008] Executing the data transfer** dAfter preparing of the data transfer, the transmission of the [Software Package](#page-8-9) block-wise shall be supported by the method [TransferData](#page-71-0).c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

<span id="page-29-8"></span>**[SWS\_UCM\_00145] Sequential order of data transfer** dThe method [TransferData](#page-71-0) shall support the parameter [blockCounter](#page-71-1) that shall start with 0x01 and incremented by one for each subsequent block.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_-](#page-18-3)*

**[SWS\_UCM\_00010] End of data transfer** dAfter transmission of a [Software Pack](#page-8-9)[age](#page-8-9) is completed, the transmission can be finished with method [TransferExit](#page-72-0).c

<span id="page-29-9"></span>**[SWS\_UCM\_00156]**{DRAFT} **Procurement of Checksum** dDuring [TransferExit](#page-72-0), the client may also provide to the [UCM](#page-8-2) the Checksums (e.g. Checksum of the [Soft](#page-8-9)[ware Packages](#page-8-9), Checksum of the Payload) needed by the [UCM](#page-8-2) for performing the upcoming integrity checks.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

<span id="page-29-3"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred** dDuring [Transfer-](#page-72-0)[Exit](#page-72-0) [UCM](#page-8-2) shall check if all blocks of the [Software Package](#page-8-9) have been transferred according to the [size](#page-70-1) parameter of [TransferStart](#page-70-0). If not [UCM](#page-8-2) shall return [Ap](#page-8-13)[plicationError](#page-8-13) [InsufficientData](#page-87-5).c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_-](#page-18-3)*

<span id="page-29-5"></span>**[SWS\_UCM\_00092]**{DRAFT} **Package consistency** dDuring [TransferExit](#page-72-0) [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-13) [PackageInconsistent](#page-87-6) if the package integrity check fails. This package integrity check may be realized by the [UCM](#page-8-2) via a Package Checksum check or via other mechanisms.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_-](#page-18-3)*

**[SWS\_UCM\_00028]**{DRAFT} **Package Authentication** d[UCM](#page-8-2) shall authenticate the

[Software Package](#page-8-9) contains authentication and integrity tags, which are used during update sequence to authenticate the source of the [Software Package](#page-8-9). Usage of hash algorithms and cryptographic signatures to validate the package authenticity is

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-29-4"></span>*[00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

<span id="page-29-2"></span>*[00025\)](#page-18-3)*

*[UCM\\_00025\)](#page-18-3)*

<span id="page-29-0"></span>*[UCM\\_00025\)](#page-18-3)*

<span id="page-29-6"></span>defined in [\[12\]](#page-9-14).

30 of 122

[Software Package](#page-8-9).c*[\(RS\\_UCM\\_00006\)](#page-15-3)*

<span id="page-29-1"></span>*[00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

Management

**[SWS\_UCM\_00098]**{DRAFT} **Package Authentication failure** dDuring [Transfer-](#page-72-0)[Exit](#page-72-0) [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-13) [AuthenticationFailed](#page-87-7), if the data authentication check fails.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

<span id="page-30-1"></span>**[SWS\_UCM\_00091]**{DRAFT} **Successful data transfer** dDuring [TransferExit](#page-72-0) [UCM](#page-8-2) shall not raise any [ApplicationError](#page-8-13) if the transfer of data could be success-

<span id="page-30-3"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel** dHandling of multiple data

<span id="page-30-5"></span>**[SWS\_UCM\_00141]**{DRAFT} **[UCM](#page-8-2) insufficient memory for parallel data transfer** dWhile a [Software Package](#page-8-9) is being transferred, if [UCM](#page-8-2) receives a subsequent [TransferStart](#page-70-0) call targeting another [Software Package](#page-8-9), [UCM](#page-8-2) shall make sure that the sum of the size of both [Software Packages](#page-8-9) (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-8-2) buffer. Otherwise, the [TransferStart](#page-70-0) shall raise the [ApplicationError](#page-8-13) [Insufficient-](#page-87-4)[Memory](#page-87-4) and the newly requested transmission shall be rejected.c*[\(RS\\_UCM\\_00019\)](#page-17-0)*

If [UCM](#page-8-2) provide enough buffering resources for [Software Packages](#page-8-9), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1)) of [Software Packages](#page-8-9) described by the state kProcessing is

**[SWS\_UCM\_00021] Deleting transferred [Software Packages](#page-8-9)** d[UCM](#page-8-2) shall provide a method [DeleteTransfer](#page-72-1) that shall delete the targeted [Software Package](#page-8-9) and free the resources reserved to store that [Software Package](#page-8-9).c*[\(RS\\_UCM\\_00018\)](#page-16-3)*

<span id="page-30-4"></span>**[SWS\_UCM\_00093] Transfer sequence** dFor each [Software Package](#page-8-9) [UCM](#page-8-2) shall ensure that [TransferStart](#page-70-0), [TransferData](#page-71-0) and [TransferExit](#page-72-0) had been used.c

**[SWS\_UCM\_00148]**{DRAFT} **Transfer sequence order** dCalling [TransferExit](#page-72-0) without calling [TransferData](#page-71-0) at least once shall raise the [ApplicationError](#page-8-13)

<span id="page-30-0"></span>**[SWS\_UCM\_00069]**{DRAFT} **Report information on [Software Packages](#page-8-9)** d[UCM](#page-8-2) shall provide a method [GetSwPackages](#page-70-2) of the interface service [PackageManage](#page-69-1)[ment](#page-69-1) to provide the identifiers, names and versions of [Software Packages](#page-8-9) of any

If [Software Package](#page-8-9) is in kTransferring state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-70-2)[Packages](#page-70-2) should return empty values except for identifiers at this particular state.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

fully finished.c*[\(RS\\_UCM\\_00013,](#page-16-2) [RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

transfers in parallel shall be supported by [UCM](#page-8-2).c*[\(RS\\_UCM\\_00019\)](#page-17-0)*

<span id="page-30-2"></span>further detailed in Sect. [7.1.4.](#page-31-1)

[OperationNotPermitted](#page-87-8).c*[\(RS\\_UCM\\_00019\)](#page-17-0)*

<span id="page-30-6"></span>*[\(RS\\_UCM\\_00019\)](#page-17-0)*

state.c*[\(RS\\_UCM\\_00010\)](#page-15-0)*

31 of 122

Management

<span id="page-31-0"></span>**7.1.3 Processing of Software Packages from a stream**

[Package](#page-8-9) to state kProcessingStream.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

<span id="page-31-4"></span>The following requirements apply for this use case.

moved if [Cancel](#page-74-1) is called.c*[\(RS\\_UCM\\_00020\)](#page-17-1)*

<span id="page-31-1"></span>**7.1.4 Processing Software Packages**

<span id="page-31-3"></span>*[00001,](#page-14-2) [RS\\_UCM\\_00004,](#page-14-5) [RS\\_UCM\\_00005\)](#page-14-6)*

<span id="page-31-8"></span>called.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

*[00024\)](#page-18-4)*

32 of 122

It is also possible to process a [Software Package](#page-8-9) while the transfer is still ongoing.

**[SWS\_UCM\_00165]**{DRAFT} **Processing from stream** dThe UCM may support calling [ProcessSwPackage](#page-73-0) directly from stream without waiting to receive the [Software](#page-8-9)

<span id="page-31-6"></span>**[SWS\_UCM\_00166]**{DRAFT} **Processing from stream state** dIf UCM supports processing from stream and is in state kIdle or kReady, the method [ProcessSwPack](#page-73-0)[age](#page-73-0) for a [Software Package](#page-8-9) in state kTransferring shall set this [Software](#page-8-9)

<span id="page-31-5"></span>**[SWS\_UCM\_00167]**{DRAFT} **Cancelling streamed packages** dAll temporary and processed data of a [Software Package](#page-8-9) in state kProcessingStream shall be re-

<span id="page-31-7"></span>**[SWS\_UCM\_00168]**{DRAFT} **Transferring while processing from stream** d[Soft](#page-8-9)[ware Package](#page-8-9) state shall remain in kProcessingStream when [TransferData](#page-71-0) is

**[SWS\_UCM\_00169]**{DRAFT} **Finishing transfer while processing from stream** [d](#page-8-9) [Software Package](#page-8-9) state shall remain in kProcessingStream when [Transfer-](#page-72-0)[Exit](#page-72-0) is called until the [Software Package](#page-8-9) is completely processed.c*[\(RS\\_UCM\\_-](#page-18-4)*

In contrast to package transmission, only one [Software Package](#page-8-9) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-8-9) to describe the tasks [UCM](#page-8-2) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-8-2) is the same in any case. For an update of an existing application, the [Software Package](#page-8-9) can contain only

**[SWS\_UCM\_00001]**{DRAFT} **Starting the package processing** d[UCM](#page-8-2) shall provide a method [ProcessSwPackage](#page-73-0) to process transferred [Software Package](#page-8-9). [id](#page-73-1) corresponding to [Software Package](#page-8-9) shall be provided for this method.c*[\(RS\\_UCM\\_-](#page-14-2)*

**[SWS\_UCM\_00137]**{DRAFT} **Processing several update [Software Packages](#page-8-9)** [d](#page-8-2) [UCM](#page-8-2) shall support processing of several [Software Packages](#page-8-9) by calling method

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-31-2"></span>partial data, e.g. just an updated version of the execution manifest.

[Package](#page-8-9) completely.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00003,](#page-14-4) [RS\\_UCM\\_00004\)](#page-14-5)*

Management

[ProcessSwPackage](#page-73-0) several times in sequence.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_-](#page-14-5)*

**[SWS\_UCM\_00018]**{DRAFT} **Providing Progress Information** d[UCM](#page-8-2) shall provide a method [GetSwProcessProgress](#page-74-2) to query the progress of executing the [ProcessS](#page-73-0)[wPackage](#page-73-0) method call for provided transferId. Parameter [progress](#page-74-3) shall be set to a value representing the progress between 0% and 100% (0x00 ... 0x64).c*[\(RS\\_UCM\\_-](#page-17-2)*

**[SWS\_UCM\_00029]**{DRAFT} **Consistency Check of Manifest** d[UCM](#page-8-2) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [Appli](#page-8-13)[cationError](#page-8-13) [InvalidManifest](#page-87-2) if it finds discrepancies there.c*[\(RS\\_UCM\\_00012\)](#page-16-4)*

<span id="page-32-3"></span>**[SWS\_UCM\_00104]**{DRAFT} **Consistency Check of processed Package** d[UCM](#page-8-2) shall raise the [ApplicationError](#page-8-13) [ProcessedSoftwarePackageInconsistent](#page-87-9) if integrity check of the processed [Software Packages](#page-8-9) fails. This operation is realized by the [UCM](#page-8-2) to verify that it did not corrupt any files during the processing. This integrity check may be realized by the [UCM](#page-8-2) by checking the payload Checksum or by

<span id="page-32-4"></span>**[SWS\_UCM\_00003]**{DRAFT} **Cancelling the package processing** d[UCM](#page-8-2) shall provide a method [Cancel](#page-74-1) to cancel the running package processing. [UCM](#page-8-2) shall then abort the current package processing task, undo any changes and free any reserved

<span id="page-32-1"></span>**[SWS\_UCM\_00024]**{DRAFT} **Revert all processed [Software Packages](#page-8-9)** d[UCM](#page-8-2) shall provide a method [RevertProcessedSwPackages](#page-73-2) to revert all changes done

Depending on the capabilities of [UCM](#page-8-2) and of the updated target, [Cancel](#page-74-1) and [Revert-](#page-73-2)[ProcessedSwPackages](#page-73-2) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-73-0). For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a

**[SWS\_UCM\_00161]**{DRAFT} **Check Software Package version compatibility against [UCM](#page-8-2) version** dAt ProcessSwPackage, TransferData or TransferExit calls, UCM shall raise [ApplicationError](#page-8-13) [IncompatiblePackageVersion](#page-87-10) if the version for the [Software Package](#page-8-9) transferred or to be processed is not compatible with the

The Software Package is generated by a tooling including a packager which version could not match with the UCM version, leading to manifest interpretation issues for

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-32-0"></span>[Software Package](#page-8-9) to restore a stable version of the application.

*[00004,](#page-14-5) [RS\\_UCM\\_00005\)](#page-14-6)*

<span id="page-32-2"></span>*[00023\)](#page-17-2)*

<span id="page-32-5"></span>During package processing, the progress is provided.

any other mechanisms.c*[\(RS\\_UCM\\_00012\)](#page-16-4)*

with [ProcessSwPackage](#page-73-0).c*[\(RS\\_UCM\\_00008\)](#page-15-1)*

current version of [UCM](#page-8-2)c*[\(RS\\_UCM\\_00007\)](#page-15-2)*

instance.

33 of 122

resources.c*[\(RS\\_UCM\\_00020\)](#page-17-1)*

Management

Once [Software Packages](#page-8-9) are transferred to [UCM](#page-8-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-8-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-8-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-8-2) can be queried using the field [CurrentStatus](#page-69-4). The state

**[SWS\_UCM\_00019]**{DRAFT} **Status Field of Package Management** dThe global state of [UCM](#page-8-2) shall be provided using the field [CurrentStatus](#page-69-4)c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

**PackageManagerStatus**

Initial

**IDLE**

**CLEANING\_UP**

RevertProcessedSwPackages()

OnSuccess

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

RevertProcessedSwPackages()

ProcessSwPackage() Finish()

ProcessSwPackage()

do / clean up

Finish()

**VERIFYING** do / MonitorApplicationRestart

OnSuccess

<span id="page-33-4"></span>**Figure 7.4: State Machine for the package processing using service interface: [Package-](#page-69-1)**

[UCM](#page-8-2) supported method calls for each value of field [CurrentStatus](#page-69-4) are shown in Fig.

**[SWS\_UCM\_00086]**{DRAFT} **Unsupported method calls** dUnsupported method calls shall raise the [ApplicationError](#page-8-13) [OperationNotPermitted](#page-87-8).c*[\(RS\\_UCM\\_-](#page-18-4)*

— AUTOSAR CONFIDENTIAL —

<span id="page-33-0"></span>**7.1.5 Status Reporting**

specified in the [7.1.4](#page-31-1) and [7.1.6.](#page-37-0)

<span id="page-33-1"></span>machine for [CurrentStatus](#page-69-4) is shown in Fig. [7.4.](#page-33-4)

**ROLLING-BACK ACTIVATED**

Rollback()

Rollback()

do /roll back to old version

**[Management](#page-69-1)**

<span id="page-33-3"></span>[7.4.](#page-33-4)

<span id="page-33-2"></span>*[00024\)](#page-18-4)*

34 of 122

On Failure

**ROLLED-BACK**

order.

Management

AUTOSAR AP R19-11

**PROCESSING** do / process SW package

Cancel()

**READY**

**ACTIVATING** do / DependencyCheck

OnFailure

Activate()

**[SWS\_UCM\_00080]**{DRAFT} **Idle state of Package Management** dkIdle shall be

<span id="page-34-5"></span>**[SWS\_UCM\_00147]**{DRAFT} **Return to the Idle state from Cleaning-up state** dkIdle state shall be set when the Clean-up operation has been completed succesfully. Once [ProcessSwPackage](#page-73-0) is performed successfully, [UCM](#page-8-2) is managing two software configurations, active and inactive. [UCM](#page-8-2) must go through kCleaningUp state to start

**[SWS\_UCM\_00082]**{DRAFT} **Exit from Processing state of Package Management** dkProcessing state shall be exited when processing of called method [ProcessSw-](#page-73-0)[Package](#page-73-0) or [RevertProcessedSwPackages](#page-73-2) has finished or after the processing of the package has been interrupted by calling [Cancel](#page-74-1). Following state reported by [Cur](#page-69-4)[rentStatus](#page-69-4) is kCleaning-up in case of a [RevertProcessedSwPackages](#page-73-2) call or

<span id="page-34-7"></span>**[SWS\_UCM\_00150]**{DRAFT} **Cancellation of a Software Package processing** [d](#page-73-0) [ProcessSwPackage](#page-73-0) method shall raise the [ApplicationError](#page-8-13) [ProcessSwPack](#page-87-11)[ageCancelled](#page-87-11) if the [Cancel](#page-74-1) method has been called during the processing of a

<span id="page-34-6"></span>**[SWS\_UCM\_00149]**{DRAFT} **Return to the Idle state from Processing state** dkIdle state shall be set when [ProcessSwPackage](#page-73-0) returns with error code ProcessSwPackageCanceled and if no other [Software Packages](#page-8-9) were previously pro-

<span id="page-34-8"></span>**[SWS\_UCM\_00151]**{DRAFT} **Entering the Ready state of Package Management after a Cancel call** dIf [ProcessSwPackage](#page-73-0) has been cancelled, it shall return error code ProcessSwPackageCanceled and set state to kReady only if at least one other [Software Package](#page-8-9) was previously processed during this processing opera-

<span id="page-34-1"></span>**[SWS\_UCM\_00081]**{DRAFT} **Processing state of Package Management** dkProcessing state shall be set only if [ProcessSwPackage](#page-73-0) has been called. This shall only be possible, if [CurrentStatus](#page-69-4) is reported as kIdle or kReady.c*[\(RS\\_UCM\\_-](#page-18-4)*

**[SWS\_UCM\_00017]**{DRAFT} **Sequential [Software Package](#page-8-9) Processing** dOnce method [ProcessSwPackage](#page-73-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-8-13) [ServiceBusy](#page-87-12) as long as [Cur](#page-69-4)[rentStatus](#page-69-4) is different than kIdle or kReady.c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_-](#page-14-4)*

**[SWS\_UCM\_00083]**{DRAFT} **Entering the Ready state of Package Management after a successful processing operation** dkReady state shall be set after a [Soft](#page-8-9)[ware Package](#page-8-9) processing has been completed successfully.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

<span id="page-34-9"></span>**[SWS\_UCM\_00152]**{DRAFT} **Entering the Ready state of Package Management after a missing dependency** dkReady state shall be set when [Activate](#page-75-0) fails due to

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-34-4"></span>an [ApplicationError](#page-8-13) [MissingDependencies](#page-87-3).c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

kReady in case of a [ProcessSwPackage](#page-73-0) completion.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

the default state.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

<span id="page-34-2"></span>a new update from kIdle state.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

[Software Package](#page-8-9).c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

tion.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

<span id="page-34-3"></span>*[00003,](#page-14-4) [RS\\_UCM\\_00026\)](#page-18-0)*

<span id="page-34-0"></span>*[00024\)](#page-18-4)*

35 of 122

cessed during this processing operation.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

Management

**[SWS\_UCM\_00084]**{DRAFT} **Entering the Activating state of Package Management** dkActivating shall be set when [Activate](#page-75-0) is called. This triggers the dependency check and prepares the processed [Software Package](#page-8-9) to be executed in the

<span id="page-35-1"></span>**[SWS\_UCM\_00153]**{DRAFT} **Action in Activating state of Package Management** dWhen kActivating is set, the [UCM](#page-8-2) shall perform a dependency check to ensure that all the [Software Package](#page-8-9)s having dependencies toward each other have been processed successfully and shall return [ApplicationError](#page-8-13) [MissingDependencies](#page-87-3)

**[SWS\_UCM\_00154]**{DRAFT} **Entering the Verifying state of Package Management** dkVerifying shall be set when ActivateReturnType is returned and no error has been raised in the context of the [Activate](#page-75-0) call. This implies that the dependency check have been performed successfully (all dependencies are satisfied) and that the

In kVerifying, the machine has to be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected Function Groups or the platform could be restarted. Immediately after the processed [Software Package](#page-8-9) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like Functional Cluster Platform Health Manager is running and user can be protected from any issues caused by the update after the update has finished. To do so, one mechanism offered by the Adaptive Platform is to restart the processed [Software Package](#page-8-9) into a Verify Function Group state (refer to re-

<span id="page-35-0"></span>**[SWS\_UCM\_00085]**{DRAFT} **Entering the Activated state of Package Management** dkActivated state shall be set when the machine or all impacted Function Groups (the ones related to the processed [Software Package](#page-8-9)) have been successfully restarted into **verify** Function Group state. Practically, this is done when the [\[4\]](#page-9-6) Function GroupState field notifies that the Verify state associated with the processed [Software Package](#page-8-9) has been reached (which means that all the updated

[UCM](#page-8-2) monitors FunctionGroupStates from State Management [\[4\]](#page-9-6) to conclude if activation was successful. kVerifying state gives the client controlling the update process a chance to perform verification test, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive Platforms](#page-8-1)

If the system check is successful, the client can decide either to [Rollback](#page-75-1) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-75-2) so that the changes of processed software become permanent. By calling [Finish](#page-75-2) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-75-2) succeeds (including the clean-up), the current [Cur-](#page-69-4)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

processed [Software Package](#page-8-9) can now be executed.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

quirement [\[SWS\\_UCM\\_00124\]](#page-27-2) and State Management [\[4\]](#page-9-6) specification).

processes have reached the [kRunning](#page-8-14) state).c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

and still perform a [Rollback](#page-75-1) if verification indicates the need for it.

[rentStatus](#page-69-4) changes to kIdle.

36 of 122

next restart of the machine or Function Group.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

<span id="page-35-2"></span>if this check fails.c*[\(RS\\_UCM\\_00024\)](#page-18-4)*

Management

For [Rollback](#page-75-1) the update software needs to be deactivated and possibly reactivated from original version. e.g. self-update of [UCM](#page-8-2). For this reason [Rollback](#page-75-1) is also performed through two states, similarly as activation. Calling [Rollback](#page-75-1) sets [UCM](#page-8-2) into kRollingBack state where original software version is made executable and where original software is activated by the State Management [\[4\]](#page-9-6), then [UCM](#page-8-2) goes to kRolledBack state. In this state all the changes introduced during update process

**[SWS\_UCM\_00126]**{DRAFT} **Entering the RollingBack state after a Rollback call** dThe state kRollingBack shall be set when [Rollback](#page-75-1) is called. This prepares the original software to be executed in the next restart of the machine or Function

<span id="page-36-4"></span>**[SWS\_UCM\_00155]**{DRAFT} **Entering the RollingBack state after a failure in the Verifying state** dThe state kRollingBack shall be set when a failure occurs in the Verifying state. Such failure could result from the [\[4\]](#page-9-6) Function GroupState field notifying that the updated processes could not be executed successfully (i.e. when verify state is reported as not reached by [\[4\]](#page-9-6)).c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

<span id="page-36-0"></span>**[SWS\_UCM\_00111]**{DRAFT} **Entering the Rolled-back state** dThe state kRolled-Back shall be set when State Management FunctionGroupState field indicates that all the software updated have been restarted or shutdown.c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_-](#page-19-0)*

**[SWS\_UCM\_00146]**{DRAFT} **Entering the Cleaning-up state after a Finish call** dThe state kCleaning-up shall be set when [Finish](#page-75-2) is called and the [UCM](#page-8-2) starts to

**[SWS\_UCM\_00162]**{DRAFT} **Entering the Cleaning-up state after a RevertProcessedSwPackages call** dThe state kCleaning-up shall be set when [RevertPro](#page-73-2)[cessedSwPackages](#page-73-2) is called and the [UCM](#page-8-2) starts to perform cleanup actions.c*[\(RS\\_-](#page-15-1)*

<span id="page-36-6"></span>**[SWS\_UCM\_00163]**{DRAFT} **Action in Cleaning-up state** dWhen kCleaning-up state is set, the [UCM](#page-8-2) shall clean up all data of the processed packages that are not

<span id="page-36-7"></span>**[SWS\_UCM\_00164]**{DRAFT} **Cleaning up of Software Packages** dIn kCleaning-up state, the [UCM](#page-8-2) may remove (from the UCM buffer for instance) the "physical" Software Package (e.g. zip file) that was used to transport the the SoftwareCluster to

<span id="page-36-2"></span>**[SWS\_UCM\_00127]**{DRAFT} **Finishing update sequence** dkIdle shall be set when [Finish](#page-75-2) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started.c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_-](#page-19-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-36-1"></span>have been deactivated and can be cleaned by calling [Finish](#page-75-2).

<span id="page-36-5"></span>perform cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

needed anymore.c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

the [UCM](#page-8-2).c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

Group.c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

<span id="page-36-3"></span>*[UCM\\_00030\)](#page-19-0)*

*[00030\)](#page-19-0)*

37 of 122

*[UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

Management

<span id="page-37-7"></span>**[SWS\_UCM\_00108]**{DRAFT} **Execution of the update software** d[UCM](#page-8-2) shall only commit updates which have been successfully executed. As part of Activation sequence a context switch to updated software is performed and updated software is executed, before update sequence can be successfully Finished.c*[\(RS\\_UCM\\_00030\)](#page-19-0)*

[UCM](#page-8-2) should notify the activation or rollback of [Software Packages](#page-8-9) to other Functional Clusters of the [AUTOSAR Adaptive Platform](#page-8-1). Vendor specific solution dictates to which modules this information is available, in which form and if this is done

The [SoftwareCluster](#page-99-0) state kPresent does not express whether a [Soft-](#page-99-0)

<span id="page-37-4"></span>**[SWS\_UCM\_00107]**{DRAFT} **Activated state** d[UCM](#page-8-2) state kActivated shall express that new version of updated [SoftwareCluster](#page-99-0) is executed.c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_-](#page-19-0)*

The state management on the level of execution is handled by the [UCM](#page-8-2)'s client control-

[UCM](#page-8-2) has to be able to update several [SoftwareCluster](#page-99-0)s for an update campaign. However, these [SoftwareCluster](#page-99-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-8-2) splits the activation action

**[SWS\_UCM\_00026]**{DRAFT} **Dependency Check** dAt activation (i.e. when [Acti](#page-75-0)[vate](#page-75-0) is called), [UCM](#page-8-2) shall check that dependencies described in the [SoftwareClus](#page-99-0)[ter](#page-99-0)s are all fulfilled. Unfulfilled dependencies shall raise the [ApplicationError](#page-8-13)

<span id="page-37-3"></span>**[SWS\_UCM\_00027]**{DRAFT} **Delta Package activation** dMinimum version of [Soft](#page-99-0)[wareCluster](#page-99-0) on which to apply delta shall be included into [SoftwareCluster](#page-99-0) de-

<span id="page-37-6"></span>**[SWS\_UCM\_00025]**{DRAFT} **Activation of [SoftwareCluster](#page-99-0)s** d[UCM](#page-8-2) shall offer method [Activate](#page-75-0) to enable execution of any pending changes from the previously processed [Software Packages](#page-8-9). After [Activate](#page-75-0) the new set of [SoftwareClus](#page-99-0)[ter](#page-99-0)s can be started. Activation covers all the processed [Software Packages](#page-8-9) for all

<span id="page-37-5"></span>**[SWS\_UCM\_00022]**{DRAFT} **Shared Activation of [Software Packages](#page-8-9)** d[UCM](#page-8-2) shall activate all the processed [Software Packages](#page-8-9) when [Activate](#page-75-0) is called.c

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

pendency model with role [SoftwareCluster](#page-99-0).dependsOnc*[\(RS\\_UCM\\_00007\)](#page-15-2)*

directly when change is done or when change is executed.

[wareCluster](#page-99-0) is currently executed or not.

<span id="page-37-2"></span>from the general package processing.

the clients.c*[\(RS\\_UCM\\_00021\)](#page-17-3)*

*[\(RS\\_UCM\\_00021\)](#page-17-3)*

38 of 122

[MissingDependencies](#page-87-3).c*[\(RS\\_UCM\\_00007\)](#page-15-2)*

<span id="page-37-0"></span>**7.1.6 Activation and Rollback**

<span id="page-37-1"></span>**7.1.6.1 Activation**

*[UCM\\_00030\)](#page-19-0)*

ling the update process.

Management

The activation method could either lead to a full system reset or restart of Function Groups impacted by the [Software Package](#page-8-9). When [Software Package](#page-8-9) updates underlying OS, [AUTOSAR Adaptive Platform](#page-8-1) or any [Adaptive Application](#page-8-4) which is configured to be part of Machine State function group, the execution of updated software occurs through system reset. In other cases Function Group restarts can be used to execute the updated software. Meta-data of [Software Pack](#page-8-9)[age](#page-8-9) defines the activation method, but it can be overruled using an optional input ar-

The [UCM](#page-8-2) does not trigger the restart of processed software. This needs to be performed by the client application. This is due to the fact that such restart might need to be synchronized between several Platforms/ECUs (e.g. during an update campaign where several dependent [Software Packages](#page-8-9) from several ECUs have to be updated).

<span id="page-38-2"></span>**[SWS\_UCM\_00005]**{DRAFT} **Rollback to the software prior to Finish the update process** d[UCM](#page-8-2) shall provide a method [Rollback](#page-75-1) to recover from an activation that

Rollback can be called in the case of A/B partitions or [UCM](#page-8-2) uses some other solution to

<span id="page-38-3"></span>**[SWS\_UCM\_00110]**{DRAFT} **Rolling-back the software update** dDuring Rolling-Back [UCM](#page-8-2) shall disable the changes done by the software update.c*[\(RS\\_UCM\\_00008\)](#page-15-1)*

<span id="page-38-4"></span>**[SWS\_UCM\_00142]**{DRAFT} **Prevent software from blocking the Rollback operation** dWhile Rolling-Back, [UCM](#page-8-2) can forcefully shutdown the newly processed software (i.e the one that needs to be the Rolled-back), if needed, in order to avoid this software

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-8-2) state and this is managed by the [UCM](#page-8-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[2\]](#page-9-4) might be started before [UCM](#page-8-2). In this case there can't be direct interface between [UCM](#page-8-2) and Execution Management [\[2\]](#page-9-4) to define which versions of software would be executed. Instead this would be controlled through persistent controls

**[SWS\_UCM\_00094]**{DRAFT} **Management of executable software** d[UCM](#page-8-2) shall manage which version of software is available for the Execution Management [\[2\]](#page-9-4) to launch.c

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

maintain backups of updated or removed [Software Packages](#page-8-9).

blocking the Rollback operation.c*[\(RS\\_UCM\\_00008\)](#page-15-1)*

<span id="page-38-5"></span>which are referred as [Boot options](#page-8-15) in this document.

gument indicating if a system reset or Function Group restart will occur.

<span id="page-38-0"></span>**7.1.6.2 Rollback**

went wrong.c*[\(RS\\_UCM\\_00008\)](#page-15-1)*

<span id="page-38-1"></span>**7.1.6.3 Boot options**

*[\(RS\\_UCM\\_00021\)](#page-17-3)*

39 of 122

Management

During the kActivating state [UCM](#page-8-2) modifies the [Boot options](#page-8-15) so that in the next restart for the updated software the new versions will be executed. In the kRolling-Back state [UCM](#page-8-2) modifies the [Boot options](#page-8-15) so that in the next restart of the updated software the original versions will be executed. Successful exit from kActivating and kRollingBack states is triggered by the FunctionGroupState from State Man-

**[SWS\_UCM\_00096]**{DRAFT} **Entering the Rolled-back state** d[UCM](#page-8-2) shall switch from kRollingBack state into the kRolledBack state when FunctionGroupState from State Management [\[4\]](#page-9-6) indicates that original software has successfully reached the

<span id="page-39-4"></span>**[SWS\_UCM\_00020]**{DRAFT} **Finishing the packages activation** d[UCM](#page-8-2) shall provide a method [Finish](#page-75-2) to commit all the changes and clean up all temporary data of the

[UCM](#page-8-2) should also remove [Software Packages](#page-8-9), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-8-9)

For [UCM](#page-8-2) to be able to free all unneeded resources while processing the [Finish](#page-75-2) request, it is up to the vendor and platform specific implementation to make sure that

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-8-2) needs to be

**[SWS\_UCM\_00157]**{DRAFT} **Detection of reset** dAt start up [UCM](#page-8-2) shall identify if un-

**[SWS\_UCM\_00158]**{DRAFT} **Cleanup of interrupted actions** dAfter uncontrolled reset [UCM](#page-8-2) shall perform cleanup and return the system into consistent state, from where

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-8-2) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

the client can continue in a controlled manner.c*[\(RS\\_UCM\\_00027\)](#page-18-5)*

obsolete versions of changed [SoftwareCluster](#page-99-0)s aren't executed anymore.

Application state [kRunning](#page-8-14).c*[\(RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00030\)](#page-19-0)*

<span id="page-39-3"></span>agement.

<span id="page-39-0"></span>**7.1.6.4 Finishing activation**

[Packages](#page-8-9).c*[\(RS\\_UCM\\_00015\)](#page-16-5)*

<span id="page-39-1"></span>**7.1.7 Robustness against reset**

<span id="page-39-2"></span>**7.1.7.1 Boot monitoring**

40 of 122

<span id="page-39-5"></span>robust against interruptions like power downs.

<span id="page-39-6"></span>controlled reset occurred.c*[\(RS\\_UCM\\_00027\)](#page-18-5)*

packages processed.

Management

up correctly. In case of failure, the Boot monitoring component should trigger a reset

<span id="page-40-5"></span>**[SWS\_UCM\_00170]**{DRAFT} **Log message retrieving** d[UCM](#page-8-2) shall provide a method [GetLog](#page-76-0) to retrieve all log messages that have been stored by [UCM](#page-8-2).c*[\(RS\\_UCM\\_00022\)](#page-17-4)*

<span id="page-40-4"></span>**[SWS\_UCM\_00143]**{DRAFT} **Log level setting** d[UCM](#page-8-2) shall provide a method [Set-](#page-76-1)[LogLevel](#page-76-1) to provide a log level for all subsequent log messages that are stored by

<span id="page-40-6"></span>**[SWS\_UCM\_00171]**{DRAFT} **Log level changing** dCalling [SetLogLevel](#page-76-1) shall immediatly lead to change of loglevel, even in the middle of any [UCM](#page-8-2) action.c*[\(RS\\_UCM\\_-](#page-17-4)*

<span id="page-40-7"></span>**[SWS\_UCM\_00172]**{DRAFT} **Log messages removing** dAll log messages that are

<span id="page-40-8"></span>**[SWS\_UCM\_00115]**{DRAFT} **History** d[UCM](#page-8-2) shall provide a method [GetHistory](#page-76-2) to retrieve all actions that have been performed by [UCM](#page-8-2) in a specific time window.c*[\(RS\\_-](#page-19-1)*

<span id="page-40-9"></span>**[SWS\_UCM\_00160]**{DRAFT} **Processing results records** d[UCM](#page-8-2) shall save activation time and activation result of processed [Software Packages](#page-8-9) in the history.c*[\(RS\\_-](#page-19-1)*

<span id="page-40-2"></span>**[SWS\_UCM\_00004]**{DRAFT} **Report software information** d[UCM](#page-8-2) shall provide a method [GetSwClusterInfo](#page-69-5) of the interface service [PackageManagement](#page-69-1) to provide the identifiers and versions of the [SoftwareCluster](#page-99-0)s that are in state kPre-

<span id="page-40-3"></span>**[SWS\_UCM\_00030]**{DRAFT} **Report changes** d[UCM](#page-8-2) shall provide a method [GetSwClusterChangeInfo](#page-70-3) of the interface service [PackageManagement](#page-69-1) to provide the identifiers and versions of the [SoftwareCluster](#page-99-0) that are in state kAdded,

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

stored by [UCM](#page-8-2) shall be removed within the [Finish](#page-75-2) call.c*[\(RS\\_UCM\\_00022\)](#page-17-4)*

or modify the boot options to trigger a rollback.

<span id="page-40-0"></span>**7.1.8 Logging and history**

[UCM](#page-8-2).c*[\(RS\\_UCM\\_00022\)](#page-17-4)*

*[00022\)](#page-17-4)*

*[UCM\\_00032\)](#page-19-1)*

*[UCM\\_00032\)](#page-19-1)*

41 of 122

<span id="page-40-1"></span>**7.1.9 Version Reporting**

sent.c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

kUpdated or kRemoved.c*[\(RS\\_UCM\\_00011\)](#page-16-0)*

Management

<span id="page-41-0"></span>**7.1.10 SoftwareCluster lifecycle**

reported by [UCM](#page-8-2) any more.

reported by [UCM](#page-8-2) any more.

<span id="page-41-1"></span>**7.1.11 Securing Software Updates**

client in [UCM](#page-8-2)'s update sequence.

42 of 122

**ADDED PRESENT**

ProcessSwPackage

Finish

**UPDATED**

<span id="page-41-3"></span>**Figure 7.5: State Machine for a [SoftwareCluster](#page-99-0)**

The state machine in Fig. [7.5](#page-41-3) describes the states of a [SoftwareCluster](#page-99-0). After processing a [Software Package](#page-8-9) with a new [SoftwareCluster](#page-99-0) that was not yet existing on the [AUTOSAR Adaptive Platform](#page-8-1), the new [SoftwareCluster](#page-99-0) starts its lifecycle with state kAdded. After finishing update process with method [Finish](#page-75-2), it is in state kPresent. In another update process, by processing a [Software Package](#page-8-9) with new data for the [SoftwareCluster](#page-99-0), it changes to kUpdated and returns to kPresent once update process has finished. If a [Software Package](#page-8-9) is processed and it involves the deletion of an existing [SoftwareCluster](#page-99-0) the state changes to kRemoved. [Finish](#page-75-2) commits the change and the removed [SoftwareCluster](#page-99-0) is not

The state machine in Fig. [7.5](#page-41-3) describes the states of a [SoftwareCluster](#page-99-0). After processing a [Software Package](#page-8-9) with a new [SoftwareCluster](#page-99-0) that was not yet existing on the [AUTOSAR Adaptive Platform](#page-8-1), the new [SoftwareCluster](#page-99-0) starts its lifecycle with state kAdded. After finishing update process with method [Finish](#page-75-2), it is in state kPresent. In another update process, by processing a [Software Package](#page-8-9) with new data for the [SoftwareCluster](#page-99-0), it changes to kUpdated and returns to kPresent once update process has finished. If a [Software Package](#page-8-9) is processed and it involves the deletion of an existing [SoftwareCluster](#page-99-0) the state changes to kRemoved. [Finish](#page-75-2) commits the change and the removed [SoftwareCluster](#page-99-0) is not

[UCM](#page-8-2) provides service interface using ara::com. There is no authentication of the

**[SWS\_UCM\_00103]**{DRAFT} **Update to older [Software Cluster](#page-8-7) version than currently present** dIn order to avoid an attacker to install an old [Software Clus](#page-8-7)[ter](#page-8-7) version having known security flaws, [UCM](#page-8-2) shall prohibit its processing. In case

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-41-2"></span>For authentication of the [Software Package](#page-8-9), you can refer to [7.1.2](#page-28-0)

Finish RevertProcessedSwPackages

RevertProcessedSwPackages

RevertProcessedSwPackages

Initial

Management

Final

AUTOSAR AP R19-11

**REMOVED**

Finish ProcessSwPackage

of such attempt, [UCM](#page-8-2) [TransferExit](#page-72-0) shall raise the [ApplicationError](#page-8-13) [OldVer](#page-87-13)[sion](#page-87-13), keep within history this tentative and delete old [Software Package](#page-8-9).c*[\(RS\\_-](#page-19-2)*

**[SWS\_UCM\_00105]**{DRAFT} **UCM confidential information handling** dThe methods [GetSwClusterInfo](#page-69-5), [GetSwClusterChangeInfo](#page-70-3), [GetLog](#page-76-0), [GetHistory](#page-76-2) and [GetSwPackages](#page-70-2) shall only be called over secure communication channel providing confidentiality protection.c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011\)](#page-16-0)*

There are no requirements of shutdown behaviour from [UCM](#page-8-2) functional cluster.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-42-2"></span>*[UCM\\_00031\)](#page-19-2)*

43 of 122

<span id="page-42-0"></span>**7.1.12 Functional cluster lifecycle**

<span id="page-42-1"></span>**7.1.13 Shutdown behaviour**

Management

[UCM Master](#page-8-6) objective is to provide a standard Adaptive Autosar solution to safely and

[UCM Master](#page-8-6) receives packages from [Backend](#page-8-16) or Diagnostic tool, parses and interprets the [Vehicle Package](#page-8-10), transfers or streams [Software Packages](#page-8-9) to suitable target ([UCM](#page-8-2) subordinate or Diagnostic Application) and orchestrates the processing, activations and eventual rollbacks. All these actions are what is called an update cam-

**Figure 7.6: Example of [UCM Master](#page-8-6) architecture overview within a vehicle**

The [UCM Master](#page-8-6) could be considered as a set of add-on features that could enrich any [UCM](#page-8-2) instance. Therefore, as per the [UCM](#page-8-2) APIs, the [UCM Master](#page-8-6) APIs are part of the [Adaptive Platform Services](#page-8-17). [UCM](#page-8-2) and [UCM Master](#page-8-6) have separate service

When communication is established between [Backend](#page-8-16) and [UCM Master](#page-8-6) by [OTA](#page-8-18) [Client](#page-8-18), versions of installed [Software Clusters](#page-8-7) in vehicle can be exchanged between these two components. This communication could be triggered by [OTA Client](#page-8-18) with a scheduler or by [Backend](#page-8-16) to push for instance an important security update to a fleet of vehicles. The computation to find new [Software Clusters](#page-8-7) versions and resolution of dependencies between [Software Clusters](#page-8-7) can be either done at [UCM](#page-8-6)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

securely update a complete vehicle Over The Air or by a Diagnostic Tester.

<span id="page-43-0"></span>**7.2 UCM Master**

instances.

44 of 122

[Master](#page-8-6) or [Backend](#page-8-16).

<span id="page-43-1"></span>**7.2.1 Technical Overview**

paign which [UCM Master](#page-8-6) is coordinating.

Management

Vehicle Driver interface [Adaptive Application](#page-8-4) is required if it is needed during an update campaign to interact with vehicle human driver through for instance Human-Machine Interface. Download of packages from a [Backend](#page-8-16) could have various financial costs for the driver depending of communication types, so consent from driver

Vehicle State Manager [Adaptive Application](#page-8-4) is required if it is needed during an update campaign to control the vehicle state for safety purposes. For instance, it could be required for safety to have standing still vehicle, shut-off engine, closed doors, etc.

The [UCM Master](#page-8-6) runs as a separate service instance besides other [UCM](#page-8-2) services. It uses these offered [UCM](#page-8-2) services as a supervisor to allow performance of update campaigns. To achieve this behaviour, the [UCM](#page-8-2) specification is extended. As an [UCM](#page-8-6) [Master](#page-8-6) generally acts as a [UCM](#page-8-2) client, it uses the already specified [UCM](#page-8-2) API. [UCM](#page-8-6) [Master](#page-8-6) aggregates [UCM](#page-8-2) subordinates states and can report its status field to a [Back-](#page-8-16)

An [UCM Master](#page-8-6) receives a [Vehicle Package](#page-8-10) and transfers or streams [Software](#page-8-9) [Package](#page-8-9)(s) to the [UCM](#page-8-2) subordinates for an [AUTOSAR Adaptive Platform](#page-8-1) [Soft](#page-8-7)[ware Cluster](#page-8-7) update. A [Vehicle Package](#page-8-10) contains instructions for orchestrating updates between [ECUs](#page-8-5). The [UCM Master](#page-8-6) provides information about [ECUs](#page-8-5) in the

**[SWS\_UCM\_01001]**{DRAFT} **[UCM Master](#page-8-6) processes [Vehicle Package](#page-8-10)** dAn [UCM](#page-8-6) [Master](#page-8-6) shall receive a [Vehicle Package](#page-8-10) and transfers corresponding [Software](#page-8-9)

<span id="page-44-1"></span>**[SWS\_UCM\_01002]**{DRAFT} **[UCM Master](#page-8-6) shall provide UCM services** dIt is currently not foreseen to have a [UCM](#page-8-2) acting only as a [UCM Master](#page-8-6), which would imply that this [UCM Master](#page-8-6) would require another [UCM](#page-8-2) instance to perform the update of its

<span id="page-44-4"></span>**[SWS\_UCM\_01003]**{DRAFT} **[UCM Master](#page-8-6) checks states of [UCM](#page-8-2) subordinates** dAn [UCM Master](#page-8-6) shall check the populated status of its [UCM](#page-8-2) subordinates to make sure

[UCM Master](#page-8-6) should for instance make sure that there is no ongoing diagnostic updates before starting an update campaign by checking the reported state(s) of the [UCM](#page-8-2)

<span id="page-44-2"></span>**[SWS\_UCM\_01004]**{DRAFT} **Only one [UCM Master](#page-8-6) shall be active per network domain** dAs [UCM Master](#page-8-6) is distributing [Software Packages](#page-8-9) and coordinating [UCM](#page-8-2) subordinates, no other [UCM Master](#page-8-6) shall be active within a network domain in order to avoid any interferences and guaranty success of an update campaign.c*[\(RS\\_UCM\\_-](#page-21-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-9)(s) to its [UCM](#page-8-2) subordinates.c*[\(RS\\_UCM\\_00039,](#page-21-0) [RS\\_UCM\\_00043\)](#page-22-0)*.

before starting an [UCM](#page-8-2) activation or during its processing.

<span id="page-44-3"></span>vehicle, installed software and update campaign resolution.

[AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00036\)](#page-21-1)*.

no interfering update is currently ongoing.c*[\(RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-44-0"></span>**7.2.2 UCM Master general behaviour**

[end](#page-8-16) trough its [OTA Client](#page-8-18).

subordinate(s) to be idle.

*[00037\)](#page-21-2)*

45 of 122

could be suitable.

Management

For [UCM Master](#page-8-6) to distribute [Software Packages](#page-8-9) to other [UCM](#page-8-2) subordinates, [UCM](#page-8-6) [Master](#page-8-6) has to identify [UCM](#page-8-2) subordinates in vehicle. This identification could be at boot or later but at least before any communication with [Backend](#page-8-16) are engaged. Each [UCM](#page-8-2) has a unique identifier in [Vehicle Package](#page-8-10) ucmModuleInstantiation called identifier to help [UCM Master](#page-8-6) transferring packages to targeted [UCM](#page-8-2)s. To get such identifier, [UCM Master](#page-8-6) will perform first a service discovery through ara::com to get all [UCM](#page-8-2)s service instances available. Then [UCM Master](#page-8-6) will call [GetId](#page-77-3) method for each [UCM](#page-8-2) subordinates returning each corresponding ucmModuleInstantiation identifiers.

<span id="page-45-6"></span>**[SWS\_UCM\_00009]**{DRAFT} **[UCM](#page-8-2) exposing its identifier** d[UCM](#page-8-2) shall provide a method [GetId](#page-77-3) returning its ucmModuleInstantiation identifier.c*[\(RS\\_UCM\\_00036\)](#page-21-1)*

If an [ECU](#page-8-5) hosting [UCM](#page-8-2) subordinate is replaced physically, it will register its services to the registry at boot up and [UCM Master](#page-8-6) will be able to communicate with [UCM](#page-8-2)

**[SWS\_UCM\_01005]**{DRAFT} **[UCM Master](#page-8-6) is discovering [UCM](#page-8-2)s in vehicle** d[UCM](#page-8-6) [Master](#page-8-6) shall continuously look for [UCM](#page-8-2) service instances (use of StartFindService()

If a [UCM Master](#page-8-6) is failing, another inactive [UCM Master](#page-8-6) could be used or activated

Default (at boot) Master/Subordinate hierarchy or priority could be optionally overwritten for each campaign based on [Vehicle Package](#page-8-10) content at the condition [OTA](#page-8-18)

[UCM Master](#page-8-6) has generally same transfer API as [UCM](#page-8-2) in order to simplify implementation and reuse code as much as possible (could be shared library between [UCM](#page-8-2) and

<span id="page-45-2"></span>**[SWS\_UCM\_01006]**{DRAFT} **[Vehicle Package](#page-8-10) transfer to [UCM Master](#page-8-6)** d[UCM](#page-8-6) [Master](#page-8-6) shall provide method transferVehiclePackage via ARA::COM to [OTA](#page-8-18) [Client](#page-8-18).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00043\)](#page-22-0)* It is necessary to distinguish [Vehicle](#page-8-10)

<span id="page-45-3"></span>**[SWS\_UCM\_01007]**{DRAFT} **Start transfer of a [Vehicle Package](#page-8-10) or [Software](#page-8-9) [Package](#page-8-9)to [UCM Master](#page-8-6)** d[UCM Master](#page-8-6) shall provide method transferStart via

<span id="page-45-4"></span>**[SWS\_UCM\_01008]**{DRAFT} **Transfer data of a [Vehicle Package](#page-8-10) to [UCM Mas](#page-8-6)[ter](#page-8-6)** d[UCM Master](#page-8-6) shall provide method transferData via ARA::COM to [OTA](#page-8-18)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-45-0"></span>**7.2.3 UCM identification**

<span id="page-45-7"></span>subordinate(s).

by [OTA Client](#page-8-18).

[UCM Master](#page-8-6)).

46 of 122

call).c*[\(RS\\_UCM\\_00036\)](#page-21-1)*

[Client](#page-8-18) could properly parse [Vehicle Package](#page-8-10)s.

<span id="page-45-1"></span>**7.2.4 UCM Master Software Packages transfer or streaming**

[Package](#page-8-10) (UCM Master specific) from [Software Packages](#page-8-9) transfer.

ARA::COM to [OTA Client](#page-8-18).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00036\)](#page-21-1)*

<span id="page-45-5"></span>[Client](#page-8-18).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00036\)](#page-21-1)*

Management

**[SWS\_UCM\_01009]**{DRAFT} **Exit the transfer of a [Vehicle Package](#page-8-10) to [UCM](#page-8-6) [Master](#page-8-6)** d[UCM Master](#page-8-6) shall provide method transferExit via ARA::COM to [OTA](#page-8-18)

<span id="page-46-5"></span>**[SWS\_UCM\_01010]**{DRAFT} **Delete a [Vehicle Package](#page-8-10) transferred to [UCM](#page-8-6) [Master](#page-8-6)** d[UCM Master](#page-8-6) shall provide method deleteTransfer via ARA::COM to

In order to have interoperability between several vendors platforms, [Adaptive Ap](#page-8-4)[plications](#page-8-4) interacting with [UCM Master](#page-8-6) via ara::com like [OTA Client](#page-8-18), Vehicle State Manager or Vehicle Driver Interface have their APIs specified. However, their

[OTA Client](#page-8-18) is an [Adaptive Application](#page-8-4) that sets communication channel between [Backend](#page-8-16) and [UCM Master](#page-8-6). It uses the [UCM Master](#page-8-6) as a service provider via ARA::COM. The communication between [Backend](#page-8-16) and [OTA Client](#page-8-18) is abstracted and details like protocol are out of scope for this specification document. [OTA Client](#page-8-18) shall make sure [Backend](#page-8-16) is providing the right information and packages to the vehicle

<span id="page-46-2"></span>**[SWS\_UCM\_01101]**{DRAFT} **Provide information of installed [Software Clus](#page-8-7)[ters](#page-8-7) in vehicle** d[UCM Master](#page-8-6) shall provide a method [GetSwClusterInfo](#page-69-5) to return information of all [Software Cluster](#page-8-7) present in the vehicle.c*[\(RS\\_UCM\\_00033\)](#page-19-3)*

[UCM Master](#page-8-6) can aggregate [Software Cluster](#page-8-7) information from several [UCM](#page-8-2)s within a vehicle and returns the result to a [Backend](#page-8-16) which can compute if there is any new [Software Cluster](#page-8-7) available and decide to send to [UCM Master](#page-8-6) through

**[SWS\_UCM\_01102]**{DRAFT} **Get information of available [Software Clusters](#page-8-7) in [Backend](#page-8-16)** d[UCM Master](#page-8-6) shall provide a method SwPackageInventory which argument contains information [Software Cluster](#page-8-7)s present in [Backend](#page-8-16) for the vehi-

<span id="page-46-4"></span>**[SWS\_UCM\_01103]**{DRAFT} **Inform [Backend](#page-8-16) of needed [Software Clusters](#page-8-7) for an update** dAfter [UCM Master](#page-8-6) receives with SwPackageInventory call the information of available [Software Cluster](#page-8-7)s present in [Backend](#page-8-16) for the vehicle, [UCM](#page-8-6) [Master](#page-8-6) shall compute based on its own internal information of present [Software](#page-8-7) [Clusters](#page-8-7) in vehicle what are the new [Software Clusters](#page-8-7) available at [Backend](#page-8-16)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Client](#page-8-18).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00036\)](#page-21-1)*

<span id="page-46-1"></span>**7.2.5.1 OTA Client**

<span id="page-46-3"></span>[OTA Client](#page-8-18) a [Vehicle Package](#page-8-10).

and return to it.c*[\(RS\\_UCM\\_00033\)](#page-19-3)*

cle.c*[\(RS\\_UCM\\_00033\)](#page-19-3)*

47 of 122

[OTA Client](#page-8-18).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00036\)](#page-21-1)*

<span id="page-46-0"></span>**7.2.5 Adaptive Applications interacting with UCM Master**

detailed behaviours are out of scope for this specification document.

by identifying the vehicle, by for instance sending VIN to [Backend](#page-8-16).

Management

Vehicle driver interface could be required by legal constrains or communication cost consideration. To support mandatory safety and security critical updates, driver inter-

• Requesting transfer, processing or activation permission from vehicle driver

vehicle in order to proceed to next step into the update campaign

• Notifying vehicle driver of safety and security measures he has to apply to the

<span id="page-47-4"></span>**[SWS\_UCM\_01105]**{DRAFT} **Interaction of [UCM Master](#page-8-6) with Vehicle Driver** dVehicle Driver Interface [Adaptive Application](#page-8-4) shall provide to [UCM Master](#page-8-6) a method DriverNotification over ARA::COM in order for [UCM Master](#page-8-6) to inform the driver at what state is the update, if approval is required or what safety measures shall be applied to the vehicle in order to continue towards next update state.c*[\(RS\\_-](#page-21-3)*

After a call of DriverNotification, [UCM Master](#page-8-6) waits for an approval before go-

<span id="page-47-2"></span>**[SWS\_UCM\_01106]**{DRAFT} **Exclusive use of Vehicle Driver Interface** dVehicle Driver Interface shall ensure that [UCM Master](#page-8-6) is the exclusive user of the Driver-Notification method at any time during a software update campaign.c*[\(RS\\_UCM\\_-](#page-20-0)*

For example, the integrator may restrict the access to Vehicle Driver Interface in con-

**[SWS\_UCM\_01107]**{DRAFT} **[UCM Master](#page-8-6) provides progress information to Vehicle Driver** d[UCM Master](#page-8-6) shall provide to Vehicle Driver Interface [Adaptive Ap](#page-8-4)[plication](#page-8-4) methods GetSwTransferProgress and [GetSwProcessProgress](#page-74-2) in order for [UCM Master](#page-8-6) to inform progress of respectively update campaign's transfer

<span id="page-47-3"></span>**[SWS\_UCM\_01108]**{DRAFT} **Unsupported safety policy by Vehicle driver interface** dIn the case method DriverNotification is called with an unsupported safety policy argument, Vehicle driver interface shall raise the [ApplicationError](#page-8-13) notSup-

Vehicle State Manager is collecting states from the several vehicle [ECU](#page-8-5)s and provides to [UCM Master](#page-8-6) a field to subscribe, a judgement against the safety policy referred in the [Vehicle Package](#page-8-10). If the safety policy is not met, the [UCM Master](#page-8-6) can for

• Inform vehicle driver that the safety conditions are not met to continue the update

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

— AUTOSAR CONFIDENTIAL —

• postpone, pause or cancel the update until policy is met

<span id="page-47-5"></span>figuring the Identity and Access Management functional cluster accordingly.

<span id="page-47-0"></span>**7.2.5.2 Vehicle Driver Interface**

ing to next step in the update campaign.

and processing.c*[\(RS\\_UCM\\_00038\)](#page-21-3)*

<span id="page-47-1"></span>**7.2.5.3 Vehicle State Manager**

instance decide to:

48 of 122

portedSafetyPolicy.c*[\(RS\\_UCM\\_00037\)](#page-21-2)*

*[00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

action can be used for:

*[UCM\\_00038\)](#page-21-3)*

Management

<span id="page-48-1"></span>**[SWS\_UCM\_01109]**{DRAFT} **Vehicle State Manager shall provide to [UCM Mas](#page-8-6)[ter](#page-8-6) a safety state** d[UCM Master](#page-8-6) shall provide to Vehicle State Manager [Adaptive](#page-8-4)

<span id="page-48-2"></span>**[SWS\_UCM\_01110]**{DRAFT} **[UCM Master](#page-8-6) shall be able to set the safety policy to be computed by Vehicle State Manager** dVehicle State Manager [Adaptive Appli](#page-8-4)[cation](#page-8-4) shall provide to [UCM Master](#page-8-6) a method ApplyPolicy via ARA::COM setting suitable safety policy to be computed by Vehicle State Manager.c*[\(RS\\_UCM\\_00037\)](#page-21-2)*

<span id="page-48-0"></span>**[SWS\_UCM\_01111]**{DRAFT} **Exclusive use of Vehicle State Manager** dVehicle State Manager shall ensure that [UCM Master](#page-8-6) is the exclusive user of the Apply-Policy method at any time during a software update campaign.c*[\(RS\\_UCM\\_00035,](#page-20-0)*

For example, the integrator may restrict the access to Vehicle State Manager in config-

<span id="page-48-3"></span>**[SWS\_UCM\_01112]**{DRAFT} **Unsupported safety policy by Vehicle State Manager** dIn the case method ApplyPolicy is called with an unsupported safety policy argument, Vehicle State Manager shall raise the [ApplicationError](#page-8-13) notSupport-

<span id="page-48-4"></span>**[SWS\_UCM\_01113]**{DRAFT} **Switching vehicle into update mode** dVehicle State Manager shall change vehicle's state and its [ECUs](#page-8-5) in the right update mode in order to avoid any timeout issues during update.c*[\(RS\\_UCM\\_00037\)](#page-21-2)* This vehicle state change

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

uring the Identity and Access Management functional cluster accordingly.

[Application](#page-8-4) a field SafeToUpdate.c*[\(RS\\_UCM\\_00037\)](#page-21-2)*

*[RS\\_UCM\\_00037\)](#page-21-2)*

49 of 122

edSafetyPolicy.c*[\(RS\\_UCM\\_00037\)](#page-21-2)*

could be triggered based on UCM Master State Machine.

Management

UCMMaster.transferExit() [approvalRequired == True || safetyPolicyRequired]

[SafeToUpdate == True & Driver\_Approved]

UCMMaster.transferData()

[SafeToUpdate == False]

**TRANSFER\_APPROVING** entry / SafetyPolicySetting do / DriverNotification

UCMMaster.deleteTransfer() [InvalidManifest | LackResources | FailedDependency]

> **PROCESS\_APPROVING** entry / SafetyPolicySetting do / DriverNotification

[approvalRequired == True || safetyPolicyRequired]

> [SafeToUpdate == False]

[UCM Master](#page-8-6) supports a mechanism to provide the state of an update campaign typically to [OTA Client](#page-8-18), Vehicle Driver Application and Vehicle State

UCMMaster.transferVehiclePackage()

UCMMaster.cancel()

UCMMaster.cancel()

UCMMaster.deleteTransfer(), UCMMaster.cancel()

> [ All CurrentStatus == kReady && (approvalRequired == True || safetyPolicyRequired)]

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**ACTIVATE\_APPROVING** entry / SafetyPolicySetting do / DriverNotification

UCMMaster.cancel()

<span id="page-49-3"></span>[All CurrentStatus == kReady]

**Figure 7.7: Campaign State Machine**

<span id="page-49-2"></span>**[SWS\_UCM\_01201]**{DRAFT} **Sequential orchestration of campaigns** d[UCM Mas](#page-8-6)[ter](#page-8-6) shall orchestrate at most a single campaign at any one time.c*[\(RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-49-1"></span>**[SWS\_UCM\_01203]**{DRAFT} **CampaignState field** d[UCM Master](#page-8-6) shall provide the state of a campaign over the [CampaignState](#page-78-0) field of the [UCM Master](#page-8-6) Provided-Port.c*[\(RS\\_UCM\\_00042\)](#page-22-1)* There is an overview of the campaign state machine in Fig.

— AUTOSAR CONFIDENTIAL —

UCMMaster.cancel()

<span id="page-49-0"></span>**7.2.6 Status reporting**

UCMMaster.GetSwClusterInfo(), UCMMaster.SwPackageInventory()

**IDLE**

**ACTIVATING** do / UCM.Activate()

UCMMaster.cancel() [VehicleChecksFailing]

**VEHICLE\_CHECKING** do / VehicleSanityCheck

[CampaignSuccess]

[SafeToUpdate == False]

50 of 122

[ CurrentStatus == Idle]

**SYNCING** do / ComputeUpdates

[SyncingDone]

**ROLLING-BACK** do / UCM.RollBack()

> UCMMaster.cancel() [CampaignFailure]

> > [Driver\_Approved & SafeToUpdate == True]

[7.7](#page-49-3) detailing UCM Master campaign states and transitions.

[CurrentStatus == Idle]

Manager.

Initial

Management

AUTOSAR AP R19-11

**TRANSFERRING** do / DistributeSoftwarePackages

UCMMaster.transferData()

[ValidManifest & Enough Resources & D ependencyCheck]

UCMMaster.transferExit()

[CurrentStatus == Ready]

**PROCESSING** entry / UCM.processSwPackage() do / ProcessingSoftwarePackages

[Driver\_Approved & SafeToUpdate == True & currentStatus == Ready]

**VEHICLEPACKAGE\_TRANSFERRING** do / VehiclePackageReceiving

<span id="page-50-2"></span>**[SWS\_UCM\_01204]**{DRAFT} **Initial state** dkIdle shall be the initial state at [UCM](#page-8-6)

<span id="page-50-3"></span>**[SWS\_UCM\_01205]**{DRAFT} **[UCM Master](#page-8-6) internal state persistency** d[UCM Mas](#page-8-6)[ter](#page-8-6) shall persist its state to be able to resume on-going update campaign after an

<span id="page-50-4"></span>**[SWS\_UCM\_01206]**{DRAFT} **Trigger on kTransferApproving state** dOn transition to kTransferApproving state, [UCM Master](#page-8-6) shall request if required (campaign orchestration) approval for transferring ([DriverNotification](#page-84-1)) from the Vehicle Driver Application and request if required (campaign orchestration) safety policy enforcement for transferring ([ApplyPolicy](#page-86-4)) from Vehicle State Manager.c

**[SWS\_UCM\_01207]**{DRAFT} **Trigger on kTransferring state** dOn transition to kTransferring state and if all UCM subordinates part of the campaign are in kIdle state, [UCM Master](#page-8-6) shall start or resume transferring ([TransferStart](#page-70-0) and [Trans](#page-71-0)[ferData](#page-71-0) as well as [TransferExit](#page-72-0) if no streaming required) the software packages to the UCM subordinates according to the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-20-0)*

<span id="page-50-6"></span>**[SWS\_UCM\_01208]**{DRAFT} **Trigger on kProcessApproving state** dOn transition to kProcessApproving state, [UCM Master](#page-8-6) shall request if required (campaign orchestration) approval for processing ([DriverNotification](#page-84-1)) from the Vehicle Driver Application and request if required (campaign orchestration) safety policy enforcement for processing ([ApplyPolicy](#page-86-4)) from Vehicle State Manager.c*[\(RS\\_-](#page-20-0)*

**[SWS\_UCM\_01209]**{DRAFT} **Trigger on kProcessing state** dOn transition to kProcessing state, [UCM Master](#page-8-6) shall start or resume processing the software packages ([ProcessSwPackage](#page-73-0)) ready for processing according to the campaign orches-

<span id="page-50-1"></span>**[SWS\_UCM\_00210]**{DRAFT} **Transferring of software packages on kProcess-Approving or kProcessing state** dIf [UCM Master](#page-8-6) is in kProcessApproving or kProcessing state, [UCM Master](#page-8-6) shall transfer software packages to the UCM subordinates according to the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_-](#page-22-0)*

**[SWS\_UCM\_01211]**{DRAFT} **Trigger on kActivateApproving state** dOn transition to kActivateApproving state, [UCM Master](#page-8-6) shall request if required (campaign orchestration) approval for activating ([DriverNotification](#page-84-1)) from the Vehicle Driver Application and request if required (campaign orchestration) safety policy enforcement for activating ([ApplyPolicy](#page-86-4)) from Vehicle State Manager.c

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Master](#page-8-6) startup if no recovery is required.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

intended or unintended reboot.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00042\)](#page-22-1)*

<span id="page-50-0"></span>**7.2.6.1 States**

*[RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-50-8"></span>*[00043\)](#page-22-0)*

51 of 122

<span id="page-50-5"></span>*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00038\)](#page-21-3)*

<span id="page-50-7"></span>*[UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00038\)](#page-21-3)*

tration.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-50-9"></span>*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00038\)](#page-21-3)*

Management

**[SWS\_UCM\_01212]**{DRAFT} **Trigger on kActivating state** dOn transition to kActivating state, [UCM Master](#page-8-6) shall activate the software ([Activate](#page-75-0)) according to

<span id="page-51-2"></span>**[SWS\_UCM\_01213]**{DRAFT} **Trigger on kVehicleChecking state** dOn transition to kVehicleChecking state, [UCM Master](#page-8-6) shall first perform checks (OEM specific)

[UCM Master](#page-8-6) may be responsible for performing post-activation checks, interfacing with an application performing such checks, confirming backend is still reachable and

<span id="page-51-3"></span>**[SWS\_UCM\_01214]**{DRAFT} **Final action on kVehicleChecking state** dIf [UCM](#page-8-6) [Master](#page-8-6) is in kVehicleChecking state and the post-activation checks (OEM specific) are successful, [UCM Master](#page-8-6) shall secondly commit ([Finish](#page-75-2)) the software on all

<span id="page-51-4"></span>**[SWS\_UCM\_01215]**{DRAFT} **Trigger on kRollingBack state** dOn transition to kRollingBack state, [UCM Master](#page-8-6) shall first rollback (RollingBack) the software

<span id="page-51-5"></span>**[SWS\_UCM\_01216]**{DRAFT} **Final action on kRollingBack state** dIf [UCM Mas](#page-8-6)[ter](#page-8-6) is in kRollingBack state and the rollback of software on all UCM subordinates is successful (successful RollingBack and transition from kRollingBack to kRolledBack), [UCM Master](#page-8-6) shall secondly commit ([Finish](#page-75-2)) the software on all

<span id="page-51-6"></span>**[SWS\_UCM\_01217]**{DRAFT} **Monitoring of UCM subordinates** d[UCM Master](#page-8-6) shall monitor the state of the UCM subordinates during a campaign.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

<span id="page-51-1"></span>**[SWS\_UCM\_01218]**{DRAFT} **Transition from kIdle state to kSyncing state** dIf [UCM Master](#page-8-6) is in kIdle state, [UCM Master](#page-8-6) shall enter the kSyncing state on a request to [GetSwClusterInfo](#page-78-1) or [SwPackageInventory](#page-78-2).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_-](#page-19-3)*

**[SWS\_UCM\_01219]**{DRAFT} **Transition from kSyncing state to kIdle state** dIf [UCM Master](#page-8-6) is in kSyncing state, [UCM Master](#page-8-6) shall enter the kIdle state on com-

<span id="page-51-8"></span>**[SWS\_UCM\_01220]**{DRAFT} **Transition from kIdle state to kVehiclePackage-Transferring state** dIf [UCM Master](#page-8-6) is in kIdle state, [UCM Master](#page-8-6) shall enter the kVehiclePackageTransferring state on successful completion of [TransferVe-](#page-79-0)

<span id="page-51-9"></span>**[SWS\_UCM\_01221]**{DRAFT} **Transition from kVehiclePackageTransferring state to kIdle state** dIf [UCM Master](#page-8-6) is in kVehiclePackageTransferring state,

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

pletion of [GetSwClusterInfo](#page-78-1) or [SwPackageInventory](#page-78-2).c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00043\)](#page-22-0)*

to assess the post-activation state of the vehicle.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

UCM subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

UCM subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

on all UCM subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

further updates are still possible.

<span id="page-51-0"></span>**7.2.6.2 States Transitions**

[hiclePackage](#page-79-0).c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

<span id="page-51-7"></span>*[UCM\\_00033\)](#page-19-3)*

52 of 122

Management

[UCM Master](#page-8-6) shall enter the kIdle state on unsuccessful completion of Transfer-Exit ([Vehicle Package](#page-8-10)) or successful completion of DeleteTransfer ([Vehicle](#page-8-10)

<span id="page-52-0"></span>**[SWS\_UCM\_01222]**{DRAFT} **Transition from kVehiclePackageTransferring state to kTransferring state** dIf [UCM Master](#page-8-6) is in kVehiclePackageTransferring state, [UCM Master](#page-8-6) shall enter the kTransferring state on successful completion of [TransferExit](#page-81-0) ([Vehicle Package](#page-8-10)) if no driver approval or safety policy enforcement is required for transferring.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2)*

<span id="page-52-1"></span>**[SWS\_UCM\_01223]**{DRAFT} **Transition from kVehiclePackageTransferring state to kTransferApproving state** dIf [UCM Master](#page-8-6) is in kVehiclePackage-Transferring state, [UCM Master](#page-8-6) shall enter the kTransferApproving state on successful completion of [TransferExit](#page-81-0) ([Vehicle Package](#page-8-10)) and driver approval or safety policy enforcement is required for transferring.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_-](#page-21-2)*

**[SWS\_UCM\_01224]**{DRAFT} **Transition from kTransferApproving state to kTransferring state** dIf [UCM Master](#page-8-6) is in kTransferApproving state, [UCM](#page-8-6) [Master](#page-8-6) shall enter the kTransferring state on a positive feedback (return value of [DriverNotification](#page-84-1) is true) from the Vehicle Driver Application if driver approval is required and on a positive feedback (value of [SafeToUpdate](#page-85-3) field is true) from the Vehicle State Manager if safety policy enforcement is required.c*[\(RS\\_-](#page-20-0)*

<span id="page-52-3"></span>**[SWS\_UCM\_01225]**{DRAFT} **Transition from kTransferApproving state to kIdle state** dIf [UCM Master](#page-8-6) is in kTransferApproving state, [UCM Master](#page-8-6) shall enter the kIdle state on successful cancellation request ([Cancel](#page-82-0)) and completion.c

**[SWS\_UCM\_01226]**{DRAFT} **Transition from kTransferring state to kTransferApproving state** dIf [UCM Master](#page-8-6) is in kTransferring state, [UCM Master](#page-8-6) shall enter the kTransferApproving state on a negative feedback (value of [Safe-](#page-85-3)[ToUpdate](#page-85-3) field is false) from the Vehicle State Manager if safety policy en-

<span id="page-52-5"></span>**[SWS\_UCM\_01227]**{DRAFT} **Transition from kTransferring state to kIdle state** dIf [UCM Master](#page-8-6) is in kTransferring state, [UCM Master](#page-8-6) shall enter the kIdle state on successful cancellation request ([Cancel](#page-82-0)) and completion.c*[\(RS\\_UCM\\_-](#page-20-0)*

**[SWS\_UCM\_01228]**{DRAFT} **Transition from kTransferring state to kProcessing state** dIf [UCM Master](#page-8-6) is in kTransferring state and any software packages are ready for processing (successful completion of [TransferExit](#page-72-0) or processing started by [ProcessSwPackage](#page-73-0) call) according to the campaign orchestration, [UCM Master](#page-8-6) shall enter the kProcessing state if no driver approval of safety policy enforcement is required.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00038,](#page-21-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Package](#page-8-10)).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00039\)](#page-21-0)*

*[UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00038\)](#page-21-3)*

forcement is required.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

*[RS\\_UCM\\_00038\)](#page-21-3)*

<span id="page-52-2"></span>*[00037,](#page-21-2) [RS\\_UCM\\_00038\)](#page-21-3)*

<span id="page-52-4"></span>*[\(RS\\_UCM\\_00035\)](#page-20-0)*

<span id="page-52-6"></span>*[00035\)](#page-20-0)*

53 of 122

<span id="page-52-7"></span>*[RS\\_UCM\\_00043\)](#page-22-0)*

Management

**[SWS\_UCM\_01229]**{DRAFT} **SafetyPolicy while processing stream** dIn the case there is transition from kTransferring state to kProcessing state, the SafetyPolicy for kProcessing state shall apply even though there are [Software Packages](#page-8-9) transferring.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)* Integrator should make sure in this use case that safety policy for Processing will also cover safety approach of transfer-

<span id="page-53-0"></span>**[SWS\_UCM\_01230]**{DRAFT} **Transition from kTransferring state to kProcessApproving state** dIf [UCM Master](#page-8-6) is in kTransferring state and any software packages are ready for processing (successful completion of [TransferExit](#page-72-0) or streaming required) according to the campaign orchestration, [UCM Master](#page-8-6) shall enter the kProcessing state if driver approval of safety policy enforcement is required.c

**[SWS\_UCM\_01231]**{DRAFT} **Transition from kProcessApproving state to kProcessing state** dIf [UCM Master](#page-8-6) is in kProcessApproving state, [UCM Master](#page-8-6) shall enter the kProcessing state on a positive feedback (return value of [Driver-](#page-84-1)[Notification](#page-84-1) is true) from the Vehicle Driver Application if driver approval is required and on a positive feedback (value of [SafeToUpdate](#page-85-3) field is true) of the Vehicle State Manager if safety policy enforcement is required.c*[\(RS\\_UCM\\_-](#page-20-0)*

**[SWS\_UCM\_01232]**{DRAFT} **Transition from kProcessApproving state to kIdle state** dIf [UCM Master](#page-8-6) is in kProcessApproving state, [UCM Master](#page-8-6) shall enter the kIdle state on successful cancellation request ([Cancel](#page-82-0)) and completion.c*[\(RS\\_-](#page-20-0)*

**[SWS\_UCM\_01233]**{DRAFT} **Transition from kProcessing state to kProcess-Approving state** dIf [UCM Master](#page-8-6) is in kProcessing state, [UCM Master](#page-8-6) shall enter the kProcessApproving state on a negative feedback (value of [SafeToUpdate](#page-85-3) field is false) from the Vehicle State Manager if safety policy enforcement is

<span id="page-53-4"></span>**[SWS\_UCM\_01234]**{DRAFT} **Transition from kProcessing state to kActivating state** dIf [UCM Master](#page-8-6) is in kProcessing state and all software packages of the campaign have been successfully (successful [ProcessSwPackage](#page-73-0)) processed and all UCM subordinates part to the campaign are in the kReady state, [UCM Master](#page-8-6) shall enter the kActivating state if no driver approval or safety policy enforcement

<span id="page-53-5"></span>**[SWS\_UCM\_01235]**{DRAFT} **Transition from kProcessing state to kActivateApproving state** dIf [UCM Master](#page-8-6) is in kProcessing state and all software packages of the campaign have been successfully (successful [ProcessSwPack](#page-73-0)[age](#page-73-0)) processed and all UCM subordinates part to the campaign are in the kReady state, [UCM Master](#page-8-6) shall enter the kActivateApproving state if driver approval or safety policy enforcement is required.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_-](#page-21-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

is required.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00038\)](#page-21-3)*

<span id="page-53-1"></span>*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00038,](#page-21-3) [RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-53-2"></span>*[00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00038\)](#page-21-3)*

ring.

<span id="page-53-3"></span>*[UCM\\_00035\)](#page-20-0)*

<span id="page-53-6"></span>*[UCM\\_00038\)](#page-21-3)*

54 of 122

required.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

Management

**[SWS\_UCM\_01236]**{DRAFT} **Transition from kProcessing state to kIdle state** dIf [UCM Master](#page-8-6) is in kProcessing state, [UCM Master](#page-8-6) shall enter the kIdle state on successful cancellation request ([Cancel](#page-82-0)) and completion.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

<span id="page-54-0"></span>**[SWS\_UCM\_01237]**{DRAFT} **Transition from kActivateApproving state to kActivating state** dIf [UCM Master](#page-8-6) is in kActivateApproving state, [UCM Mas](#page-8-6)[ter](#page-8-6) shall enter the kActivating state on a positive feedback (return value of [DriverNotification](#page-84-1) is true) from the Vehicle Driver Application if driver approval is required and on a positive feedback (value of [SafeToUpdate](#page-85-3) field is true) from the Vehicle State Manager if safety policy enforcement is required.c*[\(RS\\_-](#page-20-0)*

**[SWS\_UCM\_01238]**{DRAFT} **Transition from kActivateApproving state to kIdle state** dIf [UCM Master](#page-8-6) is in kActivateApproving state, [UCM Master](#page-8-6) shall enter the kIdle state on successful cancellation request ([Cancel](#page-82-0)) and completion.c

**[SWS\_UCM\_01239]**{DRAFT} **Transition from kActivating state to kRolling-Back state** dIf [UCM Master](#page-8-6) is in kActivating state, [UCM Master](#page-8-6) shall enter the kRollingBack state if any UCM subordinates part of the campaign unsuccessfully (unsuccessful [Activate](#page-75-0) and transition from kVerifying to kRollingBack) com-

<span id="page-54-3"></span>**[SWS\_UCM\_01240]**{DRAFT} **Transition from kActivating state to kVehicleChecking state** dIf [UCM Master](#page-8-6) is in kActivating state, [UCM Master](#page-8-6) shall enter the kRollingBack state if all UCM subordinates part of the campaign successfully (successful [Activate](#page-75-0) and transition from kVerifying to kActivated)

<span id="page-54-4"></span>**[SWS\_UCM\_01241]**{DRAFT} **Transition from kVehicleChecking state to kRollingBack state** dIf [UCM Master](#page-8-6) is in kVehicleChecking state and the post-activation checks (OEM specific) are unsuccessful, [UCM Master](#page-8-6) shall enter the

<span id="page-54-5"></span>**[SWS\_UCM\_01242]**{DRAFT} **Transition from kVehicleChecking state to kIdle state** dIf [UCM Master](#page-8-6) is in kVehicleChecking state and all UCM subordinates part of the campaign transitioned from kCleaningUp to kIdle, [UCM Master](#page-8-6) shall enter

<span id="page-54-6"></span>**[SWS\_UCM\_01243]**{DRAFT} **Transition from kRollingBack state to kIdle state** dIf [UCM Master](#page-8-6) is in kRollingBack state and all UCM subordinates part of the campaign transitioned from kCleaningUp to kIdle, [UCM Master](#page-8-6) shall enter the kIdle

<span id="page-54-7"></span>**[SWS\_UCM\_01244]**{DRAFT} **Cancellation of an update campaign shall be possible** d[UCM Master](#page-8-6) shall provide method [Cancel](#page-82-0) to any of its client to cancel from kTransferring, kTransferApproving, kProcessApproving or kProcessing

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-54-1"></span>*[UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00038\)](#page-21-3)*

completed activation.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

<span id="page-54-2"></span>*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

pleted activation.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

kRollingBack state.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

the kIdle state.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

state.c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

55 of 122

Management

[Cancel](#page-82-0) method could be used at garage to unlock a blocked update. Details on action by [UCM Master](#page-8-6), like cleaning up the several [UCM](#page-8-2)s, changing [AUTOSAR Adaptive](#page-8-1)

**[SWS\_UCM\_01245]**{DRAFT} **Cancellation during activation shall be possible** [d](#page-8-6) [UCM Master](#page-8-6) shall provide method [Cancel](#page-82-0) to any of its client to cancel from kActi-

In case an update campaign was cancelled, a new update campaign could use again the already transferred [Software Packages](#page-8-9). [UCM Master](#page-8-6) could list transferred

<span id="page-55-4"></span>**[SWS\_UCM\_01246]**{DRAFT} **Unreachable UCM during update campaign** dIn case a [UCM](#page-8-2) is not reachable by [UCM Master](#page-8-6) during an update campaign (from kTransferring, kTransferApproving, kProcessApproving or kProcessing), [UCM](#page-8-6) [Master](#page-8-6) shall cancel and go back to kIdle.c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

After campaign is finished (finish method has been sent to all [UCM](#page-8-2) subordinates), [UCM Master](#page-8-6) should report to [Backend](#page-8-16) server status of the vehicle, with for instance

**[SWS\_UCM\_01247]**{DRAFT} **Method to read History Report** d[UCM Master](#page-8-6) shall provide a method [GetHistory](#page-83-3) to retrieve all actions that have been performed by

<span id="page-55-2"></span>**[SWS\_UCM\_01248]**{DRAFT} **Content of History Report** d[UCM Master](#page-8-6) shall save activation time and activation result of processed [Vehicle Packages](#page-8-10) in the history.c

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-55-1"></span>updated information of [Software Clusters](#page-8-7) present in vehicle.

[UCM Master](#page-8-6) in a specific time window.c*[\(RS\\_UCM\\_00034\)](#page-19-4)*

vating or kActivateApproving).c*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00037\)](#page-21-2)*

[Software Packages](#page-8-9) by calling the [UCM](#page-8-2) subordinates with getSwPackages.

<span id="page-55-3"></span>[Platform](#page-8-1) states, etc. are implementation specific.

<span id="page-55-0"></span>**7.2.7 Campaign Reporting**

*[\(RS\\_UCM\\_00034\)](#page-19-4)*

56 of 122

Management

Software Package B

Software Package Manifest

Software Package manifest B

Signed container

SoftwareCluster Executables

Data

<span id="page-56-0"></span>**7.2.8 Content of Vehicle Package**

Software Package A

SoftwareCluster Executables

Data

Software Package Manifest

Vehicle Package

contains only one [Vehicle Package](#page-8-10) [Manifest](#page-8-11).

overwriting default [UCM Master](#page-8-6) for this specific campaign.

be contained in Vehicle Package manifest:

57 of 122

Signed container

Software Package manifest A

OEM authentication tag

Vehicle Package manifest

**Figure 7.8: Vehicle package overview**

A [Vehicle Package](#page-8-10) is typically assembled by an OEM [Backend](#page-8-16). A [Vehicle](#page-8-10) [Package](#page-8-10) has to be modelled as a so-called [VehiclePackage](#page-102-0) which describes the content of the [Vehicle Package](#page-8-10). It contains a collection of [Software Pack](#page-8-9)[age](#page-8-9) [Manifest](#page-8-11)s extracted from [Backend](#page-8-16) packages stored in the [Backend](#page-8-16) database. These [Software Package](#page-8-9)s have to be modelled as a so-called [SoftwarePack](#page-101-0)[age](#page-101-0) which describes the content of the [Software Package](#page-8-9). A [Vehicle Package](#page-8-10)

It is possible that within an update campaign, several [Machine](#page-8-19) or [ECU](#page-8-5)s need to be updated/installed/removed by groups. Some [Software Clusters](#page-8-7) could require reboot of [Machine](#page-8-19) or [ECU](#page-8-5), some just a restart of [Adaptive Application](#page-8-4) or nothing (waiting passively for next reboot) to get activated. To optimize a campaign or fulfil dependencies, it could be required to activate [Software Clusters](#page-8-7) one after the other or several at once. To support all possible campaigns, the [Vehicle Pack](#page-8-10)[age](#page-8-10) includes a model describing this coordination. It also contains a way to identify the several involved [UCM](#page-8-2)s for packages distribution within the vehicle and potentially

You can find below for information purpose a description of the information that must

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Manifests Manifests

Authentication tag Authentication tag

Signed container

Management

• Dependencies: dependencies between [Software Clusters](#page-8-7) that will overrule the already defined dependencies in [Software Package](#page-8-9) [Manifest](#page-8-11). Typically used by vehicle systems integrator to add dependencies related to vehicle systems that [Software Package](#page-8-9) supplier is not aware of. Modelled by inheritance of [SoftwareActivationDependency](#page-99-1), also used by [SoftwareCluster](#page-99-0).

• Repository: uri, repository or diagnostic address, for history, tracking and security

• Vehicle Driver notifications: it might be needed to ask vehicle driver if [UCM Mas](#page-8-6)[ter](#page-8-6) can start transferring [Software Packages](#page-8-9), processing it and activating it

• Safety policy: safety policy index to be used as argument to subscribe a field to vehicle safety manager. With this field, [UCM Master](#page-8-6) will be informed at any time

• Campaign orchestration: You can refer to [\[9\]](#page-9-11) for more details. This campaign model allows to group activation of several [UCM](#page-8-2)s and group [Software Pack-](#page-8-9)

<span id="page-57-3"></span>**[SWS\_UCM\_01301]**{DRAFT} **[Vehicle Package](#page-8-10) authentication** d[Vehicle](#page-8-10) [Package](#page-8-10) shall be authenticated by [UCM Master](#page-8-6) before any transfer of [Software](#page-8-9)

<span id="page-57-4"></span>**[SWS\_UCM\_01302]**{DRAFT} **[Vehicle Package](#page-8-10) authentication failure** dIn case [Vehicle Package](#page-8-10) authentication fails at transferExit call, [UCM Master](#page-8-6) shall raise the [ApplicationError](#page-8-13) [AuthenticationFailed](#page-87-7).c*[\(RS\\_UCM\\_00039,](#page-21-0) [RS\\_-](#page-22-0)*

<span id="page-57-2"></span>**[SWS\_UCM\_01303]**{DRAFT} **Dependencies between [Software Packages](#page-8-9)** d[UCM](#page-8-6) [Master](#page-8-6) shall check dependencies based on [Vehicle Package](#page-8-10) [Manifest](#page-8-11)s and [Software Packages](#page-8-9) [Manifest](#page-8-11)s before an transfer of [Software Packages](#page-8-9).c

The methods GetSwClusterInfo, SwPackageInventory and GetHistory could use pri-

**[SWS\_UCM\_01304]**{DRAFT} **Confidential information protection** dThe methods GetSwClusterInfo, SwPackageInventory and GetHistory shall only be called over secure communication channel providing confidentiality protection.c*[\(RS\\_UCM\\_00033\)](#page-19-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

but also inform him of the necessary safety requirements if applicable.

purposes

*[UCM\\_00043\)](#page-22-0)*

58 of 122

• Vehicle description: vehicle description

of campaign if vehicle safety is met or not.

[ages](#page-8-9) processing and transferring.

*[\(RS\\_UCM\\_00035,](#page-20-0) [RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-57-1"></span>vate or confidential information.

[Packages](#page-8-9).c*[\(RS\\_UCM\\_00039,](#page-21-0) [RS\\_UCM\\_00043\)](#page-22-0)*

<span id="page-57-0"></span>**7.2.9 Vehicle update security and confidentiality**

• [UCM Master](#page-8-6) identifiers list: defines backup [UCM Master](#page-8-6)s

Management

<span id="page-58-0"></span>**8 API specification**

59 of 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

There are no APIs defined in this release.

Management

<span id="page-59-0"></span>**9 Service Interfaces**

This chapter lists all types provided by the [UCM](#page-8-2).

*Description* UCM Module Instantiation Identifier.

<span id="page-59-6"></span>**[SWS\_UCM\_00031]**{DRAFT} **TransferIdType table** d

<span id="page-59-5"></span>**[SWS\_UCM\_00071]**{DRAFT} **SwNameType table** d

<span id="page-59-7"></span>**[SWS\_UCM\_00173]**{DRAFT} **UCMIdentifierType table** d

<span id="page-59-9"></span>**Table 9.1: Implementation Data Type - UCMIdentifierType**

*Description* Represents a handle identifier used to reference a particular transfer request.

<span id="page-59-8"></span>**Table 9.2: Implementation Data Type - TransferIdType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-59-1"></span>**9.1 Type definitions**

<span id="page-59-2"></span>**9.1.1 UCMIdentifierType**

*Name* UCMIdentifierType

*Kind* STRING *Derived from* -

c*[\(RS\\_UCM\\_00036\)](#page-21-1)*

<span id="page-59-3"></span>**9.1.2 TransferIdType**

*Name* TransferIdType *Kind* ARRAY *Array size* 16

c*[\(RS\\_UCM\\_00019,](#page-17-0) [RS\\_UCM\\_00025\)](#page-18-3)*

*Subelements* uint8\_t

*Derived from* -

<span id="page-59-4"></span>**9.1.3 SwNameType**

60 of 122

Management

*Name* SwNameType *Kind* STRING *Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

<span id="page-60-0"></span>**9.1.4 SwNameVectorType**

*Name* SwNameVectorType

<span id="page-60-1"></span>**9.1.5 StrongRevisionLabelString**

*Kind* STRING *Derived from* -

<span id="page-60-2"></span>**9.1.6 SwNameVersionType**

*Name* StrongRevisionLabelString

*Description* SoftwareCluster (SoftwarePackage) version.

<span id="page-60-5"></span>**[SWS\_UCM\_00176]**{DRAFT} **SwNameVersionType table** d

*Kind* VECTOR *Subelements* [SwNameType](#page-60-6)

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

61 of 122

*Description* SoftwareCluster (SoftwarePackage) name.

<span id="page-60-3"></span>**[SWS\_UCM\_00174]**{DRAFT} **SwNameVectorType table** d

*Description* Represents a dynamic size array of Software Cluster names.

<span id="page-60-4"></span>**[SWS\_UCM\_00175]**{DRAFT} **StrongRevisionLabelString table** d

<span id="page-60-6"></span>**Table 9.3: Implementation Data Type - SwNameType**

<span id="page-60-8"></span>**Table 9.4: Implementation Data Type - SwNameVectorType**

<span id="page-60-7"></span>**Table 9.5: Implementation Data Type - StrongRevisionLabelString**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

*Name* SwNameVersionType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-60-6)

<span id="page-61-0"></span>**9.1.7 SwNameVersionVectorType**

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

<span id="page-61-1"></span>**9.1.8 ByteVectorType**

*Derived from* -

<span id="page-61-2"></span>**9.1.9 SwPackageStateType**

c*[\(RS\\_UCM\\_00025\)](#page-18-3)*

62 of 122

*Name* ByteVectorType *Kind* VECTOR *Subelements* uint8\_t

*Name* SwNameVersionVectorType

*Subelements* [SwNameVersionType](#page-61-6)

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

<span id="page-61-6"></span>Version [StrongRevisionLabelString](#page-60-7)

<span id="page-61-4"></span>**[SWS\_UCM\_00177]**{DRAFT} **SwNameVersionVectorType table** d

*Description* Represents a dynamic size array of Software Name and Version

<span id="page-61-5"></span>**[SWS\_UCM\_00032]**{DRAFT} **ByteVectorType table** d

<span id="page-61-3"></span>**[SWS\_UCM\_00038]**{DRAFT} **SwPackageStateType table** d

*Description* Byte vector representing raw data.

*Description* Represents the information of a Software Package (Software Cluster) name and version. **Table 9.6: Implementation Data Type - SwNameVersionType**

<span id="page-61-8"></span>**Table 9.7: Implementation Data Type - SwNameVersionVectorType**

<span id="page-61-7"></span>**Table 9.8: Implementation Data Type - ByteVectorType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

*Name* SwPackageStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

kProcessingStream 0x04 Software package is being processed from a stream.

<span id="page-62-5"></span>Version [StrongRevisionLabelString](#page-60-7)

ConsecutiveBytesReceived uint64\_t ConsecutiveBlocksReceived uint64\_t

**Table 9.10: Implementation Data Type - SwPackageInfoType**

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

TransferID [TransferIdType](#page-59-8)

State [SwPackageStateType](#page-62-4)

<span id="page-62-3"></span>**[SWS\_UCM\_00040]**{DRAFT} **SwPackageInfoVectorType table** d

kProcessed 0x03 Software package processing finished.

<span id="page-62-2"></span>**[SWS\_UCM\_00039]**{DRAFT} **SwPackageInfoType table** d

*Description* Represents the information of a Software Package.

kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

**Table 9.9: Implementation Data Type - SwPackageStateType**

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-4)*

*Derived from* uint8\_t

<span id="page-62-0"></span>**9.1.10 SwPackageInfoType**

*Derived from* -

<span id="page-62-1"></span>**9.1.11 SwPackageInfoVectorType**

*[UCM\\_00012\)](#page-16-4)*

63 of 122

*Name* SwPackageInfoType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-60-6)

*[UCM\\_00012\)](#page-16-4)*

<span id="page-62-4"></span>Management

*Name* SwPackageInfoVectorType

*Description* Represents a dynamic size array of Software Packages

<span id="page-63-2"></span>**[SWS\_UCM\_00077]**{DRAFT} **SwClusterStateType table** d

<span id="page-63-3"></span>**[SWS\_UCM\_00078]**{DRAFT} **SwClusterInfoType table** d

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

**Table 9.12: Implementation Data Type - SwClusterStateType**

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-4)*

kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdated 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that has been removed.

<span id="page-63-5"></span>Version [StrongRevisionLabelString](#page-60-7)

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

State [SwClusterStateType](#page-63-4)

<span id="page-63-4"></span>and installation has finished.

**Table 9.11: Implementation Data Type - SwPackageInfoVectorType**

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-4)*

*Subelements* [SwPackageInfoType](#page-62-5)

*Kind* VECTOR

<span id="page-63-0"></span>**9.1.12 SwClusterStateType**

*Derived from* uint8\_t

*Name* SwClusterStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Derived from* -

*[UCM\\_00012\)](#page-16-4)*

*[UCM\\_00012\)](#page-16-4)*

64 of 122

<span id="page-63-1"></span>**9.1.13 SwClusterInfoType**

*Derived from* -

*Name* SwClusterInfoType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-60-6) <span id="page-63-6"></span>Management

4

**Table 9.13: Implementation Data Type - SwClusterInfoType**

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-4)*

<span id="page-64-5"></span>**Table 9.14: Implementation Data Type - SwClusterInfoVectorType**

c*[\(RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_UCM\\_00011,](#page-16-0) [RS\\_-](#page-16-4)*

**Table 9.15: Implementation Data Type - LogLevelType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* Represents the information of a SoftwareCluster.

<span id="page-64-2"></span>**[SWS\_UCM\_00079]**{DRAFT} **SwClusterInfoVectorType table** d

*Description* Represents a dynamic size array of SoftwareClusters

<span id="page-64-3"></span>**[SWS\_UCM\_00041]**{DRAFT} **LogLevelType table** d

*Description* Represents the severity of the log messages.

kOff 0x00 Logging is deactivated.

kFatal 0x01 Only fatal messages are logged.

kError 0x02 Only messages up to error level are logged. kWarning 0x03 Only messages up to warning level are logged. kInfo 0x04 Only messages up to info level are logged. kDebug 0x05 Only messages up to debug level are logged. kVerbose 0x06 Only messages up to verbose level are logged.

*Range / Symbol Limit Description*

*[UCM\\_00012\)](#page-16-4)*

*[UCM\\_00012\)](#page-16-4)*

<span id="page-64-0"></span>**9.1.14 SwClusterInfoVectorType**

*Kind* VECTOR

*Derived from* -

<span id="page-64-1"></span>**9.1.15 LogLevelType**

c*[\(RS\\_UCM\\_00022\)](#page-17-4)*

65 of 122

<span id="page-64-4"></span>*Name* LogLevelType *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

*Name* SwClusterInfoVectorType

*Subelements* [SwClusterInfoType](#page-63-5)

Management

<span id="page-65-0"></span>**9.1.16 LogEntryType**

*Derived from* -

c*[\(RS\\_UCM\\_00022\)](#page-17-4)*

<span id="page-65-1"></span>**9.1.17 LogVectorType**

*Derived from* -

c*[\(RS\\_UCM\\_00022\)](#page-17-4)*

66 of 122

*Name* LogVectorType *Kind* VECTOR *Subelements* [LogEntryType](#page-65-6)

<span id="page-65-2"></span>**9.1.18 PackageManagerStatusType**

*Derived from* uint8\_t

*Name* PackageManagerStatusType *Kind* TYPE\_REFERENCE

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

*Name* LogEntryType *Kind* STRUCTURE

*Subelements* LogLevel [LogLevelType](#page-64-4)

<span id="page-65-3"></span>**[SWS\_UCM\_00042]**{DRAFT} **LogEntryType table** d

*Description* Represents a single log message with a log level.

<span id="page-65-4"></span>**[SWS\_UCM\_00043]**{DRAFT} **LogVectorType table** d

*Description* Represents a list of log messages.

<span id="page-65-6"></span>Message LogMessageType

**Table 9.16: Implementation Data Type - LogEntryType**

<span id="page-65-8"></span>**Table 9.17: Implementation Data Type - LogVectorType**

kIdle 0x00 UCM is ready to start processing if software packages are present. kReady 0x01 UCM has processed one or several packages and waits for additional

kProcessing 0x02 UCM is currently in the middle of processing a Software Package, i.e.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-65-7"></span>packages, activation or reversion of processed packages.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

a client has called ProcessSwPackage.

<span id="page-65-5"></span>**[SWS\_UCM\_00044]**{DRAFT} **PackageManagerStatusType table** d

Management

4 kActivating 0x03 UCM is performing the dependency check and preparing the activation

kActivated 0x04 Software changes introduced with processed Software Packages has

kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

kVerifying 0x08 UCM (via State Management) is checking that the processed

**Table 9.18: Implementation Data Type - PackageManagerStatusType**

<span id="page-66-4"></span>**Table 9.19: Implementation Data Type - ActionType**

<span id="page-66-5"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kCleaningUp 0x07 Making sure that the system is in a clean state.

c*[\(RS\\_UCM\\_00024,](#page-18-4) [RS\\_UCM\\_00026\)](#page-18-0)*

*Name* ActionType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

<span id="page-66-2"></span>**[SWS\_UCM\_00132]**{DRAFT} **ActionType table** d

kUpdate 0x00 Update of a SoftwareCluster.

<span id="page-66-3"></span>**[SWS\_UCM\_00133]**{DRAFT} **ResultType table** d

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kSuccessfull 0x00 UCM's action was successful.

kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

<span id="page-66-0"></span>**9.1.19 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-19-1)*

<span id="page-66-1"></span>**9.1.20 ResultType**

67 of 122

*Name* ResultType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

of the processed Software packages.

packages have been properly restarted.

been deactivated and original software is executed.

been activated and executed.

Management

4

**Table 9.20: Implementation Data Type - ResultType**

kFailed 0x01 UCM's action failed.

<span id="page-67-3"></span>**[SWS\_UCM\_00134]**{DRAFT} **GetHistoryType table** d

<span id="page-67-4"></span>**[SWS\_UCM\_00135]**{DRAFT} **GetHistoryType table** d

<span id="page-67-5"></span>**[SWS\_UCM\_01177]**{DRAFT} **CampaignStateType table** d

<span id="page-67-6"></span>Name [SwNameType](#page-60-6)

Action [ActionType](#page-66-4) Resolution [ResultType](#page-66-5)

Version [StrongRevisionLabelString](#page-60-7)

*Description* Time refers to the activation time of the software cluster. It is represented in milliseconds of UCM's action resolution since 01.01.1970 (UTC). **Table 9.21: Implementation Data Type - GetHistoryType**

<span id="page-67-7"></span>**Table 9.22: Implementation Data Type - GetHistoryVectorType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

c*[\(RS\\_UCM\\_00032\)](#page-19-1)*

<span id="page-67-0"></span>**9.1.21 GetHistoryType**

*Derived from* -

<span id="page-67-1"></span>**9.1.22 GetHistoryVectorType**

*Kind* VECTOR

*Derived from* -

<span id="page-67-2"></span>**9.1.23 CampaignStateType**

c*[\(RS\\_UCM\\_00032\)](#page-19-1)*

68 of 122

*Name* GetHistoryVectorType

*Subelements* [GetHistoryType](#page-67-6)

*Description* Represents a list of UCM actions

c*[\(RS\\_UCM\\_00032\)](#page-19-1)*

*Name* GetHistoryType *Kind* STRUCTURE *Subelements* Time uint64\_t Management

<span id="page-68-4"></span>Info) or computing the list of SWCLs to install (SwPackageInventory).

ongoing. The transferring of software packages may still occur.

*Name* CampaignStateType *Kind* TYPE\_REFERENCE

*Description* Represents the status of Campaign. *Range / Symbol Limit Description*

kIdle 0x00 UCM Master is ready to start a software update campaign.

kVehiclePackageTransferring 0x02 A vehicle package is being transferred to UCM Master.

kSyncing 0x01 UCM master is providing the list of installed SWCLs (GetSwCluster

kTransferApproving 0x03 A driver approval and/or a safety policy application for transferring is pending. kTransferring 0x04 UCM Master is transferring software packages to the UCM subordinates. kProcessApproving 0x05 A driver approval and/or a safety policy application for processing is pending. kProcessing 0x06 The processing of software packages on UCM subordinates is

kActivateApproving 0x07 A driver approval and/or a safety policy application for activation is pending. kActivating 0x08 The activation of SWCLs on UCM subordinates is ongoing. kVehicleChecking 0x09 UCM Master is performing post-activation checks (OEM specific). kRollingBack 0x10 UCM Master is rolling-back the activated SWCLs on the UCM subordinates. **Table 9.23: Implementation Data Type - CampaignStateType**

<span id="page-68-5"></span>**Table 9.24: Implementation Data Type - SafetyPolicyType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Derived from* uint8\_t

c*[\(RS\\_UCM\\_00032\)](#page-19-1)*

c*[\(RS\\_UCM\\_00002\)](#page-14-1)*

69 of 122

<span id="page-68-0"></span>**9.1.24 SafetyPolicyType**

*Name* SafetyPolicyType

*Description* The type of the Safety Policy.

*Kind* STRING *Derived from* -

<span id="page-68-1"></span>**9.2 Service Interfaces**

<span id="page-68-2"></span>**9.2.1 Provided Service Interfaces**

<span id="page-68-3"></span>**[SWS\_UCM\_01114]**{DRAFT} **SafetyPolicyType table** d

This chapter lists all provided service interfaces of the [UCM](#page-8-2).

Management

<span id="page-69-0"></span>**9.2.1.1 Package Management**

*Name* PackageManagement

*Name* PackageManagement *NameSpace* ara::ucm::pkgmgr

*Name* CurrentStatus

*Name* GetSwClusterInfo

<span id="page-69-5"></span>SwInfo

*Variation*

*Direction* OUT

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Description* The current status of UCM. *Type* [PackageManagerStatusType](#page-65-7)

**[SWS\_UCM\_00073]**{DRAFT} **ProvidedPort PackageManagement** d

*Kind* ProvidedPort *Interface* [PackageManagement](#page-69-1)

**[SWS\_UCM\_00131]**{DRAFT} **ProvidedInterface PackageManagement** d

**Table 9.25: Port - PackageManagement**

<span id="page-69-4"></span><span id="page-69-1"></span>**Table 9.26: Service Interfaces - PackageManagement**

**Table 9.27: Service Interface PackageManagement - Field: CurrentStatus**

*Description* List of installed SoftwareClusters that are in state kPresent.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-64-5)

<span id="page-69-2"></span>Port

*Description Variation*

c*[\(RS\\_UCM\\_00001\)](#page-14-2)*

<span id="page-69-3"></span>Service Interface

Fields

Methods

*Parameter*

70 of 122

Management

<span id="page-70-3"></span>4

**Table 9.28: Service Interface PackageManagement - Method: GetSwClusterInfo**

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

**Table 9.29: Service Interface PackageManagement - Method: GetSwClusterChangeInfo**

**Table 9.30: Service Interface PackageManagement - Method: GetSwPackages**

*Description* Start the transfer of a Software Package. The size of the Software Package to be transferred to UCM

*Description* Size (in bytes) of the Software Package to be transferred.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-70-0"></span>must be provided. UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

is extended in the course of processing Software Packages.

*Type* [SwClusterInfoVectorType](#page-64-5)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-63-6)

returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdated or kRemoved.

*Name* GetSwClusterChangeInfo

SwInfo

*Variation*

<span id="page-70-2"></span>Packages

*Variation*

*Direction* OUT

ProcessSwPackage, DeleteTransfer.

*Type* uint64\_t

*Description* Return TransferId.

*Type* [TransferIdType](#page-59-8)

*Direction* IN

*Name* GetSwPackages

*Name* TransferStart

<span id="page-70-1"></span>size

id

*Variation*

*FireAndForget* false

*Parameter*

*Parameter*

71 of 122

*FireAndForget* false

*Parameter*

*Direction* OUT

*FireAndForget* false

*Parameter*

Management

4

Insufficient memory to perform operation.

**Table 9.31: Service Interface PackageManagement - Method: TransferStart**

*Variation*

[Insuffi](#page-87-4)[cientMemory](#page-87-4)

*Name* TransferData

<span id="page-71-0"></span>id

*Variation*

*Variation*

<span id="page-71-1"></span>blockCounter

*Variation*

[Incorrect-](#page-87-14)[Block](#page-87-14)

[Incorrect-](#page-87-15)[Size](#page-87-15)

[Insuffi](#page-87-4)[cientMemory](#page-87-4)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

[PackageIn](#page-87-6)[consistent](#page-87-6)

[Authentica](#page-87-7)[tionFailed](#page-87-7)

[Incompati](#page-87-10)[blePackageV](#page-87-10)[ersion](#page-87-10)

data

*FireAndForget* false

*Application Errors*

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

72 of 122

*Direction* OUT

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-59-8)

*Type* [ByteVectorType](#page-61-7)

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

The the same block number is received twice.

Insufficient memory to perform operation.

Software Package authentication failed.

5

— AUTOSAR CONFIDENTIAL —

The operation is not supported in the current context.

The Transfer ID is invalid.

current version of UCM.

Package integrity check failed.

The size of the Software Package exceeds the provided size in TransferStart.

The version of the Software Package to be processed is not compatible with the

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

Management

TransferExit has been called but total transferred data size does not match expected

The version of the Software Package to be processed is not compatible with the

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

4

**Table 9.32: Service Interface PackageManagement - Method: TransferData**

data size provided with TransferStart call.

Software Package authentication failed.

The operation is not supported in the current context.

**Table 9.33: Service Interface PackageManagement - Method: TransferExit**

Package integrity check failed.

[OldVersion](#page-87-13) Software Package version is too old.

The Transfer ID is invalid.

<span id="page-72-1"></span>current version of UCM.

*Description* Transfer ID of the currently running request.

A general memory error occured.

5

— AUTOSAR CONFIDENTIAL —

General reject.

*Type* [TransferIdType](#page-59-8)

Transfer has been interrupted.

*Description* Transfer ID of the currently running request.

Consistency check for transferred block failed.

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

*Parameter*

*Application Errors*

*Application Errors*

73 of 122

*Name* TransferExit

<span id="page-72-0"></span>id

*Variation*

[Insuffi](#page-87-5)[cientData](#page-87-5)

[PackageIn](#page-87-6)[consistent](#page-87-6)

[Authentica](#page-87-7)[tionFailed](#page-87-7)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

[Incompati](#page-87-10)[blePackageV](#page-87-10)[ersion](#page-87-10)

*Description* Delete a transferred Software Package.

*Direction* IN

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*Name* DeleteTransfer

id

*Variation*

[GeneralRe](#page-87-19)[ject](#page-87-19)

[GeneralMemo](#page-87-20)[ryError](#page-87-20)

*FireAndForget* false

*Direction* IN

*FireAndForget* false

[BlockIncon](#page-87-17)[sistent](#page-87-17)

[TransferIn](#page-87-18)[terrupted](#page-87-18)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-59-8)

Management

4

**Table 9.34: Service Interface PackageManagement - Method: DeleteTransfer**

<span id="page-73-0"></span>The operation is not supported in the current context.

[ServiceBusy](#page-87-12) Another processing is already ongoing and therefore the current processing request

The processed Software Package integrity check has failed.

The Transfer ID is invalid.

*Description* The Transfer ID of this Software Package.

has to be rejected.

Package manifest could not be read.

Insufficient memory to perform operation.

Software Package authentication failed.

**Table 9.35: Service Interface PackageManagement - Method: ProcessSwPackage**

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

RevertProcessedSwPackages failed.

5

— AUTOSAR CONFIDENTIAL —

The operation is not supported in the current context.

The processing operation has been interrupted by a Cancel() call.

The version of the Software Package to be processed is not compatible with the

<span id="page-73-2"></span>RevertProcessedSwPackages has been called without prior processing of a

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The Transfer ID is invalid.

current version of UCM.

Software Package.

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

*Application Errors*

*Application Errors*

74 of 122

*FireAndForget* false

[Invalid-](#page-87-16)[TransferId](#page-87-16)

*Description* Process a previously transferred Software Package.

*Type* [TransferIdType](#page-59-8)

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*Name* ProcessSwPackage

<span id="page-73-1"></span>id

*Variation*

*Direction* IN

[InvalidMani-](#page-87-2)

[Processed-](#page-87-9)[Soft](#page-87-9)[warePack](#page-87-9)[ageInconsis-](#page-87-9)

[fest](#page-87-2)

[tent](#page-87-9)

[Insuffi](#page-87-4)[cientMemory](#page-87-4)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

[ProcessSw-](#page-87-11)[PackageCan](#page-87-11)[celled](#page-87-11)

[Authentica](#page-87-7)[tionFailed](#page-87-7)

[Incompati](#page-87-10)[blePackageV](#page-87-10)[ersion](#page-87-10)

*Name* RevertProcessedSwPackages

[vert](#page-87-21)

[NothingToRe-](#page-87-21)

[NotAbleToRe](#page-87-22)[vertPackages](#page-87-22)

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*FireAndForget* false

Management

4

**Table 9.36: Service Interface PackageManagement - Method: RevertProcessedSwPack-**

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-59-8)

*Description* The Transfer ID of the Software Package.

for "'No information available"'

The Transfer ID is invalid.

The Transfer ID is invalid.

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-59-8)

[CancelFailed](#page-87-23) Cancel failed.

**Table 9.37: Service Interface PackageManagement - Method: GetSwProcessProgress**

The operation is not supported in the current context.

**Table 9.38: Service Interface PackageManagement - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-74-2"></span>The operation is not supported in the current context.

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

*Application Errors*

**ages**

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*Name* GetSwProcessProgress

<span id="page-74-0"></span>id

*Variation*

<span id="page-74-3"></span>progress

*Variation*

[Invalid-](#page-87-16)[TransferId](#page-87-16)

*Direction* IN

*Type* uint8\_t

*Direction* OUT

*FireAndForget* false

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

75 of 122

*Name* Cancel

*FireAndForget* false

<span id="page-74-1"></span>id

*Variation*

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

*Direction* IN

Management

*Name* Rollback

<span id="page-75-1"></span>[Nothing-](#page-87-24)[ToRollback](#page-87-24)

[NotAble-](#page-87-25)[ToRollback](#page-87-25)

<span id="page-75-0"></span>preActivate

*Variation*

verify

*Variation*

[PreActiva](#page-87-26)[tionFailed](#page-87-26)

[Verifica](#page-87-27)[tionFailed](#page-87-27)

[rorNoValid-](#page-87-28)[Processing](#page-87-28)

[MissingDe](#page-87-3)[pendencies](#page-87-3)

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

[Er-](#page-87-28)

*Direction* IN

*Direction* IN

*Description* This method activates the processed components.

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*FireAndForget* false

*Name* Activate

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

76 of 122

*Name* Finish

*FireAndForget* false

*Description* Rollback the system to the state before the packages were processed.

Rollback failed.

pre-activated.

*Type* [SwNameVectorType](#page-60-8)

verified. *Type* [SwNameVectorType](#page-60-8)

Error during preActivation step.

Error during verification step.

Rollback cannot be performed due to no rollback data available.

*Description* The ordered collection of the SoftwarePackage shortnames that are supposed to be

*Description* The ordered collection of the SoftwarePackage shortnames that are supposed to be

Activate cannot be performed because previous processing is invalid.

Activate cannot be performed because of missing dependencies.

The operation is not supported in the current context.

<span id="page-75-2"></span>**Table 9.40: Service Interface PackageManagement - Method: Activate**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

The operation is not supported in the current context.

**Table 9.39: Service Interface PackageManagement - Method: Rollback**

Management

4

**Table 9.41: Service Interface PackageManagement - Method: Finish**

**Table 9.42: Service Interface PackageManagement - Method: SetLogLevel**

**Table 9.43: Service Interface PackageManagement - Method: GetLog**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The operation is not supported in the current context.

General reject.

*Description* The new log level to be used.

*Type* [LogLevelType](#page-64-4)

*Description* The log messages. *Type* [LogVectorType](#page-65-8)

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Application Errors*

*Application Errors*

*Parameter*

[GeneralRe](#page-87-19)[ject](#page-87-19)

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*Description* This method sets the log level.

<span id="page-76-1"></span>logLevel

*Variation*

*Direction* IN

*Description* Getter method to poll for the log messages.

*Direction* OUT

*Type* uint64\_t

*Direction* IN

*Name* SetLogLevel

*FireAndForget* false

*Name* GetLog

*FireAndForget* false

*Name* GetHistory

*Parameter* timestampLT

*FireAndForget* false

*Parameter*

77 of 122

*Parameter*

<span id="page-76-0"></span>log

*Variation*

<span id="page-76-2"></span>timestampGE

*Variation*

Management

4

*Description* The history of all actions that have been performed by UCM.

**Table 9.44: Service Interface PackageManagement - Method: GetHistory**

**Table 9.45: Service Interface PackageManagement - Method: GetId**

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-16-5) [RS\\_UCM\\_00018,](#page-16-3) [RS\\_UCM\\_00021,](#page-17-3) [RS\\_UCM\\_-](#page-17-4)*

*[00022,](#page-17-4) [RS\\_UCM\\_00023,](#page-17-2) [RS\\_UCM\\_00024,](#page-18-4) [RS\\_UCM\\_00025,](#page-18-3) [RS\\_UCM\\_00032\)](#page-19-1)*

**[SWS\_UCM\_00178]**{DRAFT} **ProvidedPort VehiclePackageManagement** d

*Kind* ProvidedPort *Interface* [VehiclePackageManagement](#page-78-3)

**Table 9.46: Port - VehiclePackageManagement**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Type* uint64\_t

*Type* [GetHistoryVectorType](#page-67-7)

*Description* UCM Module Instantiation Identifier.

*Type* [UCMIdentifierType](#page-59-9)

*Direction* IN

*Direction* OUT

*Direction* OUT

<span id="page-77-0"></span>**9.2.1.2 Vehicle Package Management**

*Name* VehiclePackageManagement

*Variation*

history

*Parameter*

*Name* GetId

*FireAndForget* false

*Parameter*

<span id="page-77-2"></span>Port

*Description Variation*

c*[\(RS\\_UCM\\_00035\)](#page-20-0)*

<span id="page-77-1"></span>Service Interface

78 of 122

*Variation*

*Description* Get the UCM Instance Identifier.

*Variation*

<span id="page-77-3"></span>id

Management

**[SWS\_UCM\_00181]**{DRAFT} **ProvidedInterface VehiclePackageManagement** d

<span id="page-78-3"></span><span id="page-78-0"></span>**Table 9.47: Service Interfaces - VehiclePackageManagement**

**Table 9.48: Service Interface VehiclePackageManagement - Field: CampaignState**

*Description* List of available Software Packages in Backend corresponding to VIN.

*Description* List of Software Packages to be sent to UCM Master.

**Table 9.49: Service Interface VehiclePackageManagement - Method: SwPackageInven-**

*Description* List of installed SoftwareClusters that are in state kPresent.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Name* VehiclePackageManagement

*Description* The current status of Campaign.

*NameSpace* ara::ucm::pkgmgr

*Name* CampaignState

*HasGetter* true *HasNotifier* true *HasSetter* false

*Type* [CampaignStateType](#page-68-4)

*Name* SwPackageInventory

*Variation*

*Variation*

*Name* GetSwClusterInfo

<span id="page-78-1"></span>SwInfo

*FireAndForget* false

*Parameter*

79 of 122

<span id="page-78-2"></span>AvailableSoftwarePackages

*Direction* IN RequiredSoftwarePackages

*Direction* OUT

*Type* [SwNameVersionVectorType](#page-61-8)

*Type* [SwNameVersionVectorType](#page-61-8)

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-64-5)

Fields

Methods

*Description*

*Parameter*

*Parameter*

**tory**

*FireAndForget* false

Management

4

**Table 9.50: Service Interface VehiclePackageManagement - Method: GetSwClusterInfo**

*Description* Software Package Short Name of the Software Package to be transferred.

<span id="page-79-0"></span>Insufficient memory to perform operation.

**Table 9.51: Service Interface VehiclePackageManagement - Method: TransferStart**

*Description* Start the transfer of a Software Package. The size of the Software Package to be transferred to UCM

*Description* Size (in bytes) of the Software Package to be transferred.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

must be provided. UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

*Variation*

*Variation*

*Variation*

[Insuffi](#page-87-4)[cientMemory](#page-87-4)

*Name* TransferVehiclePackage

size

id

*Variation*

*Variation*

*FireAndForget* false

id

*Name* TransferStart

*FireAndForget* false

*Description*

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

*Parameter*

80 of 122

*Direction* OUT

SoftwarePackageName

*Direction* IN

*Direction* OUT

*Type* [SwNameType](#page-60-6)

*Description* Return TransferId. *Type* [TransferIdType](#page-59-8)

ProcessSwPackage, DeleteTransfer.

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-59-8)

*Direction* IN

*Direction* OUT

Management

4

**Table 9.52: Service Interface VehiclePackageManagement - Method: TransferVehicle**

Insufficient memory to perform operation.

*Application Errors*

**Package**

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

81 of 122

[Insuffi](#page-87-4)[cientMemory](#page-87-4)

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-59-8)

*Type* [ByteVectorType](#page-61-7)

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

The the same block number is received twice.

Insufficient memory to perform operation.

Software Package authentication failed.

Consistency check for transferred block failed.

5

— AUTOSAR CONFIDENTIAL —

The operation is not supported in the current context.

The Transfer ID is invalid.

current version of UCM.

Package integrity check failed.

The size of the Software Package exceeds the provided size in TransferStart.

The version of the Software Package to be processed is not compatible with the

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

*Name* TransferData

id

*Variation*

*Variation*

blockCounter

*Variation*

[Incorrect-](#page-87-14)[Block](#page-87-14)

[Incorrect-](#page-87-15)[Size](#page-87-15)

[Insuffi](#page-87-4)[cientMemory](#page-87-4)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

[PackageIn](#page-87-6)[consistent](#page-87-6)

[Authentica](#page-87-7)[tionFailed](#page-87-7)

[Incompati](#page-87-10)[blePackageV](#page-87-10)[ersion](#page-87-10)

[BlockIncon](#page-87-17)[sistent](#page-87-17)

data

*FireAndForget* false

Management

TransferExit has been called but total transferred data size does not match expected

The version of the Software Package to be processed is not compatible with the

4

**Table 9.53: Service Interface VehiclePackageManagement - Method: TransferData**

data size provided with TransferStart call.

Software Package authentication failed.

The operation is not supported in the current context.

**Table 9.54: Service Interface VehiclePackageManagement - Method: TransferExit**

Package integrity check failed.

[OldVersion](#page-87-13) Software Package version is too old.

The Transfer ID is invalid.

current version of UCM.

*Description* Transfer ID of the currently running request.

A general memory error occured.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The Transfer ID is invalid.

General reject.

*Type* [TransferIdType](#page-59-8)

Transfer has been interrupted.

*Description* Transfer ID of the currently running request.

*Application Errors*

*Parameter*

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

82 of 122

*Name* TransferExit

<span id="page-81-0"></span>id

*Variation*

[Insuffi](#page-87-5)[cientData](#page-87-5)

[PackageIn](#page-87-6)[consistent](#page-87-6)

[Authentica](#page-87-7)[tionFailed](#page-87-7)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

[Incompati](#page-87-10)[blePackageV](#page-87-10)[ersion](#page-87-10)

*Description* Delete a transferred Software Package.

*Direction* IN

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*Name* DeleteTransfer

id

*Variation*

[GeneralRe](#page-87-19)[ject](#page-87-19)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

[GeneralMemo](#page-87-20)[ryError](#page-87-20)

*FireAndForget* false

*Direction* IN

*FireAndForget* false

[TransferIn](#page-87-18)[terrupted](#page-87-18)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-59-8)

Management

4

**Table 9.55: Service Interface VehiclePackageManagement - Method: DeleteTransfer**

**Table 9.56: Service Interface VehiclePackageManagement - Method: GetSwTransfer**

**Table 9.57: Service Interface VehiclePackageManagement - Method: GetSwProcess**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

for "'No information available"'

for "'No information available"'

The operation is not supported in the current context.

*Description* The progress of the current package transferring (0% - 100%). 0x00 ... 0x64, 0xFF

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

*Application Errors*

*Parameter*

**Progress**

*Parameter*

**Progress**

*Parameter*

*Application Errors*

83 of 122

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

*Name* GetSwTransferProgress

progress

*Variation*

*Name* GetSwProcessProgress

progress

*Variation*

*FireAndForget* false

*FireAndForget* false

*Name* Cancel

*FireAndForget* false

<span id="page-82-0"></span>id

*Variation*

*Direction* IN

*Description* Get the progress (0 - 100%) of the currently package transferring.

*Type* uint8\_t

*Direction* OUT

*Description* Get the progress (0 - 100%) of the currently processing.

*Type* uint8\_t

*Direction* OUT

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-59-8)

[CancelFailed](#page-87-23) Cancel failed.

Management

4

**Table 9.58: Service Interface VehiclePackageManagement - Method: Cancel**

*Description* The history of all actions that have been performed by UCM.

**Table 9.59: Service Interface VehiclePackageManagement - Method: GetHistory**

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-16-5) [RS\\_UCM\\_00018,](#page-16-3) [RS\\_UCM\\_00021,](#page-17-3) [RS\\_UCM\\_-](#page-17-4)*

*[00022,](#page-17-4) [RS\\_UCM\\_00023,](#page-17-2) [RS\\_UCM\\_00024,](#page-18-4) [RS\\_UCM\\_00025,](#page-18-3) [RS\\_UCM\\_00032\)](#page-19-1)*

This chapter lists all required service interfaces of the [UCM Master](#page-8-6).

**[SWS\_UCM\_00180]**{DRAFT} **RequiredPort VehicleDriverApplication** d

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [GetHistoryVectorType](#page-67-7)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

*Direction* OUT

The operation is not supported in the current context.

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

<span id="page-83-2"></span>Port

84 of 122

*Name* GetHistory

*FireAndForget* false

[Opera](#page-87-8)[tionNotPer](#page-87-8)[mitted](#page-87-8)

[Invalid-](#page-87-16)[TransferId](#page-87-16)

<span id="page-83-3"></span>timestampGE

*Variation*

timestampLT

*Variation*

history

*Variation*

<span id="page-83-0"></span>**9.2.2 Required Service Interfaces**

<span id="page-83-1"></span>**9.2.2.1 Vehicle Driver Application**

Management

*Name* VehicleDriverApplication

c*[\(RS\\_UCM\\_00038,](#page-21-3) [RS\\_UCM\\_00043\)](#page-22-0)*

*Name* VehicleDriverApplication

*Name* DriverNotification

<span id="page-84-1"></span>CampaignState *Description*

*Direction* IN ApprovalRequiredFlag

*Type* bool

*Direction* IN

*Direction* IN ApprovalStatus *Description*

*Type* bool

*Variation*

*Description*

*Variation*

SafetyPolicy *Description*

*Variation*

*Type* [CampaignStateType](#page-68-4)

*Type* [SafetyPolicyType](#page-68-5)

*Description Variation*

<span id="page-84-0"></span>Service Interface

Methods

*Description*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

85 of 122

*FireAndForget* false

*Kind* RequiredPort *Interface* [VehicleDriverApplication](#page-84-2)

**[SWS\_UCM\_00182]**{DRAFT} **RequiredInterface VehicleDriverApplication** d

**Table 9.60: Port - VehicleDriverApplication**

<span id="page-84-2"></span>**Table 9.61: Service Interfaces - VehicleDriverApplication**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

4

**Table 9.62: Service Interface VehicleDriverApplication - Method: DriverNotification**

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-16-5) [RS\\_UCM\\_00018,](#page-16-3) [RS\\_UCM\\_00021,](#page-17-3) [RS\\_UCM\\_-](#page-17-4)*

*[00022,](#page-17-4) [RS\\_UCM\\_00023,](#page-17-2) [RS\\_UCM\\_00024,](#page-18-4) [RS\\_UCM\\_00025,](#page-18-3) [RS\\_UCM\\_00032\)](#page-19-1)*

Policy not supported.

**[SWS\_UCM\_00179]**{DRAFT} **RequiredPort VehicleStateManager** d

*Kind* RequiredPort *Interface* [VehicleStateManager](#page-85-4)

**[SWS\_UCM\_00183]**{DRAFT} **RequiredInterface VehicleStateManager** d

**Table 9.63: Port - VehicleStateManager**

<span id="page-85-4"></span>**Table 9.64: Service Interfaces - VehicleStateManager**

*Description* Vehicle State Manager Application returns a field for UCM Master to know before/during/after update

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-85-3"></span>campaign what is vehicle state considering a safety policy described in the vehicle package.

*Variation*

<span id="page-85-0"></span>**9.2.2.2 Vehicle State Manager**

*Name* VehicleStateManager

c*[\(RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00043\)](#page-22-0)*

*Name* VehicleStateManager

*Name* SafeToUpdate

*Type* bool *HasGetter* true *HasNotifier* true

[notSupport](#page-88-2)[edPolicy](#page-88-2)

*Application Errors*

<span id="page-85-2"></span>Port

*Description Variation*

<span id="page-85-1"></span>Service Interface

Fields

86 of 122

*Direction* OUT

Management

4

**Table 9.65: Service Interface VehicleStateManager - Field: SafeToUpdate**

*HasSetter* false

*Name* ApplyPolicy

<span id="page-86-4"></span>SafetyPolicy *Description*

*Variation*

*Variation*

<span id="page-86-0"></span>**9.3 Application Errors**

<span id="page-86-2"></span>**9.3.1.1 UCMErrorDomain**

<span id="page-86-1"></span>**9.3.1 Application Error Domain**

This section lists all application errors of the [UCM](#page-8-2).

<span id="page-86-3"></span>**[SWS\_UCM\_00136]**{DRAFT} **UCMErrorDomain** d

[notSupport](#page-88-2)[edPolicy](#page-88-2)

*Direction* IN SafeToUpdate *Description*

*Type* bool

*Direction* OUT

*Type* [SafetyPolicyType](#page-68-5)

Policy not supported.

**Table 9.66: Service Interface VehicleStateManager - Method: ApplyPolicy**

c*[\(RS\\_UCM\\_00001,](#page-14-2) [RS\\_UCM\\_00002,](#page-14-1) [RS\\_UCM\\_00008,](#page-15-1) [RS\\_UCM\\_00010,](#page-15-0) [RS\\_-](#page-16-0) [UCM\\_00011,](#page-16-0) [RS\\_UCM\\_00015,](#page-16-5) [RS\\_UCM\\_00018,](#page-16-3) [RS\\_UCM\\_00021,](#page-17-3) [RS\\_UCM\\_-](#page-17-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*[00022,](#page-17-4) [RS\\_UCM\\_00023,](#page-17-2) [RS\\_UCM\\_00024,](#page-18-4) [RS\\_UCM\\_00025,](#page-18-3) [RS\\_UCM\\_00032\)](#page-19-1)*

*FireAndForget* false

Methods

*Description*

*Parameter*

*Parameter*

*Application Errors*

87 of 122

Management

<span id="page-87-16"></span><span id="page-87-15"></span><span id="page-87-14"></span><span id="page-87-13"></span><span id="page-87-8"></span><span id="page-87-7"></span><span id="page-87-6"></span><span id="page-87-5"></span><span id="page-87-4"></span>match expected data size provided with TransferStart call.

<span id="page-87-20"></span><span id="page-87-19"></span><span id="page-87-12"></span><span id="page-87-2"></span>processing request has to be rejected.

<span id="page-87-28"></span><span id="page-87-26"></span><span id="page-87-25"></span><span id="page-87-24"></span><span id="page-87-23"></span><span id="page-87-22"></span><span id="page-87-21"></span>processing of a Software Package.

<span id="page-87-27"></span><span id="page-87-18"></span><span id="page-87-17"></span><span id="page-87-11"></span><span id="page-87-10"></span><span id="page-87-9"></span><span id="page-87-3"></span>compatible with the current version of UCM.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Name Code Description*

GeneralReject 10 General reject.

CancelFailed 16 Cancel failed.

NotAbleToRollback 18 Rollback failed.

<span id="page-87-0"></span>**9.3.1.2 VehicleStateManagerErrorDomain**

*[UCM\\_00014\)](#page-16-6)*

88 of 122

InvalidTransferId 4 The Transfer ID is invalid.

PackageInconsistent 7 Package integrity check failed.

GeneralMemoryError 11 A general memory error occured.

InvalidManifest 13 Package manifest could not be read.

NotAbleToRevertPackages 15 RevertProcessedSwPackages failed.

PreActivationFailed 19 Error during preActivation step.

TransferInterrupted 26 Transfer has been interrupted. VerificationFailed 27 Error during verification step.

AuthenticationFailed 8 Software Package authentication failed. OldVersion 9 Software Package version is too old.

InsufficientMemory 1 Insufficient memory to perform operation. IncorrectBlock 2 The the same block number is received twice.

IncorrectSize 3 The size of the Software Package exceeds the provided size in TransferStart.

InsufficientData 6 TransferExit has been called but total transferred data size does not

ServiceBusy 12 Another processing is already ongoing and therefore the current

NothingToRevert 14 RevertProcessedSwPackages has been called without prior

NothingToRollback 17 Rollback cannot be performed due to no rollback data available.

ErrorNoValidProcessing 20 Activate cannot be performed because previous processing is invalid. MissingDependencies 21 Activate cannot be performed because of missing dependencies. ProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. ProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. IncompatiblePackageVersion 24 The version of the Software Package to be processed is not

**Table 9.67: Application Errors of UCMErrorDomain**

c*[\(RS\\_UCM\\_00006,](#page-15-3) [RS\\_UCM\\_00007,](#page-15-2) [RS\\_UCM\\_00012,](#page-16-4) [RS\\_UCM\\_00013,](#page-16-2) [RS\\_-](#page-16-6)*

— AUTOSAR CONFIDENTIAL —

BlockInconsistent 25 Consistency check for transferred block failed.

<span id="page-87-1"></span>This section lists all application errors of the Vehicle State Manager.

**[SWS\_UCM\_01115]**{DRAFT} **VehicleStateManagerErrorDomain** d

OperationNotPermitted 5 The operation is not supported in the current context.

Management

*Name Code Description*

<span id="page-88-0"></span>**9.3.1.3 VehicleDriverApplicationErrorDomain**

*Name Code Description*

notSupportedPolicy 1 Policy not supported.

<span id="page-88-1"></span>This section lists all application errors of the Vehicle Driver Application.

**[SWS\_UCM\_01116]**{DRAFT} **VehicleDriverApplicationErrorDomain** d

c*[\(RS\\_UCM\\_00037,](#page-21-2) [RS\\_UCM\\_00043\)](#page-22-0)*

c*[\(RS\\_UCM\\_00038,](#page-21-3) [RS\\_UCM\\_00043\)](#page-22-0)*

89 of 122

notSupportedPolicy 1 Policy not supported.

<span id="page-88-2"></span>**Table 9.68: Application Errors of VehicleStateManagerErrorDomain**

**Table 9.69: Application Errors of VehicleDriverApplicationErrorDomain**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

«ServiceProvider» :UCM

**Data transmission**

**Processing**

**Activation**

**Figure 10.1: Sequence diagram showing the update process**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-89-0"></span>**10 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-89-1"></span>**10.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

90 of 122

Management

«ServiceProvider» :UCM

<span id="page-90-0"></span>**10.2 Data transmission**

**loop for each segment of a sw-package**

:GeneralResponseType

SetLogLevel(TransferId, LogLevel): GeneralResponseType

TransferStart(uint32): TransferStartReturnType :TransferStartReturnType

:TransferExitReturnType

**Figure 10.2: Sequence diagram showing the data transmission**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

TransferExit(TransferId): TransferExitReturnType

TransferData(TransferId, ByteVectorType, uint32): TransferDataReturnType

:TransferDataReturnType

**sd Data transmission**

Diagnostic Application (OEM specific)

**loop for each sw-package**

**opt** 

91 of 122

Management

AUTOSAR AP R19-11

storeData (byteVector)

checkTransferredPackage()

CurrentStatus= :PROCESSING

**Figure 10.3: Sequence diagram showing the package processing**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-91-0"></span>**10.3 Package processing**

92 of 122

Management

FunctionGroupState\_{Function Group} (Verify)

Subscribe(FunctionGroupState\_{Function Group})

Cleanup()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Figure 10.4: Sequence diagram showing the activation process**

— AUTOSAR CONFIDENTIAL —

checkPackageDependencies()

«ServiceProvider» :External Reference

<span id="page-92-0"></span>**10.4 Activation**

Diagnostic Application (OEM specific)

93 of 122

CurrentStatus(Activating)

:ActivateReturnType

Activate(): ActivateReturnType

:READY

Subscribe(CurrentStatus)

CurrentStatus(Activated)

Finish(): FinishReturnType

:FinishReturnType

Management

AUTOSAR AP R19-11

«ServiceSwCompo... State Management

94 of 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-93-0"></span>Management

UCM master *(from Actors)*

:SafeToUpdate

ApplyPolicy(SafetyPolicy)

**10.5 UCM Master simplified vehicle update**

Vehicle State Manager *(from Actors)*

DriverNotification()

Driver OK()

Driver OK()

**Figure 10.5: Sequence diagram showing vehicle update**

— AUTOSAR CONFIDENTIAL —

:SafeToUpdate

ApplyPolicy(SafetyPolicy)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ApplyPolicy(SafetyPolicy)

:SafeToUpdate

DriverNotification()

Driver OK()

:CampaignState = PROCESSING

DriverNotification()

:CamapignState=APPROVAL\_PROCESSING

transferExit()

transferStart()

transferData()

:CampaignState = TRANSFERRING

VehiclePackage sending()

:CamapignState=APPROVAL\_TRANSFER transferExit()

Syncing() :CampaignState = SYNCING

:CamapignState=VEHICLEPACKAGE\_TRANSFER

:CampaignState=APPROVAL\_ACTIVATE

:CampaignState=PROCESSING

:CampaignState = IDLE

GetHistory()

:CampaignState = ACTIVATED

Driver Interface *(from Actors)*

OTA Client *(from Actors)*

95 of 122

CampaignState = IDLE

Management

Dependency check and Verifying()

Processing()

ProcessSwPackage()

:CurrentStatus=READY

:CurrentStatus=ACTIVATED|ROLLINBACK

clean-up and vehicle checks()

Finish()

Activate()

transferExit()

transferData()

transferStart()

DriverOK and VehicleSafe()

AUTOSAR AP R19-11

UCM sub 1 *(from Actors)*

96 of 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-96-0"></span>**A Not applicable requirements**

none

97 of 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

<span id="page-97-0"></span>**B Mentioned Class Tables**

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Class Identifiable* (abstract)

98 of 122

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-97-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternal Behavior, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping,

AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, Autosar OperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModule Dependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsRpcServiceDeployment, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, Diagnostic FunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, Dlt Argument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, E2EProfileConfiguration, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEventProtectionProps, EndToEndProtection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget Mapping, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPin Group, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, Life CycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, Memory Section, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, Network Endpoint, *NmCluster*, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduTo FrameMapping, PduTriggering, PerInstanceMemory, PersistencyFileProxy, PersistencyKeyValuePair, *PhmActionItem*, PhmActionList, PhmLogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessDesignToMachineDesignMapping, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, RawDataStream MethodDeployment, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, RestResourceDef, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *Service EventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElement Mapping*, ServiceInterfaceElementSecureComConfig, ServiceInterfaceMapping, *ServiceMethod Deployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTp Channel, *SpecElementReference*, *StackUsage*, StartupConfig, StaticSocketConnection, StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcTo ApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, SystemMemory 5

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Management

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-98-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table B.1: Identifiable**

— AUTOSAR CONFIDENTIAL —

uuid String 0..1 attr The purpose of this attribute is to provide a globally

4 Usage, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, Tp Address, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationPropsTo ServiceInterfaceElementMapping, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

99 of 122

*Attribute Type Mult. Kind Note*

Management

0..1 aggr This aggregation handles conflicts. If it yields true then

0..1 aggr This aggregation can be taken to identify a dependency

for the enclosing SoftwareActivationDependency.

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Splitkey=containedARElement

considered in the context of a SoftwareCluster.

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

atp.Splitkey=containedPackageElement

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Splitkey=dependsOn atp.Status=draft

atp.Splitkey=conflictsTo atp.Status=draft

**Tags:**

**Tags:**

<span id="page-99-0"></span>**Table B.2: SoftwareActivationDependency**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-1)*, *MultilanguageReferrable*, *Packageable*

ARElement ARElement \* ref This reference represents the collection of model

Element FibexElement \* ref This allows for referencing FibexElements that need to be

5

— AUTOSAR CONFIDENTIAL —

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

**Tags:**atp.Status=draft

the SoftwareActivationDependency shall not be installed.

*Class SoftwareActivationDependency* (abstract)

**Tags:**atp.Status=draft

*Element*, *Referrable*

DependencyFormula

DependencyFormula

conflictsTo SoftwareActivation

dependsOn SoftwareActivation

*Class* **SoftwareCluster**

contained

containedFibex

contained Package Element

100 of 122

**Tags:**

atp.Status=draft

UploadablePackage

Element

*Subclasses* [SoftwareCluster,](#page-99-0) SoftwareClusterDesign, [VehiclePackage](#page-102-0) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

<span id="page-99-1"></span>software activation on the AUTOSAR adaptive platform.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.ManifestKind=SoftwareDistribution

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SoftwareClusters

*Element*, *Referrable*, *[SoftwareActivationDependency](#page-99-1)*

shall contain all software and configuration for a given purpose.

*Note* This meta-class acts as an abstract base class for the formalization of dependencies in the context of

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-1)*, *MultilanguageReferrable*, *Packageable*

Management

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

a license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

Clusters of an "umbrella" SoftwareCluster.

4

Process Process \* ref This reference represent the processes contained in the

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the the full text of

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

**Table B.3: SoftwareCluster**

— AUTOSAR CONFIDENTIAL —

vendorId PositiveInteger <sup>1</sup> attr Vendor ID of this Implementation according to the

Cluster.

**Tags:**

atp.Status=draft

**Tags:**atp.Status=draft

respective license. **Tags:**atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

**Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=subSoftwareCluster

may be specific for a given country.

1 attr This attribute can be used to describe a version

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

**Tags:**

[SoftwareCluster](#page-99-0) \* ref This reference is used to identify the sub-Software

**Tags:**

atp.Status=draft

AUTOSAR vendor list.

vendor's signature. **Tags:**atp.Status=draft

enclosing SoftwareCluster. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=diagnosticAddress

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

0..1 ref This reference represents the definition of the diagnostic

\* ref This reference identifies AdaptiveModuleInstantiations

atp.Splitkey=moduleInstantiation

*Class* **SoftwareCluster**

Address SoftwareCluster

Extract DiagnosticContribution Set

Instantiation AdaptiveModule

Instantiation

DiagnosticAddress

contained

diagnostic

diagnostic

module

subSoftware Cluster

vendor

101 of 122

Signature CryptoService

version StrongRevisionLabel String

Certificate

Management

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

only able to update but not for initial installation.

the packager generating the SoftwarePackage.

for the switch between the already installed and the

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

ARElements cannot aggregate each other.

for the verification of the activated software.

1 ref This reference identifies the certificate that represents the

1 attr This attribute governs the action to be taken after the installation of the SoftwareCluster completed.

the UCM for this SoftwarePackage.

the UCM for this SoftwarePackage.

PositiveInteger <sup>1</sup> attr This size represents the size of the compressed Software Package.

RevisionLabelString <sup>1</sup> attr This attribute identifies the maximum supported version of

RevisionLabelString <sup>1</sup> attr This attribute identifies the minimum supported version of

software.

software.

PositiveInteger <sup>1</sup> attr This attribute gives an indication about the storage that

packager's signature. **Tags:**atp.Status=draft

activated software. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

has to be available on the target.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Class* **SoftwarePackage**

<span id="page-101-0"></span>**Tags:**

actionType SoftwarePackageAction TypeEnum

activationAction SoftwarePackage

Signature CryptoService

Certificate

compressed Software PackageSize

maximum SupportedUcm Version

minimum SupportedUcm Version

packager

postVerification

preActivation

uncompressed SoftwareCluster

Size

102 of 122

atp.Status=draft

*Element*, *Referrable*

ActivationActionEnum

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.ManifestKind=SoftwareDistribution

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-1)*, *MultilanguageReferrable*, *Packageable*

isDeltaPackage Boolean <sup>1</sup> attr This attribute denotes whether the SoftwarePackage is

packagerId PositiveInteger <sup>1</sup> attr This attribute identifies Id of the organization that provides

Reboot Boolean <sup>1</sup> attr Reboot the platform after the verification of the activated

preActivate ModeDeclaration \* iref The referenced function group states shall be established

Reboot Boolean <sup>1</sup> attr Reboot the platform before the switch to the activated

softwareCluster [SoftwareCluster](#page-99-0) 1 ref This reference identifies the SoftwareCluster that belongs

verify ModeDeclaration \* iref The referenced function group states shall be established

**Table B.4: SoftwarePackage**

— AUTOSAR CONFIDENTIAL —

Management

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

*Class* **VehiclePackage**

Notification VehicleDriver

Signature CryptoService

driver

packager

rollout Qualification (ordered)

ucmMaster Fallback (ordered)

vehicle

103 of 122

<span id="page-102-0"></span>**Tags:**

atp.Status=draft

Notification

Certificate

*Class* **UcmModuleInstantiation**

**Tags:**atp.Status=draft

*Instantiation*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

*Element*, *Referrable*, *[SoftwareActivationDependency](#page-99-1)*

atp.ManifestKind=SoftwareDistribution

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=VehiclePackages

*Note* This meta-class represents the ability to define a vehicle package for executing an update campaign.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-1)*, *MultilanguageReferrable*, *Packageable*

repository UriString 0..1 attr This attribute identifies the repository where the Vehicle

ucm UcmDescription \* aggr This aggregation represents the UcmDescriptions to be

Description Documentation 0..1 ref This reference identifies the vehicle description.

*Base ARObject*, *AdaptiveModuleInstantiation*, *[Identifiable](#page-97-1)*, *MultilanguageReferrable*, *NonOsModule*

identifier String <sup>1</sup> attr This represents the identification of a UCM.

**Table B.6: UcmModuleInstantiation**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm *Note* This meta-class represents the ability to define a definition of a UCM instantiation.

**Table B.5: VehiclePackage**

VehicleRolloutStep \* aggr This represents the rollout qualification.

Management

<span id="page-103-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-58-0) can also be used for interaction between Functional Clusters.

<span id="page-103-1"></span>**C.1 Overview**

provider.

104 of 122

<span id="page-103-2"></span>**C.2 Interfaces Tables**

<span id="page-103-3"></span>**C.2.1 UCM update notification**

might depend e.g. on the used Operating System.

Management

<span id="page-104-0"></span>**D Packages distribution within vehicle detailed**

UCM master *(from Actors)*

<span id="page-104-1"></span>**D.1 Collect information of present Software Clusters in vehicle**

From a regular basis, UCM master and [UCM](#page-8-2) can collect information of present [Soft](#page-8-7)[ware Clusters](#page-8-7) from the other [AUTOSAR Adaptive Platform](#page-8-1)s of the vehicle in order to be used later when communicating with [Backend](#page-8-16) and then determine if there

**Figure D.1: Collect information of Software Clusters present in vehicle from several**

In order to find out if there is a new update available from [Backend](#page-8-16) or the need to install or remove a [Software Cluster](#page-8-7), vehicle and [Backend](#page-8-16) have to share their current status and either [Backend](#page-8-16) or vehicle have to compute what [UCM Master](#page-8-6) actions are

[Backend](#page-8-16) will have the possibility to push a package into the vehicle when communi-

Communication trial between [Backend](#page-8-16) and UCM master can be done on driver's re-

— AUTOSAR CONFIDENTIAL —

Adaptive platform A Adaptive platform B

:SwClusterInfoVector

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

GetSwClusterInfo()

**sequence examples**

are new actions (update, remove, install) required.

Diagnostic tool *(from Actors)*

**AUTOSAR Adaptive Platforms**

<span id="page-104-2"></span>**D.2 Action computation**

quest or from a scheduler.

cation is established, for instance for security purpose.

needed.

105 of 122

**sd** [UseCase] 1. Determine installed SWCL in vehicle [Determine installed SWCL in vehicle]

Management

AUTOSAR AP R19-11

UCM slave 1 *(from Actors)*

<span id="page-105-0"></span>**D.2.1 Pull package from Backend into vehicle**

OTA Client could regularly (scheduler or diag trigger) establish connection with backend and update whole vehicle installed SWCluters

Once connection is set with OTA Client, Backend is sending its inventory based on VIN already communicated by OTA client

:CampaignState = SYNCING

SwPackageInventory(SwClusterInfoVector)

:CampaignState=IDLE

:CampaignState=IDLE

TransferVehiclePackage(Size)

:CampaignState =VehiclePackage\_Transfer

:SwClusterInfoVector

:transferId

transferExit(transferId)

:transferExitReturn

<span id="page-105-1"></span>**D.2.2 Push package from backend into vehicle**

106 of 122

:transferDataReturn

transferData(transferId, block, blockCounter)

**sd** [UseCase] 2.1 Pull package from backend [2.1 Pull package from backend]

OTA Client *(from Actors)*

Case where vehicle is computing the difference between [Software Cluster](#page-8-7)s ver-

UCM master *(from Actors)*

**opt Optional**

Adaptive Platform A Adaptive Platform B Adaptive Platform C

:SwClusterInfoVector

MergeSwClusterInfoVectors()

ComputeUpdates()

GetSwClusterInfo()

Backend sends Vehicle Package

**Figure D.2: Pull package from backend**

Case where [Backend](#page-8-16) is computing the difference between [Software Cluster](#page-8-7)s ver-

— AUTOSAR CONFIDENTIAL —

sions that are present in vehicle and the ones available in [Backend](#page-8-16).

ComputeDependencies()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

UCM sub 1 *(from Actors)*

UCM Master computes what SWCLs should be updated

GetSwClusterInfo()

:SwClusterInfoVector

sions that are present in vehicle and the ones available in [Backend](#page-8-16).

Management

UCM sub 2 *(from Actors)*

UCM sub 1 *(from Actors)*

GetSwClusterInfo()

:SwClusterInfoVector

Backend is requesting installed SWClusters in vehicle

GetSwClusterInfo()

:SwClusterInfoVector

Backend sends Vehicle Package

MergeSwClusterInfoVectors()

ComputeDependencies()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Figure D.3: Push package from backend**

— AUTOSAR CONFIDENTIAL —

**sd** [UseCase] 2.2 pushed package from backend [2.2 pushed package from backend]

:CampaignState = SYNCING

GetSwClusterInfo()

:CampaignState=IDLE

:transferDataReturn

:CampaignState=IDLE transferVehiclePackage(Size)

:SwClusterInfoVector

:transferId

:CampaignState =VEHICLEPACKAGE\_TRANSFER

transferData(transferId, block, blockCounter)

BackendComputeUpdatesAndDependencies()

transferExit(transferId)

:transferExitReturn

OTA Client *(from Actors)*

**loop**

107 of 122

UCM master *(from Actors)*

**opt Optionnal**

Management

UCM sub 2 *(from Actors)*

Adaptive platform CAdpative platform <sup>B</sup>

UCM sub 2 *(from Actors)*

Counter argument for efficient resume

checkAvailableMemory()

PackageAuthentication(PackageSignature)

ConsistencyCheck(Checksum)

transferData(transferId2, Block, BlockCounter)

transferExitReturn()

TransferStart(SWCLPackageBSize)

:transferId2

transferExit(TransferId2)

:transferDataReturn

**Figure D.4: Stream packages blocks from backend into targeted UCM**

— AUTOSAR CONFIDENTIAL —

1. if upgrade, Check InstalledVersion < NewVersion 2. if delta package, Check InstalledVersion=PreviousVersion

CheckAvailableMemory()

CheckVersion (Version, PreviousVersion)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

PackageAuthentication (PackageSignature)

UCM sub 1 *(from Actors)*

<span id="page-107-0"></span>**D.3 Packages transfer from backend into targeted UCM**

UCM master *(from Actors)*

**opt Vehicle Safety condition**

Vehicle State Manager *(from Actors)*

ManifestAuthentication(Signature)

TemporaryStoreVehiclePackageManifest()

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

TransferStart(SWCLPackageASize)

:transferId1

:transferDataReturn

transferData(transferId1, block, blockCounter)

transferExit(transferId1)

:transferExitReturn

WaitApproval()

ApplyPolicy(SafetyPolicy): SafeToUpdate

subscribe(SafeToUpdate) :SafeToUpdate=True

Adaptive Platform A **sd** [UseCase] 3 Distribute Software packages to UCM slaves [3 Distribute Software packages to UCM subordinates]

> OTA Client *(from Actors)*

**loop transfer blocks**

**par Transfers**

**loop Streaming of package A**

**loop Streaming of package B**

108 of 122

**opt Progress check**

:TransferExitReturn

:transferDataReturn

transferExit(transferId1)

transferData(transferId1, block, BlockCounter)

:transferId

TransferStart(SWCLPackageBName)

:transferId2

:transferExitReturn

:CampaignState=Approval\_Processing

transferExit(transferId2)

:transferDataReturn

transferData(transferId2, Block, BlockCounter)

:Progress

GetSwTransferProgress()

Driver Interface *(from Actors)*

transferData(transferId, block, blockCounter)

:transferDataReturn

:transferExitReturn

transferExit(transferId)

:CampaignState = VEHICLEPACKAGE\_TRANSFER

:transferId

TransferVehiclePackage(Size)

:CampaignState = IDLE

**opt Driver notification**

:CampaignState = Approval\_Transferring

TransferStart(SWCLPackageAName)

:CampaignState = Transferring

:True

DriverNotification(State, ApprovalRequiredFlag, SafetyPolicy)

Management

109 of 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-108-0"></span>Management

UCM sub 2 *(from Actors)*

ParseActionFromManifest()

PackageIntegrityCheck()

ManifestConsistencyCheck()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

CheckSWCLAvailableMemory (SWCLPayloadSize)

UCM sub 1 *(from Actors)*

**D.4 Package processing**

Driver Interface *(from Actors)*

**sd** [UseCase] 4 Software packages processing [4 Software packages processing]

**opt Vehicle driver notification for processing**

DriverNotification(State, ApprovalRequiredFlag, SafetyPolicy)

:CampaignState = Approval\_Processing

:CampaignState = Transferring

:True

:Progress

GetSwProcessProgress()

:CampaignState = Processing

UCM master *(from Actors)*

**par Processes packages**

**opt Check on-going processing**

**opt Vehicle safety state**

WaitApproval()

ApplyPolicy(SafetyPolicy): SafeToUpdate

:SafeToUpdate=True

:CampaignState = Processing

Subscribe(SafeToUpdate)

**opt Check on-going processing**

**loop Until Progress = 100**

:CampaignState = Approval\_Activate

110 of 122

GetProcessProgress(transferId2): ProcessingStatusType

:progress=100

**Figure D.5: Packages processing by UCMs**

— AUTOSAR CONFIDENTIAL —

ProcessSwPackage(transferId2): ProcessSwPacakgeReturnType

GetSwPackages(SwInfoName2): SwClusterInfoVectorType

GetProcessProgress(transferId1): ProcessingStatusType

:progress=100

:ProcessSwPackageReturn

ProcessSwPackage(transferId1): ProcessSwPackageReturnType

GetSwPackages(): SwClusterInfoVectorType

**loop Until Progress = 100**

Vehicle State Manager *(from Actors)*

Subscribe(CurrentStatus)

:CurrentStatus=ready

ParseVehiclePackageManifest(): CampaignOrchestration, Dependencies

CheckVehicleSWCLDependencies (VehiclePackageDependencies)

Management

AUTOSAR AP R19-11

CheckSWCLAvailableMemory (SWCLPayloadSize)

ManifestConsistencyCheck()

ParseActionFromManifest()

PackageIntegrityCheck()

111 of 122

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-110-0"></span>Management

UCM sub 2 *(from Actors)*

**D.5 Package activation**

:CampaignState=Processing

:True

:CampaignState=Processing

:CampaignState=Activated

:CampaignState=IDLE

112 of 122

Driver Interface *(from Actors)*

**opt Optional Action**

**sd** [UseCase] 5 Software packages activation [5 Software packages activation]

:CampaignState=Approval\_Activate

DriverNotification(State, ApprovalRequiredFlag, SafetyPolicy)

UCM master *(from Actors)*

**par Activations could be performed in parallel**

**opt Check Vehicle Safety conditions before/during activation**

ApplyPolicy(SafetyPolicy): SafeToUpdate

:SafeToUpdate=True

WaitApproval()

:CurrentStatus = ACTIVATING

Activate(ActivationMethod)

:READY

Subscribe(CurrentStatus)

:VehicleState

:CurrentStatus = VERIFYING

:0

:CurrentStatus = ACTIVATED

VehicleChecks()

:CurrentStatus = IDLE :CurrentStatus = CLEANING\_UP

Finish()

UCM sub 1 *(from Actors)*

:CurrentStatus = CLEANING\_UP

**Figure D.6: Packages activation by UCMs**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

:CurrentStatus = ACTIVATED

:0

:CurrentStatus = VERIFYING

Finish() :CurrentStatus = IDLE

:READY

Activate(ActivationMethod)

:CurrentStatus = ACTIVATING

Subscribe(CurrentStatus)

Vehicle State Manager *(from Actors)*

Management

AUTOSAR AP R19-11

Sw restart activation

CheckPackageDependencies (SWCLDependencies)

DefineActivationMethod (Manifest or ActionMethod)

stopOldSWCLIfNeeded()

startNewSWCLIfNeeded()

Partition activation

CheckPackageDependencies(SWCLDependencies)

swapPartitionAndSyncThem()

DefineActivationMethod(Manifest or ActionMethod)

UCM sub 1 *(from Actors)*

Verifying if Failing :CurrentStatus = ROLLING-BACK

:CurrentStatus = VERIFYING

Activate(CampaignOrchestration)

Subscribe(CurrentStatus)

:READY

:CurrentStatus = ACTIVATING

Finish()

:CurrentStatus = ROLLED-BACK

:CurrentStatus = CLEANING\_UP

**Figure D.7: Packages rollback by UCMs**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-112-0"></span>**D.6 Package rollback**

OTA Client *(from Actors)*

113 of 122

**sd** [UseCase] 5.1 Software clusters rollback [5.1 Software clusters rollback]

Driver Interface *(from Actors)*

UCM master *(from Actors)*

:CampaignState=ROLLBACK

:CampaignState=Processing

:CampaignState=IDLE

Management

AUTOSAR AP R19-11

CheckPackageDependencies (SWCLDependencies)

DefineActivationMethod (Manifest or ActionMethod)

UCM sub 1 *(from Actors)*

:GetHistoryReturnType

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

GetHistory(timeStampGE, timeStampLT)

CampaignJudgement()

DriverNotification(State, ApprovalRequiredFlag, SafetyPolicy)

**Figure D.8: Campaign reporting to backend**

— AUTOSAR CONFIDENTIAL —

CampaignAggregation()

:IDLE

Subscribe(CurrentStatus)

GetHistory(timeStampGE, timeStampLT)

<span id="page-113-0"></span>**D.7 Campaign reporting**

**sd** [UseCase] 6 Campaign reporting [6 Campaign reporting]

Driver Interface *(from Actors)*

:CampaignState=IDLE

**opt Optional Action**

:CampaignState = IDLE

getHistory(timeFrom, timeTo)

:GetHistoryVectorType

114 of 122

UCM master *(from Actors)*

**opt**

**par Checking UCM slaves states**

:IDLE

:GetHistoryReturnType

Subscribe(CurrentStatus)

**opt Check UCM state**

OTA Client *(from Actors)* Management

AUTOSAR AP R19-11

UCM sub 2 *(from Actors)*

<span id="page-114-0"></span>**E Security Analysis of Installation and Update**

the selected topics:

channel.

be installed.

115 of 122

<span id="page-114-2"></span>**E.2 Securing Calls to UCM**

tion, is additionally required.

<span id="page-114-1"></span>**E.1 Securing Software Package**

Package after the authentication is done at TransferExit.

This chapter presents a summary for the security analysis of the UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice on

UCM is responsible for applying changes of the platform and applications contained in the Software Packages it receives. Therefore, integrity and authenticity of Software Packages are critical to protect system integrity. It shall be ensured that the Software Packages are neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that Software Package resides in UCM before being activated shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Software

Information disclosure is another security threat category that might be applicable to Software Packages. Packages that contain sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and authenticity when being persisted or transmitted over a communication

Another aspect of protecting Software Update Packages is their freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Update Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can

UCM provides a very critical functionality in the platform that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to UCM, meaning only legitimate callers should be allowed to reach the UCM service interface. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the UCM interface shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of communica-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Management

Moreover, some API methods of the UCM interface returns sensitive information about the platform. This subset (GetSwClusterInfo, GetSwClusterChangeInfo, Get-Log, GetHistory, GetSwPackages) shall be protected against information disclosure

A similar reasoning is applicable for securing the communication between UCM Master and its clients. Regarding protection against information disclosure, GetSwClusterInfo, SwPackageInventory and GetHistory for UCM Master shall only be called over confi-

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to UCM. The attack could block the calls to or the response from UCM. In both cases the caller of the service may assume that UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both UCM and the UCM Client consider reporting security events when same calls repeatedly received at UCM or calls repeatedly fail at the caller side. This information could potentially be picked up by Intrusion Detection Systems or Anomaly

According to the current specification, the available resources for transferring a Software Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. This scenario is also applicable to UCM Master when receiving data from its client. A similar case is possible for processing of Software Package, as the resources are only checked at the beginning but not reserved. In this regard, a solution could be to reserve the necessary resources for the Software Package transfer or processing from the beginning to prevent attacks aiming

At the same time, reserving the resources might provide opportunity to the attacker in other scenarios. The specification allows transferring multiple Software Packages in parallel. Consequently, a misbehaving or compromised client can open unlimited number of transfer sessions causing UCM to run out of resources. To cope with this

The AUTOSAR specification does not enforce any expiry time for the established transfer sessions. As a result, the resources that are hold by an ongoing session will not

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

scenario, a threshold for the number of parallel transfer sessions can be defined.

and should only be reachable over a channel that provides confidentiality.

dential channels.

Detection Systems.

at such scenarios.

116 of 122

<span id="page-115-2"></span>**E.5 Zombie Sessions**

<span id="page-115-1"></span>**E.4 Resource Starvation**

<span id="page-115-0"></span>**E.3 Suppressing Call to UCM**

Management

be released no matter how long time it takes. At the same time, in certain cases it may take a long time for larger software packages to be transferred to UCM or UCM Master, especially when they are received from external sources with weak connectivity on-the-fly. However, a timeout may be considered for such a transfer to prevent attackers from mounting denial of service attacks by long term allocation of resources.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

117 of 122

Management

<span id="page-117-0"></span>**F History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R19-03.**

<span id="page-117-2"></span>**F.1.1 Added Traceables in R19-11**

[\[SWS\\_UCM\\_00009\]](#page-45-6) [UCM](#page-8-2) exposing its identifier

[\[SWS\\_UCM\\_00163\]](#page-36-6) Action in Cleaning-up state

[\[SWS\\_UCM\\_00166\]](#page-31-6) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-31-5) Cancelling streamed packages

[\[SWS\\_UCM\\_00165\]](#page-31-4) Processing from stream

[\[SWS\\_UCM\\_00170\]](#page-40-5) Log message retrieving [\[SWS\\_UCM\\_00171\]](#page-40-6) Log level changing

[\[SWS\\_UCM\\_00172\]](#page-40-7) Log messages removing [\[SWS\\_UCM\\_00173\]](#page-59-7) UCMIdentifierType table [\[SWS\\_UCM\\_00174\]](#page-60-3) SwNameVectorType table

118 of 122

[\[SWS\\_UCM\\_00175\]](#page-60-4) StrongRevisionLabelString table [\[SWS\\_UCM\\_00176\]](#page-60-5) SwNameVersionType table

[\[SWS\\_UCM\\_00177\]](#page-61-4) SwNameVersionVectorType table

[\[SWS\\_UCM\\_00179\]](#page-85-2) RequiredPort VehicleStateManager [\[SWS\\_UCM\\_00180\]](#page-83-2) RequiredPort VehicleDriverApplication

[\[SWS\\_UCM\\_00178\]](#page-77-2) ProvidedPort VehiclePackageManagement

[\[SWS\\_UCM\\_00181\]](#page-77-1) ProvidedInterface VehiclePackageManagement [\[SWS\\_UCM\\_00182\]](#page-84-0) RequiredInterface VehicleDriverApplication [\[SWS\\_UCM\\_00183\]](#page-85-1) RequiredInterface VehicleStateManager

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[\[SWS\\_UCM\\_00164\]](#page-36-7) Cleaning up of Software Packages

[\[SWS\\_UCM\\_00168\]](#page-31-7) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-31-8) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00105\]](#page-42-2) UCM confidential information handling

**Number Heading**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-117-1"></span>**F.1 Specification Item History of this document compared to**

[\[SWS\\_UCM\\_00161\]](#page-32-0) Check Software Package version compatibility against [UCM](#page-8-2) version

[\[SWS\\_UCM\\_00162\]](#page-36-5) Entering the Cleaning-up state after a RevertProcessedSwPackages call

Management

4

Transferring of software packages on kProcessApproving or kProcess-

Start transfer of a [Vehicle Package](#page-8-10) or [Software Package](#page-8-9)to [UCM Mas-](#page-8-6)

[UCM Master](#page-8-6) shall be able to set the safety policy to be computed by Vehicle

**Number Heading**

ing state

[ter](#page-8-6)

[\[SWS\\_UCM\\_01001\]](#page-44-3) [UCM Master](#page-8-6) processes [Vehicle Package](#page-8-10) [\[SWS\\_UCM\\_01002\]](#page-44-1) [UCM Master](#page-8-6) shall provide UCM services [\[SWS\\_UCM\\_01003\]](#page-44-4) [UCM Master](#page-8-6) checks states of [UCM](#page-8-2) subordinates

[\[SWS\\_UCM\\_01005\]](#page-45-7) [UCM Master](#page-8-6) is discovering [UCM](#page-8-2)s in vehicle [\[SWS\\_UCM\\_01006\]](#page-45-2) [Vehicle Package](#page-8-10) transfer to [UCM Master](#page-8-6)

[\[SWS\\_UCM\\_01105\]](#page-47-4) Interaction of [UCM Master](#page-8-6) with Vehicle Driver

[\[SWS\\_UCM\\_01106\]](#page-47-2) Exclusive use of Vehicle Driver Interface

State Manager [\[SWS\\_UCM\\_01111\]](#page-48-0) Exclusive use of Vehicle State Manager

[\[SWS\\_UCM\\_01113\]](#page-48-4) Switching vehicle into update mode

[\[SWS\\_UCM\\_01115\]](#page-87-1) VehicleStateManagerErrorDomain [\[SWS\\_UCM\\_01116\]](#page-88-1) VehicleDriverApplicationErrorDomain

[\[SWS\\_UCM\\_01201\]](#page-49-2) Sequential orchestration of campaigns

[\[SWS\\_UCM\\_01205\]](#page-50-3) [UCM Master](#page-8-6) internal state persistency [\[SWS\\_UCM\\_01206\]](#page-50-4) Trigger on kTransferApproving state

[\[SWS\\_UCM\\_01207\]](#page-50-5) Trigger on kTransferring state [\[SWS\\_UCM\\_01208\]](#page-50-6) Trigger on kProcessApproving state

[\[SWS\\_UCM\\_01209\]](#page-50-7) Trigger on kProcessing state

[\[SWS\\_UCM\\_01114\]](#page-68-3) SafetyPolicyType table

[\[SWS\\_UCM\\_01177\]](#page-67-5) CampaignStateType table

[\[SWS\\_UCM\\_01203\]](#page-49-1) CampaignState field

[\[SWS\\_UCM\\_01204\]](#page-50-2) Initial state

[\[SWS\\_UCM\\_01004\]](#page-44-2) Only one [UCM Master](#page-8-6) shall be active per network domain

[\[SWS\\_UCM\\_01008\]](#page-45-4) Transfer data of a [Vehicle Package](#page-8-10) to [UCM Master](#page-8-6) [\[SWS\\_UCM\\_01009\]](#page-45-5) Exit the transfer of a [Vehicle Package](#page-8-10) to [UCM Master](#page-8-6) [\[SWS\\_UCM\\_01010\]](#page-46-5) Delete a [Vehicle Package](#page-8-10) transferred to [UCM Master](#page-8-6)

[\[SWS\\_UCM\\_01101\]](#page-46-2) Provide information of installed [Software Clusters](#page-8-7) in vehicle [\[SWS\\_UCM\\_01102\]](#page-46-3) Get information of available [Software Clusters](#page-8-7) in [Backend](#page-8-16) [\[SWS\\_UCM\\_01103\]](#page-46-4) Inform [Backend](#page-8-16) of needed [Software Clusters](#page-8-7) for an update

[\[SWS\\_UCM\\_01107\]](#page-47-5) [UCM Master](#page-8-6) provides progress information to Vehicle Driver

[\[SWS\\_UCM\\_01109\]](#page-48-1) Vehicle State Manager shall provide to [UCM Master](#page-8-6) a safety state

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[\[SWS\\_UCM\\_01108\]](#page-47-3) Unsupported safety policy by Vehicle driver interface

[\[SWS\\_UCM\\_01112\]](#page-48-3) Unsupported safety policy by Vehicle State Manager

[\[SWS\\_UCM\\_00210\]](#page-50-1)

[\[SWS\\_UCM\\_01007\]](#page-45-3)

[\[SWS\\_UCM\\_01110\]](#page-48-2)

119 of 122

Management

4

[\[SWS\\_UCM\\_01220\]](#page-51-8) Transition from kIdle state to kVehiclePackageTransferring state [\[SWS\\_UCM\\_01221\]](#page-51-9) Transition from kVehiclePackageTransferring state to kIdle state

[\[SWS\\_UCM\\_01224\]](#page-52-2) Transition from kTransferApproving state to kTransferring state

[\[SWS\\_UCM\\_01226\]](#page-52-4) Transition from kTransferring state to kTransferApproving state

[\[SWS\\_UCM\\_01230\]](#page-53-0) Transition from kTransferring state to kProcessApproving state [\[SWS\\_UCM\\_01231\]](#page-53-1) Transition from kProcessApproving state to kProcessing state

[\[SWS\\_UCM\\_01233\]](#page-53-3) Transition from kProcessing state to kProcessApproving state

[\[SWS\\_UCM\\_01235\]](#page-53-5) Transition from kProcessing state to kActivateApproving state

[\[SWS\\_UCM\\_01237\]](#page-54-0) Transition from kActivateApproving state to kActivating state

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[\[SWS\\_UCM\\_01225\]](#page-52-3) Transition from kTransferApproving state to kIdle state

[\[SWS\\_UCM\\_01228\]](#page-52-6) Transition from kTransferring state to kProcessing state

[\[SWS\\_UCM\\_01232\]](#page-53-2) Transition from kProcessApproving state to kIdle state

[\[SWS\\_UCM\\_01234\]](#page-53-4) Transition from kProcessing state to kActivating state

[\[SWS\\_UCM\\_01238\]](#page-54-1) Transition from kActivateApproving state to kIdle state [\[SWS\\_UCM\\_01239\]](#page-54-2) Transition from kActivating state to kRollingBack state [\[SWS\\_UCM\\_01240\]](#page-54-3) Transition from kActivating state to kVehicleChecking state [\[SWS\\_UCM\\_01241\]](#page-54-4) Transition from kVehicleChecking state to kRollingBack state

[\[SWS\\_UCM\\_01242\]](#page-54-5) Transition from kVehicleChecking state to kIdle state [\[SWS\\_UCM\\_01243\]](#page-54-6) Transition from kRollingBack state to kIdle state [\[SWS\\_UCM\\_01244\]](#page-54-7) Cancellation of an update campaign shall be possible

[\[SWS\\_UCM\\_01245\]](#page-55-3) Cancellation during activation shall be possible [\[SWS\\_UCM\\_01246\]](#page-55-4) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01236\]](#page-53-6) Transition from kProcessing state to kIdle state

[\[SWS\\_UCM\\_01227\]](#page-52-5) Transition from kTransferring state to kIdle state

Transition from kVehiclePackageTransferring state to kTransfer-

Transition from kVehiclePackageTransferring state to kTransferAp-

**Number Heading**

[\[SWS\\_UCM\\_01222\]](#page-52-0)

[\[SWS\\_UCM\\_01223\]](#page-52-1)

120 of 122

[\[SWS\\_UCM\\_01211\]](#page-50-8) Trigger on kActivateApproving state

[\[SWS\\_UCM\\_01213\]](#page-51-2) Trigger on kVehicleChecking state [\[SWS\\_UCM\\_01214\]](#page-51-3) Final action on kVehicleChecking state

[\[SWS\\_UCM\\_01218\]](#page-51-1) Transition from kIdle state to kSyncing state [\[SWS\\_UCM\\_01219\]](#page-51-7) Transition from kSyncing state to kIdle state

[\[SWS\\_UCM\\_01212\]](#page-50-9) Trigger on kActivating state

[\[SWS\\_UCM\\_01215\]](#page-51-4) Trigger on kRollingBack state [\[SWS\\_UCM\\_01216\]](#page-51-5) Final action on kRollingBack state [\[SWS\\_UCM\\_01217\]](#page-51-6) Monitoring of UCM subordinates

ring state

proving state

[\[SWS\\_UCM\\_01229\]](#page-52-7) SafetyPolicy while processing stream

Management

4

**Table F.1: Added Traceables in R19-11**

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-26-3)[STR\\_00001\]](#page-26-3)

[\[SWS\\_UCM\\_01247\]](#page-55-1) Method to read History Report [\[SWS\\_UCM\\_01248\]](#page-55-2) Content of History Report

[\[SWS\\_UCM\\_01301\]](#page-57-3) [Vehicle Package](#page-8-10) authentication

[\[SWS\\_UCM\\_01304\]](#page-57-1) Confidential information protection

[\[SWS\\_UCM\\_00003\]](#page-32-4) Cancelling the package processing

[\[SWS\\_UCM\\_00018\]](#page-32-5) Providing Progress Information

[\[SWS\\_UCM\\_00111\]](#page-36-0) Entering the Rolled-back state [\[SWS\\_UCM\\_00112\]](#page-26-1) [Software Cluster](#page-8-7) and version

[\[SWS\\_UCM\\_00027\]](#page-37-3) Delta Package activation [\[SWS\\_UCM\\_00071\]](#page-59-5) SwNameType table

[\[SWS\\_UCM\\_00017\]](#page-34-0) Sequential [Software Package](#page-8-9) Processing

[\[SWS\\_UCM\\_00081\]](#page-34-1) Processing state of Package Management

[\[SWS\\_UCM\\_00104\]](#page-32-3) Consistency Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-26-2) [Software Cluster](#page-8-7) and version error

[\[SWS\\_UCM\\_00082\]](#page-34-2) Exit from Processing state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-36-1) Entering the RollingBack state after a Rollback call

[\[SWS\\_UCM\\_00146\]](#page-36-3) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00149\]](#page-34-6) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00103\]](#page-41-2) Update to older [Software Cluster](#page-8-7) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-34-8) Entering the Ready state of Package Management after a Cancel call [\[SWS\\_UCM\\_00155\]](#page-36-4) Entering the RollingBack state after a failure in the Verifying state

**Table F.2: Changed Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-120-0"></span>**F.1.2 Changed Traceables in R19-11**

**Number Heading**

[\[SWS\\_UCM\\_00102\]](#page-27-1) Update state

121 of 122

[\[SWS\\_UCM\\_01302\]](#page-57-4) [Vehicle Package](#page-8-10) authentication failure [\[SWS\\_UCM\\_01303\]](#page-57-2) Dependencies between [Software Packages](#page-8-9) Management

<span id="page-121-0"></span>**F.1.3 Deleted Traceables in R19-11**

[SWS\_UCM\_00012] Log message retrieving [SWS\_UCM\_00114] ActivateOptionType table

**Table F.3: Deleted Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Number Heading**

[SWS\_UCM\_00144] Log error

122 of 122

Management