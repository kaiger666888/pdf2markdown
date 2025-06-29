Configuration Management

• Renamed to SWS\_UpdateAnd-ConfigurationManagement

• Refactored UCM Master API • Simplified UCM Master State

• Detailed campaign history

• Introduced UCM Master concept • Software Package state machine updated for processing while

• Reviewed UCM State Machine • Added new security analysis

• Changed Document Status from

• Vehicle State Manager API detailing

• Classic Plaftorm update specification

• UCM errors ordering

for UCM Master

Machine

information

streaming

appendix

1 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Final to published

**Document Title** Specification of Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

Management

• Updating Package Management

• New requirements for robustness

• Fixing errors in chapter Service

• Extended and updated service

• Introduction of Software Package • Introduction to securing update

• Improving specification item atomicity

• Updated interaction other functional clusters like PER and EMO/SM • Introduction of vehicle package

state machine

against reset

Interfaces

distribution

interface

process

2 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

• Initial release

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other functional clusters](#page-13-0) 14

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-25-0) 26

4 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[7.1 UCM](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.1 Software Cluster lifecycle](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26 [7.1.2 Technical Overview](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.2.1 Software Package Management](#page-27-0) . . . . . . . . . . . 28 [7.1.2.2 Runtime dependencies](#page-31-0) . . . . . . . . . . . . . . . . . 32 [7.1.2.3 Update scope and State Management](#page-31-1) . . . . . . . . 32 [7.1.3 Transferring Software Packages](#page-32-0) . . . . . . . . . . . . . . . . 33 [7.1.3.1 Error handling in TransferStart](#page-35-0) . . . . . . . . . . . . . 36 [7.1.3.2 Error handling in TransferData](#page-35-1) . . . . . . . . . . . . . 36 [7.1.3.3 Error handling in TransferExit](#page-37-0) . . . . . . . . . . . . . 38 [7.1.3.4 Error handling in DeleteTransfer](#page-38-0) . . . . . . . . . . . . 39 [7.1.4 Processing of Software Packages from a stream](#page-38-1) . . . . . . . 39 [7.1.5 Processing Software Packages](#page-39-0) . . . . . . . . . . . . . . . . . 40 [7.1.5.1 Error handling during Processing Software Packages](#page-40-0) 41 [7.1.5.2 Error handling for Cancel](#page-42-0) . . . . . . . . . . . . . . . 43 [7.1.5.3 Error handling for RevertProcessedSwPackages](#page-43-0) . . 44 [7.1.5.4 Error handling for GetSwProcessProgress](#page-43-1) . . . . . . 44 [7.1.6 Activation and Rollback](#page-43-2) . . . . . . . . . . . . . . . . . . . . . 44 [7.1.6.1 Activation](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.1.6.2 Rollback](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.1.6.3 Boot options](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [7.1.6.4 Finishing activation](#page-46-1) . . . . . . . . . . . . . . . . . . . 47

[4.1 Known Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Interfaces to Adaptive State Management](#page-13-1) . . . . . . . . . . . . . . . . 14 [5.2 UCM service over ara::com](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.3 Interfaces to Adaptive Crypto Interface](#page-13-3) . . . . . . . . . . . . . . . . . . 14 [5.4 Interfaces to Identity and Access Management](#page-14-0) . . . . . . . . . . . . . 15 [5.5 UCM use of Persistency library](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Further applicable specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

Management

[7.1.7 Status Reporting](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.8 Robustness against reset](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [7.1.8.1 Boot monitoring](#page-52-1) . . . . . . . . . . . . . . . . . . . . . 53 [7.1.9 History](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.1.10 Version Reporting](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.1.11 Securing Software Updates](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [7.1.12 Functional cluster lifecycle](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [7.1.12.1 Shutdown behaviour](#page-54-1) . . . . . . . . . . . . . . . . . . 55

[7.2 UCM Master](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.2.1 UCM Master Functional Cluster lifecycle](#page-55-1) . . . . . . . . . . . 56 [7.2.2 Technical Overview](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . 56 [7.2.3 UCM Master general behaviour](#page-56-0) . . . . . . . . . . . . . . . . 57 [7.2.4 UCM identification](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.2.5 UCM Master Software Packages transfer or streaming](#page-57-1) . . . . 58 [7.2.6 Adaptive Applications interacting with UCM Master](#page-58-0) . . . . . . 59 [7.2.6.1 OTA Client](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.2.6.2 Vehicle Driver Interface](#page-60-0) . . . . . . . . . . . . . . . . 61 [7.2.6.3 Vehicle State Manager](#page-61-0) . . . . . . . . . . . . . . . . . 62 [7.2.6.4 Flashing Adapter](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [7.2.7 Non Adaptive Platform update](#page-64-0) . . . . . . . . . . . . . . . . . 65 [7.2.7.1 D-PDU API implementation support](#page-64-1) . . . . . . . . . 65 [7.2.7.2 Not required D-PDU API concepts](#page-65-0) . . . . . . . . . . 66 [7.2.7.3 Not required D-PDU API functions](#page-65-1) . . . . . . . . . . 66

[7.2.7.4 Classic platform update with UCM Master and diag-](#page-67-0)

[7.2.8 Status reporting](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.2.8.1 States](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.2.8.2 States Transitions](#page-71-0) . . . . . . . . . . . . . . . . . . . . 72 [7.2.9 Campaign cancelling](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [7.2.10 Campaign Reporting](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74 [7.2.11 Content of Vehicle Package](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [7.2.12 Vehicle update security and confidentiality](#page-76-0) . . . . . . . . . . 77

[8 API specification](#page-77-0) 78

[9 Service Interfaces](#page-78-0) 79

5 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[9.1 Type definitions](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.1 UCMIdentifierType](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.2 TransferIdType](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.3 SwNameType](#page-78-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.4 SwNameVectorType](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.5 StrongRevisionLabelString](#page-79-1) . . . . . . . . . . . . . . . . . . . 80 [9.1.6 SwNameVersionType](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.7 SwNameVersionVectorType](#page-79-3) . . . . . . . . . . . . . . . . . . . 80 [9.1.8 ByteVectorType](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.9 SwPackageStateType](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.10 SwPackageInfoType](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . 81

[nostic tool](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . 68

Management

[9.1.11 SwPackageInfoVectorType](#page-81-0) . . . . . . . . . . . . . . . . . . . 82 [9.1.12 SwDescType](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.13 SwDescVectorType](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [9.1.14 SwPackageDescType](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [9.1.15 SwPackageDescVectorType](#page-82-2) . . . . . . . . . . . . . . . . . . 83 [9.1.16 SwClusterStateType](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [9.1.17 SwClusterInfoType](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.1.18 SwClusterInfoVectorType](#page-83-2) . . . . . . . . . . . . . . . . . . . . 84 [9.1.19 PackageManagementStatusType](#page-84-0) . . . . . . . . . . . . . . . . 85 [9.1.20 ActionType](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.1.21 ResultType](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.1.22 GetHistoryType](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.1.23 GetHistoryVectorType](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . 86 [9.1.24 CampaignHistoryType](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.25 CampaignErrorType](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.26 CampaignFailureType](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.27 UCMStepErrorType](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [9.1.28 SoftwarePackageStepType](#page-87-1) . . . . . . . . . . . . . . . . . . . 88 [9.1.29 HistoryVectorType](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . 88 [9.1.30 CampaignStateType](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.31 TransferStateType](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.32 SafetyConditionType](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . 90 [9.1.33 SafetyConditionsVectorType](#page-89-1) . . . . . . . . . . . . . . . . . . 90 [9.1.34 SafetyStatesType](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . 90 [9.1.35 SafetyStatesVectorType](#page-90-0) . . . . . . . . . . . . . . . . . . . . . 91 [9.2 Provided Service Interfaces](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.2.1 Package Management](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . 91 [9.2.2 Vehicle Package Management](#page-97-0) . . . . . . . . . . . . . . . . . 98 [9.2.3 Vehicle Driver Application Interface](#page-103-0) . . . . . . . . . . . . . . 104 [9.2.4 Vehicle State Manager](#page-107-0) . . . . . . . . . . . . . . . . . . . . . 108 [9.3 Required Interface](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [9.3.1 State Management Update Request](#page-108-1) . . . . . . . . . . . . . . 109 [9.4 Application Errors](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [9.4.1 Application Error Domain](#page-108-3) . . . . . . . . . . . . . . . . . . . . 109 [9.4.1.1 UCMErrorDomain](#page-108-4) . . . . . . . . . . . . . . . . . . . 109

[10 Sequence diagrams](#page-110-0) 111

[A Mentioned Manifest Elements](#page-116-0) 117

[B Interfaces to other Functional Clusters \(informative\)](#page-124-0) 125

6 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[10.1 Update process](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.2 Data transmission](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [10.3 Package processing](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.4 Activation](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.5 Failing activation](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.6 UCM Master simplified vehicle update](#page-115-0) . . . . . . . . . . . . . . . . . . 116

Management

[B.1 Overview](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [B.2 Interfaces Tables](#page-124-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [B.2.1 UCM update notification](#page-124-3) . . . . . . . . . . . . . . . . . . . . . 125

[C Packages distribution within vehicle detailed sequence examples](#page-125-0) 126

[D Security Analysis of Installation and Update](#page-133-0) 134

[E History of Constraints and Specification Items](#page-136-0) 137

[to AUTOSAR Release R19-11.](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . 137 [E.1.1 Added Traceables in R19-11](#page-136-2) . . . . . . . . . . . . . . . . . . 137 [E.1.2 Changed Traceables in R19-11](#page-139-0) . . . . . . . . . . . . . . . . . 140 [E.1.3 Deleted Traceables in R19-11](#page-139-1) . . . . . . . . . . . . . . . . . 140 [E.1.4 Added Constraints in R19-11](#page-140-0) . . . . . . . . . . . . . . . . . . 141 [E.1.5 Changed Constraints in R19-11](#page-140-1) . . . . . . . . . . . . . . . . 141 [E.1.6 Deleted Constraints in R19-11](#page-140-2) . . . . . . . . . . . . . . . . . 141

[to AUTOSAR Release R20-11.](#page-140-3) . . . . . . . . . . . . . . . . . . . . . . 141 [E.2.1 Added Traceables in R20-11](#page-140-4) . . . . . . . . . . . . . . . . . . 141 [E.2.2 Changed Traceables in R20-11](#page-143-0) . . . . . . . . . . . . . . . . . 144 [E.2.3 Deleted Traceables in R20-11](#page-146-0) . . . . . . . . . . . . . . . . . 147 [E.2.4 Added Constraints in R20-11](#page-147-0) . . . . . . . . . . . . . . . . . . 148 [E.2.5 Changed Constraints in R20-11](#page-147-1) . . . . . . . . . . . . . . . . 148 [E.2.6 Deleted Constraints in R20-11](#page-147-2) . . . . . . . . . . . . . . . . . 148

[to AUTOSAR Release R21-11.](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . 149 [E.3.1 Added Traceables in R21-11](#page-148-1) . . . . . . . . . . . . . . . . . . 149 [E.3.2 Changed Traceables in R21-11](#page-149-0) . . . . . . . . . . . . . . . . . 150 [E.3.3 Deleted Traceables in R21-11](#page-153-0) . . . . . . . . . . . . . . . . . 154 [E.3.4 Added Constraints in R21-11](#page-153-1) . . . . . . . . . . . . . . . . . . 154 [E.3.5 Changed Constraints in R21-11](#page-153-2) . . . . . . . . . . . . . . . . 154 [E.3.6 Deleted Constraints in R21-11](#page-154-0) . . . . . . . . . . . . . . . . . 155

[E.1 Constraint and Specification Item History of this document according](#page-136-1)

[E.2 Constraint and Specification Item History of this document according](#page-140-3)

[E.3 Constraint and Specification Item History of this document according](#page-148-0)

7 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[D.1 Securing Software Package](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . 134 [D.2 Securing Calls to UCM](#page-133-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [D.3 Suppressing Call to UCM](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [D.4 Resource Starvation](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [D.5 Zombie Sessions](#page-134-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135

[C.1 Collect information of present Software Clusters in vehicle](#page-125-1) . . . . . . . 126 [C.2 Action computation](#page-125-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [C.2.1 Pull package from Backend into vehicle](#page-126-0) . . . . . . . . . . . . 127 [C.2.2 Push package from backend into vehicle](#page-126-1) . . . . . . . . . . . 127 [C.3 Packages transfer from backend into targeted UCM](#page-128-0) . . . . . . . . . . . 129 [C.4 Package processing](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [C.5 Package activation](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [C.6 Package rollback](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [C.7 Campaign reporting](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133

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

8 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

<span id="page-8-25"></span>Vehicle State Manager see [\[1\]](#page-10-3) AUTOSAR Glossary

<span id="page-8-21"></span><span id="page-8-16"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration VCI Vehicle Communication Interface

<span id="page-8-30"></span><span id="page-8-29"></span>RDF Root Description File MDF Module Description File

technical term. And to refer to the correct document.

<span id="page-8-23"></span><span id="page-8-15"></span><span id="page-8-12"></span><span id="page-8-7"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-1"></span>Adaptive Application see [\[1\]](#page-10-3) AUTOSAR Glossary Application see [\[1\]](#page-10-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-10-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-10-3) AUTOSAR Glossary Electronic Control Unit see [\[1\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-10-3) AUTOSAR Glossary Manifest see [\[1\]](#page-10-3) AUTOSAR Glossary Executable see [\[1\]](#page-10-3) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-10-3) AUTOSAR Glossary Machine see [\[1\]](#page-10-3) AUTOSAR Glossary Service see [\[1\]](#page-10-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-10-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-10-3) AUTOSAR Glossary

<span id="page-8-18"></span><span id="page-8-11"></span><span id="page-8-10"></span><span id="page-8-9"></span><span id="page-8-5"></span>Execution Management see [\[2\]](#page-10-4) AUTOSAR Execution Management MachineFG see [\[2\]](#page-10-4) AUTOSAR Execution Management State Management see [\[3\]](#page-10-5) AUTOSAR State Management Function Group see [\[3\]](#page-10-5) AUTOSAR State Management

<span id="page-8-14"></span><span id="page-8-8"></span><span id="page-8-6"></span>Software Cluster see [\[1\]](#page-10-3) AUTOSAR Glossary Software Package see [\[1\]](#page-10-3) AUTOSAR Glossary Vehicle Package see [\[1\]](#page-10-3) AUTOSAR Glossary

<span id="page-8-19"></span><span id="page-8-17"></span>Communication Management see [\[4\]](#page-10-6) AUTOSAR Communication Management

9 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Term Description**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the UCM module

<span id="page-8-13"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-8-24"></span>OTA Client OTA Client is an Adaptive Application in communication with Backend Over The Air

<span id="page-8-26"></span>D-PDU API Diagnostic Protocol Data Unit Application Programming Interface

<span id="page-8-20"></span>integrity check verification method proving there has not been any alteration of

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

the artefact content

campaign in a vehicle

<span id="page-8-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

<span id="page-8-22"></span>Backend Backend is a server hosting Software Packages

<span id="page-8-28"></span><span id="page-8-27"></span>MVCI Modular Vehicle Communication Interface

Management

**Table 2.1: Reference to Technical Terms**

10 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-10-8"></span>[6] Specification of Cryptography

<span id="page-10-11"></span>[9] Specification of Manifest

<span id="page-10-13"></span>[11] Specification of Persistency

<span id="page-10-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-10-1)

AUTOSAR\_SWS\_Persistency

AUTOSAR\_SWS\_Cryptography

<span id="page-10-4"></span>[2] Specification of Execution Management

AUTOSAR\_SWS\_StateManagement

<span id="page-10-5"></span>[3] Specification of State Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-10-6"></span>[4] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-10-7"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-10-9"></span>[7] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-14"></span>[12] Specification of Platform Health Management

AUTOSAR\_SWS\_PlatformHealthManagement

11 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-10-12"></span>[10] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-10-10"></span>[8] Requirements on Update and Configuration Management AUTOSAR\_RS\_UpdateAndConfigurationManagement

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

Management

<span id="page-11-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-8-2).

AUTOSAR provides a general specification [\[5\]](#page-10-7) which is also applicable for [UCM](#page-8-2). The specification RS General shall be considered as additional and required specification

12 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-12-0"></span>**4 Constraints and assumptions**

[UCM](#page-8-2) is not responsible to initiate the update process. [UCM](#page-8-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR](#page-8-1)

The [UCM](#page-8-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-8-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-8-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-8-1). [UCM](#page-8-2) can update [Adaptive Applications](#page-8-4), the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters and the under-

The [UCM](#page-8-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The possibility to restart a specific application instead of a [Machine](#page-8-5) reboot depends of the kind of update and application, is therefore implementation specific and is defined

[UCM](#page-8-2) does only support updates of ARA::COM and UDS (ISO-14229) compliant [ECU](#page-8-7)s. [UCM](#page-8-2) is not controlling any action done by diagnostic tool directly updating a Classic platform. For instance [UCM](#page-8-2) cannot protect against downgrading of a [Software Cluster](#page-8-8)

13 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Adaptive Platforms](#page-8-1) or [AUTOSAR Classic Platforms](#page-8-3) within the vehicle.

have to be transferred to [UCM](#page-8-2) by using the provided ara::com interface.

<span id="page-12-1"></span>**4.1 Known Limitations**

lying OS.

tween [UCM](#page-8-2) and its user.

in the [Software Package](#page-8-6) manifest.

in a Classic platform by a diagnostic tool.

<span id="page-12-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

Management

<span id="page-13-0"></span>**5 Dependencies to other functional clusters**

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

<span id="page-13-1"></span>**5.1 Interfaces to Adaptive State Management**

the newly installed, updated or removed software.

[State Management](#page-8-10)), before starting the update.

<span id="page-13-3"></span>**5.3 Interfaces to Adaptive Crypto Interface**

integrity and authenticity and to decrypt confidential update data.

<span id="page-13-2"></span>**5.2 UCM service over ara::com**

**Figure 5.1: [UCM](#page-8-2) dependencies to other [Functional Clusters](#page-8-9).**

[UCM](#page-8-2) relies on [State Management](#page-8-10) and its provided UpdateRequest Service Interface to perform the necessary Function Group state changes needed to activate

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine state, by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The Adaptive Application accessing the [UCM](#page-8-2), should make sure that the platform is switched to this state (using interfaces from

The [UCM](#page-8-2) shall provide a service interface over ara::com using methods and fields.

[UCM](#page-8-2) uses Crypto Interface for [AUTOSAR Adaptive Platform](#page-8-1) [\[6\]](#page-10-8) to verify package

14 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

AUTOSAR AP R21-11

Dependencies to Functional Clusters

Identity & Access Management

Persistency Crypto API State Management

<span id="page-14-0"></span>**5.4 Interfaces to Identity and Access Management**

interface [PackageManagement](#page-90-3).

recover after reboot.

<span id="page-14-1"></span>**5.5 UCM use of Persistency library**

Identity and Access Management [\[7\]](#page-10-9) controls the [UCM](#page-8-2)'s Clients access to [UCM](#page-8-2)'s service

[UCM](#page-8-2) may use ara::per to store internal status information. This can e.g. be used to

15 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00202\]](#page-54-2)

[\[SWS\\_UCM\\_00242\]](#page-45-1)

[\[SWS\\_UCM\\_00001\]](#page-39-1) [\[SWS\\_UCM\\_00017\]](#page-41-0) [\[SWS\\_UCM\\_00073\]](#page-90-4) [\[SWS\\_UCM\\_00099\]](#page-31-2) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00137\]](#page-39-2) [\[SWS\\_UCM\\_00165\]](#page-38-2) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00240\]](#page-47-1) [\[SWS\\_UCM\\_00266\]](#page-49-0)

[\[SWS\\_UCM\\_00004\]](#page-53-2) [\[SWS\\_UCM\\_00038\]](#page-80-3) [\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00040\]](#page-81-2) [\[SWS\\_UCM\\_00071\]](#page-78-5) [\[SWS\\_UCM\\_00077\]](#page-83-3) [\[SWS\\_UCM\\_00078\]](#page-83-4) [\[SWS\\_UCM\\_00079\]](#page-83-5) [\[SWS\\_UCM\\_00112\]](#page-30-0) [\[SWS\\_UCM\\_00130\]](#page-30-1) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00174\]](#page-79-4) [\[SWS\\_UCM\\_00175\]](#page-79-5) [\[SWS\\_UCM\\_00176\]](#page-79-6) [\[SWS\\_UCM\\_00177\]](#page-79-7) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00185\]](#page-53-3) [\[SWS\\_UCM\\_00186\]](#page-81-3) [\[SWS\\_UCM\\_00187\]](#page-82-3) [\[SWS\\_UCM\\_01114\]](#page-89-3) [\[SWS\\_UCM\\_01136\]](#page-89-4) [\[SWS\\_UCM\\_01137\]](#page-90-6) [\[SWS\\_UCM\\_01138\]](#page-89-5)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-30-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-54-3)

16 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-15-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[8\]](#page-10-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software on [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

version information for an [AUTOSAR Adaptive](#page-8-1)

support a Trusted Platform.

coordinate and control multiple sets of [Applications](#page-8-12).

<span id="page-15-4"></span>**[RS\_EM\_00014]** [Execution Management](#page-8-11) shall

<span id="page-15-2"></span>**[RS\_UCM\_00001]** [UCM](#page-8-2) shall support installing new

<span id="page-15-3"></span>**[RS\_SM\_00001]** [State Management](#page-8-10) shall

<span id="page-15-1"></span>**[RS\_UCM\_00002]** [UCM](#page-8-2) shall support reporting

[Platform](#page-8-1)

Management

[\[SWS\\_UCM\\_00017\]](#page-41-0) [\[SWS\\_UCM\\_00165\]](#page-38-2) [\[SWS\\_UCM\\_00190\]](#page-30-3) [\[SWS\\_UCM\\_00257\]](#page-32-1)

[\[SWS\\_UCM\\_00001\]](#page-39-1) [\[SWS\\_UCM\\_00137\]](#page-39-2) [\[SWS\\_UCM\\_00165\]](#page-38-2) [\[SWS\\_UCM\\_00184\]](#page-31-3) [\[SWS\\_UCM\\_00266\]](#page-49-0) [\[SWS\\_UCM\\_00273\]](#page-31-4)

[\[SWS\\_UCM\\_00001\]](#page-39-1) [\[SWS\\_UCM\\_00137\]](#page-39-2) [\[SWS\\_UCM\\_00266\]](#page-49-0)

[\[SWS\\_UCM\\_00028\]](#page-34-0) [\[SWS\\_UCM\\_00038\]](#page-80-3) [\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00040\]](#page-81-2) [\[SWS\\_UCM\\_00077\]](#page-83-3) [\[SWS\\_UCM\\_00078\]](#page-83-4) [\[SWS\\_UCM\\_00079\]](#page-83-5) [\[SWS\\_UCM\\_00136\]](#page-108-5) [\[SWS\\_UCM\\_00200\]](#page-39-3) [\[SWS\\_UCM\\_00209\]](#page-37-1)

[\[SWS\\_UCM\\_00026\]](#page-45-2) [\[SWS\\_UCM\\_00027\]](#page-44-0) [\[SWS\\_UCM\\_00120\]](#page-31-5) [\[SWS\\_UCM\\_00136\]](#page-108-5) [\[SWS\\_UCM\\_00161\]](#page-41-1) [\[SWS\\_UCM\\_00231\]](#page-42-1) [\[SWS\\_UCM\\_00260\]](#page-49-1)

[\[SWS\\_UCM\\_00005\]](#page-45-3) [\[SWS\\_UCM\\_00024\]](#page-40-1) [\[SWS\\_UCM\\_00107\]](#page-44-1) [\[SWS\\_UCM\\_00110\]](#page-45-4) [\[SWS\\_UCM\\_00111\]](#page-51-0) [\[SWS\\_UCM\\_00126\]](#page-51-1) [\[SWS\\_UCM\\_00127\]](#page-51-2) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00146\]](#page-51-3) [\[SWS\\_UCM\\_00155\]](#page-51-4) [\[SWS\\_UCM\\_00162\]](#page-51-5) [\[SWS\\_UCM\\_00163\]](#page-51-6) [\[SWS\\_UCM\\_00164\]](#page-51-7) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00264\]](#page-51-8) [\[SWS\\_UCM\\_00282\]](#page-46-2)

**Requirement Description Satisfied by**

software on [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

persistent data owned by uninstalled software is deleted

[Package](#page-8-6) authenticity and integrity using strong cryptographic techniques

dependencies are fulfilled

mechanism in case of failed

17 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

installed software on Adaptive

<span id="page-16-0"></span>**[RS\_UCM\_00003]** [UCM](#page-8-2) shall support updating

Platform

<span id="page-16-1"></span>**[RS\_UCM\_00004]** [UCM](#page-8-2) shall support uninstalling

<span id="page-16-4"></span>**[RS\_UCM\_00005]** [UCM](#page-8-2) shall make sure that

<span id="page-16-3"></span>**[RS\_UCM\_00006]** [UCM](#page-8-2) shall verify [Software](#page-8-6)

<span id="page-16-2"></span>**[RS\_UCM\_00007]** [UCM](#page-8-2) shall check that software

<span id="page-16-5"></span>**[RS\_UCM\_00008]** [UCM](#page-8-2) shall support a recovery

update process

Management

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-30-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-54-3)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-30-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-54-3)

[\[SWS\\_UCM\\_CONSTR\\_00012\]](#page-29-0)

[\[SWS\\_UCM\\_00029\]](#page-41-2) [\[SWS\\_UCM\\_00038\]](#page-80-3) [\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00040\]](#page-81-2) [\[SWS\\_UCM\\_00077\]](#page-83-3) [\[SWS\\_UCM\\_00078\]](#page-83-4) [\[SWS\\_UCM\\_00079\]](#page-83-5) [\[SWS\\_UCM\\_00104\]](#page-42-2) [\[SWS\\_UCM\\_00136\]](#page-108-5) [\[SWS\\_UCM\\_00207\]](#page-36-0) [\[SWS\\_UCM\\_00209\]](#page-37-1) [\[SWS\\_UCM\\_00213\]](#page-38-3) [\[SWS\\_UCM\\_00267\]](#page-42-3) [\[SWS\\_UCM\\_01306\]](#page-75-0)

[\[SWS\\_UCM\\_00030\]](#page-53-4) [\[SWS\\_UCM\\_00038\]](#page-80-3) [\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00040\]](#page-81-2) [\[SWS\\_UCM\\_00077\]](#page-83-3) [\[SWS\\_UCM\\_00078\]](#page-83-4) [\[SWS\\_UCM\\_00079\]](#page-83-5) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00185\]](#page-53-3) [\[SWS\\_UCM\\_00186\]](#page-81-3) [\[SWS\\_UCM\\_00187\]](#page-82-3) [\[SWS\\_UCM\\_00191\]](#page-25-3) [\[SWS\\_UCM\\_00192\]](#page-25-4) [\[SWS\\_UCM\\_00193\]](#page-25-5) [\[SWS\\_UCM\\_00194\]](#page-26-1) [\[SWS\\_UCM\\_00195\]](#page-25-6) [\[SWS\\_UCM\\_00196\]](#page-26-2) [\[SWS\\_UCM\\_00197\]](#page-26-3) [\[SWS\\_UCM\\_00198\]](#page-26-4) [\[SWS\\_UCM\\_00199\]](#page-26-5) [\[SWS\\_UCM\\_00286\]](#page-26-6) [\[SWS\\_UCM\\_00287\]](#page-26-7)

[\[SWS\\_UCM\\_00038\]](#page-80-3) [\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00040\]](#page-81-2) [\[SWS\\_UCM\\_00069\]](#page-34-1) [\[SWS\\_UCM\\_00077\]](#page-83-3) [\[SWS\\_UCM\\_00078\]](#page-83-4) [\[SWS\\_UCM\\_00079\]](#page-83-5) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1)

**Requirement Description Satisfied by**

[Software Packages](#page-8-6) downloaded for [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1)

software versions which have been installed and will be

activated when new versions are

<span id="page-17-2"></span>**[RS\_UCM\_00010]** [UCM](#page-8-2) shall support reporting of

<span id="page-17-0"></span>**[RS\_UCM\_00011]** [UCM](#page-8-2) shall support reporting

activated

<span id="page-17-1"></span>**[RS\_UCM\_00012]** [UCM](#page-8-2) shall check the consistency

[Package](#page-8-6)

of transferred [Software](#page-8-6)

18 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00007\]](#page-33-0) [\[SWS\\_UCM\\_00008\]](#page-34-2) [\[SWS\\_UCM\\_00010\]](#page-34-3) [\[SWS\\_UCM\\_00087\]](#page-37-2) [\[SWS\\_UCM\\_00088\]](#page-34-4) [\[SWS\\_UCM\\_00092\]](#page-37-3) [\[SWS\\_UCM\\_00098\]](#page-36-1) [\[SWS\\_UCM\\_00136\]](#page-108-5) [\[SWS\\_UCM\\_00140\]](#page-35-2) [\[SWS\\_UCM\\_00145\]](#page-34-5) [\[SWS\\_UCM\\_00206\]](#page-36-2) [\[SWS\\_UCM\\_00217\]](#page-42-4) [\[SWS\\_UCM\\_00243\]](#page-36-3) [\[SWS\\_UCM\\_00275\]](#page-35-3) [\[SWS\\_UCM\\_00276\]](#page-37-4) [\[SWS\\_UCM\\_00283\]](#page-38-4) [\[SWS\\_UCM\\_00289\]](#page-36-4) [\[SWS\\_UCM\\_01011\]](#page-57-2)

[\[SWS\\_UCM\\_00136\]](#page-108-5) [\[SWS\\_UCM\\_00204\]](#page-36-5) [\[SWS\\_UCM\\_00205\]](#page-36-6) [\[SWS\\_UCM\\_00243\]](#page-36-3)

[\[SWS\\_UCM\\_00020\]](#page-46-3) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00265\]](#page-49-2) [\[SWS\\_UCM\\_00285\]](#page-41-3)

[\[SWS\\_UCM\\_00184\]](#page-31-3) [\[SWS\\_UCM\\_00273\]](#page-31-4)

[\[SWS\\_UCM\\_00021\]](#page-34-6) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00259\]](#page-47-2)

**Requirement Description Satisfied by**

process and store the [Software Package](#page-8-6) and

associated data

enough resources to receive,

<span id="page-18-1"></span>**[RS\_UCM\_00013]** [UCM](#page-8-2) shall check that it has

<span id="page-18-3"></span>**[RS\_UCM\_00014]** [UCM](#page-8-2) shall check that correct

[Package](#page-8-6)

<span id="page-18-4"></span>**[RS\_UCM\_00015]** [UCM](#page-8-2) shall remove all unneeded

<span id="page-18-0"></span>**[RS\_UCM\_00017]** [UCM](#page-8-2) shall support installing and

Application

<span id="page-18-2"></span>**[RS\_UCM\_00018]** [UCM](#page-8-2) shall announce when an

amount of data has been transferred for the [Software](#page-8-6)

processing has finished

updating the persistent data storage for an Adaptive

application has been installed,

19 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

updated or uninstalled

data after [Software Package](#page-8-6)

Management

[\[SWS\\_UCM\\_00007\]](#page-33-0) [\[SWS\\_UCM\\_00008\]](#page-34-2) [\[SWS\\_UCM\\_00010\]](#page-34-3) [\[SWS\\_UCM\\_00031\]](#page-78-6) [\[SWS\\_UCM\\_00075\]](#page-34-7) [\[SWS\\_UCM\\_00087\]](#page-37-2) [\[SWS\\_UCM\\_00088\]](#page-34-4) [\[SWS\\_UCM\\_00092\]](#page-37-3) [\[SWS\\_UCM\\_00098\]](#page-36-1) [\[SWS\\_UCM\\_00140\]](#page-35-2) [\[SWS\\_UCM\\_00145\]](#page-34-5) [\[SWS\\_UCM\\_00148\]](#page-37-5) [\[SWS\\_UCM\\_00203\]](#page-36-7) [\[SWS\\_UCM\\_00204\]](#page-36-5) [\[SWS\\_UCM\\_00205\]](#page-36-6) [\[SWS\\_UCM\\_00206\]](#page-36-2) [\[SWS\\_UCM\\_00208\]](#page-36-8) [\[SWS\\_UCM\\_00212\]](#page-37-6) [\[SWS\\_UCM\\_00214\]](#page-38-5) [\[SWS\\_UCM\\_00215\]](#page-38-6) [\[SWS\\_UCM\\_00216\]](#page-35-4) [\[SWS\\_UCM\\_00275\]](#page-35-3) [\[SWS\\_UCM\\_00276\]](#page-37-4) [\[SWS\\_UCM\\_00283\]](#page-38-4)

[\[SWS\\_UCM\\_00003\]](#page-40-2) [\[SWS\\_UCM\\_00167\]](#page-39-4) [\[SWS\\_UCM\\_00234\]](#page-42-5) [\[SWS\\_UCM\\_00235\]](#page-42-6) [\[SWS\\_UCM\\_00236\]](#page-43-4) [\[SWS\\_UCM\\_00237\]](#page-43-5) [\[SWS\\_UCM\\_00238\]](#page-46-4) [\[SWS\\_UCM\\_00239\]](#page-46-5) [\[SWS\\_UCM\\_00278\]](#page-42-7) [\[SWS\\_UCM\\_00279\]](#page-43-6) [\[SWS\\_UCM\\_01273\]](#page-73-2) [\[SWS\\_UCM\\_01274\]](#page-73-3)

[\[SWS\\_UCM\\_00022\]](#page-44-2) [\[SWS\\_UCM\\_00025\]](#page-44-3) [\[SWS\\_UCM\\_00094\]](#page-46-6) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00241\]](#page-45-5) [\[SWS\\_UCM\\_00259\]](#page-47-2) [\[SWS\\_UCM\\_00260\]](#page-49-1) [\[SWS\\_UCM\\_00280\]](#page-45-6)

[\[SWS\\_UCM\\_00018\]](#page-40-3) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00220\]](#page-43-7)

**Requirement Description Satisfied by**

transfers multiple [Software](#page-8-6)

<span id="page-19-0"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

[Packages](#page-8-6)

<span id="page-19-1"></span>**[RS\_UCM\_00020]** [UCM](#page-8-2) shall support cancellation of

<span id="page-19-3"></span>**[RS\_UCM\_00021]** [UCM](#page-8-2) shall support atomic

<span id="page-19-2"></span>**[RS\_UCM\_00023]** [UCM](#page-8-2) shall provide an interface to

an update or install operation

activation of installed or updated

[Software Clusters](#page-8-8)

read progress of the update

20 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00019\]](#page-47-3) [\[SWS\\_UCM\\_00044\]](#page-84-3) [\[SWS\\_UCM\\_00080\]](#page-48-0) [\[SWS\\_UCM\\_00081\]](#page-49-3) [\[SWS\\_UCM\\_00083\]](#page-49-4) [\[SWS\\_UCM\\_00084\]](#page-49-5) [\[SWS\\_UCM\\_00085\]](#page-50-0) [\[SWS\\_UCM\\_00086\]](#page-48-1) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00147\]](#page-52-3) [\[SWS\\_UCM\\_00149\]](#page-48-2) [\[SWS\\_UCM\\_00150\]](#page-42-8) [\[SWS\\_UCM\\_00151\]](#page-48-3) [\[SWS\\_UCM\\_00152\]](#page-49-6) [\[SWS\\_UCM\\_00153\]](#page-49-7) [\[SWS\\_UCM\\_00154\]](#page-50-1) [\[SWS\\_UCM\\_00166\]](#page-39-5) [\[SWS\\_UCM\\_00168\]](#page-39-6) [\[SWS\\_UCM\\_00169\]](#page-39-7) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00258\]](#page-32-2)

[\[SWS\\_UCM\\_00007\]](#page-33-0) [\[SWS\\_UCM\\_00008\]](#page-34-2) [\[SWS\\_UCM\\_00010\]](#page-34-3) [\[SWS\\_UCM\\_00031\]](#page-78-6) [\[SWS\\_UCM\\_00032\]](#page-80-5) [\[SWS\\_UCM\\_00087\]](#page-37-2) [\[SWS\\_UCM\\_00088\]](#page-34-4) [\[SWS\\_UCM\\_00092\]](#page-37-3) [\[SWS\\_UCM\\_00098\]](#page-36-1) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00140\]](#page-35-2) [\[SWS\\_UCM\\_00145\]](#page-34-5) [\[SWS\\_UCM\\_00165\]](#page-38-2) [\[SWS\\_UCM\\_00166\]](#page-39-5) [\[SWS\\_UCM\\_00167\]](#page-39-4) [\[SWS\\_UCM\\_00168\]](#page-39-6) [\[SWS\\_UCM\\_00169\]](#page-39-7) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00217\]](#page-42-4) [\[SWS\\_UCM\\_00219\]](#page-41-4) [\[SWS\\_UCM\\_00243\]](#page-36-3) [\[SWS\\_UCM\\_00272\]](#page-33-1) [\[SWS\\_UCM\\_00275\]](#page-35-3) [\[SWS\\_UCM\\_00276\]](#page-37-4) [\[SWS\\_UCM\\_00283\]](#page-38-4)

**Requirement Description Satisfied by**

read the state of [UCM](#page-8-2)

<span id="page-20-0"></span>**[RS\_UCM\_00024]** [UCM](#page-8-2) shall provide an interface to

<span id="page-20-1"></span>**[RS\_UCM\_00025]** [UCM](#page-8-2) shall support receiving of

[Software Package](#page-8-6) data

21 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00017\]](#page-41-0) [\[SWS\\_UCM\\_00044\]](#page-84-3) [\[SWS\\_UCM\\_00122\]](#page-28-0) [\[SWS\\_UCM\\_00184\]](#page-31-3) [\[SWS\\_UCM\\_00218\]](#page-41-5) [\[SWS\\_UCM\\_00219\]](#page-41-4) [\[SWS\\_UCM\\_00240\]](#page-47-1) [\[SWS\\_UCM\\_00257\]](#page-32-1) [\[SWS\\_UCM\\_00258\]](#page-32-2) [\[SWS\\_UCM\\_00261\]](#page-49-8) [\[SWS\\_UCM\\_00262\]](#page-50-2) [\[SWS\\_UCM\\_00263\]](#page-50-3) [\[SWS\\_UCM\\_00265\]](#page-49-2) [\[SWS\\_UCM\\_00273\]](#page-31-4) [\[SWS\\_UCM\\_00277\]](#page-40-4) [\[SWS\\_UCM\\_00281\]](#page-44-4)

[\[SWS\\_UCM\\_00157\]](#page-52-4) [\[SWS\\_UCM\\_00158\]](#page-52-5) [\[SWS\\_UCM\\_00270\]](#page-52-6)

[\[SWS\\_UCM\\_00100\]](#page-31-6) [\[SWS\\_UCM\\_00245\]](#page-28-1)

[\[SWS\\_UCM\\_00101\]](#page-31-7) [\[SWS\\_UCM\\_00245\]](#page-28-1)

[\[SWS\\_UCM\\_00107\]](#page-44-1) [\[SWS\\_UCM\\_00111\]](#page-51-0) [\[SWS\\_UCM\\_00126\]](#page-51-1) [\[SWS\\_UCM\\_00127\]](#page-51-2) [\[SWS\\_UCM\\_00146\]](#page-51-3) [\[SWS\\_UCM\\_00155\]](#page-51-4) [\[SWS\\_UCM\\_00162\]](#page-51-5) [\[SWS\\_UCM\\_00163\]](#page-51-6) [\[SWS\\_UCM\\_00164\]](#page-51-7) [\[SWS\\_UCM\\_00260\]](#page-49-1) [\[SWS\\_UCM\\_00264\]](#page-51-8)

[\[SWS\\_UCM\\_00103\]](#page-53-5) [\[SWS\\_UCM\\_00190\]](#page-30-3)

[\[SWS\\_UCM\\_00115\]](#page-52-7) [\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00132\]](#page-84-4) [\[SWS\\_UCM\\_00133\]](#page-84-5) [\[SWS\\_UCM\\_00134\]](#page-85-2) [\[SWS\\_UCM\\_00135\]](#page-85-3) [\[SWS\\_UCM\\_00160\]](#page-53-6) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1) [\[SWS\\_UCM\\_00271\]](#page-53-7) [\[SWS\\_UCM\\_01177\]](#page-88-2) [\[SWS\\_UCM\\_01178\]](#page-88-3)

**Requirement Description Satisfied by**

recover from unexpected

underlying Operating System

arbitrary previous version of an Adaptive Application or the

22 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

return [UCM](#page-8-2)'s action history

updated software during

Functional Clusters

new [Software Packages](#page-8-6), updates and removal of existing Software Packages sequentially

<span id="page-21-0"></span>**[RS\_UCM\_00026]** [UCM](#page-8-2) shall process installation of

<span id="page-21-5"></span>**[RS\_UCM\_00027]** [UCM](#page-8-2) shall be able to safely

<span id="page-21-1"></span>**[RS\_UCM\_00028]** [UCM](#page-8-2) shall support updating

interruption.

<span id="page-21-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-21-4"></span>**[RS\_UCM\_00030]** [UCM](#page-8-2) shall be able to verify the

activation

<span id="page-21-3"></span>**[RS\_UCM\_00031]** [UCM](#page-8-2) shall prevent installation of

<span id="page-21-6"></span>**[RS\_UCM\_00032]** [UCM](#page-8-2) shall provide an interface to

Adaptive Platform

Management

[\[SWS\\_UCM\\_CONSTR\\_00013\]](#page-76-1) [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-30-4)

[\[SWS\\_UCM\\_00268\]](#page-82-4) [\[SWS\\_UCM\\_00269\]](#page-82-5) [\[SWS\\_UCM\\_01101\]](#page-59-0) [\[SWS\\_UCM\\_01103\]](#page-60-1) [\[SWS\\_UCM\\_01120\]](#page-61-1) [\[SWS\\_UCM\\_01135\]](#page-61-2) [\[SWS\\_UCM\\_01218\]](#page-71-1)

[\[SWS\\_UCM\\_00251\]](#page-86-3) [\[SWS\\_UCM\\_00252\]](#page-86-4) [\[SWS\\_UCM\\_00253\]](#page-87-3) [\[SWS\\_UCM\\_00254\]](#page-87-4) [\[SWS\\_UCM\\_00255\]](#page-87-5) [\[SWS\\_UCM\\_00256\]](#page-86-5) [\[SWS\\_UCM\\_01247\]](#page-73-4) [\[SWS\\_UCM\\_01248\]](#page-73-5) [\[SWS\\_UCM\\_01266\]](#page-74-1) [\[SWS\\_UCM\\_01267\]](#page-74-2) [\[SWS\\_UCM\\_01268\]](#page-74-3) [\[SWS\\_UCM\\_01269\]](#page-74-4)

[\[SWS\\_UCM\\_00178\]](#page-97-2) [\[SWS\\_UCM\\_00210\]](#page-70-1) [\[SWS\\_UCM\\_01013\]](#page-58-2) [\[SWS\\_UCM\\_01018\]](#page-57-3) [\[SWS\\_UCM\\_01119\]](#page-60-2) [\[SWS\\_UCM\\_01121\]](#page-64-2) [\[SWS\\_UCM\\_01122\]](#page-64-3) [\[SWS\\_UCM\\_01123\]](#page-64-4) [\[SWS\\_UCM\\_01124\]](#page-64-5) [\[SWS\\_UCM\\_01125\]](#page-65-2) [\[SWS\\_UCM\\_01126\]](#page-65-3) [\[SWS\\_UCM\\_01127\]](#page-65-4) [\[SWS\\_UCM\\_01128\]](#page-65-5) [\[SWS\\_UCM\\_01129\]](#page-65-6) [\[SWS\\_UCM\\_01130\]](#page-65-7) [\[SWS\\_UCM\\_01131\]](#page-66-0) [\[SWS\\_UCM\\_01132\]](#page-66-1) [\[SWS\\_UCM\\_01133\]](#page-66-2) [\[SWS\\_UCM\\_01134\]](#page-66-3) [\[SWS\\_UCM\\_01204\]](#page-70-2) [\[SWS\\_UCM\\_01205\]](#page-55-3) [\[SWS\\_UCM\\_01207\]](#page-70-3) [\[SWS\\_UCM\\_01209\]](#page-70-4) [\[SWS\\_UCM\\_01212\]](#page-70-5)

**Requirement Description Satisfied by**

a complete vehicle

reporting version information of

[UCM Master](#page-8-13)'s action history

software update in a vehicle across multiple [Electronic](#page-8-7)

23 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Control Unit](#page-8-7)s

<span id="page-22-0"></span>**[RS\_UCM\_00033]** [UCM Master](#page-8-13) shall support

<span id="page-22-2"></span>**[RS\_UCM\_00034]** [UCM Master](#page-8-13) shall record all

<span id="page-22-1"></span>**[RS\_UCM\_00035]** [UCM Master](#page-8-13) shall coordinate

Management

[\[SWS\\_UCM\\_CONSTR\\_00003\]](#page-61-3) [\[SWS\\_UCM\\_CONSTR\\_00005\]](#page-62-2) [\[SWS\\_UCM\\_CONSTR\\_00006\]](#page-62-3) [\[SWS\\_UCM\\_CONSTR\\_00009\]](#page-62-4) [\[SWS\\_UCM\\_CONSTR\\_00011\]](#page-63-0) [\[SWS\\_UCM\\_CONSTR\\_00015\]](#page-62-5)

[\[SWS\\_UCM\\_00009\]](#page-57-4) [\[SWS\\_UCM\\_00173\]](#page-78-7) [\[SWS\\_UCM\\_01005\]](#page-57-5) [\[SWS\\_UCM\\_01015\]](#page-58-3) [\[SWS\\_UCM\\_01016\]](#page-58-4)

[\[SWS\\_UCM\\_00179\]](#page-107-2) [\[SWS\\_UCM\\_01109\]](#page-61-4) [\[SWS\\_UCM\\_01110\]](#page-61-5) [\[SWS\\_UCM\\_01117\]](#page-60-3) [\[SWS\\_UCM\\_01222\]](#page-71-5) [\[SWS\\_UCM\\_01228\]](#page-71-7) [\[SWS\\_UCM\\_01229\]](#page-71-8) [\[SWS\\_UCM\\_01234\]](#page-72-0) [\[SWS\\_UCM\\_01240\]](#page-72-3) [\[SWS\\_UCM\\_01244\]](#page-73-6) [\[SWS\\_UCM\\_01246\]](#page-72-7)

[\[SWS\\_UCM\\_CONSTR\\_00003\]](#page-61-3) [\[SWS\\_UCM\\_CONSTR\\_00004\]](#page-61-6) [\[SWS\\_UCM\\_CONSTR\\_00005\]](#page-62-2) [\[SWS\\_UCM\\_CONSTR\\_00006\]](#page-62-3) [\[SWS\\_UCM\\_CONSTR\\_00007\]](#page-62-6) [\[SWS\\_UCM\\_CONSTR\\_00008\]](#page-62-7) [\[SWS\\_UCM\\_CONSTR\\_00009\]](#page-62-4)

[\[SWS\\_UCM\\_01214\]](#page-70-6) [\[SWS\\_UCM\\_01215\]](#page-70-7) [\[SWS\\_UCM\\_01216\]](#page-70-8) [\[SWS\\_UCM\\_01217\]](#page-70-9) [\[SWS\\_UCM\\_01218\]](#page-71-1) [\[SWS\\_UCM\\_01219\]](#page-71-2) [\[SWS\\_UCM\\_01220\]](#page-71-3) [\[SWS\\_UCM\\_01221\]](#page-71-4) [\[SWS\\_UCM\\_01222\]](#page-71-5) [\[SWS\\_UCM\\_01227\]](#page-71-6) [\[SWS\\_UCM\\_01228\]](#page-71-7) [\[SWS\\_UCM\\_01229\]](#page-71-8) [\[SWS\\_UCM\\_01234\]](#page-72-0) [\[SWS\\_UCM\\_01236\]](#page-72-1) [\[SWS\\_UCM\\_01239\]](#page-72-2) [\[SWS\\_UCM\\_01240\]](#page-72-3) [\[SWS\\_UCM\\_01241\]](#page-72-4) [\[SWS\\_UCM\\_01242\]](#page-72-5) [\[SWS\\_UCM\\_01243\]](#page-72-6) [\[SWS\\_UCM\\_01244\]](#page-73-6) [\[SWS\\_UCM\\_01246\]](#page-72-7) [\[SWS\\_UCM\\_01270\]](#page-73-7) [\[SWS\\_UCM\\_01271\]](#page-73-8) [\[SWS\\_UCM\\_01272\]](#page-62-1) [\[SWS\\_UCM\\_01303\]](#page-75-1) [\[SWS\\_UCM\\_01305\]](#page-75-2)

**Requirement Description Satisfied by**

<span id="page-23-0"></span>**[RS\_UCM\_00036]** [UCM Master](#page-8-13) shall use platform

<span id="page-23-1"></span>**[RS\_UCM\_00037]** [UCM Master](#page-8-13) shall ensure it is

to the vehicle

communication services for

safe to perform any modification

24 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

interacting with [UCM](#page-8-2) subordinates

Management

[\[SWS\\_UCM\\_00180\]](#page-103-2) [\[SWS\\_UCM\\_01105\]](#page-60-4) [\[SWS\\_UCM\\_01107\]](#page-61-7) [\[SWS\\_UCM\\_01117\]](#page-60-3) [\[SWS\\_UCM\\_01118\]](#page-60-5) [\[SWS\\_UCM\\_01120\]](#page-61-1) [\[SWS\\_UCM\\_01135\]](#page-61-2) [\[SWS\\_UCM\\_01222\]](#page-71-5) [\[SWS\\_UCM\\_01228\]](#page-71-7) [\[SWS\\_UCM\\_01234\]](#page-72-0)

[\[SWS\\_UCM\\_00200\]](#page-39-3) [\[SWS\\_UCM\\_01221\]](#page-71-4) [\[SWS\\_UCM\\_01301\]](#page-75-3) [\[SWS\\_UCM\\_01302\]](#page-75-4)

[\[SWS\\_UCM\\_01017\]](#page-58-5) [\[SWS\\_UCM\\_01203\]](#page-69-0) [\[SWS\\_UCM\\_01205\]](#page-55-3) [\[SWS\\_UCM\\_01265\]](#page-69-1)

[\[SWS\\_UCM\\_00179\]](#page-107-2) [\[SWS\\_UCM\\_00180\]](#page-103-2) [\[SWS\\_UCM\\_00210\]](#page-70-1) [\[SWS\\_UCM\\_01003\]](#page-56-1) [\[SWS\\_UCM\\_01014\]](#page-58-6) [\[SWS\\_UCM\\_01015\]](#page-58-3) [\[SWS\\_UCM\\_01016\]](#page-58-4) [\[SWS\\_UCM\\_01201\]](#page-69-2) [\[SWS\\_UCM\\_01207\]](#page-70-3) [\[SWS\\_UCM\\_01209\]](#page-70-4) [\[SWS\\_UCM\\_01212\]](#page-70-5) [\[SWS\\_UCM\\_01228\]](#page-71-7) [\[SWS\\_UCM\\_01301\]](#page-75-3) [\[SWS\\_UCM\\_01302\]](#page-75-4) [\[SWS\\_UCM\\_01303\]](#page-75-1) [\[SWS\\_UCM\\_01305\]](#page-75-2)

[\[SWS\\_UCM\\_00274\]](#page-54-4) [\[SWS\\_UCM\\_01019\]](#page-55-4)

25 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Requirement Description Satisfied by**

processing of compromised [Vehicle Packages](#page-8-14)

interface to read the state of an

software update campaign according to the [Vehicle](#page-8-14) [Package](#page-8-14)'s [Manifest](#page-8-15)

<span id="page-24-4"></span>**[RS\_UCM\_00038]** [UCM Master](#page-8-13) shall interact with driver

<span id="page-24-0"></span>**[RS\_UCM\_00039]** [UCM Master](#page-8-13) shall prevent

<span id="page-24-2"></span>**[RS\_UCM\_00042]** [UCM Master](#page-8-13) shall provide an

<span id="page-24-3"></span>**[RS\_UCM\_00043]** [UCM Master](#page-8-13) shall orchestrate a

<span id="page-24-1"></span>**[RS\_UCM\_00044]** [UCM](#page-8-2) or [UCM Master](#page-8-13)

initialization

update campaign

Management

RevertProcessedSwPackages

RevertProcessedSwPackages

Finish (from kRolledBack)

ProcessSwPackage

RevertProcessedSwPackages,Finish (from kRolledBack)

<span id="page-25-0"></span>**7 Functional specification**

**ADDED PRESENT**

Finish (from kActivated)

before activation is finished.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

method call.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

ished.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

ProcessSwPackage

**UPDATED**

These states are reported with [GetSwClusterChangeInfo](#page-92-0) method.

<span id="page-25-7"></span>**Figure 7.1: State Machine for a [Software Cluster](#page-8-8)**

The state machine in Fig. [7.1](#page-25-7) describes the life-cycle states of a [Software Cluster](#page-8-8).

<span id="page-25-3"></span>**[SWS\_UCM\_00191] [Software Cluster](#page-8-8) life-cycle state [kAdded](#page-83-6)** dA [Software](#page-8-8) [Cluster](#page-8-8) state shall be [kAdded](#page-83-6) after the [Software Cluster](#page-8-8) is successfully processed with [ProcessSwPackage](#page-94-0) method call on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1) and if it was not previously present in the [AUTOSAR Adaptive Platform](#page-8-1) and

<span id="page-25-4"></span>**[SWS\_UCM\_00192] [Software Cluster](#page-8-8) life-cycle state transition from [kAdded](#page-83-6) to [kPresent](#page-83-7)** dA [Software Cluster](#page-8-8) state shall change from [kAdded](#page-83-6) to [kPre](#page-83-7)[sent](#page-83-7) after a successful activation of a newly added [Software Cluster](#page-8-8) with [Finish](#page-92-1)

<span id="page-25-6"></span>**[SWS\_UCM\_00195] [Software Cluster](#page-8-8) life-cycle state [kUpdated](#page-83-8)** dA [Software](#page-8-8) [Cluster](#page-8-8) state shall be [kUpdated](#page-83-8) after a successful processing of the updated [Soft](#page-8-8)[ware Cluster](#page-8-8) with [ProcessSwPackage](#page-94-0) method call and before activation is fin-

<span id="page-25-5"></span>**[SWS\_UCM\_00193] [Software Cluster](#page-8-8) life-cycle state transition from [kUp](#page-83-8)[dated](#page-83-8) to [kPresent](#page-83-7)** dA [Software Cluster](#page-8-8) state shall change from [kUpdated](#page-83-8) to [kPresent](#page-83-7) after a successful activation of the updated [Software Cluster](#page-8-8) with [Finish](#page-92-1) method call, or after reverting the [Software Cluster](#page-8-8) update with a Re-

26 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

vertProcessedSwPackage method call.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

Finish (from kActivated)

<span id="page-25-2"></span>**7.1.1 Software Cluster lifecycle**

<span id="page-25-1"></span>**7.1 UCM**

Initial

ProcessSwPackage

Management

AUTOSAR AP R21-11

**REMOVED**

Finish (from kActivated)

Final

<span id="page-26-2"></span>**[SWS\_UCM\_00196] [Software Cluster](#page-8-8) life-cycle state [kRemoved](#page-83-9)** dA [Software](#page-8-8) [Cluster](#page-8-8) state shall be [kRemoved](#page-83-9) after successful completion of method [ProcessS](#page-94-0)[wPackage](#page-94-0) which involves the removal of the existed [Software Cluster](#page-8-8) and before

<span id="page-26-1"></span>**[SWS\_UCM\_00194] [Software Cluster](#page-8-8) life-cycle state transition from [kRe](#page-83-9)[moved](#page-83-9) to [kPresent](#page-83-7) in case of [RevertProcessedSwPackages](#page-94-1) call** dA [Software](#page-8-8) [Cluster](#page-8-8) state shall change from [kRemoved](#page-83-9) to [kPresent](#page-83-7) after a successful call to [RevertProcessedSwPackages](#page-94-1) method in case the [Software Cluster](#page-8-8) was previously requested to be removed by [ProcessSwPackage](#page-94-0) method call.c*[\(RS\\_UCM\\_-](#page-17-0)*

<span id="page-26-6"></span>**[SWS\_UCM\_00286]**{DRAFT} **[Software Cluster](#page-8-8) life-cycle state transition from [kRemoved](#page-83-9) to [kPresent](#page-83-7) in case of [Finish](#page-92-1) call** dA [Software Cluster](#page-8-8) state shall change from [kRemoved](#page-83-9) to [kPresent](#page-83-7) after a successful call to [Finish](#page-92-1) method in case a [Software Cluster](#page-8-8) being removed has to be rolled back after a failing activation.c

<span id="page-26-3"></span>**[SWS\_UCM\_00197] End of [Software Cluster](#page-8-8) life-cycle state from state [kAdded](#page-83-6) in case of [RevertProcessedSwPackages](#page-94-1) call** dA [Software Cluster](#page-8-8) shall reach the end of its life-cycle from [kAdded](#page-83-6) after a successful removal of a newly added [Software Cluster](#page-8-8) with [RevertProcessedSwPackages](#page-94-1) method call in case the [Software Cluster](#page-8-8) was previously requested to be added by [Pro-](#page-94-0)

<span id="page-26-7"></span>**[SWS\_UCM\_00287]**{DRAFT} **End of [Software Cluster](#page-8-8) life-cycle state from state [kAdded](#page-83-6) in case of [Finish](#page-92-1) call** dA [Software Cluster](#page-8-8) shall reach the end of its life-cycle from [kAdded](#page-83-6) after a successful removal of a newly added [Software](#page-8-8) [Cluster](#page-8-8) with [Finish](#page-92-1) method call in case the newly added [Software Cluster](#page-8-8) has

<span id="page-26-4"></span>**[SWS\_UCM\_00198] End of [Software Cluster](#page-8-8) life-cycle state from state [kRe](#page-83-9)[moved](#page-83-9)** dA [Software Cluster](#page-8-8) shall reach the end of its life-cycle if it is successfully removed with a [Finish](#page-92-1) method call and the [Software Cluster](#page-8-8) is in state [kRe-](#page-83-9)

<span id="page-26-5"></span>**[SWS\_UCM\_00199] Reporting of [Software Cluster](#page-8-8) reaching end of life-cycle** dAny [Software Cluster](#page-8-8) reaching the end of its life-cycle shall not be reported by

One of the declared goals of [AUTOSAR Adaptive Platform](#page-8-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-8-1), [UCM](#page-8-2) is responsible to perform software

27 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

modifications on the machine and to retain consistency of the whole system.

activation is finished.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

[cessSwPackage](#page-94-0) method call.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

to be rolled back after a failing activation.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

*[00011\)](#page-17-0)*

*[\(RS\\_UCM\\_00011\)](#page-17-0)*

[moved](#page-83-9).c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

<span id="page-26-0"></span>**7.1.2 Technical Overview**

[UCM](#page-8-2) any more.c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

Management

The [UCM](#page-8-2) [Functional Cluster](#page-8-9) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-8-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-8-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-8-1), but

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-8-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-8-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-8-1) and how package processing is controlled. In

As shown in Figure [7.2,](#page-27-1) whether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-8-2). The UCM Client abstracts the use case from the [UCM](#page-8-2) and forwards the data stream and sequence control commands to the [UCM](#page-8-2). Later in this document, the term [UCM](#page-8-2) Client is used to describe an [Adap](#page-8-4)[tive Application](#page-8-4) that consumes [UCM](#page-8-2) [PackageManagement](#page-90-3) services through [UCM](#page-8-2) ara::com API. Diagnostic Application and [UCM Master](#page-8-13) are two examples of such

also remote clients are possible.

N ame: Architecture simplyfied Author: Waldemar Knorr

Created: 26/03/2018 11:19:35 U pdated: 02/09/2021 14:18:39

V ersion: 1.0

[UCM](#page-8-2) Clients.

particular [UCM](#page-8-2) does not expose diagnostic services.

**Vehicle**

«device» **A daptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**U CM Client (Diagnostic A pplication / UCM Master)**

«ServiceProvi... **UCM**

<span id="page-27-0"></span>**7.1.2.1 Software Package Management**

The [UCM](#page-8-2) update sequence consists three different phases:

DoIP socket **Diagnostic** 

«optional»

«optional»

**Manager (DM)**

<span id="page-27-1"></span>**Figure 7.2: Architecture overview for diagnostic use case**

28 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

AUTOSAR AP R21-11

**Cloud**

**Diagnostic Client**

**Server**

• [Software Package](#page-8-6) transfer: A phase in which, one or several [Software](#page-8-6) [Packages](#page-8-6) are transferred from the [UCM](#page-8-2)'s Client Application to the internal buffer

• [Software Package](#page-8-6) processing: A phase in which the [UCM](#page-8-2) performs the operation ([kInstall](#page-84-6), [kUpdate](#page-84-7), [kRemove](#page-84-8)) on the relevant [SoftwareCluster](#page-118-0). For

• Activation: A phase in which the [UCM](#page-8-2) checks the dependencies of the [Soft](#page-118-0)[wareCluster](#page-118-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-118-0)s can be executed properly (via [State Management](#page-8-10)) prior to finishing the update. For further information see

<span id="page-28-0"></span>**[SWS\_UCM\_00122] [Software Package](#page-8-6) utilization** dThe unit for deployment that the [UCM](#page-8-2) shall take as input is called [Software Package](#page-8-6), see [\[1\]](#page-10-3). Each [Software](#page-8-6)

• 'Sub'-[SoftwareCluster](#page-118-0) : It is a [SoftwareCluster](#page-118-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-118-0) : It is a [SoftwareCluster](#page-118-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-118-0)s, which thus

A [SoftwareCluster](#page-118-0) can be of the following categories expressed by the attribute

• APPLICATION\_LAYER: the [SoftwareCluster](#page-118-0) can be removed by UCM

• PLATFORM\_CORE: the [SoftwareCluster](#page-118-0) cannot be removed as it would break

• PLATFORM: the [SoftwareCluster](#page-118-0) is part of the platform software and can be

<span id="page-28-1"></span>**[SWS\_UCM\_00245]**{DRAFT} **Software Cluster category** d[UCM](#page-8-2) shall not remove a [SoftwareCluster](#page-118-0) that has category set to PLATFORM\_CORE.c*[\(RS\\_UCM\\_00028,](#page-21-1)*

A [Software Package](#page-8-6) has to be modelled as a so-called [SoftwareCluster](#page-118-0) which describes the content of a [Software Package](#page-8-6) that is downloaded or uploaded to the

The term [Software Package](#page-8-6) is used for the "physical", uploadable [Software](#page-8-6) [Package](#page-8-6) that is processed by [UCM](#page-8-2) whereas the term [SoftwareCluster](#page-118-0) is used

29 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Package](#page-8-6) shall address a single [SoftwareCluster](#page-118-0).c*[\(RS\\_UCM\\_00026\)](#page-21-0)*

address, containing processes, executables and further elements

of the [UCM](#page-8-2). For further information see chapter [7.1.3.](#page-32-0)

further information see chapter [7.1.5.](#page-39-0)

chapter [7.1.6](#page-43-2)

**7.1.2.1.1 Software Package**

form a logical group.

[SoftwareCluster](#page-118-0).[category](#page-117-0) :

[AUTOSAR Adaptive Platform](#page-8-1), see [\[9\]](#page-10-11).

the system.

removed

*[RS\\_UCM\\_00029\)](#page-21-2)*

A [SoftwareCluster](#page-118-0) can act in two roles:

Management

for the modeling element. In the model, the content of a [SoftwareCluster](#page-118-0) is define by references to all required model elements. The [SoftwareCluster](#page-118-0) and the related model elements define the content of the manifest that is part of the [Software](#page-8-6) [Package](#page-8-6). The [Software Package](#page-8-6) format and the update scope are described in

<span id="page-29-0"></span>**[SWS\_UCM\_CONSTR\_00012]**{DRAFT} dThe [SoftwareCluster](#page-118-0) aggregation of [ArtifactChecksum](#page-116-1) shall not include the uri of this same [SoftwareCluster](#page-118-0) mani-

The uri attribute in [ArtifactChecksum](#page-116-1) is referring to the artifact contained in the

Each [Software Package](#page-8-6) addresses a single [SoftwareCluster](#page-118-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-118-0)

Software Package A

SoftwareCluster A

Signed container

Executables

Data

Manifests

Software Cluster Manifest

Software Package Manifest

Authentication tag

<span id="page-29-1"></span>Authentication tag

**Figure 7.3: [Software Package](#page-8-6) content description**

A single [Software Package](#page-8-6) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-8-4), kernel or firmware updates, or updated

30 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Signed container

chapter "Content of a [Software Package](#page-8-6)" as well as in [\[10\]](#page-10-12).

fest.c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

**7.1.2.1.2 Content of a Software Package**

[ter](#page-118-0)) as the example sketched in Figure [7.3.](#page-29-1)

[SoftwareCluster](#page-118-0).

Software Package A

Software Package Manifest

Authentication tag

Signed container

SoftwareCluster Executables

Data

Manifests

Management

configuration and calibration data to be deployed on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1). An exemplary implementation of the adaptive workflow with [Software Pack](#page-8-6)[ages](#page-8-6) can be seen in chapter Methodology and Manifest in [\[10\]](#page-10-12). For more details on

<span id="page-30-0"></span>**[SWS\_UCM\_00112] [Software Cluster](#page-8-8) and version** d[SoftwareCluster](#page-118-0)'s manifest shall include a name and a version following description of [StrongRevisionLa-](#page-121-0)

<span id="page-30-2"></span>**[SWS\_UCM\_CONSTR\_00001]** dIf any content (for instance an executable or persistent data) of an already installed [SoftwareCluster](#page-118-0) is modified by an incoming [Software Package](#page-8-6), then the version number of the incoming [SoftwareCluster](#page-118-0) indicated in the [Software Package](#page-8-6) shall be higher than the version number of the already installed [SoftwareCluster](#page-118-0).c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_-](#page-17-0)*

If the constraint is violated, an error will be raised according to [\[SWS\\_UCM\\_00103\]](#page-53-5).

A higher version number is achieved by an increment of the MajorVersion, the Mi-

If there is a need to downgrade a failing [SoftwareCluster](#page-118-0) (for instance, malfunction in the field that was not detected at activation), it will therefore be needed to repackage the same old [SoftwareCluster](#page-118-0) that was properly working with an higher version

<span id="page-30-3"></span>**[SWS\_UCM\_00190] Reinstallation of older [Software Cluster](#page-8-8) version than previously removed** dNew [Software Cluster](#page-8-8)s getting installed shall be compared with the history of all installed [Software Cluster](#page-8-8)s to prevent installation of a [Soft](#page-8-8)[ware Cluster](#page-8-8) with a lower or equal version than previously installed.c*[\(RS\\_UCM\\_-](#page-16-0)*

<span id="page-30-1"></span>**[SWS\_UCM\_00130] [Software Cluster](#page-8-8) and version error** dIf [SoftwareClus](#page-118-0)[ter](#page-118-0)'s manifest does not contain any [SoftwareCluster](#page-118-0).[version](#page-120-1) following description of [StrongRevisionLabelString](#page-121-0), [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-16)

<span id="page-30-4"></span>**[SWS\_UCM\_CONSTR\_00014]**{DRAFT} **Software Package and Software Cluster shortNames** d[SoftwarePackage](#page-120-0) and the referenced [SoftwareCluster](#page-118-0) shall share the same [shortName](#page-118-1) in order to be able to compare their versions.c*[\(RS\\_UCM\\_-](#page-22-0)*

Updating and rolling back of persisted data is handled completely by the application using persistency without involvement of [UCM](#page-8-2). A detailed explanation can be found in the Persistency Specification [\[11\]](#page-10-13). An exception here is the removal of persistent data

31 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

the [Software Package](#page-8-6) class, you can refer to [SoftwarePackage](#page-120-0)

[belString](#page-121-0).c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

norVersion, or the PatchVersion.

*[00003,](#page-16-0) [RS\\_UCM\\_00031\)](#page-21-3)*

[InvalidPackageManifest](#page-109-0).c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

**7.1.2.1.3 Applications Persisted Data**

after a [SoftwareCluster](#page-118-0) is removed.

*[00011\)](#page-17-0)*

number.

*[00033\)](#page-22-0)*

Management

<span id="page-31-3"></span>**[SWS\_UCM\_00184]**{DRAFT} **Persistent data clean-up after Software Cluster removal** d[UCM](#page-8-2) shall remove persistent data of a removed [SoftwareCluster](#page-118-0) by aggregating the information given in the application manifest, namely PersistencyKeyValueStorage.uri and PersistencyFileStorage.uri, in order to leave the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1) and the file system clean.c*[\(RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00017,](#page-18-0)*

For more details, please refer to [SWS\_PER\_00397] in Persistency Specification [\[11\]](#page-10-13).

<span id="page-31-4"></span>**[SWS\_UCM\_00273]**{DRAFT} **Persistent data clean-up after Software Cluster update that removes a process** d[UCM](#page-8-2) shall remove persistent data of a removed process by aggregating the information given in the execution manifest, namely PersistencyKeyValueStorage.uri and PersistencyFileStorage.uri, in order to leave the [AUTOSAR Adaptive Platform](#page-8-1) and the file system clean.c*[\(RS\\_UCM\\_00026,](#page-21-0) [RS\\_-](#page-18-0)*

Processes within a [SoftwareCluster](#page-118-0) can have functional dependencies toward

<span id="page-31-5"></span>**[SWS\_UCM\_00120]**{DRAFT} **Runtime dependencies check** d[UCM](#page-8-2) shall check runtime dependencies before the activation of the new software version. This action is

The rationale is, if [UCM](#page-8-2) has to process several [Software Packages](#page-8-6), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-8-6)

[Software Package](#page-8-6) processed by [UCM](#page-8-2) can contain [Adaptive Applications](#page-8-4), updates to [AUTOSAR Adaptive Platform](#page-8-1) itself or to the underlying OS. Update type

<span id="page-31-2"></span>**[SWS\_UCM\_00099]**{DRAFT} **Update of [Adaptive Application](#page-8-4)** d[UCM](#page-8-2) shall be

<span id="page-31-6"></span>**[SWS\_UCM\_00100]**{DRAFT} **Update of [Functional Clusters](#page-8-9)** d[UCM](#page-8-2) shall be able to update all [Functional Clusters](#page-8-9), including [UCM](#page-8-2) itself.c*[\(RS\\_UCM\\_00028\)](#page-21-1)*

<span id="page-31-7"></span>**[SWS\_UCM\_00101]**{DRAFT} **Update of Host** d[UCM](#page-8-2) shall be able to update the un-

32 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

derlying OS hosting the [AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00029\)](#page-21-2)*

Dependencies are described in the [SoftwareCluster](#page-118-0) metamodel, see [\[9\]](#page-10-11).

*[RS\\_UCM\\_00004\)](#page-16-1)*

*[UCM\\_00017,](#page-18-0) [RS\\_UCM\\_00004\)](#page-16-1)*

<span id="page-31-0"></span>**7.1.2.2 Runtime dependencies**

other [SoftwareCluster](#page-118-0)s.

Persistent data can include administrative and backup data.

done in the context of [Activate](#page-91-0).c*[\(RS\\_UCM\\_00007\)](#page-16-2)*

<span id="page-31-1"></span>**7.1.2.3 Update scope and State Management**

depends on the content of the [Software Package](#page-8-6).

process but must be fulfilled before changes can be activated.

able to update [Adaptive Applications](#page-8-4)c*[\(RS\\_UCM\\_00001\)](#page-15-2)*

Management

Definition of an updatable state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into a predefined state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block

<span id="page-32-1"></span>**[SWS\_UCM\_00257]**{DRAFT} **Update session** dTo confirm the system is in an updatable state, [UCM](#page-8-2) shall start an update session by calling [State Management](#page-8-10) UpdateRequest Service Interface RequestUpdateSession method after its dependency check triggered by [Activate](#page-91-0) method call.c*[\(RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_-](#page-16-0)*

<span id="page-32-2"></span>**[SWS\_UCM\_00258]**{DRAFT} **Update session rejected** dIf [State Management](#page-8-10) UpdateRequest Service Interface RequestUpdateSession method call raises error kRejected, [UCM](#page-8-2) shall transition from [kActivating](#page-84-9) to [kReady](#page-84-10) states and [Ac](#page-91-0)[tivate](#page-91-0) method call shall return [ApplicationError](#page-8-16) [UpdateSessionRejected](#page-109-1).c

If update session could be recurrently rejected, it is up to implementer to cache the dependency check result in order to avoid unnecessary computation and compute it

During the update session, the minimum applications required for the Update process should be executed. This way system is more robust, more resources are free and user is blocked from using applications, of which failure could cause safety risk to the

Update of some components require a Machine reset to be performed. These components should be configured to be part of [Function Group](#page-8-17) [MachineFG](#page-8-18), as the update sequence of [Function Group](#page-8-17) [MachineFG](#page-8-18) includes a [Machine](#page-8-5) reset. [Ex](#page-8-11)[ecution Management](#page-8-11), [State Management](#page-8-10), [Communication Management](#page-8-19) and [UCM](#page-8-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on [Function Group](#page-8-17)

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each [Software Package](#page-8-6) gets its own state as soon as it is being transferred to [UCM](#page-8-2). The state machines in Fig. [7.4](#page-33-2) specify the lifecycle of a [Software Package](#page-8-6) that is transferred to and processed by [UCM](#page-8-2). During this lifecycle, a [Software Package](#page-8-6) is

33 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

using functionality which might be interrupted by the update sequence.

*[00003\)](#page-16-0)*

only once.

user.

*[\(RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00024\)](#page-20-0)*

[MachineFG](#page-8-18) can be found in [State Management](#page-8-10).

uniquely identified with an [id](#page-97-3) that [UCM](#page-8-2) provides to the client.

<span id="page-32-0"></span>**7.1.3 Transferring Software Packages**

Management

The [UCM](#page-8-2) has the possibility to keep the [Software Package](#page-8-6) in [kTransferred](#page-80-6) states in case it failed and retry later: transferring [Software Package](#page-8-6) can be costly, if it is authenticated, there could be no reason to delete it if the update has not been

**kTransferring kTransferred kProcessing**

Cancel

ProcessSwPackage

[transfer blocks not stored]

DeleteTransfer

Final

D eleteTransfer

[ProcessSwPackageDone]

<span id="page-33-2"></span>**Figure 7.4: State Machine representing [Software Packages](#page-8-6) lifecycle**

<span id="page-33-0"></span>**[SWS\_UCM\_00007] Data transfer at any time** d[UCM](#page-8-2) shall provide support to transfer [Software Packages](#page-8-6) at any time when [UCM](#page-8-2) is running. Transferring is decoupled from the [UCM](#page-8-2) Package Management states.c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0)*

<span id="page-33-1"></span>**[SWS\_UCM\_00272]**{DRAFT} **Transfer block size** d[TransferStart](#page-96-0) shall return [BlockSize](#page-97-4) parameter to indicate the maximum block size to be allowed to transfer

The block size should be aligned to flashing capability in case of Classic Platform

34 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

successfully finished.

TransferData

ProcessSwPackage

**kProcessingStream**

*[RS\\_UCM\\_00025\)](#page-20-1)*

capability for instance.

RevertProcessedSwPackages,

ProcessedSwPackageCancelled

TransferData, TransferExit

Stored transfer blocks ?

Transfer Completed ?

[transfer blocks stored]

[TransferNotCompleted]

Initial

TransferExit

TransferStart

[TransferCompleted]

[transfer blocks not stored]

in one [TransferData](#page-95-0) method call.c*[\(RS\\_UCM\\_00025\)](#page-20-1)*

D eleteTransfer

Management

**kProcessed**

[ProcessSwPackageDone]

Stored transfer blocks ?

[transfer blocks not stored]

Finish,

RevertProcessedSwPackages

RevertProcessedSwPackages

<span id="page-34-4"></span>**[SWS\_UCM\_00088] Preparation of data transfer** dData transfer shall be prepared with the method [TransferStart](#page-96-0). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-8-2) assigns an [id](#page-97-3) for the [Software](#page-8-6) [Package](#page-8-6) to be transferred.c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

While a [Software Package](#page-8-6) is being transferred, if [UCM](#page-8-2) receives a subsequent [TransferStart](#page-102-0) call targeting another [Software Package](#page-8-6), [UCM](#page-8-2) should make sure that the sum of the size of both [Software Package](#page-8-6)s (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-8-2) buffer. Otherwise, the [TransferStart](#page-102-0) should raise the [ApplicationError](#page-8-16) [Insufficient-](#page-109-2)[Memory](#page-109-2) and the newly requested transmission should be rejected as described above.

<span id="page-34-2"></span>**[SWS\_UCM\_00008] Executing the data transfer** dAfter preparing of the data transfer, the transmission of the [Software Package](#page-8-6) block-wise shall be supported by the method [TransferData](#page-95-0).c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

<span id="page-34-5"></span>**[SWS\_UCM\_00145] Sequential order of data transfer** dThe method [Transfer-](#page-95-0)[Data](#page-95-0) shall support the parameter [blockCounter](#page-95-1) that shall start with 0x01 and be incremented by one for each subsequent block.c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0)*

<span id="page-34-3"></span>**[SWS\_UCM\_00010] End of data transfer** dAfter transmission of a [Software Pack](#page-8-6)[age](#page-8-6) is completed, the transmission can be finished with method [TransferExit](#page-96-1).c

<span id="page-34-0"></span>**[SWS\_UCM\_00028]**{DRAFT} **[Software Package](#page-8-6) Authentication** d[UCM](#page-8-2) shall check authentication of the [Software Package](#page-8-6) or the transferred block before pro-

[Software Package](#page-8-6) contains authentication and integrity tags, which are used during

<span id="page-34-7"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel** dHandling of multiple data

If [UCM](#page-8-2) provide enough buffering resources for [Software Packages](#page-8-6), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1)) of [Software Packages](#page-8-6) described by the state [kProcessing](#page-84-11) is

<span id="page-34-6"></span>**[SWS\_UCM\_00021] Deleting transferred [Software Packages](#page-8-6)** d[UCM](#page-8-2) shall provide a method [DeleteTransfer](#page-91-1) that shall delete the targeted [Software Package](#page-8-6) and free the resources reserved to store that [Software Package](#page-8-6).c*[\(RS\\_UCM\\_00018\)](#page-18-2)*

<span id="page-34-1"></span>**[SWS\_UCM\_00069] Report information on [Software Packages](#page-8-6)** d[UCM](#page-8-2) shall provide a method [GetSwPackages](#page-93-0) of the interface service [PackageManagement](#page-90-3) to provide the [Software Packages](#page-8-6)' identifiers, names, versions, states, consecutive

35 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

the transfer sequence to authenticate the content of the [Software Package](#page-8-6).

transfers in parallel shall be supported by [UCM](#page-8-2).c*[\(RS\\_UCM\\_00019\)](#page-19-0)*

bytes received and consecutive blocks received.c*[\(RS\\_UCM\\_00010\)](#page-17-2)*

*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

*[RS\\_UCM\\_00025\)](#page-20-1)*

cessing it.c*[\(RS\\_UCM\\_00006\)](#page-16-3)*

further detailed in Sect. [7.1.5.](#page-39-0)

Management

If [Software Package](#page-8-6) is in [kTransferring](#page-80-7) state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-93-0)[Packages](#page-93-0) should return empty values except for TransferID, ConsecutiveBytesRe-

<span id="page-35-4"></span>**[SWS\_UCM\_00216] Validity of TransferId** dThe TransferId of a [Software Package](#page-8-6) shall be invalidated for further use when it reaches final lifecycle state.c*[\(RS\\_UCM\\_-](#page-19-0)*

<span id="page-35-2"></span>**[SWS\_UCM\_00140] [UCM](#page-8-2) insufficient memory** d[TransferStart](#page-96-0) method shall raise the [ApplicationError](#page-8-16) [InsufficientMemory](#page-109-2) if the [UCM](#page-8-2) buffer has not enough resources to store the corresponding [Software Package](#page-8-6).c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_-](#page-19-0)*

[TransferData](#page-95-0) executes the following checks. It is recommended to follow the speci-

<span id="page-35-3"></span>**[SWS\_UCM\_00275]**{DRAFT} **[TransferData](#page-95-0) error handling order** d[Transfer-](#page-95-0)[Data](#page-95-0) method shall check the following error conditions and return the respective error

36 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

ceived and ConsecutiveBlocksReceived at this particular state.

[TransferStart](#page-96-0) allocates resources for the client transfer.

<span id="page-35-0"></span>**7.1.3.1 Error handling in TransferStart**

<span id="page-35-1"></span>**7.1.3.2 Error handling in TransferData**

*[UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

1. [\[SWS\\_UCM\\_00208\]](#page-36-8)

2. [\[SWS\\_UCM\\_00203\]](#page-36-7)

3. [\[SWS\\_UCM\\_00204\]](#page-36-5)

4. [\[SWS\\_UCM\\_00243\]](#page-36-3)

5. [\[SWS\\_UCM\\_00205\]](#page-36-6)

6. [\[SWS\\_UCM\\_00206\]](#page-36-2)

7. [\[SWS\\_UCM\\_00289\]](#page-36-4)

8. [\[SWS\\_UCM\\_00207\]](#page-36-0)

9. [\[SWS\\_UCM\\_00098\]](#page-36-1)

10. [\[SWS\\_UCM\\_00209\]](#page-37-1)

11. [\[SWS\\_UCM\\_00103\]](#page-53-5)

c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

*[00019\)](#page-19-0)*

fied order.

code.

Management

<span id="page-36-8"></span>**[SWS\_UCM\_00208] [TransferData](#page-95-0) OperationNotPermitted** dCalling TransferData after calling [TransferExit](#page-96-1) for a specific TransferId shall raise the error [Applica-](#page-8-16)

<span id="page-36-7"></span>**[SWS\_UCM\_00203] [TransferData](#page-95-0) InvalidTransferId** dTransferData shall raise the error [ApplicationError](#page-8-16) [InvalidTransferId](#page-109-4) in case an invalid TransferId (An ID that was not initiated by TransferStart or marked invalid by DeleteTransfer or Revert-

<span id="page-36-5"></span>**[SWS\_UCM\_00204] [TransferData](#page-95-0) IncorrectBlock** dTransferData shall raise [Ap](#page-8-16)[plicationError](#page-8-16) [IncorrectBlock](#page-109-5) upon receipt of a block counter value that is successfully transmitted to [UCM](#page-8-2) before or upon receipt of an unexpected block counter

<span id="page-36-3"></span>**[SWS\_UCM\_00243] Too big block size received by UCM** dIn the case the received block size with [TransferData](#page-95-0) exceeds the block size returned by [TransferStart](#page-96-0) for the same TransferId, [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-16) [IncorrectBlock-](#page-109-6)

<span id="page-36-6"></span>**[SWS\_UCM\_00205] [TransferData](#page-95-0) IncorrectSize** dIn case the transferred Software package size exceeds the provided size in [TransferStart](#page-96-0), TransferData shall raise

<span id="page-36-2"></span>**[SWS\_UCM\_00206] [TransferData](#page-95-0) InsufficientMemory** dTransferData shall raise the error [ApplicationError](#page-8-16) [InsufficientMemory](#page-109-2) if resources to store the [Software Package](#page-8-6) ceased to exist during the transfer operation.c*[\(RS\\_UCM\\_00013,](#page-18-1)*

<span id="page-36-4"></span>**[SWS\_UCM\_00289]**{DRAFT} **[TransferData](#page-95-0) TransferFailed** d[TransferData](#page-95-0) shall raise the error [ApplicationError](#page-8-16) [TransferFailed](#page-109-8) if [UCM](#page-8-2) cannot persist

<span id="page-36-0"></span>**[SWS\_UCM\_00207]**{DRAFT} **[TransferData](#page-95-0) BlockInconsistent** dTransferData shall raise the error [ApplicationError](#page-8-16) [BlockInconsistent](#page-108-6) in case Consistency

<span id="page-36-1"></span>**[SWS\_UCM\_00098]**{DRAFT} **[Software Package](#page-8-6) Authentication failure** d[UCM](#page-8-2) shall raise the [ApplicationError](#page-8-16) [AuthenticationFailed](#page-108-7), if the [Software](#page-8-6) [Package](#page-8-6) authentication check fails.c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_-](#page-20-1)*

This error can happen when [TransferData](#page-95-0), [TransferExit](#page-96-1) and [ProcessSwPack](#page-94-0)[age](#page-94-0) methods are called. When [AuthenticationFailed](#page-108-7) error is raised, it is up to client to decide if a [DeleteTransfer](#page-91-1) will be called or not. The behaviour may vary

[TransferData](#page-95-0) checks the package version format in accordance to

37 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

depending on the life cycle, meaning R&D phase or on the field phase.

[\[SWS\\_UCM\\_00161\]](#page-41-1) ([IncompatiblePackageVersion](#page-109-9)).

[ApplicationError](#page-8-16) [IncorrectSize](#page-109-7)c*[\(RS\\_UCM\\_00014,](#page-18-3) [RS\\_UCM\\_00019\)](#page-19-0)*

[tionError](#page-8-16) [OperationNotPermitted](#page-109-3)c*[\(RS\\_UCM\\_00019\)](#page-19-0)*

ProcessedSwPackages) is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-19-0)*

[Size](#page-109-6).c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00014,](#page-18-3) [RS\\_UCM\\_00025\)](#page-20-1)*

value.c*[\(RS\\_UCM\\_00014,](#page-18-3) [RS\\_UCM\\_00019\)](#page-19-0)*

*[RS\\_UCM\\_00019\)](#page-19-0)*

*[00025\)](#page-20-1)*

transferred block.c*[\(RS\\_UCM\\_00013\)](#page-18-1)*

check for transferred block fails.c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

Management

<span id="page-37-1"></span>**[SWS\_UCM\_00209]**{DRAFT} **[TransferData](#page-95-0) PackageInconsistent** d[Transfer-](#page-95-0)[Data](#page-95-0) shall raise the error [ApplicationError](#page-8-16) [PackageInconsistent](#page-109-10) in case the

[TransferData](#page-95-0) checks if the [Software Cluster](#page-8-8) version being updated is older than currently present in [Machine](#page-8-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-53-5) ([OldVer-](#page-109-11)

<span id="page-37-4"></span>**[SWS\_UCM\_00276]**{DRAFT} **[TransferExit](#page-96-1) error handling order** d[Transfer-](#page-96-1)[Exit](#page-96-1) method shall check the following error conditions and return the respective error

<span id="page-37-5"></span>**[SWS\_UCM\_00148] Transfer sequence order** dCalling [TransferExit](#page-96-1) without calling [TransferData](#page-95-0) at least once or after [TransferExit](#page-96-1) is called for a specific TransferID, shall raise the [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3).c*[\(RS\\_UCM\\_-](#page-19-0)*

<span id="page-37-6"></span>**[SWS\_UCM\_00212] [TransferExit](#page-96-1) InvalidTransferId** dTransferExit shall raise the error [ApplicationError](#page-8-16) [InvalidTransferId](#page-109-4) in case an invalid TransferId is sent

<span id="page-37-2"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred** dDuring [Transfer-](#page-96-1)[Exit](#page-96-1) [UCM](#page-8-2) shall check if all blocks of the [Software Package](#page-8-6) have been transferred according to the [size](#page-96-2) parameter of [TransferStart](#page-96-0). If not [UCM](#page-8-2) shall return [Ap](#page-8-16)[plicationError](#page-8-16) [InsufficientData](#page-109-12).c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_-](#page-20-1)*

[TransferExit](#page-96-1) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-36-1) ([Au-](#page-108-7)

<span id="page-37-3"></span>**[SWS\_UCM\_00092] Software Package integrity** dDuring [TransferExit](#page-96-1) [UCM](#page-8-2) shall [r](#page-8-20)aise the [ApplicationError](#page-8-16) [PackageInconsistent](#page-109-10) if the [Software Package](#page-8-6)

38 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Software Package](#page-8-6) integrity check fails.c*[\(RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00012\)](#page-17-1)*

[sion](#page-109-11)).

code.

*[00019\)](#page-19-0)*

*[UCM\\_00025\)](#page-20-1)*

[thenticationFailed](#page-108-7)).

<span id="page-37-0"></span>**7.1.3.3 Error handling in TransferExit**

1. [\[SWS\\_UCM\\_00148\]](#page-37-5)

2. [\[SWS\\_UCM\\_00212\]](#page-37-6)

3. [\[SWS\\_UCM\\_00087\]](#page-37-2)

4. [\[SWS\\_UCM\\_00098\]](#page-36-1)

5. [\[SWS\\_UCM\\_00092\]](#page-37-3)

6. [\[SWS\\_UCM\\_00161\]](#page-41-1)

7. [\[SWS\\_UCM\\_00213\]](#page-38-3)

8. [\[SWS\\_UCM\\_00103\]](#page-53-5)

by the client.c*[\(RS\\_UCM\\_00019\)](#page-19-0)*

c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

Management

[integrity check](#page-8-20) fails. This Software Package integrity check may be realized by the [UCM](#page-8-2) via a Software Package Checksum check or via other mechanisms.c*[\(RS\\_-](#page-18-1)*

[TransferExit](#page-96-1) checks the package version format in accordance to

<span id="page-38-3"></span>**[SWS\_UCM\_00213] [TransferExit](#page-96-1) [InvalidPackageManifest](#page-109-0)** d[TransferExit](#page-96-1) shall raise the error [ApplicationError](#page-8-16) [InvalidPackageManifest](#page-109-0) upon receival

[TransferExit](#page-96-1) checks if the [Software Cluster](#page-8-8) version being updated is older than currently present in [Machine](#page-8-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-53-5) ([OldVer-](#page-109-11)

<span id="page-38-4"></span>**[SWS\_UCM\_00283]**{DRAFT} **[DeleteTransfer](#page-91-1) error handling order** d[Delete-](#page-91-1)[Transfer](#page-91-1) method shall check the following error conditions and return the respective

<span id="page-38-5"></span>**[SWS\_UCM\_00214] [DeleteTransfer](#page-91-1) InvalidTransferId** d[DeleteTransfer](#page-91-1) shall raise the error [ApplicationError](#page-8-16) [InvalidTransferId](#page-109-4) in case an invalid Trans-

<span id="page-38-6"></span>**[SWS\_UCM\_00215] [DeleteTransfer](#page-91-1) OperationNotPermitted** dCalling [Delete-](#page-91-1)[Transfer](#page-91-1) during processing or during the processing stream shall raise the error

It is also possible to process a [Software Package](#page-8-6) while the transfer is still ongoing.

<span id="page-38-2"></span>**[SWS\_UCM\_00165] Processing from stream** dThe UCM may support calling [Pro](#page-94-0)[cessSwPackage](#page-94-0) directly from stream without waiting to receive the [Software](#page-8-6) [Package](#page-8-6) completely.c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00003,](#page-16-0) [RS\\_UCM\\_00004,](#page-16-1) [RS\\_-](#page-20-1)*

39 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*[UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

<span id="page-38-0"></span>**7.1.3.4 Error handling in DeleteTransfer**

ferId is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-19-0)*

c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

<span id="page-38-1"></span>**7.1.4 Processing of Software Packages from a stream**

The following requirements apply for this use case.

[DeleteTransfer](#page-91-1) checks if the supplied parameter TransferId is valid.

[ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3).c*[\(RS\\_UCM\\_00019\)](#page-19-0)*

[sion](#page-109-11)).

error code.

*[UCM\\_00025\)](#page-20-1)*

1. [\[SWS\\_UCM\\_00214\]](#page-38-5)

2. [\[SWS\\_UCM\\_00215\]](#page-38-6)

[\[SWS\\_UCM\\_00161\]](#page-41-1) ([IncompatiblePackageVersion](#page-109-9)).

Management

<span id="page-39-5"></span>**[SWS\_UCM\_00166] Processing from stream state** dIf UCM supports processing from stream and is in state [kIdle](#page-84-12) or [kReady](#page-84-10), the method [ProcessSwPackage](#page-94-0) for a [Software Package](#page-8-6) in state [kTransferring](#page-80-7) shall set this [Software Package](#page-8-6) to

<span id="page-39-4"></span>**[SWS\_UCM\_00167]**{DRAFT} **Cancelling streamed packages** dAll temporary and processed data of a [Software Package](#page-8-6) in state [kProcessingStream](#page-80-8) shall be re-

<span id="page-39-6"></span>**[SWS\_UCM\_00168] Transferring while processing from stream** d[Software](#page-8-6) [Package](#page-8-6) state shall remain in [kProcessingStream](#page-80-8) when [TransferData](#page-95-0) is

<span id="page-39-7"></span>**[SWS\_UCM\_00169] Finishing transfer while processing from stream** d[Software](#page-8-6) [Package](#page-8-6) state shall be set to [kProcessed](#page-80-9) when [TransferExit](#page-96-1) is called and the [Software Package](#page-8-6) is completely processed.c*[\(RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025\)](#page-20-1)*

<span id="page-39-3"></span>**[SWS\_UCM\_00200]**{DRAFT} **Failing authentication** d[UCM](#page-8-2) shall delete the [Soft](#page-8-6)[ware Package](#page-8-6) and its related data processed by [ProcessSwPackage](#page-94-0) call if authentication is failing at [TransferExit](#page-96-1) or [ProcessSwPackage](#page-94-0) call.c*[\(RS\\_UCM\\_00039,](#page-24-0)*

In contrast to package transmission, only one [Software Package](#page-8-6) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-8-6) to describe the tasks [UCM](#page-8-2) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-8-2) is the same in any case. For an update of an existing application, the [Software Package](#page-8-6) can contain only partial data, e.g. just an updated version of the execution manifest. Any [UCM](#page-8-2) Client need to confirm that [UCM](#page-8-2) is in [kIdle](#page-84-12) [CurrentStatus](#page-91-3) state before starting any up-

<span id="page-39-1"></span>**[SWS\_UCM\_00001] Starting the package processing** d[UCM](#page-8-2) shall provide a method [ProcessSwPackage](#page-94-0) to process transferred [Software Package](#page-8-6). [id](#page-94-2) corresponding to [Software Package](#page-8-6) shall be provided for this method.c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_-](#page-16-1)*

<span id="page-39-2"></span>**[SWS\_UCM\_00137] Processing several update [Software Packages](#page-8-6)** d[UCM](#page-8-2) shall support processing of several [Software Packages](#page-8-6), not in parallel, by calling method [ProcessSwPackage](#page-94-0) several times in sequence.c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_-](#page-16-1)*

40 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

state [kProcessingStream](#page-80-8).c*[\(RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025\)](#page-20-1)*

moved if [Cancel](#page-91-2) is called.c*[\(RS\\_UCM\\_00020,](#page-19-1) [RS\\_UCM\\_00025\)](#page-20-1)*

called.c*[\(RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025\)](#page-20-1)*

<span id="page-39-0"></span>**7.1.5 Processing Software Packages**

*[RS\\_UCM\\_00006\)](#page-16-3)*

date (process/activate).

*[UCM\\_00004,](#page-16-1) [RS\\_UCM\\_00005\)](#page-16-4)*

*[UCM\\_00004,](#page-16-1) [RS\\_UCM\\_00005\)](#page-16-4)*

During package processing, the progress is provided.

Management

<span id="page-40-3"></span>**[SWS\_UCM\_00018] Providing Progress Information** d[UCM](#page-8-2) shall provide a method [GetSwProcessProgress](#page-93-1) to query the progress of executing the [ProcessSwPack](#page-94-0)[age](#page-94-0) method call for provided TransferId. Parameter [progress](#page-93-2) shall be set to a value representing the progress between 0% and 100% (0x00 ... 0x64).c*[\(RS\\_UCM\\_00023\)](#page-19-2)*

<span id="page-40-2"></span>**[SWS\_UCM\_00003] Cancelling the package processing** d[UCM](#page-8-2) shall provide a method [Cancel](#page-91-2) to cancel the running package processing. [UCM](#page-8-2) shall then abort the current package processing task, undo any changes and free any reserved resources.c

<span id="page-40-1"></span>**[SWS\_UCM\_00024] Revert all processed [Software Packages](#page-8-6)** d[UCM](#page-8-2) shall provide a method [RevertProcessedSwPackages](#page-94-1) to revert all changes done with [Pro-](#page-94-0)

The main difference between a [RevertProcessedSwPackages](#page-94-1) and a [Rollback](#page-95-2) is that the former can only be performed before the successful activation of the targeted [Software Package](#page-8-6)(s) while the latter can only be performed after such activation.

Depending on the capabilities of [UCM](#page-8-2) and of the updated target, [RevertPro](#page-94-1)[cessedSwPackages](#page-94-1) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-94-0). [Cancel](#page-91-2) is also used to revert the changes of the [Software](#page-8-6) [Package](#page-8-6) for which processing started by [ProcessSwPackage](#page-94-0) method call and identified by TransferId. For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a [Software](#page-8-6)

<span id="page-40-4"></span>**[SWS\_UCM\_00277]**{DRAFT} **[ProcessSwPackage](#page-94-0) error handling order** d[Pro](#page-94-0)[cessSwPackage](#page-94-0) method shall check the following error conditions and return the re-

41 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*[\(RS\\_UCM\\_00020\)](#page-19-1)*

spective error code.

1. [\[SWS\\_UCM\\_00219\]](#page-41-4)

2. [\[SWS\\_UCM\\_00017\]](#page-41-0)

3. [\[SWS\\_UCM\\_00218\]](#page-41-5)

4. [\[SWS\\_UCM\\_00098\]](#page-36-1)

5. [\[SWS\\_UCM\\_00161\]](#page-41-1)

6. [\[SWS\\_UCM\\_00029\]](#page-41-2)

7. [\[SWS\\_UCM\\_00285\]](#page-41-3)

8. [\[SWS\\_UCM\\_00231\]](#page-42-1)

9. [\[SWS\\_UCM\\_00217\]](#page-42-4)

[cessSwPackage](#page-94-0).c*[\(RS\\_UCM\\_00008\)](#page-16-5)*

[Package](#page-8-6) to restore a stable version of the application.

<span id="page-40-0"></span>**7.1.5.1 Error handling during Processing Software Packages**

Management

<span id="page-41-4"></span>**[SWS\_UCM\_00219] [ProcessSwPackage](#page-94-0) OperationNotPermitted** d[ProcessSw-](#page-94-0)[Package](#page-94-0) shall raise the error [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) in case the processing of the specified [Software Package](#page-8-6) is already done, or in case the processed [Software Package](#page-8-6) action is update or removal of a non-existing software cluster or in case streaming is not possible.c*[\(RS\\_UCM\\_00025,](#page-20-1) [RS\\_UCM\\_00026\)](#page-21-0)*

<span id="page-41-0"></span>**[SWS\_UCM\_00017] Sequential [Software Package](#page-8-6) Processing** dOnce method [ProcessSwPackage](#page-94-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-8-16) [ServiceBusy](#page-109-13) as long as [CurrentSta](#page-91-3)[tus](#page-91-3) is different than [kProcessing](#page-84-11).c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00003,](#page-16-0) [RS\\_UCM\\_-](#page-21-0)*

<span id="page-41-5"></span>**[SWS\_UCM\_00218] [ProcessSwPackage](#page-94-0) InvalidTransferId** d[ProcessSwPackage](#page-94-0) shall raise the error [ApplicationError](#page-8-16) [InvalidTransferId](#page-109-4) in case an invalid

[ProcessSwPackage](#page-94-0) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-36-1) [\(](#page-108-7)

<span id="page-41-1"></span>**[SWS\_UCM\_00161] Check Software Package version compatibility against [UCM](#page-8-2) version** dAt ProcessSwPackage, TransferData or TransferExit calls, UCM shall raise [ApplicationError](#page-8-16) [IncompatiblePackageVersion](#page-109-9) if the version for the [Soft](#page-8-6)[ware Package](#page-8-6) transferred or to be processed expressed by [minimumSupporte](#page-121-1)[dUcmVersion](#page-121-1) attribute is higher than the current version of [UCM](#page-8-2)c*[\(RS\\_UCM\\_00007\)](#page-16-2)*

The [Software Package](#page-8-6) is generated by a tooling including a packager which version could not match with the [UCM](#page-8-2) version, leading to manifest interpretation issues for

<span id="page-41-2"></span>**[SWS\_UCM\_00029] Consistency Check of Manifest** d[UCM](#page-8-2) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [ApplicationError](#page-8-16)

<span id="page-41-3"></span>**[SWS\_UCM\_00285]**{DRAFT} **Removing or updating a [Software Cluster](#page-8-8) not existing in the [Machine](#page-8-5)** dIf a [Software Package](#page-8-6)'s action is to remove or update a [Software Cluster](#page-8-8) that is not existing in the [Machine](#page-8-5), [UCM](#page-8-2) shall raise [Appli](#page-8-16)[cationError](#page-8-16) [SoftwareClusterMissing](#page-109-14) when [ProcessSwPackage](#page-94-0) is called.c

42 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[InvalidPackageManifest](#page-109-0) if it finds discrepancies there.c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

TransferId is sent by the client.c*[\(RS\\_UCM\\_00026\)](#page-21-0)*

10. [\[SWS\\_UCM\\_00267\]](#page-42-3)

11. [\[SWS\\_UCM\\_00104\]](#page-42-2)

12. [\[SWS\\_UCM\\_00103\]](#page-53-5)

13. [\[SWS\\_UCM\\_00150\]](#page-42-8)

[AuthenticationFailed](#page-108-7))

c*[\(RS\\_UCM\\_00026\)](#page-21-0)*

*[00026\)](#page-21-0)*

instance.

*[\(RS\\_UCM\\_00015\)](#page-18-4)*

Management

<span id="page-42-1"></span>**[SWS\_UCM\_00231]**{DRAFT} **[ProcessSwPackage](#page-94-0) IncompatibleDelta** dProcessSwPackage shall raise the error [ApplicationError](#page-8-16) [Incompati-](#page-109-15)

<span id="page-42-4"></span>**[SWS\_UCM\_00217]**{DRAFT} **[ProcessSwPackage](#page-94-0) InsufficientMemory** d[Pro](#page-94-0)[cessSwPackage](#page-94-0) method shall raise the [ApplicationError](#page-8-16) [InsufficientMem](#page-109-2)[ory](#page-109-2) if the UCM buffer has not enough resources to process the corresponding [Soft-](#page-8-6)

<span id="page-42-3"></span>**[SWS\_UCM\_00267]**{DRAFT} **Error when checksum is not recognised at processing time** dIf checksum attribute of [ArtifactChecksum](#page-116-1) or CryptoProvider are not recognised, [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-16) [InvalidChecksumDescrip-](#page-109-16)

<span id="page-42-2"></span>**[SWS\_UCM\_00104] Integrity Check of processed Package** d[UCM](#page-8-2) shall raise the [Ap](#page-8-16)[plicationError](#page-8-16) [ProcessedSoftwarePackageInconsistent](#page-109-17) if integrity check

This operation is realized by the [UCM](#page-8-2) to verify that it did not corrupt any files during the processing. This [integrity check](#page-8-20) is vendor specific and may be realized by the

[ProcessSwPackage](#page-94-0) checks if the [Software Cluster](#page-8-8) version being updated is older than currently present in [Machine](#page-8-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-53-5) ([Old-](#page-109-11)

<span id="page-42-8"></span>**[SWS\_UCM\_00150] Cancellation of a Software Package processing** d[ProcessS](#page-94-0)[wPackage](#page-94-0) method shall raise the [ApplicationError](#page-8-16) [ProcessSwPackageCan](#page-109-18)[celled](#page-109-18) if the [Cancel](#page-91-2) method has been called during the processing of a [Software](#page-8-6)

<span id="page-42-7"></span>**[SWS\_UCM\_00278]**{DRAFT} **[Cancel](#page-91-2) error handling order** d[Cancel](#page-91-2) method shall

<span id="page-42-5"></span>**[SWS\_UCM\_00234] [Cancel](#page-91-2) OperationNotPermitted** dCancel shall raise the error [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) in case the targeted [Software](#page-8-6) [Package](#page-8-6) processing has not yet started or has been already finished.c*[\(RS\\_UCM\\_-](#page-19-1)*

<span id="page-42-6"></span>**[SWS\_UCM\_00235] [Cancel](#page-91-2) InvalidTransferId** dCancel shall raise the error [Appli](#page-8-16)[cationError](#page-8-16) [InvalidTransferId](#page-109-4) in case an invalid TransferId is sent by the

43 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

check the following error conditions and return the respective error code.

[bleDelta](#page-109-15) if delta package dependency fails at processing.c*[\(RS\\_UCM\\_00007\)](#page-16-2)*

[ware Package](#page-8-6).c*[\(RS\\_UCM\\_00013,](#page-18-1) [RS\\_UCM\\_00025\)](#page-20-1)*

of the processed [Software Packages](#page-8-6) fails.c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

[UCM](#page-8-2) by checking the payload Checksum or by any other mechanisms

[tion](#page-109-16).c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

[Package](#page-8-6).c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

1. [\[SWS\\_UCM\\_00234\]](#page-42-5)

2. [\[SWS\\_UCM\\_00235\]](#page-42-6)

client.c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

*[00020\)](#page-19-1)*

<span id="page-42-0"></span>**7.1.5.2 Error handling for Cancel**

[Version](#page-109-11)).

Management

<span id="page-43-0"></span>**7.1.5.3 Error handling for RevertProcessedSwPackages**

tions and return the respective error code.

[Package](#page-8-6)s have failed.c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

<span id="page-43-2"></span>**7.1.6 Activation and Rollback**

for more details about activation.

<span id="page-43-3"></span>**7.1.6.1 Activation**

<span id="page-43-1"></span>**7.1.5.4 Error handling for GetSwProcessProgress**

case an invalid TransferId is sent by the client.c*[\(RS\\_UCM\\_00023\)](#page-19-2)*

directly when change is done or when change is executed.

1. [\[SWS\\_UCM\\_00237\]](#page-43-5)

2. [\[SWS\\_UCM\\_00236\]](#page-43-4)

c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

<span id="page-43-6"></span>**[SWS\_UCM\_00279]**{DRAFT} **[RevertProcessedSwPackages](#page-94-1) error handling order** d[RevertProcessedSwPackages](#page-94-1) method shall check the following error condi-

<span id="page-43-5"></span>**[SWS\_UCM\_00237] [RevertProcessedSwPackages](#page-94-1) OperationNotPermitted** [d](#page-94-1) [RevertProcessedSwPackages](#page-94-1) method call shall raise the error [Application-](#page-8-16)[Error](#page-8-16) [OperationNotPermitted](#page-109-3) in case the processed [Software Package](#page-8-6)s are successfully activated or it is called at other states than [kReady](#page-84-10) ([Software Pack](#page-8-6)[age](#page-8-6)(s) are finished being processed) or [kProcessing](#page-84-11) states.c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

<span id="page-43-4"></span>**[SWS\_UCM\_00236]**{DRAFT} **[RevertProcessedSwPackages](#page-94-1) NotAbleToRevert-Packages** d[RevertProcessedSwPackages](#page-94-1) shall raise the error [Application-](#page-8-16)[Error](#page-8-16) [NotAbleToRevertPackages](#page-109-19) in case reverting of processed [Software](#page-8-6)

<span id="page-43-7"></span>**[SWS\_UCM\_00220] [GetSwProcessProgress](#page-93-1) InvalidTransferId** d[GetSwPro](#page-93-1)[cessProgress](#page-93-1) shall raise the error [ApplicationError](#page-8-16) [InvalidTransferId](#page-109-4) in

[UCM](#page-8-2) should notify the activation or rollback of [Software Packages](#page-8-6) to other [Func](#page-8-9)[tional Clusters](#page-8-9) of the [AUTOSAR Adaptive Platform](#page-8-1). Vendor specific solution dictates to which modules this information is available, in which form and if this is done

The [SoftwareCluster](#page-118-0) state [kPresent](#page-83-7) does not express whether a [Soft](#page-118-0)[wareCluster](#page-118-0) is currently executed or not. You can refer to chapter [7.1.1](#page-25-2) Software Cluster Lifecycle for more details about [kPresent](#page-83-7) state and sequence diagram [10.4](#page-113-0)

44 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-44-1"></span>**[SWS\_UCM\_00107] Activated state** d[UCM](#page-8-2) state [kActivated](#page-84-13) shall express that new version of updated [SoftwareCluster](#page-118-0)s are verified.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_-](#page-21-4)*

The state management [\[3\]](#page-10-5) on the level of execution is handled by the [UCM](#page-8-2)'s client

[UCM](#page-8-2) has to be able to update several [SoftwareCluster](#page-118-0)s for an update campaign. However, these [SoftwareCluster](#page-118-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-8-2) splits the activation action

<span id="page-44-0"></span>**[SWS\_UCM\_00027] Delta Package activation** dApplicable version of [Soft](#page-118-0)[wareCluster](#page-118-0) on which to apply delta shall be included into related [SoftwarePack-](#page-120-0)

<span id="page-44-3"></span>**[SWS\_UCM\_00025] Activation of [SoftwareCluster](#page-118-0)s** d[UCM](#page-8-2) shall offer method [Ac](#page-91-0)[tivate](#page-91-0) to enable execution of any pending changes from the previously processed

After [Activate](#page-91-0), the new set of [SoftwareCluster](#page-118-0)s can be started. Activation covers

<span id="page-44-2"></span>**[SWS\_UCM\_00022] Shared Activation of [Software Packages](#page-8-6)** d[UCM](#page-8-2) shall activate all the processed [Software Packages](#page-8-6) when [Activate](#page-91-0) is called.c*[\(RS\\_UCM\\_-](#page-19-3)*

The activation method could lead to a full system reset. When [Software Package](#page-8-6) updates underlying OS, [AUTOSAR Adaptive Platform](#page-8-1) or any [Adaptive Appli](#page-8-4)[cation](#page-8-4) which is configured to be part of [Function Group](#page-8-17) [MachineFG](#page-8-18), the execution of updated software occurs through system reset by calling [State Management](#page-8-10) UpdateRequest Service Interface ResetMachine method. Meta-data of [Software](#page-8-6)

In principle, it is possible to activate multiple versions of the same [SoftwareCluster](#page-118-0) in one activation step. This could be useful for example with delta package updates but does not apply to firmware updates. The specification does not prohibit to create this kind of chained updates. The decision to use chained updates should be based on safety aspects and the applicability of the underlying update technology, if the update is for a classic or an adaptive platform, if a file system is involved or if the used platform

<span id="page-44-4"></span>**[SWS\_UCM\_00281]**{DRAFT} **[Activate](#page-91-0) error handling order** d[Activate](#page-91-0) method

45 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

shall check the following error conditions and return the respective error code.

[age](#page-120-0)'s deltaPackageApplicableVersion attribute.c*[\(RS\\_UCM\\_00007\)](#page-16-2)*

all the processed [Software Packages](#page-8-6) for all the clients.

*[00030\)](#page-21-4)*

*[00021\)](#page-19-3)*

even support it.

controlling the update process.

from the general package processing.

[Software Packages](#page-8-6).c*[\(RS\\_UCM\\_00021\)](#page-19-3)*

[Package](#page-8-6) defines the activation method.

**7.1.6.1.1 Error handling for [Activate](#page-91-0)**

1. [\[SWS\\_UCM\\_00241\]](#page-45-5)

Management

<span id="page-45-5"></span>**[SWS\_UCM\_00241] [Activate](#page-91-0) OperationNotPermitted** dActivate shall raise the error [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) in case the [UCM](#page-8-2) state is not

<span id="page-45-2"></span>**[SWS\_UCM\_00026] Dependency Check** dAt activation (i.e. after [Activate](#page-91-0) method is called), [UCM](#page-8-2) shall perform a dependency check to ensure that all the [Software](#page-8-6) [Packages](#page-8-6) having dependencies toward each other have been processed successfully, otherwise return [ApplicationError](#page-8-16) [MissingDependencies](#page-109-20).c*[\(RS\\_UCM\\_00007\)](#page-16-2)*

If [Activate](#page-91-0) method cannot establish an Update Session with [State Management](#page-8-10),

<span id="page-45-1"></span>**[SWS\_UCM\_00242] [Activate](#page-91-0) PreActivationFailed** d[Activate](#page-91-0) shall raise the error [ApplicationError](#page-8-16) [PreActivationFailed](#page-109-21) in case of activation state transition

<span id="page-45-6"></span>**[SWS\_UCM\_00280]**{DRAFT} **[Activate](#page-91-0) VerificationFailed** d[Activate](#page-91-0) shall raise the error [ApplicationError](#page-8-16) [VerificationFailed](#page-109-22) in case of verification failure

<span id="page-45-3"></span>**[SWS\_UCM\_00005] Rollback to the software prior to Finish the update process** [d](#page-8-2) [UCM](#page-8-2) shall provide a method [Rollback](#page-95-2) to recover from an activation that went wrong.c

Rollback can be called in the case of A/B partitions or [UCM](#page-8-2) uses some other solution to

<span id="page-45-4"></span>**[SWS\_UCM\_00110] Rolling-back the software update** dAt [kRollingBack](#page-84-14) state, [UCM](#page-8-2) shall disable the changes done by the software update by calling [State Manage](#page-8-10)[ment](#page-8-10) UpdateRequest Service Interface PrepareRollback method for each [Func](#page-8-17)[tion Group](#page-8-17) of the processed [Software Cluster](#page-8-8) in the update session. Then [UCM](#page-8-2) shall call [State Management](#page-8-10) UpdateRequest Service Interface ResetMachine method if any [Software Cluster](#page-8-8) requires a machine reboot to be rolled

46 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

it returns [UpdateSessionRejected](#page-109-1), see [\[SWS\\_UCM\\_00258\]](#page-32-2).

maintain backups of updated or removed [Software Packages](#page-8-6).

failure from [State Management](#page-8-10) side.c*[\(RS\\_SM\\_00001\)](#page-15-3)*

returned by [State Management](#page-8-10).c*[\(RS\\_UCM\\_00021\)](#page-19-3)*

2. [\[SWS\\_UCM\\_00026\]](#page-45-2)

3. [\[SWS\\_UCM\\_00258\]](#page-32-2)

4. [\[SWS\\_UCM\\_00242\]](#page-45-1)

5. [\[SWS\\_UCM\\_00280\]](#page-45-6)

[kReady](#page-84-10).c*[\(RS\\_UCM\\_00021\)](#page-19-3)*

c*[\(RS\\_UCM\\_00026\)](#page-21-0)*

<span id="page-45-0"></span>**7.1.6.2 Rollback**

*[\(RS\\_UCM\\_00008\)](#page-16-5)*

back.c*[\(RS\\_UCM\\_00008\)](#page-16-5)*

Management

**7.1.6.2.1 Error handling for [Rollback](#page-95-2)**

[kActivated](#page-84-13) nor [kVerifying](#page-84-15).c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

which are referred as [Boot options](#page-8-21) in this document.

software the original versions will be executed.

<span id="page-46-1"></span>**7.1.6.4 Finishing activation**

Software Packages.c*[\(RS\\_UCM\\_00015\)](#page-18-4)*

1. [\[SWS\\_UCM\\_00239\]](#page-46-5)

2. [\[SWS\\_UCM\\_00238\]](#page-46-4)

during Rollback.c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

c*[\(RS\\_UCM\\_00008\)](#page-16-5)*

<span id="page-46-0"></span>**7.1.6.3 Boot options**

*[UCM\\_00021\)](#page-19-3)*

<span id="page-46-2"></span>**[SWS\_UCM\_00282]**{DRAFT} **[Rollback](#page-95-2) error handling order** d[Rollback](#page-95-2) method

<span id="page-46-5"></span>**[SWS\_UCM\_00239] [Rollback](#page-95-2) OperationNotPermitted** dRollback shall raise the error [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) in case [UCM](#page-8-2) current state is not

<span id="page-46-4"></span>**[SWS\_UCM\_00238]**{DRAFT} **[Rollback](#page-95-2) NotAbleToRollback** dRollback shall raise the error [ApplicationError](#page-8-16) [NotAbleToRollback](#page-109-23) in case failure has occurred

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-8-2) state and this is managed by the [UCM](#page-8-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[2\]](#page-10-4) might be started before [UCM](#page-8-2). In this case there can't be direct interface between [UCM](#page-8-2) and Execution Management [\[2\]](#page-10-4) to define which versions of software would be executed. Instead this would be controlled through persistent controls

<span id="page-46-6"></span>**[SWS\_UCM\_00094] Management of executable software** d[UCM](#page-8-2) shall manage which version of software is available for the Execution Management [\[2\]](#page-10-4) to launch.c*[\(RS\\_-](#page-19-3)*

During the [kActivating](#page-84-9) state, [UCM](#page-8-2) modifies the [Boot options](#page-8-21) so that in the next restart for the updated software the new versions will be executed. In the [kRolling-](#page-84-14)[Back](#page-84-14) state, [UCM](#page-8-2) modifies the [Boot options](#page-8-21) so that in the next restart of the updated

<span id="page-46-3"></span>**[SWS\_UCM\_00020] Finishing the packages activation** d[UCM](#page-8-2) shall provide a method [Finish](#page-92-1) to commit all the changes and clean up all temporary data of the processed

47 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

shall check the following error conditions and return the respective error code.

Management

[UCM](#page-8-2) should also remove [Software Packages](#page-8-6), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-8-6)

<span id="page-47-2"></span>**[SWS\_UCM\_00259] Ending the update session** d[UCM](#page-8-2) shall call [State Manage](#page-8-10)[ment](#page-8-10) UpdateRequest Service Interface StopUpdateSession method when [UCM](#page-8-2) is

<span id="page-47-1"></span>**[SWS\_UCM\_00240] [Finish](#page-92-1) OperationNotPermitted** dFinish shall raise the error [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) in case there are no activated nor rolled-back [Software Packages](#page-8-6) pending finalization (i.e [UCM](#page-8-2) state is not [kActi-](#page-84-13)

For [UCM](#page-8-2) to be able to free all unneeded resources while processing the [Finish](#page-92-1) request, it is up to the vendor and platform specific implementation to make sure that

Once [Software Packages](#page-8-6) are transferred to [UCM](#page-8-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-8-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-8-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-8-2) can be queried using the field [CurrentStatus](#page-91-3). The state machine for [CurrentStatus](#page-91-3) is shown in Fig. [7.5.](#page-48-4) This diagram does not include behaviour after a reset. Examples can be found of how [UCM](#page-8-2) and its [CurrentStatus](#page-91-3)

<span id="page-47-3"></span>**[SWS\_UCM\_00019] Status Field of Package Management** dThe global state of [UCM](#page-8-2)

48 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

field behave including reset management in chapter [10](#page-110-0) Sequence Diagram.

shall be provided using the field [CurrentStatus](#page-91-3)c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

obsolete versions of changed [SoftwareCluster](#page-118-0)s aren't executed anymore.

exiting the [kCleaningUp](#page-84-16) state.c*[\(RS\\_UCM\\_00021,](#page-19-3) [RS\\_UCM\\_00018\)](#page-18-2)*

[vated](#page-84-13) nor [kRolledBack](#page-84-17).c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00026\)](#page-21-0)*

[Packages](#page-8-6).

<span id="page-47-0"></span>**7.1.7 Status Reporting**

specified in the [7.1.5](#page-39-0) and [7.1.6.](#page-43-2)

order.

Management

<span id="page-48-4"></span>**Figure 7.5: State Machine for the package processing using service interface: [Package-](#page-90-3)**

[UCM](#page-8-2) supported method calls for each value of field [CurrentStatus](#page-91-3) are shown in Fig.

<span id="page-48-1"></span>**[SWS\_UCM\_00086]**{OBSOLETE} **Unsupported method calls** dUnsupported method calls shall raise the [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3).c

<span id="page-48-0"></span>**[SWS\_UCM\_00080] Idle state of Package Management** d[kIdle](#page-84-12) shall be the default

<span id="page-48-2"></span>**[SWS\_UCM\_00149] Return to the Idle state from Processing state** d[kIdle](#page-84-12) state shall be set when [ProcessSwPackage](#page-94-0) returns with error code [ProcessSwPackage-](#page-109-18)[Cancelled](#page-109-18) and if no other [Software Packages](#page-8-6) were previously processed during

<span id="page-48-3"></span>**[SWS\_UCM\_00151] Entering the Ready state of Package Management after a Cancel call** dIf [ProcessSwPackage](#page-94-0) has been cancelled, it shall return error code [ProcessSwPackageCancelled](#page-109-18) and set state to [kReady](#page-84-10) only if at least one other [Software Package](#page-8-6) was previously processed during this processing operation.c

49 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**[Management](#page-90-3)**

*[\(RS\\_UCM\\_00024\)](#page-20-0)*

*[\(RS\\_UCM\\_00024\)](#page-20-0)*

state.c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

this processing operation.c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

[7.5.](#page-48-4)

Management

<span id="page-49-3"></span>**[SWS\_UCM\_00081] Processing state of Package Management** d[kProcessing](#page-84-11) state shall be set only if [ProcessSwPackage](#page-94-0) has been called. This shall only be possible, if [CurrentStatus](#page-91-3) is reported as [kIdle](#page-84-12) or [kReady](#page-84-10).c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

<span id="page-49-0"></span>**[SWS\_UCM\_00266]**{DRAFT} **OperationNotPermitted error and UCM state** d[UCM](#page-8-2) shall return [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) if [ProcessSwPack](#page-94-0)[age](#page-94-0) is called by a client with [UCM](#page-8-2) at [CurrentStatus](#page-91-3) state different than [kIdle](#page-84-12), [kProcessing](#page-84-11) or [kReady](#page-84-10).c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00004,](#page-16-1) [RS\\_UCM\\_00005\)](#page-16-4)*

<span id="page-49-4"></span>**[SWS\_UCM\_00083] Entering the Ready state of Package Management after a successful processing operation** d[kReady](#page-84-10) state shall be set after a [Software](#page-8-6)

<span id="page-49-2"></span>**[SWS\_UCM\_00265]**{DRAFT} **state transition due to [ProcessSwPackage](#page-94-0) error** dIf [ProcessSwPackage](#page-94-0) raises an [ApplicationError](#page-8-16) other than [ProcessSwPack](#page-109-18)[ageCancelled](#page-109-18), it shall transition from [kProcessing](#page-84-11) to [kIdle](#page-84-12) if no other Software Packages were previously processed during this processing operation, or [kReady](#page-84-10) if at least one other Software Package was previously processed before the failed processing operation, and shall perform clean-up actions.c*[\(RS\\_UCM\\_00015,](#page-18-4) [RS\\_UCM\\_-](#page-21-0)*

Clean-up actions could be similar to the cancel call by for instance deleting files, folders

<span id="page-49-6"></span>**[SWS\_UCM\_00152] Entering the Ready state of Package Management after a missing dependency** d[kReady](#page-84-10) state shall be set when [Activate](#page-91-0) fails due to an

<span id="page-49-5"></span>**[SWS\_UCM\_00084] Entering the kActivating state of Package Management** [d](#page-84-9) [kActivating](#page-84-9) shall be set when [Activate](#page-91-0) is called. This triggers the dependency check and returns [ApplicationError](#page-8-16) [MissingDependencies](#page-109-20) if this check fails.c

<span id="page-49-7"></span>**[SWS\_UCM\_00153] Action in kActivating state of Package Management** dWhen [kActivating](#page-84-9) is set and after the [State Management](#page-8-10) UpdateRequest Service Interface RequestUpdateSession method call by [UCM](#page-8-2), the [UCM](#page-8-2) shall call the [State](#page-8-10) [Management](#page-8-10) UpdateRequest Service Interface PrepareUpdate method for the concerned [Software Cluster](#page-8-8) including a list of all [Function Groups](#page-8-17) belonging

<span id="page-49-1"></span>**[SWS\_UCM\_00260]**{DRAFT} **PrepareUpdate, VerifyUpdate and PrepareRollback orders** d[UCM](#page-8-2) shall compute the order of the [State Management](#page-8-10) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback method calls from the dependency model included in the [Software Cluster](#page-8-8) manifests.c

<span id="page-49-8"></span>**[SWS\_UCM\_00261] PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls** dCalls to [State Management](#page-8-10) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback methods shall not be

50 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[ApplicationError](#page-8-16) [MissingDependencies](#page-109-20).c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

[Package](#page-8-6) processing has been completed successfully.c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

or artefacts of the processed [Software Cluster](#page-8-8).

to that [Software Cluster](#page-8-8).c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

concurrent.c*[\(RS\\_UCM\\_00026\)](#page-21-0)*

*[\(RS\\_UCM\\_00007,](#page-16-2) [RS\\_UCM\\_00021,](#page-19-3) [RS\\_UCM\\_00030\)](#page-21-4)*

*[00026\)](#page-21-0)*

*[\(RS\\_UCM\\_00024\)](#page-20-0)*

Management

<span id="page-50-2"></span>**[SWS\_UCM\_00262]**{DRAFT} **Update preparation rejected** dIf any one of the [State](#page-8-10) [Management](#page-8-10) UpdateRequest Service Interface PrepareUpdate method call returns error kRejected too many times or for too long (implementation specific thresholds), [UCM](#page-8-2) shall transition from [kActivating](#page-84-9) to [kReady](#page-84-10) states.c*[\(RS\\_UCM\\_00026\)](#page-21-0)*

<span id="page-50-3"></span>**[SWS\_UCM\_00263] Update preparation failure** dIf any one of the [State Man](#page-8-10)[agement](#page-8-10) UpdateRequest Service Interface PrepareUpdate method returns error kPrepareFailed, [UCM](#page-8-2) shall transition from [kActivating](#page-84-9) to [kReady](#page-84-10) states.c*[\(RS\\_-](#page-21-0)*

<span id="page-50-1"></span>**[SWS\_UCM\_00154]**{DRAFT} **Entering the Verifying state of Package Management** d[kVerifying](#page-84-15) shall be set when the dependency check have been performed successfully (all dependencies are satisfied) and that the preparation of the [Soft](#page-8-8)[ware Clusters](#page-8-8) by the [State Management](#page-8-10) has been successfully performed.c

The machine could most likely be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected [Function Groups](#page-8-17) or the platform could be restarted. Immediately after the processed [Software Package](#page-8-6) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like [Functional Cluster](#page-8-9) Platform Health Manager [\[12\]](#page-10-14) is running and user can be protected from any issues caused by the update after the update has finished.

An update could most likely require to reparse the manifests after performing the atomic activation of the [Software Clusters](#page-8-8) (switching A/B partition, changing sym-

<span id="page-50-0"></span>**[SWS\_UCM\_00085]**{DRAFT} **Entering the kActivated state of Package Management** d[kActivated](#page-84-13) state shall be set when the machine or all impacted [Function](#page-8-17) [Groups](#page-8-17) (the ones related to the processed [Software Package](#page-8-6)) have been successfully restarted and verified indicated by successful return of [State Management](#page-8-10) UpdateRequest Service Interface VerifyUpdate method calls.c*[\(RS\\_UCM\\_00024\)](#page-20-0)*

[kVerifying](#page-84-15) state gives the client controlling the update process a chance to perform verification test by calling [State Management](#page-8-10) UpdateRequest Service Interface [SWS\_SM\_91017] VerifyUpdate method, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive](#page-8-1)

If the system check is successful, the client can decide either to [Rollback](#page-95-2) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-92-1) so that the changes of processed software become permanent. By calling [Finish](#page-92-1) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-92-1) succeeds (including the clean-up), the current [Cur-](#page-91-3)

For [Rollback](#page-95-2) the update software needs to be deactivated and possibly reactivated from original version, e.g. self-update of [UCM](#page-8-2). For this reason [Rollback](#page-95-2) is also

51 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Platforms](#page-8-1) and still perform a [Rollback](#page-95-2) if verification indicates the need for it.

*[UCM\\_00026\)](#page-21-0)*

*[\(RS\\_UCM\\_00024\)](#page-20-0)*

links, etc.) if a machine reset is not needed.

[rentStatus](#page-91-3) changes to [kIdle](#page-84-12).

Management

performed through two states, similarly as activation. Calling [Rollback](#page-95-2) sets [UCM](#page-8-2) into [kRollingBack](#page-84-14) state where original software version is made executable and where original software is activated by the [State Management](#page-8-10). This is started by calling [State Management](#page-8-10) UpdateRequest Service Interface [SWS\_SM\_91017] PrepareRollback method for each [Software Cluster](#page-8-8). On success, [UCM](#page-8-2) goes to [kRollingBack](#page-84-14) state. In this state all the changes introduced during update process

<span id="page-51-1"></span>**[SWS\_UCM\_00126] Entering the [kRollingBack](#page-84-14) state after a Rollback call** dThe state [kRollingBack](#page-84-14) shall be set when [Rollback](#page-95-2) is called.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_-](#page-21-4)*

<span id="page-51-4"></span>**[SWS\_UCM\_00155]**{DRAFT} **Entering the kRolling-Back state after a failure in the kVerifying state** dThe state [kRollingBack](#page-84-14) shall be set if any of the [State Man](#page-8-10)[agement](#page-8-10) UpdateRequest Service Interface VerifyUpdate method calls returns

<span id="page-51-8"></span>**[SWS\_UCM\_00264]**{DRAFT} **Update verification rejected** dIf any one of the [State](#page-8-10) [Management](#page-8-10) UpdateRequest Service Interface VerifyUpdate returns error kRejected too many times or for too long (implementation specific thresholds), [UCM](#page-8-2) shall

<span id="page-51-0"></span>**[SWS\_UCM\_00111]**{DRAFT} **Entering the [kRollingBack](#page-84-14) state** dThe state [kRollingBack](#page-84-14) shall be set after all calls to [State Management](#page-8-10) UpdateRequest Service Interface PrepareRollback have returned successfully.c*[\(RS\\_UCM\\_00008,](#page-16-5)*

<span id="page-51-3"></span>**[SWS\_UCM\_00146] Entering the Cleaning-up state after a Finish call** dThe state [kCleaningUp](#page-84-16) shall be set when [Finish](#page-92-1) is called and the [UCM](#page-8-2) starts to perform

<span id="page-51-5"></span>**[SWS\_UCM\_00162] Entering the Cleaning-up state after a [RevertProcessedSw-](#page-94-1)[Packages](#page-94-1) call** dThe state [kCleaningUp](#page-84-16) shall be set when [RevertProcessedSw-](#page-94-1)[Packages](#page-94-1) is called in [kProcessing](#page-84-11) or [kReady](#page-84-10) states and the [UCM](#page-8-2) starts to perform

<span id="page-51-6"></span>**[SWS\_UCM\_00163] Action in Cleaning-up state** dWhen [kCleaningUp](#page-84-16) state is set, the [UCM](#page-8-2) shall clean up all data of the processed packages that are not needed any-

<span id="page-51-7"></span>**[SWS\_UCM\_00164] Cleaning up of Software Packages** dIn [kCleaningUp](#page-84-16) state, the [UCM](#page-8-2) may remove (from the UCM buffer for instance) the "physical" Software Package (e.g. zip file) that was used to transport the the SoftwareCluster to the [UCM](#page-8-2).c*[\(RS\\_-](#page-16-5)*

<span id="page-51-2"></span>**[SWS\_UCM\_00127] Finishing update sequence** d[kIdle](#page-84-12) shall be set when [Finish](#page-92-1) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00030\)](#page-21-4)*

52 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

have been deactivated and can be cleaned by calling [Finish](#page-92-1).

the result kVerifyFailed.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00030\)](#page-21-4)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00030\)](#page-21-4)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00030\)](#page-21-4)*

more.c*[\(RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00030\)](#page-21-4)*

*[UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00030\)](#page-21-4)*

transition to [kRollingBack](#page-84-14) state.c*[\(RS\\_UCM\\_00030,](#page-21-4) [RS\\_UCM\\_00008\)](#page-16-5)*

*[UCM\\_00030\)](#page-21-4)*

*[RS\\_UCM\\_00030\)](#page-21-4)*

Management

<span id="page-52-3"></span>**[SWS\_UCM\_00147] Return to the Idle state from Cleaning-up state** d[kIdle](#page-84-12) state shall be set when the Clean-up operation has been completed successfully.c*[\(RS\\_-](#page-20-0)*

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-8-2) needs to be

<span id="page-52-4"></span>**[SWS\_UCM\_00157] Detection of reset** dAt start up [UCM](#page-8-2) shall identify if uncontrolled

The way for [UCM](#page-8-2) to detect uncontrolled reset is project specific. [UCM](#page-8-2) could use hardware platform specific registers to detect Soft/Hard reset. Or it could access PHM Functional Cluster to detect uncontrolled reset. [UCM](#page-8-2) could also check that the [Cur-](#page-91-3)

<span id="page-52-5"></span>**[SWS\_UCM\_00158] Cleanup of interrupted actions** dAfter an uncontrolled reset, [UCM](#page-8-2) shall check non volatile memory integrity, recover processed artifacts in case it is corrupted and resume interrupted actions in order to return the system into a state

<span id="page-52-6"></span>**[SWS\_UCM\_00270]**{DRAFT} **UCM internal state persistency** d[UCM](#page-8-2) shall persist [CurrentStatus](#page-91-3) state field to be able to resume on-going update after an intended or

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-8-2) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset

<span id="page-52-7"></span>**[SWS\_UCM\_00115] History** d[GetHistory](#page-92-2) method shall retrieve all actions that have been performed by [UCM](#page-8-2) within a specific time window input parameter.c*[\(RS\\_UCM\\_-](#page-21-6)*

53 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*[UCM\\_00024\)](#page-20-0)*

<span id="page-52-0"></span>**7.1.8 Robustness against reset**

reset occurred.c*[\(RS\\_UCM\\_00027\)](#page-21-5)*

unintended reboot.c*[\(RS\\_UCM\\_00027\)](#page-21-5)*

or modify the boot options to trigger a rollback.

<span id="page-52-1"></span>**7.1.8.1 Boot monitoring**

<span id="page-52-2"></span>**7.1.9 History**

*[00032\)](#page-21-6)*

robust against interruptions like power downs.

[rentStatus](#page-91-3) persistent field is not [kIdle](#page-84-12) or [kVerifying](#page-84-15).

from where [UCM](#page-8-2) can continue serving its Clients.c*[\(RS\\_UCM\\_00027\)](#page-21-5)*

Management

In the case the [UCM](#page-8-2) Client requests a rollback after a successful activation, [Cur](#page-91-3)[rentStatus](#page-91-3) field transitioning to [kActivated](#page-84-13), [GetHistory](#page-92-2) method will later return [GetHistoryType](#page-85-4), with subelement [Resolution](#page-85-5) of type [ResultType](#page-85-6) equal to

<span id="page-53-6"></span>**[SWS\_UCM\_00160] Processing results records** d[UCM](#page-8-2) shall save activation time and activation result of processed [Software Packages](#page-8-6) in the history.c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-53-7"></span>**[SWS\_UCM\_00271]**{DRAFT} **Keeping history of failure error code** d[UCM](#page-8-2) shall keep in [GetHistoryType](#page-85-4) subelement [FailureError](#page-85-8) the last failure error code as described in [\[SWS\\_UCM\\_00136\]](#page-108-5). If no error occurred, the stored value shall be 0.c

<span id="page-53-2"></span>**[SWS\_UCM\_00004] Report software information** d[UCM](#page-8-2) shall provide a method [GetSwClusterInfo](#page-93-3) of the interface service [PackageManagement](#page-90-3) to provide the identifiers and versions of the [SoftwareCluster](#page-118-0)s that are in state [kPresent](#page-83-7).c*[\(RS\\_-](#page-15-1)*

<span id="page-53-4"></span>**[SWS\_UCM\_00030] Report changes** d[UCM](#page-8-2) shall provide a method [GetSwCluster-](#page-92-0)[ChangeInfo](#page-92-0) of the interface service [PackageManagement](#page-90-3) to provide the identifiers and versions of the [SoftwareCluster](#page-118-0) that are in state [kAdded](#page-83-6), [kUpdated](#page-83-8) or [kRe-](#page-83-9)

<span id="page-53-3"></span>**[SWS\_UCM\_00185] Provide [SoftwareCluster](#page-118-0) general information** d[UCM](#page-8-2) shall provide a method [GetSwClusterDescription](#page-93-4) to return the version, type approval, license and release notes of the [SoftwareCluster](#page-118-0) that are in state [kPresent](#page-83-7).c

[UCM](#page-8-2) provides service interface using ara::com. There is no authentication of the

<span id="page-53-5"></span>**[SWS\_UCM\_00103]**{DRAFT} **Update to older [Software Cluster](#page-8-8) version than currently present** dIn order to avoid an attacker to install an old [Software Cluster](#page-8-8) version having known security flaws, [UCM](#page-8-2) shall prohibit its processing. In case of such attempt, [UCM](#page-8-2) [TransferExit](#page-96-1) or [TransferData](#page-95-0) shall raise the [ApplicationError](#page-8-16) [OldVersion](#page-109-11), keep within history this attempt and delete old [Software Package](#page-8-6).c

54 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

For authentication of the [Software Package](#page-8-6), you can refer to [7.1.3](#page-32-0)

[kActivatedAndRolledBack](#page-85-7).

*[\(RS\\_UCM\\_00032\)](#page-21-6)*

*[UCM\\_00002\)](#page-15-1)*

<span id="page-53-0"></span>**7.1.10 Version Reporting**

[moved](#page-83-9).c*[\(RS\\_UCM\\_00011\)](#page-17-0)*

*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00011\)](#page-17-0)*

<span id="page-53-1"></span>**7.1.11 Securing Software Updates**

client in [UCM](#page-8-2)'s update sequence.

*[\(RS\\_UCM\\_00031\)](#page-21-3)*

Management

<span id="page-54-3"></span>**[SWS\_UCM\_CONSTR\_00002]**{DRAFT} **UCM confidential information handling** dThe [PackageManagement](#page-90-3) interface shall only be mapped via ara::com to a secure endpoint using secure communication channel providing confidentiality protec-

The GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwClusterDescription and GetSwPackages methods are using data that could identify vehicle user and

<span id="page-54-2"></span>**[SWS\_UCM\_00202]**{DRAFT} **Trusted Platform compliance** d[UCM](#page-8-2) shall ensure that after provisioning updates, all the necessary changes to maintain the Trusted Platform

The authentication tag of the Trusted Platform corresponding to the updated/removed/added executable files should also be updated/removed/added. See also Chap-

<span id="page-54-4"></span>**[SWS\_UCM\_00274]**{DRAFT} **[UCM](#page-8-2) initialization** d[UCM](#page-8-2) shall offer its services only after its internal initialization has been completed, after switching to Running state.c*[\(RS\\_-](#page-24-1)*

This requirement prevents calling [UCM](#page-8-2) subordinate API while internal initialization is

55 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

on-going. The concrete initialization tasks are implementation specific.

There are no requirements of shutdown behaviour from [UCM](#page-8-2) functional cluster.

ter 7.10 of the Execution Management [\[2\]](#page-10-4) for details on the Trusted Platform.

tion.c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011\)](#page-17-0)*

therefore should be protected for confidentiality.

are carried out.c*[\(RS\\_EM\\_00014\)](#page-15-4)*

<span id="page-54-0"></span>**7.1.12 Functional cluster lifecycle**

<span id="page-54-1"></span>**7.1.12.1 Shutdown behaviour**

*[UCM\\_00044\)](#page-24-1)*

Management

<span id="page-55-0"></span>**7.2 UCM Master**

Running state.c*[\(RS\\_UCM\\_00044\)](#page-24-1)*

<span id="page-55-2"></span>**7.2.2 Technical Overview**

<span id="page-55-1"></span>**7.2.1 UCM Master Functional Cluster lifecycle**

<span id="page-55-3"></span>**[SWS\_UCM\_01205]**{DRAFT} **[UCM Master](#page-8-13) internal state persistency** d[UCM Mas](#page-8-13)[ter](#page-8-13) shall persist its state to be able to resume on-going update campaign after an

<span id="page-55-4"></span>**[SWS\_UCM\_01019]**{DRAFT} **[UCM Master](#page-8-13) initialization** d[UCM Master](#page-8-13) shall offer its services only after its internal initialization has been completed, after switching to

This requirement prevents calling [UCM Master](#page-8-13) API while internal initialization is on-

[UCM Master](#page-8-13) objective is to provide a standard Adaptive Autosar solution to safely and

[UCM Master](#page-8-13) receives packages from [Backend](#page-8-22) or Diagnostic tool, parses and interprets the [Vehicle Package](#page-8-14), transfers or streams [Software Packages](#page-8-6) to suitable targets ([UCM](#page-8-2) subordinate or Diagnostic Application) and orchestrates the processing, activations and eventual rollbacks. All these actions are what is called a campaign which [UCM Master](#page-8-13) is coordinating. The [UCM](#page-8-2) of the machines in the same network of a [UCM Master](#page-8-13), candidates target of a campaign, are referred to as [UCM](#page-8-2) subordinates.

**Figure 7.6: Example of [UCM Master](#page-8-13) architecture overview within a vehicle**

56 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

securely update a complete vehicle Over The Air or by a Diagnostic Tester.

intended or unintended reboot.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00042\)](#page-24-2)*

going. The concrete initialization tasks are implementation specific.

Management

The [UCM Master](#page-8-13) could be considered as a set of add-on features that could enrich any [UCM](#page-8-2) instance. Therefore, as per the [UCM](#page-8-2) APIs, the [UCM Master](#page-8-13) APIs are part of the [Adaptive Platform Services](#page-8-23). [UCM](#page-8-2) and [UCM Master](#page-8-13) have separate service

The [OTA Client](#page-8-24) establishes a communication between [Backend](#page-8-22) and [UCM Master](#page-8-13) so that they can exchange information of the installed [Software Clusters](#page-8-8) in the vehicle and the [Software Clusters](#page-8-8) available in the [Backend](#page-8-22). This communication could be triggered by [OTA Client](#page-8-24) with a scheduler and [UCM Master](#page-8-13) to request the updates in case of newly available [Software Clusters](#page-8-8) (pull case) or by [Back](#page-8-22)[end](#page-8-22) to push, for instance, an important security update to a fleet of vehicles (push case). The computation to find new [Software Clusters](#page-8-8) versions and resolution of dependencies between [Software Clusters](#page-8-8) can be either done at [UCM Master](#page-8-13) or

Vehicle Driver interface [Adaptive Application](#page-8-4) is required if it is needed during an update campaign to interact with vehicle human driver through for instance Human-Machine Interface. Download of packages from a [Backend](#page-8-22) could have various financial costs for the driver depending of communication types, so consent from driver

[Vehicle State Manager](#page-8-25) [Adaptive Application](#page-8-4) is required if it is needed during an update campaign to control the vehicle state for safety purposes. For instance, it could be required for safety to have standing still vehicle, shut-off engine, closed doors,

The [UCM Master](#page-8-13) acts as a client of the service interface offered by the [UCM](#page-8-2) subordinates, already specified in [UCM](#page-8-2). However, the [UCM Master](#page-8-13) also offers three different service interfaces to [OTA Client](#page-8-24), Vehicle Driver interface and [Vehicle State](#page-8-25) [Manager](#page-8-25) respectively. [UCM Master](#page-8-13) aggregates [UCM](#page-8-2) subordinates states and can re-

A [UCM Master](#page-8-13) receives a [Vehicle Package](#page-8-14) and transfers or streams [Software](#page-8-6) [Package](#page-8-6)(s) to the [UCM](#page-8-2) subordinates for an [AUTOSAR Adaptive Platform](#page-8-1) [Soft](#page-8-8)[ware Cluster](#page-8-8) update. A [Vehicle Package](#page-8-14) contains instructions for orchestrating updates between [ECUs](#page-8-7). The [UCM Master](#page-8-13) provides information about [ECUs](#page-8-7) in the

<span id="page-56-1"></span>**[SWS\_UCM\_01003] [UCM Master](#page-8-13) checks states of [UCM](#page-8-2) subordinates** dA [UCM](#page-8-13) [Master](#page-8-13) shall check the status of its [UCM](#page-8-2) subordinates are all at [kIdle](#page-84-12) [CurrentSta-](#page-91-3)

[UCM Master](#page-8-13) should for instance make sure that there is no ongoing diagnostic updates before starting an update campaign by checking the reported state(s) of the [UCM](#page-8-2)

57 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

etc. before starting an [UCM](#page-8-2) activation or during its processing.

port its status field to a [Backend](#page-8-22) through its [OTA Client](#page-8-24).

vehicle, installed software and update campaign resolution.

[tus](#page-91-3) state before starting a campaign.c*[\(RS\\_UCM\\_00043\)](#page-24-3)*

<span id="page-56-0"></span>**7.2.3 UCM Master general behaviour**

subordinate(s) to be idle.

instances.

[Backend](#page-8-22).

could be suitable.

Management

For [UCM Master](#page-8-13) to distribute [Software Packages](#page-8-6) to other [UCM](#page-8-2) subordinates, [UCM](#page-8-13) [Master](#page-8-13) has to identify [UCM](#page-8-2) subordinates in vehicle. This identification could be at boot or later but at least before any communication with [Backend](#page-8-22) are engaged. Each [UCM](#page-8-2) has a unique identifier in [Vehicle Package](#page-8-14) [UcmModuleInstantiation](#page-121-2) called identifier to help [UCM Master](#page-8-13) transferring packages to targeted [UCM](#page-8-2)s. To get such identifier, [UCM Master](#page-8-13) will perform first a service discovery through ara::com to get all [UCM](#page-8-2)s service instances available. Then [UCM Master](#page-8-13) will call [GetId](#page-92-3) method for each [UCM](#page-8-2) subordinates returning each corresponding [UcmModuleInstantiation](#page-121-2) identi-

<span id="page-57-4"></span>**[SWS\_UCM\_00009]**{DRAFT} **[UCM](#page-8-2) exposing its identifier** d[UCM](#page-8-2) shall provide a method [GetId](#page-92-3) returning its [UcmModuleInstantiation](#page-121-2) identifier.c*[\(RS\\_UCM\\_-](#page-23-0)*

If an [ECU](#page-8-7) hosting [UCM](#page-8-2) subordinate is replaced physically, it will register its services to the registry at boot up and [UCM Master](#page-8-13) will be able to communicate with [UCM](#page-8-2)

<span id="page-57-5"></span>**[SWS\_UCM\_01005] [UCM Master](#page-8-13) is discovering [UCM](#page-8-2)s in vehicle** d[UCM Master](#page-8-13) shall continuously look for [UCM](#page-8-2) service instances (use of StartFindService() call).c

If a [UCM Master](#page-8-13) is failing, another inactive [UCM Master](#page-8-13) could be used or activated

Default (at boot) Master/Subordinate hierarchy or priority could be optionally overwritten for each campaign based on [Vehicle Package](#page-8-14) content at the condition [OTA](#page-8-24)

[UCM Master](#page-8-13) has generally same transfer API as [UCM](#page-8-2) in order to simplify implementation and reuse code as much as possible (could be shared library between [UCM](#page-8-2) and

It is necessary to distinguish [Vehicle Package](#page-8-14) (UCM Master specific) from [Soft-](#page-8-6)

<span id="page-57-2"></span>**[SWS\_UCM\_01011] [TransferVehiclePackage](#page-102-1) InsufficientMemory** d[Trans](#page-102-1)[ferVehiclePackage](#page-102-1) method shall raise the [ApplicationError](#page-8-16) [Insufficient-](#page-109-2)[Memory](#page-109-2) if the [UCM](#page-8-2) buffer has not enough resources to process the corresponding

<span id="page-57-3"></span>**[SWS\_UCM\_01018]**{DRAFT} **[TransferVehiclePackage](#page-102-1) [BusyWithCampaign](#page-109-24)** [d](#page-102-1) [TransferVehiclePackage](#page-102-1) method shall return the [ApplicationError](#page-8-16) [Busy-](#page-109-24)[WithCampaign](#page-109-24), if the [UCM](#page-8-2) Client wants to start a new campaign, while a campaign is

58 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Client](#page-8-24) could properly parse [Vehicle Package](#page-8-14)s.

<span id="page-57-1"></span>**7.2.5 UCM Master Software Packages transfer or streaming**

<span id="page-57-0"></span>**7.2.4 UCM identification**

fiers.

*[00036\)](#page-23-0)*

subordinate(s).

*[\(RS\\_UCM\\_00036\)](#page-23-0)*

by [OTA Client](#page-8-24).

[UCM Master](#page-8-13)).

[ware Packages](#page-8-6) transfer.

[Vehicle Package](#page-8-14).c*[\(RS\\_UCM\\_00013\)](#page-18-1)*

already started and active.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

Management

<span id="page-58-6"></span>**[SWS\_UCM\_01014] Packages transferring sequence** d[TransferStart](#page-102-0) method shall raise the [ApplicationError](#page-8-16) [UnexpectedPackage](#page-109-25) if the [Software Pack](#page-8-6)[age](#page-8-6) name parameter was not a value of the [RequestedPackage](#page-98-0) field.c*[\(RS\\_UCM\\_-](#page-24-3)*

<span id="page-58-2"></span>**[SWS\_UCM\_01013] Too big block size received by [UCM Master](#page-8-13)** dIn the case the received block size with [TransferData](#page-100-0) exceeds the block size returned by [Trans](#page-102-0)[ferStart](#page-102-0) or [TransferVehiclePackage](#page-102-1) for the same TransferId, [UCM Master](#page-8-13) shall raise the [ApplicationError](#page-8-16) [IncorrectBlockSize](#page-109-6).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

<span id="page-58-3"></span>**[SWS\_UCM\_01015] Invalid Vehicle Package manifest** d[TransferExit](#page-101-0) shall raise the [ApplicationError](#page-8-16) [InvalidPackageManifest](#page-109-0) when a [Vehicle Package](#page-8-14) manifest is not compliant with the AUTOSAR schema.c*[\(RS\\_UCM\\_00036,](#page-23-0) [RS\\_UCM\\_-](#page-24-3)*

<span id="page-58-4"></span>**[SWS\_UCM\_01016] Invalid Package Manifest** d[UCM Master](#page-8-13) shall raise the [Appli](#page-8-16)[cationError](#page-8-16) [InvalidPackageManifest](#page-109-0) in case a manifest file is not compliant

<span id="page-58-5"></span>**[SWS\_UCM\_01017] RequestedPackage field** d[UCM Master](#page-8-13) shall provide the field [RequestedPackage](#page-98-0) containing the requested [Software Package](#page-8-6) name and version as defined in update campaign. Changing this field is a notification for the [OTA](#page-8-24) [Client](#page-8-24) to start transfer of the requested [Software Package](#page-8-6).c*[\(RS\\_UCM\\_00042\)](#page-24-2)*

[OTA Client](#page-8-24) does not know what [Software Packages](#page-8-6) should be transferred in a given campaign contained in a [Vehicle Package](#page-8-14). [OTA Client](#page-8-24) can know what [Software Package](#page-8-6) is expected to be transferred by subscribing to [UCM Master](#page-8-13)'s [RequestedPackage](#page-98-0) field. Version is added to support campaigns which need an update path for a [Software Package](#page-8-6) requiring an intermediate update to a transitional version. In this case the version parameter makes it unambiguous which package

In order to have interoperability between several vendors platforms, [Adaptive Ap](#page-8-4)[plications](#page-8-4) interacting with [UCM Master](#page-8-13) via ara::com like [OTA Client](#page-8-24), [Vehicle](#page-8-25) [State Manager](#page-8-25) or Vehicle Driver Interface have their APIs specified. However, their

[OTA Client](#page-8-24) is an [Adaptive Application](#page-8-4) that sets communication channel between [Backend](#page-8-22) and [UCM Master](#page-8-13). The communication between [Backend](#page-8-22) and [OTA](#page-8-24) [Client](#page-8-24) is abstracted and details like protocol are out of scope for this specification document. [OTA Client](#page-8-24) should make sure [Backend](#page-8-22) is providing the right information

59 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

with the AUTOSAR schema.c*[\(RS\\_UCM\\_00036,](#page-23-0) [RS\\_UCM\\_00043\)](#page-24-3)*

version shall be transferred as both have the same name assigned.

detailed behaviours are out of scope for this specification document.

<span id="page-58-0"></span>**7.2.6 Adaptive Applications interacting with UCM Master**

*[00043\)](#page-24-3)*

*[00043\)](#page-24-3)*

<span id="page-58-1"></span>**7.2.6.1 OTA Client**

Management

and packages to the vehicle by identifying the vehicle, by for instance sending VIN to

[OTA Client](#page-8-24) uses the [UCM Master](#page-8-13) as a service provider via ara::com. Since transferring [Vehicle Packages](#page-8-14) and [Software Packages](#page-8-6) from [Backend](#page-8-22) to [UCM Mas](#page-8-13)[ter](#page-8-13) is [OTA Client](#page-8-24)'s responsibility, [OTA Client](#page-8-24) should be able to accommodate any proprietary communication protocol used between [OTA Client](#page-8-24) and [Backend](#page-8-22) and convert it into ara::com transport protocol. [OTA Client](#page-8-24) should support [UCM Master](#page-8-13) [Software Packages](#page-8-6) transfer or streaming as specified in chapter [7.2.5,](#page-57-1) it should

• Comply to the requirements of chapter [7.1.3](#page-32-0) in the context of package transfer

• [OTA Client](#page-8-24) should subscribe to [UCM Master](#page-8-13)'s [RequestedPackage](#page-98-0) field to

• [OTA Client](#page-8-24) should subscribe to [UCM Master](#page-8-13)'s [TransferState](#page-98-1) field to know

• [OTA Client](#page-8-24) should subscribe to [UCM Master](#page-8-13)'s [SafetyState](#page-98-2) field to eventu-

• [OTA Client](#page-8-24) could support multiple data transfers in parallel, as specified in

In addition, [OTA Client](#page-8-24) could support the ability to pause or resume the package transfer for the current campaign to prioritize the transfer of the packages from a different campaign. The ability of [OTA Client](#page-8-24) to pause or resume the package transfer might be helpful in the case there is a need to cancel an ongoing campaign at [kTrans-](#page-89-6)

Only one [UCM Master](#page-8-13) has to be used by [OTA Client](#page-8-24)s per network domain. As [UCM](#page-8-13) [Master](#page-8-13) is distributing [Software Packages](#page-8-6) and coordinating [UCM](#page-8-2) subordinates, [OTA](#page-8-24) [Client](#page-8-24)s in the same network domain have to make sure there are no already on-going campaigns when starting a new campaign with [TransferVehiclePackage](#page-102-1) method call by checking [UCM Master](#page-8-13)'s state with [TransferState](#page-98-1) field, in order to avoid any

<span id="page-59-0"></span>**[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-8-8) in vehicle** d[UCM Master](#page-8-13) shall provide a method [GetSwClusterInfo](#page-99-0) to return information

[UCM Master](#page-8-13) can aggregate [Software Cluster](#page-8-8) information from several [UCM](#page-8-2)s within a vehicle and returns the result to a [Backend](#page-8-22) which can compute if there is any new [Software Cluster](#page-8-8) available and decide to send to [UCM Master](#page-8-13) through [OTA](#page-8-24) [Client](#page-8-24) a [Vehicle Package](#page-8-14). It is up to [OTA Client](#page-8-24) to make sure the synchronisation of the versions of [Software Packages](#page-8-6) present in [Backend](#page-8-22) and [Software](#page-8-8) [Cluster](#page-8-8)s in the vehicles using [GetSwClusterInfo](#page-99-0) or [SwPackageInventory](#page-100-1) is recent enough before starting a campaign with [TransferVehiclePackage](#page-102-1) call.

60 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

ally make sure vehicle is in a safe state before transferring Packages

know what [Software Package](#page-8-6) is expected to be transferred

[ferring](#page-89-6) state to allow higher priority campaign to be performed.

interference and guarantee success of an update campaign.

of all [Software Cluster](#page-8-8) present in the vehicle.c*[\(RS\\_UCM\\_00033\)](#page-22-0)*

[Backend](#page-8-22).

then provide at least the following functionality:

what is campaign state

[\[SWS\\_UCM\\_00075\]](#page-34-7)

between [OTA Client](#page-8-24) and [UCM Master](#page-8-13).

Management

<span id="page-60-1"></span>**[SWS\_UCM\_01103] Inform [Backend](#page-8-22) of needed [Software Packages](#page-8-6) for an update** dOn [SwPackageInventory](#page-100-1) call, [UCM Master](#page-8-13) shall compare the supplied list of available [Software Packages](#page-8-6) in the [Backend](#page-8-22) for the vehicle to its own internal information of present [Software Cluster](#page-8-8)s in the vehicle and return the list of

The [OTA Client](#page-8-24) uses this returned [Software Packages](#page-8-6) list to request the selected packages to the [Backend](#page-8-22). As required by constraint [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-30-4), each [Software Cluster](#page-8-8) corresponds to one

<span id="page-60-2"></span>**[SWS\_UCM\_01119] Report information of [Software Packages](#page-8-6)** d[UCM Master](#page-8-13) shall provide a method [GetSwPackages](#page-100-2) to return the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of [Software](#page-8-6)

Vehicle driver interface could be required by legal constrains or communication cost consideration. To support mandatory safety and security critical updates, driver inter-

• Requesting transfer, processing or activation permission from vehicle driver

vehicle in order to proceed to next step into the update campaign

• Notifying vehicle driver of safety and security measures he has to apply to the

<span id="page-60-4"></span>**[SWS\_UCM\_01105] Interaction of [UCM Master](#page-8-13) with Vehicle Driver** d[UCM Master](#page-8-13) shall provide a method [DriverApproval](#page-105-0) in order to receive the confirmation of the

The Vehicle Driver Interface [Adaptive Application](#page-8-4) could adapt its notification content related to safety by subscribing to the UCM Master's [SafetyConditions](#page-104-0)

<span id="page-60-3"></span>**[SWS\_UCM\_01117]**{DRAFT} **UCM Master [SafetyState](#page-104-1) field** d[UCM Master](#page-8-13) shall provide to vehicle driver interface the [SafetyConditions](#page-104-0) field.c*[\(RS\\_UCM\\_00038,](#page-24-4)*

[UCM Master](#page-8-13) can notify vehicle driver with [SafetyState](#page-104-1) field if the vehicle safety is

<span id="page-60-5"></span>**[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval** dIn the case approval from driver is requested as configured in [VehiclePackage](#page-122-0), [UCM Master](#page-8-13) shall wait for [DriverApproval](#page-105-0) method with parameter [Approval](#page-105-1)=True before transitioning state from [kVehiclePackageTransferring](#page-88-4) to [kSoftwarePackage\\_-](#page-88-5) [Transferring](#page-88-5), [kSoftwarePackage\\_Transferring](#page-88-5) to [kProcessing](#page-88-6) or [kPro-](#page-88-6)

61 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

breached during the update, by for instance popping-up a message.

[Software Packages](#page-8-6) selected for update.c*[\(RS\\_UCM\\_00033\)](#page-22-0)*

[Software Package](#page-8-6) and share the same [shortName](#page-118-1).

[Packages](#page-8-6).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

<span id="page-60-0"></span>**7.2.6.2 Vehicle Driver Interface**

vehicle driver's approval.c*[\(RS\\_UCM\\_00038\)](#page-24-4)*

[cessing](#page-88-6) to [kActivating](#page-88-7).c*[\(RS\\_UCM\\_00038\)](#page-24-4)*

action can be used for:

field.

*[RS\\_UCM\\_00037\)](#page-23-1)*

Management

<span id="page-61-3"></span>**[SWS\_UCM\_CONSTR\_00003] Exclusive use of Vehicle Driver Interface** dSoftware Integrator shall ensure that only one [Adaptive Application](#page-8-4) is using the [UCM](#page-8-13)

For example, the integrator may restrict the access of Vehicle Driver Interface from [UCM Master](#page-8-13) by configuring the Identity and Access Management functional cluster

<span id="page-61-7"></span>**[SWS\_UCM\_01107]**{DRAFT} **[UCM Master](#page-8-13) provides progress information to Vehicle Driver** d[UCM Master](#page-8-13) shall provide to Vehicle Driver Interface [Adaptive Ap](#page-8-4)[plication](#page-8-4) methods [GetSwTransferProgress](#page-106-0) and [GetSwProcessProgress](#page-106-1) in order for [UCM Master](#page-8-13) to inform progress of respectively update campaign's transfer

<span id="page-61-6"></span>**[SWS\_UCM\_CONSTR\_00004] Unsupported safety by Vehicle driver interface** dIn the case [SafetyConditions](#page-104-0) field is not a supported safety Vehicle driver interface, it shall call the method [DriverApproval](#page-105-0) with parameter [SafetyStates](#page-107-3) including at

<span id="page-61-1"></span>**[SWS\_UCM\_01120] Provide [Software Packages](#page-8-6) general information** d[UCM](#page-8-13) [Master](#page-8-13) shall provide a method [GetSwPackageDescription](#page-106-2) to return the description of each [Software Packages](#page-8-6) that are part of current campaign and that are

<span id="page-61-2"></span>**[SWS\_UCM\_01135]**{DRAFT} **Get Software Clusters descriptions from a vehicle** dAt [GetSwClusterDescription](#page-105-2) method call via [VehicleDriverApplica](#page-104-2)[tion](#page-104-2) interface, [UCM Master](#page-8-13) shall return [Software Clusters](#page-8-8) descriptions aggregated from the [UCM](#page-8-2) Subordinates or Flashing Adapters.c*[\(RS\\_UCM\\_00033,](#page-22-0) [RS\\_-](#page-24-4)*

[Vehicle State Manager](#page-8-25) is collecting states from the several vehicle [ECU](#page-8-7)s and informs [UCM Master](#page-8-13) when the safety state computed based on the safety policy referred in the [Vehicle Package](#page-8-14) is changing. If the safety policy is not met, the [UCM](#page-8-13)

• Inform vehicle driver that the safety conditions are not met to continue the update

<span id="page-61-4"></span>**[SWS\_UCM\_01109]**{DRAFT} **[UCM Master](#page-8-13) provides a safety interface** d[UCM Mas](#page-8-13)[ter](#page-8-13) shall provide a field [SafetyConditions](#page-107-4) for which values are available in [Vehi-](#page-122-0)

<span id="page-61-5"></span>**[SWS\_UCM\_01110]**{DRAFT} **[UCM Master](#page-8-13) SafetyState method** d[UCM Master](#page-8-13) shall provide a method [SafetyState](#page-107-5) to get informed of vehicle state changes.c*[\(RS\\_-](#page-23-1)*

62 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Master](#page-8-13)'s Vehicle Driver Interface.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

least one [SafetyStates](#page-107-3)='NotSupported'.c*[\(RS\\_UCM\\_00037\)](#page-23-1)*

• postpone, pause or cancel the update until policy is met

contained in [Vehicle Package](#page-8-14).c*[\(RS\\_UCM\\_00033,](#page-22-0) [RS\\_UCM\\_00038\)](#page-24-4)*

accordingly.

*[UCM\\_00038\)](#page-24-4)*

*[UCM\\_00037\)](#page-23-1)*

and processing.c*[\(RS\\_UCM\\_00038\)](#page-24-4)*

<span id="page-61-0"></span>**7.2.6.3 Vehicle State Manager**

[Master](#page-8-13) can for instance decide to:

[clePackage](#page-122-0).c*[\(RS\\_UCM\\_00037\)](#page-23-1)*

Management

<span id="page-62-2"></span>**[SWS\_UCM\_CONSTR\_00005]**{DRAFT} **Safety state change** d[Vehicle State](#page-8-25) [Manager](#page-8-25) Adaptive Application shall call [SafetyState](#page-107-5) method provided by [UCM](#page-8-13) [Master](#page-8-13) when the safety state is changing.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

<span id="page-62-4"></span>**[SWS\_UCM\_CONSTR\_00009]**{DRAFT} **Safety condition change** d[Vehicle](#page-8-25) [State Manager](#page-8-25) Adaptive Application shall call [SafetyState](#page-107-5) method provided by [UCM Master](#page-8-13) when the field [SafetyConditions](#page-107-4) is changing.c*[\(RS\\_UCM\\_00035,](#page-22-1)*

<span id="page-62-5"></span>**[SWS\_UCM\_CONSTR\_00015]**{DRAFT} **Trigger on [kVehicleChecking](#page-88-8) state** dOn transition to [kVehicleChecking](#page-88-8) state, [Vehicle State Manager](#page-8-25) shall first perform checks to assess the post-activation state of the vehicle.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

[Vehicle State Manager](#page-8-25) could be responsible for performing post-activation checks, interfacing with an application performing such checks, confirming backend

<span id="page-62-1"></span>**[SWS\_UCM\_01272]**{DRAFT} **[VehicleCheck](#page-107-6) call not permitted** d[UCM Master](#page-8-13) shall return [ApplicationError](#page-8-16) [OperationNotPermitted](#page-109-3) if [VehicleCheck](#page-107-6) method is called in another [UCM Master](#page-8-13) state than [kVehicleChecking](#page-88-8).c*[\(RS\\_-](#page-22-1)*

<span id="page-62-3"></span>**[SWS\_UCM\_CONSTR\_00006]**{DRAFT} **Exclusive use of Vehicle State Manager** dSystem Integrator shall ensure that [Vehicle State Manager](#page-8-25) is the exclusive user

For example, the integrator may restrict the access to [Vehicle State Manager](#page-8-25) in

<span id="page-62-6"></span>**[SWS\_UCM\_CONSTR\_00007]**{DRAFT} **Unsupported safety conditions by Vehicle State Manager** dIn the case the requested [SafetyConditions](#page-107-4) field is not supported by [Vehicle State Manager](#page-8-25), it shall call [SafetyState](#page-107-5) method with parameter [SafetyStates](#page-107-3) including at least one [SafetyStates](#page-107-3)='NotSupported'.c*[\(RS\\_-](#page-23-1)*

<span id="page-62-7"></span>**[SWS\_UCM\_CONSTR\_00008]**{DRAFT} **Switching vehicle into update mode** d[Ve](#page-8-25)[hicle State Manager](#page-8-25) shall change vehicle's state and its [ECUs](#page-8-7) in the right update

This vehicle state change could be triggered based on UCM Master State Machine.

Flashing Adapter is an application that is used in the case [UCM Master](#page-8-13) is updating a [AUTOSAR Classic Platform](#page-8-3) or any platform that can be flashed using diagnostic. It contains OEM specific diagnostic sequences and communicates via ara::com with the [UCM Master](#page-8-13) and the [AUTOSAR Adaptive Platform](#page-8-1), and uses an implementation of diagnostic protocol data unit application programming interface ([D-PDU API](#page-8-26))

63 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

mode in order to avoid any timeout issues during update.c*[\(RS\\_UCM\\_00037\)](#page-23-1)*

to communicate with Classic ECUs over the Vehicle Bus.

configuring the Identity and Access Management functional cluster accordingly.

of the [SafetyState](#page-107-5) method.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

is still reachable and further updates are still possible.

*[RS\\_UCM\\_00037\)](#page-23-1)*

*[UCM\\_00035\)](#page-22-1)*

*[UCM\\_00037\)](#page-23-1)*

<span id="page-62-0"></span>**7.2.6.4 Flashing Adapter**

Management

The data transfer from Flashing Adapter to the target [ECU](#page-8-7) via diagnostic communication can be subject to interruptions if communication on a higher priority protocol occurs, e.g. OBD services. In that case the Flashing Adapter can use a project specific strategy to detect the interruption, retry the transfer from the beginning, and decide

<span id="page-63-0"></span>**[SWS\_UCM\_CONSTR\_00011]**{DRAFT} **Flashing Adapter provided interface** dFlashing Adapter shall provide the same ara::com service interface as [UCM](#page-8-2)

64 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

whether to notify or not the client about the transfer interruption.

([\[SWS\\_UCM\\_00131\]](#page-90-5)).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

Management

<span id="page-64-0"></span>**7.2.7 Non Adaptive Platform update**

protocol module implementations.

are optional.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

optional.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

optional.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

<span id="page-64-2"></span>**[SWS\_UCM\_01121]**{DRAFT} **Adaptive Platform interface provided for Flashing Adapter** dThe interface provided by the [AUTOSAR Adaptive Platform](#page-8-1) in order to update non AUTOSAR Platform should comply with ISO 22900-2:2017 ([D-PDU API](#page-8-26)) but as this standard's coverage is wide, it is allowed to implement a reduced API that is needed to update for instance a [AUTOSAR Classic Platform](#page-8-3).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

The implementation of the [D-PDU API](#page-8-26) is processing binary data from the Flashing Adapter and do all of the required session, transport and network layer handling to send and receive the data on the physical vehicle bus with respect to the underlying protocols. The reason of using ISO 22900-2:2017 is to ensure that the specific Flashing Adapter from any vehicle or tool manufacturer can operate on a common software interface and can easily exchange [MVCI](#page-8-27) (Modular Vehicle Communication Interface)

In the case the targeted ECU by an update does not have the capability to switch between current and new [Software Cluster](#page-8-8), the vehicle package campaign should foresee to download not only the new version but also the currently installed version of the Software Cluster to be updated in order to make possible a rollback from the new version to the old version of the [Software Cluster](#page-8-8). The location to store the current [Software Package](#page-8-6) could be the Flashing Adapter but ultimately it has to be

<span id="page-64-3"></span>**[SWS\_UCM\_01122]**{DRAFT} **Supported physical layers by [D-PDU API](#page-8-26) implementation** dISO\_11898\_2\_DWCAN (Dual Wire CAN), ISO\_11898\_3\_DWFTCAN (Dual Wire CAN Fault tolerant), SAE\_J2411\_SWCAN (Single Wire CAN) and IEEE\_802\_3(Ethernet) physical layers shall be supported if their respective physical vehicle bus is available inside the ECU, all other physical layers present in [D-PDU API](#page-8-26)

<span id="page-64-4"></span>**[SWS\_UCM\_01123]**{DRAFT} **Supported application layers by [D-PDU API](#page-8-26) implementation** dISO\_15765\_3 (Unified diagnostic services, UDS on CAN, ISO withdrawn UDS), ISO\_14229\_3 (Unified diagnostic services on CAN implementation, UDSon-CAN) and ISO\_14229\_5 (Unified diagnostic services on Internet Protocol implementation, UDSonIP) application layers shall be supported if their respective application layer is available inside the ECU, all other application layers present in [D-PDU API](#page-8-26) are

<span id="page-64-5"></span>**[SWS\_UCM\_01124]**{DRAFT} **Supported protocols by [D-PDU API](#page-8-26) implementation** dISO UDS on CAN with Application layer ISO\_15765\_3, ISO UDS on CAN with Application layer ISO\_14229\_3 (UDSonCAN) and ISO UDS on DoIP with Application layer ISO\_14229\_5 (UDSonIP) protocols shall be supported, all other protocols are

65 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

available to Flashing Adapter in order to flash it in case of a rollback.

<span id="page-64-1"></span>**7.2.7.1 D-PDU API implementation support**

Management

These protocols are present in 'Table B.2 - Standard protocol combination list' of ISO

Dynamic Link Libraries for Windows operating system are not required. The Windows installation process out of ISO 22900-2:2017(E) chapter 8.7.2 is not applicable to the

<span id="page-65-2"></span>**[SWS\_UCM\_01125]**{DRAFT} **Separation of [D-PDU API](#page-8-26)-Software with the [MVCI](#page-8-27) protocol module firmware** dA [D-PDU API](#page-8-26) implementation may be split at OSI-Layer 4 into a [D-PDU API](#page-8-26) implementation on OSI-Layer 5 (usually in the PC itself) and the

<span id="page-65-3"></span>**[SWS\_UCM\_01126]**{DRAFT} **Root description file ([RDF](#page-8-29))** dWithin an [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1), only one [D-PDU API](#page-8-26) implementation is required for [UCM](#page-8-2), therefore the [D-PDU API](#page-8-26) implementation may not use the [D-PDU API](#page-8-26) root descrip-

The only instance of the [D-PDU API](#page-8-26) within a [Software Cluster](#page-8-8) can be statically

<span id="page-65-4"></span>**[SWS\_UCM\_01127]**{DRAFT} **Module Description File ([MDF](#page-8-30))** dThe [D-PDU API](#page-8-26) implementation should not implement a protocol description file.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

<span id="page-65-5"></span>**[SWS\_UCM\_01128]**{DRAFT} **Symbolic names and IDs** dThe Flashing Adapter may operate the [D-PDU API](#page-8-26) without using symbolic names and IDs during runtime. If the use case excludes frequent changes to the [MDF](#page-8-30)s, simple Flashing Adapter may even hardcode (e.g. in a header file) all necessary IDs and operate the [D-PDU API](#page-8-26) without

<span id="page-65-6"></span>**[SWS\_UCM\_01129]**{DRAFT} **SAE J2534-1 and RP 1210a compatibility** d[D-PDU](#page-8-26) [API](#page-8-26) implementation may not be compatible to SAE J2534-1 and RP 1210a.c*[\(RS\\_-](#page-22-1)*

<span id="page-65-7"></span>**[SWS\_UCM\_01130]**{DRAFT} **ComPrimitives in RawMode** d[D-PDU API](#page-8-26) implemen-

PDULockResource() and PDUUnlockResource() are used to lock and unlock exclusive access to a ComLogicalLink in case of parallel usage of the [D-PDU API](#page-8-26) implementation by multiple applications on the same physical communication link. Flashing of

66 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

tation may not implement the IOCTL filter data structure.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

The supported protocol module types are fixed in the [UCM](#page-8-2) use case.

The Adaptive Platform does not need any migration path.

<span id="page-65-1"></span>**7.2.7.3 Not required D-PDU API functions**

[AUTOSAR Adaptive Platform](#page-8-1) which is using POSIX Operating System.

[VCI](#page-8-28)-Module on OSI-Layers 3 and 4 (usually the [VCI](#page-8-28) itself).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

22900-2:2017(E).

<span id="page-65-0"></span>**7.2.7.2 Not required D-PDU API concepts**

tion file (RDF).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

linked with the Flashing Adapter.

symbolic names.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

*[UCM\\_00035\)](#page-22-1)*

Management

a Classic ECU always requires some exclusive access and should be handled in the

<span id="page-66-0"></span>**[SWS\_UCM\_01131]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_RESET)** dThe parameter PDU\_IOCTL\_RESET may not be implemented in [D-PDU API](#page-8-26) implementation so the call of PDUIoCtl(PDU\_IOCTL\_RESET) shall return the error code

<span id="page-66-1"></span>**[SWS\_UCM\_01132]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl( PDU\_IOCTL\_STOP\_MSG\_FILTER)** dThe call of PDUIoCtl() with the parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER shall return the error code

The parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER are intended for the PassThru-Mode for comprimitives and therefore an implementation is not required for the Flashing Adapter.

<span id="page-66-2"></span>**[SWS\_UCM\_01133]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK)** dThe IOCTL command PDU\_IOCTL\_SEND\_BREAK shall return

The IOCTL command PDU\_IOCTL\_SEND\_BREAK is used to send a break signal on the ComLogicalLink. A break signal can only be sent on certain physical layers (e.g. SAE J1850 VPW physical links and UART physical links) which are not supported by

<span id="page-66-3"></span>**[SWS\_UCM\_01134]**{DRAFT} **Not used [D-PDU API](#page-8-26) function return codes** dThe return codes PDU\_ERR\_CABLE\_UNKNOWN, PDU\_ERR\_RSC\_LOCKED, PDU\_ERR\_RSC\_NOT\_LOCKED, PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE may not be implemented into the

There is no cable attached to the ECU and therefore no cable detection return code

Locking is not required for the Flashing Adapter, therefore PDU\_ERR\_RSC\_LOCKED

67 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

There is no separation of [D-PDU API](#page-8-26)-Software with the [MVCI](#page-8-27) protocol module firmware required in the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1), so PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

[D-PDU API](#page-8-26) of the [AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE return codes could not occur.

and PDU\_ERR\_RSC\_NOT\_LOCKED return code could not occur.

[AUTOSAR Adaptive Platform](#page-8-1) itself.

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

PDU\_ERR\_CABLE\_UNKNOWN could occur.

[UCM](#page-8-2).

Management

<span id="page-67-0"></span>**7.2.7.4 Classic platform update with UCM Master and diagnostic tool**

Adaptive AUTOSAR Machine

Vehicle State Manager

DoIP

UCM

UCM Master

UDS on DoIP

**Figure 7.7: Classic platform update with [UCM Master](#page-8-13) and diagnostic tool**

The Diagnostic Manager connects the Diagnostic tool to the Adaptive Platform. The diagnostic application is acting like an [OTA Client](#page-8-24) and uses the [UCM Master](#page-8-13) services

68 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Garage tester

Driver Interface

VCI Module 2 Ethernet

> Classic AUTOSAR

Flashing Adapter

ISO 22900-2 (D-PDU API)

UDS on CAN

VCI Module 1 CAN

> Classic AUTOSAR

to push [Vehicle Packages](#page-8-14) and [Software Packages](#page-8-6).

Updating Classic from diagnostic tester

Communication medium

Communication channel Ethernet or CAN/DoCAN Bus

Vehicle

Management

AUTOSAR AP R21-11

Classic AUTOSAR (ECU instance)

Non AUTOSAR

Concept paper yyyy-nn-dd 11

Diagnostic Application is acting like an OTA Client

Diagnostic application

> Diagnostic Manager

**TRANSFERRING**

transferData()

**VEHICLEPACKAGE\_TRANSFERRING** do / VehiclePackageReceiving

> Transfer finished

DriverApproval(True) /ApprovalRequired = False

All Packages processed successfully [All SoftwarePackageStates == kProcessed & Driver approval needed] /ApprovalRequired = True

transferData()

transferData()

**SOFTWAREPACKAGE\_TRANSFERRING** do / DistributeSoftwarePackages

transferExit() [not (InvalidPackageManifest | LackResources | FailedDependency) & (Driver approval not needed)]

> **PROCESSING** do / ProcessingSoftwarePackages

Update start

[(Start Proc. first SWP || A ll SWPs transferred) & (Driver approval not needed)]

transferExit() [InvalidPackageManifest | LackResources | FailedDependency | NonRecoverableFailure]

[UCM Master](#page-8-13) supports a mechanism to provide the state of an update campaign typically to [OTA Client](#page-8-24), Vehicle Driver Application and [Vehicle State](#page-8-25)

> cancelCampaign(), UCMMaster.deleteTransfer()

cancelCampaign() [InvalidPackageManifest]

All SWPs transferred [Driver Approval needed] /ApprovalRequired = True

Campaign start

transferVehiclePackage()

Campaign aborted

Campaign successful

[VehicleChecksSuccessful && All CurrentStatus==Idle]

**VEHICLE\_CHECKING** do / VehicleSanityCheck **UPDATING**

cancelCampaign(), NonRecoverableFailure

DriverApproval(True) /ApprovalRequired = False

<span id="page-68-1"></span>**Figure 7.8: Campaign State Machine (CampaignState field)**

69 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

All Packages processed successfully [All SoftwarePackageStates == kProcessed & Driver approval not needed]

<span id="page-68-0"></span>**7.2.8 Status reporting**

**IDLE**

**CANCELLING** do / Cancelling

[All CurrentStatus==Idle]

Campaign failed

**ACTIVATING**

All CurrentStatus == Activated

cancelCampaign(), VehicleChecksFailed

do / UCM.Activate()

cancelCampaign(), ActivationFailure

**SYNCING** do / ComputeUpdates

[SyncingDone]

[Manager](#page-8-25). stm UCMMaster State Machine

SwPackageInventory(), GetSwClusterInfo()

Initial

Management

AUTOSAR AP R21-11

transferExit() [Driver Approval needed] /ApprovalRequired = True

DriverApproval(True) [not (InvalidPackageManifest | LackResources | FailedDependency)] /ApprovalRequired = False

Campaign start

Campaign aborted

transferVehiclePackage()

Campaign Update start

Transfer finished

**TRANSFERRING**

**UPDATING**

Campaign failed

<span id="page-69-3"></span>**Figure 7.9: Campaign State Machine for OTA Client ([TransferState](#page-98-1) field)**

Diagrams [7.8](#page-68-1) and [7.9](#page-69-3) do not include behaviour after reset ([\[SWS\\_UCM\\_01205\]](#page-55-3) for

<span id="page-69-2"></span>**[SWS\_UCM\_01201] Sequential orchestration of campaigns** d[UCM Master](#page-8-13) shall or-

<span id="page-69-1"></span>**[SWS\_UCM\_01265] TransferState field** d[UCM Master](#page-8-13) shall provide the state of a campaign over the [TransferState](#page-98-1) field of the [UCM Master](#page-8-13)'s [VehiclePackageM-](#page-98-3)

<span id="page-69-0"></span>**[SWS\_UCM\_01203] CampaignState field** d[UCM Master](#page-8-13) shall provide the state of a campaign over the [CampaignState](#page-104-3) field of the [UCM Master](#page-8-13) [VehicleDriverAp](#page-104-2)[plication](#page-104-2) Service Interface.c*[\(RS\\_UCM\\_00042\)](#page-24-2)* There is an overview of the campaign state machine in Fig. [7.8](#page-68-1) detailing UCM Master campaign states and transitions.

70 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

chestrate at most a single campaign at any one time.c*[\(RS\\_UCM\\_00043\)](#page-24-3)*

[anagement](#page-98-3) service interface.c*[\(RS\\_UCM\\_00042\)](#page-24-2)*

successful

stm UCMMaster State Machine for OTA Client

**SYNCING** do / ComputeUpdates

**IDLE**

[SyncingDone]

**CANCELLING**

[All CurrentStatus==Idle]

do / Cancelling

more details)

Initial

SwPackageInventory(), GetSwClusterInfo()

Management

<span id="page-70-2"></span>**[SWS\_UCM\_01204] Initial state** d[UCM Master](#page-8-13) shall have [kIdle](#page-88-9) default state.c*[\(RS\\_-](#page-22-1)*

<span id="page-70-3"></span>**[SWS\_UCM\_01207] Trigger on [kSoftwarePackage\\_Transferring](#page-88-5) state** dOn transition to [kSoftwarePackage\\_Transferring](#page-88-5) state and if all UCM subordinates part of the campaign are in [kIdle](#page-84-12) state, [UCM Master](#page-8-13) shall start or resume transferring ([TransferStart](#page-96-0) and [TransferData](#page-95-0) as well as [TransferExit](#page-96-1) if no streaming required) the software packages to the UCM subordinates according to the campaign

<span id="page-70-4"></span>**[SWS\_UCM\_01209] Trigger on [kProcessing](#page-88-6) state** dOn transition to [kProcessing](#page-88-6) state, [UCM Master](#page-8-13) shall call [ProcessSwPackage](#page-94-0) method to UCM subordinates to start or resume processing the software packages ready for processing according to

<span id="page-70-1"></span>**[SWS\_UCM\_00210] Transferring of software packages on [kProcessing](#page-88-6) state** dIf [UCM Master](#page-8-13) is in [kProcessing](#page-88-6) state, [UCM Master](#page-8-13) shall transfer [Software](#page-8-6) [Packages](#page-8-6) to the UCM subordinates according to the campaign orchestration.c*[\(RS\\_-](#page-22-1)*

<span id="page-70-5"></span>**[SWS\_UCM\_01212] Trigger on [kActivating](#page-88-7) state** dOn transition to [kActivating](#page-88-7) state, [UCM Master](#page-8-13) shall ask [UCM](#page-8-2) subordinates to activate the software with [Activate](#page-91-0) method call according to the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_-](#page-24-3)*

<span id="page-70-6"></span>**[SWS\_UCM\_01214]**{DRAFT} **Final action on [kVehicleChecking](#page-88-8) state** dIf [UCM](#page-8-13) [Master](#page-8-13) is in [kVehicleChecking](#page-88-8) state and receives the method [VehicleCheck](#page-107-6) call with parameter [VehicleCheckResolution](#page-107-7)=True, [UCM Master](#page-8-13) shall secondly commit ([Finish](#page-92-1)) the software on all [UCM](#page-8-2) subordinates part of the campaign.c*[\(RS\\_-](#page-22-1)*

<span id="page-70-7"></span>**[SWS\_UCM\_01215]**{DRAFT} **Trigger on [kCancelling](#page-88-10) state** dOn transition to [kCancelling](#page-88-10) state, [UCM Master](#page-8-13) shall first rollback ([Rollback](#page-95-2)) the software on all

<span id="page-70-8"></span>**[SWS\_UCM\_01216]**{DRAFT} **Final action on [kCancelling](#page-88-10) state** dIf [UCM Master](#page-8-13) is in [kCancelling](#page-88-10) state and the rollback of software on all [UCM](#page-8-2) subordinates is successful (successful [Rollback](#page-95-2) and transition from [kRollingBack](#page-84-14) to [kRolledBack](#page-84-17)), [UCM Master](#page-8-13) shall secondly commit ([Finish](#page-92-1)) the software on all UCM subordinates

<span id="page-70-9"></span>**[SWS\_UCM\_01217] Monitoring of UCM subordinates** d[UCM Master](#page-8-13) shall subscribe to the [CurrentStatus](#page-91-3) field, in order to follow the current campaign from the

71 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

orchestration.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00043\)](#page-24-3)*

*[UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00043\)](#page-24-3)*

the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00043\)](#page-24-3)*

[UCM](#page-8-2) subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

state of the UCM Subordinates.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

<span id="page-70-0"></span>**7.2.8.1 States**

*[UCM\\_00035\)](#page-22-1)*

*[00043\)](#page-24-3)*

*[UCM\\_00035\)](#page-22-1)*

Management

<span id="page-71-1"></span>**[SWS\_UCM\_01218] Transition from [kIdle](#page-88-9) state to [kSyncing](#page-88-11) state** dIf [UCM Mas](#page-8-13)[ter](#page-8-13) is in [kIdle](#page-88-9) state, [UCM Master](#page-8-13) shall enter the [kSyncing](#page-88-11) state on a request to [GetSwClusterInfo](#page-99-0) or [SwPackageInventory](#page-100-1).c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_-](#page-22-0)*

<span id="page-71-2"></span>**[SWS\_UCM\_01219] Transition from [kSyncing](#page-88-11) state to [kIdle](#page-88-9) state** dIf [UCM Mas](#page-8-13)[ter](#page-8-13) is in [kSyncing](#page-88-11) state, [UCM Master](#page-8-13) shall enter the [kIdle](#page-88-9) state on completion of

<span id="page-71-3"></span>**[SWS\_UCM\_01220] Transition from [kIdle](#page-88-9) state to [kVehiclePackageTrans](#page-88-4)[ferring](#page-88-4) state** dIf [UCM Master](#page-8-13) is in [kIdle](#page-88-9) state, [UCM Master](#page-8-13) shall enter the [kVe](#page-88-4)[hiclePackageTransferring](#page-88-4) state on successful completion of [TransferVehi-](#page-102-1)

<span id="page-71-4"></span>**[SWS\_UCM\_01221]**{DRAFT} **Transition from [kVehiclePackageTransferring](#page-88-4) state to [kIdle](#page-88-9) state** dIf [UCM Master](#page-8-13) is in [kVehiclePackageTransferring](#page-88-4) state, [UCM Master](#page-8-13) shall enter the [kIdle](#page-88-9) state on unsuccessful completion of [Transfer-](#page-101-0)[Exit](#page-101-0) ([Vehicle Package](#page-8-14)) or successful completion of [DeleteTransfer](#page-99-1) ([Vehicle](#page-8-14) [Package](#page-8-14)) or non recoverable error of [TransferData](#page-100-0).c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_-](#page-24-0)*

<span id="page-71-5"></span>**[SWS\_UCM\_01222] Transition from [kVehiclePackageTransferring](#page-88-4) state to [kSoftwarePackage\\_Transferring](#page-88-5) state** dIf [UCM Master](#page-8-13) is in [kVehiclePack](#page-88-4)[ageTransferring](#page-88-4) state, [UCM Master](#page-8-13) shall enter the [kSoftwarePackage\\_-](#page-88-5) [Transferring](#page-88-5) state on successful completion of [TransferExit](#page-101-0) ([Vehicle Pack-](#page-8-14)

<span id="page-71-6"></span>**[SWS\_UCM\_01227] Transition from [kSoftwarePackage\\_Transferring](#page-88-5) state to [kIdle](#page-88-9) state** dIf [UCM Master](#page-8-13) is in [kSoftwarePackage\\_Transferring](#page-88-5) state, [UCM](#page-8-13) [Master](#page-8-13) shall enter the [kIdle](#page-88-9) state on successful cancellation request ([CancelCam](#page-98-4)[paign](#page-98-4)) or if there is a non recoverable transfer failure from one of the [UCM](#page-8-2) subordi-

<span id="page-71-7"></span>**[SWS\_UCM\_01228] Transition from [kSoftwarePackage\\_Transferring](#page-88-5) state to [kProcessing](#page-88-6) state** dWhen [UCM Master](#page-8-13) is in [kSoftwarePackage\\_Transfer](#page-88-5)[ring](#page-88-5) state, if all [Software Packages](#page-8-6) are ready for processing, all Software Packages from all [UCM](#page-8-2) subordinates are at state [kTransferred](#page-80-6)) or at least one [Software](#page-8-6) [Package](#page-8-6) started being processed by [ProcessSwPackage](#page-94-0) call to one [UCM](#page-8-2) subordinate according to the campaign orchestration, [UCM Master](#page-8-13) shall enter the [kPro](#page-88-6)[cessing](#page-88-6) state.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037,](#page-23-1) [RS\\_UCM\\_00038,](#page-24-4) [RS\\_UCM\\_-](#page-24-3)*

<span id="page-71-8"></span>**[SWS\_UCM\_01229]**{DRAFT} **SafetyConditions while processing stream** dIn the case there is transition from [kSoftwarePackage\\_Transferring](#page-88-5) state to [kPro](#page-88-6)[cessing](#page-88-6) state, the SafetyConditions for [kProcessing](#page-88-6) state shall apply even though there are [Software Packages](#page-8-6) transferring.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

72 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[GetSwClusterInfo](#page-99-0) or [SwPackageInventory](#page-100-1).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

[age](#page-8-14)).c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037,](#page-23-1) [RS\\_UCM\\_00038\)](#page-24-4)*

<span id="page-71-0"></span>**7.2.8.2 States Transitions**

[clePackage](#page-102-1).c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

nates.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

*[00033\)](#page-22-0)*

*[00039\)](#page-24-0)*

*[00043\)](#page-24-3)*

Management

It is integrator's responsibility to make sure in this use case that safety conditions for

<span id="page-72-0"></span>**[SWS\_UCM\_01234]**{DRAFT} **Transition from [kProcessing](#page-88-6) state to [kActivat](#page-88-7)[ing](#page-88-7) state** dIf [UCM Master](#page-8-13) is in [kProcessing](#page-88-6) state and all software packages of the campaign have been successfully (successful [ProcessSwPackage](#page-94-0)) processed and all UCM subordinates part to the campaign are in the [kReady](#page-84-10) state, [UCM Master](#page-8-13) shall enter the [kActivating](#page-88-7) state.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037,](#page-23-1) [RS\\_UCM\\_-](#page-24-4)*

<span id="page-72-1"></span>**[SWS\_UCM\_01236]**{DRAFT} **Transition from [kProcessing](#page-88-6) state to [kCan](#page-88-10)[celling](#page-88-10) state** dIf [UCM Master](#page-8-13) is in [kProcessing](#page-88-6) state, [UCM Master](#page-8-13) shall enter the [kCancelling](#page-88-10) state on successful cancellation request ([CancelCampaign](#page-98-4)) or in case of non recoverable processing failure of one of the [UCM](#page-8-2) subordinates.c*[\(RS\\_-](#page-22-1)*

<span id="page-72-2"></span>**[SWS\_UCM\_01239]**{DRAFT} **Transition from [kActivating](#page-88-7) state to [kCan](#page-88-10)[celling](#page-88-10) state** dIf [UCM Master](#page-8-13) is in [kActivating](#page-88-7) state, [UCM Master](#page-8-13) shall enter the [kCancelling](#page-88-10) state if any UCM subordinates part of the campaign unsuccessfully (unsuccessful [Activate](#page-91-0) and transition from [kVerifying](#page-84-15) to [kRollingBack](#page-84-14))

<span id="page-72-3"></span>**[SWS\_UCM\_01240] Transition from [kActivating](#page-88-7) state to kVehicleChecking state** dIf [UCM Master](#page-8-13) is in [kActivating](#page-88-7) state, [UCM Master](#page-8-13) shall enter the [kVehi](#page-88-8)[cleChecking](#page-88-8) state if all UCM subordinates part of the campaign successfully (successful [Activate](#page-91-0) and transition from [kVerifying](#page-84-15) to [kActivated](#page-84-13)) completed acti-

<span id="page-72-4"></span>**[SWS\_UCM\_01241]**{DRAFT} **Transition from [kVehicleChecking](#page-88-8) state to [kCan](#page-88-10)[celling](#page-88-10) state** dIf [UCM Master](#page-8-13) is in [kVehicleChecking](#page-88-8) state and receives the method [VehicleCheck](#page-107-6) call with parameter [VehicleCheckResolution](#page-107-7)=False, [UCM](#page-8-13)

<span id="page-72-5"></span>**[SWS\_UCM\_01242] Transition from [kVehicleChecking](#page-88-8) state to [kIdle](#page-88-9) state** dIf [UCM Master](#page-8-13) is in [kVehicleChecking](#page-88-8) state and all UCM subordinates part of the campaign transitioned from [kCleaningUp](#page-84-16) to [kIdle](#page-84-12), [UCM Master](#page-8-13) shall enter the

<span id="page-72-6"></span>**[SWS\_UCM\_01243] Transition from [kCancelling](#page-88-10) state to [kIdle](#page-88-9) state** dIf [UCM](#page-8-13) [Master](#page-8-13) is in [kCancelling](#page-88-10) state and all UCM subordinates part of the campaign transitioned from [kCleaningUp](#page-84-16) to [kIdle](#page-84-12), [UCM Master](#page-8-13) shall enter the [kIdle](#page-88-9) state.c

<span id="page-72-7"></span>**[SWS\_UCM\_01246]**{DRAFT} **Unreachable UCM during update campaign** dIn case a [UCM](#page-8-2) is not reachable by [UCM Master](#page-8-13) during an update campaign (from [kTrans](#page-89-6)[ferring](#page-89-6) or [kUpdating](#page-89-7)), [UCM Master](#page-8-13) shall cancel and go back to [kIdle](#page-88-9).c*[\(RS\\_-](#page-22-1)*

73 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Processing will also cover safety approach of transferring.

*[00038\)](#page-24-4)*

*[UCM\\_00035\)](#page-22-1)*

completed activation.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

vation.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

[kIdle](#page-88-9) state.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

*[UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

*[\(RS\\_UCM\\_00035\)](#page-22-1)*

[Master](#page-8-13) shall enter the [kCancelling](#page-88-10) state.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

Management

[CancelCampaign](#page-98-4) method could be used at garage to unlock a blocked update. Details on action by [UCM Master](#page-8-13), like cleaning up the several [UCM](#page-8-2)s, changing [AUTOSAR](#page-8-1)

In case an update campaign was cancelled, a new update campaign could use again the already transferred [Software Packages](#page-8-6). [UCM Master](#page-8-13) could list transferred

<span id="page-73-6"></span>**[SWS\_UCM\_01244]**{DRAFT} **Cancellation of an update campaign shall be possible** d[UCM Master](#page-8-13) shall provide method [CancelCampaign](#page-98-4) to any of its client to cancel from [kTransferring](#page-89-6) or [kUpdating](#page-89-7) states (from [TransferState](#page-98-1) field).c

<span id="page-73-7"></span>**[SWS\_UCM\_01270]**{DRAFT} **New campaign disabling** d[UCM Master](#page-8-13) shall remain in [kIdle](#page-88-9) when a [CancelCampaign](#page-98-4) method has been called with [DisableCampaign](#page-98-5)

<span id="page-73-8"></span>**[SWS\_UCM\_01271]**{DRAFT} **New campaign enabling** d[UCM Master](#page-8-13) shall provide a method [AllowCampaign](#page-98-6) to any of its client to reallow new campaign after a [CancelCampaign](#page-98-4) method was called with [DisableCampaign](#page-98-5) parameter set.c*[\(RS\\_-](#page-22-1)*

<span id="page-73-2"></span>**[SWS\_UCM\_01273]**{DRAFT} **[CancelCampaign](#page-98-4) [CancelFailed](#page-109-26) error** d[Cancel-](#page-98-4)[Campaign](#page-98-4) shall raise the error [ApplicationError](#page-8-16) [CancelFailed](#page-109-26) in case can-

<span id="page-73-3"></span>**[SWS\_UCM\_01274]**{DRAFT} **[CancelCampaign](#page-98-4) [OperationNotPermitted](#page-109-3) error** d[CancelCampaign](#page-98-4) shall raise the error [ApplicationError](#page-8-16) [OperationNotPer](#page-109-3)[mitted](#page-109-3) in case the [UCM Master](#page-8-13) states are at [kIdle](#page-88-12), kSyncing or [kCancelling](#page-89-8).c

After campaign is finished (finish method has been sent to all [UCM](#page-8-2) subordinates), [UCM Master](#page-8-13) should report to [Backend](#page-8-22) server status of the vehicle, with for instance

<span id="page-73-4"></span>**[SWS\_UCM\_01247] Method to read History Report** d[UCM Master](#page-8-13) shall provide a method [GetCampaignHistory](#page-99-2) to retrieve all actions that have been performed by [UCM Master](#page-8-13) when exiting state [kUpdating](#page-89-7) from a specific time window.c*[\(RS\\_UCM\\_-](#page-22-2)*

<span id="page-73-5"></span>**[SWS\_UCM\_01248] Content of History Report** d[UCM Master](#page-8-13) shall save activation time and activation result of processed [Vehicle Packages](#page-8-14) in the history.c*[\(RS\\_-](#page-22-2)*

74 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

updated information of [Software Clusters](#page-8-8) present in vehicle.

[Software Packages](#page-8-6) by calling the [UCM](#page-8-2) subordinates with [GetSwPackages](#page-93-0).

[Adaptive Platform](#page-8-1) states, etc. are implementation specific.

<span id="page-73-0"></span>**7.2.9 Campaign cancelling**

*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00037\)](#page-23-1)*

parameter set.c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

celling of a campaign fails.c*[\(RS\\_UCM\\_00020\)](#page-19-1)*

*[UCM\\_00035\)](#page-22-1)*

*[\(RS\\_UCM\\_00020\)](#page-19-1)*

*[00034\)](#page-22-2)*

*[UCM\\_00034\)](#page-22-2)*

<span id="page-73-1"></span>**7.2.10 Campaign Reporting**

Management

<span id="page-74-1"></span>**[SWS\_UCM\_01266]**{DRAFT} **Subordinate Not Available On The Network** d[UCM](#page-8-13) [Master](#page-8-13) shall record persistently the error SubordinateNotAvailableOnTheNetwork in case one of the UCM subordinate involved in the current campaign stops offering its service interface and later report it with [GetCampaignHistory](#page-99-2).c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

<span id="page-74-2"></span>**[SWS\_UCM\_01267]**{DRAFT} **Vehicle State Manager Communication Error** d[UCM](#page-8-13) [Master](#page-8-13) shall record persistently the error VehicleStateManagerCommunicationError in case the communication with Vehicle State Manager is not possible and later report

<span id="page-74-3"></span>**[SWS\_UCM\_01268]**{DRAFT} **Vehicle Driver Interface Communication Error** d[UCM](#page-8-13) [Master](#page-8-13) shall record persistently the error VehicleDriverInterfaceCommunicationError in case the communication with Vehicle Driver Interface is no longer possible and later

<span id="page-74-4"></span>**[SWS\_UCM\_01269]**{DRAFT} **Campaign cancellation history** dIf [CancelCampaign](#page-98-4) method is called, [UCM Master](#page-8-13) shall record persistently this event to later report it with

it with [GetCampaignHistory](#page-99-2).c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

[GetCampaignHistory](#page-99-2).c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

<span id="page-74-0"></span>**7.2.11 Content of Vehicle Package**

Software Package A Signed container

SoftwareCluster A

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

report it with [GetCampaignHistory](#page-99-2).c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

Vehicle Package

contains only one [Vehicle Package](#page-8-14) [Manifest](#page-8-15).

Signed container

Software Package **manifest** A

Software Package **manifest** B

OEM authentication tag

Vehicle Package manifest

**Figure 7.10: Vehicle package overview**

A [Vehicle Package](#page-8-14) is typically assembled by an OEM [Backend](#page-8-22). A [Vehicle](#page-8-14) [Package](#page-8-14) has to be modelled as a so-called [VehiclePackage](#page-122-0) which describes the content of the [Vehicle Package](#page-8-14). It contains a collection of [Software Pack](#page-8-6)[age](#page-8-6) [Manifest](#page-8-15)s extracted from [Backend](#page-8-22) packages stored in the [Backend](#page-8-22) database. These [Software Package](#page-8-6)s have to be modelled as a so-called [SoftwarePack](#page-120-0)[age](#page-120-0) which describes the content of the [Software Package](#page-8-6). A [Vehicle Package](#page-8-14)

It is possible that within an update campaign, several [Machine](#page-8-5) or [ECU](#page-8-7)s need to be updated/installed/removed by groups. Some [Software Clusters](#page-8-8) could require reboot of [Machine](#page-8-5) or [ECU](#page-8-7), some just a restart of [Adaptive Application](#page-8-4) or nothing

75 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

Software Package B Signed container

SoftwareCluster B

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

(waiting passively for next reboot) to get activated. To optimize a campaign or fulfil dependencies, it could be required to activate [Software Clusters](#page-8-8) one after the other or several at once. To support all possible campaigns, the [Vehicle Pack](#page-8-14)[age](#page-8-14) includes a model describing this coordination. It also contains a way to identify the several involved [UCM](#page-8-2)s for packages distribution within the vehicle and potentially

You can find below for information purpose a description of the information that must

• Repository: uri, repository or diagnostic address, for history, tracking and security

• Vehicle Driver notifications: it might be needed to ask vehicle driver if [UCM Mas](#page-8-13)[ter](#page-8-13) can start transferring [Software Packages](#page-8-6), processing it and activating it

• Safety policy: safety policy index to be used as argument to subscribe a field to vehicle safety manager. With this field, [UCM Master](#page-8-13) will be informed at any time

• Campaign orchestration: You can refer to [\[9\]](#page-10-11) for more details. This campaign model allows to group activation of several [UCM](#page-8-2)s and group [Software Pack-](#page-8-6)

<span id="page-75-3"></span>**[SWS\_UCM\_01301]**{DRAFT} **[Vehicle Package](#page-8-14) authentication** d[Vehicle](#page-8-14) [Package](#page-8-14) shall be authenticated by [UCM Master](#page-8-13) before any transfer of [Software](#page-8-6)

<span id="page-75-4"></span>**[SWS\_UCM\_01302]**{DRAFT} **[Vehicle Package](#page-8-14) authentication failure** dIn case [Vehicle Package](#page-8-14) authentication fails at [TransferExit](#page-101-0) call, [UCM Master](#page-8-13) shall raise the [ApplicationError](#page-8-16) [AuthenticationFailed](#page-108-7).c*[\(RS\\_UCM\\_00039,](#page-24-0) [RS\\_-](#page-24-3)*

<span id="page-75-1"></span>**[SWS\_UCM\_01303]**{DRAFT} **Dependencies between [Software Packages](#page-8-6)** d[UCM](#page-8-13) [Master](#page-8-13) shall check dependencies based on [Vehicle Package](#page-8-14) [Manifest](#page-8-15)s and [Software Packages](#page-8-6) [Manifest](#page-8-15)s before an transfer of [Software Packages](#page-8-6).c

<span id="page-75-2"></span>**[SWS\_UCM\_01305]**{DRAFT} **[Vehicle Package](#page-8-14) format** d[Vehicle Package](#page-8-14) shall contain [Vehicle Package](#page-8-14) manifest and [Software Packages](#page-8-6) manifests of ARXML

<span id="page-75-0"></span>**[SWS\_UCM\_01306]**{DRAFT} **[TransferExit](#page-101-0) Invalid package manifest** d[Trans](#page-101-0)[ferExit](#page-101-0) shall raise the error [ApplicationError](#page-8-16)[InvalidPackageManifest](#page-109-0)

76 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

but also inform him of the necessary safety requirements if applicable.

overwriting default [UCM Master](#page-8-13) for this specific campaign.

be contained in Vehicle Package manifest:

• Vehicle description: vehicle description

of campaign if vehicle safety is met or not.

[ages](#page-8-6) processing and transferring.

*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00043\)](#page-24-3)*

format.c*[\(RS\\_UCM\\_00035,](#page-22-1) [RS\\_UCM\\_00043\)](#page-24-3)*

upon receive of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-17-1)*

[Packages](#page-8-6).c*[\(RS\\_UCM\\_00039,](#page-24-0) [RS\\_UCM\\_00043\)](#page-24-3)*

• [UCM Master](#page-8-13) identifiers list: defines backup [UCM Master](#page-8-13)s

purposes

*[UCM\\_00043\)](#page-24-3)*

Management

<span id="page-76-0"></span>**7.2.12 Vehicle update security and confidentiality**

use private or confidential information.

fore should be protected for confidentiality.

*[\(RS\\_UCM\\_00033\)](#page-22-0)*

The methods [GetSwClusterInfo](#page-99-0), [SwPackageInventory](#page-100-1) and [GetHistory](#page-92-2) could

<span id="page-76-1"></span>**[SWS\_UCM\_CONSTR\_00013]**{DRAFT} **Confidential information protection** dThe [VehiclePackageManagement](#page-98-3) and [VehicleDriverApplication](#page-104-2) interfaces shall only be called over secure communication channel providing confidentiality protection.c

The [GetSwClusterInfo](#page-99-0), [SwPackageInventory](#page-100-1), [GetCampaignHistory](#page-99-2), [GetSwClusterChangeInfo](#page-92-0), [GetHistory](#page-92-2), [GetSwClusterDescription](#page-93-4) and [GetSwPackages](#page-100-2) methods are using data that could identify vehicle user and there-

77 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-77-0"></span>**8 API specification**

There are no APIs defined in this release.

78 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-78-0"></span>**9 Service Interfaces**

This chapter lists all types provided by the [UCM](#page-8-2).

*Description* UCM Module Instantiation Identifier.

*Description* Represents a handle identifier used to reference a particular transfer request.

*Description* SoftwareCluster or SoftwarePackage shortName attribute inherited from referrable meta

79 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-78-1"></span>**9.1 Type definitions**

<span id="page-78-2"></span>**9.1.1 UCMIdentifierType**

<span id="page-78-7"></span>**[SWS\_UCM\_00173]**{DRAFT} d

*Kind* STRING *Derived from* -

<span id="page-78-6"></span>**[SWS\_UCM\_00031]**{DRAFT} d

<span id="page-78-9"></span>*Name* TransferIdType *Kind* ARRAY *Array size* 16 *Subelements* uint8\_t

c*[\(RS\\_UCM\\_00019,](#page-19-0) [RS\\_UCM\\_00025\)](#page-20-1)*

<span id="page-78-5"></span>**[SWS\_UCM\_00071]**{DRAFT} d

*Name* SwNameType *Kind* STRING *Derived from* -

<span id="page-78-8"></span>Class.

c*[\(RS\\_UCM\\_00036\)](#page-23-0)*

<span id="page-78-3"></span>**9.1.2 TransferIdType**

*Derived from* -

<span id="page-78-4"></span>**9.1.3 SwNameType**

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

<span id="page-78-10"></span>*Name* UCMIdentifierType

Management

<span id="page-79-0"></span>**9.1.4 SwNameVectorType**

<span id="page-79-4"></span>**[SWS\_UCM\_00174]**{DRAFT} d

*Kind* VECTOR *Subelements* [SwNameType](#page-78-8)

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

*Name* SwNameVectorType

<span id="page-79-1"></span>**9.1.5 StrongRevisionLabelString**

<span id="page-79-8"></span>*Name* StrongRevisionLabelString

<span id="page-79-5"></span>**[SWS\_UCM\_00175]**{DRAFT} d

*Kind* STRING *Derived from* -

<span id="page-79-2"></span>**9.1.6 SwNameVersionType**

<span id="page-79-6"></span>**[SWS\_UCM\_00176]**{DRAFT} d

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

*Name* SwNameVersionType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-78-8)

<span id="page-79-3"></span>**9.1.7 SwNameVersionVectorType**

<span id="page-79-7"></span>**[SWS\_UCM\_00177]**{DRAFT} d

*Description* Represents a dynamic size array of Software Cluster names.

*Description* Primitive type representing SoftwareCluster (SoftwarePackage) version.

<span id="page-79-9"></span>Version [StrongRevisionLabelString](#page-79-8)

*Description* Represents the information of a Software Package (Software Cluster) name and version.

80 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

*Name* SwNameVersionVectorType

*Description* Represents a dynamic size array of Software Name and Version

*Subelements* [SwNameVersionType](#page-79-9)

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

<span id="page-80-0"></span>**9.1.8 ByteVectorType**

*Derived from* -

<span id="page-80-1"></span>**9.1.9 SwPackageStateType**

<span id="page-80-3"></span>**[SWS\_UCM\_00038]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-80-2"></span>**9.1.10 SwPackageInfoType**

<span id="page-80-4"></span>**[SWS\_UCM\_00039]**{DRAFT} d

<span id="page-80-10"></span>*Name* SwPackageStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

<span id="page-80-8"></span>kProcessingStream 0x04 Software package is being processed from a stream.

<span id="page-80-9"></span>kProcessed 0x03 Software package processing finished.

<span id="page-80-7"></span><span id="page-80-6"></span>kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011,](#page-17-0) [RS\\_-](#page-17-1)*

81 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

c*[\(RS\\_UCM\\_00025\)](#page-20-1)*

*[UCM\\_00012\)](#page-17-1)*

<span id="page-80-5"></span>**[SWS\_UCM\_00032]**{DRAFT} d

<span id="page-80-11"></span>*Name* ByteVectorType *Kind* VECTOR *Subelements* uint8\_t

*Description* Byte vector representing raw data.

<span id="page-80-12"></span>Management

*Name* SwPackageInfoType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-78-8)

*Derived from* -

<span id="page-81-0"></span>**9.1.11 SwPackageInfoVectorType**

*Name* SwPackageInfoVectorType

*Subelements* [SwPackageInfoType](#page-81-4)

<span id="page-81-2"></span>**[SWS\_UCM\_00040]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*[UCM\\_00012\)](#page-17-1)*

*[UCM\\_00012\)](#page-17-1)*

<span id="page-81-1"></span>**9.1.12 SwDescType**

<span id="page-81-3"></span>**[SWS\_UCM\_00186]**{DRAFT} d

*Derived from* -

*Name* SwDescType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-78-8)

<span id="page-81-4"></span>Version [StrongRevisionLabelString](#page-79-8)

ConsecutiveBytesReceived uint64\_t ConsecutiveBlocksReceived uint64\_t

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011,](#page-17-0) [RS\\_-](#page-17-1)*

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011,](#page-17-0) [RS\\_-](#page-17-1)*

<span id="page-81-5"></span>Version [StrongRevisionLabelString](#page-79-8)

*Description* Contains general information related to SoftwareCluster that can be used by Vehicle

82 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Driver Application or Human Interface.

TypeApproval string License string ReleaseNotes string Size uint64\_t

TransferID [TransferIdType](#page-78-9)

<span id="page-81-6"></span>State [SwPackageStateType](#page-80-10)

*Description* Represents the information of a Software Package.

*Description* Represents a dynamic size array of Software Packages

Management

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00011\)](#page-17-0)*

<span id="page-82-7"></span>*Name* SwDescVectorType

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00011\)](#page-17-0)*

*Name* SwPackageDescType *Kind* STRUCTURE *Subelements* SwDesc [SwDescType](#page-81-5)

<span id="page-82-2"></span>**9.1.15 SwPackageDescVectorType**

*Name* SwPackageDescVectorType

*Subelements* [SwPackageDescType](#page-82-6)

<span id="page-82-5"></span>**[SWS\_UCM\_00269]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00033\)](#page-22-0)*

*Description* Represents a dynamic size array of SoftwareCluster description

<span id="page-82-6"></span>PackageAction [ActionType](#page-84-18)

*Description* Contains general information related to SoftwarePackage that can be used by Human

83 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Duration uint32\_t

*Description* Represents a dynamic size array of SwPackageDescType.

<span id="page-82-8"></span>Interface.

<span id="page-82-0"></span>**9.1.13 SwDescVectorType**

<span id="page-82-3"></span>**[SWS\_UCM\_00187]**{DRAFT} d

*Kind* VECTOR *Subelements* [SwDescType](#page-81-5)

<span id="page-82-1"></span>**9.1.14 SwPackageDescType**

<span id="page-82-4"></span>**[SWS\_UCM\_00268]**{DRAFT} d

*Derived from* -

c*[\(RS\\_UCM\\_00033\)](#page-22-0)*

*Derived from* -

Management

<span id="page-83-0"></span>**9.1.16 SwClusterStateType**

<span id="page-83-3"></span>**[SWS\_UCM\_00077]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-83-1"></span>**9.1.17 SwClusterInfoType**

*Derived from* -

<span id="page-83-4"></span>**[SWS\_UCM\_00078]**{DRAFT} d

*Name* SwClusterInfoType *Kind* STRUCTURE *Subelements* Name [SwNameType](#page-78-8)

<span id="page-83-2"></span>**9.1.18 SwClusterInfoVectorType**

*Name* SwClusterInfoVectorType

*Subelements* [SwClusterInfoType](#page-83-11)

<span id="page-83-5"></span>**[SWS\_UCM\_00079]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*[UCM\\_00012\)](#page-17-1)*

*[UCM\\_00012\)](#page-17-1)*

*[UCM\\_00012\)](#page-17-1)*

*Name* SwClusterStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

<span id="page-83-7"></span>kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011,](#page-17-0) [RS\\_-](#page-17-1)*

<span id="page-83-9"></span><span id="page-83-8"></span><span id="page-83-6"></span>kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdated 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that has been removed.

<span id="page-83-11"></span>Version [StrongRevisionLabelString](#page-79-8)

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011,](#page-17-0) [RS\\_-](#page-17-1)*

c*[\(RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_UCM\\_00011,](#page-17-0) [RS\\_-](#page-17-1)*

84 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-83-12"></span>State [SwClusterStateType](#page-83-10)

*Description* Represents the information of a SoftwareCluster.

*Description* Represents a dynamic size array of SoftwareClusters

<span id="page-83-10"></span>and installation has finished.

Management

<span id="page-84-0"></span>**9.1.19 PackageManagementStatusType**

*Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00026\)](#page-21-0)*

<span id="page-84-4"></span>**[SWS\_UCM\_00132]**{DRAFT} d

*Name* ActionType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

<span id="page-84-7"></span>kUpdate 0x00 Update of a SoftwareCluster.

<span id="page-84-8"></span><span id="page-84-6"></span>kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

85 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-84-1"></span>**9.1.20 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-84-2"></span>**9.1.21 ResultType**

<span id="page-84-5"></span>**[SWS\_UCM\_00133]**{DRAFT} d

*Name* PackageManagementStatusType

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

<span id="page-84-12"></span><span id="page-84-10"></span>kIdle 0x00 UCM is ready to start processing if software packages are present. kReady 0x01 UCM has processed one or several packages and waits for additional

<span id="page-84-11"></span>kProcessing 0x02 UCM is currently in the middle of processing a Software Package, i.e.

<span id="page-84-9"></span>kActivating 0x03 UCM is performing the dependency check and preparing the activation

<span id="page-84-13"></span>kActivated 0x04 Software changes introduced with processed Software Packages has

<span id="page-84-17"></span><span id="page-84-14"></span>kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

<span id="page-84-15"></span>kVerifying 0x08 UCM (via State Management) is checking that the processed

<span id="page-84-16"></span>kCleaningUp 0x07 Making sure that the system is in a clean state.

<span id="page-84-19"></span>packages, activation or reversion of processed packages.

been deactivated and original software is executed.

a client has called ProcessSwPackage.

of the processed Software packages.

<span id="page-84-18"></span>packages have been properly restarted.

been activated and executed.

<span id="page-84-3"></span>**[SWS\_UCM\_00044]**{DRAFT} d

*Derived from* uint8\_t

Management

<span id="page-85-6"></span>*Name* ResultType

*Derived from* uint8\_t

c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-85-0"></span>**9.1.22 GetHistoryType**

*Derived from* -

<span id="page-85-1"></span>**9.1.23 GetHistoryVectorType**

<span id="page-85-3"></span>**[SWS\_UCM\_00135]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-85-9"></span>*Name* GetHistoryVectorType

*Subelements* [GetHistoryType](#page-85-4)

*Description* Represents a list of UCM actions

c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-85-2"></span>**[SWS\_UCM\_00134]**{DRAFT} d

*Name* GetHistoryType *Kind* STRUCTURE *Subelements* Time uint64\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kVerificationFailed 0x02 UCM's action failed.

kActivated 0x00 Activation was successful.

<span id="page-85-4"></span>Name [SwNameType](#page-78-8)

<span id="page-85-8"></span><span id="page-85-5"></span>Action [ActionType](#page-84-18) Resolution [ResultType](#page-85-6) FailureError uint64\_t

Version [StrongRevisionLabelString](#page-79-8)

*Description* Time refers to the activation time of the software cluster. It is represented in milliseconds of UCM's action resolution since 01.01.1970 (UTC).

86 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-85-7"></span>kActivatedAndRolledBack 0x01 UCM was activated but rolled back by its Client.

Management

<span id="page-86-0"></span>**9.1.24 CampaignHistoryType**

<span id="page-86-3"></span>**[SWS\_UCM\_00251]**{DRAFT} d

*Derived from* -

<span id="page-86-1"></span>**9.1.25 CampaignErrorType**

<span id="page-86-4"></span>**[SWS\_UCM\_00252]**{DRAFT} d

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

kInvalidVehiclePackage

kVehicleStateManager CommunicationError

kVehicleDriverInterface CommunicationError

kSubordinateNotAvailableOn

Manifest

TheNetwork

*Name* CampaignErrorType *Kind* STRUCTURE

*Description* Campaign Error

<span id="page-86-2"></span>**9.1.26 CampaignFailureType**

<span id="page-86-5"></span>**[SWS\_UCM\_00256]**{DRAFT} d

*Derived from* uint8\_t *Description* Campaign failure

*Name* CampaignFailureType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kUCMError 0x01 UCM error

*Subelements* CampaignFailure [CampaignFailureType](#page-86-7)

c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

*Kind* STRUCTURE

*Description* Campaign history

*Name* CampaignHistoryType

*Subelements* CampaignError [CampaignErrorType](#page-86-6)

<span id="page-86-8"></span>HistoryVector [HistoryVectorType](#page-88-13)

<span id="page-86-6"></span>UCMStepError [UCMStepErrorType](#page-87-6)

<span id="page-86-7"></span>0x02 Vehicle Package manifest is invalid

5

87 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

0x04 Communication error with Vehicle State Manager

0x05 Communication error with Vehicle Driver Interface

0x03 UCM subordinate not reachable

Management

4

<span id="page-87-6"></span>SoftwarePackageStep [SoftwarePackageStepType](#page-87-7)

88 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-87-7"></span>ReturnedError uint8\_t

kCampaignCancelled 0x06 Campaign was cancelled

c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

<span id="page-87-0"></span>**9.1.27 UCMStepErrorType**

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

<span id="page-87-2"></span>**9.1.29 HistoryVectorType**

<span id="page-87-4"></span>**[SWS\_UCM\_00254]**{DRAFT} d

*Description* UCM Error

<span id="page-87-1"></span>**9.1.28 SoftwarePackageStepType**

*Name* SoftwarePackageStepType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* UCM Software Package step at which error occurred

kTransfer 0x00 Software Package transfer kProcess 0x01 Software Package processing kPreActivate 0x02 Software Cluster pre activation kVerify 0x03 Software Cluster verification

<span id="page-87-5"></span>**[SWS\_UCM\_00255]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-87-3"></span>**[SWS\_UCM\_00253]**{DRAFT} d

*Name* UCMStepErrorType *Kind* STRUCTURE

*Subelements* id [UCMIdentifierType](#page-78-10)

Management

<span id="page-88-15"></span>Info) or computing the list of SWCLs to install (SwPackageInventory).

ongoing. The transferring of software packages may still occur.

*Name* HistoryVectorType *Kind* STRUCTURE

*Description* History of an UCM

*Derived from* -

<span id="page-88-0"></span>**9.1.30 CampaignStateType**

<span id="page-88-2"></span>**[SWS\_UCM\_01177]**{DRAFT} d

*Derived from* uint8\_t

*Name* CampaignStateType *Kind* TYPE\_REFERENCE

*Description* Represents the status of Campaign. *Range / Symbol Limit Description*

c*[\(RS\\_UCM\\_00034\)](#page-22-2)*

kSoftwarePackage\_ Transferring

c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-88-1"></span>**9.1.31 TransferStateType**

<span id="page-88-3"></span>**[SWS\_UCM\_01178]**{DRAFT} d

*Derived from* uint8\_t

*Name* TransferStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Subelements* id [UCMIdentifierType](#page-78-10)

<span id="page-88-13"></span>HistoryVector [GetHistoryVectorType](#page-85-9)

<span id="page-88-9"></span>kIdle 0x00 UCM Master is ready to start a software update campaign.

kVehiclePackageTransferring 0x02 A vehicle package is being transferred to UCM Master.

<span id="page-88-10"></span><span id="page-88-8"></span><span id="page-88-7"></span>kActivating 0x05 The activation of SWCLs on UCM subordinates is ongoing. kVehicleChecking 0x06 UCM Master is performing post-activation checks (OEM specific). kCancelling 0x07 UCM Master is rolling-back the activated SWCLs on the UCM subordinates.

*Description* Represents the state of an update from OTA Client perspective.

<span id="page-88-12"></span>kIdle 0x00 UCM Master is ready to start a software update campaign.

<span id="page-88-14"></span>5

89 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-88-11"></span>kSyncing 0x01 UCM master is providing the list of installed SWCLs (GetSwCluster

<span id="page-88-6"></span><span id="page-88-5"></span>subordinates. kProcessing 0x04 The processing of software packages on UCM subordinates is

<span id="page-88-4"></span>0x03 UCM Master is transferring software packages to the UCM

Management

<span id="page-89-9"></span>4

<span id="page-89-8"></span>kCancelling 0x03 An error occurred, campaign is being cancelled, reverting changes.

<span id="page-89-7"></span><span id="page-89-6"></span>kTransferring 0x01 Vehicle or Software Packages are being transferred. kUpdating 0x02 Software Clusters are being updated in the vehicle.

c*[\(RS\\_UCM\\_00032\)](#page-21-6)*

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

<span id="page-89-0"></span>**9.1.32 SafetyConditionType**

<span id="page-89-3"></span>**[SWS\_UCM\_01114]**{DRAFT} d

*Kind* STRING *Derived from* -

*Name* SafetyConditionType

<span id="page-89-1"></span>**9.1.33 SafetyConditionsVectorType**

<span id="page-89-11"></span>*Name* SafetyConditionsVectorType

*Subelements* [SafetyConditionType](#page-89-9)

*Description* Represents a dynamic size array of Safety Conditions.

<span id="page-89-4"></span>**[SWS\_UCM\_01136]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

<span id="page-89-2"></span>**9.1.34 SafetyStatesType**

<span id="page-89-5"></span>**[SWS\_UCM\_01138]**{DRAFT} d

*Derived from* uint8\_t

*Name* SafetyStatesType *Kind* TYPE\_REFERENCE

*Description* Represents the vehicle safety state. *Range / Symbol Limit Description* Safe 0x00 Safe Safety State.

<span id="page-89-10"></span>5

90 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

*Description* The type of the Safety Conditions.

Management

<span id="page-90-7"></span>4

NotSafe 0x01 Not safe Safety State. NotSupported 0x02 Unsupported Safety State.

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

<span id="page-90-0"></span>**9.1.35 SafetyStatesVectorType**

*Name* SafetyStatesVectorType

*Subelements* [SafetyStatesType](#page-89-10)

<span id="page-90-1"></span>**9.2 Provided Service Interfaces**

*Description* Represents a dynamic size array of Safety States.

This chapter lists all provided service interfaces of the [UCM](#page-8-2).

*Kind* ProvidedPort *Interface* [PackageManagement](#page-90-3)

91 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-90-6"></span>**[SWS\_UCM\_01137]**{DRAFT} d

*Kind* VECTOR

<span id="page-90-2"></span>**9.2.1 Package Management**

<span id="page-90-4"></span>**[SWS\_UCM\_00073]**{DRAFT} d

*Name* PackageManagement

<span id="page-90-5"></span>**[SWS\_UCM\_00131]**{DRAFT} d

<span id="page-90-3"></span>*Name* PackageManagement

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-15-1)*

Port

*Description Variation*

c*[\(RS\\_UCM\\_00001\)](#page-15-2)*

*NameSpace* ara::ucm

Service Interface

Management

<span id="page-91-3"></span>*Field* CurrentStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Method* Activate

*FireAndForget* false

*Method* Cancel

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Description* The current status of UCM.

<span id="page-91-0"></span>[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[MissingDe](#page-109-20)[pendencies](#page-109-20)

[UpdateSes](#page-109-1)[sionRejected](#page-109-1)

[PreActiva](#page-109-21)[tionFailed](#page-109-21)

<span id="page-91-2"></span>[Verifica](#page-109-22)[tionFailed](#page-109-22)

id

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Invalid-](#page-109-4)[TransferId](#page-109-4)

*Description* Delete a transferred Software Package.

*Direction* IN

*Method* DeleteTransfer

id

*Variation*

[Invalid-](#page-109-4)[TransferId](#page-109-4)

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

*FireAndForget* false

*Direction* IN

*Type* [PackageManagementStatusType](#page-84-19)

*Description* This method activates the processed components.

The operation is not supported in the current context.

Error during preActivation step.

<span id="page-91-1"></span>The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-78-9)

*Type* [TransferIdType](#page-78-9)

State Management returned verification failure

The operation is not supported in the current context.

The operation is not supported in the current context.

92 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Activate cannot be performed because of missing dependencies.

Start of an update session was rejected by State Management

Management

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

*Description* The history of all actions that have been performed by UCM.

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

5

93 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdated or kRemoved.

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [GetHistoryVectorType](#page-85-9)

*Description* UCM Module Instantiation Identifier.

is extended in the course of processing Software Packages.

*Type* [UCMIdentifierType](#page-78-10)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

<span id="page-92-3"></span>*Direction* OUT

<span id="page-92-0"></span>*Direction* OUT

<span id="page-92-2"></span>The operation is not supported in the current context.

*Method* Finish

*FireAndForget* false

*Method* GetHistory

*FireAndForget* false

<span id="page-92-1"></span>[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

timestampGE

*Variation*

timestampLT

*Variation*

history

*Variation*

*Description* Get the UCM Instance Identifier.

*Variation*

*Method* GetSwClusterChangeInfo

id

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Method* GetId

*FireAndForget* false

*FireAndForget* false *Parameter* SwInfo Management

4

*Description* This method returns the general information of the Software Clusters present in the platform

*Description* List of SoftwareClusters present in the platform.

*Description* List of installed SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-83-12)

*Type* [SwDescVectorType](#page-82-7)

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-83-12)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-81-6)

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-78-9)

*Description* The Transfer ID of the Software Package.

5

94 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Variation*

*Method* GetSwClusterDescription

SwCluster

*Variation*

SwInfo

*Variation*

Packages

*Variation*

*Method* GetSwProcessProgress

id

*Variation*

<span id="page-93-2"></span>*Direction* IN

*Method* GetSwClusterInfo

*Method* GetSwPackages

*FireAndForget* false

*FireAndForget* false

*Parameter* progress

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

<span id="page-93-4"></span>*Direction* OUT

<span id="page-93-3"></span>*Direction* OUT

<span id="page-93-0"></span>*Direction* OUT

<span id="page-93-1"></span>*Direction* OUT

Management

4

*Description* The Transfer ID of the Software Package which should be processed.

The operation is not supported in the current context.

with the current version of UCM or UCM Master.

The Software Cluster is not present in the Machine.

The processed Software Package integrity check has failed.

<span id="page-94-1"></span>The processing operation has been interrupted by a Cancel() call.

[ServiceBusy](#page-109-13) Another processing is already ongoing and therefore the current processing request

The version of the Software or Vehicle Package to be processed is not compatible

for "No information available"

<span id="page-94-0"></span>The Transfer ID is invalid.

has to be rejected.

[OldVersion](#page-109-11) Software Package version is too old.

The Transfer ID is invalid.

Package authentication failed.

Package manifest could not be read.

Delta package dependency check failed.

Insufficient memory to perform operation.

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages. 5

95 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Type* uint8\_t

*Direction* OUT

*Description* Process a previously transferred Software Package.

*Type* [TransferIdType](#page-78-9)

*Variation*

[Invalid-](#page-109-4)[TransferId](#page-109-4)

*Method* ProcessSwPackage

<span id="page-94-2"></span>id

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Invalid-](#page-109-4)[TransferId](#page-109-4)

[Authentica](#page-108-7)[tionFailed](#page-108-7)

[Incompati](#page-109-9)[blePackageV](#page-109-9)[ersion](#page-109-9)

[InvalidPack](#page-109-0)[ageManifest](#page-109-0)

[Incompati](#page-109-15)[bleDelta](#page-109-15)

[Processed-](#page-109-17)[Soft](#page-109-17)[warePack](#page-109-17)[ageInconsis-](#page-109-17)

[ProcessSw-](#page-109-18)[PackageCan](#page-109-18)[celled](#page-109-18)

*Method* RevertProcessedSwPackages

[Insuffi](#page-109-2)[cientMemory](#page-109-2)

[tent](#page-109-17)

[Soft](#page-109-14)[wareCluster-](#page-109-14)[Missing](#page-109-14)

*Direction* IN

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

*Application Errors*

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

Management

4

RevertProcessedSwPackages failed.

*Description* Rollback the system to the state before the packages were processed.

<span id="page-95-0"></span>Rollback failed.

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

The Transfer ID is invalid.

VehiclePackage.

Start.

The operation is not supported in the current context.

The operation is not supported in the current context.

The operation is not supported in the current context.

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The same block number is received twice.

Insufficient memory to perform operation.

5

96 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*FireAndForget* false

*Method* Rollback

*Method* TransferData

id

*Variation*

*Variation*

<span id="page-95-1"></span>blockCounter

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Invalid-](#page-109-4)[TransferId](#page-109-4)

[Incorrect-](#page-109-5)[Block](#page-109-5)

[Incorrect-](#page-109-6)[BlockSize](#page-109-6)

[Incorrect-](#page-109-7)[Size](#page-109-7)

[Insuffi](#page-109-2)[cientMemory](#page-109-2)

data

*FireAndForget* false

*FireAndForget* false

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[NotAble-](#page-109-23)[ToRollback](#page-109-23)

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-78-9)

*Type* [ByteVectorType](#page-80-11)

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

<span id="page-95-2"></span>[NotAbleToRe](#page-109-19)[vertPackages](#page-109-19)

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

*Application Errors*

*Application Errors*

Management

4

Consistency check for transferred block failed.

with the current version of UCM or UCM Master.

The operation is not supported in the current context.

data size provided with TransferStart call.

with the current version of UCM or UCM Master.

Activate cannot be performed because of missing dependencies.

<span id="page-96-0"></span>Software Package to be transferred to UCM must be provided. UCM will generate a Transfer ID for

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

The version of the Software or Vehicle Package to be processed is not compatible

UCM cannot persist transferred block.

Package manifest could not be read.

Package authentication failed.

Package integrity check failed.

<span id="page-96-1"></span>[OldVersion](#page-109-11) Software Package version is too old.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

Package authentication failed.

Package integrity check failed.

[OldVersion](#page-109-11) Software Package version is too old.

Package manifest could not be read.

*Description* Start the transfer of a Software Package after having received a Vehicle Package. The size of the

<span id="page-96-2"></span>*Description* Size (in bytes) of the Software Package to be transferred. 5

subsequent calls to TransferData, TransferExit, ProcessSwPackage, DeleteTransfer.

97 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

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

*Method* TransferStart

*FireAndForget* false *Parameter* size

*Method* TransferExit

id

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Invalid-](#page-109-4)[TransferId](#page-109-4)

[Insuffi](#page-109-12)[cientData](#page-109-12)

[Authentica](#page-108-7)[tionFailed](#page-108-7)

[PackageIn](#page-109-10)[consistent](#page-109-10)

[Incompati](#page-109-9)[blePackageV](#page-109-9)[ersion](#page-109-9)

[InvalidPack](#page-109-0)[ageManifest](#page-109-0)

[MissingDe](#page-109-20)[pendencies](#page-109-20)

*Direction* IN

*FireAndForget* false

[Transfer-](#page-109-8)[Failed](#page-109-8)

[BlockIncon](#page-108-6)[sistent](#page-108-6)

[Authentica](#page-108-7)[tionFailed](#page-108-7)

[InvalidPack](#page-109-0)[ageManifest](#page-109-0)

[Incompati](#page-109-9)[blePackageV](#page-109-9)[ersion](#page-109-9)

[PackageIn](#page-109-10)[consistent](#page-109-10)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-78-9)

Management

4

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_-](#page-17-0) [UCM\\_00011,](#page-17-0) [RS\\_UCM\\_00015,](#page-18-4) [RS\\_UCM\\_00018,](#page-18-2) [RS\\_UCM\\_00021,](#page-19-3) [RS\\_UCM\\_-](#page-19-2)*

This chapter lists all provided service interfaces of the [UCM Master](#page-8-13) to OTA Client

*Kind* ProvidedPort *Interface* [VehiclePackageManagement](#page-98-3)

98 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-78-9)

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

*[00023,](#page-19-2) [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025,](#page-20-1) [RS\\_UCM\\_00032\)](#page-21-6)*

*Variation*

*Variation*

<span id="page-97-4"></span>BlockSize

*Variation*

[Insuffi](#page-109-2)[cientMemory](#page-109-2)

<span id="page-97-0"></span>**9.2.2 Vehicle Package Management**

<span id="page-97-2"></span>**[SWS\_UCM\_00178]**{DRAFT} d

<span id="page-97-1"></span>**[SWS\_UCM\_00181]**{DRAFT} d

*Name* VehiclePackageManagement

Adaptive Application.

c*[\(RS\\_UCM\\_00035\)](#page-22-1)*

Service Interface

Port

*Description Variation*

<span id="page-97-3"></span>id

*Parameter*

*Parameter*

*Application Errors*

Management

<span id="page-98-3"></span>*Name* VehiclePackageManagement

*Description* The current status of Campaign from an OTA Client perspective.

*Description* Safety conditions from the Vehicle Package computed by the Vehicle State Manager Adaptive

*Description* Vehicle state computed by the Vehicle State Manager Adaptive Application.

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

The operation is not supported in the current context.

5

99 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* To forbid new campaign

*Description* Software Package to be transferred to UCM Master.

*NameSpace* ara::ucm

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

<span id="page-98-2"></span>*Field* SafetyState

*Method* CancelCampaign

<span id="page-98-1"></span>*Field* TransferState

*Type* [TransferStateType](#page-88-14)

<span id="page-98-0"></span>*Field* RequestedPackage

*Field* SafetyConditions

Application. *Type* [SafetyConditionsVectorType](#page-89-11)

*Type* [SafetyStatesVectorType](#page-90-7)

<span id="page-98-5"></span><span id="page-98-4"></span>DisableCampaign

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

*Description* To allow a new campaign to start

*Method* AllowCampaign

*Type* bool

*Direction* IN

<span id="page-98-6"></span>[CancelFailed](#page-109-26) Cancel failed.

*Type* [SwNameVersionType](#page-79-9)

Management

4

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM Master.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryType](#page-86-8)

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-83-12)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN CampaignHistory

<span id="page-99-0"></span>*Direction* OUT

<span id="page-99-2"></span>The operation is not supported in the current context.

*Description* The history of all actions that have been performed by UCM Master.

*Description* List of installed SoftwareClusters that are in state kPresent.

5

100 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Method* DeleteTransfer

<span id="page-99-1"></span>id

*Variation*

[Invalid-](#page-109-4)[TransferId](#page-109-4)

timestampGE

*Variation*

timestampLT

*Variation*

*Variation*

SwInfo

*Method* GetSwClusterInfo

*FireAndForget* false

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

*Method* GetCampaignHistory

*FireAndForget* false

*Direction* IN

*Description* Delete a transferred Software or Vehicle Package.

*Type* [TransferIdType](#page-78-9)

Management

4

*Description* This method returns the Software Packages that are part of current campaign handled by UCM Master.

*Description* List of available Software Packages in Backend corresponding to VIN.

*Description* List of Software Packages to be sent to UCM Master.

*Description* Data block of the Software or Vehicle Package.

5

101 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Variation*

Packages

*Variation*

*Variation*

*Variation*

*Method* TransferData

id

*Variation*

*Variation*

data

*FireAndForget* false

*Method* SwPackageInventory

*Method* GetSwPackages

*FireAndForget* false

*Parameter*

*Description*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*FireAndForget* false

<span id="page-100-2"></span>*Direction* OUT

<span id="page-100-1"></span>*Direction* OUT

AvailableSoftwarePackages

*Direction* IN RequiredSoftwarePackages

<span id="page-100-0"></span>*Direction* OUT

*Description* Transfer ID. *Type* [TransferIdType](#page-78-9)

*Type* [ByteVectorType](#page-80-11)

*Direction* IN

*Direction* IN

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-81-6)

*Type* [SwNameVersionVectorType](#page-80-12)

*Type* [SwNameVersionVectorType](#page-80-12)

*Description* Block-wise transfer of a Software or Vehicle Package to UCM Master.

Management

4

The operation is not supported in the current context.

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

with the current version of UCM or UCM Master.

The operation is not supported in the current context.

data size provided with TransferStart call.

5

102 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

UCM cannot persist transferred block.

Package manifest could not be read.

Package authentication failed.

Package integrity check failed.

<span id="page-101-0"></span>[OldVersion](#page-109-11) Software Package version is too old.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

Package authentication failed.

*Description* Finish the transfer of a Software or Vehicle Package to UCM Master.

*Type* [TransferIdType](#page-78-9)

*Description* Block counter value of the current block.

The Transfer ID is invalid.

VehiclePackage.

Start.

blockCounter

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

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* TransferExit

id

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Invalid-](#page-109-4)[TransferId](#page-109-4)

[Insuffi](#page-109-12)[cientData](#page-109-12)

[Authentica](#page-108-7)[tionFailed](#page-108-7)

*Direction* IN

*FireAndForget* false

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

[Invalid-](#page-109-4)[TransferId](#page-109-4)

[Incorrect-](#page-109-5)[Block](#page-109-5)

[Incorrect-](#page-109-6)[BlockSize](#page-109-6)

[Incorrect-](#page-109-7)[Size](#page-109-7)

[Insuffi](#page-109-2)[cientMemory](#page-109-2)

[Transfer-](#page-109-8)[Failed](#page-109-8)

[BlockIncon](#page-108-6)[sistent](#page-108-6)

[Authentica](#page-108-7)[tionFailed](#page-108-7)

[InvalidPack](#page-109-0)[ageManifest](#page-109-0)

[Incompati](#page-109-9)[blePackageV](#page-109-9)[ersion](#page-109-9)

[PackageIn](#page-109-10)[consistent](#page-109-10)

*Type* uint64\_t

*Direction* IN

Management

The version of the Software or Vehicle Package to be processed is not compatible

The Software Package name does not correspond to the RequestedPackage field

4

with the current version of UCM or UCM Master.

Activate cannot be performed because of missing dependencies.

<span id="page-102-0"></span>Master must be provided. UCM Master will generate a Transfer ID for subsequent calls to TransferData, TransferExit, DeleteTransfer. Size of Software Package to be used to transfer to UCM subordinate is

*Description* Software Package Short Name of the Software Package to be transferred.

Package integrity check failed.

[OldVersion](#page-109-11) Software Package version is too old.

Package manifest could not be read.

*Description* Start the transfer of a Software Package. The name of the Software Package to be transferred to UCM

available in the Vehicle Package and its contained Software Package Manifests.

*Description* Size of the blocks to be received with TransferData method.

<span id="page-102-1"></span>Insufficient memory to perform operation.

*Description* Start the transfer of a Vehicle Package. The size of the Vehicle Package to be transferred to UCM Master

5

103 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Exit, ProcessSwPackage, DeleteTransfer. This call starts a new campaign.

*Description* Size (in bytes) of the Vehicle Package to be transferred.

must be provided. UCM Master will generate a Transfer ID for subsequent calls to TransferData, Transfer

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*FireAndForget* false

*Method* TransferStart

*FireAndForget* false

[PackageIn](#page-109-10)[consistent](#page-109-10)

[Incompati](#page-109-9)[blePackageV](#page-109-9)[ersion](#page-109-9)

[InvalidPack](#page-109-0)[ageManifest](#page-109-0)

SoftwarePackageName

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

*Type* uint64\_t

value.

*Variation*

*Variation*

BlockSize

*Variation*

[Unexpected-](#page-109-25)[Package](#page-109-25)

[Insuffi](#page-109-2)[cientMemory](#page-109-2)

*Method* TransferVehiclePackage

size

id

*Type* [SwNameType](#page-78-8)

*Description* Return TransferId. *Type* [TransferIdType](#page-78-9)

[MissingDe](#page-109-20)[pendencies](#page-109-20) Management

4

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_-](#page-17-0) [UCM\\_00011,](#page-17-0) [RS\\_UCM\\_00015,](#page-18-4) [RS\\_UCM\\_00018,](#page-18-2) [RS\\_UCM\\_00021,](#page-19-3) [RS\\_UCM\\_-](#page-19-2)*

This chapter lists all provided service interfaces of the [UCM Master](#page-8-13) to the Vehicle

*Kind* ProvidedPort *Interface* [VehicleDriverApplication](#page-104-2)

104 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

New campaigns are disabled, calling AllowCampaign will enable new campaigns.

*Variation*

*Variation*

BlockSize

*Variation*

[NewCam](#page-109-27)[paignDis](#page-109-27)[abled](#page-109-27)

[Insuffi](#page-109-2)[cientMemory](#page-109-2)

id

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

Port

*Description Variation*

Service Interface

*Direction* IN

*Direction* OUT

*Direction* OUT

<span id="page-103-0"></span>**9.2.3 Vehicle Driver Application Interface**

Driver Adaptive Application.

<span id="page-103-2"></span>**[SWS\_UCM\_00180]**{DRAFT} d

*Name* VehicleDriverApplication

c*[\(RS\\_UCM\\_00038,](#page-24-4) [RS\\_UCM\\_00043\)](#page-24-3)*

<span id="page-103-1"></span>**[SWS\_UCM\_00182]**{DRAFT} d

*Type* uint32\_t

*[00023,](#page-19-2) [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025,](#page-20-1) [RS\\_UCM\\_00032\)](#page-21-6)*

*Description* Return TransferId. *Type* [TransferIdType](#page-78-9) Management

*Description* Flag to inform Adaptive Application if approval from Vehicle Driver is required at current state based on

*Description* Safety conditions from the Vehicle Package computed by the Vehicle State Manager Adaptive

*Description* Vehicle state computed by the Vehicle State Manager Adaptive Application.

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

The operation is not supported in the current context.

105 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* To forbid new campaign

*Name* VehicleDriverApplication

<span id="page-104-3"></span><span id="page-104-2"></span>Vehicle Package Manifest.

*Field* ApprovalRequired

*Field* CampaignState

<span id="page-104-0"></span>*Field* SafetyConditions

*Type* [CampaignStateType](#page-88-15)

*Description* The current status of Campaign.

Application. *Type* [SafetyConditionsVectorType](#page-89-11)

*Type* [SafetyStatesVectorType](#page-90-7)

DisableCampaign

*Variation*

[Opera](#page-109-3)[tionNotPer](#page-109-3)[mitted](#page-109-3)

*Type* bool

*Direction* IN

[CancelFailed](#page-109-26) Cancel failed.

*NameSpace* ara::ucm

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

<span id="page-104-1"></span>*Field* SafetyState

*Method* CancelCampaign

Management

*Method* AllowCampaign

*Method* DriverApproval

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Description* To allow a new campaign to start

<span id="page-105-0"></span>reject)

<span id="page-105-1"></span>Approval

*Variation*

SafetyStates

*Variation*

timestampGE

*Variation*

timestampLT

*Variation*

history

*Variation*

*Method* GetSwClusterDescription

*Method* GetCampaignHistory

*FireAndForget* false

*Type* bool

*Direction* IN

*Direction* IN

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

<span id="page-105-2"></span>*Direction* OUT

*Description* Called by Adaptive Application to inform UCM Master of the driver's notification resolution (approve or

*Description* Safety states acknowledged by the Vehicle Driver Application

*Description* The history of all actions that have been performed by UCM Master.

*Description* This method returns the general information of the Software Clusters present in the Adaptive Platform 5

106 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* Driver's notification resolution

*Type* [SafetyStatesVectorType](#page-90-7)

*Description* Getter method to retrieve all actions that have been performed by UCM Master.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryType](#page-86-8)

Management

4

*Description* This method returns the general information of the Software Packages that are part of current campaign

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

*Description* The progress of the current package transferring (0% - 100%). 0x00 ... 0x64, 0xFF

*Description* List of SoftwareClusters general information

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

SoftwareClusterDescriptions

<span id="page-106-2"></span>*Direction* OUT

handled by UCM Master.

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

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

*Type* [SwDescVectorType](#page-82-7)

*Description* List of Software Packages. *Type* [SwPackageDescVectorType](#page-82-8)

*Description* Get the progress (0 - 100%) of the currently package processing.

*Description* Get the progress (0 - 100%) of the currently transferred package.

*[00023,](#page-19-2) [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025,](#page-20-1) [RS\\_UCM\\_00032\)](#page-21-6)*

<span id="page-106-1"></span>for "'No information available"'

<span id="page-106-0"></span>for "'No information available"'

c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_-](#page-17-0) [UCM\\_00011,](#page-17-0) [RS\\_UCM\\_00015,](#page-18-4) [RS\\_UCM\\_00018,](#page-18-2) [RS\\_UCM\\_00021,](#page-19-3) [RS\\_UCM\\_-](#page-19-2)*

107 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

This chapter lists all provided service interfaces of the [UCM Master](#page-8-13) to the Vehicle

*Kind* ProvidedPort *Interface* [VehicleStateManager](#page-107-8)

*Description* Safety conditions from the Vehicle Package to be computed by the Vehicle State Manager Adaptive

*Description* Method called by Vehicle State Manager Adaptive Application when safety state is changed

*Type* [SafetyStatesVectorType](#page-90-7)

*Description* Method for Vehicle State Manager to inform UCM Master of vehicle check resolution

*Description* Vehicle check resolution. True if check succeeded.

<span id="page-107-7"></span>5

108 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* Safety conditions computed by the Vehicle State Manager Adaptive Application.

<span id="page-107-0"></span>**9.2.4 Vehicle State Manager**

<span id="page-107-2"></span>**[SWS\_UCM\_00179]**{DRAFT} d

*Name* VehicleStateManager

Port

*Description Variation*

Service Interface

*NameSpace* ara::ucm

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Parameter*

*Method* SafetyState

*Method* VehicleCheck

*FireAndForget* false

State Manager Adaptive Application.

c*[\(RS\\_UCM\\_00037,](#page-23-1) [RS\\_UCM\\_00043\)](#page-24-3)*

Application. *Type* [SafetyConditionsVectorType](#page-89-11)

<span id="page-107-5"></span><span id="page-107-3"></span>SafetyStates

*Variation*

<span id="page-107-6"></span>*Direction* IN

VehicleCheckResolution

*Type* bool

<span id="page-107-1"></span>**[SWS\_UCM\_00183]**{DRAFT} d

<span id="page-107-8"></span>*Name* VehicleStateManager

<span id="page-107-4"></span>*Field* SafetyConditions

Management

4

c*[\(RS\\_UCM\\_00001,](#page-15-2) [RS\\_UCM\\_00002,](#page-15-1) [RS\\_UCM\\_00008,](#page-16-5) [RS\\_UCM\\_00010,](#page-17-2) [RS\\_-](#page-17-0) [UCM\\_00011,](#page-17-0) [RS\\_UCM\\_00015,](#page-18-4) [RS\\_UCM\\_00018,](#page-18-2) [RS\\_UCM\\_00021,](#page-19-3) [RS\\_UCM\\_-](#page-19-2)*

[UCM](#page-8-2) requires the UpdateRequest Service Interface [SWS\_SM\_91017] provided by

*Kind* RequiredPort *Interface* UpdateRequest

perform updates, installation and removal of SoftwareClusters.

*Description* The UpdateRequest interface is intended to be used by UCM to interact with StateManagement to

*Variation*

<span id="page-108-0"></span>**9.3 Required Interface**

<span id="page-108-8"></span>**[SWS\_UCM\_00288]**{DRAFT} d

<span id="page-108-2"></span>**9.4 Application Errors**

<span id="page-108-4"></span>**9.4.1.1 UCMErrorDomain**

<span id="page-108-5"></span>**[SWS\_UCM\_00136]**{DRAFT} d

<span id="page-108-3"></span>**9.4.1 Application Error Domain**

This section lists all application errors of the [UCM](#page-8-2).

*Name Code Description*

AuthenticationFailed 8 Package authentication failed.

BlockInconsistent 25 Consistency check for transferred block failed.

<span id="page-108-7"></span><span id="page-108-6"></span>5

109 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Name* UpdateRequest

[State Management](#page-8-10)

Port

*Variation*

c*()*

*Direction* IN

<span id="page-108-1"></span>**9.3.1 State Management Update Request**

*[00023,](#page-19-2) [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025,](#page-20-1) [RS\\_UCM\\_00032\)](#page-21-6)*

Management

<span id="page-109-26"></span><span id="page-109-15"></span><span id="page-109-9"></span><span id="page-109-5"></span>not compatible with the current version of UCM or UCM Master.

<span id="page-109-27"></span><span id="page-109-20"></span><span id="page-109-19"></span><span id="page-109-16"></span><span id="page-109-4"></span><span id="page-109-2"></span><span id="page-109-0"></span>match expected data size provided with TransferStart call.

<span id="page-109-24"></span>4

IncompatiblePackageVersion 24 The version of the Software or Vehicle Package to be processed is

IncorrectBlockSize 30 The size of the block exceeds the provided block size from Transfer

IncorrectSize 3 The size of the Software or Vehicle Package exceeds the provided

InsufficientData 6 TransferExit has been called but total transferred data size does not

MissingDependencies 21 Activate cannot be performed because of missing dependencies. NewCampaignDisabled 31 New campaigns are disabled, calling AllowCampaign will enable new campaigns.

ProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. ProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. ServiceBusy 12 Another processing is already ongoing and therefore the current

<span id="page-109-23"></span><span id="page-109-21"></span><span id="page-109-18"></span><span id="page-109-17"></span><span id="page-109-14"></span><span id="page-109-13"></span><span id="page-109-11"></span><span id="page-109-10"></span><span id="page-109-8"></span><span id="page-109-3"></span>processing request has to be rejected.

<span id="page-109-25"></span><span id="page-109-22"></span><span id="page-109-1"></span>RequestedPackage field value.

<span id="page-109-12"></span>size in TransferStart.

<span id="page-109-7"></span><span id="page-109-6"></span>Start or TransferVehiclePackage.

BusyWithCampaign 34 Campaign has already started.

IncompatibleDelta 29 Delta package dependency check failed.

IncorrectBlock 2 The same block number is received twice.

InsufficientMemory 1 Insufficient memory to perform operation. InvalidChecksumDescription 35 Checksum attribute not recognised. InvalidPackageManifest 13 Package manifest could not be read.

NotAbleToRevertPackages 15 RevertProcessedSwPackages failed.

OldVersion 9 Software Package version is too old.

PackageInconsistent 7 Package integrity check failed. PreActivationFailed 19 Error during preActivation step.

OperationNotPermitted 5 The operation is not supported in the current context.

SoftwareClusterMissing 37 The Software Cluster is not present in the Machine.

VerificationFailed 36 State Management returned verification failure

UnexpectedPackage 32 The Software Package name does not correspond to the

UpdateSessionRejected 33 Start of an update session was rejected by State Management

c*[\(RS\\_UCM\\_00006,](#page-16-3) [RS\\_UCM\\_00007,](#page-16-2) [RS\\_UCM\\_00012,](#page-17-1) [RS\\_UCM\\_00013,](#page-18-1) [RS\\_-](#page-18-3)*

110 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

TransferFailed 38 UCM cannot persist transferred block.

InvalidTransferId 4 The Transfer ID is invalid.

NotAbleToRollback 18 Rollback failed.

*[UCM\\_00014\)](#page-18-3)*

CancelFailed 16 Cancel failed.

Management

«ServiceProvider» :UCM

<span id="page-110-0"></span>**10 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-110-1"></span>**10.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

ing. The relevant definitions are in chapter [7](#page-25-0) only.

The following sequence charts are simplified examples and have no normative mean-

**Data transmission**

**Processing**

**Activation**

**Figure 10.1: Sequence diagram showing the update process**

111 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

«ServiceProvi... :External Reference

<span id="page-111-0"></span>**10.2 Data transmission**

**loop for each segment of a Software Package**

:TransferExitReturnType

**Figure 10.2: Sequence diagram showing the data transmission**

112 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

TransferExit(TransferId): TransferExitReturnType

:TransferDataReturnType

TransferData(TransferId, ByteVectorType, blockCounter): TransferDataReturnType

TransferStart(PackageSize)

:TransferId, BlockSize

Diagnostic Application (OEM specific)

**loop for each Software Package**

Management

AUTOSAR AP R21-11

checkTransferredPackage()

storeData (byteVector)

<span id="page-112-0"></span>**10.3 Package processing**

specific)

**opt**

**loop for each TransferId**

:SwPackageInfoVectorType

GetSwPackages(): SwPackageInfoVectorType

CurrentStatus= :IDLE

Subscribe(CurrentStatus)

ProcessSwPackage(TransferId): ProcessSwPackageReturnType

CurrentStatus= :PROCESSING

GetSwProcessProgress(TransferId): uint8

:progress

:ProcessSwPackageReturnType

**Figure 10.3: Sequence diagram showing the package processing**

113 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

CurrentStatus= :READY

**opt continously**

Name: Processing Author: Waldemar Knorr

Created: 21/03/2018 12:54:16

Updated: 30/11/2020 12:14:52 Diagnostic Application (OEM

Version: 1.0

Management

AUTOSAR AP R21-11

«ServiceProvid... :External Reference

Application Persistency

ara::core::Deinitialize should be the last call ara::core::Deinitialize()

Data backup()

Install and/or update persistent data()

CleanUp backup data()

Close storages & Free resources()

persistency manifest installed or updated with

the application

SIGTERM()

:e xitstatus

Reparsing is implementation specific. UCM might have to interact with other Functional Clusters to make sure the Verify step will not fail. If no positive response is returned from those FCs, it should be reason for UCM to trigger a

Spawn process()

Normal()

SetState()

**Figure 10.4: Sequence diagram showing the activation process**

114 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

UCM waiting for other UCM subs to get activated, coordinated by UCM Master with finish()

UpdatePersistency()

OpenXXX()

Machine reset is optional and defined in SWP Manifest

rollback.

SetState(Verify)

SetState(Off)

<span id="page-113-0"></span>**10.4 Activation**

*(from Actors)*

Activating

Ready

UCM sub 1 *(from Actors)*

**loop for each SoftwareCluster**

**loop for each SoftwareCluster**

Finish()

[No Reset]

:Activate success

Activate()

**alt ReparseManifest** [Reset]

UCM master EM

StartUpdateSession()

:ReadyForUpdate

DependencyCheck()

SM *(from Actors)*

Verifying

Symlinks or A/B switch()

Reparse Manifests()

Activated

VerifyUpdate(vector<FunctionGroup>)

:Verified

:Prepared

PrepareUpdate(vector<FunctionGroup>)

ResetMachine()

Cleaning-up

StopUpdateSession()

Management

EM Application Persistency

ara::core::Deinitialize should be the last call

ara::core::Deinitialize()

Persistency manifest is rolledback along with the application

OpenXXX()

Normal()

UpdatePersistency()

FG = Verify()

SIGTERM()

Install and/or update persistent data()

Close storages & Free resources()

Data backup()

Check version and replace failing persistent by backup()

<span id="page-114-0"></span>**10.5 Failing activation**

UCM master *(from Actors)*

Activate()

RollingBack

Verifying

Symlinks or A/B switch()

Reparse Manifests()

Ready Activating

:ReadyForUpdate

DependencyCheck()

StartUpdateSession()

PrepareUpdate(vector<FunctionGroup>)

VerifyUpdate(vector<FunctionGroup>)

:Failed

PrepareRollBack(vector<FunctionGroup>)

ResetMachine()

:Prepared

SM *(from Actors)*

:Failed

UCM sub 1 *(from Actors)*

**loop for each SoftwareCluster**

**loop for each SoftwareCluster**

**alt Machine Reset** [Reset] [No Reset]

:Activate Success

**loop for each SoftwareCluster**

**alt Machine Reset** [Reset] [No Reset]

Finish()

RolledBack CleaningUp

Reparse Manifest()

Symlinks or A/B switch()

StopUpdateSession()

**Figure 10.5: Sequence diagram showing an activation failing**

115 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

ResetMachine()

Management

transferData()

transferExit()

DriverOK and VehicleSafe()

Processing()

Dependency check and Verifying()

transferStart()

DriverOK and VehicleSafe()

clean-up and vehicle checks()

:CurrentStatus=ACTIVATED|ROLLINBACK

Finish()

Activate()

:CurrentStatus=READY

ProcessSwPackage()

DriverOK and VehicleSafe()

UCM master *(from Actors)*

<span id="page-115-0"></span>**10.6 UCM Master simplified vehicle update**

Vehicle State Manager *(from Actors)*

TransferVehiclePackage()

:TransferState=IDLE

Syncing()

:TransferState = SYNCING

transferExit()

:TransferState=TRANSFERRING

:RequestedPackage=SWPName

transferStart()

transferData()

transferExit()

:CampaignState=VEHICLEPACKAGE\_TRANSFERRING

:SafetyConditions

:CampaignState=SOFTWAREPACKAGE\_TRANSFERRING

DriverApproval(Approval, SafetyStates)

:ApprovalRequired

:SafetyConditions

DriverApproval(Approval, SafetyStates)

:ApprovalRequired

:CampaignState = PROCESSING

SafetyState(SafetyStatesVector)

:SafetyConditions

SafetyState(SafetyStatesVector)

:SafetyConditions

SafetyState(SafetyStatesVector)

:SafetyConditions

:CampaignState=ACTIVATING

:CampaignState = VEHICLE\_CHECKING

**Figure 10.6: Sequence diagram showing vehicle update**

116 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

DriverApproval(Approval, SafetyStates)

:ApprovalRequired

:SafetyConditions

:TransferState=UPDATING

:TransferState = IDLE

GetCampaignHistory()

Driver Interface *(from Actors)*

OTA Client *(from Actors)* CampaignState = IDLE

Management

AUTOSAR AP R21-11

UCM sub 1 *(from Actors)*

<span id="page-116-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

*Class* **ArtifactChecksum**

*Class Identifiable* (abstract)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Base ARObject*, *[Identifiable](#page-116-2)*, *MultilanguageReferrable*, *[Referrable](#page-118-2) Attribute Type Mult. Kind Note*

<span id="page-116-1"></span>**Tags:**atp.Status=draft

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-118-2)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class provides the ability to associate a checksum with a given artifact identified by its URI.

checksumValue String 0..1 attr This attributes carries the serialized checksum of the

uri UriString 0..1 attr This attribute represents the URI of the artifact on which

<span id="page-116-2"></span>**Table A.1: ArtifactChecksum**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

117 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, [ArtifactChecksum,](#page-116-1) *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, Event Handler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlexrayArTpNode, FlexrayTp PduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTime Master*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *Ident Caption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRouting Group, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

corresponding artifact. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

the checksum shall be computed. **Stereotypes:** atpIdentityContributor Management

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-117-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

118 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is 5

question is built or is used. Therefore it is a

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mult. Kind Note*

4 *PersistencyInterfaceElement*, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlot Mapping, RecoveryNotification, ResourceConsumption, ResourceGroup, RootSwClusterDesign ComponentPrototype, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *ServiceMethodDeployment*, *ServiceNeeds*, SignalService TranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, Someip EventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, SystemMemoryUsage, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Tls JobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy,

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

Management

4 widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

4

<span id="page-118-2"></span>**Table A.2: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-118-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-118-0"></span>**Table A.3: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

5

119 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-116-2)*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

*Class Identifiable* (abstract)

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **SoftwareCluster**

**Tags:**

atp.Status=draft

*Element*, *[Referrable](#page-118-2)*

*Attribute Type Mult. Kind Note*

Management

contained in the enclosing SoftwareCluster.

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

**Stereotypes:** atpSplitable

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Splitkey=containedARElement

considered in the context of a SoftwareCluster.

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

atp.Splitkey=containedPackageElement

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable

0..1 ref This reference represents the definition of the diagnostic

0..1 aggr This aggregation represenst the diagnostic-related configuration of a SoftwareCluster.

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

atp.Splitkey=conflictsTo atp.Status=draft

atp.Splitkey=artifactChecksum.shortName, artifact

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

**Stereotypes:** atpSplitable

4

[ArtifactChecksum](#page-116-1) \* aggr This aggregation carries the checksums for artifacts

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Process \* ref This reference represent the processes contained in the

**Tags:**

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

5

120 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

atp.Status=draft

atp.Status=draft

enclosing SoftwareCluster. **Tags:**atp.Status=draft

atp.Splitkey=dependsOn atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

FibexElement \* ref This allows for referencing FibexElements that need to be

ARElement \* ref This reference represents the collection of model

Checksum.uri atp.Status=draft

allowed to use it **Tags:**atp.Status=draft

*Class* **SoftwareCluster**

conflictsTo SoftwareCluster

ModeDeclarationGroup

DependencyFormula

UploadablePackage

DependencyFormula

DiagnosticContribution

DiagnosticProps

Set

diagnosticProps SoftwareCluster

Element

dependsOn SoftwareCluster

Prototype

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Extract

Management

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

0..1 attr This attribute governs the action to be taken after the

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

PositiveInteger 1 attr This size represents the size of the compressed Software Package.

5

121 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

1 attr This attribute can be used to describe a version

may be specific for a given country.

4

license Documentation \* ref This attribute allows for the inclusion of the full text of a

respective license. **Tags:**atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

AUTOSAR vendor list. **Tags:**atp.Status=draft

vendor's signature. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-120-0"></span>**Table A.4: SoftwareCluster**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-116-2)*, *MultilanguageReferrable*, *Packageable*

vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

\* ref This reference identifies AdaptiveModuleInstantiations

atp.Splitkey=moduleInstantiation

*Class* **SoftwareCluster**

AdaptiveModule Instantiation

CryptoService Certificate

<span id="page-120-1"></span>version [StrongRevisionLabel](#page-121-0) [String](#page-121-0)

*Class* **SoftwarePackage**

**Tags:**

actionType SoftwarePackageAction TypeEnum

activationAction SoftwarePackage

compressed Software PackageSize atp.Status=draft

*Element*, *[Referrable](#page-118-2)*

ActivationActionEnum

*Attribute Type Mult. Kind Note*

module Instantiation

vendor Signature Management

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take.

the packager generating the SoftwarePackage.

1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

packager's signature. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

has to be available on the target.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

4

packagerId PositiveInteger 1 attr This attribute identifies Id of the organization that provides

softwareCluster [SoftwareCluster](#page-118-0) 1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-121-0"></span>**Table A.5: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-121-2"></span>**Table A.6: StrongRevisionLabelString**

5

122 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm *Note* This meta-class represents the ability to define a definition of a UCM instantiation.

*Class* **SoftwarePackage**

[String](#page-121-0)

[StrongRevisionLabel](#page-121-0)

CryptoService Certificate

*Primitive* **StrongRevisionLabelString**

**Tags:**

*Class* **UcmModuleInstantiation**

atp.Status=draft

xml.xsd.type=string

**Tags:**atp.Status=draft

deltaPackage Applicable Version

estimated DurationOf Operation

<span id="page-121-1"></span>minimum SupportedUcm Version

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

Management

number of parallel transfers that the Ucm on the enclosing

Note that the definition of the ucmSoftwareVersion is required if the ability of the SoftwarePackage to require a

4

<span id="page-122-0"></span>**Table A.7: UcmModuleInstantiation**

*Note* This meta-class represents the ability to define a vehicle package for executing an update campaign.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-116-2)*, *MultilanguageReferrable*, *Packageable*

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Machine is allowed to create. **Tags:**atp.Status=draft

0..1 attr This attribute defines the software version of the UCM on

minimum version of the UCM is utilized.

\* aggr This aggregation provides the ability to configure the necessary driver notifications.

the UCM Master for this VehiclePackage.

the UCM Master for this VehiclePackage.

1 ref This reference identifies the certificate that represents the

campaign based on the VehiclePackage is going to take.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

packager's signature. **Tags:**atp.Status=draft

Package is stored. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the maximum supported version of

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

repository UriString 0..1 attr This attribute identifies the repository where the Vehicle

VehicleRolloutStep \* aggr This represents the rollout qualification.

5

123 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

PositiveInteger 0..1 attr This attribute supports the configuration of the maximum

this platform.

*Base ARObject*, *AdaptiveModuleInstantiation*, *[Identifiable](#page-116-2)*, *MultilanguageReferrable*, *NonOsModule*

identifier String 1 attr This represents the identification of a UCM.

*Class* **UcmModuleInstantiation**

[String](#page-121-0)

*Class* **VehiclePackage**

**Tags:**

atp.Status=draft

VehicleDriver Notification

CryptoService Certificate

*Element*, *[Referrable](#page-118-2)*

*Attribute Type Mult. Kind Note*

maxNumberOf Parallel Transfers

ucmSoftware Version

driver Notification

estimated DurationOf Campaign

maximum SupportedUcm MasterVersion

minimum SupportedUcm MasterVersion

packager Signature

rollout Qualification (ordered)

*Instantiation*, *[Referrable](#page-118-2) Attribute Type Mult. Kind Note*

[StrongRevisionLabel](#page-121-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=VehiclePackages

Management

considered in the context of the VehiclePackage.

take over the master role if the master goes down.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

UcmDescription \* ref This reference lists the fallback order of Ucms that can

Documentation 0..1 ref This reference identifies the vehicle description.

**Table A.8: VehiclePackage**

124 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

4

ucm UcmDescription \* aggr This aggregation represents the UcmDescriptions to be

*Class* **VehiclePackage**

ucmMaster Fallback (ordered)

vehicle Description Management

<span id="page-124-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

125 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-77-0) can also be used for interaction between Functional Clusters.

<span id="page-124-1"></span>**B.1 Overview**

provider.

<span id="page-124-2"></span>**B.2 Interfaces Tables**

<span id="page-124-3"></span>**B.2.1 UCM update notification**

might depend e.g. on the used Operating System.

Management

<span id="page-125-0"></span>**C Packages distribution within vehicle detailed**

UCM master *(from Actors)*

<span id="page-125-1"></span>**C.1 Collect information of present Software Clusters in vehicle**

From a regular basis, UCM master and [UCM](#page-8-2) can collect information of present [Soft](#page-8-8)[ware Clusters](#page-8-8) from the other [AUTOSAR Adaptive Platform](#page-8-1)s of the vehicle in order to be used later when communicating with [Backend](#page-8-22) and then determine if there

**Figure C.1: Collect information of Software Clusters present in vehicle from several**

In order to find out if there is a new update available from [Backend](#page-8-22) or the need to install or remove a [Software Cluster](#page-8-8), vehicle and [Backend](#page-8-22) have to share their current status and either [Backend](#page-8-22) or vehicle have to compute what [UCM Master](#page-8-13) actions are

[Backend](#page-8-22) will have the possibility to push a package into the vehicle when communi-

Communication trial between [Backend](#page-8-22) and UCM master can be done on driver's re-

126 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Adaptive platform A Adaptive platform B

:SwClusterInfoVector

GetSwClusterInfo()

**sequence examples**

are new actions (update, remove, install) required.

Diagnostic tool *(from Actors)*

**AUTOSAR Adaptive Platforms**

<span id="page-125-2"></span>**C.2 Action computation**

quest or from a scheduler.

cation is established, for instance for security purpose.

needed.

**sd** [UseCase] 1. Determine installed SWCL in vehicle [Determine installed SWCL in vehicle]

Management

AUTOSAR AP R21-11

UCM slave 1 *(from Actors)*

<span id="page-126-0"></span>**C.2.1 Pull package from Backend into vehicle**

**sd** [UseCase] 2.1 Pull package from backend [2.1 Pull package from backend]

OTA Client could regularly (scheduler or diag trigger) establish connection with backend and update whole vehicle installed SWCluters

Once connection is set with OTA Client, Backend is sending its inventory based on VIN already communicated by OTA client

transferExit(transferId)

:transferExitReturn

<span id="page-126-1"></span>**C.2.2 Push package from backend into vehicle**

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

Case where vehicle is computing the difference between [Software Cluster](#page-8-8)s ver-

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

Case where [Backend](#page-8-22) is computing the difference between [Software Cluster](#page-8-8)s ver-

127 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

sions that are present in vehicle and the ones available in [Backend](#page-8-22).

sions that are present in vehicle and the ones available in [Backend](#page-8-22).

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

128 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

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

If upgrade, Check InstalledVersion < NewVersion

checkAvailableMemory()

PackageAuthentication(PackageSignature)

ConsistencyCheck(Checksum)

CheckAvailableMemory()

PackageAuthentication (PackageSignature)

CheckVersion (Version, PreviousVersion)

UCM sub 1 *(from Actors)*

Vehicle State Manager *(from Actors)*

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

ManifestAuthentication(Signature)

TemporaryStoreVehiclePackageManifest()

TransferStart(SWCLPackageASize)

WaitApproval()

GetSwClusterDescription()

:SwDescVectorType

Get Metadata from Vehicle Package Manifest()

:SwDescVectorType

:transferId1

transferExit(transferId1)

:transferDataReturn

transferData(transferId1, block, blockCounter)

:transferExitReturn

transferExitReturn()

transferExit(TransferId2)

:transferDataReturn

**Figure C.4: Stream packages blocks from backend into targeted UCM**

129 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

transferData(transferId2, Block, BlockCounter)

:transferId2

TransferStart(SWCLPackageBSize)

<span id="page-128-0"></span>**C.3 Packages transfer from backend into targeted UCM**

**opt Vehicle Safety condition**

SafetyState(SafetyStatesVector)

subcribe(SafetyConditions)

:CampaignState = VehiclePackage\_Transferring

:SwDescVectorType

GetSwPackagesDescription()

:SwDescVectorType

DriverApproval(Approval, SafetyStates)

:CampaignState = SoftwarePackage\_Transferring

GetSwClusterDescription()

subscribe(SafetyConditions)

:CampaignState = VehiclePackage\_Transferring

:ApprovalRequired==True

:RequestedPackage == SWCLPackageAName

:SafetyState=True

TransferStart(SWCLPackageAName)

transferData(transferId1, block, BlockCounter)

:transferId

:transferDataReturn

**sd** [UseCase] 3 Distribute Software packages to UCM slaves [3 Distribute Software packages to UCM slaves]

Driver Interface *(from Actors)*

:TransferState = IDLE

TransferVehiclePackage(Size)

:transferDataReturn

:transferId transferData(transferId, block, blockCounter)

:TransferState = Transferring

transferExit(transferId)

:transferExitReturn

**opt Driver notification**

OTA Client *(from Actors)*

**loop transfer blocks**

**par Transfers**

**loop Streaming of package A**

**loop Streaming of package B**

**opt Progress check**

:TransferExitReturn

transferExit(transferId1)

transferData(transferId2, Block, BlockCounter)

:transferDataReturn

transferExit(transferId2)

:TransferState=Updating

:transferExitReturn

:CampaignState=Processing

:transferId2

TransferStart(SWCLPackageBName)

:RequestedPackage == SWCLPackageBName

:Progress

GetSwTransferProgress()

Adaptive Platform A UCM master *(from Actors)*

:CampaignState=VehiclePackage\_Transferring

Management

UCM sub 1 *(from Actors)*

UCM sub 2 *(from Actors)*

CheckSWCLAvailableMemory (SWCLPayloadSize)

ParseActionFromManifest()

ManifestConsistencyCheck()

CheckSWCLAvailableMemory (SWCLPayloadSize)

PackageIntegrityCheck()

ManifestConsistencyCheck()

ParseActionFromManifest()

PackageIntegrityCheck()

<span id="page-129-0"></span>**C.4 Package processing**

Driver Interface *(from Actors)*

**sd** [UseCase] 4 Software packages processing [4 Software packages processing]

**opt Vehicle driver notification for processing**

:CampaignState = SoftwarePackage\_Transferring

:ApprovalRequired==True

GetSwProcessProgress()

:Progress

DriverApproval(True, SafetyStates)

:SafetyStatesVector

:CampaignState = Processing

:SafetyStatesVector

:CampaignState = SoftwarePackage\_Transferring

UCM master *(from Actors)*

**par Processes packages**

**opt Vehicle safety state**

SafetyState(SafetyStatesVector)

SafetyState(SafetyStatesVector)

WaitApproval()

subscribe(SafetyConditions)

Wait for Safe conditions()

**opt Check on-going processing**

GetSwPackages(): SwClusterInfoVectorType

ProcessSwPackage(transferId1): ProcessSwPackageReturnType

GetProcessProgress(transferId1): ProcessingStatusType

:ProcessSwPackageReturn

:progress=100

ProcessSwPackage(transferId2): ProcessSwPackageReturnType

GetSwPackages(SwInfoName2): SwClusterInfoVectorType

:progress=100

**Figure C.5: Packages processing by UCMs**

130 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

GetProcessProgress(transferId2): ProcessingStatusType

**opt Check on-going processing**

**loop Until Progress = 100**

:CampaignState = Activating

**loop Until Progress = 100**

Vehicle State Manager *(from Actors)*

:CurrentStatus=ready

CheckVehicleSWCLDependencies (VehiclePackageDependencies)

ParseVehiclePackageManifest(): CampaignOrchestration, Dependencies

Subscribe(CurrentStatus)

Management

UCM sub 2 *(from Actors)*

Sw restart activation

startNewSWCLIfNeeded()

stopOldSWCLIfNeeded()

CheckPackageDependencies (SWCLDependencies)

DefineActivationMethod (Manifest or ActionMethod)

Partition activation

<span id="page-130-0"></span>**C.5 Package activation**

Driver Interface *(from Actors)*

**opt Optional Action**

**sd** [UseCase] 5 Software packages activation [5 Software packages activation]

:CampaignState=kProcessing

DriverApproval(True, SafetyStates)

ApprovalRequired=True()

:CampaignState=Processing

:CampaignState=kActivating

UCM master *(from Actors)*

**par Activations could be performed in parallel**

WaitApproval()

**opt Check Vehicle Safety conditions before/during activation**

:SafeToUpdate=True

subscribe(SafetyConditions)

:READY

:CurrentStatus = kActivating Activate(ActivationMethod)

:CurrentStatus = kVerifying

:0

:VehicleState

:CurrentStatus = kActivated

Subscribe(CurrentStatus)

UCM sub 1 *(from Actors)*

:CurrentStatus = kActivated

:CurrentStatus = kVerifying

:0

:CurrentStatus = kCleaningUp

:CurrentStatus = kIdle

**Figure C.6: Packages activation by UCMs**

131 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Finish()

Finish()

:CurrentStatus = kIdle

:CurrentStatus = kCleaningUp

VehicleChecks()

:CampaignState=kIdle

:CampaignState=Vehicle\_Checking

:READY

Subscribe(CurrentStatus)

swapPartitionAndSyncThem()

DefineActivationMethod(Manifest or ActionMethod)

CheckPackageDependencies(SWCLDependencies)

:CurrentStatus = kActivating

Activate(ActivationMethod)

Vehicle State Manager *(from Actors)*

Management

UCM sub 1 *(from Actors)*

Activate(CampaignOrchestration)

:CurrentStatus = kActivating

:READY

Subscribe(CurrentStatus)

:CurrentStatus = kRollingBack

RollBack()

:CurrentStatus = kCleaningUp

**Figure C.7: Packages rollback by UCMs**

132 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Finish()

:CurrentStatus = kRolledBack

:CurrentStatus = kVerifying

<span id="page-131-0"></span>**C.6 Package rollback**

Vehicle State Manager *(from Actors)*

OTA Client *(from Actors)*

**alt**

[UCM verify failing]

[VSM agregated verify failing]

**sd** [UseCase] 5.1 Software clusters rollback [5.1 Software clusters rollback]

Driver Interface *(from Actors)*

UCM master *(from Actors)*

:CampaignState=kActivating

:CampaignState=kIdle

:CampaignState=kCancelling

VehicleCheck(False)

:TransferState=kIdle

:TransferState=kCancelling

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

<span id="page-132-0"></span>**C.7 Campaign reporting sd** [UseCase] 6 Campaign reporting [6 Campaign reporting]

> Driver Interface *(from Actors)*

**opt Optional Action**

getCampaignHistory(timeFrom, timeTo)

:CampaignHistoryType

:CampaignHistoryType

**Figure C.8: Campaign reporting to backend**

133 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

GetCampaignHistory(timeForm, timeTo)

OTA Client *(from Actors)* Management

UCM sub 2 *(from Actors)*

<span id="page-133-0"></span>**D Security Analysis of Installation and Update**

the selected topics:

channel.

be installed.

<span id="page-133-2"></span>**D.2 Securing Calls to UCM**

tion, is additionally required.

<span id="page-133-1"></span>**D.1 Securing Software Package**

Package after the authentication is done at TransferExit.

This chapter presents a summary for the security analysis of the UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice on

UCM is responsible for applying changes of the platform and applications contained in the Software Packages it receives. Therefore, integrity and authenticity of Software Packages are critical to protect system integrity. It shall be ensured that the Software Packages are neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that Software Package resides in UCM before being activated shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Software

Information disclosure is another security threat category that might be applicable to Software Packages. Packages that contain sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and authenticity when being persisted or transmitted over a communication

Another aspect of protecting Software Update Packages is their freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Update Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can

UCM provides a very critical functionality in the platform that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to UCM, meaning only legitimate callers should be allowed to reach the UCM service interface. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the UCM interface shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of communica-

134 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

Moreover, some API methods of the UCM interface returns sensitive information about the platform. This subset (GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwPackages) shall be protected against information disclosure and should only be

A similar reasoning is applicable for securing the communication between UCM Master and its clients. Regarding protection against information disclosure, GetSwClusterInfo, SwPackageInventory and GetHistory for UCM Master shall only be called over confi-

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to UCM. The attack could block the calls to or the response from UCM. In both cases the caller of the service may assume that UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both UCM and the UCM Client consider reporting security events when same calls repeatedly received at UCM or calls repeatedly fail at the caller side. This information could potentially be picked up by Intrusion Detection Systems or Anomaly

According to the current specification, the available resources for transferring a Software Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. This scenario is also applicable to UCM Master when receiving data from its client. A similar case is possible for processing of Software Package, as the resources are only checked at the beginning but not reserved. In this regard, a solution could be to reserve the necessary resources for the Software Package transfer or processing from the beginning to prevent attacks aiming

At the same time, reserving the resources might provide opportunity to the attacker in other scenarios. The specification allows transferring multiple Software Packages in parallel. Consequently, a misbehaving or compromised client can open unlimited number of transfer sessions causing UCM to run out of resources. To cope with this

The AUTOSAR specification does not enforce any expiry time for the established transfer sessions. As a result, the resources that are hold by an ongoing session will not

135 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

scenario, a threshold for the number of parallel transfer sessions can be defined.

reachable over a channel that provides confidentiality.

<span id="page-134-0"></span>**D.3 Suppressing Call to UCM**

dential channels.

Detection Systems.

at such scenarios.

<span id="page-134-2"></span>**D.5 Zombie Sessions**

<span id="page-134-1"></span>**D.4 Resource Starvation**

Management

be released no matter how long time it takes. At the same time, in certain cases it may take a long time for larger software packages to be transferred to UCM or UCM Master, especially when they are received from external sources with weak connectivity on-the-fly. However, a timeout may be considered for such a transfer to prevent attackers from mounting denial of service attacks by long term allocation of resources.

136 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-136-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R19-11.**

<span id="page-136-2"></span>**E.1.1 Added Traceables in R19-11**

[\[SWS\\_UCM\\_00009\]](#page-57-4) [UCM](#page-8-2) exposing its identifier

[\[SWS\\_UCM\\_00163\]](#page-51-6) Action in Cleaning-up state

[\[SWS\\_UCM\\_00166\]](#page-39-5) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-39-4) Cancelling streamed packages

[\[SWS\\_UCM\\_00165\]](#page-38-2) Processing from stream

[SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing [\[SWS\\_UCM\\_00173\]](#page-78-7) UCMIdentifierType table [\[SWS\\_UCM\\_00174\]](#page-79-4) SwNameVectorType table

[\[SWS\\_UCM\\_00210\]](#page-70-1)

[\[SWS\\_UCM\\_00175\]](#page-79-5) StrongRevisionLabelString table [\[SWS\\_UCM\\_00176\]](#page-79-6) SwNameVersionType table

[\[SWS\\_UCM\\_00177\]](#page-79-7) SwNameVersionVectorType table

[\[SWS\\_UCM\\_00179\]](#page-107-2) RequiredPort VehicleStateManager [\[SWS\\_UCM\\_00180\]](#page-103-2) RequiredPort VehicleDriverApplication

ing state

[\[SWS\\_UCM\\_00178\]](#page-97-2) ProvidedPort VehiclePackageManagement

[\[SWS\\_UCM\\_00181\]](#page-97-1) ProvidedInterface VehiclePackageManagement [\[SWS\\_UCM\\_00182\]](#page-103-1) RequiredInterface VehicleDriverApplication [\[SWS\\_UCM\\_00183\]](#page-107-1) RequiredInterface VehicleStateManager

Transferring of software packages on kProcessApproving or kProcess-

5

137 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00164\]](#page-51-7) Cleaning up of Software Packages

[\[SWS\\_UCM\\_00168\]](#page-39-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-39-7) Finishing transfer while processing from stream

[SWS\_UCM\_00105] UCM confidential information handling

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-136-1"></span>**E.1 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00161\]](#page-41-1) Check Software Package version compatibility against [UCM](#page-8-2) version

[\[SWS\\_UCM\\_00162\]](#page-51-5) Entering the Cleaning-up state after a RevertProcessedSwPackages call

Management

4

[SWS\_UCM\_01007] Start transfer of a [Vehicle Package](#page-8-14) or [Software Package](#page-8-6)to [UCM Mas-](#page-8-13)

[SWS\_UCM\_01001] [UCM Master](#page-8-13) processes [Vehicle Package](#page-8-14) [SWS\_UCM\_01002] [UCM Master](#page-8-13) shall provide UCM services [\[SWS\\_UCM\\_01003\]](#page-56-1) [UCM Master](#page-8-13) checks states of [UCM](#page-8-2) subordinates

[\[SWS\\_UCM\\_01005\]](#page-57-5) [UCM Master](#page-8-13) is discovering [UCM](#page-8-2)s in vehicle [SWS\_UCM\_01006] [Vehicle Package](#page-8-14) transfer to [UCM Master](#page-8-13)

[\[SWS\\_UCM\\_01105\]](#page-60-4) Interaction of [UCM Master](#page-8-13) with Vehicle Driver

[SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

State Manager [SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

[SWS\_UCM\_01113] Switching vehicle into update mode

[SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain

[\[SWS\\_UCM\\_01201\]](#page-69-2) Sequential orchestration of campaigns

[\[SWS\\_UCM\\_01205\]](#page-55-3) [UCM Master](#page-8-13) internal state persistency [SWS\_UCM\_01206] Trigger on kTransferApproving state

[SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[\[SWS\\_UCM\\_01207\]](#page-70-3) Trigger on kTransferring state [SWS\_UCM\_01208] Trigger on kProcessApproving state

[\[SWS\\_UCM\\_01209\]](#page-70-4) Trigger on kProcessing state

[\[SWS\\_UCM\\_01212\]](#page-70-5) Trigger on kActivating state

[\[SWS\\_UCM\\_01114\]](#page-89-3) SafetyPolicyType table

[\[SWS\\_UCM\\_01177\]](#page-88-2) CampaignStateType table

[\[SWS\\_UCM\\_01203\]](#page-69-0) CampaignState field

[\[SWS\\_UCM\\_01204\]](#page-70-2) Initial state

[ter](#page-8-13)

[SWS\_UCM\_01004] Only one [UCM Master](#page-8-13) shall be active per network domain

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-8-14) to [UCM Master](#page-8-13) [SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-8-14) to [UCM Master](#page-8-13) [SWS\_UCM\_01010] Delete a [Vehicle Package](#page-8-14) transferred to [UCM Master](#page-8-13)

[\[SWS\\_UCM\\_01101\]](#page-59-0) Provide information of installed [Software Clusters](#page-8-8) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-8-8) in [Backend](#page-8-22) [\[SWS\\_UCM\\_01103\]](#page-60-1) Inform [Backend](#page-8-22) of needed [Software Clusters](#page-8-8) for an update

[\[SWS\\_UCM\\_01107\]](#page-61-7) [UCM Master](#page-8-13) provides progress information to Vehicle Driver

[\[SWS\\_UCM\\_01109\]](#page-61-4) Vehicle State Manager shall provide to [UCM Master](#page-8-13) a safety state

5

138 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[UCM Master](#page-8-13) shall be able to set the safety policy to be computed by Vehicle

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

**Number Heading**

[\[SWS\\_UCM\\_01110\]](#page-61-5)

Management

4

[\[SWS\\_UCM\\_01220\]](#page-71-3) Transition from kIdle state to kVehiclePackageTransferring state [\[SWS\\_UCM\\_01221\]](#page-71-4) Transition from kVehiclePackageTransferring state to kIdle state

[SWS\_UCM\_01223] Transition from kVehiclePackageTransferring state to kTransferAp-

[SWS\_UCM\_01224] Transition from kTransferApproving state to kTransferring state

[SWS\_UCM\_01226] Transition from kTransferring state to kTransferApproving state

[SWS\_UCM\_01230] Transition from kTransferring state to kProcessApproving state [SWS\_UCM\_01231] Transition from kProcessApproving state to kProcessing state

[SWS\_UCM\_01233] Transition from kProcessing state to kProcessApproving state

[SWS\_UCM\_01235] Transition from kProcessing state to kActivateApproving state

[SWS\_UCM\_01237] Transition from kActivateApproving state to kActivating state

5

139 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[\[SWS\\_UCM\\_01228\]](#page-71-7) Transition from kTransferring state to kProcessing state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[\[SWS\\_UCM\\_01234\]](#page-72-0) Transition from kProcessing state to kActivating state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state [\[SWS\\_UCM\\_01239\]](#page-72-2) Transition from kActivating state to kRollingBack state [\[SWS\\_UCM\\_01240\]](#page-72-3) Transition from kActivating state to kVehicleChecking state [\[SWS\\_UCM\\_01241\]](#page-72-4) Transition from kVehicleChecking state to kRollingBack state

[\[SWS\\_UCM\\_01242\]](#page-72-5) Transition from kVehicleChecking state to kIdle state [\[SWS\\_UCM\\_01243\]](#page-72-6) Transition from kRollingBack state to kIdle state [\[SWS\\_UCM\\_01244\]](#page-73-6) Cancellation of an update campaign shall be possible

[SWS\_UCM\_01245] Cancellation during activation shall be possible [\[SWS\\_UCM\\_01246\]](#page-72-7) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01247\]](#page-73-4) Method to read History Report [\[SWS\\_UCM\\_01248\]](#page-73-5) Content of History Report

[\[SWS\\_UCM\\_01301\]](#page-75-3) [Vehicle Package](#page-8-14) authentication

[\[SWS\\_UCM\\_01302\]](#page-75-4) [Vehicle Package](#page-8-14) authentication failure

[\[SWS\\_UCM\\_01236\]](#page-72-1) Transition from kProcessing state to kIdle state

[\[SWS\\_UCM\\_01227\]](#page-71-6) Transition from kTransferring state to kIdle state

Transition from kVehiclePackageTransferring state to kTransfer-

**Number Heading**

[\[SWS\\_UCM\\_01222\]](#page-71-5)

[\[SWS\\_UCM\\_01214\]](#page-70-6) Final action on kVehicleChecking state

[\[SWS\\_UCM\\_01218\]](#page-71-1) Transition from kIdle state to kSyncing state [\[SWS\\_UCM\\_01219\]](#page-71-2) Transition from kSyncing state to kIdle state

[\[SWS\\_UCM\\_01215\]](#page-70-7) Trigger on kRollingBack state [\[SWS\\_UCM\\_01216\]](#page-70-8) Final action on kRollingBack state [\[SWS\\_UCM\\_01217\]](#page-70-9) Monitoring of UCM subordinates

ring state

proving state

[\[SWS\\_UCM\\_01229\]](#page-71-8) SafetyPolicy while processing stream

Management

4

**Table E.1: Added Traceables in R19-11**

[\[SWS\\_UCM\\_01303\]](#page-75-1) Dependencies between [Software Packages](#page-8-6)

[SWS\_UCM\_01304] Confidential information protection

[\[SWS\\_UCM\\_00003\]](#page-40-2) Cancelling the package processing

[\[SWS\\_UCM\\_00018\]](#page-40-3) Providing Progress Information

[\[SWS\\_UCM\\_00111\]](#page-51-0) Entering the Rolled-back state [\[SWS\\_UCM\\_00112\]](#page-30-0) [Software Cluster](#page-8-8) and version

[\[SWS\\_UCM\\_00027\]](#page-44-0) Delta Package activation [\[SWS\\_UCM\\_00071\]](#page-78-5) SwNameType table

[\[SWS\\_UCM\\_00017\]](#page-41-0) Sequential [Software Package](#page-8-6) Processing

[\[SWS\\_UCM\\_00081\]](#page-49-3) Processing state of Package Management

[\[SWS\\_UCM\\_00104\]](#page-42-2) Consistency Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-30-1) [Software Cluster](#page-8-8) and version error

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-51-1) Entering the RollingBack state after a Rollback call

[\[SWS\\_UCM\\_00146\]](#page-51-3) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00149\]](#page-48-2) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00103\]](#page-53-5) Update to older [Software Cluster](#page-8-8) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-48-3) Entering the Ready state of Package Management after a Cancel call [\[SWS\\_UCM\\_00155\]](#page-51-4) Entering the RollingBack state after a failure in the Verifying state

**Table E.2: Changed Traceables in R19-11**

**Table E.3: Deleted Traceables in R19-11**

140 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

**Number Heading**

[SWS\_UCM\_00102] Update state

<span id="page-139-1"></span>**E.1.3 Deleted Traceables in R19-11**

[SWS\_UCM\_00012] Log message retrieving [SWS\_UCM\_00114] ActivateOptionType table

**Number Heading**

[SWS\_UCM\_00144] Log error

<span id="page-139-0"></span>**E.1.2 Changed Traceables in R19-11**

[\[SWS\\_UCM\\_CON-](#page-30-2)[STR\\_00001\]](#page-30-2)

Management

<span id="page-140-0"></span>**E.1.4 Added Constraints in R19-11**

<span id="page-140-1"></span>**E.1.5 Changed Constraints in R19-11**

<span id="page-140-2"></span>**E.1.6 Deleted Constraints in R19-11**

<span id="page-140-4"></span>**E.2.1 Added Traceables in R20-11**

[\[SWS\\_UCM\\_00200\]](#page-39-3) Failing authentication

[SWS\_UCM\_00201] Delta Package dependency error [\[SWS\\_UCM\\_00202\]](#page-54-2) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-36-7) [TransferData](#page-95-0) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-36-5) [TransferData](#page-95-0) IncorrectBlock

**Number Heading**

[\[SWS\\_UCM\\_00186\]](#page-81-3) [\[SWS\\_UCM\\_00187\]](#page-82-3)

<span id="page-140-3"></span>**E.2 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00190\]](#page-30-3) Reinstallation of older [Software Cluster](#page-8-8) version than previously removed

[\[SWS\\_UCM\\_00192\]](#page-25-4) [Software Cluster](#page-8-8) life-cycle state transition from kAdded to kPresent [\[SWS\\_UCM\\_00193\]](#page-25-5) [Software Cluster](#page-8-8) life-cycle state transition from kUpdated to kPresent [\[SWS\\_UCM\\_00194\]](#page-26-1) [Software Cluster](#page-8-8) life-cycle state transition from kRemoved to kPresent

5

141 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**according to AUTOSAR Release R20-11.**

[\[SWS\\_UCM\\_00184\]](#page-31-3) Persistent data clean-up after Software Cluster removal [\[SWS\\_UCM\\_00185\]](#page-53-3) Provide Software Cluster general information

[\[SWS\\_UCM\\_00191\]](#page-25-3) [Software Cluster](#page-8-8) life-cycle state kAdded

[\[SWS\\_UCM\\_00195\]](#page-25-6) [Software Cluster](#page-8-8) life-cycle state kUpdated [\[SWS\\_UCM\\_00196\]](#page-26-2) [Software Cluster](#page-8-8) life-cycle state kRemoved

[\[SWS\\_UCM\\_00197\]](#page-26-3) End of [Software Cluster](#page-8-8) life-cycle state from state kAdded [\[SWS\\_UCM\\_00198\]](#page-26-4) End of [Software Cluster](#page-8-8) life-cycle state from state kRemoved

[\[SWS\\_UCM\\_00199\]](#page-26-5) Reporting of [Software Cluster](#page-8-8) reaching end of life-cycle

none

none

none

Management

4

**Number Heading**

[\[SWS\\_UCM\\_00205\]](#page-36-6) [TransferData](#page-95-0) IncorrectSize

[\[SWS\\_UCM\\_00206\]](#page-36-2) [TransferData](#page-95-0) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-36-0) [TransferData](#page-95-0) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-36-8) [TransferData](#page-95-0) OperationNotPermitted [\[SWS\\_UCM\\_00209\]](#page-37-1) [TransferData](#page-95-0) PackageInconsistent [SWS\_UCM\_00211] [TransferData](#page-95-0) TransferInterrupted [\[SWS\\_UCM\\_00212\]](#page-37-6) [TransferExit](#page-96-1) InvalidTransferId

[\[SWS\\_UCM\\_00213\]](#page-38-3) [TransferExit](#page-96-1) InvalidPackageManifest [\[SWS\\_UCM\\_00214\]](#page-38-5) [DeleteTransfer](#page-91-1) InvalidTransferId

[\[SWS\\_UCM\\_00215\]](#page-38-6) [DeleteTransfer](#page-91-1) OperationNotPermitted

[\[SWS\\_UCM\\_00217\]](#page-42-4) [ProcessSwPackage](#page-94-0) InsufficientMemory [\[SWS\\_UCM\\_00218\]](#page-41-5) [ProcessSwPackage](#page-94-0) InvalidTransferId

[\[SWS\\_UCM\\_00219\]](#page-41-4) [ProcessSwPackage](#page-94-0) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-43-7) [GetSwProcessProgress](#page-93-1) InvalidTransferId [SWS\_UCM\_00230] [ProcessSwPackage](#page-94-0) AuthenticationFailed [\[SWS\\_UCM\\_00231\]](#page-42-1) [ProcessSwPackage](#page-94-0) IncompatibleDelta

[\[SWS\\_UCM\\_00236\]](#page-43-4) [RevertProcessedSwPackages](#page-94-1) NotAbleToRevertPackages [\[SWS\\_UCM\\_00237\]](#page-43-5) [RevertProcessedSwPackages](#page-94-1) OperationNotPermitted

5

142 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00216\]](#page-35-4) Validity of TransferId

[SWS\_UCM\_00232] [ProcessSwPackage](#page-94-0)

[\[SWS\\_UCM\\_00235\]](#page-42-6) [Cancel](#page-91-2) InvalidTransferId

[SWS\_UCM\_00233] [Cancel](#page-91-2) Operation CancelFailed [\[SWS\\_UCM\\_00234\]](#page-42-5) [Cancel](#page-91-2) OperationNotPermitted

[\[SWS\\_UCM\\_00238\]](#page-46-4) [Rollback](#page-95-2) NotAbleToRollback [\[SWS\\_UCM\\_00239\]](#page-46-5) [Rollback](#page-95-2) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-47-1) [Finish](#page-92-1) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-45-5) [Activate](#page-91-0) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-45-1) [Activate](#page-91-0) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-36-3) Too big block size received by UCM

[\[SWS\\_UCM\\_00245\]](#page-28-1) Software Cluster category

[\[SWS\\_UCM\\_00257\]](#page-32-1) Update session

[\[SWS\\_UCM\\_00258\]](#page-32-2) Update session rejected

[\[SWS\\_UCM\\_00251\]](#page-86-3) [\[SWS\\_UCM\\_00252\]](#page-86-4) [\[SWS\\_UCM\\_00253\]](#page-87-3) [\[SWS\\_UCM\\_00254\]](#page-87-4) [\[SWS\\_UCM\\_00255\]](#page-87-5) [\[SWS\\_UCM\\_00256\]](#page-86-5)

[SWS\_UCM\_00250] [TransferData](#page-95-0) AuthenticationFailed

Management

4

[\[SWS\\_UCM\\_00261\]](#page-49-8) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

[\[SWS\\_UCM\\_00260\]](#page-49-1) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[SWS\_UCM\_01012] [TransferVehiclePackage](#page-102-1) InsufficientComputationPower

[\[SWS\\_UCM\\_01011\]](#page-57-2) [TransferVehiclePackage](#page-102-1) InsufficientMemory

[\[SWS\\_UCM\\_01013\]](#page-58-2) Too big block size received by [UCM Master](#page-8-13)

[\[SWS\\_UCM\\_01118\]](#page-60-5) UCM Master waiting for vehicle driver approval [\[SWS\\_UCM\\_01119\]](#page-60-2) Report information of [Software Packages](#page-8-6)

[\[SWS\\_UCM\\_01120\]](#page-61-1) Provide [Software Packages](#page-8-6) general information

[\[SWS\\_UCM\\_01124\]](#page-64-5) Supported protocols by [D-PDU API](#page-8-26) implementation

[\[SWS\\_UCM\\_01129\]](#page-65-6) SAE J2534-1 and RP 1210a compatibility

[\[SWS\\_UCM\\_01133\]](#page-66-2) PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK) [\[SWS\\_UCM\\_01134\]](#page-66-3) Not used [D-PDU API](#page-8-26) function return codes

[\[SWS\\_UCM\\_01266\]](#page-74-1) Subordinate Not Available On The Network [\[SWS\\_UCM\\_01267\]](#page-74-2) Vehicle State Manager Communication Error [\[SWS\\_UCM\\_01268\]](#page-74-3) Vehicle Driver Interface Communication Error

[\[SWS\\_UCM\\_01269\]](#page-74-4) Campaign cancellation history

[\[SWS\\_UCM\\_01121\]](#page-64-2) Adaptive Platform interface provided for Flashing Adapter [\[SWS\\_UCM\\_01122\]](#page-64-3) Supported physical layers by [D-PDU API](#page-8-26) implementation [\[SWS\\_UCM\\_01123\]](#page-64-4) Supported application layers by [D-PDU API](#page-8-26) implementation

[\[SWS\\_UCM\\_01125\]](#page-65-2) Separation of [D-PDU API](#page-8-26)-Software with the [MVCI](#page-8-27) protocol module firmware

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_STOP\_MSG\_FILTER)

5

143 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00259\]](#page-47-2) Ending the update session

[\[SWS\\_UCM\\_00262\]](#page-50-2) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-50-3) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-51-8) Update verification rejected

[\[SWS\\_UCM\\_01014\]](#page-58-6) Packages transferring sequence [\[SWS\\_UCM\\_01015\]](#page-58-3) Invalid Vehicle Package manifest

[\[SWS\\_UCM\\_01117\]](#page-60-3) UCM Master [SafetyState](#page-104-1) field

[\[SWS\\_UCM\\_01016\]](#page-58-4) Invalid Package Manifest [\[SWS\\_UCM\\_01017\]](#page-58-5) RequestedPackage field

[\[SWS\\_UCM\\_01126\]](#page-65-3) Root description file ([RDF](#page-8-29)) [\[SWS\\_UCM\\_01127\]](#page-65-4) Module Description File ([MDF](#page-8-30)) [\[SWS\\_UCM\\_01128\]](#page-65-5) Symbolic names and IDs

[\[SWS\\_UCM\\_01130\]](#page-65-7) ComPrimitives in RawMode [\[SWS\\_UCM\\_01131\]](#page-66-0) PDUIoCtl(PDU\_IOCTL\_RESET)

[\[SWS\\_UCM\\_01265\]](#page-69-1) TransferState field

[\[SWS\\_UCM\\_01132\]](#page-66-1)

[\[SWS\\_UCM\\_01178\]](#page-88-3)

Management

4

UCM confidential information handling

Exclusive use of Vehicle Driver Interface

Exclusive use of Vehicle State Manager

Switching vehicle into update mode

Flashing Adapter provided interface

Unsupported safety policy by Vehicle driver interface

Unsupported safety policy by Vehicle State Manager

**Table E.4: Added Traceables in R20-11**

5

144 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-54-3)[STR\\_00002\]](#page-54-3)

[\[SWS\\_UCM\\_CON-](#page-61-3)[STR\\_00003\]](#page-61-3)

[\[SWS\\_UCM\\_CON-](#page-61-6)[STR\\_00004\]](#page-61-6)

[\[SWS\\_UCM\\_CON-](#page-62-2)[STR\\_00005\]](#page-62-2)

[\[SWS\\_UCM\\_CON-](#page-62-3)[STR\\_00006\]](#page-62-3)

[\[SWS\\_UCM\\_CON-](#page-62-6)[STR\\_00007\]](#page-62-6)

[\[SWS\\_UCM\\_CON-](#page-62-7)[STR\\_00008\]](#page-62-7)

[\[SWS\\_UCM\\_CON-](#page-62-4)[STR\\_00009\]](#page-62-4)

[SWS\_UCM\_CON-

[\[SWS\\_UCM\\_CON-](#page-63-0)[STR\\_00011\]](#page-63-0)

[\[SWS\\_UCM\\_00031\]](#page-78-6) [\[SWS\\_UCM\\_00032\]](#page-80-5) [\[SWS\\_UCM\\_00038\]](#page-80-3)

[\[SWS\\_UCM\\_01270\]](#page-73-7) New campaign disabling [\[SWS\\_UCM\\_01271\]](#page-73-8) New campaign enabling [\[SWS\\_UCM\\_01305\]](#page-75-2) [Vehicle Package](#page-8-14) format

[\[SWS\\_UCM\\_01306\]](#page-75-0) [TransferExit](#page-101-0) Invalid package manifest

Safety state change

Safety policy change

STR\_00010] UCM Client update sequence

[\[SWS\\_UCM\\_00018\]](#page-40-3) Providing Progress Information [\[SWS\\_UCM\\_00020\]](#page-46-3) Finishing the packages activation [\[SWS\\_UCM\\_00025\]](#page-44-3) Activation of [SoftwareCluster](#page-118-0)s

[\[SWS\\_UCM\\_00028\]](#page-34-0) [Software Package](#page-8-6) Authentication

[\[SWS\\_UCM\\_00029\]](#page-41-2) Consistency Check of Manifest

<span id="page-143-0"></span>**E.2.2 Changed Traceables in R20-11**

[\[SWS\\_UCM\\_00026\]](#page-45-2) Dependency Check [\[SWS\\_UCM\\_00027\]](#page-44-0) Delta Package activation

**Number Heading**

Management

4

[\[SWS\\_UCM\\_00069\]](#page-34-1) Report information on [Software Packages](#page-8-6)

[\[SWS\\_UCM\\_00098\]](#page-36-1) [Software Package](#page-8-6) Authentication failure

[\[SWS\\_UCM\\_00088\]](#page-34-4) Preparation of data transfer [\[SWS\\_UCM\\_00092\]](#page-37-3) Software Package integrity

[\[SWS\\_UCM\\_00110\]](#page-45-4) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-51-0) Entering the kRolled-Back state [\[SWS\\_UCM\\_00112\]](#page-30-0) [Software Cluster](#page-8-8) and version

[\[SWS\\_UCM\\_00130\]](#page-30-1) [Software Cluster](#page-8-8) and version error

[\[SWS\\_UCM\\_00145\]](#page-34-5) Sequential order of data transfer

[\[SWS\\_UCM\\_00158\]](#page-52-5) Cleanup of interrupted actions

[\[SWS\\_UCM\\_00165\]](#page-38-2) Processing from stream

[\[SWS\\_UCM\\_00148\]](#page-37-5) Transfer sequence order

[\[SWS\\_UCM\\_00107\]](#page-44-1) Activated state

[\[SWS\\_UCM\\_00115\]](#page-52-7) History

[\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00132\]](#page-84-4) [\[SWS\\_UCM\\_00133\]](#page-84-5) [\[SWS\\_UCM\\_00134\]](#page-85-2) [\[SWS\\_UCM\\_00135\]](#page-85-3) [\[SWS\\_UCM\\_00136\]](#page-108-5)

[\[SWS\\_UCM\\_00084\]](#page-49-5) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-50-0) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-51-1) Entering the kRolling-Back state after a Rollback call

[\[SWS\\_UCM\\_00137\]](#page-39-2) Processing several update [Software Packages](#page-8-6)

[\[SWS\\_UCM\\_00147\]](#page-52-3) Return to the Idle state from Cleaning-up state

[\[SWS\\_UCM\\_00149\]](#page-48-2) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-49-7) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-50-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00151\]](#page-48-3) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-51-4) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-51-5) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-94-1) call

5

145 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00040\]](#page-81-2) [\[SWS\\_UCM\\_00044\]](#page-84-3)

[\[SWS\\_UCM\\_00071\]](#page-78-5) [\[SWS\\_UCM\\_00073\]](#page-90-4) [\[SWS\\_UCM\\_00077\]](#page-83-3) [\[SWS\\_UCM\\_00078\]](#page-83-4) [\[SWS\\_UCM\\_00079\]](#page-83-5) Management

4

**Number Heading**

[\[SWS\\_UCM\\_00173\]](#page-78-7) [\[SWS\\_UCM\\_00174\]](#page-79-4) [\[SWS\\_UCM\\_00175\]](#page-79-5) [\[SWS\\_UCM\\_00176\]](#page-79-6) [\[SWS\\_UCM\\_00177\]](#page-79-7) [\[SWS\\_UCM\\_00178\]](#page-97-2) [\[SWS\\_UCM\\_00179\]](#page-107-2) [\[SWS\\_UCM\\_00180\]](#page-103-2) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1)

[\[SWS\\_UCM\\_01114\]](#page-89-3) [\[SWS\\_UCM\\_01177\]](#page-88-2)

[\[SWS\\_UCM\\_01222\]](#page-71-5)

[\[SWS\\_UCM\\_00166\]](#page-39-5) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-39-4) Cancelling streamed packages

[\[SWS\\_UCM\\_00168\]](#page-39-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-39-7) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00210\]](#page-70-1) Transferring of software packages on kProcessing state

[SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-8-14) to [UCM Master](#page-8-13) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-8-6) to [UCM Master](#page-8-13)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-8-14) transferred to [UCM Master](#page-8-13)

[\[SWS\\_UCM\\_01101\]](#page-59-0) Provide information of installed [Software Clusters](#page-8-8) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-8-8) in [Backend](#page-8-22) [\[SWS\\_UCM\\_01103\]](#page-60-1) Inform [Backend](#page-8-22) of needed [Software Clusters](#page-8-8) for an update

[\[SWS\\_UCM\\_01107\]](#page-61-7) [UCM Master](#page-8-13) provides progress information to Vehicle Driver

[\[SWS\\_UCM\\_01207\]](#page-70-3) Trigger on kSoftwarePackage\_Transferring state

warePackage\_Transferring state

[\[SWS\\_UCM\\_01221\]](#page-71-4) Transition from kVehiclePackageTransferring state to kIdle state

[\[SWS\\_UCM\\_01227\]](#page-71-6) Transition from kSoftwarePackage\_Transferring state to kIdle state 5

146 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Transition from kVehiclePackageTransferring state to kSoft-

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-8-14) or [Software Package](#page-8-6) to [UCM Mas-](#page-8-13)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-8-14) or [Software Package](#page-8-6) to [UCM](#page-8-13)

[\[SWS\\_UCM\\_01003\]](#page-56-1) [UCM Master](#page-8-13) checks states of [UCM](#page-8-2) subordinates

[\[SWS\\_UCM\\_01105\]](#page-60-4) Interaction of [UCM Master](#page-8-13) with Vehicle Driver

[\[SWS\\_UCM\\_01109\]](#page-61-4) [UCM Master](#page-8-13) provides a safety policy interface

[ter](#page-8-13)

[Master](#page-8-13)

[\[SWS\\_UCM\\_01110\]](#page-61-5) [UCM Master](#page-8-13) SafetyState method

[\[SWS\\_UCM\\_01203\]](#page-69-0) CampaignState field

Management

4

[\[SWS\\_UCM\\_01234\]](#page-72-0) Transition from kProcessing state to kActivating state

[\[SWS\\_UCM\\_01239\]](#page-72-2) Transition from kActivating state to kCancelling state

[\[SWS\\_UCM\\_01240\]](#page-72-3) Transition from kActivating state to kVehicleChecking state

**Table E.5: Changed Traceables in R20-11**

[\[SWS\\_UCM\\_01236\]](#page-72-1) Transition from kProcessing state to kIdle state

[\[SWS\\_UCM\\_01244\]](#page-73-6) Cancellation of an update campaign shall be possible

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[SWS\_UCM\_00141] [UCM](#page-8-2) insufficient memory for parallel data transfer [SWS\_UCM\_00142] Prevent software from blocking the Rollback operation

5

147 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01245] Cancellation during activation shall be possible [\[SWS\\_UCM\\_01246\]](#page-72-7) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01302\]](#page-75-4) [Vehicle Package](#page-8-14) authentication failure

Transition from kSoftwarePackage\_Transferring state to kProcess-

**Number Heading**

ing state [\[SWS\\_UCM\\_01229\]](#page-71-8) SafetyPolicy while processing stream

[\[SWS\\_UCM\\_01247\]](#page-73-4) Method to read History Report

<span id="page-146-0"></span>**E.2.3 Deleted Traceables in R20-11**

[SWS\_UCM\_00011] Updating persisted data [SWS\_UCM\_00041] LogLevelType table [SWS\_UCM\_00042] LogEntryType table [SWS\_UCM\_00043] LogVectorType table

[SWS\_UCM\_00091] Successful data transfer

[SWS\_UCM\_00102] Update state

[SWS\_UCM\_00124] Verify State

[SWS\_UCM\_00143] Log level setting

[SWS\_UCM\_00128]

[SWS\_UCM\_00096] Entering the Rolled-back state

[SWS\_UCM\_00105] UCM confidential information handling

[SWS\_UCM\_00108] Execution of the update software

[SWS\_UCM\_00113] Rollback of persisted data

[SWS\_UCM\_00156] Procurement of Checksum

**Number Heading**

[SWS\_UCM\_01304] Confidential information protection

[\[SWS\\_UCM\\_01228\]](#page-71-7)

[\[SWS\\_UCM\\_CON-](#page-30-2)[STR\\_00001\]](#page-30-2)

Management

4

[SWS\_UCM\_01223] Transition from kVehiclePackageTransferring state to kTransferAp-

[SWS\_UCM\_01224] Transition from kTransferApproving state to kTransferring state

[SWS\_UCM\_01226] Transition from kTransferring state to kTransferApproving state [SWS\_UCM\_01230] Transition from kTransferring state to kProcessApproving state [SWS\_UCM\_01231] Transition from kProcessApproving state to kProcessing state

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state

[SWS\_UCM\_01233] Transition from kProcessing state to kProcessApproving state [SWS\_UCM\_01235] Transition from kProcessing state to kActivateApproving state [SWS\_UCM\_01237] Transition from kActivateApproving state to kActivating state

**Table E.6: Deleted Traceables in R20-11**

148 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing

[SWS\_UCM\_01002] [UCM Master](#page-8-13) shall provide UCM services [SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

[SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

proving state

<span id="page-147-0"></span>**E.2.4 Added Constraints in R20-11**

<span id="page-147-1"></span>**E.2.5 Changed Constraints in R20-11**

<span id="page-147-2"></span>**E.2.6 Deleted Constraints in R20-11**

none

none

none

[SWS\_UCM\_01113] Switching vehicle into update mode [SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain [SWS\_UCM\_01206] Trigger on kTransferApproving state [SWS\_UCM\_01208] Trigger on kProcessApproving state [SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

Management

<span id="page-148-0"></span>**E.3 Constraint and Specification Item History of this document**

Persistent data clean-up after Software Cluster update that removes a

**according to AUTOSAR Release R21-11.**

[\[SWS\\_UCM\\_00265\]](#page-49-2) state transition due to [ProcessSwPackage](#page-94-0) error [\[SWS\\_UCM\\_00266\]](#page-49-0) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00270\]](#page-52-6) UCM internal state persistency [\[SWS\\_UCM\\_00271\]](#page-53-7) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00278\]](#page-42-7) [Cancel](#page-91-2) error handling order

[\[SWS\\_UCM\\_00280\]](#page-45-6) [Activate](#page-91-0) VerificationFailed [\[SWS\\_UCM\\_00281\]](#page-44-4) [Activate](#page-91-0) error handling order [\[SWS\\_UCM\\_00282\]](#page-46-2) [Rollback](#page-95-2) error handling order

[\[SWS\\_UCM\\_00275\]](#page-35-3) [TransferData](#page-95-0) error handling order [\[SWS\\_UCM\\_00276\]](#page-37-4) [TransferExit](#page-96-1) error handling order [\[SWS\\_UCM\\_00277\]](#page-40-4) [ProcessSwPackage](#page-94-0) error handling order

[\[SWS\\_UCM\\_00283\]](#page-38-4) [DeleteTransfer](#page-91-1) error handling order

[Finish](#page-92-1) call

[\[SWS\\_UCM\\_00289\]](#page-36-4) [TransferData](#page-95-0) TransferFailed

[\[SWS\\_UCM\\_01272\]](#page-62-1) [VehicleCheck](#page-107-6) call not permitted

[\[SWS\\_UCM\\_01273\]](#page-73-2) [CancelCampaign](#page-98-4) [CancelFailed](#page-109-26) error

[\[SWS\\_UCM\\_01019\]](#page-55-4) [UCM Master](#page-8-13) initialization

[\[SWS\\_UCM\\_00272\]](#page-33-1) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-54-4) [UCM](#page-8-2) initialization

[\[SWS\\_UCM\\_00267\]](#page-42-3) Error when checksum is not recognised at processing time

[\[SWS\\_UCM\\_00279\]](#page-43-6) [RevertProcessedSwPackages](#page-94-1) error handling order

[kPresent](#page-83-7) in case of [Finish](#page-92-1) call

[\[SWS\\_UCM\\_01018\]](#page-57-3) [TransferVehiclePackage](#page-102-1) [BusyWithCampaign](#page-109-24)

[\[SWS\\_UCM\\_01135\]](#page-61-2) Get Software Clusters descriptions from a vehicle

[\[SWS\\_UCM\\_00285\]](#page-41-3) Removing or updating a [Software Cluster](#page-8-8) not existing in the [Machine](#page-8-5)

5

149 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Software Cluster](#page-8-8) life-cycle state transition from [kRemoved](#page-83-9) to

End of [Software Cluster](#page-8-8) life-cycle state from state [kAdded](#page-83-6) in case of

<span id="page-148-1"></span>**E.3.1 Added Traceables in R21-11**

**Number Heading**

[\[SWS\\_UCM\\_00268\]](#page-82-4) [\[SWS\\_UCM\\_00269\]](#page-82-5)

[\[SWS\\_UCM\\_00273\]](#page-31-4)

[\[SWS\\_UCM\\_00286\]](#page-26-6)

[\[SWS\\_UCM\\_00287\]](#page-26-7)

[\[SWS\\_UCM\\_00288\]](#page-108-8)

[\[SWS\\_UCM\\_01136\]](#page-89-4) [\[SWS\\_UCM\\_01137\]](#page-90-6) [\[SWS\\_UCM\\_01138\]](#page-89-5) Management

4

Software Package and Software Cluster shortNames

**Table E.7: Added Traceables in R21-11**

Entering the Ready state of Package Management after a successful

[\[SWS\\_UCM\\_01274\]](#page-73-3) [CancelCampaign](#page-98-4) [OperationNotPermitted](#page-109-3) error

Confidential information protection

Trigger on [kVehicleChecking](#page-88-8) state

**Number Heading**

<span id="page-149-0"></span>**E.3.2 Changed Traceables in R21-11**

[\[SWS\\_UCM\\_00004\]](#page-53-2) Report software information [\[SWS\\_UCM\\_00009\]](#page-57-4) [UCM](#page-8-2) exposing its identifier

[\[SWS\\_UCM\\_00020\]](#page-46-3) Finishing the packages activation

[\[SWS\\_UCM\\_00080\]](#page-48-0) Idle state of Package Management

[\[SWS\\_UCM\\_00092\]](#page-37-3) Software Package integrity

[\[SWS\\_UCM\\_00107\]](#page-44-1) Activated state

[\[SWS\\_UCM\\_00115\]](#page-52-7) History

[\[SWS\\_UCM\\_00104\]](#page-42-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-30-1) [Software Cluster](#page-8-8) and version error

[\[SWS\\_UCM\\_00110\]](#page-45-4) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-51-0) Entering the [kRollingBack](#page-84-14) state

[\[SWS\\_UCM\\_00127\]](#page-51-2) Finishing update sequence

[\[SWS\\_UCM\\_00081\]](#page-49-3) Processing state of Package Management

processing operation

[\[SWS\\_UCM\\_00084\]](#page-49-5) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-50-0) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-51-1) Entering the [kRollingBack](#page-84-14) state after a Rollback call

[\[SWS\\_UCM\\_00103\]](#page-53-5) Update to older [Software Cluster](#page-8-8) version than currently present

5

150 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00017\]](#page-41-0) Sequential [Software Package](#page-8-6) Processing

**Number Heading**

[\[SWS\\_UCM\\_00030\]](#page-53-4) Report changes

[\[SWS\\_UCM\\_00039\]](#page-80-4) [\[SWS\\_UCM\\_00044\]](#page-84-3) [\[SWS\\_UCM\\_00078\]](#page-83-4)

[\[SWS\\_UCM\\_00083\]](#page-49-4)

[\[SWS\\_UCM\\_-](#page-29-0) [CONSTR\\_00012\]](#page-29-0) [\[SWS\\_UCM\\_-](#page-76-1) [CONSTR\\_00013\]](#page-76-1)

[\[SWS\\_UCM\\_-](#page-30-4) [CONSTR\\_00014\]](#page-30-4)

[\[SWS\\_UCM\\_-](#page-62-5) [CONSTR\\_00015\]](#page-62-5) Management

4

[\[SWS\\_UCM\\_00151\]](#page-48-3) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-51-4) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-51-5) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-94-1) call

Entering the Ready state of Package Management after a missing

Reinstallation of older [Software Cluster](#page-8-8) version than previously

[Software Cluster](#page-8-8) life-cycle state transition from [kUpdated](#page-83-8) to

[Software Cluster](#page-8-8) life-cycle state transition from [kRemoved](#page-83-9) to [kPresent](#page-83-7) in case of [RevertProcessedSwPackages](#page-94-1) call

End of [Software Cluster](#page-8-8) life-cycle state from state [kAdded](#page-83-6) in case of

[\[SWS\\_UCM\\_00192\]](#page-25-4) [Software Cluster](#page-8-8) life-cycle state transition from [kAdded](#page-83-6) to [kPresent](#page-83-7)

5

151 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00146\]](#page-51-3) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00147\]](#page-52-3) Return to the Idle state from Cleaning-up state [\[SWS\\_UCM\\_00149\]](#page-48-2) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-49-7) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-50-1) Entering the Verifying state of Package Management

dependency

[\[SWS\\_UCM\\_00163\]](#page-51-6) Action in Cleaning-up state

[\[SWS\\_UCM\\_00164\]](#page-51-7) Cleaning up of Software Packages [\[SWS\\_UCM\\_00166\]](#page-39-5) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-39-4) Cancelling streamed packages

removed

[kPresent](#page-83-7)

[\[SWS\\_UCM\\_00200\]](#page-39-3) Failing authentication

[\[SWS\\_UCM\\_00168\]](#page-39-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-39-7) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00185\]](#page-53-3) Provide [SoftwareCluster](#page-118-0) general information

[\[SWS\\_UCM\\_00191\]](#page-25-3) [Software Cluster](#page-8-8) life-cycle state [kAdded](#page-83-6)

[\[SWS\\_UCM\\_00195\]](#page-25-6) [Software Cluster](#page-8-8) life-cycle state [kUpdated](#page-83-8) [\[SWS\\_UCM\\_00196\]](#page-26-2) [Software Cluster](#page-8-8) life-cycle state [kRemoved](#page-83-9)

[RevertProcessedSwPackages](#page-94-1) call [\[SWS\\_UCM\\_00198\]](#page-26-4) End of [Software Cluster](#page-8-8) life-cycle state from state [kRemoved](#page-83-9)

**Number Heading**

[\[SWS\\_UCM\\_00131\]](#page-90-5) [\[SWS\\_UCM\\_00133\]](#page-84-5) [\[SWS\\_UCM\\_00134\]](#page-85-2) [\[SWS\\_UCM\\_00136\]](#page-108-5)

[\[SWS\\_UCM\\_00152\]](#page-49-6)

[\[SWS\\_UCM\\_00176\]](#page-79-6) [\[SWS\\_UCM\\_00181\]](#page-97-1) [\[SWS\\_UCM\\_00182\]](#page-103-1) [\[SWS\\_UCM\\_00183\]](#page-107-1)

[\[SWS\\_UCM\\_00186\]](#page-81-3)

[\[SWS\\_UCM\\_00190\]](#page-30-3)

[\[SWS\\_UCM\\_00193\]](#page-25-5)

[\[SWS\\_UCM\\_00194\]](#page-26-1)

[\[SWS\\_UCM\\_00197\]](#page-26-3)

Management

4

**Number Heading**

[\[SWS\\_UCM\\_00251\]](#page-86-3) [\[SWS\\_UCM\\_00252\]](#page-86-4) [\[SWS\\_UCM\\_00253\]](#page-87-3) [\[SWS\\_UCM\\_00254\]](#page-87-4) [\[SWS\\_UCM\\_00255\]](#page-87-5)

[\[SWS\\_UCM\\_01114\]](#page-89-3)

[\[SWS\\_UCM\\_01132\]](#page-66-1)

[\[SWS\\_UCM\\_00257\]](#page-32-1) Update session

[\[SWS\\_UCM\\_00258\]](#page-32-2) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-47-2) Ending the update session

[\[SWS\\_UCM\\_00262\]](#page-50-2) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-50-3) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-51-8) Update verification rejected

[\[SWS\\_UCM\\_01015\]](#page-58-3) Invalid Vehicle Package manifest

[\[SWS\\_UCM\\_01117\]](#page-60-3) UCM Master [SafetyState](#page-104-1) field

[\[SWS\\_UCM\\_01109\]](#page-61-4) [UCM Master](#page-8-13) provides a safety interface

[\[SWS\\_UCM\\_01118\]](#page-60-5) UCM Master waiting for vehicle driver approval

[\[SWS\\_UCM\\_01016\]](#page-58-4) Invalid Package Manifest

[\[SWS\\_UCM\\_01203\]](#page-69-0) CampaignState field

[\[SWS\\_UCM\\_01204\]](#page-70-2) Initial state

[\[SWS\\_UCM\\_00209\]](#page-37-1) [TransferData](#page-95-0) PackageInconsistent

[\[SWS\\_UCM\\_00214\]](#page-38-5) [DeleteTransfer](#page-91-1) InvalidTransferId

[\[SWS\\_UCM\\_00239\]](#page-46-5) [Rollback](#page-95-2) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-47-1) [Finish](#page-92-1) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-45-5) [Activate](#page-91-0) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-45-1) [Activate](#page-91-0) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-36-3) Too big block size received by UCM

[\[SWS\\_UCM\\_00213\]](#page-38-3) [TransferExit](#page-96-1) [InvalidPackageManifest](#page-109-0)

[\[SWS\\_UCM\\_00215\]](#page-38-6) [DeleteTransfer](#page-91-1) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-43-7) [GetSwProcessProgress](#page-93-1) InvalidTransferId

[\[SWS\\_UCM\\_00210\]](#page-70-1) Transferring of software packages on [kProcessing](#page-88-6) state

[\[SWS\\_UCM\\_00237\]](#page-43-5) [RevertProcessedSwPackages](#page-94-1) OperationNotPermitted

[\[SWS\\_UCM\\_00260\]](#page-49-1) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[\[SWS\\_UCM\\_01003\]](#page-56-1) [UCM Master](#page-8-13) checks states of [UCM](#page-8-2) subordinates [\[SWS\\_UCM\\_01011\]](#page-57-2) [TransferVehiclePackage](#page-102-1) InsufficientMemory

[\[SWS\\_UCM\\_00261\]](#page-49-8) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

[\[SWS\\_UCM\\_01103\]](#page-60-1) Inform [Backend](#page-8-22) of needed [Software Packages](#page-8-6) for an update

PDU\_IOCTL\_STOP\_MSG\_FILTER)

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(

PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(

5

152 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

4

[\[SWS\\_UCM\\_01220\]](#page-71-3) Transition from [kIdle](#page-88-9) state to [kVehiclePackageTransferring](#page-88-4) state [\[SWS\\_UCM\\_01221\]](#page-71-4) Transition from [kVehiclePackageTransferring](#page-88-4) state to [kIdle](#page-88-9) state

[kSoftwarePackage\\_Transferring](#page-88-5) state [\[SWS\\_UCM\\_01227\]](#page-71-6) Transition from [kSoftwarePackage\\_Transferring](#page-88-5) state to [kIdle](#page-88-9) state

Transition from [kVehiclePackageTransferring](#page-88-4) state to

Transition from [kSoftwarePackage\\_Transferring](#page-88-5) state to

[\[SWS\\_UCM\\_01207\]](#page-70-3) Trigger on [kSoftwarePackage\\_Transferring](#page-88-5) state

**Number Heading**

[\[SWS\\_UCM\\_01222\]](#page-71-5)

[\[SWS\\_UCM\\_01228\]](#page-71-7)

[\[SWS\\_UCM\\_-](#page-54-3) [CONSTR\\_00002\]](#page-54-3)

[\[SWS\\_UCM\\_-](#page-61-6) [CONSTR\\_00004\]](#page-61-6)

[\[SWS\\_UCM\\_-](#page-62-2) [CONSTR\\_00005\]](#page-62-2)

[\[SWS\\_UCM\\_-](#page-62-3) [CONSTR\\_00006\]](#page-62-3)

[\[SWS\\_UCM\\_-](#page-62-6) [CONSTR\\_00007\]](#page-62-6)

[\[SWS\\_UCM\\_-](#page-62-7) [CONSTR\\_00008\]](#page-62-7)

[\[SWS\\_UCM\\_01209\]](#page-70-4) Trigger on [kProcessing](#page-88-6) state [\[SWS\\_UCM\\_01212\]](#page-70-5) Trigger on [kActivating](#page-88-7) state

[\[SWS\\_UCM\\_01215\]](#page-70-7) Trigger on [kCancelling](#page-88-10) state [\[SWS\\_UCM\\_01216\]](#page-70-8) Final action on [kCancelling](#page-88-10) state [\[SWS\\_UCM\\_01217\]](#page-70-9) Monitoring of UCM subordinates

[\[SWS\\_UCM\\_01214\]](#page-70-6) Final action on [kVehicleChecking](#page-88-8) state

[\[SWS\\_UCM\\_01218\]](#page-71-1) Transition from [kIdle](#page-88-9) state to [kSyncing](#page-88-11) state [\[SWS\\_UCM\\_01219\]](#page-71-2) Transition from [kSyncing](#page-88-11) state to [kIdle](#page-88-9) state

[kProcessing](#page-88-6) state [\[SWS\\_UCM\\_01229\]](#page-71-8) SafetyConditions while processing stream

[\[SWS\\_UCM\\_01234\]](#page-72-0) Transition from [kProcessing](#page-88-6) state to [kActivating](#page-88-7) state [\[SWS\\_UCM\\_01236\]](#page-72-1) Transition from [kProcessing](#page-88-6) state to [kCancelling](#page-88-10) state [\[SWS\\_UCM\\_01239\]](#page-72-2) Transition from [kActivating](#page-88-7) state to [kCancelling](#page-88-10) state

[\[SWS\\_UCM\\_01242\]](#page-72-5) Transition from [kVehicleChecking](#page-88-8) state to [kIdle](#page-88-9) state

UCM confidential information handling

Exclusive use of Vehicle State Manager

Switching vehicle into update mode

Unsupported safety by Vehicle driver interface

Unsupported safety conditions by Vehicle State Manager

5

153 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_01243\]](#page-72-6) Transition from [kCancelling](#page-88-10) state to [kIdle](#page-88-9) state [\[SWS\\_UCM\\_01244\]](#page-73-6) Cancellation of an update campaign shall be possible

[\[SWS\\_UCM\\_01246\]](#page-72-7) Unreachable UCM during update campaign

Safety state change

[\[SWS\\_UCM\\_01247\]](#page-73-4) Method to read History Report

[\[SWS\\_UCM\\_01265\]](#page-69-1) TransferState field

[\[SWS\\_UCM\\_01270\]](#page-73-7) New campaign disabling

[\[SWS\\_UCM\\_01240\]](#page-72-3) Transition from [kActivating](#page-88-7) state to kVehicleChecking state [\[SWS\\_UCM\\_01241\]](#page-72-4) Transition from [kVehicleChecking](#page-88-8) state to [kCancelling](#page-88-10) state

Management

4

**Table E.8: Changed Traceables in R21-11**

Safety condition change

**Number Heading**

**Number Heading**

<span id="page-153-0"></span>**E.3.3 Deleted Traceables in R21-11**

[SWS\_UCM\_00093] Transfer sequence

[SWS\_UCM\_00232] [ProcessSwPackage](#page-94-0)

[SWS\_UCM\_00201] Delta Package dependency error [SWS\_UCM\_00211] [TransferData](#page-95-0) TransferInterrupted

[SWS\_UCM\_00233] [Cancel](#page-91-2) Operation CancelFailed [SWS\_UCM\_00250] [TransferData](#page-95-0) AuthenticationFailed

[Master](#page-8-13)

[Master](#page-8-13)

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[SWS\_UCM\_01304] Confidential information protection

CONSTR\_00010] UCM Client update sequence

<span id="page-153-1"></span>**E.3.4 Added Constraints in R21-11**

<span id="page-153-2"></span>**E.3.5 Changed Constraints in R21-11**

[SWS\_UCM\_01245] Cancellation during activation shall be possible

[SWS\_UCM\_00230] [ProcessSwPackage](#page-94-0) AuthenticationFailed

[SWS\_UCM\_01001] [UCM Master](#page-8-13) processes [Vehicle Package](#page-8-14)

[SWS\_UCM\_01004] Only one [UCM Master](#page-8-13) shall be active per network domain [SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-8-14) to [UCM Master](#page-8-13) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-8-6) to [UCM Master](#page-8-13)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-8-14) transferred to [UCM Master](#page-8-13) [SWS\_UCM\_01012] [TransferVehiclePackage](#page-102-1) InsufficientComputationPower [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-8-8) in [Backend](#page-8-22)

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-8-14) or [Software Package](#page-8-6) to [UCM](#page-8-13)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-8-14) or [Software Package](#page-8-6) to [UCM](#page-8-13)

**Table E.9: Deleted Traceables in R21-11**

154 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_-](#page-62-4) [CONSTR\\_00009\]](#page-62-4)

[SWS\_UCM\_-

none

none

Management

<span id="page-154-0"></span>**E.3.6 Deleted Constraints in R21-11**

155 of 155 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

none

Management