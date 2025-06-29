Configuration Management

• Failing rollback clarifications

• Introduced production errors

• Refactored UCM Master API • Simplified UCM Master State

• Detailed campaign history

• Introduced UCM Master concept • Software Package state machine updated for processing while

• Reviewed UCM State Machine • Added new security analysis

• Changed Document Status from

• UCM errors ordering

for UCM Master

Machine

information

streaming

appendix

1 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Final to published

• Renamed to SWS\_UpdateAnd-ConfigurationManagement

• Campaign history type consolidated

• Vehicle State Manager API detailing

• Classic Plaftorm update specification

**Document Title** Specification of Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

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

2 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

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

3 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and abbreviations](#page-9-0) 10

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other functional clusters](#page-14-0) 15

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-27-0) 28

4 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[7.1 UCM](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.1 Software Cluster lifecycle](#page-27-2) . . . . . . . . . . . . . . . . . . . . 28 [7.1.2 Technical Overview](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.2.1 Software Package Management](#page-29-0) . . . . . . . . . . . 30 [7.1.2.2 Runtime dependencies](#page-33-0) . . . . . . . . . . . . . . . . . 34 [7.1.2.3 Update scope and State Management](#page-33-1) . . . . . . . . 34 [7.1.3 Transferring Software Packages](#page-34-0) . . . . . . . . . . . . . . . . 35 [7.1.3.1 Error handling in TransferStart](#page-37-0) . . . . . . . . . . . . . 38 [7.1.3.2 Error handling in TransferData](#page-37-1) . . . . . . . . . . . . . 38 [7.1.3.3 Error handling in TransferExit](#page-39-0) . . . . . . . . . . . . . 40 [7.1.3.4 Error handling in DeleteTransfer](#page-41-0) . . . . . . . . . . . . 42 [7.1.4 Processing of Software Packages from a stream](#page-41-1) . . . . . . . 42 [7.1.5 Processing Software Packages](#page-42-0) . . . . . . . . . . . . . . . . . 43 [7.1.5.1 Error handling during Processing Software Packages](#page-43-0) 44 [7.1.5.2 Error handling for Cancel](#page-45-0) . . . . . . . . . . . . . . . 46 [7.1.5.3 Error handling for RevertProcessedSwPackages](#page-46-0) . . 47 [7.1.5.4 Error handling for GetSwProcessProgress](#page-46-1) . . . . . . 47 [7.1.6 Activation and Rollback](#page-46-2) . . . . . . . . . . . . . . . . . . . . . 47 [7.1.6.1 Activation](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.6.2 Rollback](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.1.6.3 Boot options](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51

[4.1 Known Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 Interfaces to Adaptive State Management](#page-14-1) . . . . . . . . . . . . . . . . 15 [5.2 UCM service over ara::com](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 Interfaces to Adaptive Crypto Interface](#page-14-3) . . . . . . . . . . . . . . . . . . 15 [5.4 Interfaces to Identity and Access Management](#page-15-0) . . . . . . . . . . . . . 16 [5.5 Interfaces to Adaptive TimeSynchronization Interface](#page-15-1) . . . . . . . . . . 16 [5.6 UCM use of Persistency library](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Further applicable specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

Management

[7.1.6.4 Finishing activation](#page-51-0) . . . . . . . . . . . . . . . . . . . 52 [7.1.7 Status Reporting](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.1.8 Robustness against reset](#page-56-0) . . . . . . . . . . . . . . . . . . . . 57 [7.1.8.1 Boot monitoring](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57 [7.1.9 History](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.1.10 Version Reporting](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.1.11 Securing Software Updates](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [7.1.12 Functional cluster lifecycle](#page-58-1) . . . . . . . . . . . . . . . . . . . 59 [7.1.12.1 Shutdown behaviour](#page-59-0) . . . . . . . . . . . . . . . . . . 60

[7.2 UCM Master](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.2.1 UCM Master Functional Cluster lifecycle](#page-60-1) . . . . . . . . . . . 61 [7.2.2 Technical Overview](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . 61 [7.2.3 UCM Master general behaviour](#page-61-0) . . . . . . . . . . . . . . . . 62 [7.2.4 UCM identification](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.2.5 UCM Master Software Packages transfer or streaming](#page-62-1) . . . . 63 [7.2.6 Adaptive Applications interacting with UCM Master](#page-63-0) . . . . . . 64 [7.2.6.1 OTA Client](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.2.6.2 Vehicle Driver Interface](#page-65-0) . . . . . . . . . . . . . . . . 66 [7.2.6.3 Vehicle State Manager](#page-67-0) . . . . . . . . . . . . . . . . . 68 [7.2.6.4 Flashing Adapter](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [7.2.7 Non Adaptive Platform update](#page-69-0) . . . . . . . . . . . . . . . . . 70 [7.2.7.1 D-PDU API implementation support](#page-69-1) . . . . . . . . . 70 [7.2.7.2 Not required D-PDU API concepts](#page-70-0) . . . . . . . . . . 71 [7.2.7.3 Not required D-PDU API functions](#page-70-1) . . . . . . . . . . 71

[7.2.7.4 Classic platform update with UCM Master and diag-](#page-72-0)

[7.2.8 Status reporting](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.2.8.1 States](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.2.8.2 States Transitions](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [7.2.9 Campaign cancelling](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [7.2.10 Campaign Reporting](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . 80 [7.2.11 Content of Vehicle Package](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 [7.2.12 Vehicle update security and confidentiality](#page-82-0) . . . . . . . . . . 83

[8 API specification](#page-83-0) 84

[9 Service Interfaces](#page-84-0) 85

5 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[9.1 Type definitions](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.1.1 UCMIdentifierType](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.2 TransferIdType](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.3 SwNameType](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.4 StrongRevisionLabelString](#page-87-0) . . . . . . . . . . . . . . . . . . . 88 [9.1.5 SwNameVersionType](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . 88 [9.1.6 SwNameVersionVectorType](#page-87-2) . . . . . . . . . . . . . . . . . . . 88 [9.1.7 ByteVectorType](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.8 SwPackageStateType](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.9 SwPackageInfoType](#page-88-2) . . . . . . . . . . . . . . . . . . . . . . . 89

[nostic tool](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . 73

Management

[9.1.10 SwPackageInfoVectorType](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [9.1.11 SwDescType](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [9.1.12 SwDescVectorType](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [9.1.13 SwPackageDescType](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . 91 [9.1.14 SwPackageDescVectorType](#page-90-2) . . . . . . . . . . . . . . . . . . 91 [9.1.15 SwClusterStateType](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . 92 [9.1.16 SwClusterInfoType](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . 92 [9.1.17 SwClusterInfoVectorType](#page-91-2) . . . . . . . . . . . . . . . . . . . . 92 [9.1.18 PackageManagementStatusType](#page-92-0) . . . . . . . . . . . . . . . . 93 [9.1.19 ActionType](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.20 ResultType](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [9.1.21 GetHistoryType](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [9.1.22 GetHistoryVectorType](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . 94 [9.1.23 CampaignHistoryType](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . 95 [9.1.24 CampaignHistoryVectorType](#page-94-1) . . . . . . . . . . . . . . . . . . 95 [9.1.25 CampaignResultType](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . 95 [9.1.26 UCMMasterResolutionType](#page-95-0) . . . . . . . . . . . . . . . . . . . 96 [9.1.27 UCMStepErrorVectorType](#page-95-1) . . . . . . . . . . . . . . . . . . . . 96 [9.1.28 UCMStepErrorType](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . 96 [9.1.29 SoftwarePackageStepType](#page-96-0) . . . . . . . . . . . . . . . . . . . 97 [9.1.30 HistoryVectorType](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . 97 [9.1.31 HistoryType](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [9.1.32 CampaignStateType](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . 98 [9.1.33 TransferStateType](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [9.1.34 SafetyConditionType](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . 99 [9.1.35 SafetyConditionsVectorType](#page-98-2) . . . . . . . . . . . . . . . . . . 99 [9.1.36 SafetyStatesType](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.1.37 SafetyStatesVectorType](#page-99-1) . . . . . . . . . . . . . . . . . . . . . 100 [9.2 Provided Service Interfaces](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.2.1 Package Management](#page-99-3) . . . . . . . . . . . . . . . . . . . . . . 100 [9.2.2 Vehicle Package Management](#page-106-0) . . . . . . . . . . . . . . . . . 107 [9.2.3 Vehicle Driver Application Interface](#page-114-0) . . . . . . . . . . . . . . 115 [9.2.4 Vehicle State Manager](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [9.3 Required Interface](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.3.1 State Management Update Request](#page-119-1) . . . . . . . . . . . . . . 120 [9.4 Application Errors](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.4.1 Application Error Domain](#page-119-3) . . . . . . . . . . . . . . . . . . . . 120 [9.4.1.1 UCMErrorDomain](#page-119-4) . . . . . . . . . . . . . . . . . . . 120

[10 Sequence diagrams](#page-121-0) 122

6 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[10.1 Update process](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2 Data transmission](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [10.3 Package processing](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.4 Activation](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.5 Failing activation](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [10.6 Failing rollback](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127

Management

[10.7 UCM Master simplified vehicle update](#page-127-0) . . . . . . . . . . . . . . . . . . 128

[B.1 Overview](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [B.2 Interfaces Tables](#page-137-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [B.2.1 UCM update notification](#page-137-3) . . . . . . . . . . . . . . . . . . . . . 138

[A Mentioned Manifest Elements](#page-128-0) 129

[B Interfaces to other Functional Clusters \(informative\)](#page-137-0) 138

[C Packages distribution within vehicle detailed sequence examples](#page-138-0) 139

[D Security Analysis of Installation and Update](#page-146-0) 147

[E History of Constraints and Specification Items](#page-149-0) 150

[to AUTOSAR Release R19-11.](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . 150 [E.1.1 Added Traceables in R19-11](#page-149-2) . . . . . . . . . . . . . . . . . . 150 [E.1.2 Changed Traceables in R19-11](#page-152-0) . . . . . . . . . . . . . . . . . 153 [E.1.3 Deleted Traceables in R19-11](#page-152-1) . . . . . . . . . . . . . . . . . 153 [E.1.4 Added Constraints in R19-11](#page-153-0) . . . . . . . . . . . . . . . . . . 154 [E.1.5 Changed Constraints in R19-11](#page-153-1) . . . . . . . . . . . . . . . . 154 [E.1.6 Deleted Constraints in R19-11](#page-153-2) . . . . . . . . . . . . . . . . . 154

[to AUTOSAR Release R20-11.](#page-153-3) . . . . . . . . . . . . . . . . . . . . . . 154 [E.2.1 Added Traceables in R20-11](#page-153-4) . . . . . . . . . . . . . . . . . . 154 [E.2.2 Changed Traceables in R20-11](#page-156-0) . . . . . . . . . . . . . . . . . 157 [E.2.3 Deleted Traceables in R20-11](#page-159-0) . . . . . . . . . . . . . . . . . 160 [E.2.4 Added Constraints in R20-11](#page-160-0) . . . . . . . . . . . . . . . . . . 161 [E.2.5 Changed Constraints in R20-11](#page-160-1) . . . . . . . . . . . . . . . . 161 [E.2.6 Deleted Constraints in R20-11](#page-161-0) . . . . . . . . . . . . . . . . . 162

[to AUTOSAR Release R21-11.](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . 162 [E.3.1 Added Traceables in R21-11](#page-161-2) . . . . . . . . . . . . . . . . . . 162

[E.1 Constraint and Specification Item History of this document according](#page-149-1)

[E.2 Constraint and Specification Item History of this document according](#page-153-3)

[E.3 Constraint and Specification Item History of this document according](#page-161-1)

7 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[D.1 Securing Software Package](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . 147 [D.2 Securing Calls to UCM](#page-146-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [D.3 Suppressing Call to UCM](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . 148 [D.4 Resource Starvation](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [D.5 Zombie Sessions](#page-147-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148

[C.1 Collect information of present Software Clusters in vehicle](#page-138-1) . . . . . . . 139 [C.2 Action computation](#page-138-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [C.2.1 Pull package from Backend into vehicle](#page-139-0) . . . . . . . . . . . . 140 [C.2.2 Push package from backend into vehicle](#page-139-1) . . . . . . . . . . . 140 [C.3 Packages transfer from backend into targeted UCM](#page-141-0) . . . . . . . . . . . 142 [C.4 Package processing](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [C.5 Package activation](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [C.6 Package rollback](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [C.7 Campaign reporting](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146

Management

[E.3.2 Changed Traceables in R21-11](#page-162-0) . . . . . . . . . . . . . . . . . 163 [E.3.3 Deleted Traceables in R21-11](#page-166-0) . . . . . . . . . . . . . . . . . 167 [E.3.4 Added Constraints in R21-11](#page-167-0) . . . . . . . . . . . . . . . . . . 168 [E.3.5 Changed Constraints in R21-11](#page-167-1) . . . . . . . . . . . . . . . . 168 [E.3.6 Deleted Constraints in R21-11](#page-167-2) . . . . . . . . . . . . . . . . . 168

[to AUTOSAR Release R22-11.](#page-167-3) . . . . . . . . . . . . . . . . . . . . . . 168 [E.4.1 Added Traceables in R22-11](#page-167-4) . . . . . . . . . . . . . . . . . . 168 [E.4.2 Changed Traceables in R22-11](#page-168-0) . . . . . . . . . . . . . . . . . 169 [E.4.3 Deleted Traceables in R22-11](#page-172-0) . . . . . . . . . . . . . . . . . 173 [E.4.4 Added Constraints in R22-11](#page-172-1) . . . . . . . . . . . . . . . . . . 173 [E.4.5 Changed Constraints in R22-11](#page-173-0) . . . . . . . . . . . . . . . . 174 [E.4.6 Deleted Constraints in R22-11](#page-173-1) . . . . . . . . . . . . . . . . . 174

[E.4 Constraint and Specification Item History of this document according](#page-167-3)

8 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**1 Introduction and functional overview**

dynamic nature of the [AUTOSAR Adaptive Platform](#page-9-1).

• Receiving and buffering software updates

• Validating the outcome of a software update

Management does not have to be located on the same ECU.

for:

tion

ure

above.

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-9-1) Services. Update and Configuration Management has the responsibility of installing, updating and removing software on an [AUTOSAR Adaptive Platform](#page-9-1) in a safe and secure way while not sacrificing the

The Update and Configuration Management functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-9-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-9-1)[form](#page-9-1), the Update and Configuration Management is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-9-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined

In order to allow flexibility in how Update and Configuration Management is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster Update and Configuration

9 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

<span id="page-9-21"></span><span id="page-9-13"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration VCI Vehicle Communication Interface

<span id="page-9-28"></span><span id="page-9-27"></span>RDF Root Description File MDF Module Description File

technical term. And to refer to the correct document.

<span id="page-9-29"></span><span id="page-9-23"></span><span id="page-9-11"></span><span id="page-9-7"></span><span id="page-9-4"></span><span id="page-9-3"></span><span id="page-9-1"></span>Adaptive Application see [\[1\]](#page-11-3) AUTOSAR Glossary Application see [\[1\]](#page-11-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-11-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-11-3) AUTOSAR Glossary Electronic Control Unit see [\[1\]](#page-11-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-11-3) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-11-3) AUTOSAR Glossary Manifest see [\[1\]](#page-11-3) AUTOSAR Glossary Executable see [\[1\]](#page-11-3) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-11-3) AUTOSAR Glossary Machine see [\[1\]](#page-11-3) AUTOSAR Glossary Service see [\[1\]](#page-11-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-11-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-11-3) AUTOSAR Glossary

<span id="page-9-16"></span><span id="page-9-15"></span><span id="page-9-10"></span><span id="page-9-9"></span><span id="page-9-5"></span>Execution Management see [\[2\]](#page-11-4) AUTOSAR Execution Management MachineFG see [\[2\]](#page-11-4) AUTOSAR Execution Management State Management see [\[3\]](#page-11-5) AUTOSAR State Management Function Group see [\[3\]](#page-11-5) AUTOSAR State Management

<span id="page-9-8"></span><span id="page-9-6"></span>Software Cluster see [\[1\]](#page-11-3) AUTOSAR Glossary Software Package see [\[1\]](#page-11-3) AUTOSAR Glossary

<span id="page-9-17"></span><span id="page-9-14"></span>Communication Management see [\[4\]](#page-11-6) AUTOSAR Communication Management

10 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Term Description**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the UCM module

<span id="page-9-12"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-9-19"></span>OTA Client OTA Client is an Adaptive Application in communication with Backend Over The Air

<span id="page-9-24"></span>D-PDU API Diagnostic Protocol Data Unit Application Programming Interface

<span id="page-9-18"></span>integrity check verification method proving there has not been any alteration of

<span id="page-9-20"></span>dependency check verification method proving that all configured dependencies will

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

be fulfilled after finishing the activation.

the artefact content

campaign in a vehicle

<span id="page-9-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

<span id="page-9-22"></span>Backend Backend is a server hosting Software Packages

<span id="page-9-26"></span><span id="page-9-25"></span>MVCI Modular Vehicle Communication Interface

Management

<span id="page-10-1"></span><span id="page-10-0"></span>Vehicle Package see [\[1\]](#page-11-3) AUTOSAR Glossary Vehicle State Manager see [\[1\]](#page-11-3) AUTOSAR Glossary

**Table 2.1: Reference to Technical Terms**

11 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-11-8"></span>[6] Specification of Cryptography

<span id="page-11-12"></span>[10] Specification of Manifest

<span id="page-11-14"></span>[12] Specification of Persistency

<span id="page-11-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-11-1)

AUTOSAR\_SWS\_Persistency

AUTOSAR\_SWS\_Cryptography

<span id="page-11-10"></span>[8] Specification of Time Synchronization

AUTOSAR\_SWS\_TimeSynchronization

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-11-15"></span>[13] Specification of Platform Health Management

AUTOSAR\_SWS\_PlatformHealthManagement

12 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-11-13"></span>[11] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-11-4"></span>[2] Specification of Execution Management

AUTOSAR\_SWS\_StateManagement

<span id="page-11-5"></span>[3] Specification of State Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-11-6"></span>[4] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-11-7"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-11-9"></span>[7] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-11-11"></span>[9] Requirements on Update and Configuration Management AUTOSAR\_RS\_UpdateAndConfigurationManagement

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

Management

<span id="page-12-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-9-2).

AUTOSAR provides a general specification [\[5\]](#page-11-7) which is also applicable for [UCM](#page-9-2). The specification RS General shall be considered as additional and required specification

13 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-13-0"></span>**4 Constraints and assumptions**

[UCM](#page-9-2) is not responsible to initiate the update process. [UCM](#page-9-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR](#page-9-1)

The [UCM](#page-9-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-9-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-9-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-9-1). [UCM](#page-9-2) can update [Adaptive Applications](#page-9-4), the [AUTOSAR Adaptive Platform](#page-9-1) itself, including all functional clusters and the under-

The [UCM](#page-9-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The possibility to restart a specific application instead of a [Machine](#page-9-5) reboot depends of the kind of update and application, is therefore implementation specific and is defined

[UCM](#page-9-2) does only support updates of ARA::COM and UDS (ISO-14229) compliant [ECU](#page-9-7)s. [UCM](#page-9-2) is not controlling any action done by diagnostic tool directly updating a Classic platform. For instance [UCM](#page-9-2) cannot protect against downgrading of a [Software Cluster](#page-9-8)

14 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Adaptive Platforms](#page-9-1) or [AUTOSAR Classic Platforms](#page-9-3) within the vehicle.

have to be transferred to [UCM](#page-9-2) by using the provided ara::com interface.

<span id="page-13-1"></span>**4.1 Known Limitations**

lying OS.

tween [UCM](#page-9-2) and its user.

in the [Software Package](#page-9-6) manifest.

in a Classic platform by a diagnostic tool.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

Management

<span id="page-14-0"></span>**5 Dependencies to other functional clusters**

middleware.

Software Package A

SoftwareCluster Executables

Data Manifests

Software Package Manifest

Authentication tag

Signed container

The [UCM](#page-9-2) functional cluster expose services to client applications via the ara::com

UCM Client

ara::com

Posix

<span id="page-14-1"></span>**5.1 Interfaces to Adaptive State Management**

the newly installed, updated or removed software.

[State Management](#page-9-10)), before starting the update.

<span id="page-14-3"></span>**5.3 Interfaces to Adaptive Crypto Interface**

integrity and authenticity and to decrypt confidential update data.

<span id="page-14-2"></span>**5.2 UCM service over ara::com**

**Figure 5.1: [UCM](#page-9-2) dependencies to other [Functional Clusters](#page-9-9).**

[UCM](#page-9-2) relies on [State Management](#page-9-10) and its provided UpdateRequest Service Interface to perform the necessary Function Group state changes needed to activate

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine state, by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The Adaptive Application accessing the [UCM](#page-9-2), should make sure that the platform is switched to this state (using interfaces from

The [UCM](#page-9-2) shall provide a service interface over ara::com using methods and fields.

[UCM](#page-9-2) uses Crypto Interface for [AUTOSAR Adaptive Platform](#page-9-1) [\[6\]](#page-11-8) to verify package

15 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

AUTOSAR AP R22-11

Dependencies to Functional Clusters

Identity & Access Management

Persistency Crypto API State Management

<span id="page-15-0"></span>**5.4 Interfaces to Identity and Access Management**

interface [PackageManagement](#page-100-0).

<span id="page-15-2"></span>**5.6 UCM use of Persistency library**

timestamp.

recover after reboot.

Identity and Access Management [\[7\]](#page-11-9) controls the [UCM](#page-9-2)'s Clients access to [UCM](#page-9-2)'s service

[UCM](#page-9-2) uses TSync Interface [\[8\]](#page-11-10) for [AUTOSAR Adaptive Platform](#page-9-1) to get the latest

[UCM](#page-9-2) may use ara::per to store internal status information. This can e.g. be used to

16 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-15-1"></span>**5.5 Interfaces to Adaptive TimeSynchronization Interface**

Management

[\[SWS\\_UCM\\_00202\]](#page-58-2)

[\[SWS\\_UCM\\_00242\]](#page-49-1)

[\[SWS\\_UCM\\_00001\]](#page-42-1) [\[SWS\\_UCM\\_00017\]](#page-44-0) [\[SWS\\_UCM\\_00073\]](#page-99-4) [\[SWS\\_UCM\\_00099\]](#page-33-2) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00137\]](#page-42-2) [\[SWS\\_UCM\\_00165\]](#page-41-2) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00240\]](#page-51-2) [\[SWS\\_UCM\\_00266\]](#page-53-0) [\[SWS\\_UCM\\_00297\]](#page-44-1)

[\[SWS\\_UCM\\_00004\]](#page-57-2) [\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00069\]](#page-36-0) [\[SWS\\_UCM\\_00071\]](#page-86-3) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00078\]](#page-91-4) [\[SWS\\_UCM\\_00079\]](#page-91-5) [\[SWS\\_UCM\\_00112\]](#page-32-0) [\[SWS\\_UCM\\_00130\]](#page-32-1) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00175\]](#page-87-3) [\[SWS\\_UCM\\_00176\]](#page-87-4) [\[SWS\\_UCM\\_00177\]](#page-87-5) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00185\]](#page-57-3) [\[SWS\\_UCM\\_00186\]](#page-89-3) [\[SWS\\_UCM\\_00187\]](#page-90-3) [\[SWS\\_UCM\\_01114\]](#page-98-3) [\[SWS\\_UCM\\_01136\]](#page-98-4) [\[SWS\\_UCM\\_01137\]](#page-99-5) [\[SWS\\_UCM\\_01138\]](#page-99-6)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-32-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-58-3)

17 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-16-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[9\]](#page-11-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software on AUTOSAR Adaptive Platform

version information for an AUTOSAR Adaptive

support a Trusted Platform.

coordinate and control multiple sets of [Applications](#page-9-11).

<span id="page-16-4"></span>**[RS\_EM\_00014]** Execution Management shall

<span id="page-16-2"></span>**[RS\_UCM\_00001]** UCM shall support installing new

<span id="page-16-3"></span>**[RS\_SM\_00001]** State Management shall

<span id="page-16-1"></span>**[RS\_UCM\_00002]** UCM shall support reporting

Platform

Management

[\[SWS\\_UCM\\_00017\]](#page-44-0) [\[SWS\\_UCM\\_00073\]](#page-99-4) [\[SWS\\_UCM\\_00165\]](#page-41-2) [\[SWS\\_UCM\\_00190\]](#page-58-4) [\[SWS\\_UCM\\_00257\]](#page-34-1) [\[SWS\\_UCM\\_00297\]](#page-44-1)

[\[SWS\\_UCM\\_00001\]](#page-42-1) [\[SWS\\_UCM\\_00073\]](#page-99-4) [\[SWS\\_UCM\\_00137\]](#page-42-2) [\[SWS\\_UCM\\_00165\]](#page-41-2) [\[SWS\\_UCM\\_00184\]](#page-33-3) [\[SWS\\_UCM\\_00266\]](#page-53-0) [\[SWS\\_UCM\\_00273\]](#page-33-4)

[\[SWS\\_UCM\\_00184\]](#page-33-3) [\[SWS\\_UCM\\_00273\]](#page-33-4)

[\[SWS\\_UCM\\_00038\]](#page-88-4) [\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00079\]](#page-91-5) [\[SWS\\_UCM\\_00092\]](#page-40-0) [\[SWS\\_UCM\\_00098\]](#page-39-1) [\[SWS\\_UCM\\_00136\]](#page-119-5) [\[SWS\\_UCM\\_00200\]](#page-42-3)

[\[SWS\\_UCM\\_00026\]](#page-48-0) [\[SWS\\_UCM\\_00027\]](#page-47-1) [\[SWS\\_UCM\\_00120\]](#page-33-5) [\[SWS\\_UCM\\_00136\]](#page-119-5) [\[SWS\\_UCM\\_00161\]](#page-44-2) [\[SWS\\_UCM\\_00231\]](#page-45-1) [\[SWS\\_UCM\\_00260\]](#page-53-1)

[\[SWS\\_UCM\\_00005\]](#page-49-2) [\[SWS\\_UCM\\_00024\]](#page-43-1) [\[SWS\\_UCM\\_00107\]](#page-47-2) [\[SWS\\_UCM\\_00110\]](#page-49-3) [\[SWS\\_UCM\\_00111\]](#page-55-0) [\[SWS\\_UCM\\_00126\]](#page-55-1) [\[SWS\\_UCM\\_00127\]](#page-56-2) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00146\]](#page-55-2) [\[SWS\\_UCM\\_00155\]](#page-55-3) [\[SWS\\_UCM\\_00162\]](#page-55-4) [\[SWS\\_UCM\\_00163\]](#page-55-5) [\[SWS\\_UCM\\_00164\]](#page-55-6) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00264\]](#page-55-7) [\[SWS\\_UCM\\_00282\]](#page-50-1) [\[SWS\\_UCM\\_00299\]](#page-50-2) [\[SWS\\_UCM\\_00302\]](#page-50-3)

**Requirement Description Satisfied by**

software on AUTOSAR Adaptive Platform

persistent data owned by uninstalled software is deleted

Package authenticity and integrity using strong cryptographic techniques

dependencies are fulfilled

mechanism in case of failed

18 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

installed software on Adaptive

<span id="page-17-3"></span>**[RS\_UCM\_00003]** UCM shall support updating

Platform

<span id="page-17-1"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling

<span id="page-17-0"></span>**[RS\_UCM\_00005]** UCM shall make sure that

<span id="page-17-4"></span>**[RS\_UCM\_00006]** UCM shall verify Software

<span id="page-17-2"></span>**[RS\_UCM\_00007]** UCM shall check that software

<span id="page-17-5"></span>**[RS\_UCM\_00008]** UCM shall support a recovery

activation

Management

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-32-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-58-3)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-32-2) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-58-3)

[\[SWS\\_UCM\\_CONSTR\\_00012\]](#page-31-0)

[\[SWS\\_UCM\\_00029\]](#page-44-3) [\[SWS\\_UCM\\_00038\]](#page-88-4) [\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00079\]](#page-91-5) [\[SWS\\_UCM\\_00092\]](#page-40-0) [\[SWS\\_UCM\\_00104\]](#page-45-2) [\[SWS\\_UCM\\_00136\]](#page-119-5) [\[SWS\\_UCM\\_00207\]](#page-38-0) [\[SWS\\_UCM\\_00213\]](#page-40-1) [\[SWS\\_UCM\\_00267\]](#page-45-3) [\[SWS\\_UCM\\_01020\]](#page-63-1) [\[SWS\\_UCM\\_01306\]](#page-82-1)

[\[SWS\\_UCM\\_00030\]](#page-57-4) [\[SWS\\_UCM\\_00038\]](#page-88-4) [\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00078\]](#page-91-4) [\[SWS\\_UCM\\_00079\]](#page-91-5) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00185\]](#page-57-3) [\[SWS\\_UCM\\_00186\]](#page-89-3) [\[SWS\\_UCM\\_00187\]](#page-90-3) [\[SWS\\_UCM\\_00191\]](#page-27-3) [\[SWS\\_UCM\\_00192\]](#page-27-4) [\[SWS\\_UCM\\_00193\]](#page-27-5) [\[SWS\\_UCM\\_00194\]](#page-28-1) [\[SWS\\_UCM\\_00195\]](#page-27-6) [\[SWS\\_UCM\\_00196\]](#page-28-2) [\[SWS\\_UCM\\_00197\]](#page-28-3) [\[SWS\\_UCM\\_00198\]](#page-28-4) [\[SWS\\_UCM\\_00199\]](#page-28-5) [\[SWS\\_UCM\\_00286\]](#page-28-6) [\[SWS\\_UCM\\_00287\]](#page-28-7)

[\[SWS\\_UCM\\_00038\]](#page-88-4) [\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00069\]](#page-36-0) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00079\]](#page-91-5) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0)

**Requirement Description Satisfied by**

Software Packages downloaded for AUTOSAR Adaptive Platform

software versions which have been installed and will be

activated when new versions are

<span id="page-18-2"></span>**[RS\_UCM\_00010]** UCM shall support reporting of

<span id="page-18-0"></span>**[RS\_UCM\_00011]** UCM shall support reporting

activated

<span id="page-18-1"></span>**[RS\_UCM\_00012]** UCM shall check the consistency

Package

of transferred Software

19 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00007\]](#page-35-0) [\[SWS\\_UCM\\_00008\]](#page-36-1) [\[SWS\\_UCM\\_00010\]](#page-36-2) [\[SWS\\_UCM\\_00087\]](#page-40-2) [\[SWS\\_UCM\\_00088\]](#page-36-3) [\[SWS\\_UCM\\_00136\]](#page-119-5) [\[SWS\\_UCM\\_00140\]](#page-37-2) [\[SWS\\_UCM\\_00145\]](#page-36-4) [\[SWS\\_UCM\\_00206\]](#page-38-1) [\[SWS\\_UCM\\_00217\]](#page-45-4) [\[SWS\\_UCM\\_00243\]](#page-38-2) [\[SWS\\_UCM\\_00275\]](#page-37-3) [\[SWS\\_UCM\\_00276\]](#page-39-2) [\[SWS\\_UCM\\_00283\]](#page-41-3) [\[SWS\\_UCM\\_00289\]](#page-38-3) [\[SWS\\_UCM\\_01011\]](#page-62-2)

[\[SWS\\_UCM\\_00136\]](#page-119-5) [\[SWS\\_UCM\\_00204\]](#page-38-4) [\[SWS\\_UCM\\_00205\]](#page-38-5) [\[SWS\\_UCM\\_00243\]](#page-38-2)

[\[SWS\\_UCM\\_00020\]](#page-51-3) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00265\]](#page-53-2) [\[SWS\\_UCM\\_00285\]](#page-44-4)

[\[SWS\\_UCM\\_00021\]](#page-36-5) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00259\]](#page-51-4)

**Requirement Description Satisfied by**

process and store the Software Package and

amount of data has been transferred for the Software

processing has finished

updated or uninstalled

data after Software Package

application has been installed,

20 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

associated data

enough resources to receive,

<span id="page-19-0"></span>**[RS\_UCM\_00013]** UCM shall check that it has

<span id="page-19-2"></span>**[RS\_UCM\_00014]** UCM shall check that correct

Package

<span id="page-19-3"></span>**[RS\_UCM\_00015]** UCM shall remove all unneeded

<span id="page-19-1"></span>**[RS\_UCM\_00018]** UCM shall announce when an

Management

[\[SWS\\_UCM\\_00007\]](#page-35-0) [\[SWS\\_UCM\\_00008\]](#page-36-1) [\[SWS\\_UCM\\_00010\]](#page-36-2) [\[SWS\\_UCM\\_00031\]](#page-86-4) [\[SWS\\_UCM\\_00075\]](#page-36-6) [\[SWS\\_UCM\\_00087\]](#page-40-2) [\[SWS\\_UCM\\_00088\]](#page-36-3) [\[SWS\\_UCM\\_00098\]](#page-39-1) [\[SWS\\_UCM\\_00140\]](#page-37-2) [\[SWS\\_UCM\\_00145\]](#page-36-4) [\[SWS\\_UCM\\_00148\]](#page-40-3) [\[SWS\\_UCM\\_00203\]](#page-38-6) [\[SWS\\_UCM\\_00204\]](#page-38-4) [\[SWS\\_UCM\\_00205\]](#page-38-5) [\[SWS\\_UCM\\_00206\]](#page-38-1) [\[SWS\\_UCM\\_00208\]](#page-38-7) [\[SWS\\_UCM\\_00212\]](#page-40-4) [\[SWS\\_UCM\\_00214\]](#page-41-4) [\[SWS\\_UCM\\_00215\]](#page-41-5) [\[SWS\\_UCM\\_00216\]](#page-37-4) [\[SWS\\_UCM\\_00275\]](#page-37-3) [\[SWS\\_UCM\\_00276\]](#page-39-2) [\[SWS\\_UCM\\_00283\]](#page-41-3)

[\[SWS\\_UCM\\_00003\]](#page-42-4) [\[SWS\\_UCM\\_00167\]](#page-41-6) [\[SWS\\_UCM\\_00234\]](#page-46-3) [\[SWS\\_UCM\\_00235\]](#page-46-4) [\[SWS\\_UCM\\_00236\]](#page-46-5) [\[SWS\\_UCM\\_00237\]](#page-46-6) [\[SWS\\_UCM\\_00239\]](#page-50-4) [\[SWS\\_UCM\\_00278\]](#page-45-5) [\[SWS\\_UCM\\_00279\]](#page-46-7) [\[SWS\\_UCM\\_01273\]](#page-78-1) [\[SWS\\_UCM\\_01274\]](#page-79-1)

[\[SWS\\_UCM\\_00022\]](#page-48-1) [\[SWS\\_UCM\\_00025\]](#page-47-3) [\[SWS\\_UCM\\_00094\]](#page-50-5) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00241\]](#page-48-2) [\[SWS\\_UCM\\_00259\]](#page-51-4) [\[SWS\\_UCM\\_00260\]](#page-53-1) [\[SWS\\_UCM\\_00280\]](#page-49-4)

[\[SWS\\_UCM\\_00018\]](#page-42-5) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00220\]](#page-46-8)

**Requirement Description Satisfied by**

transfers multiple Software

<span id="page-20-0"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

Packages

<span id="page-20-1"></span>**[RS\_UCM\_00020]** UCM shall support cancellation of

<span id="page-20-3"></span>**[RS\_UCM\_00021]** UCM shall support atomic

<span id="page-20-2"></span>**[RS\_UCM\_00023]** UCM shall provide an interface to

an update or install operation

activation of installed or updated

Software Clusters

read progress of the update

21 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00019\]](#page-51-5) [\[SWS\\_UCM\\_00044\]](#page-92-2) [\[SWS\\_UCM\\_00080\]](#page-52-0) [\[SWS\\_UCM\\_00081\]](#page-52-1) [\[SWS\\_UCM\\_00083\]](#page-53-3) [\[SWS\\_UCM\\_00084\]](#page-53-4) [\[SWS\\_UCM\\_00085\]](#page-54-0) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00147\]](#page-56-3) [\[SWS\\_UCM\\_00149\]](#page-52-2) [\[SWS\\_UCM\\_00150\]](#page-45-6) [\[SWS\\_UCM\\_00151\]](#page-52-3) [\[SWS\\_UCM\\_00152\]](#page-53-5) [\[SWS\\_UCM\\_00153\]](#page-53-6) [\[SWS\\_UCM\\_00154\]](#page-54-1) [\[SWS\\_UCM\\_00166\]](#page-41-7) [\[SWS\\_UCM\\_00168\]](#page-41-8) [\[SWS\\_UCM\\_00169\]](#page-41-9) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00258\]](#page-34-2) [\[SWS\\_UCM\\_00293\]](#page-47-4) [\[SWS\\_UCM\\_00298\]](#page-49-5) [\[SWS\\_UCM\\_00300\]](#page-55-8) [\[SWS\\_UCM\\_00301\]](#page-55-9)

[\[SWS\\_UCM\\_00007\]](#page-35-0) [\[SWS\\_UCM\\_00008\]](#page-36-1) [\[SWS\\_UCM\\_00010\]](#page-36-2) [\[SWS\\_UCM\\_00031\]](#page-86-4) [\[SWS\\_UCM\\_00032\]](#page-88-5) [\[SWS\\_UCM\\_00087\]](#page-40-2) [\[SWS\\_UCM\\_00088\]](#page-36-3) [\[SWS\\_UCM\\_00098\]](#page-39-1) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00140\]](#page-37-2) [\[SWS\\_UCM\\_00145\]](#page-36-4) [\[SWS\\_UCM\\_00165\]](#page-41-2) [\[SWS\\_UCM\\_00166\]](#page-41-7) [\[SWS\\_UCM\\_00167\]](#page-41-6) [\[SWS\\_UCM\\_00168\]](#page-41-8) [\[SWS\\_UCM\\_00169\]](#page-41-9) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00206\]](#page-38-1) [\[SWS\\_UCM\\_00217\]](#page-45-4) [\[SWS\\_UCM\\_00219\]](#page-44-5) [\[SWS\\_UCM\\_00243\]](#page-38-2) [\[SWS\\_UCM\\_00272\]](#page-35-1) [\[SWS\\_UCM\\_00275\]](#page-37-3) [\[SWS\\_UCM\\_00276\]](#page-39-2) [\[SWS\\_UCM\\_00283\]](#page-41-3) [\[SWS\\_UCM\\_00294\]](#page-39-3)

**Requirement Description Satisfied by**

read the state of UCM

<span id="page-21-0"></span>**[RS\_UCM\_00024]** UCM shall provide an interface to

<span id="page-21-1"></span>**[RS\_UCM\_00025]** UCM shall support receiving of

Software Package data

22 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

[\[SWS\\_UCM\\_00017\]](#page-44-0) [\[SWS\\_UCM\\_00044\]](#page-92-2) [\[SWS\\_UCM\\_00122\]](#page-30-0) [\[SWS\\_UCM\\_00184\]](#page-33-3) [\[SWS\\_UCM\\_00218\]](#page-44-6) [\[SWS\\_UCM\\_00219\]](#page-44-5) [\[SWS\\_UCM\\_00240\]](#page-51-2) [\[SWS\\_UCM\\_00257\]](#page-34-1) [\[SWS\\_UCM\\_00258\]](#page-34-2) [\[SWS\\_UCM\\_00261\]](#page-53-7) [\[SWS\\_UCM\\_00262\]](#page-53-8) [\[SWS\\_UCM\\_00263\]](#page-54-2) [\[SWS\\_UCM\\_00265\]](#page-53-2) [\[SWS\\_UCM\\_00273\]](#page-33-4) [\[SWS\\_UCM\\_00277\]](#page-43-2) [\[SWS\\_UCM\\_00281\]](#page-48-3) [\[SWS\\_UCM\\_00297\]](#page-44-1) [\[SWS\\_UCM\\_00298\]](#page-49-5)

[\[SWS\\_UCM\\_00157\]](#page-56-4) [\[SWS\\_UCM\\_00158\]](#page-56-5) [\[SWS\\_UCM\\_00270\]](#page-56-6) [\[SWS\\_UCM\\_00302\]](#page-50-3)

[\[SWS\\_UCM\\_00100\]](#page-33-6) [\[SWS\\_UCM\\_00245\]](#page-30-1)

[\[SWS\\_UCM\\_00101\]](#page-33-7) [\[SWS\\_UCM\\_00245\]](#page-30-1)

[\[SWS\\_UCM\\_00107\]](#page-47-2) [\[SWS\\_UCM\\_00111\]](#page-55-0) [\[SWS\\_UCM\\_00126\]](#page-55-1) [\[SWS\\_UCM\\_00127\]](#page-56-2) [\[SWS\\_UCM\\_00146\]](#page-55-2) [\[SWS\\_UCM\\_00155\]](#page-55-3) [\[SWS\\_UCM\\_00162\]](#page-55-4) [\[SWS\\_UCM\\_00163\]](#page-55-5) [\[SWS\\_UCM\\_00164\]](#page-55-6) [\[SWS\\_UCM\\_00260\]](#page-53-1) [\[SWS\\_UCM\\_00264\]](#page-55-7)

[\[SWS\\_UCM\\_00103\]](#page-58-5) [\[SWS\\_UCM\\_00190\]](#page-58-4)

**Requirement Description Satisfied by**

recover from unexpected

underlying Operating System

arbitrary previous version of an Adaptive Application or the

23 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

updated software during

Functional Clusters

new Software Packages, updates and removal of existing Software Packages sequentially

<span id="page-22-0"></span>**[RS\_UCM\_00026]** UCM shall process installation of

<span id="page-22-4"></span>**[RS\_UCM\_00027]** UCM shall be able to safely

<span id="page-22-1"></span>**[RS\_UCM\_00028]** UCM shall support updating

<span id="page-22-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-22-3"></span>**[RS\_UCM\_00030]** UCM shall be able to verify the

activation

<span id="page-22-5"></span>**[RS\_UCM\_00031]** UCM shall prevent installation of

Adaptive Platform

interruption.

Management

[\[SWS\\_UCM\\_00115\]](#page-57-5) [\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00132\]](#page-92-3) [\[SWS\\_UCM\\_00133\]](#page-93-3) [\[SWS\\_UCM\\_00134\]](#page-93-4) [\[SWS\\_UCM\\_00135\]](#page-93-5) [\[SWS\\_UCM\\_00160\]](#page-57-6) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0) [\[SWS\\_UCM\\_00271\]](#page-57-7) [\[SWS\\_UCM\\_00292\]](#page-57-8) [\[SWS\\_UCM\\_00296\]](#page-94-3) [\[SWS\\_UCM\\_00303\]](#page-57-9) [\[SWS\\_UCM\\_01177\]](#page-97-2) [\[SWS\\_UCM\\_01178\]](#page-98-5)

[\[SWS\\_UCM\\_00268\]](#page-90-4) [\[SWS\\_UCM\\_00269\]](#page-90-5) [\[SWS\\_UCM\\_01101\]](#page-65-1) [\[SWS\\_UCM\\_01103\]](#page-65-2) [\[SWS\\_UCM\\_01120\]](#page-66-0) [\[SWS\\_UCM\\_01135\]](#page-67-1) [\[SWS\\_UCM\\_01218\]](#page-76-1)

[\[SWS\\_UCM\\_00251\]](#page-94-4) [\[SWS\\_UCM\\_00252\]](#page-94-5) [\[SWS\\_UCM\\_00253\]](#page-95-3) [\[SWS\\_UCM\\_00254\]](#page-96-2) [\[SWS\\_UCM\\_00255\]](#page-96-3) [\[SWS\\_UCM\\_00256\]](#page-95-4) [\[SWS\\_UCM\\_00290\]](#page-97-3) [\[SWS\\_UCM\\_00291\]](#page-95-5) [\[SWS\\_UCM\\_01247\]](#page-79-2) [\[SWS\\_UCM\\_01248\]](#page-79-3) [\[SWS\\_UCM\\_01266\]](#page-79-4) [\[SWS\\_UCM\\_01267\]](#page-79-5) [\[SWS\\_UCM\\_01268\]](#page-79-6) [\[SWS\\_UCM\\_01269\]](#page-79-7)

[\[SWS\\_UCM\\_CONSTR\\_00013\]](#page-82-2) [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-32-3)

**Requirement Description Satisfied by**

return UCM's action history

reporting version information of

UCM Master's action history

24 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

a complete vehicle

<span id="page-23-1"></span>**[RS\_UCM\_00032]** UCM shall provide an interface to

<span id="page-23-0"></span>**[RS\_UCM\_00033]** UCM Master shall support

<span id="page-23-2"></span>**[RS\_UCM\_00034]** UCM Master shall record all

Management

[\[SWS\\_UCM\\_00178\]](#page-107-1) [\[SWS\\_UCM\\_00210\]](#page-75-1) [\[SWS\\_UCM\\_01013\]](#page-63-2) [\[SWS\\_UCM\\_01018\]](#page-62-3) [\[SWS\\_UCM\\_01119\]](#page-65-3) [\[SWS\\_UCM\\_01121\]](#page-69-2) [\[SWS\\_UCM\\_01122\]](#page-69-3) [\[SWS\\_UCM\\_01123\]](#page-69-4) [\[SWS\\_UCM\\_01124\]](#page-69-5) [\[SWS\\_UCM\\_01125\]](#page-70-2) [\[SWS\\_UCM\\_01126\]](#page-70-3) [\[SWS\\_UCM\\_01127\]](#page-70-4) [\[SWS\\_UCM\\_01128\]](#page-70-5) [\[SWS\\_UCM\\_01129\]](#page-70-6) [\[SWS\\_UCM\\_01130\]](#page-70-7) [\[SWS\\_UCM\\_01131\]](#page-71-0) [\[SWS\\_UCM\\_01132\]](#page-71-1) [\[SWS\\_UCM\\_01133\]](#page-71-2) [\[SWS\\_UCM\\_01134\]](#page-71-3) [\[SWS\\_UCM\\_01204\]](#page-75-2) [\[SWS\\_UCM\\_01205\]](#page-60-3) [\[SWS\\_UCM\\_01207\]](#page-75-3) [\[SWS\\_UCM\\_01209\]](#page-75-4) [\[SWS\\_UCM\\_01212\]](#page-75-5) [\[SWS\\_UCM\\_01214\]](#page-75-6) [\[SWS\\_UCM\\_01215\]](#page-75-7) [\[SWS\\_UCM\\_01216\]](#page-75-8) [\[SWS\\_UCM\\_01217\]](#page-75-9) [\[SWS\\_UCM\\_01218\]](#page-76-1) [\[SWS\\_UCM\\_01219\]](#page-76-2) [\[SWS\\_UCM\\_01220\]](#page-76-3) [\[SWS\\_UCM\\_01221\]](#page-76-4) [\[SWS\\_UCM\\_01222\]](#page-76-5) [\[SWS\\_UCM\\_01227\]](#page-76-6) [\[SWS\\_UCM\\_01228\]](#page-76-7) [\[SWS\\_UCM\\_01229\]](#page-77-0) [\[SWS\\_UCM\\_01234\]](#page-77-1) [\[SWS\\_UCM\\_01236\]](#page-77-2) [\[SWS\\_UCM\\_01239\]](#page-77-3) [\[SWS\\_UCM\\_01240\]](#page-77-4) [\[SWS\\_UCM\\_01241\]](#page-77-5) [\[SWS\\_UCM\\_01242\]](#page-78-2) [\[SWS\\_UCM\\_01243\]](#page-78-3) [\[SWS\\_UCM\\_01244\]](#page-78-4) [\[SWS\\_UCM\\_01246\]](#page-78-5) [\[SWS\\_UCM\\_01270\]](#page-78-6) [\[SWS\\_UCM\\_01271\]](#page-78-7) [\[SWS\\_UCM\\_01272\]](#page-67-2)

**Requirement Description Satisfied by**

Control Units

software update in a vehicle across multiple Electronic

25 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-24-0"></span>**[RS\_UCM\_00035]** UCM Master shall coordinate

Management

[\[SWS\\_UCM\\_CONSTR\\_00003\]](#page-66-1) [\[SWS\\_UCM\\_CONSTR\\_00005\]](#page-67-3) [\[SWS\\_UCM\\_CONSTR\\_00006\]](#page-68-1) [\[SWS\\_UCM\\_CONSTR\\_00009\]](#page-67-4) [\[SWS\\_UCM\\_CONSTR\\_00011\]](#page-68-2) [\[SWS\\_UCM\\_CONSTR\\_00015\]](#page-67-5)

[\[SWS\\_UCM\\_01303\]](#page-81-0) [\[SWS\\_UCM\\_01305\]](#page-81-1)

[\[SWS\\_UCM\\_00173\]](#page-86-5) [\[SWS\\_UCM\\_01005\]](#page-62-4) [\[SWS\\_UCM\\_01015\]](#page-63-3) [\[SWS\\_UCM\\_01016\]](#page-63-4)

[\[SWS\\_UCM\\_00179\]](#page-118-1) [\[SWS\\_UCM\\_01109\]](#page-67-6) [\[SWS\\_UCM\\_01117\]](#page-66-2) [\[SWS\\_UCM\\_01222\]](#page-76-5) [\[SWS\\_UCM\\_01228\]](#page-76-7) [\[SWS\\_UCM\\_01229\]](#page-77-0) [\[SWS\\_UCM\\_01234\]](#page-77-1) [\[SWS\\_UCM\\_01240\]](#page-77-4) [\[SWS\\_UCM\\_01244\]](#page-78-4) [\[SWS\\_UCM\\_01246\]](#page-78-5) [\[SWS\\_UCM\\_01275\]](#page-68-3)

[\[SWS\\_UCM\\_CONSTR\\_00003\]](#page-66-1) [\[SWS\\_UCM\\_CONSTR\\_00004\]](#page-66-3) [\[SWS\\_UCM\\_CONSTR\\_00005\]](#page-67-3) [\[SWS\\_UCM\\_CONSTR\\_00006\]](#page-68-1) [\[SWS\\_UCM\\_CONSTR\\_00007\]](#page-68-4) [\[SWS\\_UCM\\_CONSTR\\_00008\]](#page-68-5) [\[SWS\\_UCM\\_CONSTR\\_00009\]](#page-67-4)

[\[SWS\\_UCM\\_CONSTR\\_00017\]](#page-66-6)

[\[SWS\\_UCM\\_CONSTR\\_00016\]](#page-65-4)

[\[SWS\\_UCM\\_00180\]](#page-114-2) [\[SWS\\_UCM\\_01105\]](#page-66-4) [\[SWS\\_UCM\\_01117\]](#page-66-2) [\[SWS\\_UCM\\_01118\]](#page-66-5) [\[SWS\\_UCM\\_01120\]](#page-66-0) [\[SWS\\_UCM\\_01135\]](#page-67-1) [\[SWS\\_UCM\\_01222\]](#page-76-5) [\[SWS\\_UCM\\_01228\]](#page-76-7) [\[SWS\\_UCM\\_01234\]](#page-77-1)

[\[SWS\\_UCM\\_00200\]](#page-42-3) [\[SWS\\_UCM\\_01221\]](#page-76-4) [\[SWS\\_UCM\\_01301\]](#page-81-2) [\[SWS\\_UCM\\_01302\]](#page-81-3)

[\[SWS\\_UCM\\_01017\]](#page-63-5) [\[SWS\\_UCM\\_01203\]](#page-74-0) [\[SWS\\_UCM\\_01205\]](#page-60-3) [\[SWS\\_UCM\\_01265\]](#page-74-1)

**Requirement Description Satisfied by**

communication services for

safe to perform any modification

interacting with UCM subordinates

<span id="page-25-2"></span>**[RS\_UCM\_00036]** UCM Master shall use platform

<span id="page-25-4"></span>**[RS\_UCM\_00037]** UCM Master shall ensure it is

<span id="page-25-3"></span>**[RS\_UCM\_00038]** UCM Master shall interact with driver

<span id="page-25-0"></span>**[RS\_UCM\_00039]** UCM Master shall prevent

<span id="page-25-1"></span>**[RS\_UCM\_00042]** UCM Master shall provide an

update campaign

processing of compromised Vehicle Packages

interface to read the state of an

26 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

to the vehicle

Management

[\[SWS\\_UCM\\_00179\]](#page-118-1) [\[SWS\\_UCM\\_00180\]](#page-114-2) [\[SWS\\_UCM\\_00210\]](#page-75-1) [\[SWS\\_UCM\\_01003\]](#page-61-1) [\[SWS\\_UCM\\_01014\]](#page-63-6) [\[SWS\\_UCM\\_01015\]](#page-63-3) [\[SWS\\_UCM\\_01016\]](#page-63-4) [\[SWS\\_UCM\\_01201\]](#page-74-2) [\[SWS\\_UCM\\_01207\]](#page-75-3) [\[SWS\\_UCM\\_01209\]](#page-75-4) [\[SWS\\_UCM\\_01212\]](#page-75-5) [\[SWS\\_UCM\\_01228\]](#page-76-7) [\[SWS\\_UCM\\_01275\]](#page-68-3) [\[SWS\\_UCM\\_01301\]](#page-81-2) [\[SWS\\_UCM\\_01302\]](#page-81-3) [\[SWS\\_UCM\\_01303\]](#page-81-0) [\[SWS\\_UCM\\_01305\]](#page-81-1) [\[SWS\\_UCM\\_01307\]](#page-82-3) [\[SWS\\_UCM\\_01308\]](#page-82-4)

[\[SWS\\_UCM\\_00274\]](#page-58-6) [\[SWS\\_UCM\\_01019\]](#page-60-4)

27 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Requirement Description Satisfied by**

software update campaign according to the Vehicle Package's Manifest

<span id="page-26-1"></span>**[RS\_UCM\_00043]** UCM Master shall orchestrate a

<span id="page-26-0"></span>**[RS\_UCM\_00044]** UCM or UCM Master

initialization

Management

RevertProcessedSwPackages

Finish (from kRolledBack)

RevertProcessedSwPackages

ProcessSwPackage [actionType == remove]

<span id="page-27-0"></span>**7 Functional specification**

**ADDED PRESENT**

before activation is finished.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

method call.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

finished.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-27-7"></span>Finish (from kActivated)

ProcessSwPackage

**UPDATING**

Finish (from kActivated)

**Figure 7.1: State Machine for a [Software Cluster](#page-9-8)**

The state machine in Fig. [7.1](#page-27-7) describes the life-cycle states of a [Software Cluster](#page-9-8).

<span id="page-27-3"></span>**[SWS\_UCM\_00191] [Software Cluster](#page-9-8) life-cycle state [kAdded](#page-91-6)** dA [Software](#page-9-8) [Cluster](#page-9-8) state shall be [kAdded](#page-91-6) after the [Software Cluster](#page-9-8) is successfully processed with [ProcessSwPackage](#page-103-0) method call on the [AUTOSAR Adaptive Plat](#page-9-1)[form](#page-9-1) and if it was not previously present in the [AUTOSAR Adaptive Platform](#page-9-1) and

<span id="page-27-4"></span>**[SWS\_UCM\_00192] [Software Cluster](#page-9-8) life-cycle state transition from [kAdded](#page-91-6) to [kPresent](#page-91-7)** dA [Software Cluster](#page-9-8) state shall change from [kAdded](#page-91-6) to [kPre](#page-91-7)[sent](#page-91-7) after a successful activation of a newly added [Software Cluster](#page-9-8) with [Finish](#page-101-0)

<span id="page-27-6"></span>**[SWS\_UCM\_00195] [Software Cluster](#page-9-8) life-cycle state [kUpdating](#page-91-8)** dA [Software](#page-9-8) [Cluster](#page-9-8) state shall be [kUpdating](#page-91-8) after a successful processing of the updated [Software Cluster](#page-9-8) with [ProcessSwPackage](#page-103-0) method call and before activation is

<span id="page-27-5"></span>**[SWS\_UCM\_00193] [Software Cluster](#page-9-8) life-cycle state transition from [kUpdat](#page-91-8)[ing](#page-91-8) to [kPresent](#page-91-7)** dA [Software Cluster](#page-9-8) state shall change from [kUpdating](#page-91-8) to [kPresent](#page-91-7) after a successful activation of the updated [Software Cluster](#page-9-8) with [Finish](#page-101-0) method call, or after reverting the [Software Cluster](#page-9-8) update with a [Re-](#page-104-0)

28 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[vertProcessedSwPackages](#page-104-0) method call.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

These states are reported with [GetSwClusterChangeInfo](#page-102-0) method.

RevertProcessedSwPackages

Finish (from kRolledBack)

<span id="page-27-2"></span>**7.1.1 Software Cluster lifecycle**

<span id="page-27-1"></span>**7.1 UCM**

Initial

ProcessSwPackage

Management

Final

**REMOVED**

Finish (from kActivated)

<span id="page-28-2"></span>**[SWS\_UCM\_00196] [Software Cluster](#page-9-8) life-cycle state [kRemoved](#page-91-9)** dA [Software](#page-9-8) [Cluster](#page-9-8) state shall be [kRemoved](#page-91-9) after successful completion of method [ProcessS](#page-103-0)[wPackage](#page-103-0) which involves the removal of the existed [Software Cluster](#page-9-8) and before

<span id="page-28-1"></span>**[SWS\_UCM\_00194] [Software Cluster](#page-9-8) life-cycle state transition from [kRe](#page-91-9)[moved](#page-91-9) to [kPresent](#page-91-7) in case of [RevertProcessedSwPackages](#page-104-0) call** dA [Software](#page-9-8) [Cluster](#page-9-8) state shall change from [kRemoved](#page-91-9) to [kPresent](#page-91-7) after a successful call to [RevertProcessedSwPackages](#page-104-0) method in case the [Software Cluster](#page-9-8) was previously requested to be removed by [ProcessSwPackage](#page-103-0) method call.c*[\(RS\\_UCM\\_-](#page-18-0)*

<span id="page-28-6"></span>**[SWS\_UCM\_00286] [Software Cluster](#page-9-8) life-cycle state transition from [kRe](#page-91-9)[moved](#page-91-9) to [kPresent](#page-91-7) in case of [Finish](#page-101-0) call** dA [Software Cluster](#page-9-8) state shall change from [kRemoved](#page-91-9) to [kPresent](#page-91-7) after a successful call to [Finish](#page-101-0) method in case a [Software Cluster](#page-9-8) being removed has to be rolled back after a failing acti-

<span id="page-28-3"></span>**[SWS\_UCM\_00197] End of [Software Cluster](#page-9-8) life-cycle state from state [kAdded](#page-91-6) in case of [RevertProcessedSwPackages](#page-104-0) call** dA [Software Cluster](#page-9-8) shall reach the end of its life-cycle from [kAdded](#page-91-6) after a successful removal of a newly added [Software Cluster](#page-9-8) with [RevertProcessedSwPackages](#page-104-0) method call in case the [Software Cluster](#page-9-8) was previously requested to be added by [ProcessSwPackage](#page-103-0)

<span id="page-28-7"></span>**[SWS\_UCM\_00287] End of [Software Cluster](#page-9-8) life-cycle state from state [kAdded](#page-91-6) in case of [Finish](#page-101-0) call** dA [Software Cluster](#page-9-8) shall reach the end of its life-cycle from [kAdded](#page-91-6) after a successful removal of a newly added [Software Cluster](#page-9-8) with [Finish](#page-101-0) method call in case the newly added [Software Cluster](#page-9-8) has to be rolled

<span id="page-28-4"></span>**[SWS\_UCM\_00198] End of [Software Cluster](#page-9-8) life-cycle state from state [kRe](#page-91-9)[moved](#page-91-9)** dA [Software Cluster](#page-9-8) shall reach the end of its life-cycle if it is successfully removed with a [Finish](#page-101-0) method call and the [Software Cluster](#page-9-8) is in state [kRe-](#page-91-9)

<span id="page-28-5"></span>**[SWS\_UCM\_00199] Reporting of [Software Cluster](#page-9-8) reaching end of life-cycle** dAny [Software Cluster](#page-9-8) reaching the end of its life-cycle shall not be reported by

One of the declared goals of [AUTOSAR Adaptive Platform](#page-9-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-9-1), [UCM](#page-9-2) is responsible to perform software

29 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

modifications on the machine and to retain consistency of the whole system.

activation is finished.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

*[00011\)](#page-18-0)*

vation.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

method call.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

[moved](#page-91-9).c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-28-0"></span>**7.1.2 Technical Overview**

[UCM](#page-9-2) any more.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

back after a failing activation.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

Management

The [UCM](#page-9-2) [Functional Cluster](#page-9-9) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-9-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-9-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-9-1), but

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-9-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-9-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-9-1) and how package processing is controlled. In

As shown in Figure [7.2,](#page-29-1) whether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-9-2). The UCM Client abstracts the use case from the [UCM](#page-9-2) and forwards the data stream and sequence control commands to the [UCM](#page-9-2). Later in this document, the term [UCM](#page-9-2) Client is used to describe an [Adap](#page-9-4)[tive Application](#page-9-4) that consumes [UCM](#page-9-2) [PackageManagement](#page-100-0) services through [UCM](#page-9-2) ara::com API. Diagnostic Application and [UCM Master](#page-9-12) are two examples of such

also remote clients are possible.

N ame: Architecture simplyfied Author: Waldemar Knorr

Created: 26/03/2018 11:19:35 U pdated: 02/09/2021 14:18:39

V ersion: 1.0

[UCM](#page-9-2) Clients.

particular [UCM](#page-9-2) does not expose diagnostic services.

**Vehicle**

«device» **A daptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**U CM Client (Diagnostic A pplication / UCM Master)**

«ServiceProvi... **UCM**

<span id="page-29-0"></span>**7.1.2.1 Software Package Management**

The [UCM](#page-9-2) update sequence consists three different phases:

DoIP socket **Diagnostic** 

«optional»

«optional»

**Manager (DM)**

<span id="page-29-1"></span>**Figure 7.2: Architecture overview for diagnostic use case**

30 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

AUTOSAR AP R22-11

**Cloud**

**Diagnostic Client**

**Server**

• [Software Package](#page-9-6) transfer: A phase in which, one or several [Software](#page-9-6) [Packages](#page-9-6) are transferred from the [UCM](#page-9-2)'s Client Application to the internal buffer

• [Software Package](#page-9-6) processing: A phase in which the [UCM](#page-9-2) performs the operation ([kInstall](#page-92-4), [kUpdate](#page-92-5), [kRemove](#page-92-6)) on the relevant [SoftwareCluster](#page-131-0). For

• Activation: A phase in which the [UCM](#page-9-2) checks the dependencies of the [Soft](#page-131-0)[wareCluster](#page-131-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-131-0)s can be executed properly (via [State Management](#page-9-10)) prior to finishing the update. For further information see

<span id="page-30-0"></span>**[SWS\_UCM\_00122] [Software Package](#page-9-6) utilization** dThe unit for deployment that the [UCM](#page-9-2) shall take as input is called [Software Package](#page-9-6), see [\[1\]](#page-11-3). Each [Software](#page-9-6)

• 'Sub'-[SoftwareCluster](#page-131-0) : It is a [SoftwareCluster](#page-131-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-131-0) : It is a [SoftwareCluster](#page-131-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-131-0)s, which thus

A [SoftwareCluster](#page-131-0) can be of the following categories expressed by the attribute

• APPLICATION\_LAYER: the [SoftwareCluster](#page-131-0) can be removed by UCM

• PLATFORM\_CORE: the [SoftwareCluster](#page-131-0) cannot be removed as it would break

• PLATFORM: the [SoftwareCluster](#page-131-0) is part of the platform software and can be

<span id="page-30-1"></span>**[SWS\_UCM\_00245]**{DRAFT} **Software Cluster category** d[UCM](#page-9-2) shall not remove a [SoftwareCluster](#page-131-0) that has [installationBehavior](#page-132-0) set to value [cannotBeRe](#page-133-0)[moved](#page-133-0). In case of such an attempt, [UCM](#page-9-2) shall raise [ApplicationError](#page-9-13) [SwclRe-](#page-120-0)

A [Software Package](#page-9-6) has to be modelled as a so-called [SoftwareCluster](#page-131-0) which describes the content of a [Software Package](#page-9-6) that is downloaded or uploaded to the

31 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Package](#page-9-6) shall address a single [SoftwareCluster](#page-131-0).c*[\(RS\\_UCM\\_00026\)](#page-22-0)*

address, containing processes, executables and further elements

of the [UCM](#page-9-2). For further information see chapter [7.1.3.](#page-34-0)

further information see chapter [7.1.5.](#page-42-0)

chapter [7.1.6](#page-46-2)

**7.1.2.1.1 Software Package**

form a logical group.

[SoftwareCluster](#page-131-0).[category](#page-130-0) :

the system.

removed

A [SoftwareCluster](#page-131-0) can act in two roles:

[movalDenied](#page-120-0).c*[\(RS\\_UCM\\_00028,](#page-22-1) [RS\\_UCM\\_00029\)](#page-22-2)*

[AUTOSAR Adaptive Platform](#page-9-1), see [\[10\]](#page-11-12).

Management

The term [Software Package](#page-9-6) is used for the "physical", uploadable [Software](#page-9-6) [Package](#page-9-6) that is processed by [UCM](#page-9-2) whereas the term [SoftwareCluster](#page-131-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-131-0) is define by references to all required model elements. The [SoftwareCluster](#page-131-0) and the related model elements define the content of the manifest that is part of the [Software](#page-9-6) [Package](#page-9-6). The [Software Package](#page-9-6) format and the update scope are described in

<span id="page-31-0"></span>**[SWS\_UCM\_CONSTR\_00012]**{DRAFT} dThe [SoftwareCluster](#page-131-0) aggregation of [ArtifactChecksum](#page-128-1) shall not include the uri of this same [SoftwareCluster](#page-131-0) mani-

The uri attribute in [ArtifactChecksum](#page-128-1) is referring to the artifact contained in the

Each [Software Package](#page-9-6) addresses a single [SoftwareCluster](#page-131-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-131-0)

Software Package A

SoftwareCluster A

Signed container

Executables

Data

Manifests

Software Cluster Manifest

Software Package Manifest

Authentication tag

<span id="page-31-1"></span>Authentication tag

**Figure 7.3: [Software Package](#page-9-6) content description**

32 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Signed container

chapter "Content of a [Software Package](#page-9-6)" as well as in [\[11\]](#page-11-13).

fest.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

<span id="page-31-2"></span>**7.1.2.1.2 Content of a Software Package**

[ter](#page-131-0)) as the example sketched in Figure [7.3.](#page-31-1)

[SoftwareCluster](#page-131-0).

Software Package A

Software Package Manifest

Authentication tag

Signed container

SoftwareCluster Executables

Data

Manifests

Management

A single [Software Package](#page-9-6) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-9-4), kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive Plat-](#page-9-1)

The [Software Package](#page-9-6) manifest is recommended to be sent at the beginning in order for [UCM](#page-9-2) to have early information of for instance memory usage or streaming.

An exemplary implementation of the adaptive workflow with [Software Packages](#page-9-6) can be seen in chapter Methodology and Manifest in [\[11\]](#page-11-13). For more details on the

<span id="page-32-0"></span>**[SWS\_UCM\_00112] [Software Cluster](#page-9-8) and version** d[SoftwareCluster](#page-131-0)'s manifest shall include a name and a version following description of [StrongRevisionLa-](#page-134-0)

<span id="page-32-2"></span>**[SWS\_UCM\_CONSTR\_00001]** dIf any content (for instance an executable or persistent data) of an already installed [SoftwareCluster](#page-131-0) is modified by an incoming [Software Package](#page-9-6), then the version number of the incoming [SoftwareCluster](#page-131-0) indicated in the [Software Package](#page-9-6) shall be higher than the version number of the already installed [SoftwareCluster](#page-131-0).c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_-](#page-18-0)*

If the constraint is violated, an error will be raised according to [\[SWS\\_UCM\\_00103\]](#page-58-5).

A higher version number is achieved by an increment of the MajorVersion, the Mi-

If there is a need to downgrade a failing [SoftwareCluster](#page-131-0) (for instance, malfunction in the field that was not detected at activation), it will therefore be needed to repackage the same old [SoftwareCluster](#page-131-0) that was properly working with an higher version

<span id="page-32-1"></span>**[SWS\_UCM\_00130] [Software Cluster](#page-9-8) and version error** dIf [SoftwareClus](#page-131-0)[ter](#page-131-0)'s manifest does not contain any [SoftwareCluster](#page-131-0).[version](#page-132-1) following description of [StrongRevisionLabelString](#page-134-0), [UCM](#page-9-2) shall raise the [ApplicationError](#page-9-13)

<span id="page-32-3"></span>**[SWS\_UCM\_CONSTR\_00014]**{DRAFT} **Software Package and Software Cluster shortNames** d[SoftwarePackage](#page-133-1) and the referenced [SoftwareCluster](#page-131-0) shall share the same [shortName](#page-131-1) in order to be able to compare their versions.c*[\(RS\\_UCM\\_-](#page-23-0)*

Updating and rolling back of persisted data is handled completely by the application using persistency without involvement of [UCM](#page-9-2). A detailed explanation can be found in the Persistency Specification [\[12\]](#page-11-14). An exception here is the removal of persistent data

33 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Software Package](#page-9-6) class, you can refer to [SoftwarePackage](#page-133-1)

[belString](#page-134-0).c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

norVersion, or the PatchVersion.

[InvalidPackageManifest](#page-120-1).c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

**7.1.2.1.3 Applications Persisted Data**

after a [SoftwareCluster](#page-131-0) is removed.

[form](#page-9-1).

*[00011\)](#page-18-0)*

number.

*[00033\)](#page-23-0)*

Management

<span id="page-33-3"></span>**[SWS\_UCM\_00184] Persistent data clean-up after Software Cluster removal** d[UCM](#page-9-2) shall remove persistent data of a removed [SoftwareCluster](#page-131-0) by aggregating the information given in the application manifest, namely PersistencyKeyValueStorage.uri and PersistencyFileStorage.uri, in order to leave the [AUTOSAR Adaptive Platform](#page-9-1) and the file system clean.c*[\(RS\\_UCM\\_00026,](#page-22-0) [RS\\_UCM\\_00005,](#page-17-0) [RS\\_UCM\\_00004\)](#page-17-1)*

<span id="page-33-4"></span>**[SWS\_UCM\_00273]**{DRAFT} **Persistent data clean-up after Software Cluster update that removes a process** d[UCM](#page-9-2) shall remove persistent data of a removed process by aggregating the information given in the execution manifest, namely PersistencyKeyValueStorage.uri and PersistencyFileStorage.uri, in order to leave the [AUTOSAR Adaptive Platform](#page-9-1) and the file system clean.c*[\(RS\\_UCM\\_00026,](#page-22-0) [RS\\_-](#page-17-0)*

Processes within a [SoftwareCluster](#page-131-0) can have functional dependencies toward

<span id="page-33-5"></span>**[SWS\_UCM\_00120]**{DRAFT} **Runtime dependencies check** dBefore the activation of the new software version triggered by [Activate](#page-100-2) method call, [UCM](#page-9-2) shall check runtime

The rationale is, if [UCM](#page-9-2) has to process several [Software Packages](#page-9-6), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-9-6)

[Software Package](#page-9-6) processed by [UCM](#page-9-2) can contain [Adaptive Applications](#page-9-4), updates to [AUTOSAR Adaptive Platform](#page-9-1) itself or to the underlying OS. Update type

<span id="page-33-2"></span>**[SWS\_UCM\_00099] Update of [Adaptive Application](#page-9-4)** d[UCM](#page-9-2) shall be able to up-

<span id="page-33-6"></span>**[SWS\_UCM\_00100]**{DRAFT} **Update of [Functional Clusters](#page-9-9)** d[UCM](#page-9-2) shall be able

<span id="page-33-7"></span>**[SWS\_UCM\_00101]**{DRAFT} **Update of Host** d[UCM](#page-9-2) shall be able to update the under-

Definition of an updatable state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be

34 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

to update all [Functional Clusters](#page-9-9), including [UCM](#page-9-2) itself.c*[\(RS\\_UCM\\_00028\)](#page-22-1)*

lying OS hosting the [AUTOSAR Adaptive Platform](#page-9-1).c*[\(RS\\_UCM\\_00029\)](#page-22-2)*

Dependencies are described in the [SoftwareCluster](#page-131-0) metamodel, see [\[10\]](#page-11-12).

*[UCM\\_00005,](#page-17-0) [RS\\_UCM\\_00004\)](#page-17-1)*

<span id="page-33-0"></span>**7.1.2.2 Runtime dependencies**

dependencies.c*[\(RS\\_UCM\\_00007\)](#page-17-2)*

other [SoftwareCluster](#page-131-0)s.

Persistent data can include administrative and backup data.

process but must be fulfilled before changes can be activated.

<span id="page-33-1"></span>**7.1.2.3 Update scope and State Management**

depends on the content of the [Software Package](#page-9-6).

date [Adaptive Applications](#page-9-4)c*[\(RS\\_UCM\\_00001\)](#page-16-2)*

Management

switched into a predefined state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block

<span id="page-34-1"></span>**[SWS\_UCM\_00257] Update session** dTo confirm the system is in an updatable state, [UCM](#page-9-2) shall start an update session by calling [State Management](#page-9-10) UpdateRequest Service Interface RequestUpdateSession method after its dependency check triggered by [Activate](#page-100-2) method call successfully completes.c*[\(RS\\_UCM\\_00026,](#page-22-0) [RS\\_-](#page-17-3)*

<span id="page-34-2"></span>**[SWS\_UCM\_00258] Update session rejected** dIf [State Management](#page-9-10) UpdateRequest Service Interface RequestUpdateSession method call raises error kRejected, [UCM](#page-9-2) shall transition from [kActivating](#page-92-7) to [kReady](#page-92-8) states and [Ac](#page-100-2)[tivate](#page-100-2) method call shall return [ApplicationError](#page-9-13) [UpdateSessionRejected](#page-120-2).c

If update session could be recurrently rejected, it is up to implementer to cache the dependency check result in order to avoid unnecessary computation and compute it

During the update session, the minimum applications required for the Update process should be executed. This way system is more robust, more resources are free and user is blocked from using applications, of which failure could cause safety risk to the

Update of some components require a Machine reset to be performed. These components should be configured to be part of [Function Group](#page-9-14) [MachineFG](#page-9-15), as the update sequence of [Function Group](#page-9-14) [MachineFG](#page-9-15) includes a [Machine](#page-9-5) reset. [Ex](#page-9-16)[ecution Management](#page-9-16), [State Management](#page-9-10), [Communication Management](#page-9-17) and [UCM](#page-9-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on [Function Group](#page-9-14)

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each [Software Package](#page-9-6) gets its own state as soon as it is being transferred to [UCM](#page-9-2). The state machines in Fig. [7.4](#page-35-2) specify the lifecycle of a [Software Package](#page-9-6) that is transferred to and processed by [UCM](#page-9-2). During this lifecycle, a [Software Package](#page-9-6) is

The [UCM](#page-9-2) has the possibility to keep the [Software Package](#page-9-6) in [kTransferred](#page-88-6) states in case it failed and retry later: transferring [Software Package](#page-9-6) can be costly, if

35 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

using functionality which might be interrupted by the update sequence.

*[UCM\\_00003\)](#page-17-3)*

only once.

user.

*[\(RS\\_UCM\\_00026,](#page-22-0) [RS\\_UCM\\_00024\)](#page-21-0)*

[MachineFG](#page-9-15) can be found in [State Management](#page-9-10).

uniquely identified with an [id](#page-106-1) that [UCM](#page-9-2) provides to the client.

<span id="page-34-0"></span>**7.1.3 Transferring Software Packages**

Management

Stored transfer blocks ?

[transfer blocks not stored]

Finish,

RevertProcessedSwPackages

RevertProcessedSwPackages

it is authenticated, there could be no reason to delete it if the update has not been

**kTransferring kTransferred kProcessing**

Cancel

ProcessSwPackage

[transfer blocks not stored]

DeleteTransfer

Final

D eleteTransfer

[ProcessSwPackageDone]

<span id="page-35-2"></span>**Figure 7.4: State Machine representing [Software Packages](#page-9-6) lifecycle**

<span id="page-35-0"></span>**[SWS\_UCM\_00007] Data transfer at any time** d[UCM](#page-9-2) shall provide support to transfer [Software Packages](#page-9-6) at any time when [UCM](#page-9-2) is running. Transferring is decoupled from the [UCM](#page-9-2) Package Management states.c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0)*

<span id="page-35-1"></span>**[SWS\_UCM\_00272]**{DRAFT} **Transfer block size** d[TransferStart](#page-106-2) shall return BlockSize parameter to indicate the maximum block size (unit: bytes, as defined by [maxBlockSize](#page-134-1)) to be allowed to transfer in one [TransferData](#page-104-1) method call.c

The block size should be aligned to flashing capability in case of Classic Platform

36 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

successfully finished.

TransferData

ProcessSwPackage

**kProcessingStream**

*[RS\\_UCM\\_00025\)](#page-21-1)*

*[\(RS\\_UCM\\_00025\)](#page-21-1)*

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

D eleteTransfer

Management

**kProcessed**

[ProcessSwPackageDone]

<span id="page-36-3"></span>**[SWS\_UCM\_00088] Preparation of data transfer** dData transfer shall be prepared with the method [TransferStart](#page-106-2). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-9-2) assigns an [id](#page-106-1) for the [Software](#page-9-6) [Package](#page-9-6) to be transferred.c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

While a [Software Package](#page-9-6) is being transferred, if [UCM](#page-9-2) receives a subsequent [TransferStart](#page-112-0) call targeting another [Software Package](#page-9-6), [UCM](#page-9-2) should make sure that the sum of the size of both [Software Package](#page-9-6)s (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-9-2) buffer. Otherwise, the [TransferStart](#page-112-0) should raise the [ApplicationError](#page-9-13) [Insufficient-](#page-120-3)[Memory](#page-120-3) and the newly requested transmission should be rejected as described above.

<span id="page-36-1"></span>**[SWS\_UCM\_00008] Executing the data transfer** dAfter successful call of [Trans](#page-106-2)[ferStart](#page-106-2) method, the transmission of the [Software Package](#page-9-6) block-wise shall be supported by the method [TransferData](#page-104-1).c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_-](#page-21-1)*

<span id="page-36-4"></span>**[SWS\_UCM\_00145] Sequential order of data transfer** dThe method [Transfer-](#page-104-1)[Data](#page-104-1) shall support the parameter [blockCounter](#page-104-2) that shall start with 0x01 and be incremented by one for each subsequent block.c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0)*

<span id="page-36-2"></span>**[SWS\_UCM\_00010] End of data transfer** dAfter transmission of a [Software Pack](#page-9-6)[age](#page-9-6) is completed, the transmission can be finished with method [TransferExit](#page-105-0).c

[Software Package](#page-9-6) contains authentication and integrity tags, which are used during

<span id="page-36-6"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel** dHandling of multiple data

If [UCM](#page-9-2) provide enough buffering resources for [Software Packages](#page-9-6), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-9-1)[tive Platform](#page-9-1)) of [Software Packages](#page-9-6) described by the state [kProcessing](#page-92-9) is

<span id="page-36-5"></span>**[SWS\_UCM\_00021] Deleting transferred [Software Packages](#page-9-6)** d[UCM](#page-9-2) shall provide a method [DeleteTransfer](#page-100-3) that shall delete the targeted [Software Package](#page-9-6) and free the resources reserved to store that [Software Package](#page-9-6).c*[\(RS\\_UCM\\_00018\)](#page-19-1)*

<span id="page-36-0"></span>**[SWS\_UCM\_00069]**{OBSOLETE} **Report information on [Software Packages](#page-9-6)** [d](#page-9-2) [UCM](#page-9-2) shall provide a method [GetSwPackages](#page-102-1) of the interface service [PackageMan](#page-100-0)[agement](#page-100-0) to provide the [Software Packages](#page-9-6)' identifiers, names, versions, states, consecutive bytes received and consecutive blocks received.c*[\(RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-16-1)*

At the invocation of method [GetSwPackages](#page-102-1) of the service interface [PackageMan](#page-100-0)[agement](#page-100-0), [UCM](#page-9-2) returns the [Software Packages](#page-9-6)' identifiers, names, versions, states,

37 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

the transfer sequence to authenticate the content of the [Software Package](#page-9-6).

transfers in parallel shall be supported by [UCM](#page-9-2).c*[\(RS\\_UCM\\_00019\)](#page-20-0)*

consecutive bytes received and consecutive blocks received.

*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

*[UCM\\_00025\)](#page-21-1)*

*[RS\\_UCM\\_00025\)](#page-21-1)*

further detailed in Sect. [7.1.5.](#page-42-0)

*[UCM\\_00002\)](#page-16-1)*

Management

If [Software Package](#page-9-6) is in [kTransferring](#page-88-7) state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-102-1)[Packages](#page-102-1) should return empty values except for TransferID, ConsecutiveBytesRe-

<span id="page-37-4"></span>**[SWS\_UCM\_00216] Validity of TransferId** dThe TransferId of a [Software Package](#page-9-6) shall be invalidated for further use when it reaches final lifecycle state.c*[\(RS\\_UCM\\_-](#page-20-0)*

<span id="page-37-2"></span>**[SWS\_UCM\_00140] [UCM](#page-9-2) insufficient memory** d[TransferStart](#page-106-2) method shall raise the [ApplicationError](#page-9-13) [InsufficientMemory](#page-120-3) if the [UCM](#page-9-2) buffer has not enough resources to store the corresponding [Software Package](#page-9-6).c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_-](#page-20-0)*

[TransferData](#page-104-1) executes the following checks. It is recommended to follow the speci-

<span id="page-37-3"></span>**[SWS\_UCM\_00275]**{DRAFT} **[TransferData](#page-104-1) error handling order** d[Transfer-](#page-104-1)[Data](#page-104-1) method shall check the following error conditions and return the respective error

38 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

ceived and ConsecutiveBlocksReceived at this particular state.

[TransferStart](#page-106-2) allocates resources for the client transfer.

<span id="page-37-0"></span>**7.1.3.1 Error handling in TransferStart**

<span id="page-37-1"></span>**7.1.3.2 Error handling in TransferData**

*[UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

1. [\[SWS\\_UCM\\_00208\]](#page-38-7)

2. [\[SWS\\_UCM\\_00203\]](#page-38-6)

3. [\[SWS\\_UCM\\_00204\]](#page-38-4)

4. [\[SWS\\_UCM\\_00243\]](#page-38-2)

5. [\[SWS\\_UCM\\_00205\]](#page-38-5)

6. [\[SWS\\_UCM\\_00206\]](#page-38-1)

7. [\[SWS\\_UCM\\_00289\]](#page-38-3)

8. [\[SWS\\_UCM\\_00207\]](#page-38-0)

9. [\[SWS\\_UCM\\_00294\]](#page-39-3)

10. [\[SWS\\_UCM\\_00098\]](#page-39-1)

11. [\[SWS\\_UCM\\_00092\]](#page-40-0)

12. [\[SWS\\_UCM\\_00245\]](#page-30-1)

*[00019\)](#page-20-0)*

fied order.

code.

Management

13. [\[SWS\\_UCM\\_00103\]](#page-58-5)

c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

value.c*[\(RS\\_UCM\\_00014,](#page-19-2) [RS\\_UCM\\_00019\)](#page-20-0)*

*[RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

ferred block.c*[\(RS\\_UCM\\_00013\)](#page-19-0)*

*[\(RS\\_UCM\\_00012\)](#page-18-1)*

application.

[plicationError](#page-9-13) [OperationNotPermitted](#page-120-4)c*[\(RS\\_UCM\\_00019\)](#page-20-0)*

[Size](#page-120-7).c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00014,](#page-19-2) [RS\\_UCM\\_00025\)](#page-21-1)*

<span id="page-38-7"></span>**[SWS\_UCM\_00208] [TransferData](#page-104-1) OperationNotPermitted** dCalling [Transfer-](#page-104-1)[Data](#page-104-1) after calling [TransferExit](#page-105-0) for a specific TransferId shall raise the error [Ap-](#page-9-13)

<span id="page-38-6"></span>**[SWS\_UCM\_00203] [TransferData](#page-104-1) InvalidTransferId** d[TransferData](#page-104-1) shall raise the error [ApplicationError](#page-9-13) [InvalidTransferId](#page-120-5) in case an invalid TransferId (An ID that was not initiated by [TransferStart](#page-106-2) or marked invalid by [DeleteTrans](#page-100-3)[fer](#page-100-3) or [RevertProcessedSwPackages](#page-104-0)) is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-20-0)*

<span id="page-38-4"></span>**[SWS\_UCM\_00204] [TransferData](#page-104-1) IncorrectBlock** d[TransferData](#page-104-1) shall raise [ApplicationError](#page-9-13) [IncorrectBlock](#page-120-6) upon receipt of a block counter value that is successfully transmitted to [UCM](#page-9-2) before or upon receipt of an unexpected block counter

<span id="page-38-2"></span>**[SWS\_UCM\_00243] Too big block size received by UCM** dIn the case the received block size with [TransferData](#page-104-1) exceeds the block size returned by [TransferStart](#page-106-2) for the same TransferId, [UCM](#page-9-2) shall raise the [ApplicationError](#page-9-13) [IncorrectBlock-](#page-120-7)

<span id="page-38-5"></span>**[SWS\_UCM\_00205] [TransferData](#page-104-1) IncorrectSize** dIn case the transferred Software package size exceeds the provided size in [TransferStart](#page-106-2), [TransferData](#page-104-1) shall raise [ApplicationError](#page-9-13) [IncorrectSize](#page-120-8)c*[\(RS\\_UCM\\_00014,](#page-19-2) [RS\\_UCM\\_00019\)](#page-20-0)*

<span id="page-38-1"></span>**[SWS\_UCM\_00206] [TransferData](#page-104-1) InsufficientMemory** d[TransferData](#page-104-1) shall raise the error [ApplicationError](#page-9-13) [InsufficientMemory](#page-120-3) if resources to store the [Software Package](#page-9-6) ceased to exist during the transfer operation.c*[\(RS\\_UCM\\_00013,](#page-19-0)*

<span id="page-38-3"></span>**[SWS\_UCM\_00289]**{DRAFT} **[TransferData](#page-104-1) TransferFailed** d[TransferData](#page-104-1) shall raise the error [ApplicationError](#page-9-13) [TransferFailed](#page-120-9) if [UCM](#page-9-2) cannot persist trans-

<span id="page-38-0"></span>**[SWS\_UCM\_00207]**{DRAFT}**[TransferData](#page-104-1) BlockInconsistent** dIf [UCM](#page-9-2) checks consistency of Block for each [TransferData](#page-104-1), [UCM](#page-9-2) shall raise the error [Application-](#page-9-13)[Error](#page-9-13) [BlockInconsistent](#page-119-6) in case Consistency check for transferred block fails.c

The [BlockInconsistent](#page-119-6) error is intended to be used by the Flashing Adapter. The Flashing Adapter can calculate additional consistency information for each block internally, e.g. a CRC32 checksum. It can then use UDS protocol to send block data and checksum to the target ECU. In case checksum verification fails, the Flashing Adapter can report the [BlockInconsistent](#page-119-6) error to the [UCM Master](#page-9-12) or diagnostic client

As described in section [7.1.2.1.2](#page-31-2) and [\[10\]](#page-11-12), each [Software Package](#page-9-6) has an authentication tag [CryptoServiceCertificate](#page-128-2) which protects integrity and authenticity.

39 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

Therefore additional consistency check information is not needed. If authentication

<span id="page-39-3"></span>**[SWS\_UCM\_00294]**{DRAFT} **Unsupported package format for UCM** dIn the case the [Software Package](#page-9-6) archiving format is not supported, UCM [TransferData](#page-104-1) method shall return [ApplicationError](#page-9-13) [UnsupportedPackageFormat](#page-120-10).c*[\(RS\\_-](#page-21-1)*

<span id="page-39-1"></span>**[SWS\_UCM\_00098]**{DRAFT} **[Software Package](#page-9-6) Authentication failure** d[UCM](#page-9-2) shall raise the [ApplicationError](#page-9-13) [AuthenticationFailed](#page-119-7), if the [Software](#page-9-6) [Package](#page-9-6) authentication check fails.c*[\(RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_-](#page-21-1)*

This error can happen when [TransferData](#page-104-1), [TransferExit](#page-105-0) and [ProcessSwPack](#page-103-0)[age](#page-103-0) methods are called. When [AuthenticationFailed](#page-119-7) error is raised, it is up to client to decide if a [DeleteTransfer](#page-100-3) will be called or not. The behaviour may vary

[TransferData](#page-104-1) checks the package version format in accordance to

[TransferData](#page-104-1) checks if the [Software Cluster](#page-9-8) to be removed has attribute [in](#page-132-0)[stallationBehavior](#page-132-0) set to cannotBeRemoved. If this is the case, [UCM](#page-9-2) shall not

[TransferData](#page-104-1) checks if the [Software Cluster](#page-9-8) version being updated is older than currently present in [Machine](#page-9-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-58-5) ([OldVer-](#page-120-12)

<span id="page-39-2"></span>**[SWS\_UCM\_00276]**{DRAFT} **[TransferExit](#page-105-0) error handling order** d[Transfer-](#page-105-0)[Exit](#page-105-0) method shall check the following error conditions and return the respective error

40 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

depending on the life cycle, meaning R&D phase or on the field phase.

[\[SWS\\_UCM\\_00161\]](#page-44-2) ([IncompatiblePackageVersion](#page-120-11)).

remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-30-1).

<span id="page-39-0"></span>**7.1.3.3 Error handling in TransferExit**

1. [\[SWS\\_UCM\\_00148\]](#page-40-3)

2. [\[SWS\\_UCM\\_00212\]](#page-40-4)

3. [\[SWS\\_UCM\\_00087\]](#page-40-2)

4. [\[SWS\\_UCM\\_00294\]](#page-39-3)

5. [\[SWS\\_UCM\\_00098\]](#page-39-1)

6. [\[SWS\\_UCM\\_00092\]](#page-40-0)

7. [\[SWS\\_UCM\\_00161\]](#page-44-2)

8. [\[SWS\\_UCM\\_00213\]](#page-40-1)

9. [\[SWS\\_UCM\\_00245\]](#page-30-1)

check fails, [AuthenticationFailed](#page-119-7) error is intended to be used instead.

*[UCM\\_00025\)](#page-21-1)*

*[00025\)](#page-21-1)*

[sion](#page-120-12)).

code.

Management

10. [\[SWS\\_UCM\\_00103\]](#page-58-5)

by the client.c*[\(RS\\_UCM\\_00019\)](#page-20-0)*

*[UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

[thenticationFailed](#page-119-7)).

[\[SWS\\_UCM\\_00245\]](#page-30-1).

[sion](#page-120-12)).

*[00019\)](#page-20-0)*

c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

<span id="page-40-3"></span>**[SWS\_UCM\_00148] Transfer sequence order** dCalling [TransferExit](#page-105-0) without calling [TransferData](#page-104-1) at least once or after [TransferExit](#page-105-0) is called for a specific TransferID, shall raise the [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4).c*[\(RS\\_UCM\\_-](#page-20-0)*

<span id="page-40-4"></span>**[SWS\_UCM\_00212] [TransferExit](#page-105-0) InvalidTransferId** dTransferExit shall raise the error [ApplicationError](#page-9-13) [InvalidTransferId](#page-120-5) in case an invalid TransferId is sent

<span id="page-40-2"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred** dWhen [Transfer-](#page-105-0)[Exit](#page-105-0) method is called, [UCM](#page-9-2) shall check if all blocks of the [Software Package](#page-9-6) have been transferred according to the [size](#page-106-3) parameter of [TransferStart](#page-106-2). If not [UCM](#page-9-2) shall return [ApplicationError](#page-9-13) [InsufficientData](#page-120-13).c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_-](#page-20-0)*

[TransferExit](#page-105-0) checks if the [Software Package](#page-9-6) archiving format is supported in

[TransferExit](#page-105-0) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-39-1) ([Au-](#page-119-7)

<span id="page-40-0"></span>**[SWS\_UCM\_00092] Software Package integrity** dWhen [TransferData](#page-104-1) or [Trans](#page-105-0)[ferExit](#page-105-0) method is called, [UCM](#page-9-2) shall raise the [ApplicationError](#page-9-13) [PackageIncon](#page-120-14)[sistent](#page-120-14) if the [Software Package](#page-9-6) [integrity check](#page-9-18) fails. This Software Package integrity check may be realized by the [UCM](#page-9-2) via a Software Package Checksum

[TransferExit](#page-105-0) checks the package version format in accordance to

<span id="page-40-1"></span>**[SWS\_UCM\_00213] [TransferExit](#page-105-0) [InvalidPackageManifest](#page-120-1)** d[TransferExit](#page-105-0) shall raise the error [ApplicationError](#page-9-13) [InvalidPackageManifest](#page-120-1) upon receival

[TransferExit](#page-105-0) checks if the [Software Cluster](#page-9-8) to be removed is from category PLATFORM\_CORE. If this is the case, [UCM](#page-9-2) shall not remove it in accordance to

[TransferExit](#page-105-0) checks if the [Software Cluster](#page-9-8) version being updated is older than currently present in [Machine](#page-9-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-58-5) ([OldVer-](#page-120-12)

41 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

accordance to [\[SWS\\_UCM\\_00294\]](#page-39-3) ([UnsupportedPackageFormat](#page-120-10)).

check or via other mechanisms.c*[\(RS\\_UCM\\_00012,](#page-18-1) [RS\\_UCM\\_00006\)](#page-17-4)*

[\[SWS\\_UCM\\_00161\]](#page-44-2) ([IncompatiblePackageVersion](#page-120-11)).

of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

Management

<span id="page-41-0"></span>**7.1.3.4 Error handling in DeleteTransfer**

ferId is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-20-0)*

c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

<span id="page-41-1"></span>**7.1.4 Processing of Software Packages from a stream**

The following requirements apply for this use case.

called.c*[\(RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025\)](#page-21-1)*

[DeleteTransfer](#page-100-3) checks if the supplied parameter TransferId is valid.

[ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4).c*[\(RS\\_UCM\\_00019\)](#page-20-0)*

state [kProcessingStream](#page-88-8).c*[\(RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025\)](#page-21-1)*

[age](#page-9-6) in state [kProcessingStream](#page-88-8).c*[\(RS\\_UCM\\_00020,](#page-20-1) [RS\\_UCM\\_00025\)](#page-21-1)*

error code.

*[UCM\\_00025\)](#page-21-1)*

1. [\[SWS\\_UCM\\_00214\]](#page-41-4)

2. [\[SWS\\_UCM\\_00215\]](#page-41-5)

<span id="page-41-3"></span>**[SWS\_UCM\_00283]**{DRAFT} **[DeleteTransfer](#page-100-3) error handling order** d[Delete-](#page-100-3)[Transfer](#page-100-3) method shall check the following error conditions and return the respective

<span id="page-41-4"></span>**[SWS\_UCM\_00214] [DeleteTransfer](#page-100-3) InvalidTransferId** d[DeleteTransfer](#page-100-3) shall raise the error [ApplicationError](#page-9-13) [InvalidTransferId](#page-120-5) in case an invalid Trans-

<span id="page-41-5"></span>**[SWS\_UCM\_00215] [DeleteTransfer](#page-100-3) OperationNotPermitted** dCalling [Delete-](#page-100-3)[Transfer](#page-100-3) during processing or during the processing stream shall raise the error

It is also possible to process a [Software Package](#page-9-6) while the transfer is still ongoing.

<span id="page-41-2"></span>**[SWS\_UCM\_00165] Processing from stream** dThe UCM may support calling [ProcessSwPackage](#page-103-0) directly from stream without waiting to receive the [Software](#page-9-6) [Package](#page-9-6) completely.c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00003,](#page-17-3) [RS\\_UCM\\_00004,](#page-17-1) [RS\\_-](#page-21-1)*

<span id="page-41-7"></span>**[SWS\_UCM\_00166] Processing from stream state** dIf UCM supports processing from stream and is in state [kIdle](#page-92-10) or [kReady](#page-92-8), the method [ProcessSwPackage](#page-103-0) for a [Software Package](#page-9-6) in state [kTransferring](#page-88-7) shall set this [Software Package](#page-9-6) to

<span id="page-41-6"></span>**[SWS\_UCM\_00167]**{DRAFT} **Cancelling streamed packages** dWhen [Cancel](#page-100-4) is called, [UCM](#page-9-2) shall remove all temporary and processed data of a [Software Pack-](#page-9-6)

<span id="page-41-8"></span>**[SWS\_UCM\_00168] Transferring while processing from stream** d[Software](#page-9-6) [Package](#page-9-6) state shall remain in [kProcessingStream](#page-88-8) when [TransferData](#page-104-1) is

<span id="page-41-9"></span>**[SWS\_UCM\_00169] Finishing transfer while processing from stream** d[Software](#page-9-6) [Package](#page-9-6) state shall be set to [kProcessed](#page-88-9) when [TransferExit](#page-105-0) is called and the [Software Package](#page-9-6) is completely processed.c*[\(RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025\)](#page-21-1)*

42 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-42-3"></span>**[SWS\_UCM\_00200] Failing authentication** d[UCM](#page-9-2) shall delete the [Software Pack](#page-9-6)[age](#page-9-6) and its related data processed by [ProcessSwPackage](#page-103-0) call if authentication is failing at [TransferExit](#page-105-0) or [ProcessSwPackage](#page-103-0) call.c*[\(RS\\_UCM\\_00039,](#page-25-0) [RS\\_UCM\\_-](#page-17-4)*

In contrast to package transmission, only one [Software Package](#page-9-6) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-9-6) to describe the tasks [UCM](#page-9-2) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-9-2) is the same in any case. For an update of an existing application, the [Software Package](#page-9-6) can contain only partial data, e.g. just an updated version of the execution manifest. Any [UCM](#page-9-2) Client need to confirm that [UCM](#page-9-2) is in [kIdle](#page-92-10) [CurrentStatus](#page-100-5) state before starting any up-

<span id="page-42-1"></span>**[SWS\_UCM\_00001]**{OBSOLETE} **Starting the package processing** d[UCM](#page-9-2) shall provide a method [ProcessSwPackage](#page-103-0) to process transferred [Software Package](#page-9-6). [id](#page-103-1) corresponding to [Software Package](#page-9-6) shall be provided for this method.c*[\(RS\\_UCM\\_-](#page-16-2)*

At the invocation of method [ProcessSwPackage](#page-103-0), [UCM](#page-9-2) processes transferred [Soft-](#page-9-6)

<span id="page-42-2"></span>**[SWS\_UCM\_00137] Processing several update [Software Packages](#page-9-6)** d[UCM](#page-9-2) shall support processing of several [Software Packages](#page-9-6), not in parallel, by calling method [ProcessSwPackage](#page-103-0) several times in sequence.c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_-](#page-17-1)*

<span id="page-42-5"></span>**[SWS\_UCM\_00018]**{OBSOLETE} **Providing Progress Information** d[UCM](#page-9-2) shall provide a method [GetSwProcessProgress](#page-103-2) to query the progress of executing the [Pro](#page-103-0)[cessSwPackage](#page-103-0) method call for provided TransferId. Parameter [progress](#page-103-3) shall be set to a value representing the progress between 0% and 100% (0x00 ... 0x64).c*[\(RS\\_-](#page-20-2)*

At the invocation of method [GetSwProcessProgress](#page-103-2), [UCM](#page-9-2) returns the progress of executing the [ProcessSwPackage](#page-103-0) method call for provided TransferId. Parameter [progress](#page-103-3) will be set to a value representing the progress between 0% and 100%

<span id="page-42-4"></span>**[SWS\_UCM\_00003] Cancelling the package processing** dOn call of [Cancel](#page-100-4) method, [UCM](#page-9-2) shall abort the running package processing task, undo the changes to

43 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[ware Package](#page-9-6) with [id](#page-103-1) argument corresponding to this [Software Package](#page-9-6).

During package processing, the progress is provided.

*[00006\)](#page-17-4)*

<span id="page-42-0"></span>**7.1.5 Processing Software Packages**

date (process/activate).

*[00001,](#page-16-2) [RS\\_UCM\\_00004\)](#page-17-1)*

*[UCM\\_00004\)](#page-17-1)*

*[UCM\\_00023\)](#page-20-2)*

(0x00 ... 0x64).

Management

the [Software Cluster](#page-9-8) for which processing started and free the reserved resources

<span id="page-43-1"></span>**[SWS\_UCM\_00024] Revert all processed [Software Packages](#page-9-6)** d[UCM](#page-9-2) shall provide a method [RevertProcessedSwPackages](#page-104-0) to revert all changes done with [Pro-](#page-103-0)

The main difference between a [RevertProcessedSwPackages](#page-104-0) and a [Rollback](#page-104-3) is that the former can only be performed before the successful activation of the targeted [Software Package](#page-9-6)(s) while the latter can only be performed after such activation.

Depending on the capabilities of [UCM](#page-9-2) and of the updated target, [RevertPro](#page-104-0)[cessedSwPackages](#page-104-0) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-103-0). [Cancel](#page-100-4) is also used to revert the changes of the [Software](#page-9-6) [Package](#page-9-6) for which processing started by [ProcessSwPackage](#page-103-0) method call and identified by TransferId. For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a [Software](#page-9-6)

<span id="page-43-2"></span>**[SWS\_UCM\_00277]**{DRAFT} **[ProcessSwPackage](#page-103-0) error handling order** d[Pro](#page-103-0)[cessSwPackage](#page-103-0) method shall check the following error conditions and return the re-

44 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

used for it.c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

spective error code.

1. [\[SWS\\_UCM\\_00219\]](#page-44-5)

2. [\[SWS\\_UCM\\_00017\]](#page-44-0)

3. [\[SWS\\_UCM\\_00218\]](#page-44-6)

4. [\[SWS\\_UCM\\_00098\]](#page-39-1)

5. [\[SWS\\_UCM\\_00161\]](#page-44-2)

6. [\[SWS\\_UCM\\_00029\]](#page-44-3)

7. [\[SWS\\_UCM\\_00285\]](#page-44-4)

8. [\[SWS\\_UCM\\_00231\]](#page-45-1)

9. [\[SWS\\_UCM\\_00217\]](#page-45-4)

10. [\[SWS\\_UCM\\_00267\]](#page-45-3)

11. [\[SWS\\_UCM\\_00104\]](#page-45-2)

12. [\[SWS\\_UCM\\_00245\]](#page-30-1)

13. [\[SWS\\_UCM\\_00103\]](#page-58-5)

14. [\[SWS\\_UCM\\_00150\]](#page-45-6)

[cessSwPackage](#page-103-0).c*[\(RS\\_UCM\\_00008\)](#page-17-5)*

[Package](#page-9-6) to restore a stable version of the application.

<span id="page-43-0"></span>**7.1.5.1 Error handling during Processing Software Packages**

Management

<span id="page-44-5"></span>**[SWS\_UCM\_00219] [ProcessSwPackage](#page-103-0) OperationNotPermitted** d[ProcessSw-](#page-103-0)[Package](#page-103-0) shall raise the error [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) in case the processing of the specified [Software Package](#page-9-6) is already done.c*[\(RS\\_-](#page-21-1)*

<span id="page-44-0"></span>**[SWS\_UCM\_00017] Sequential [Software Package](#page-9-6) Processing** dOnce method [ProcessSwPackage](#page-103-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-9-13) [ServiceBusy](#page-120-15) as long as [CurrentSta](#page-100-5)[tus](#page-100-5) is different than [kProcessing](#page-92-9).c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00003,](#page-17-3) [RS\\_UCM\\_-](#page-22-0)*

When [UCM Master](#page-9-12) or [OTA Client](#page-9-19) calls [ProcessSwPackage](#page-103-0) method and it raises [ApplicationError](#page-9-13) [ServiceBusy](#page-120-15), [UCM Master](#page-9-12) can retry the [ProcessSwPack](#page-103-0)[age](#page-103-0) method again later for the same package. This behaviour is configured by [Ucm-](#page-134-2)

<span id="page-44-1"></span>**[SWS\_UCM\_00297]**{DRAFT} **Retry Strategy for ServiceBusy** dWhen [ProcessS](#page-103-0)[wPackage](#page-103-0) returns [ApplicationError](#page-9-13) [ServiceBusy](#page-120-15) more than [maximumNum](#page-134-3)[berOfRetries](#page-134-3) within [retryIntervalTime](#page-134-4), then [UCM Master](#page-9-12) shall cancel the active campaign by transitioning to [kCancelling](#page-97-4) state and delete the failing package.c

If no retry strategy is needed, the maximum number of attempts can be specified as 0

<span id="page-44-6"></span>**[SWS\_UCM\_00218] [ProcessSwPackage](#page-103-0) InvalidTransferId** d[ProcessSwPackage](#page-103-0) shall raise the error [ApplicationError](#page-9-13) [InvalidTransferId](#page-120-5) in case an invalid

[ProcessSwPackage](#page-103-0) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-39-1) [\(](#page-119-7)

<span id="page-44-2"></span>**[SWS\_UCM\_00161] Check Software Package version compatibility against [UCM](#page-9-2) version** dAt ProcessSwPackage, TransferData or TransferExit calls, UCM shall raise [ApplicationError](#page-9-13) [IncompatiblePackageVersion](#page-120-11) if the version for the [Soft](#page-9-6)[ware Package](#page-9-6) expressed by [minimumSupportedUcmVersion](#page-133-2) attribute is higher than the current version of [UCM](#page-9-2) as available in [version](#page-134-5) attribute.c*[\(RS\\_UCM\\_00007\)](#page-17-2)*

The [Software Package](#page-9-6) is generated by a tooling including a packager which version could not match with the [UCM](#page-9-2) version, leading to manifest interpretation issues for

<span id="page-44-3"></span>**[SWS\_UCM\_00029] Consistency Check of Manifest** d[UCM](#page-9-2) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [ApplicationError](#page-9-13)

<span id="page-44-4"></span>**[SWS\_UCM\_00285]**{DRAFT} **Removing or updating a [Software Cluster](#page-9-8) not ex[i](#page-9-8)sting in the [Machine](#page-9-5)** dIf a [Software Package](#page-9-6)'s action is to remove or update a

45 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[InvalidPackageManifest](#page-120-1) if it finds discrepancies there.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00003,](#page-17-3) [RS\\_UCM\\_00026\)](#page-22-0)*

TransferId is sent by the client.c*[\(RS\\_UCM\\_00026\)](#page-22-0)*

c*[\(RS\\_UCM\\_00026\)](#page-22-0)*

*[00026\)](#page-22-0)*

[RetryStrategy](#page-134-2).

in [UcmRetryStrategy](#page-134-2).

[AuthenticationFailed](#page-119-7))

instance.

*[UCM\\_00025,](#page-21-1) [RS\\_UCM\\_00026\)](#page-22-0)*

Management

[Software Cluster](#page-9-8) that is not at one of the states [kPresent](#page-91-7), [kRemoved](#page-91-9), [kUpdat](#page-91-8)[ing](#page-91-8) and [kAdded](#page-91-6), [UCM](#page-9-2) shall raise [ApplicationError](#page-9-13) [SoftwareClusterMissing](#page-120-16)

<span id="page-45-1"></span>**[SWS\_UCM\_00231]**{DRAFT} **[ProcessSwPackage](#page-103-0) IncompatibleDelta** dProcessSwPackage shall raise the error [ApplicationError](#page-9-13) [Incompati](#page-120-17)[bleDelta](#page-120-17) if [deltaPackageApplicableVersion](#page-133-3) is different from the currently

<span id="page-45-4"></span>**[SWS\_UCM\_00217]**{DRAFT} **[ProcessSwPackage](#page-103-0) InsufficientMemory** d[Pro](#page-103-0)[cessSwPackage](#page-103-0) method shall raise the [ApplicationError](#page-9-13) [InsufficientMem](#page-120-3)[ory](#page-120-3) if the UCM buffer has not enough resources to process the corresponding [Soft-](#page-9-6)

<span id="page-45-3"></span>**[SWS\_UCM\_00267]**{DRAFT} **Error when checksum is not recognised at processing time** dIf checksum attribute of [ArtifactChecksum](#page-128-1) or CryptoProvider are not recognised, [UCM](#page-9-2) shall raise the [ApplicationError](#page-9-13) [InvalidChecksumDescrip-](#page-120-18)

<span id="page-45-2"></span>**[SWS\_UCM\_00104] Integrity Check of processed Package** d[UCM](#page-9-2) shall raise the [ApplicationError](#page-9-13) [ProcessedSoftwarePackageInconsistent](#page-120-19) if [integrity](#page-9-18)

This operation is realized by the [UCM](#page-9-2) to verify that it did not corrupt any files during the processing. This [integrity check](#page-9-18) is vendor specific and may be realized by the

[ProcessSwPackage](#page-103-0) checks if the [Software Cluster](#page-9-8) to be removed is from category PLATFORM\_CORE. If this is the case, [UCM](#page-9-2) shall not remove it in accordance to

[ProcessSwPackage](#page-103-0) checks if the [Software Cluster](#page-9-8) version being updated is older than currently present in [Machine](#page-9-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-58-5) ([Old-](#page-120-12)

<span id="page-45-6"></span>**[SWS\_UCM\_00150] Cancellation of a Software Package processing** d[ProcessS](#page-103-0)[wPackage](#page-103-0) method shall raise the [ApplicationError](#page-9-13) [ProcessSwPackageCan](#page-120-20)[celled](#page-120-20) if the [Cancel](#page-100-4) method has been called during the processing of a [Software](#page-9-6)

<span id="page-45-5"></span>**[SWS\_UCM\_00278]**{DRAFT} **[Cancel](#page-100-4) error handling order** d[Cancel](#page-100-4) method shall

46 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

check the following error conditions and return the respective error code.

[check](#page-9-18) of the processed [Software Packages](#page-9-6) fails.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

[UCM](#page-9-2) by checking the payload Checksum or by any other mechanisms.

installed [version](#page-132-1) of the referenced [SoftwareCluster](#page-131-0).c*[\(RS\\_UCM\\_00007\)](#page-17-2)*

when [ProcessSwPackage](#page-103-0) is called.c*[\(RS\\_UCM\\_00015\)](#page-19-3)*

[ware Package](#page-9-6).c*[\(RS\\_UCM\\_00013,](#page-19-0) [RS\\_UCM\\_00025\)](#page-21-1)*

[tion](#page-120-18).c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

[\[SWS\\_UCM\\_00245\]](#page-30-1).

[Package](#page-9-6).c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

1. [\[SWS\\_UCM\\_00234\]](#page-46-3)

2. [\[SWS\\_UCM\\_00235\]](#page-46-4)

<span id="page-45-0"></span>**7.1.5.2 Error handling for Cancel**

[Version](#page-120-12)).

Management

<span id="page-46-3"></span>**[SWS\_UCM\_00234] [Cancel](#page-100-4) OperationNotPermitted** dCancel shall raise the error [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) in case the targeted [Software](#page-9-6) [Package](#page-9-6) processing has not yet started or has been already finished.c*[\(RS\\_UCM\\_-](#page-20-1)*

<span id="page-46-4"></span>**[SWS\_UCM\_00235] [Cancel](#page-100-4) InvalidTransferId** dCancel shall raise the error [Appli](#page-9-13)[cationError](#page-9-13) [InvalidTransferId](#page-120-5) in case an invalid TransferId is sent by the

<span id="page-46-7"></span>**[SWS\_UCM\_00279]**{DRAFT}**[RevertProcessedSwPackages](#page-104-0) error handling order** d[RevertProcessedSwPackages](#page-104-0) method shall check the following error conditions

<span id="page-46-6"></span>**[SWS\_UCM\_00237] [RevertProcessedSwPackages](#page-104-0) OperationNotPermitted** d[Re](#page-104-0)[vertProcessedSwPackages](#page-104-0) method call shall raise the error [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) in case the processed [Software Package](#page-9-6)s are successfully activated or it is called at other states than [kReady](#page-92-8) ([Software Package](#page-9-6)(s)

<span id="page-46-5"></span>**[SWS\_UCM\_00236]**{DRAFT} **[RevertProcessedSwPackages](#page-104-0) NotAbleToRevert-Packages** d[RevertProcessedSwPackages](#page-104-0) shall raise the error [Application-](#page-9-13)[Error](#page-9-13) [NotAbleToRevertPackages](#page-120-21) in case reverting of processed [Software](#page-9-6)

<span id="page-46-8"></span>**[SWS\_UCM\_00220] [GetSwProcessProgress](#page-103-2) InvalidTransferId** d[GetSwPro](#page-103-2)[cessProgress](#page-103-2) shall raise the error [ApplicationError](#page-9-13) [InvalidTransferId](#page-120-5) in

[UCM](#page-9-2) should notify the activation or rollback of [Software Packages](#page-9-6) to other [Func](#page-9-9)[tional Clusters](#page-9-9) of the [AUTOSAR Adaptive Platform](#page-9-1). Vendor specific solution dictates to which modules this information is available, in which form and if this is done

47 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

are finished being processed) or [kProcessing](#page-92-9) states.c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

<span id="page-46-0"></span>**7.1.5.3 Error handling for RevertProcessedSwPackages**

c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

client.c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

and return the respective error code.

[Package](#page-9-6)s have failed.c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

<span id="page-46-2"></span>**7.1.6 Activation and Rollback**

<span id="page-46-1"></span>**7.1.5.4 Error handling for GetSwProcessProgress**

case an invalid TransferId is sent by the client.c*[\(RS\\_UCM\\_00023\)](#page-20-2)*

directly when change is done or when change is executed.

1. [\[SWS\\_UCM\\_00237\]](#page-46-6)

2. [\[SWS\\_UCM\\_00236\]](#page-46-5)

c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

*[00020\)](#page-20-1)*

Management

The [SoftwareCluster](#page-131-0) state [kPresent](#page-91-7) does not express whether a [Soft](#page-131-0)[wareCluster](#page-131-0) is currently executed or not. You can refer to chapter [7.1.1](#page-27-2) Software Cluster Lifecycle for more details about [kPresent](#page-91-7) state and sequence diagram [10.4](#page-124-0)

An activation of [SoftwareCluster](#page-131-0)s is triggered by an [Activate](#page-100-2) method call. At beginning of activation, [UCM](#page-9-2) is asking [State Management](#page-9-10) for an update session. Once granted, [UCM](#page-9-2) is requesting [State Management](#page-9-10) to stop running processes from the outdated [SoftwareCluster](#page-131-0)s. When processes stopped, [UCM](#page-9-2) makes available to the [AUTOSAR Adaptive Platform](#page-9-1) the updated or installed [SoftwareCluster](#page-131-0)s, the core action step of the activation. A verification of the activated [SoftwareCluster](#page-131-0)s is then performed by requesting [State Management](#page-9-10) changing the [SoftwareClus](#page-131-0)[ter](#page-131-0)s [Function Groups](#page-9-14) modes to kVerify. For an example of activation sequence,

<span id="page-47-4"></span>**[SWS\_UCM\_00293]**{DRAFT} **VerifyUpdate method** dAt [kVerifying](#page-92-11) state and before triggering to [kActivated](#page-92-12) state, [UCM](#page-9-2) shall call the [State Management](#page-9-10) UpdateRequest Service Interface VerifyUpdate method passing the list of [Func](#page-9-14)[tion Groups](#page-9-14) defined in [SoftwareCluster](#page-131-0) [claimedFunctionGroup](#page-131-2) attribute of

<span id="page-47-2"></span>**[SWS\_UCM\_00107] Activated state** d[UCM](#page-9-2) state [kActivated](#page-92-12) shall be set after the new versions of updated [SoftwareCluster](#page-131-0)s have been verified.c*[\(RS\\_UCM\\_00008,](#page-17-5)*

The state management [\[3\]](#page-11-5) on the level of execution is handled by the [UCM](#page-9-2)'s client

[UCM](#page-9-2) has to be able to update several [SoftwareCluster](#page-131-0)s for an update campaign. However, these [SoftwareCluster](#page-131-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-9-2) splits the activation action

<span id="page-47-1"></span>**[SWS\_UCM\_00027]**{OBSOLETE} **Delta Package version applicability** dApplicable version of [SoftwareCluster](#page-131-0) on which to apply delta shall be included into related [SoftwarePackage](#page-133-1)'s [deltaPackageApplicableVersion](#page-133-3) attribute.c*[\(RS\\_UCM\\_-](#page-17-2)*

Applicable version of a [SoftwareCluster](#page-131-0) on which to apply delta is included into

<span id="page-47-3"></span>**[SWS\_UCM\_00025]**{OBSOLETE} **Activation of [SoftwareCluster](#page-131-0)s** dAt the invocation of method [Activate](#page-100-2), [UCM](#page-9-2) shall enable execution of any pending changes from

Every call to [ProcessSwPackage](#page-103-0) makes necessary preparations of possible actions on the [Software Cluster](#page-9-8) ([ActionType](#page-92-13) [\[SWS\\_UCM\\_00132\]](#page-92-3)) : [kInstall](#page-92-4), [kRe](#page-92-6)[move](#page-92-6), [kUpdate](#page-92-5). The [Activate](#page-100-2) call finalises the started actions during processing

48 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

related [SoftwarePackage](#page-133-1)'s [deltaPackageApplicableVersion](#page-133-3) attribute

the previously processed [Software Packages](#page-9-6).c*[\(RS\\_UCM\\_00021\)](#page-20-3)*

<span id="page-47-0"></span>**7.1.6.1 Activation**

for more details about activation.

you can refer to chapter [10.4](#page-124-0)

the class.c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

controlling the update process.

from the general package processing.

*[RS\\_UCM\\_00030\)](#page-22-3)*

*[00007\)](#page-17-2)*

Management

and then [UCM](#page-9-2) applies changes at activation that were still pending from processing, like for instance updating the list of processes managed by [Execution Management](#page-9-16).

After [Activate](#page-100-2), the new set of [SoftwareCluster](#page-131-0)s can be started. Activation covers

<span id="page-48-1"></span>**[SWS\_UCM\_00022] Activation of [Software Clusters](#page-9-8)** d[UCM](#page-9-2) shall activate all the [Software Clusters](#page-9-8) extracted from the [Software Packages](#page-9-6) when [Activate](#page-100-2) is

The activation method could lead to a full system reset. When [Software Package](#page-9-6) updates underlying OS, [AUTOSAR Adaptive Platform](#page-9-1) or any [Adaptive Appli](#page-9-4)[cation](#page-9-4) which is configured to be part of [Function Group](#page-9-14) [MachineFG](#page-9-15), the execution of updated software occurs through system reset by calling [State Management](#page-9-10) UpdateRequest Service Interface ResetMachine method. Meta-data of [Software](#page-9-6)

In principle, it is possible to activate multiple versions of the same [SoftwareCluster](#page-131-0) in one activation step. This could be useful for example with delta package updates but does not apply to firmware updates. The specification does not prohibit to create this kind of chained updates. The decision to use chained updates should be based on safety aspects and the applicability of the underlying update technology, if the update is for a classic or an adaptive platform, if a file system is involved or if the used platform

<span id="page-48-3"></span>**[SWS\_UCM\_00281] [Activate](#page-100-2) error handling order** d[Activate](#page-100-2) method shall check

<span id="page-48-2"></span>**[SWS\_UCM\_00241] [Activate](#page-100-2) OperationNotPermitted** dActivate shall raise the error [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) in case the [UCM](#page-9-2) state is not

<span id="page-48-0"></span>**[SWS\_UCM\_00026] Dependency Check** dDuring the [UCM](#page-9-2) state [kActivating](#page-92-7), [UCM](#page-9-2) shall perform a [dependency check](#page-9-20) to ensure that all the [Software Clusters](#page-9-8) hav[i](#page-132-2)ng dependencies are not missing any necessary [Software Cluster](#page-9-8) as defined by

49 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

the following error conditions and return the respective error code.

all the processed [Software Packages](#page-9-6) for all the clients.

called.c*[\(RS\\_UCM\\_00021\)](#page-20-3)*

even support it.

[Package](#page-9-6) defines the activation method.

**7.1.6.1.1 Error handling for [Activate](#page-100-2)**

1. [\[SWS\\_UCM\\_00241\]](#page-48-2)

2. [\[SWS\\_UCM\\_00026\]](#page-48-0)

3. [\[SWS\\_UCM\\_00258\]](#page-34-2)

4. [\[SWS\\_UCM\\_00242\]](#page-49-1)

5. [\[SWS\\_UCM\\_00280\]](#page-49-4)

[kReady](#page-92-8).c*[\(RS\\_UCM\\_00021\)](#page-20-3)*

c*[\(RS\\_UCM\\_00026\)](#page-22-0)*

Management

[dependsOn](#page-132-2) and do not conflict towards each other as defined by [conflictsTo](#page-131-3), otherwise return [ApplicationError](#page-9-13) [MissingDependencies](#page-120-22).c*[\(RS\\_UCM\\_00007\)](#page-17-2)*

If [Activate](#page-100-2) method cannot establish an Update Session with [State Management](#page-9-10),

When [UCM Master](#page-9-12) or [OTA Client](#page-9-19) calls [Activate](#page-100-2) method and it raises [Appli](#page-9-13)[cationError](#page-9-13) [UpdateSessionRejected](#page-120-2), [UCM Master](#page-9-12) can retry the [Activate](#page-100-2) method again later to enter Update Session again. This behaviour is configured by

<span id="page-49-5"></span>**[SWS\_UCM\_00298]**{DRAFT} **Retry Strategy for UpdateSessionRejected** dWhen [Activate](#page-100-2) returns [ApplicationError](#page-9-13) [UpdateSessionRejected](#page-120-2) more than [maximumNumberOfRetries](#page-134-3) within [retryIntervalTime](#page-134-4), then [UCM Master](#page-9-12) shall cancel the active campaign by transitioning to [kCancelling](#page-97-4) state.c*[\(RS\\_UCM\\_00026,](#page-22-0)*

If no retry strategy is needed, the maximum number of attempts can be specified as 0

<span id="page-49-1"></span>**[SWS\_UCM\_00242] [Activate](#page-100-2) PrepareUpdateFailed** d[Activate](#page-100-2) shall raise the error [ApplicationError](#page-9-13) [PrepareUpdateFailed](#page-120-23) in case of activation state transi-

<span id="page-49-4"></span>**[SWS\_UCM\_00280] [Activate](#page-100-2) VerificationFailed** d[Activate](#page-100-2) shall raise the error [ApplicationError](#page-9-13) [VerificationFailed](#page-120-24) in case of verification failure returned

<span id="page-49-2"></span>**[SWS\_UCM\_00005]**{OBSOLETE} **Rollback to the software prior to Finish the update process** d[UCM](#page-9-2) shall provide a method [Rollback](#page-104-3) to recover from an activation

Rollback can be called in the case of A/B partitions or [UCM](#page-9-2) uses some other solution to

<span id="page-49-3"></span>**[SWS\_UCM\_00110] Rolling-back the software update** dAt [kRollingBack](#page-92-14) state, [UCM](#page-9-2) shall disable the changes done by the software update by calling [State Manage](#page-9-10)[ment](#page-9-10) UpdateRequest Service Interface PrepareRollback method for each [Func](#page-9-14)[tion Group](#page-9-14) of the processed [Software Cluster](#page-9-8) in the update session. Then [UCM](#page-9-2) shall call [State Management](#page-9-10) UpdateRequest Service Interface ResetMachine method if any [Software Cluster](#page-9-8) requires a machine reboot to be rolled

If a reset of the [Machine](#page-9-5) is not necessary, an implementation specific way to inform [Execution Management](#page-9-16) that a [Software Cluster](#page-9-8) was updated can be per-

50 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

it returns [UpdateSessionRejected](#page-120-2), see [\[SWS\\_UCM\\_00258\]](#page-34-2).

tion failure from [State Management](#page-9-10) side.c*[\(RS\\_SM\\_00001\)](#page-16-3)*

maintain backups of updated or removed [Software Packages](#page-9-6).

by [State Management](#page-9-10).c*[\(RS\\_UCM\\_00021\)](#page-20-3)*

that went wrong.c*[\(RS\\_UCM\\_00008\)](#page-17-5)*

[UcmRetryStrategy](#page-134-2).

*[RS\\_UCM\\_00024\)](#page-21-0)*

<span id="page-49-0"></span>**7.1.6.2 Rollback**

back.c*[\(RS\\_UCM\\_00008\)](#page-17-5)*

formed.

in [UcmRetryStrategy](#page-134-2).

Management

<span id="page-50-2"></span>**[SWS\_UCM\_00299]**{DRAFT} **Verify rolled back Software Clusters** dAfter a [UCM](#page-9-2) successful [Rollback](#page-104-3) using call [State Management](#page-9-10) UpdateRequest Service Interface PrepareRollback method and optional Machine reset or manifest reparse, [UCM](#page-9-2) shall call [State Management](#page-9-10) UpdateRequest Service Interface VerifyUpdate method to confirm that all [Software Clusters](#page-9-8) impacted by update are still

<span id="page-50-3"></span>**[SWS\_UCM\_00302]**{DRAFT} **Rollback failing is triggering production error** dWhen a [Rollback](#page-104-3) is failing, [UCM](#page-9-2) shall report UCM\_FAILED\_ROLLBACK production error.c

<span id="page-50-1"></span>**[SWS\_UCM\_00282] [Rollback](#page-104-3) error handling order** d[Rollback](#page-104-3) method shall check

<span id="page-50-4"></span>**[SWS\_UCM\_00239] [Rollback](#page-104-3) OperationNotPermitted** dRollback shall raise the error [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) in case [UCM](#page-9-2) current state is not

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-9-2) state and this is managed by the [UCM](#page-9-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[2\]](#page-11-4) might be started before [UCM](#page-9-2). In this case there can't be direct interface between [UCM](#page-9-2) and Execution Management [\[2\]](#page-11-4) to define which versions of software would be executed. Instead this would be controlled through persistent controls

<span id="page-50-5"></span>**[SWS\_UCM\_00094] Management of executable software** d[UCM](#page-9-2) shall manage which version of software is available for the Execution Management [\[2\]](#page-11-4) to launch.c*[\(RS\\_-](#page-20-3)*

During the [kActivating](#page-92-7) state, [UCM](#page-9-2) modifies the [Boot options](#page-9-21) so that in the next restart for the updated software the new versions will be executed. In the [kRolling-](#page-92-14)[Back](#page-92-14) state, [UCM](#page-9-2) modifies the [Boot options](#page-9-21) so that in the next restart of the updated

51 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

the following error conditions and return the respective error code.

safe to be launched.c*[\(RS\\_UCM\\_00008\)](#page-17-5)*

*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00027\)](#page-22-4)*

1. [\[SWS\\_UCM\\_00239\]](#page-50-4)

c*[\(RS\\_UCM\\_00008\)](#page-17-5)*

<span id="page-50-0"></span>**7.1.6.3 Boot options**

*[UCM\\_00021\)](#page-20-3)*

**7.1.6.2.1 Error handling for [Rollback](#page-104-3)**

[kActivated](#page-92-12) nor [kVerifying](#page-92-11).c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

which are referred as [Boot options](#page-9-21) in this document.

software the original versions will be executed.

Management

<span id="page-51-3"></span>**[SWS\_UCM\_00020] Finishing the packages activation** d[UCM](#page-9-2) shall provide a method [Finish](#page-101-0) to commit all the changes and clean up all temporary data of the processed

[UCM](#page-9-2) should also remove [Software Packages](#page-9-6), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-9-6)

<span id="page-51-4"></span>**[SWS\_UCM\_00259] Ending the update session** d[UCM](#page-9-2) shall call [State Manage](#page-9-10)[ment](#page-9-10) UpdateRequest Service Interface StopUpdateSession method when [UCM](#page-9-2) is

<span id="page-51-2"></span>**[SWS\_UCM\_00240] [Finish](#page-101-0) OperationNotPermitted** dFinish shall raise the error [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) in case there are no activated nor rolled-back [Software Packages](#page-9-6) pending finalization (i.e [UCM](#page-9-2) state is not [kActi-](#page-92-12)

For [UCM](#page-9-2) to be able to free all unneeded resources while processing the [Finish](#page-101-0) request, it is up to the vendor and platform specific implementation to make sure that

Once [Software Packages](#page-9-6) are transferred to [UCM](#page-9-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-9-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-9-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-9-2) can be queried using the field [CurrentStatus](#page-100-5). The state machine for [CurrentStatus](#page-100-5) is shown in Fig. [7.5.](#page-52-4) This diagram does not include behaviour after a reset. Examples can be found of how [UCM](#page-9-2) and its [CurrentStatus](#page-100-5)

<span id="page-51-5"></span>**[SWS\_UCM\_00019] Status Field of Package Management** dThe global state of [UCM](#page-9-2)

52 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

field behave including reset management in chapter [10](#page-121-0) Sequence Diagram.

shall be provided using the field [CurrentStatus](#page-100-5)c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

obsolete versions of changed [SoftwareCluster](#page-131-0)s aren't executed anymore.

exiting the [kCleaningUp](#page-92-15) state.c*[\(RS\\_UCM\\_00021,](#page-20-3) [RS\\_UCM\\_00018\)](#page-19-1)*

[vated](#page-92-12) nor [kRolledBack](#page-92-16).c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00026\)](#page-22-0)*

<span id="page-51-0"></span>**7.1.6.4 Finishing activation**

<span id="page-51-1"></span>**7.1.7 Status Reporting**

specified in the [7.1.5](#page-42-0) and [7.1.6.](#page-46-2)

order.

[Packages](#page-9-6).

Software Packages.c*[\(RS\\_UCM\\_00015\)](#page-19-3)*

Management

Cancelled, PackageProcessed [ProcessedPackages>0]

RevertProcessedSwPackages

Cancelled

RevertProcessedSwPackages

OnSuccess

ProcessSwPackage

[ProcessedPackages=0]

**PackageManagerStatus**

Initial

**kRollingBack kActivated**

Rollback

this processing operation.c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

Rollback

Finish

**kRolledBack**

OnSuccess

do / roll back to old version

state.c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

*[\(RS\\_UCM\\_00024\)](#page-21-0)*

OnFailure

**kRollingBackFailed**

Rollback

OnFailure

**[Management](#page-100-0)**

[7.5.](#page-52-4)

**kIdle**

**kCleaningUp**

do / clean up

Finish

**kVerifying** do / MonitorApplicationRestart

OnSuccess

<span id="page-52-4"></span>**Figure 7.5: State Machine for the package processing using service interface: [Package-](#page-100-0)**

[UCM](#page-9-2) supported method calls for each value of field [CurrentStatus](#page-100-5) are shown in Fig.

<span id="page-52-0"></span>**[SWS\_UCM\_00080] Idle state of Package Management** d[kIdle](#page-92-10) shall be the default

<span id="page-52-2"></span>**[SWS\_UCM\_00149] Return to the Idle state from Processing state** d[kIdle](#page-92-10) state shall be set when [ProcessSwPackage](#page-103-0) returns with error code [ProcessSwPackage-](#page-120-20)[Cancelled](#page-120-20) and if no other [Software Packages](#page-9-6) were previously processed during

<span id="page-52-3"></span>**[SWS\_UCM\_00151] Entering the Ready state of Package Management after a Cancel call** dIf [ProcessSwPackage](#page-103-0) has been cancelled, [UCM](#page-9-2) shall return error code [ProcessSwPackageCancelled](#page-120-20) and set state to [kReady](#page-92-8) only if at least one other [Software Package](#page-9-6) was previously processed during this processing operation.c

<span id="page-52-1"></span>**[SWS\_UCM\_00081] Processing state of Package Management** d[kProcessing](#page-92-9) state shall be set only if [ProcessSwPackage](#page-103-0) has been called. This shall only be possible, if [CurrentStatus](#page-100-5) is reported as [kIdle](#page-92-10) or [kReady](#page-92-8).c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

53 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

AUTOSAR AP R22-11

**kProcessing** do / process SW package

Cancel

**kReady**

ProcessSwPackage

**kActivating** do / DependencyCheck

Activate

OnFailure

<span id="page-53-0"></span>**[SWS\_UCM\_00266]**{DRAFT} **OperationNotPermitted error and UCM state** d[UCM](#page-9-2) shall return [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) if [ProcessSwPack](#page-103-0)[age](#page-103-0) is called by a client with [UCM](#page-9-2) at [CurrentStatus](#page-100-5) state different than [kIdle](#page-92-10),

<span id="page-53-3"></span>**[SWS\_UCM\_00083] Entering the Ready state of Package Management after a successful processing operation** d[kReady](#page-92-8) state shall be set after a [Software Pack-](#page-9-6)

<span id="page-53-2"></span>**[SWS\_UCM\_00265] state transition due to [ProcessSwPackage](#page-103-0) error** dIf [Pro](#page-103-0)[cessSwPackage](#page-103-0) raises an [ApplicationError](#page-9-13) other than [ProcessSwPackage-](#page-120-20)[Cancelled](#page-120-20), it shall transition from [kProcessing](#page-92-9) to [kIdle](#page-92-10) if no other Software Packages were previously processed during this processing operation, or [kReady](#page-92-8) if at least one other Software Package was previously processed before the failed processing operation, and shall perform clean-up actions.c*[\(RS\\_UCM\\_00015,](#page-19-3) [RS\\_UCM\\_00026\)](#page-22-0)*

Clean-up actions could be similar to the cancel call by for instance deleting files, folders

<span id="page-53-5"></span>**[SWS\_UCM\_00152] Entering the Ready state of Package Management after a missing dependency** d[kReady](#page-92-8) state shall be set when [Activate](#page-100-2) fails due to an

<span id="page-53-4"></span>**[SWS\_UCM\_00084] Entering the kActivating state of Package Management** d[kAc](#page-92-7)[tivating](#page-92-7) shall be set when [Activate](#page-100-2) is called. This triggers the dependency check and returns [ApplicationError](#page-9-13) [MissingDependencies](#page-120-22) if this check fails.c*[\(RS\\_-](#page-21-0)*

<span id="page-53-6"></span>**[SWS\_UCM\_00153] Action in kActivating state of Package Management** dWhen [kActivating](#page-92-7) is set and after the [State Management](#page-9-10) UpdateRequest Service Interface RequestUpdateSession method call by [UCM](#page-9-2), the [UCM](#page-9-2) shall call the [State](#page-9-10) [Management](#page-9-10) UpdateRequest Service Interface PrepareUpdate method for the concerned [Software Cluster](#page-9-8) including a list of all [Function Groups](#page-9-14) belonging

<span id="page-53-1"></span>**[SWS\_UCM\_00260]**{DRAFT} **PrepareUpdate, VerifyUpdate and PrepareRollback orders** d[UCM](#page-9-2) shall compute the order of the [State Management](#page-9-10) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback method calls from the dependency model included in the [Software Cluster](#page-9-8) manifests.c

<span id="page-53-7"></span>**[SWS\_UCM\_00261] PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls** dCalls to [State Management](#page-9-10) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback methods shall not be

<span id="page-53-8"></span>**[SWS\_UCM\_00262]**{DRAFT} **Update preparation rejected** dIf any call of the [State](#page-9-10) [Management](#page-9-10) UpdateRequest Service Interface PrepareUpdate method returns error kRejected too many times (maxNumberOfPrepareUpdateRetries) or for

54 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[kProcessing](#page-92-9) or [kReady](#page-92-8).c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00004\)](#page-17-1)*

or artefacts of the processed [Software Cluster](#page-9-8).

to that [Software Cluster](#page-9-8).c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

concurrent.c*[\(RS\\_UCM\\_00026\)](#page-22-0)*

*[\(RS\\_UCM\\_00007,](#page-17-2) [RS\\_UCM\\_00021,](#page-20-3) [RS\\_UCM\\_00030\)](#page-22-3)*

*[UCM\\_00024\)](#page-21-0)*

[age](#page-9-6) processing has been completed successfully.c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

[ApplicationError](#page-9-13) [MissingDependencies](#page-120-22).c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

Management

too long (prepareUpdateTimeout), [UCM](#page-9-2) shall transition from [kActivating](#page-92-7) to

<span id="page-54-2"></span>**[SWS\_UCM\_00263] Update preparation failure** dIf any one of the [State Man](#page-9-10)[agement](#page-9-10) UpdateRequest Service Interface PrepareUpdate method returns error kFailed, [UCM](#page-9-2) shall transition from [kActivating](#page-92-7) to [kReady](#page-92-8) states.c*[\(RS\\_UCM\\_-](#page-22-0)*

<span id="page-54-1"></span>**[SWS\_UCM\_00154] Entering the Verifying state of Package Management** d[kVer](#page-92-11)[ifying](#page-92-11) shall be set when the [dependency check](#page-9-20) have been performed successfully (all dependencies are satisfied) and that the preparation of the [Software Clusters](#page-9-8) by the [State Management](#page-9-10) has been successfully performed.c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

The machine could most likely be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected [Function Groups](#page-9-14) or the platform could be restarted. Immediately after the processed [Software Package](#page-9-6) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like [Functional Cluster](#page-9-9) Platform Health Manager [\[13\]](#page-11-15) is running and user can be protected from any issues caused by the update after the update has finished.

An update could most likely require to reparse the manifests after performing the atomic activation of the [Software Clusters](#page-9-8) (switching A/B partition, changing sym-

<span id="page-54-0"></span>**[SWS\_UCM\_00085] Entering the kActivated state of Package Management** d[kAc](#page-92-12)[tivated](#page-92-12) state shall be set when the VerifyUpdate method of [State Management](#page-9-10)

By a successful return of VerifyUpdate, [UCM](#page-9-2) assumes all impacted [Function](#page-9-14) [Groups](#page-9-14) (the ones related to the processed [Software Package](#page-9-6)) have been suc-

[kVerifying](#page-92-11) state gives the client controlling the update process a chance to perform verification test by calling [State Management](#page-9-10) UpdateRequest Service Interface [SWS\_SM\_91017] VerifyUpdate method, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive](#page-9-1)

If the system check is successful, the client can decide either to [Rollback](#page-104-3) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-101-0) so that the changes of processed software become permanent. By calling [Finish](#page-101-0) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-101-0) succeeds (including the clean-up), the current [Cur-](#page-100-5)

For [Rollback](#page-104-3) the update software needs to be deactivated and possibly reactivated from original version, e.g. self-update of [UCM](#page-9-2). For this reason [Rollback](#page-104-3) is also performed through two states, similarly as activation. Calling [Rollback](#page-104-3) sets [UCM](#page-9-2)

55 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Platforms](#page-9-1) and still perform a [Rollback](#page-104-3) if verification indicates the need for it.

service interface UpdateRequest is returned successfully.c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

[kReady](#page-92-8) states.c*[\(RS\\_UCM\\_00026\)](#page-22-0)*

links, etc.) if a machine reset is not needed.

cessfully restarted and verified.

[rentStatus](#page-100-5) changes to [kIdle](#page-92-10).

*[00026\)](#page-22-0)*

Management

into [kRollingBack](#page-92-14) state where original software version is made executable and where original software is activated by the [State Management](#page-9-10). This is started by calling [State Management](#page-9-10) UpdateRequest Service Interface [SWS\_SM\_91017] PrepareRollback method for each [Software Cluster](#page-9-8). On success, [UCM](#page-9-2) goes to [kRollingBack](#page-92-14) state. In this state all the changes introduced during update process

<span id="page-55-1"></span>**[SWS\_UCM\_00126] Entering the [kRollingBack](#page-92-14) state after a Rollback call** dThe state [kRollingBack](#page-92-14) shall be set when [Rollback](#page-104-3) is called.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_-](#page-22-3)*

<span id="page-55-3"></span>**[SWS\_UCM\_00155] Entering the kRolling-Back state after a failure in the kVerifying state** dThe state [kRollingBack](#page-92-14) shall be set if any of the [State Management](#page-9-10) UpdateRequest Service Interface VerifyUpdate method calls returns the result

<span id="page-55-7"></span>**[SWS\_UCM\_00264]**{DRAFT} **Update verification rejected** dIf any call of the [State](#page-9-10) [Management](#page-9-10) UpdateRequest Service Interface VerifyUpdate returns error kRejected too many times (maxNumberOfVerifyUpdateRetries) or for too long ( verifyUpdateTimeout), [UCM](#page-9-2) shall transition to [kRollingBack](#page-92-14) state.c*[\(RS\\_UCM\\_-](#page-22-3)*

<span id="page-55-0"></span>**[SWS\_UCM\_00111] Entering the [kRollingBack](#page-92-14) state** dThe state [kRollingBack](#page-92-14) shall be set after all calls to [State Management](#page-9-10) UpdateRequest Service Interface PrepareRollback have returned successfully.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

<span id="page-55-8"></span>**[SWS\_UCM\_00300]**{DRAFT} **Software Cluster failing to rollback** dIf [Rollback](#page-104-3) is failing, [UCM](#page-9-2) [CurrentStatus](#page-100-5) shall transition from [kRollingBack](#page-92-14) to [kRolling-](#page-92-17)

<span id="page-55-9"></span>**[SWS\_UCM\_00301]**{DRAFT} **Retry ro Rollback again when UCM is in kRolling-BackFailed state** dIf [Rollback](#page-104-3) method is called while being at [kRollingBack-](#page-92-17)[Failed](#page-92-17), [UCM](#page-9-2) [CurrentStatus](#page-100-5) shall transition from [kRollingBackFailed](#page-92-17) to

<span id="page-55-2"></span>**[SWS\_UCM\_00146] Entering the Cleaning-up state after a Finish call** dThe state [kCleaningUp](#page-92-15) shall be set when [Finish](#page-101-0) is called and the [UCM](#page-9-2) starts to perform

<span id="page-55-4"></span>**[SWS\_UCM\_00162] Entering the Cleaning-up state after a [RevertProcessedSw-](#page-104-0)[Packages](#page-104-0) call** dThe state [kCleaningUp](#page-92-15) shall be set when [RevertProcessedSw-](#page-104-0)[Packages](#page-104-0) is called in [kProcessing](#page-92-9) or [kReady](#page-92-8) states and the [UCM](#page-9-2) starts to perform

<span id="page-55-5"></span>**[SWS\_UCM\_00163] Action in Cleaning-up state** dWhen [kCleaningUp](#page-92-15) state is set, the [UCM](#page-9-2) shall clean up all data of the processed packages that are not needed any-

<span id="page-55-6"></span>**[SWS\_UCM\_00164] Cleaning up of Software Packages** dIn [kCleaningUp](#page-92-15) state, the [UCM](#page-9-2) may remove (from the UCM buffer for instance) the "physical" Software Package

56 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

have been deactivated and can be cleaned by calling [Finish](#page-101-0).

kFailed.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

*[UCM\\_00030\)](#page-22-3)*

*[00030,](#page-22-3) [RS\\_UCM\\_00008\)](#page-17-5)*

[BackFailed](#page-92-17).c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

[kRollingBack](#page-92-14).c*[\(RS\\_UCM\\_00024\)](#page-21-0)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

more.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

Management

(e.g. zip file) that was used to transport the the SoftwareCluster to the [UCM](#page-9-2).c*[\(RS\\_-](#page-17-5)*

<span id="page-56-2"></span>**[SWS\_UCM\_00127] Finishing update sequence** d[kIdle](#page-92-10) shall be set when [Finish](#page-101-0) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started.c*[\(RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

<span id="page-56-3"></span>**[SWS\_UCM\_00147] Return to the Idle state from Cleaning-up state** d[kIdle](#page-92-10) state shall be set when the Clean-up operation has been completed successfully.c*[\(RS\\_-](#page-21-0)*

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-9-2) needs to be

<span id="page-56-4"></span>**[SWS\_UCM\_00157] Detection of reset** dAt start up [UCM](#page-9-2) shall identify if uncontrolled

The way for [UCM](#page-9-2) to detect uncontrolled reset is project specific. [UCM](#page-9-2) could use hardware platform specific registers to detect Soft/Hard reset. Or it could access PHM Functional Cluster to detect uncontrolled reset. [UCM](#page-9-2) could also check that the [Cur-](#page-100-5)

<span id="page-56-5"></span>**[SWS\_UCM\_00158] Cleanup of interrupted actions** dAfter an uncontrolled reset, [UCM](#page-9-2) shall check non volatile memory integrity, recover processed artifacts in case it is corrupted and resume interrupted actions in order to return the system into a state

After an uncontrolled reset, it can be possible as an example for [UCM](#page-9-2) to confirm consistency of any processed artifacts based on [ArtifactChecksum](#page-128-1) class associated to [SoftwareCluster](#page-131-0). If checksum value of an artifact does not match, it can be deleted

<span id="page-56-6"></span>**[SWS\_UCM\_00270] UCM internal state persistency** d[UCM](#page-9-2) shall persist [Cur](#page-100-5)[rentStatus](#page-100-5) state field to be able to resume on-going update after an intended or

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-9-2) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset

57 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*[UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00030\)](#page-22-3)*

<span id="page-56-0"></span>**7.1.8 Robustness against reset**

reset occurred.c*[\(RS\\_UCM\\_00027\)](#page-22-4)*

and processed again.

<span id="page-56-1"></span>**7.1.8.1 Boot monitoring**

unintended reboot.c*[\(RS\\_UCM\\_00027\)](#page-22-4)*

or modify the boot options to trigger a rollback.

robust against interruptions like power downs.

[rentStatus](#page-100-5) persistent field is not [kIdle](#page-92-10) or [kVerifying](#page-92-11).

from where [UCM](#page-9-2) can continue serving its Clients.c*[\(RS\\_UCM\\_00027\)](#page-22-4)*

*[UCM\\_00024\)](#page-21-0)*

Management

<span id="page-57-5"></span>**[SWS\_UCM\_00115] History** d[GetHistory](#page-101-1) method shall retrieve all actions that have been performed by [UCM](#page-9-2) within a specific time window input parameter.c*[\(RS\\_UCM\\_-](#page-23-1)*

In the case the [UCM](#page-9-2) Client requests a rollback after a successful activation, [Cur](#page-100-5)[rentStatus](#page-100-5) field transitioning to [kActivated](#page-92-12), [GetHistory](#page-101-1) method will later return [GetHistoryType](#page-93-6), with subelement Resolution of type [ResultType](#page-93-7) equal to

<span id="page-57-8"></span>**[SWS\_UCM\_00292] History elements ordering** d[UCM](#page-9-2) shall return from [GetHistory](#page-101-1) method a vector of [GetHistoryType](#page-93-6) sorted in an increasing chronological order.c

<span id="page-57-6"></span>**[SWS\_UCM\_00160] Processing results records** dWhen [UCM](#page-9-2) is entering [kVeri](#page-92-11)[fying](#page-92-11), [UCM](#page-9-2) shall save activation time based on [timeBaseResource](#page-135-0) and activation

<span id="page-57-7"></span>**[SWS\_UCM\_00271]**{DRAFT} **Keeping history of failure error code** d[UCM](#page-9-2) shall keep in [GetHistoryType](#page-93-6) subelement FailureError the last failure error code as described in [\[SWS\\_UCM\\_00136\]](#page-119-5). If no error occurred, the stored value shall be 0.c

<span id="page-57-9"></span>**[SWS\_UCM\_00303]**{DRAFT} **failing to record history** dIf [UCM](#page-9-2) is failing to record a new entry in history, [UCM](#page-9-2) shall report a production error: UCM\_HISTORY\_RECORD\_- FAILED. Any successful history update shall report a pass to this production error.c

<span id="page-57-2"></span>**[SWS\_UCM\_00004]**{OBSOLETE} **Report software information** d[UCM](#page-9-2) shall provide a method [GetSwClusterInfo](#page-102-2) of the interface service [PackageManagement](#page-100-0) to provide the identifiers and versions of the [SoftwareCluster](#page-131-0)s that are in state [kPre-](#page-91-7)

<span id="page-57-4"></span>**[SWS\_UCM\_00030] Report changes** d[UCM](#page-9-2) shall provide a method [GetSwCluster-](#page-102-0)[ChangeInfo](#page-102-0) of the interface service [PackageManagement](#page-100-0) to provide the identifiers and versions of the [SoftwareCluster](#page-131-0) that are in state [kAdded](#page-91-6), [kUpdating](#page-91-8) or

<span id="page-57-3"></span>**[SWS\_UCM\_00185] Provide [SoftwareCluster](#page-131-0) general information** dAt the invocation of method [GetSwClusterDescription](#page-102-3), [UCM](#page-9-2) shall return the version, type approval, license and release notes of the [SoftwareCluster](#page-131-0) that are in state [kPre-](#page-91-7)

58 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

result of processed [Software Packages](#page-9-6) in the history.c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

<span id="page-57-0"></span>**7.1.9 History**

*[\(RS\\_UCM\\_00032\)](#page-23-1)*

*[\(RS\\_UCM\\_00032\)](#page-23-1)*

*[\(RS\\_UCM\\_00032\)](#page-23-1)*

<span id="page-57-1"></span>**7.1.10 Version Reporting**

[sent](#page-91-7).c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

[kRemoved](#page-91-9).c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

[sent](#page-91-7).c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00011\)](#page-18-0)*

[kActivatedAndRolledBack](#page-93-8).

*[00032\)](#page-23-1)*

Management

<span id="page-58-0"></span>**7.1.11 Securing Software Updates**

rejected [Software Package](#page-9-6).c*[\(RS\\_UCM\\_00031\)](#page-22-5)*

tion.c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011\)](#page-18-0)*

therefore should be protected for confidentiality.

form are applied.c*[\(RS\\_EM\\_00014\)](#page-16-4)*

<span id="page-58-1"></span>**7.1.12 Functional cluster lifecycle**

[Execution Management](#page-9-16).c*[\(RS\\_UCM\\_00044\)](#page-26-0)*

client in [UCM](#page-9-2)'s update sequence.

*[00003,](#page-17-3) [RS\\_UCM\\_00031\)](#page-22-5)*

[UCM](#page-9-2) provides service interface using ara::com. There is no authentication of the

<span id="page-58-5"></span>**[SWS\_UCM\_00103]**{DRAFT} **Update to older [Software Cluster](#page-9-8) version than currently present and than previously removed** dIf the [version](#page-132-1) of a [Soft](#page-133-1)[warePackage](#page-133-1) (returned by [GetSwPackages](#page-102-1)) is smaller than the [version](#page-132-1) of currently present [SoftwareCluster](#page-131-0) (returned by [GetSwClusterInfo](#page-102-2)), the [UCM](#page-9-2) method [TransferExit](#page-105-0) or [TransferData](#page-104-1) shall raise the [ApplicationError](#page-9-13) [Old-](#page-120-12)[Version](#page-120-12), log this attempt in history (retrievable from [GetHistory](#page-101-1)) and delete the

<span id="page-58-4"></span>**[SWS\_UCM\_00190] Reinstallation of older [Software Cluster](#page-9-8) version than previously removed** dNew [Software Cluster](#page-9-8)s getting installed shall be compared with the history of all installed [Software Cluster](#page-9-8)s to prevent installation of a [Soft](#page-9-8)[ware Cluster](#page-9-8) with a lower or equal version than previously installed.c*[\(RS\\_UCM\\_-](#page-17-3)*

<span id="page-58-3"></span>**[SWS\_UCM\_CONSTR\_00002]**{DRAFT} **UCM confidential information handling** dThe [PackageManagement](#page-100-0) interface shall only be mapped via ara::com to a secure endpoint using secure communication channel providing confidentiality protec-

The GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwClusterDescription and GetSwPackages methods are using data that could identify vehicle user and

<span id="page-58-2"></span>**[SWS\_UCM\_00202]**{DRAFT} **Trusted Platform compliance** d[UCM](#page-9-2) shall ensure that after processing updates, all the necessary changes to comply with the Trusted Plat-

The authentication tag of the Trusted Platform corresponding to the updated/removed/added executable files should also be updated/removed/added. See also Chap-

<span id="page-58-6"></span>**[SWS\_UCM\_00274]**{DRAFT} **[UCM](#page-9-2) initialization** d[UCM](#page-9-2) shall offer its services only after its internal initialization has been completed, after reporting kRunning state to

This requirement prevents calling [UCM](#page-9-2) subordinate API while internal initialization is

59 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

on-going. The concrete initialization tasks are implementation specific.

ter 7.10 of the Execution Management [\[2\]](#page-11-4) for details on the Trusted Platform.

For authentication of the [Software Package](#page-9-6), you can refer to [7.1.3](#page-34-0)

Management

<span id="page-59-0"></span>**7.1.12.1 Shutdown behaviour**

There are no requirements of shutdown behaviour from [UCM](#page-9-2) functional cluster.

60 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-60-0"></span>**7.2 UCM Master**

ning state.c*[\(RS\\_UCM\\_00044\)](#page-26-0)*

<span id="page-60-2"></span>**7.2.2 Technical Overview**

<span id="page-60-1"></span>**7.2.1 UCM Master Functional Cluster lifecycle**

<span id="page-60-3"></span>**[SWS\_UCM\_01205]**{DRAFT} **[UCM Master](#page-9-12) internal state persistency** d[UCM Mas](#page-9-12)[ter](#page-9-12) shall persist its state to be able to resume on-going update campaign after an

<span id="page-60-4"></span>**[SWS\_UCM\_01019]**{DRAFT} **[UCM Master](#page-9-12) initialization** d[UCM Master](#page-9-12) shall offer its services only after its internal initialization has been completed, after switching to Run-

This requirement prevents calling [UCM Master](#page-9-12) API while internal initialization is on-

[UCM Master](#page-9-12) objective is to provide a standard Adaptive Autosar solution to safely and

[UCM Master](#page-9-12) receives packages from [Backend](#page-9-22) or Diagnostic tool, parses and interprets the [Vehicle Package](#page-10-0), transfers or streams [Software Packages](#page-9-6) to suitable targets ([UCM](#page-9-2) subordinate or Diagnostic Application) and orchestrates the processing, activations and eventual rollbacks. All these actions are what is called a campaign which [UCM Master](#page-9-12) is coordinating. The [UCM](#page-9-2) of the machines in the same network of a [UCM Master](#page-9-12), candidates target of a campaign, are referred to as [UCM](#page-9-2) subordinates.

**Figure 7.6: Example of [UCM Master](#page-9-12) architecture overview within a vehicle**

61 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

securely update a complete vehicle Over The Air or by a Diagnostic Tester.

intended or unintended reboot.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00042\)](#page-25-1)*

going. The concrete initialization tasks are implementation specific.

Management

The [UCM Master](#page-9-12) could be considered as a set of add-on features that could enrich any [UCM](#page-9-2) instance. Therefore, as per the [UCM](#page-9-2) APIs, the [UCM Master](#page-9-12) APIs are part of the [Adaptive Platform Services](#page-9-23). [UCM](#page-9-2) and [UCM Master](#page-9-12) have separate service

The [OTA Client](#page-9-19) establishes a communication between [Backend](#page-9-22) and [UCM Master](#page-9-12) so that they can exchange information of the installed [Software Clusters](#page-9-8) in the vehicle and the [Software Clusters](#page-9-8) available in the [Backend](#page-9-22). This communication could be triggered by [OTA Client](#page-9-19) with a scheduler and [UCM Master](#page-9-12) to request the updates in case of newly available [Software Clusters](#page-9-8) (pull case) or by [Back](#page-9-22)[end](#page-9-22) to push, for instance, an important security update to a fleet of vehicles (push case). The computation to find new [Software Clusters](#page-9-8) versions and resolution of dependencies between [Software Clusters](#page-9-8) can be either done at [UCM Master](#page-9-12) or

Vehicle Driver interface [Adaptive Application](#page-9-4) is required if it is needed during an update campaign to interact with vehicle human driver through for instance Human-Machine Interface. Download of packages from a [Backend](#page-9-22) could have various financial costs for the driver depending of communication types, so consent from driver

[Vehicle State Manager](#page-10-1) [Adaptive Application](#page-9-4) is required if it is needed during an update campaign to control the vehicle state for safety purposes. For instance, it could be required for safety to have standing still vehicle, shut-off engine, closed doors,

The [UCM Master](#page-9-12) acts as a client of the service interface offered by the [UCM](#page-9-2) subordinates, already specified in [UCM](#page-9-2). However, the [UCM Master](#page-9-12) also offers three different service interfaces to [OTA Client](#page-9-19), Vehicle Driver interface and [Vehicle State](#page-10-1) [Manager](#page-10-1) respectively. [UCM Master](#page-9-12) aggregates [UCM](#page-9-2) subordinates states and can re-

A [UCM Master](#page-9-12) receives a [Vehicle Package](#page-10-0) and transfers or streams [Software](#page-9-6) [Package](#page-9-6)(s) to the [UCM](#page-9-2) subordinates for an [AUTOSAR Adaptive Platform](#page-9-1) [Soft](#page-9-8)[ware Cluster](#page-9-8) update. A [Vehicle Package](#page-10-0) contains instructions for orchestrating updates between [ECUs](#page-9-7). The [UCM Master](#page-9-12) provides information about [ECUs](#page-9-7) in the

<span id="page-61-1"></span>**[SWS\_UCM\_01003][UCM Master](#page-9-12) checks states of [UCM](#page-9-2) subordinates** dA [UCM Mas](#page-9-12)[ter](#page-9-12) shall check the status of its [UCM](#page-9-2) subordinates are all at [kIdle](#page-92-10) [CurrentStatus](#page-100-5)

[UCM Master](#page-9-12) should for instance make sure that there is no ongoing diagnostic updates before starting an update campaign by checking the reported state(s) of the [UCM](#page-9-2)

62 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

etc. before starting an [UCM](#page-9-2) activation or during its processing.

port its status field to a [Backend](#page-9-22) through its [OTA Client](#page-9-19).

vehicle, installed software and update campaign resolution.

state before starting a campaign.c*[\(RS\\_UCM\\_00043\)](#page-26-1)*

subordinate(s) to be idle.

<span id="page-61-0"></span>**7.2.3 UCM Master general behaviour**

instances.

[Backend](#page-9-22).

could be suitable.

Management

For [UCM Master](#page-9-12) to distribute [Software Packages](#page-9-6) to other [UCM](#page-9-2) subordinates, [UCM](#page-9-12) [Master](#page-9-12) has to identify [UCM](#page-9-2) subordinates in vehicle. This identification could be at boot or later but at least before any communication with [Backend](#page-9-22) are engaged. Each [UCM](#page-9-2) has a unique identifier in [Vehicle Package](#page-10-0) [UcmModuleInstantiation](#page-134-6) called identifier to help [UCM Master](#page-9-12) transferring packages to targeted [UCM](#page-9-2)s. To get such identifier, [UCM Master](#page-9-12) will perform first a service discovery through ara::com to get all [UCM](#page-9-2)s service instances available. Then [UCM Master](#page-9-12) will call [GetId](#page-101-2) method for each [UCM](#page-9-2) subordinates returning each corresponding [UcmModuleInstantiation](#page-134-6) identi-

If an [ECU](#page-9-7) hosting [UCM](#page-9-2) subordinate is replaced physically, it will register its services to the registry at boot up and [UCM Master](#page-9-12) will be able to communicate with [UCM](#page-9-2)

<span id="page-62-4"></span>**[SWS\_UCM\_01005] [UCM Master](#page-9-12) is discovering [UCM](#page-9-2)s in vehicle** d[UCM Master](#page-9-12) shall continuously look for [UCM](#page-9-2) service instances (use of StartFindService() call).c

If a [UCM Master](#page-9-12) is failing, another inactive [UCM Master](#page-9-12) could be used or activated

Default (at boot) Master/Subordinate hierarchy or priority could be optionally overwritten for each campaign based on [Vehicle Package](#page-10-0) content at the condition [OTA](#page-9-19)

[UCM Master](#page-9-12) has generally same transfer API as [UCM](#page-9-2) in order to simplify implementation and reuse code as much as possible (could be shared library between [UCM](#page-9-2) and

It is necessary to distinguish [Vehicle Package](#page-10-0) (UCM Master specific) from [Soft-](#page-9-6)

<span id="page-62-2"></span>**[SWS\_UCM\_01011] [TransferVehiclePackage](#page-113-0) InsufficientMemory** d[Transfer-](#page-113-0)[VehiclePackage](#page-113-0) method shall raise the [ApplicationError](#page-9-13) [InsufficientMem](#page-120-3)[ory](#page-120-3) if the [UCM](#page-9-2) buffer has not enough resources to process the corresponding [Vehicle](#page-10-0)

<span id="page-62-3"></span>**[SWS\_UCM\_01018]**{DRAFT} **[TransferVehiclePackage](#page-113-0) [BusyWithCampaign](#page-119-8)** [d](#page-113-0) [TransferVehiclePackage](#page-113-0) method shall return the [ApplicationError](#page-9-13) [Busy-](#page-119-8)[WithCampaign](#page-119-8), if the [OTA Client](#page-9-19) wants to start a new campaign, while a campaign

63 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Client](#page-9-19) could properly parse [Vehicle Package](#page-10-0)s.

<span id="page-62-1"></span>**7.2.5 UCM Master Software Packages transfer or streaming**

<span id="page-62-0"></span>**7.2.4 UCM identification**

fiers.

subordinate(s).

*[\(RS\\_UCM\\_00036\)](#page-25-2)*

by [OTA Client](#page-9-19).

[UCM Master](#page-9-12)).

[ware Packages](#page-9-6) transfer.

[Package](#page-10-0).c*[\(RS\\_UCM\\_00013\)](#page-19-0)*

is already started and active.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

Management

<span id="page-63-6"></span>**[SWS\_UCM\_01014] Packages transferring sequence** d[TransferStart](#page-112-0) method shall raise the [ApplicationError](#page-9-13) [UnexpectedPackage](#page-120-25) if the [Software Pack](#page-9-6)[age](#page-9-6) name parameter was not a value of the [RequestedPackage](#page-107-2) field.c*[\(RS\\_UCM\\_-](#page-26-1)*

<span id="page-63-2"></span>**[SWS\_UCM\_01013] Too big block size received by [UCM Master](#page-9-12)** dIn the case the received block size with [TransferData](#page-111-0) exceeds the block size returned by [Transfer-](#page-112-0)[Start](#page-112-0) or [TransferVehiclePackage](#page-113-0) for the same TransferId, [UCM Master](#page-9-12) shall

<span id="page-63-3"></span>**[SWS\_UCM\_01015] Invalid Vehicle Package manifest** d[TransferExit](#page-112-1) shall raise the [ApplicationError](#page-9-13) [InvalidPackageManifest](#page-120-1) when a [Vehicle Package](#page-10-0) manifest is not compliant with the AUTOSAR schema.c*[\(RS\\_UCM\\_00036,](#page-25-2) [RS\\_UCM\\_-](#page-26-1)*

<span id="page-63-4"></span>**[SWS\_UCM\_01016] Invalid Package Manifest** d[UCM Master](#page-9-12) shall raise the [Appli](#page-9-13)[cationError](#page-9-13) [InvalidPackageManifest](#page-120-1) in case a manifest file is not compliant

<span id="page-63-5"></span>**[SWS\_UCM\_01017] RequestedPackage field** dThe field [RequestedPackage](#page-107-2) shall contain the requested [Software Package](#page-9-6) name and version as configured in cam-

[OTA Client](#page-9-19) does not know what [Software Packages](#page-9-6) should be transferred in a given campaign contained in a [Vehicle Package](#page-10-0). [OTA Client](#page-9-19) can know what [Software Package](#page-9-6) is expected to be transferred by subscribing to [UCM Master](#page-9-12)'s [RequestedPackage](#page-107-2) field. Version is added to support campaigns which need an update path for a [Software Package](#page-9-6) requiring an intermediate update to a transitional version. In this case the version parameter makes it unambiguous which package

When [UCM Master](#page-9-12) or [OTA Client](#page-9-19) calls [TransferData](#page-111-0) method and it raises [Ap](#page-9-13)[plicationError](#page-9-13) [BlockInconsistent](#page-119-6), [UCM Master](#page-9-12) or [OTA Client](#page-9-19) can retry the [TransferData](#page-111-0) method again later for the same block. This behaviour is config-

<span id="page-63-1"></span>**[SWS\_UCM\_01020]**{DRAFT} **Retry Strategy for BlockInconsistent** dWhen [Trans](#page-104-1)[ferData](#page-104-1) returns [ApplicationError](#page-9-13) [BlockInconsistent](#page-119-6) more than [maximum-](#page-134-3)[NumberOfRetries](#page-134-3) within [retryIntervalTime](#page-134-4), then [UCM Master](#page-9-12) shall cancel the active campaign by transitioning to [kCancelling](#page-97-4) state and delete the failing pack-

If no retry strategy is needed, the maximum number of attempts can be specified as 0

In order to have interoperability between several vendors platforms, [Adaptive Ap](#page-9-4)[plications](#page-9-4) interacting with [UCM Master](#page-9-12) via ara::com like [OTA Client](#page-9-19), [Vehicle](#page-10-1)

64 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

raise the [ApplicationError](#page-9-13) [IncorrectBlockSize](#page-120-7).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

with the AUTOSAR schema.c*[\(RS\\_UCM\\_00036,](#page-25-2) [RS\\_UCM\\_00043\)](#page-26-1)*

paign which is modelled by [VehiclePackage](#page-135-1).c*[\(RS\\_UCM\\_00042\)](#page-25-1)*

version shall be transferred as both have the same name assigned.

<span id="page-63-0"></span>**7.2.6 Adaptive Applications interacting with UCM Master**

ured by [UcmRetryStrategy](#page-134-2).

age.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

in [UcmRetryStrategy](#page-134-2).

*[00043\)](#page-26-1)*

*[00043\)](#page-26-1)*

Management

[State Manager](#page-10-1) or Vehicle Driver Interface have their APIs specified. However, their

[OTA Client](#page-9-19) is an [Adaptive Application](#page-9-4) that sets communication channel between [Backend](#page-9-22) and [UCM Master](#page-9-12). The communication between [Backend](#page-9-22) and [OTA](#page-9-19) [Client](#page-9-19) is abstracted and details like protocol are out of scope for this specification document. [OTA Client](#page-9-19) should make sure [Backend](#page-9-22) is providing the right information and packages to the vehicle by identifying the vehicle, by for instance sending VIN to

[OTA Client](#page-9-19) uses the [UCM Master](#page-9-12) as a service provider via ara::com. Since transferring [Vehicle Packages](#page-10-0) and [Software Packages](#page-9-6) from [Backend](#page-9-22) to [UCM Mas](#page-9-12)[ter](#page-9-12) is [OTA Client](#page-9-19)'s responsibility, [OTA Client](#page-9-19) should be able to accommodate any proprietary communication protocol used between [OTA Client](#page-9-19) and [Backend](#page-9-22) and convert it into ara::com transport protocol. [OTA Client](#page-9-19) should support [UCM Master](#page-9-12) [Software Packages](#page-9-6) transfer or streaming as specified in chapter [7.2.5,](#page-62-1) it should

• Comply to the requirements of chapter [7.1.3](#page-34-0) in the context of package transfer

• [OTA Client](#page-9-19) should subscribe to [UCM Master](#page-9-12)'s [RequestedPackage](#page-107-2) field to

• [OTA Client](#page-9-19) should subscribe to [UCM Master](#page-9-12)'s [TransferState](#page-107-3) field to know

• [OTA Client](#page-9-19) should subscribe to [UCM Master](#page-9-12)'s [SafetyState](#page-107-4) field to eventu-

• [OTA Client](#page-9-19) could support multiple data transfers in parallel, as specified in

In addition, [OTA Client](#page-9-19) could support the ability to pause or resume the package transfer for the current campaign to prioritize the transfer of the packages from a different campaign. The ability of [OTA Client](#page-9-19) to pause or resume the package transfer might be helpful in the case there is a need to cancel an ongoing campaign at [kTrans-](#page-98-6)

Only one [UCM Master](#page-9-12) has to be used by [OTA Client](#page-9-19)s per network domain. As [UCM](#page-9-12) [Master](#page-9-12) is distributing [Software Packages](#page-9-6) and coordinating [UCM](#page-9-2) subordinates, [OTA](#page-9-19) [Client](#page-9-19)s in the same network domain have to make sure there are no already on-going campaigns when starting a new campaign with [TransferVehiclePackage](#page-113-0) method call by checking [UCM Master](#page-9-12)'s state with [TransferState](#page-107-3) field, in order to avoid any

65 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

ally make sure vehicle is in a safe state before transferring Packages

know what [Software Package](#page-9-6) is expected to be transferred

[ferring](#page-98-6) state to allow higher priority campaign to be performed.

interference and guarantee success of an update campaign.

detailed behaviours are out of scope for this specification document.

then provide at least the following functionality:

what is campaign state

[\[SWS\\_UCM\\_00075\]](#page-36-6)

between [OTA Client](#page-9-19) and [UCM Master](#page-9-12).

<span id="page-64-0"></span>**7.2.6.1 OTA Client**

[Backend](#page-9-22).

Management

<span id="page-65-1"></span>**[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-9-8) in vehicle** d[UCM Master](#page-9-12) shall provide a method [GetSwClusterInfo](#page-109-0) to return information

[UCM Master](#page-9-12) can aggregate [Software Cluster](#page-9-8) information from several [UCM](#page-9-2)s within a vehicle and returns the result to a [Backend](#page-9-22) which can compute if there is any new [Software Cluster](#page-9-8) available and decide to send to [UCM Master](#page-9-12) through [OTA](#page-9-19) [Client](#page-9-19) a [Vehicle Package](#page-10-0). It is up to [OTA Client](#page-9-19) to make sure the synchronisation of the versions of [Software Packages](#page-9-6) present in [Backend](#page-9-22) and [Software](#page-9-8) [Cluster](#page-9-8)s in the vehicles using [GetSwClusterInfo](#page-109-0) or [SwPackageInventory](#page-109-1) is recent enough before starting a campaign with [TransferVehiclePackage](#page-113-0) call.

<span id="page-65-2"></span>**[SWS\_UCM\_01103] Inform [Backend](#page-9-22) of needed [Software Packages](#page-9-6) for an update** dOn [SwPackageInventory](#page-109-1) call, [UCM Master](#page-9-12) shall compare the supplied list of available [Software Packages](#page-9-6) in the [Backend](#page-9-22) for the vehicle to its own internal information of present [Software Cluster](#page-9-8)s in the vehicle and return the list of

The [OTA Client](#page-9-19) uses this returned [Software Packages](#page-9-6) list to request the selected packages to the [Backend](#page-9-22). As required by constraint [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-32-3), each [Software Cluster](#page-9-8) corresponds to one

<span id="page-65-4"></span>**[SWS\_UCM\_CONSTR\_00016]**{DRAFT} **OTA Client use of RequestedPackage field** dWhen [UCM Master](#page-9-12) updates the [RequestedPackage](#page-107-2) field, the [OTA Client](#page-9-19) shall

<span id="page-65-3"></span>**[SWS\_UCM\_01119]**{OBSOLETE} **Report information of [Software Packages](#page-9-6)** [d](#page-9-12) [UCM Master](#page-9-12) shall provide a method [GetSwPackages](#page-109-2) to return the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of

At the invocation of method [GetSwPackages](#page-109-2), [UCM Master](#page-9-12) returns the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and

Vehicle driver interface could be required by legal constrains or communication cost consideration. To support mandatory safety and security critical updates, driver inter-

• Requesting transfer, processing or activation permission from vehicle driver

vehicle in order to proceed to next step into the update campaign

• Notifying vehicle driver of safety and security measures he has to apply to the

66 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

start the transfer of the requested [Software Package](#page-9-6).c*[\(RS\\_UCM\\_00042\)](#page-25-1)*

of all [Software Cluster](#page-9-8) that are in state [kPresent](#page-91-7).c*[\(RS\\_UCM\\_00033\)](#page-23-0)*

[Software Packages](#page-9-6) selected for update.c*[\(RS\\_UCM\\_00033\)](#page-23-0)*

[Software Package](#page-9-6) and share the same [shortName](#page-131-1).

[Software Packages](#page-9-6).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

states of [Software Packages](#page-9-6).

<span id="page-65-0"></span>**7.2.6.2 Vehicle Driver Interface**

action can be used for:

Management

<span id="page-66-4"></span>**[SWS\_UCM\_01105]**{OBSOLETE} **Interaction of [UCM Master](#page-9-12) with Vehicle Driver** [d](#page-9-12) [UCM Master](#page-9-12) shall provide a method [DriverApproval](#page-115-0) in order to receive the confir-

<span id="page-66-6"></span>**[SWS\_UCM\_CONSTR\_00017]**{DRAFT} **Interaction of [UCM Master](#page-9-12) with Vehicle Driver** dWhen vehicle driver accepts or denies the campaign, Vehicle Driver Application shall call [DriverApproval](#page-115-0) method of [VehicleDriverApplicationInter-](#page-114-3)

The Vehicle Driver Interface [Adaptive Application](#page-9-4) could adapt its notification content related to safety by subscribing to the UCM Master's [SafetyConditions](#page-114-4)

<span id="page-66-2"></span>**[SWS\_UCM\_01117]**{DRAFT} **UCM Master [SafetyState](#page-115-1) field** d[UCM Master](#page-9-12) shall provide to vehicle driver interface the [SafetyConditions](#page-114-4) field containing the required safety condition for the campaign as configured in [safetyCondition](#page-136-0).c*[\(RS\\_-](#page-25-3)*

[UCM Master](#page-9-12) can notify vehicle driver with [SafetyState](#page-115-1) field if the vehicle safety is

<span id="page-66-5"></span>**[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval** dIn the case approval from driver is requested as configured in [VehiclePackage](#page-135-1), [UCM Master](#page-9-12) shall wait for [DriverApproval](#page-115-0) method with parameter Approval=True before transitioning state from [kVehiclePackageTransferring](#page-97-5) to [kSoftwarePackage\\_-](#page-97-6) [Transferring](#page-97-6), [kSoftwarePackage\\_Transferring](#page-97-6) to [kProcessing](#page-97-7) or [kPro-](#page-97-7)

<span id="page-66-1"></span>**[SWS\_UCM\_CONSTR\_00003] Exclusive use of Vehicle Driver Interface** dSoftware Integrator shall ensure that only one [Adaptive Application](#page-9-4) is using the [UCM](#page-9-12)

For example, the integrator may restrict the access of Vehicle Driver Interface from [UCM Master](#page-9-12) by configuring the Identity and Access Management functional cluster

<span id="page-66-3"></span>**[SWS\_UCM\_CONSTR\_00004] Unsupported safety by Vehicle driver interface** dIn the case the Vehicle Driver Interface [Adaptive Application](#page-9-4) does not support at least one safety condition contained in the [SafetyConditions](#page-114-4) field, the Vehicle Driver Interface [Adaptive Application](#page-9-4) shall call the method [ReportUnsupport](#page-115-2)[edSafetyConditions](#page-115-2) with parameter [UnsupportedSafetyConditions](#page-115-3) containing all the safety conditions which are not supported by Vehicle Driver Interface [Adap-](#page-9-4)

<span id="page-66-0"></span>**[SWS\_UCM\_01120] Provide [Software Packages](#page-9-6) general information** d[UCM](#page-9-12) [Master](#page-9-12) shall provide a method [GetSwPackageDescription](#page-116-0) to return the description of each [Software Packages](#page-9-6) that are part of current campaign and that are

67 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

contained in [Vehicle Package](#page-10-0).c*[\(RS\\_UCM\\_00033,](#page-23-0) [RS\\_UCM\\_00038\)](#page-25-3)*

breached during the update, by for instance popping-up a message.

[Master](#page-9-12)'s Vehicle Driver Interface.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

[face](#page-114-3) to inform [UCM Master](#page-9-12) of the vehicle driver's decision.c*[\(RS\\_UCM\\_00038\)](#page-25-3)*

mation of the vehicle driver's approval.c*[\(RS\\_UCM\\_00038\)](#page-25-3)*

field.

accordingly.

*[UCM\\_00038,](#page-25-3) [RS\\_UCM\\_00037\)](#page-25-4)*

[cessing](#page-97-7) to [kActivating](#page-97-8).c*[\(RS\\_UCM\\_00038\)](#page-25-3)*

[tive Application](#page-9-4).c*[\(RS\\_UCM\\_00037\)](#page-25-4)*

Management

<span id="page-67-1"></span>**[SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle** dAt [GetSwClusterDescription](#page-116-1) method call via [VehicleDriverApplicationIn](#page-114-3)[terface](#page-114-3) interface, [UCM Master](#page-9-12) shall return the descriptions of all [Software Clus](#page-9-8)[ters](#page-9-8) which are aggregated from all the [UCM](#page-9-2) Subordinates and all Flashing Adapters.c

[Vehicle State Manager](#page-10-1) is collecting states from the several vehicle [ECU](#page-9-7)s and informs [UCM Master](#page-9-12) when the safety state computed based on the safety policy referred in the [Vehicle Package](#page-10-0) is changing. If the safety policy is not met, the [UCM](#page-9-12)

• Inform vehicle driver that the safety conditions are not met to continue the update

<span id="page-67-6"></span>**[SWS\_UCM\_01109]**{DRAFT} **[UCM Master](#page-9-12) provides a safety interface** d[UCM Mas](#page-9-12)[ter](#page-9-12) shall set the [SafetyConditions](#page-118-2) field taking the value from [safetyCondi](#page-136-0)[tion](#page-136-0) attribute for each [VehicleRolloutStep](#page-135-2) of the [VehiclePackage](#page-135-1).c*[\(RS\\_-](#page-25-4)*

[Vehicle State Manager](#page-10-1) Adaptive Application can inform any vehicle state

<span id="page-67-3"></span>**[SWS\_UCM\_CONSTR\_00005]**{DRAFT} **Safety state change** d[Vehicle State](#page-10-1) [Manager](#page-10-1) Adaptive Application shall call [PublishSafetyState](#page-118-3) method provided by [UCM Master](#page-9-12) when the safety state is changing.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

<span id="page-67-4"></span>**[SWS\_UCM\_CONSTR\_00009]**{DRAFT}**Safety condition change** d[Vehicle State](#page-10-1) [Manager](#page-10-1) Adaptive Application shall call [PublishSafetyState](#page-118-3) method provided by [UCM Master](#page-9-12) when the field [SafetyConditions](#page-118-2) is changing value.c*[\(RS\\_UCM\\_-](#page-24-0)*

<span id="page-67-5"></span>**[SWS\_UCM\_CONSTR\_00015]**{DRAFT} **Trigger on [kVehicleChecking](#page-97-9) state** dOn transition to [kVehicleChecking](#page-97-9) state provided by [CampaignState](#page-118-4) from [Ve](#page-118-5)[hicleStateManagerInterface](#page-118-5), [Vehicle State Manager](#page-10-1) shall first perform

[Vehicle State Manager](#page-10-1) could be responsible for performing post-activation checks, interfacing with an application performing such checks, confirming backend

<span id="page-67-2"></span>**[SWS\_UCM\_01272]**{DRAFT} **[VehicleCheck](#page-118-6) call not permitted** d[UCM Master](#page-9-12) shall return [ApplicationError](#page-9-13) [OperationNotPermitted](#page-120-4) if [VehicleCheck](#page-118-6) method is called in another [UCM Master](#page-9-12) state than [kVehicleChecking](#page-97-9).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

68 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

checks to assess the post-activation state of the vehicle.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

• postpone, pause or cancel the update until policy is met

changes by calling [PublishSafetyState](#page-118-3) method.

is still reachable and further updates are still possible.

*[\(RS\\_UCM\\_00033,](#page-23-0) [RS\\_UCM\\_00038\)](#page-25-3)*

<span id="page-67-0"></span>**7.2.6.3 Vehicle State Manager**

[Master](#page-9-12) can for instance decide to:

*[UCM\\_00037\)](#page-25-4)*

*[00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

Management

<span id="page-68-1"></span>**[SWS\_UCM\_CONSTR\_00006]**{DRAFT} **Exclusive use of Vehicle State Manager** dSystem Integrator shall ensure that [Vehicle State Manager](#page-10-1) is the exclusive user

For example, the integrator may restrict the access to [Vehicle State Manager](#page-10-1) in

<span id="page-68-3"></span>**[SWS\_UCM\_01275]**{DRAFT} **Safety conditions during activation** d[UCM Master](#page-9-12) shall apply the [safetyCondition](#page-136-0) of the last [VehicleRolloutStep](#page-135-2) to [Safety-](#page-118-2)[Conditions](#page-118-2) field during the ECUs activations as configured in the [VehiclePack-](#page-135-1)

<span id="page-68-4"></span>**[SWS\_UCM\_CONSTR\_00007]**{DRAFT} **Unsupported safety conditions by Vehicle State Manager** dIn the case the requested [SafetyConditions](#page-118-2) field is not referring to an existing safety condition implemented by [Vehicle State Manager](#page-10-1), the [Ve](#page-10-1)[hicle State Manager](#page-10-1) shall call [VehicleStateManagerInterface](#page-118-5) service interface [PublishSafetyState](#page-118-3) method with parameter SafetyStates containing at

<span id="page-68-5"></span>**[SWS\_UCM\_CONSTR\_00008]**{DRAFT} **Switching vehicle into update mode** d[Ve](#page-10-1)[hicle State Manager](#page-10-1) shall change vehicle's state and its [ECUs](#page-9-7) in the right update

This vehicle state change could be triggered based on UCM Master State Machine.

Flashing Adapter is an application that is used in the case [UCM Master](#page-9-12) is updating a [AUTOSAR Classic Platform](#page-9-3) or any platform that can be flashed using diagnostic. It contains OEM specific diagnostic sequences and communicates via ara::com with the [UCM Master](#page-9-12) and the [AUTOSAR Adaptive Platform](#page-9-1), and uses an implementation of diagnostic protocol data unit application programming interface ([D-PDU API](#page-9-24))

The data transfer from Flashing Adapter to the target [ECU](#page-9-7) via diagnostic communication can be subject to interruptions if communication on a higher priority protocol occurs, e.g. OBD services. In that case the Flashing Adapter can use a project specific strategy to detect the interruption, retry the transfer from the beginning, and decide

<span id="page-68-2"></span>**[SWS\_UCM\_CONSTR\_00011]**{DRAFT} **Flashing Adapter provided interface** dFlashing Adapter shall provide the same ara::com service interface as [UCM](#page-9-2)

69 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

mode in order to avoid any timeout issues during update.c*[\(RS\\_UCM\\_00037\)](#page-25-4)*

of the [PublishSafetyState](#page-118-3) method.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

configuring the Identity and Access Management functional cluster accordingly.

[age](#page-135-1)c*[\(RS\\_UCM\\_00043,](#page-26-1) [RS\\_UCM\\_00037\)](#page-25-4)*

<span id="page-68-0"></span>**7.2.6.4 Flashing Adapter**

least one value equal to 'NotSupported'.c*[\(RS\\_UCM\\_00037\)](#page-25-4)*

to communicate with Classic ECUs over the Vehicle Bus.

([\[SWS\\_UCM\\_00131\]](#page-100-1)).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

whether to notify or not the client about the transfer interruption.

Management

<span id="page-69-0"></span>**7.2.7 Non Adaptive Platform update**

protocol module implementations.

are optional.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

optional.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

optional.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

<span id="page-69-2"></span>**[SWS\_UCM\_01121]**{DRAFT} **Adaptive Platform interface provided for Flashing Adapter** dThe interface provided by the [AUTOSAR Adaptive Platform](#page-9-1) in order to update non AUTOSAR Platform should comply with ISO 22900-2:2017 ([D-PDU API](#page-9-24)) but as this standard's coverage is wide, it is allowed to implement a reduced API that is needed to update for instance a [AUTOSAR Classic Platform](#page-9-3).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

The implementation of the [D-PDU API](#page-9-24) is processing binary data from the Flashing Adapter and do all of the required session, transport and network layer handling to send and receive the data on the physical vehicle bus with respect to the underlying protocols. The reason of using ISO 22900-2:2017 is to ensure that the specific Flashing Adapter from any vehicle or tool manufacturer can operate on a common software interface and can easily exchange [MVCI](#page-9-25) (Modular Vehicle Communication Interface)

In the case the targeted ECU by an update does not have the capability to switch between current and new [Software Cluster](#page-9-8), the vehicle package campaign should foresee to download not only the new version but also the currently installed version of the Software Cluster to be updated in order to make possible a rollback from the new version to the old version of the [Software Cluster](#page-9-8). The location to store the current [Software Package](#page-9-6) could be the Flashing Adapter but ultimately it has to be

<span id="page-69-3"></span>**[SWS\_UCM\_01122]**{DRAFT} **Supported physical layers by [D-PDU API](#page-9-24) implementation** dISO\_11898\_2\_DWCAN (Dual Wire CAN), ISO\_11898\_3\_DWFTCAN (Dual Wire CAN Fault tolerant), SAE\_J2411\_SWCAN (Single Wire CAN) and IEEE\_802\_3(Ethernet) physical layers shall be supported if their respective physical vehicle bus is available inside the ECU, all other physical layers present in [D-PDU API](#page-9-24)

<span id="page-69-4"></span>**[SWS\_UCM\_01123]**{DRAFT} **Supported application layers by [D-PDU API](#page-9-24) implementation** dISO\_15765\_3 (Unified diagnostic services, UDS on CAN, ISO withdrawn UDS), ISO\_14229\_3 (Unified diagnostic services on CAN implementation, UDSon-CAN) and ISO\_14229\_5 (Unified diagnostic services on Internet Protocol implementation, UDSonIP) application layers shall be supported if their respective application layer is available inside the ECU, all other application layers present in [D-PDU API](#page-9-24) are

<span id="page-69-5"></span>**[SWS\_UCM\_01124]**{DRAFT} **Supported protocols by [D-PDU API](#page-9-24) implementation** dISO UDS on CAN with Application layer ISO\_15765\_3, ISO UDS on CAN with Application layer ISO\_14229\_3 (UDSonCAN) and ISO UDS on DoIP with Application layer ISO\_14229\_5 (UDSonIP) protocols shall be supported, all other protocols are

70 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

available to Flashing Adapter in order to flash it in case of a rollback.

<span id="page-69-1"></span>**7.2.7.1 D-PDU API implementation support**

Management

These protocols are present in 'Table B.2 - Standard protocol combination list' of ISO

Dynamic Link Libraries for Windows operating system are not required. The Windows installation process out of ISO 22900-2:2017(E) chapter 8.7.2 is not applicable to the

<span id="page-70-2"></span>**[SWS\_UCM\_01125]**{DRAFT} **Separation of [D-PDU API](#page-9-24)-Software with the [MVCI](#page-9-25) protocol module firmware** dA [D-PDU API](#page-9-24) implementation may be split at OSI-Layer 4 into a [D-PDU API](#page-9-24) implementation on OSI-Layer 5 (usually in the PC itself) and the

<span id="page-70-3"></span>**[SWS\_UCM\_01126]**{DRAFT} **Root description file ([RDF](#page-9-27))** dWithin an [AUTOSAR](#page-9-1) [Adaptive Platform](#page-9-1), only one [D-PDU API](#page-9-24) implementation is required for [UCM](#page-9-2), therefore the [D-PDU API](#page-9-24) implementation may not use the [D-PDU API](#page-9-24) root descrip-

The only instance of the [D-PDU API](#page-9-24) within a [Software Cluster](#page-9-8) can be statically

<span id="page-70-4"></span>**[SWS\_UCM\_01127]**{DRAFT} **Module Description File ([MDF](#page-9-28))** dThe [D-PDU API](#page-9-24) implementation should not implement a protocol description file.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

<span id="page-70-5"></span>**[SWS\_UCM\_01128]**{DRAFT} **Symbolic names and IDs** dThe Flashing Adapter may operate the [D-PDU API](#page-9-24) without using symbolic names and IDs during runtime. If the use case excludes frequent changes to the [MDF](#page-9-28)s, simple Flashing Adapter may even hardcode (e.g. in a header file) all necessary IDs and operate the [D-PDU API](#page-9-24) without

<span id="page-70-6"></span>**[SWS\_UCM\_01129]**{DRAFT} **SAE J2534-1 and RP 1210a compatibility** d[D-PDU](#page-9-24) [API](#page-9-24) implementation may not be compatible to SAE J2534-1 and RP 1210a.c*[\(RS\\_-](#page-24-0)*

<span id="page-70-7"></span>**[SWS\_UCM\_01130]**{DRAFT} **ComPrimitives in RawMode** d[D-PDU API](#page-9-24) implemen-

PDULockResource() and PDUUnlockResource() are used to lock and unlock exclusive access to a ComLogicalLink in case of parallel usage of the [D-PDU API](#page-9-24) implementation by multiple applications on the same physical communication link. Flashing of

71 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

tation may not implement the IOCTL filter data structure.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

The supported protocol module types are fixed in the [UCM](#page-9-2) use case.

The Adaptive Platform does not need any migration path.

<span id="page-70-1"></span>**7.2.7.3 Not required D-PDU API functions**

[AUTOSAR Adaptive Platform](#page-9-1) which is using POSIX Operating System.

[VCI](#page-9-26)-Module on OSI-Layers 3 and 4 (usually the [VCI](#page-9-26) itself).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

22900-2:2017(E).

<span id="page-70-0"></span>**7.2.7.2 Not required D-PDU API concepts**

tion file (RDF).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

linked with the Flashing Adapter.

symbolic names.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

*[UCM\\_00035\)](#page-24-0)*

Management

a Classic ECU always requires some exclusive access and should be handled in the

<span id="page-71-0"></span>**[SWS\_UCM\_01131]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_RESET)** dThe parameter PDU\_IOCTL\_RESET may not be implemented in [D-PDU API](#page-9-24) implementation so the call of PDUIoCtl(PDU\_IOCTL\_RESET) shall return the error code

<span id="page-71-1"></span>**[SWS\_UCM\_01132]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl( PDU\_IOCTL\_STOP\_MSG\_FILTER)** dThe call of PDUIoCtl() with the parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER shall return the error code

The parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER are intended for the PassThru-Mode for comprimitives and therefore an implementation is not required for the Flashing Adapter.

<span id="page-71-2"></span>**[SWS\_UCM\_01133]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK)** dThe IOCTL command PDU\_IOCTL\_SEND\_BREAK shall return

The IOCTL command PDU\_IOCTL\_SEND\_BREAK is used to send a break signal on the ComLogicalLink. A break signal can only be sent on certain physical layers (e.g. SAE J1850 VPW physical links and UART physical links) which are not supported by

<span id="page-71-3"></span>**[SWS\_UCM\_01134]**{DRAFT} **Not used [D-PDU API](#page-9-24) function return codes** dThe return codes PDU\_ERR\_CABLE\_UNKNOWN, PDU\_ERR\_RSC\_LOCKED, PDU\_ERR\_RSC\_NOT\_LOCKED, PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE may not be implemented into the

There is no cable attached to the ECU and therefore no cable detection return code

Locking is not required for the Flashing Adapter, therefore PDU\_ERR\_RSC\_LOCKED

72 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

There is no separation of [D-PDU API](#page-9-24)-Software with the [MVCI](#page-9-25) protocol module firmware required in the [AUTOSAR Adap](#page-9-1)[tive Platform](#page-9-1), so PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

[D-PDU API](#page-9-24) of the [AUTOSAR Adaptive Platform](#page-9-1).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE return codes could not occur.

and PDU\_ERR\_RSC\_NOT\_LOCKED return code could not occur.

[AUTOSAR Adaptive Platform](#page-9-1) itself.

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

PDU\_ERR\_CABLE\_UNKNOWN could occur.

[UCM](#page-9-2).

Management

<span id="page-72-0"></span>**7.2.7.4 Classic platform update with UCM Master and diagnostic tool**

Adaptive AUTOSAR Machine

Vehicle State Manager

DoIP

UCM

UCM Master

UDS on DoIP

**Figure 7.7: Classic platform update with [UCM Master](#page-9-12) and diagnostic tool**

The Diagnostic Manager connects the Diagnostic tool to the Adaptive Platform. The diagnostic application is acting like an [OTA Client](#page-9-19) and uses the [UCM Master](#page-9-12) services

73 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Garage tester

Driver Interface

VCI Module 2 Ethernet

> Classic AUTOSAR

Flashing Adapter

ISO 22900-2 (D-PDU API)

UDS on CAN

VCI Module 1 CAN

> Classic AUTOSAR

to push [Vehicle Packages](#page-10-0) and [Software Packages](#page-9-6).

Updating Classic from diagnostic tester

Communication medium

Communication channel Ethernet or CAN/DoCAN Bus

Vehicle

Management

AUTOSAR AP R22-11

Classic AUTOSAR (ECU instance)

Non AUTOSAR

Concept paper yyyy-nn-dd 11

Diagnostic Application is acting like an OTA Client

Diagnostic application

> Diagnostic Manager

**TRANSFERRING**

transferData()

transferExit() [InvalidPackageManifest | LackResources | FailedDependency | NonRecoverableFailure]

[(Start Proc. first SWP || A ll SWPs transferred) & (Driver approval not needed)]

> cancelCampaign(), NonRecoverableFailure

**VEHICLEPACKAGE\_TRANSFERRING** do / VehiclePackageReceiving

> DriverApproval(True) [not (InvalidPackageManifest | LackResources | FailedDependency)] /ApprovalRequired = False

transferExit() [Driver Approval needed] /ApprovalRequired = True

Transfer finished

**SOFTWAREPACKAGE\_TRANSFERRING** do / DistributeSoftwarePackages

transferExit() [not (InvalidPackageManifest | LackResources | FailedDependency) & (Driver Approval not needed)]

> **PROCESSING** do / ProcessingSoftwarePackages

All Packages processed successfully [All SoftwarePackageStates == kProcessed & Driver approval needed] /ApprovalRequired = True

DriverApproval(True) /ApprovalRequired = False

transferData(), transferExit(), TransferStart

transferData(), transferExit(), TransferStart

Update start

[UCM Master](#page-9-12) supports a mechanism to provide the state of an update campaign typically to [OTA Client](#page-9-19), Vehicle Driver Application and [Vehicle State](#page-10-1)

> Campaign start

Campaign aborted

transferVehiclePackage()

Campaign failed

cancelCampaign(), ActivationFailure

**UPDATING**

All Packages processed successfully [All SoftwarePackageStates == kProcessed & Driver approval not needed]

> DriverApproval(True) /ApprovalRequired = False

**Figure 7.8: Campaign State Machine ([CampaignState](#page-114-5) field)**

74 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

All SWPs transferred [Driver Approval needed] /ApprovalRequired = True

cancelCampaign() [InvalidPackageManifest]

cancelCampaign(), UCMMaster.deleteTransfer()

<span id="page-73-0"></span>**7.2.8 Status reporting**

**IDLE**

Campaign successful

VehicleCheck(True) [All CurrentStatus==Idle]

<span id="page-73-1"></span>**ACTIVATING**

All CurrentStatus == Activated

**CANCELLING** do / Cancelling

> cancelCampaign (),VehicleCheck(False)

[All CurrentStatus==Idle]

[SyncingDone]

do / UCM.Activate()

**VEHICLE\_CHECKING** do / VehicleSanityCheck

**SYNCING** do / ComputeUpdates

[Manager](#page-10-1) <sup>m</sup> UCMMaster Stat.<sup>e</sup> Machine

SwPackageInventory(), GetSwClusterInfo()

st

Initial

Management

Campaign start

Campaign aborted

transferVehiclePackage()

Campaign failed

<span id="page-74-3"></span>**Figure 7.9: Campaign State Machine for OTA Client ([TransferState](#page-107-3) field)**

Diagrams [7.8](#page-73-1) and [7.9](#page-74-3) do not include behaviour after reset ([\[SWS\\_UCM\\_01205\]](#page-60-3) for

<span id="page-74-2"></span>**[SWS\_UCM\_01201] Sequential orchestration of campaigns** d[UCM Master](#page-9-12) shall

<span id="page-74-1"></span>**[SWS\_UCM\_01265] TransferState field** d[UCM Master](#page-9-12) shall provide the state of a campaign over the [TransferState](#page-107-3) field of the [UCM Master](#page-9-12)'s [VehiclePackageM-](#page-107-5)

<span id="page-74-0"></span>**[SWS\_UCM\_01203] CampaignState field** d[UCM Master](#page-9-12) shall provide the state of a campaign over the [CampaignState](#page-114-5) field of the [UCM Master](#page-9-12) [VehicleDriver-](#page-114-3)[ApplicationInterface](#page-114-3) and [VehicleStateManagerInterface](#page-118-5).c*[\(RS\\_UCM\\_-](#page-25-1) [00042\)](#page-25-1)* There is an overview of the campaign state machine in Fig. [7.8](#page-73-1) detailing UCM

75 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

orchestrate at most a single campaign at any one time.c*[\(RS\\_UCM\\_00043\)](#page-26-1)*

[anagement](#page-107-5) service interface.c*[\(RS\\_UCM\\_00042\)](#page-25-1)*

Master campaign states and transitions.

successful

Campaign Update start

Transfer finished

**TRANSFERRING**

**UPDATING**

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

<span id="page-75-2"></span>**[SWS\_UCM\_01204] Initial state** d[UCM Master](#page-9-12) shall have [kIdle](#page-97-10) default state.c*[\(RS\\_-](#page-24-0)*

<span id="page-75-3"></span>**[SWS\_UCM\_01207] Trigger on [kSoftwarePackage\\_Transferring](#page-97-6) state** dOn transition to [kSoftwarePackage\\_Transferring](#page-97-6) state and if all UCM subordinates part of the campaign are in [kIdle](#page-92-10) state, [UCM Master](#page-9-12) shall start or resume transferring ([TransferStart](#page-106-2) and [TransferData](#page-104-1) as well as [TransferExit](#page-105-0) if no streaming required) the software packages to the UCM subordinates according to the campaign

<span id="page-75-4"></span>**[SWS\_UCM\_01209] Trigger on [kProcessing](#page-97-7) state** dOn transition to [kProcessing](#page-97-7) state, [UCM Master](#page-9-12) shall call [ProcessSwPackage](#page-103-0) method to UCM subordinates to start or resume processing the software packages ready for processing according to

<span id="page-75-1"></span>**[SWS\_UCM\_00210] Transferring of software packages on [kProcessing](#page-97-7) state** dIf [UCM Master](#page-9-12) is in [kProcessing](#page-97-7) state, [UCM Master](#page-9-12) shall transfer [Software](#page-9-6) [Packages](#page-9-6) to the UCM subordinates according to the campaign orchestration.c*[\(RS\\_-](#page-24-0)*

<span id="page-75-5"></span>**[SWS\_UCM\_01212] Trigger on [kActivating](#page-97-8) state** dOn transition to [kActivat](#page-97-8)[ing](#page-97-8) state, [UCM Master](#page-9-12) shall ask [UCM](#page-9-2) subordinates to activate the software with [Ac](#page-100-2)[tivate](#page-100-2) method call according to the campaign orchestration as configured in the

<span id="page-75-6"></span>**[SWS\_UCM\_01214]**{DRAFT} **Final action on [kVehicleChecking](#page-97-9) state** dIf [UCM](#page-9-12) [Master](#page-9-12) is in [kVehicleChecking](#page-97-9) state and receives the method [VehicleCheck](#page-118-6) call with parameter VehicleCheckResolution=True, [UCM Master](#page-9-12) shall secondly commit ([Finish](#page-101-0)) the software on all [UCM](#page-9-2) subordinates part of the campaign.c*[\(RS\\_-](#page-24-0)*

<span id="page-75-7"></span>**[SWS\_UCM\_01215]**{DRAFT}**Trigger on [kCancelling](#page-97-4) state** dOn transition to [kCan](#page-97-4)[celling](#page-97-4) state, [UCM Master](#page-9-12) shall rollback ([Rollback](#page-104-3)) the activated or being verified [Software Clusters](#page-9-8), and revert the processed packages ([RevertProcessedSw-](#page-104-0)

<span id="page-75-8"></span>**[SWS\_UCM\_01216] Final action on [kCancelling](#page-97-4) state** dIf [UCM Master](#page-9-12) is in [kCancelling](#page-97-4) state and the rollback of software on all [UCM](#page-9-2) subordinates is successful (successful [Rollback](#page-104-3) and transition from [kRollingBack](#page-92-14) to [kRolledBack](#page-92-16)), [UCM](#page-9-12) [Master](#page-9-12) shall secondly commit ([Finish](#page-101-0)) the software on all UCM subordinates part

<span id="page-75-9"></span>**[SWS\_UCM\_01217] Monitoring of UCM subordinates** d[UCM Master](#page-9-12) shall subscribe to the [CurrentStatus](#page-100-5) field, in order to follow the current campaign from the

76 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Packages](#page-104-0)) of the [UCM](#page-9-2) subordinates part of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

orchestration.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00043\)](#page-26-1)*

*[UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00043\)](#page-26-1)*

of the campaign.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

state of the UCM Subordinates.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

the campaign orchestration.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00043\)](#page-26-1)*

[VehiclePackage](#page-135-1).c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00043\)](#page-26-1)*

<span id="page-75-0"></span>**7.2.8.1 States**

*[UCM\\_00035\)](#page-24-0)*

*[UCM\\_00035\)](#page-24-0)*

Management

<span id="page-76-1"></span>**[SWS\_UCM\_01218] Transition from [kIdle](#page-97-10) state to [kSyncing](#page-97-11) state** dIf [UCM Mas](#page-9-12)[ter](#page-9-12) is in [kIdle](#page-97-10) state for [CampaignState](#page-114-5) field and [kIdle](#page-98-7) state for [TransferState](#page-107-3) field, [UCM Master](#page-9-12) shall enter the [kSyncing](#page-97-11) state for [CampaignState](#page-114-5) and [kSync](#page-98-8)[ing](#page-98-8) for [TransferState](#page-107-3) on a request to [GetSwClusterInfo](#page-109-0) or [SwPackageIn-](#page-109-1)

<span id="page-76-2"></span>**[SWS\_UCM\_01219] Transition from [kSyncing](#page-97-11) state to [kIdle](#page-97-10) state** dIf [UCM Mas](#page-9-12)[ter](#page-9-12) is in [kSyncing](#page-97-11) state for [CampaignState](#page-114-5) field and [kSyncing](#page-98-8) state for [Trans](#page-107-3)[ferState](#page-107-3) field, [UCM Master](#page-9-12) shall enter the [kIdle](#page-97-10) state and [kIdle](#page-98-7) for [Trans](#page-107-3)[ferState](#page-107-3) on completion of [GetSwClusterInfo](#page-109-0) or [SwPackageInventory](#page-109-1).c*[\(RS\\_-](#page-24-0)*

<span id="page-76-3"></span>**[SWS\_UCM\_01220] Transition from [kIdle](#page-97-10) state to [kVehiclePackageTransfer](#page-97-5)[ring](#page-97-5) and [kTransferring](#page-98-6) states** dIf [UCM Master](#page-9-12) is in [kIdle](#page-97-10) state for [Campaign-](#page-114-5)[State](#page-114-5) field and [kIdle](#page-98-7) state for [TransferState](#page-107-3) field, [UCM Master](#page-9-12) shall enter the [kVehiclePackageTransferring](#page-97-5) state and [kTransferring](#page-98-6) state on successful

<span id="page-76-4"></span>**[SWS\_UCM\_01221] Transition from [kVehiclePackageTransferring](#page-97-5) state and [kTransferring](#page-98-6) state to [kCancelling](#page-97-4) state** dIf [UCM Master](#page-9-12) is in [kVehi](#page-97-5)[clePackageTransferring](#page-97-5) state for [CampaignState](#page-114-5) field and [kTransferring](#page-98-6) state for [TransferState](#page-107-3) field, [UCM Master](#page-9-12) shall enter the [kCancelling](#page-97-4) state for [CampaignState](#page-114-5) and [kCancelling](#page-98-9) state for [TransferState](#page-107-3) on unsuccessful completion of [TransferExit](#page-112-1) ([Vehicle Package](#page-10-0)) or successful completion of [DeleteTransfer](#page-108-0) ([Vehicle Package](#page-10-0)) or non recoverable error of [Transfer-](#page-111-0)

<span id="page-76-5"></span>**[SWS\_UCM\_01222] Transition from [kVehiclePackageTransferring](#page-97-5) state to [kSoftwarePackage\\_Transferring](#page-97-6) state** dIf [UCM Master](#page-9-12) is in [kVehiclePack](#page-97-5)[ageTransferring](#page-97-5) state, [UCM Master](#page-9-12) shall enter the [kSoftwarePackage\\_-](#page-97-6) [Transferring](#page-97-6) state on successful completion of [TransferExit](#page-112-1) ([Vehicle Pack-](#page-10-0)

<span id="page-76-6"></span>**[SWS\_UCM\_01227] Transition from [kSoftwarePackage\\_Transferring](#page-97-6) state and [kTransferring](#page-98-6) state to [kCancelling](#page-97-4) state** dIf [UCM Master](#page-9-12) is in [kSoft](#page-97-6)[warePackage\\_Transferring](#page-97-6) state for [CampaignState](#page-114-5) and [kTransferring](#page-98-6) state for [TransferState](#page-107-3), [UCM Master](#page-9-12) shall enter the [kCancelling](#page-97-4) state for [Cam](#page-114-5)[paignState](#page-114-5) and [kCancelling](#page-98-9) state for [TransferState](#page-107-3) on successful cancellation request ([CancelCampaign](#page-108-1)) or if there is a non recoverable transfer failure from

<span id="page-76-7"></span>**[SWS\_UCM\_01228] Transition from [kSoftwarePackage\\_Transferring](#page-97-6) state and [kTransferring](#page-98-6) state to [kProcessing](#page-97-7) state and [kUpdating](#page-98-10) state** dWhen [UCM Master](#page-9-12) is in [kSoftwarePackage\\_Transferring](#page-97-6) state for [CampaignState](#page-114-5) and [kTransferring](#page-98-6) state for [TransferState](#page-107-3), if all [Software Packages](#page-9-6) are ready for processing, all Software Packages from all [UCM](#page-9-2) subordinates are at state [kTransferred](#page-88-6) or at least one [Software Package](#page-9-6) started being processed by

77 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

completion of [TransferVehiclePackage](#page-113-0).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

[age](#page-10-0)).c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037,](#page-25-4) [RS\\_UCM\\_00038\)](#page-25-3)*

<span id="page-76-0"></span>**7.2.8.2 States Transitions**

*[UCM\\_00035\)](#page-24-0)*

[ventory](#page-109-1).c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00033\)](#page-23-0)*

[Data](#page-111-0).c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00039\)](#page-25-0)*

one of the [UCM](#page-9-2) subordinates.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

Management

[ProcessSwPackage](#page-103-0) call to one [UCM](#page-9-2) subordinate according to the campaign orchestration, [UCM Master](#page-9-12) shall enter the [kProcessing](#page-97-7) state for [CampaignState](#page-114-5) and [kUpdating](#page-98-10) state for [TransferState](#page-107-3).c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037,](#page-25-4) [RS\\_-](#page-25-3)*

<span id="page-77-0"></span>**[SWS\_UCM\_01229]**{DRAFT} **SafetyConditions while processing stream** dIn the case there is transition from [kSoftwarePackage\\_Transferring](#page-97-6) state to [kPro](#page-97-7)[cessing](#page-97-7) state, the SafetyConditions for [kProcessing](#page-97-7) state shall apply even though there are [Software Packages](#page-9-6) transferring.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

It is integrator's responsibility to make sure in this use case that safety conditions for

<span id="page-77-1"></span>**[SWS\_UCM\_01234] Transition from [kProcessing](#page-97-7) state to [kActivating](#page-97-8) state** dIf [UCM Master](#page-9-12) is in [kProcessing](#page-97-7) state and all software packages of the campaign have been successfully (successful [ProcessSwPackage](#page-103-0)) processed and all UCM subordinates part to the campaign are in the [kReady](#page-92-8) state, [UCM Master](#page-9-12) shall enter the [kActivating](#page-97-8) state.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037,](#page-25-4) [RS\\_UCM\\_00038\)](#page-25-3)*

<span id="page-77-2"></span>**[SWS\_UCM\_01236] Transition from [kProcessing](#page-97-7) state and [kUpdating](#page-98-10) state to [kCancelling](#page-97-4) state** dIf [UCM Master](#page-9-12) is in [kProcessing](#page-97-7) state for [Campaign-](#page-114-5)[State](#page-114-5) and [kUpdating](#page-98-10) state for [TransferState](#page-107-3), [UCM Master](#page-9-12) shall enter the [kCancelling](#page-97-4) state for [CampaignState](#page-114-5) and [kCancelling](#page-98-9) state for [Transfer-](#page-107-3)[State](#page-107-3) on successful cancellation request ([CancelCampaign](#page-108-1)) or in case of non re-

<span id="page-77-3"></span>**[SWS\_UCM\_01239] Transition from [kActivating](#page-97-8) state and [kUpdating](#page-98-10) state to [kCancelling](#page-97-4) state** dIf [UCM Master](#page-9-12) is in [kActivating](#page-97-8) state for [Campaign-](#page-114-5)[State](#page-114-5) and [kUpdating](#page-98-10) state for [TransferState](#page-107-3), [UCM Master](#page-9-12) shall enter the [kCancelling](#page-97-4) state for [CampaignState](#page-114-5) and [kCancelling](#page-98-9) state for [Transfer-](#page-107-3)[State](#page-107-3) if any UCM subordinates part of the campaign unsuccessfully (unsuccessful [Activate](#page-100-2) and transition from [kVerifying](#page-92-11) to [kRollingBack](#page-92-14)) completed activa-

<span id="page-77-4"></span>**[SWS\_UCM\_01240] Transition from [kActivating](#page-97-8) state to kVehicleChecking state** dIf [UCM Master](#page-9-12) is in [kActivating](#page-97-8) state, [UCM Master](#page-9-12) shall enter the [kVehi](#page-97-9)[cleChecking](#page-97-9) state if all UCM subordinates part of the campaign successfully (successful [Activate](#page-100-2) and transition from [kVerifying](#page-92-11) to [kActivated](#page-92-12)) completed acti-

<span id="page-77-5"></span>**[SWS\_UCM\_01241]**{DRAFT} **Transition from [kVehicleChecking](#page-97-9) state and [kUp](#page-98-10)[dating](#page-98-10) state to [kCancelling](#page-97-4) state** dIf [UCM Master](#page-9-12) is in [kVehicleChecking](#page-97-9) state for [CampaignState](#page-114-5) and [kUpdating](#page-98-10) state for [TransferState](#page-107-3), and receives the method [VehicleCheck](#page-118-6) call with parameter VehicleCheckResolution=False, [UCM Master](#page-9-12) shall enter the [kCancelling](#page-97-4) state for [CampaignState](#page-114-5) and [kCan-](#page-98-9)

78 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

coverable processing failure of one of the [UCM](#page-9-2) subordinates.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

Processing will also cover safety approach of transferring.

*[UCM\\_00038,](#page-25-3) [RS\\_UCM\\_00043\)](#page-26-1)*

tion.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

vation.c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

[celling](#page-98-9) state for [TransferState](#page-107-3).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

Management

<span id="page-78-2"></span>**[SWS\_UCM\_01242] Transition from [kVehicleChecking](#page-97-9) state and [kUpdating](#page-98-10) state to [kIdle](#page-97-10) state** dIf [UCM Master](#page-9-12) is in [kVehicleChecking](#page-97-9) state for [Campaign-](#page-114-5)[State](#page-114-5) and [kUpdating](#page-98-10) state for [TransferState](#page-107-3) and all UCM subordinates part of the campaign transitioned from [kCleaningUp](#page-92-15) to [kIdle](#page-92-10), [UCM Master](#page-9-12) shall enter the [kIdle](#page-97-10) state for [CampaignState](#page-114-5) and [kIdle](#page-98-7) state for [TransferState](#page-107-3).c*[\(RS\\_UCM\\_-](#page-24-0)*

<span id="page-78-3"></span>**[SWS\_UCM\_01243] Transition from [kCancelling](#page-97-4) state to [kIdle](#page-97-10) state** dIf [UCM](#page-9-12) [Master](#page-9-12) is in [kCancelling](#page-97-4) state for [CampaignState](#page-114-5) and [kCancelling](#page-98-9) state for [TransferState](#page-107-3) and all UCM subordinates part of the campaign transitioned from [kCleaningUp](#page-92-15) to [kIdle](#page-92-10), [UCM Master](#page-9-12) shall enter the [kIdle](#page-97-10) state for [Campaign-](#page-114-5)

<span id="page-78-5"></span>**[SWS\_UCM\_01246]**{DRAFT} **Unreachable UCM during update campaign** dIn case a [UCM](#page-9-2) is not reachable by [UCM Master](#page-9-12) during an update campaign (from [kTrans](#page-98-6)[ferring](#page-98-6) or [kUpdating](#page-98-10)), [UCM Master](#page-9-12) shall transit to [kCancelling](#page-97-4) state for [Cam](#page-114-5)[paignState](#page-114-5) and [kCancelling](#page-98-9) state for [TransferState](#page-107-3).c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_-](#page-25-4)*

[CancelCampaign](#page-108-1) method could be used at garage to unlock a blocked update. Details on action by [UCM Master](#page-9-12), like cleaning up the several [UCM](#page-9-2)s, changing [AUTOSAR](#page-9-1)

In case an update campaign was cancelled, a new update campaign could use again the already transferred [Software Packages](#page-9-6). [UCM Master](#page-9-12) could list transferred

<span id="page-78-4"></span>**[SWS\_UCM\_01244]**{DRAFT} **Cancellation of an update campaign shall be possible** dMethod [CancelCampaign](#page-108-1) from [UCM Master](#page-9-12) shall trigger a campaign cancel from [kTransferring](#page-98-6) or [kUpdating](#page-98-10) states (from [TransferState](#page-107-3) field).c*[\(RS\\_-](#page-24-0)*

<span id="page-78-6"></span>**[SWS\_UCM\_01270]**{DRAFT} **New campaign disabling** d[UCM Master](#page-9-12) shall remain in [kIdle](#page-97-10) when a [CancelCampaign](#page-108-1) method has been called with DisableCampaign

<span id="page-78-7"></span>**[SWS\_UCM\_01271]**{DRAFT} **New campaign enabling** dMethod [AllowCampaign](#page-108-2) from [UCM Master](#page-9-12) shall reallow new campaign after a [CancelCampaign](#page-108-1) method was

<span id="page-78-1"></span>**[SWS\_UCM\_01273]**{DRAFT} **[CancelCampaign](#page-108-1) [CancelFailed](#page-120-26) error** d[Cancel-](#page-108-1)[Campaign](#page-108-1) shall raise the error [ApplicationError](#page-9-13) [CancelFailed](#page-120-26) in case can-

79 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Software Packages](#page-9-6) by calling the [UCM](#page-9-2) subordinates with [GetSwPackages](#page-102-1).

[State](#page-114-5) and [kIdle](#page-98-7) state for [TransferState](#page-107-3).c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

[Adaptive Platform](#page-9-1) states, etc. are implementation specific.

called with DisableCampaign parameter set.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

*[00035\)](#page-24-0)*

*[UCM\\_00037\)](#page-25-4)*

<span id="page-78-0"></span>**7.2.9 Campaign cancelling**

*[UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00037\)](#page-25-4)*

parameter set.c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

celling of a campaign fails.c*[\(RS\\_UCM\\_00020\)](#page-20-1)*

Management

<span id="page-79-1"></span>**[SWS\_UCM\_01274]**{DRAFT} **[CancelCampaign](#page-108-1) [OperationNotPermitted](#page-120-4) error** d[CancelCampaign](#page-108-1) shall raise the error [ApplicationError](#page-9-13) [OperationNotPer](#page-120-4)[mitted](#page-120-4) in case the [UCM Master](#page-9-12) states are at [kIdle](#page-98-7), [kSyncing](#page-98-8) or [kCancelling](#page-98-9).c

After campaign is finished (finish method has been sent to all [UCM](#page-9-2) subordinates), [UCM Master](#page-9-12) should report to [Backend](#page-9-22) server status of the vehicle, with for instance

<span id="page-79-2"></span>**[SWS\_UCM\_01247] Method to read History Report** d[UCM Master](#page-9-12) shall provide a method [GetCampaignHistory](#page-108-3) to retrieve all actions that have been performed by [UCM Master](#page-9-12) when exiting state [kUpdating](#page-98-10) from a specific time window.c*[\(RS\\_UCM\\_-](#page-23-2)*

<span id="page-79-3"></span>**[SWS\_UCM\_01248] Content of History Report** d[UCM Master](#page-9-12) shall save the point in time when [TransferVehiclePackage](#page-113-0) method is called and the point in time when [kIdle](#page-97-10) state is entered from any state except [kSyncing](#page-97-11) and the campaign result in

<span id="page-79-4"></span>**[SWS\_UCM\_01266]**{DRAFT} **Subordinate Not Available On The Network** [d](#page-9-12) [UCM Master](#page-9-12) shall record persistently the error [kSubordinateNotAvailableOn-](#page-95-6)[TheNetwork](#page-95-6) in case one of the UCM subordinate involved in the current campaign stops offering its service interface and later report it with [GetCampaignHistory](#page-108-3).c

<span id="page-79-5"></span>**[SWS\_UCM\_01267]**{DRAFT} **Vehicle State Manager Communication Error** d[UCM](#page-9-12) [Master](#page-9-12) shall record persistently the error [kVehicleStateManagerCommunica](#page-95-7)[tionError](#page-95-7) in case the communication with Vehicle State Manager is not possible

<span id="page-79-6"></span>**[SWS\_UCM\_01268]**{DRAFT} **Vehicle Driver Interface Communication Error** d[UCM](#page-9-12) [Master](#page-9-12) shall record persistently the error [kVehicleDriverInterfaceCommuni](#page-95-8)[cationError](#page-95-8) in case the communication with Vehicle Driver Interface is no longer

<span id="page-79-7"></span>**[SWS\_UCM\_01269]**{DRAFT} **Campaign cancellation history** dIf [CancelCampaign](#page-108-1) method is called, [UCM Master](#page-9-12) shall record persistently this event to later report it with

80 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

possible and later report it with [GetCampaignHistory](#page-108-3).c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

The elements of [HistoryVectorType](#page-96-4) [\[SWS\\_UCM\\_00254\]](#page-96-2) are not sorted.

and later report it with [GetCampaignHistory](#page-108-3).c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

updated information of [Software Clusters](#page-9-8) present in vehicle.

*[\(RS\\_UCM\\_00020\)](#page-20-1)*

*[00034\)](#page-23-2)*

*[\(RS\\_UCM\\_00034\)](#page-23-2)*

<span id="page-79-0"></span>**7.2.10 Campaign Reporting**

[CampaignHistoryType](#page-94-6)c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

[GetCampaignHistory](#page-108-3).c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

Management

• PUBLIC 公開

<span id="page-80-0"></span>**7.2.11 Content of Vehicle Package**

Vehicle Package

overwriting default [UCM Master](#page-9-12) for this specific campaign.

be contained in Vehicle Package manifest:

• Vehicle description: vehicle description

purposes

Signed ARXML file

Software Package **manifest** A

Software Package **manifest** B

OEM authentication tag

Vehicle Package manifest

**Figure 7.10: Vehicle package overview**

A [Vehicle Package](#page-10-0) is typically assembled by an OEM [Backend](#page-9-22). A [Vehicle](#page-10-0) [Package](#page-10-0) has to be modelled as a so-called [VehiclePackage](#page-135-1) which describes the content of the [Vehicle Package](#page-10-0). It contains a collection of [Software Pack](#page-9-6)[age](#page-9-6) [Manifest](#page-9-29)s extracted from [Backend](#page-9-22) packages stored in the [Backend](#page-9-22) database. These [Software Package](#page-9-6)s have to be modelled as a so-called [SoftwarePack](#page-133-1)[age](#page-133-1) which describes the content of the [Software Package](#page-9-6). A [Vehicle Package](#page-10-0) contains only one [Vehicle Package](#page-10-0) [Manifest](#page-9-29). Several archive file formats could be used for the [Vehicle Package](#page-10-0) or [Software Package](#page-9-6) like .zip, gz, bz2, etc. [UCM](#page-9-2) and [UCM Master](#page-9-12) could implement several extraction algorithm compatible with several archiving formats and identify the right format to apply by analysing the file

It is possible that within an update campaign, several [Machine](#page-9-5) or [ECU](#page-9-7)s need to be updated/installed/removed by groups. Some [Software Clusters](#page-9-8) could require reboot of [Machine](#page-9-5) or [ECU](#page-9-7), some just a restart of [Adaptive Application](#page-9-4) or nothing (waiting passively for next reboot) to get activated. To optimize a campaign or fulfil dependencies, it could be required to activate [Software Clusters](#page-9-8) one after the other or several at once. To support all possible campaigns, the [Vehicle Pack](#page-10-0)[age](#page-10-0) includes a model describing this coordination. It also contains a way to identify the several involved [UCM](#page-9-2)s for packages distribution within the vehicle and potentially

You can find below for information purpose a description of the information that must

81 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

• Repository: uri, repository or diagnostic address, for history, tracking and security

Software Package A Signed container

SoftwareCluster A

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

header.

Management

AUTOSAR AP R22-11

Software Package B Signed container

SoftwareCluster B

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

• Vehicle Driver notifications: it might be needed to ask vehicle driver if [UCM Mas](#page-9-12)[ter](#page-9-12) can start transferring [Software Packages](#page-9-6), processing it and activating it

• Safety policy: safety policy index to be used as argument to subscribe a field to vehicle safety manager. With this field, [UCM Master](#page-9-12) will be informed at any time

• Campaign orchestration: You can refer to [\[10\]](#page-11-12) for more details. This campaign model allows to group activation of several [UCM](#page-9-2)s and group [Software Pack-](#page-9-6)

<span id="page-81-2"></span>**[SWS\_UCM\_01301]**{DRAFT} **[Vehicle Package](#page-10-0) authentication** dThe [Vehicle](#page-10-0) [Package](#page-10-0) shall be successfully authenticated by the [UCM Master](#page-9-12) using [CryptoSer](#page-128-2)[viceCertificate](#page-128-2) at [TransferData](#page-111-0) or [TransferExit](#page-112-1) call before any transfer of the [Software Packages](#page-9-6), otherwise raise [ApplicationError](#page-9-13) [OperationNot-](#page-120-4)

If [Vehicle Package](#page-10-0) is not yet authenticated, [UCM Master](#page-9-12) does not accept any transfer of [Software Packages](#page-9-6) that are not confirmed to be part of Campaign for

<span id="page-81-3"></span>**[SWS\_UCM\_01302]**{DRAFT} **[Vehicle Package](#page-10-0) authentication failure** dIn case [Vehicle Package](#page-10-0) authentication fails at [TransferExit](#page-112-1) call, [UCM Master](#page-9-12) shall raise the [ApplicationError](#page-9-13) [AuthenticationFailed](#page-119-7).c*[\(RS\\_UCM\\_00039,](#page-25-0) [RS\\_-](#page-26-1)*

<span id="page-81-0"></span>**[SWS\_UCM\_01303]**{DRAFT} **Dependencies between [Software Packages](#page-9-6)** d[UCM](#page-9-12) [Master](#page-9-12) shall check dependencies based on [Vehicle Package](#page-10-0) [Manifest](#page-9-29)s and [Software Packages](#page-9-6) [Manifest](#page-9-29)s before an transfer of [Software Packages](#page-9-6).c

In case [UCM Master](#page-9-12) does not handle any recovery from a failing dependency check, [UCM Master](#page-9-12) could cancel the active campaign and return [ApplicationError](#page-9-13) [MissingDependencies](#page-120-22) from [TransferExit](#page-112-1). [UCM Master](#page-9-12) could avoid returning [MissingDependencies](#page-120-22) error from [TransferExit](#page-112-1) by resolving missing dependencies. For instance, [UCM Master](#page-9-12) could request to install missing [Software Cluster](#page-9-8)

The [Vehicle Package](#page-10-0) contains a [Vehicle Package](#page-10-0) manifest and [Software](#page-9-6) [Packages](#page-9-6) manifests of ARXML format in order to have interoperability between ven-

<span id="page-81-1"></span>**[SWS\_UCM\_01305]**{DRAFT} **[Vehicle Package](#page-10-0) format** dWhen the [UCM Master](#page-9-12) receives a [Vehicle Package](#page-10-0) whose [Vehicle Package](#page-10-0) manifest and [Software](#page-9-6) [Package](#page-9-6) manifests formats are not ARXML, then the [UCM Master](#page-9-12) shall return [ApplicationError](#page-9-13) [InvalidPackageManifest](#page-120-1) from either [TransferData](#page-111-0) or [TransferExit](#page-112-1) method call and transition from [kVehiclePackageTransferring](#page-97-5)

82 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

using [RequestedPackage](#page-107-2) field, or remove conflicting [Software Cluster](#page-9-8).

or [kTransferring](#page-98-6) to [kIdle](#page-97-10)c*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00043\)](#page-26-1)*

but also inform him of the necessary safety requirements if applicable.

of campaign if vehicle safety is met or not.

[ages](#page-9-6) processing and transferring.

[Permitted](#page-120-4).c*[\(RS\\_UCM\\_00039,](#page-25-0) [RS\\_UCM\\_00043\)](#page-26-1)*

*[\(RS\\_UCM\\_00035,](#page-24-0) [RS\\_UCM\\_00043\)](#page-26-1)*

security purpose.

*[UCM\\_00043\)](#page-26-1)*

dors.

• [UCM Master](#page-9-12) identifiers list: defines backup [UCM Master](#page-9-12)s

Management

<span id="page-82-3"></span>**[SWS\_UCM\_01307]**{DRAFT}**[Vehicle Package](#page-10-0) format not supported** d[UCM Mas](#page-9-12)[ter](#page-9-12) shall return [ApplicationError](#page-9-13) [UnsupportedPackageFormat](#page-120-10) from [Trans](#page-111-0)[ferData](#page-111-0) or [TransferExit](#page-112-1) methods call in the case the [Vehicle Package](#page-10-0) format

<span id="page-82-1"></span>**[SWS\_UCM\_01306] [TransferExit](#page-112-1) Invalid package manifest** d[TransferExit](#page-112-1) shall raise the error [ApplicationError](#page-9-13) [InvalidPackageManifest](#page-120-1) upon recep-

<span id="page-82-4"></span>**[SWS\_UCM\_01308]**{DRAFT}**Check Vehicle Package version compatibility against UCM Master version** dAt [TransferExit](#page-112-1) call, [UCM Master](#page-9-12) shall raise [Applica](#page-9-13)[tionError](#page-9-13) [IncompatiblePackageVersion](#page-120-11) if the version for the [Vehicle Pack](#page-10-0)[age](#page-10-0) transferred expressed by [minimumSupportedUcmMasterVersion](#page-135-3) attribute is higher than the current version of UCM Master expressed by [version](#page-134-5) attribute.c*[\(RS\\_-](#page-26-1)*

The methods [GetSwClusterInfo](#page-109-0), [SwPackageInventory](#page-109-1) and [GetHistory](#page-101-1) could

<span id="page-82-2"></span>**[SWS\_UCM\_CONSTR\_00013]**{DRAFT} **Confidential information protection** dThe [VehiclePackageManagement](#page-107-5) and [VehicleDriverApplicationInterface](#page-114-3) interfaces shall only be called over secure communication channel providing confiden-

The [GetSwClusterInfo](#page-109-0), [SwPackageInventory](#page-109-1), [GetCampaignHistory](#page-108-3), [GetSwClusterChangeInfo](#page-102-0), [GetHistory](#page-101-1), [GetSwClusterDescription](#page-102-3) and [GetSwPackages](#page-109-2) methods are using data that could identify vehicle user and there-

83 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

is not supported.c*[\(RS\\_UCM\\_00043\)](#page-26-1)*

*[UCM\\_00043\)](#page-26-1)*

tion of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

<span id="page-82-0"></span>**7.2.12 Vehicle update security and confidentiality**

use private or confidential information.

tiality protection.c*[\(RS\\_UCM\\_00033\)](#page-23-0)*

fore should be protected for confidentiality.

Management

<span id="page-83-0"></span>**8 API specification**

There are no APIs defined in this release.

84 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-84-0"></span>**9 Service Interfaces**

This chapter lists all types provided by the [UCM](#page-9-2).

«dataType» **StrongRevisionLabelString** *requirements* SWS\_UCM\_00175

The two following figures are informative and only meant to support reader having

«primitive» **ByteVectorType** *requirements* SWS\_UCM\_00032

global view of UCM Subordinate and UCM Master types and service interfaces.

«primitive» **UCMIdentifierType** *requirements* SWS\_UCM\_00173

«interface» **PackageManagement**

+ TransferStart(uint64, TransferIdType\*, unsigned int\*): void + TransferData(TransferIdType, ByteVectorType, uint32): void

+ GetHistory(unsigned long, unsigned long): GetHistoryVectorType

*requirements*

SWS\_UCM\_00135

«dataType» **GetHistoryVectorType** + history: GetHistoryType [1..n] *requirements*

> «enumeration» **SwPackageStateType** kTransferring = 0x00 kTransfered = 0x01 kProcessing = 0x02 kProcessed = 0x03 kProcessingStream = 0x04 *requirements*

> > «dataType» **SwDescType**

+ version: StrongRevisionLabelString

*requirements*

SWS\_UCM\_00038

+ name: SwNameType

+ typeApproval: string + license: string + releaseNotes: string + size: unsigned long

SWS\_UCM\_00186

**Figure 9.1: UCM Subordinate composite structure**

85 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

+ CurrentStatus: PackageManagerStatusType + GetSwClusterInfo(): SwClusterInfoVectorType + GetSwClustersChangeInfo(): SwClusterInfoVectorType + GetSwClusterDescription(): SwDescVectorType + GetSwPackages(): SwPackageInfoVectorType

+ TransferExit(TransferIdType): void + DeleteTransfer(TransferIdType): void + ProcessSwPackage(TransferIdType): void + GetSwProcessProgress(TransferIdType): char + RevertProcessedSwPackages(): void + Cancel(TransferIdType): void

+ Activate(): void + Rollback(): void + Finish(): void

SWS\_UCM\_00131

«enumeration» **ResultType**

kActivatedAndRolledBack = 0x01 kVerificationFailed = 0x02 *requirements*

«dataType» **SwDescVectorType** + swDescTypes: SwDescType [1..n] *requirements*

SWS\_UCM\_00133

kActivated = 0x00

SWS\_UCM\_00187

«dataType» **GetHistoryType**

+ version: StrongRevisionLabelString

*requirements*

+ time: uint64 + name: SwNameType

«service» **UCM**

PackageManagement

+ action: ActionType + resolution: ResultType + error: unsigned short

SWS\_UCM\_00134

«enumeration» **ActionType** kUpdate = 0x00 kInstall = 0x01 kRemove = 0x02 *requirements* SWS\_UCM\_00132

+ GetId(): UCMIdentifierType

<span id="page-84-1"></span>**9.1 Type definitions**

«primitive» **TransferIdType** *requirements* SWS\_UCM\_00031

«enumeration» **PackageManagerStatusType** kIdle = 0x00 kReady = 0x01 kProcessing = 0x02 kActivating = 0x03 kActivated = 0x04 kRollingBack = 0x05 kRolledBack = 0x06 kCleaningUp = 0x07 kVerifying = 0x08 *requirements* SWS\_UCM\_00044

Management

AUTOSAR AP R22-11

«dataType» **SwClusterInfoType**

«dataType» **SwClusterInfoVectorType** + swInfoTypes: SwClusterInfoType [1..n] *requirements*

«dataType» **SwNameType** *requirements* SWS\_UCM\_00071

+ version: StrongRevisionLabelString + state: SwClusterStateType *requirements*

> «enumeration» **SwClusterStateType**

«dataType» **SwPackageInfoType**

+ consecutiveBytesReceived: unsigned long + consecutiveBlocksReceived: unsigned long

*requirements*

«dataType» **SwPackageInfoVectorType** + swPackageInfo: SwPackageInfoType [1..n] *requirements*

+ version: StrongRevisionLabelString + transferId: TransferIdType

+ state: SwPackageStateType

kPresent = 0x00 kAdded = 0x01 kUpdated = 0x02 kRemoved = 0x03 *requirements*

SWS\_UCM\_00077

+ name: SwNameType

SWS\_UCM\_00039

SWS\_UCM\_00040

+ name: SwNameType

SWS\_UCM\_00078

SWS\_UCM\_00079

«dataType» **SwNameVersionType** + name: SwNameType + version: StrongRevisionLabelString *requirements*

SWS\_UCM\_00176

«dataType» **CampaignHistoryType** + campaignResult: CampaignResultType + historyVector: HistoryVectorType *requirements*

> «dataType» **UCMStepErrorType**

«dataType» **UCMStepErrorVectorType** + UCMStepError: UCMStepErrorType *requirements*

«dataType» **CampaignResultType** + campaignResolution: UcmMasterResolutionType + UCMStepError: UCMStepErrorType + campaignResolutionTime: unsigned long + campaignStartTime: unsigned long *requirements*

+ softwarePackageStep: SoftwarePackageStepType

*requirements*

+ UCMid: UCMIdentifierType

SWS\_UCM\_00291

+ returnedError: unsigned int

SWS\_UCM\_00253

SWS\_UCM\_00252

SWS\_UCM\_00251

«dataType» **CampaignHistoryVectorType** + campaignHistory: CampaignHistoryType [1..n] *requirements*

SWS\_UCM\_00296

«dataType» **HistoryVectorType** + history: HistoryType [1..n] *requirements* SWS\_UCM\_00254

«interface» **Vehicle::ECU::Machine::AUTOSAR Adaptive Platform::UCM Master::VPM::VehiclePackageManagement**

+ SwPackageInventory(SwNameVersionVectorType): SwNameVersionVectorType

+ GetCampaignHistory(unsigned long, unsigned long): CampaignHistoryVectorType *requirements*

> «dataType» **SafetyConditionsVectorType** + safetyConditions: SafetyConditionsType [1..n] *requirements*

> > «dataType» **SafetyStatesVectorType** + safetyStates: SafetyStatesType [1..n] *requirements*

«enumeration» **SafetyStatesType** Safe = 0x00 NotSafe = 0x01 NotSupported = 0x02 *requirements* SWS\_UCM\_01138

«interface» **Vehicle::ECU::Machine::Autosar Adaptive Application layer::Vehicle Driver Interface: :ara::com::VehicleDriverApplication**

SWS\_UCM\_01137

+ GetCampaignHistory(unsigned long, unsigned long): CampaignHistoryVectorType

*requirements*

«dataType» **HistoryType** + UCMid: UCMIdentifierType + UCMHistory: GetHistoryVectorType *requirements*

> «enumeration» **UcmMasterResolutionType**

> > *requirements*

kInvalidVehiclePackageManifest = 0x02 kSubordinateNotAvailableOnTheNetwork = 0x03 kVehicleStateManagerCommunicationError = 0x04 kVehicleDriverInterfaceCommunicationError = 0x05

«enumeration» **SoftwarePackageStepType** kTransfer = 0x00 kProcess = 0x01 kActivate = 0x02 *requirements* SWS\_UCM\_00255

SWS\_UCM\_00290

kCampaignCancelled = 0x06

kSuccess = 0x00 kUCMError = 0x01

SWS\_UCM\_00256

**Figure 9.2: UCM Master composite structure**

86 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

+ TransferStart(SwNameType, TransferIdType\*, unsigned int\*): void + TransferVehiclePackage(unsigned long, TransferIdType\*, unsigned int\*): void + TransferData(TransferIdType, ByteVectorType, unsigned long): void

+ TransferState: TransferStateType + RequestedPackage: SwNameVersionType + SafetyState: SafetyStatesVectorType + SafetyConditions: SafetyConditionsVectorType

SWS\_UCM\_00177

+ TransferExit(TransferIdType): void + DeleteTransfer(TransferIdType): void + AllowCampaign(): void + CancelCampaign(bool): void

SWS\_UCM\_00181

V ehiclePackageManagement

+ ApprovalRequired: bool + SafetyState: SafetyStatesVectorType + SafetyConditions: SafetyConditionsVectorType + CampaignState: CampaignStateType + DriverApproval(bool, SafetyConditionType) + GetSwPackageDescription(): SwPackageDescVectorType + GetSwClusterDescription(): SwDescVectorType + CancelCampaign(bool): void + AllowCampaign(): void

VPM

«service» **UCM Master**

VehicleDriverApplication

VDI

VSM

VehicleStateManager

SWS\_UCM\_00182

«dataType» **GetHistoryType**

*(from UCM API)*

+ time: uint64 + name: SwNameType + version: StrongRevisionLabelString + action: ActionType + resolution: ResultType + error: unsigned short *requirements*

«enumeration» **UCM API::ActionType** kUpdate = 0x00 kInstall = 0x01 kRemove = 0x02 *requirements* SWS\_UCM\_00132

SWS\_UCM\_00134

+ GetSwTransferProgress(): unsigned int + GetSwProcessProgress(): unsigned int

> «dataType» **GetHistoryVectorType** + history: GetHistoryType [1..n] *requirements* SWS\_UCM\_00135

> > *(from UCM API)*

«enumeration» **CampaignStateType**

«interface» **Vehicle::ECU::Machine::AUTOSAR Adaptive Platform::UCM Master::VSM::VehicleStateManager** + SafetyConditions: SafetyConditionsVectorType + CampaignState: CampaignStateType + PublishSafetyState(SafetyStatesVectorType): void

«use»

«enumeration» **TransferStateType**

*(from UCM API)*

«dataType» **SwPackageInfoVectorType** + swPackageInfo: SwPackageInfoType [1..n] *requirements*

*(from UCM API)* «dataType» **SwClusterInfoVectorType** + swInfoTypes: SwClusterInfoType [1..n] *requirements*

> kVehiclePackageTransferring = 0x01 kSoftwarePackageTransferring = 0x02

kIdle = 0x00

SWS\_UCM\_00040

SWS\_UCM\_00079

SWS\_UCM\_01178

kUpdating = 0x03 kCancelling = 0x04 *requirements*

> **Vehicle State Manager**

> > *requirements*

kVehiclePackageTransferrring = 0x02 kSoftwarePackageTransferring = 0x03 kProcessing = 0x04 kActivating = 0x05 kVehicleChecking = 0x06 kCancelling = 0x07 *requirements*

> ara:: com

«use»

«dataType» **SwPackageDescVectorType** + swPackageDescription: SwPackageDescType [1..n] *requirements*

kIdle = 0x00 kSyncing = 0x01

+ VehicleCheck(bool): void

SWS\_UCM\_00183

SWS\_UCM\_01177

**Vehicle Driver Interface**

«dataType» **SwDescVectorType** + swDescTypes: SwDescType [1..n] *requirements* SWS\_UCM\_00187

*(from UCM API)*

«dataType» **SwPackageDescType** + swDesc: SwDescType + packageAction: ActionType + duration: int *requirements* SWS\_UCM\_00268

«enumeration» **UCM API::ResultType** kActivated = 0x00 kActivatedAndRolledBack = 0x01 kVerificationFailed = 0x02 *requirements*

SWS\_UCM\_00133

SWS\_UCM\_00269

+ GetSwClusterInfo(): SwClusterInfoVectorType + GetSwPackages(): SwPackageInfoVectorType

«dataType» **SwNameVersionVectorType** + swNameVersionVectorType: SwNameVersionType [1..n] *requirements*

> «primitive» **SafetyConditionType** *requirements* SWS\_UCM\_01114

SWS\_UCM\_01136

Management

AUTOSAR AP R22-11

**OTA Client**

«use»

«primitive» **TransferIdType** *requirements* SWS\_UCM\_00031 *(from UCM API)*

<span id="page-86-0"></span>**9.1.1 UCMIdentifierType**

<span id="page-86-5"></span>**[SWS\_UCM\_00173]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRING *Derived from* -

c*[\(RS\\_UCM\\_00036\)](#page-25-2)*

<span id="page-86-1"></span>**9.1.2 TransferIdType**

<span id="page-86-4"></span>**[SWS\_UCM\_00031]**{DRAFT} d

*Derived from* -

<span id="page-86-2"></span>**9.1.3 SwNameType**

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

<span id="page-86-3"></span>**[SWS\_UCM\_00071]**{DRAFT} d

*Name* SwNameType *Namespace* ara::ucm *Kind* STRING *Derived from* -

<span id="page-86-6"></span>Class.

<span id="page-86-7"></span>*Name* TransferIdType *Namespace* ara::ucm *Kind* ARRAY *Array size* 16 *Subelements* uint8\_t

c*[\(RS\\_UCM\\_00019,](#page-20-0) [RS\\_UCM\\_00025\)](#page-21-1)*

<span id="page-86-8"></span>*Name* UCMIdentifierType

*Description* UCM Module Instantiation Identifier.

*Description* Represents a handle identifier used to reference a particular transfer request.

*Description* SoftwareCluster or SoftwarePackage shortName attribute inherited from referrable meta

87 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-87-0"></span>**9.1.4 StrongRevisionLabelString**

*Name* StrongRevisionLabelString

*Description* Primitive type representing SoftwareCluster (SoftwarePackage) version.

<span id="page-87-8"></span><span id="page-87-7"></span>version [StrongRevisionLabelString](#page-87-6)

*Description* Represents a dynamic size array of Software Name and Version

*Description* Represents the information of a Software Package (Software Cluster) name and version.

88 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-87-3"></span>**[SWS\_UCM\_00175]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRING *Derived from* -

<span id="page-87-1"></span>**9.1.5 SwNameVersionType**

<span id="page-87-4"></span>**[SWS\_UCM\_00176]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE *Subelements* name [SwNameType](#page-86-6)

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

*Name* SwNameVersionType

<span id="page-87-2"></span>**9.1.6 SwNameVersionVectorType**

*Name* SwNameVersionVectorType

*Subelements* [SwNameVersionType](#page-87-7)

<span id="page-87-5"></span>**[SWS\_UCM\_00177]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

<span id="page-87-6"></span>Management

<span id="page-88-0"></span>**9.1.7 ByteVectorType**

*Derived from* -

<span id="page-88-1"></span>**9.1.8 SwPackageStateType**

<span id="page-88-4"></span>**[SWS\_UCM\_00038]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-88-2"></span>**9.1.9 SwPackageInfoType**

<span id="page-88-3"></span>**[SWS\_UCM\_00039]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE

*Name* SwPackageInfoType

<span id="page-88-10"></span>*Name* SwPackageStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

<span id="page-88-8"></span>kProcessingStream 0x04 Software package is being processed from a stream.

c*[\(RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00012\)](#page-18-1)*

<span id="page-88-9"></span>kProcessed 0x03 Software package processing finished.

<span id="page-88-7"></span><span id="page-88-6"></span>kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

<span id="page-88-11"></span>5

89 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

c*[\(RS\\_UCM\\_00025\)](#page-21-1)*

<span id="page-88-5"></span>**[SWS\_UCM\_00032]**{DRAFT} d

<span id="page-88-12"></span>*Name* ByteVectorType *Namespace* ara::ucm *Kind* VECTOR *Subelements* uint8\_t

*Description* Byte vector representing raw data.

Management

4

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

<span id="page-89-4"></span>version [StrongRevisionLabelString](#page-87-6)

*Description* Contains general information related to SoftwareCluster that can be used by Vehicle

90 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Driver Application or Human Interface.

typeApproval string license string releaseNotes string size uint64\_t

version [StrongRevisionLabelString](#page-87-6)

consecutiveBytesReceived uint64\_t consecutiveBlocksReceived uint64\_t

transferId [TransferIdType](#page-86-7)

<span id="page-89-5"></span>state [SwPackageStateType](#page-88-10)

*Description* Represents the information of a Software Package.

*Description* Represents a dynamic size array of Software Packages

*Subelements* name [SwNameType](#page-86-6)

<span id="page-89-0"></span>**9.1.10 SwPackageInfoVectorType**

*Name* SwPackageInfoVectorType

*Subelements* [SwPackageInfoType](#page-88-11)

<span id="page-89-2"></span>**[SWS\_UCM\_00040]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

<span id="page-89-1"></span>**9.1.11 SwDescType**

<span id="page-89-3"></span>**[SWS\_UCM\_00186]**{DRAFT} d

*Derived from* -

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00011\)](#page-18-0)*

*Name* SwDescType *Namespace* ara::ucm *Kind* STRUCTURE *Subelements* name [SwNameType](#page-86-6)

*Derived from* -

*[UCM\\_00012\)](#page-18-1)*

*[UCM\\_00012\)](#page-18-1)*

Management

<span id="page-90-0"></span>**9.1.12 SwDescVectorType**

<span id="page-90-3"></span>**[SWS\_UCM\_00187]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR *Subelements* [SwDescType](#page-89-4)

<span id="page-90-1"></span>**9.1.13 SwPackageDescType**

<span id="page-90-4"></span>**[SWS\_UCM\_00268]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE *Subelements* swDesc [SwDescType](#page-89-4)

*Derived from* -

c*[\(RS\\_UCM\\_00033\)](#page-23-0)*

*Derived from* -

<span id="page-90-7"></span>*Name* SwDescVectorType

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00011\)](#page-18-0)*

*Name* SwPackageDescType

<span id="page-90-2"></span>**9.1.14 SwPackageDescVectorType**

*Name* SwPackageDescVectorType

*Subelements* [SwPackageDescType](#page-90-6)

<span id="page-90-5"></span>**[SWS\_UCM\_00269]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00033\)](#page-23-0)*

*Description* Represents a dynamic size array of SoftwareCluster description

<span id="page-90-6"></span>packageAction [ActionType](#page-92-13)

*Description* Contains general information related to SoftwarePackage that can be used by Human

91 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

duration uint32\_t

*Description* Represents a dynamic size array of SwPackageDescType.

<span id="page-90-8"></span>Interface.

Management

<span id="page-91-0"></span>**9.1.15 SwClusterStateType**

<span id="page-91-3"></span>**[SWS\_UCM\_00077]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-91-1"></span>**9.1.16 SwClusterInfoType**

<span id="page-91-4"></span>**[SWS\_UCM\_00078]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE *Subelements* name [SwNameType](#page-86-6)

*Derived from* -

*Name* SwClusterInfoType

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-91-2"></span>**9.1.17 SwClusterInfoVectorType**

*Name* SwClusterInfoVectorType

*Subelements* [SwClusterInfoType](#page-91-11)

<span id="page-91-5"></span>**[SWS\_UCM\_00079]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

*[UCM\\_00012\)](#page-18-1)*

*[UCM\\_00012\)](#page-18-1)*

*Name* SwClusterStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

<span id="page-91-7"></span>kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

<span id="page-91-9"></span><span id="page-91-8"></span><span id="page-91-6"></span>kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdating 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that is being updated.

<span id="page-91-11"></span>version [StrongRevisionLabelString](#page-87-6)

<span id="page-91-12"></span>state [SwClusterStateType](#page-91-10)

*Description* Represents the information of a SoftwareCluster.

*Description* Represents a dynamic size array of SoftwareClusters

c*[\(RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

92 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-91-10"></span>and installation has finished.

Management

<span id="page-92-0"></span>**9.1.18 PackageManagementStatusType**

*Name* PackageManagementStatusType

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

<span id="page-92-10"></span><span id="page-92-8"></span>kIdle 0x00 UCM is ready to start processing if software packages are present. kReady 0x01 UCM has processed one or several packages and waits for additional

<span id="page-92-9"></span>kProcessing 0x02 UCM is currently in the middle of processing a Software Package, i.e.

<span id="page-92-7"></span>kActivating 0x03 UCM is performing the dependency check and preparing the activation

<span id="page-92-12"></span>kActivated 0x04 Software changes introduced with processed Software Packages has

<span id="page-92-16"></span><span id="page-92-14"></span>kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

<span id="page-92-11"></span>kVerifying 0x08 UCM (via State Management) is checking that the processed

<span id="page-92-17"></span>kRollingBackFailed 0x09 UCM failed to revert changes introduced with processed packages.

93 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-92-15"></span>kCleaningUp 0x07 Making sure that the system is in a clean state.

<span id="page-92-18"></span>packages, activation or reversion of processed packages.

been deactivated and original software is executed.

a client has called ProcessSwPackage.

of the processed Software packages.

<span id="page-92-13"></span>packages have been properly restarted.

been activated and executed.

<span id="page-92-2"></span>**[SWS\_UCM\_00044]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00026\)](#page-22-0)*

<span id="page-92-3"></span>**[SWS\_UCM\_00132]**{DRAFT} d

*Name* ActionType *Namespace* ara::ucm

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

<span id="page-92-5"></span>kUpdate 0x00 Update of a SoftwareCluster.

<span id="page-92-6"></span><span id="page-92-4"></span>kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

<span id="page-92-1"></span>**9.1.19 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

Management

<span id="page-93-0"></span>**9.1.20 ResultType**

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

<span id="page-93-1"></span>**9.1.21 GetHistoryType**

*Derived from* -

<span id="page-93-2"></span>**9.1.22 GetHistoryVectorType**

<span id="page-93-5"></span>**[SWS\_UCM\_00135]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

*Name* GetHistoryVectorType

*Subelements* [GetHistoryType](#page-93-6)

*Description* Represents a list of UCM actions

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

<span id="page-93-4"></span>**[SWS\_UCM\_00134]**{DRAFT} d

*Name* GetHistoryType *Namespace* ara::ucm *Kind* STRUCTURE *Subelements* time uint64\_t

<span id="page-93-3"></span>**[SWS\_UCM\_00133]**{DRAFT} d

<span id="page-93-7"></span>*Name* ResultType *Namespace* ara::ucm

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kVerificationFailed 0x02 UCM's action failed.

kActivated 0x00 Activation was successful.

<span id="page-93-6"></span>name [SwNameType](#page-86-6)

action [ActionType](#page-92-13) resolution [ResultType](#page-93-7) failureError uint64\_t

version [StrongRevisionLabelString](#page-87-6)

<span id="page-93-9"></span>ResourceMapping.timeBaseResource

*Description* Time refers to the verification time of the software cluster (when UCM Subordinate enters

94 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

kVerifying). UCM shall get time from Time Sync Functional Cluster via UcmToTimeBase

<span id="page-93-8"></span>kActivatedAndRolledBack 0x01 UCM was activated but rolled back by its Client.

Management

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

<span id="page-94-0"></span>**9.1.23 CampaignHistoryType**

<span id="page-94-4"></span>**[SWS\_UCM\_00251]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

<span id="page-94-3"></span>**[SWS\_UCM\_00296]** d

*Namespace* ara::ucm *Kind* VECTOR

<span id="page-94-2"></span>**9.1.25 CampaignResultType**

<span id="page-94-5"></span>**[SWS\_UCM\_00252]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

*Name* CampaignResultType

*Description* Campaign Resolution

*Derived from* -

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

*Name* CampaignHistoryType

*Description* Campaign history

<span id="page-94-1"></span>**9.1.24 CampaignHistoryVectorType**

*Name* CampaignHistoryVectorType

*Subelements* [CampaignHistoryType](#page-94-6)

*Description* Represents a list of Campaign history

*Subelements* campaignResolution [UCMMasterResolutionType](#page-95-9)

<span id="page-94-7"></span>UCMStepError [UCMStepErrorVectorType](#page-95-10)

95 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

campaignStartTime uint64\_t campaignResolutionTime uint64\_t

*Subelements* campaignResult [CampaignResultType](#page-94-7)

<span id="page-94-8"></span><span id="page-94-6"></span>historyVector [HistoryVectorType](#page-96-4)

Management

<span id="page-95-0"></span>**9.1.26 UCMMasterResolutionType**

*Name* UCMMasterResolutionType

*Range / Symbol Limit Description*

kUCMError 0x01 UCM error

kSuccess 0x00 Successful campaign

kCampaignCancelled 0x06 Campaign was cancelled

<span id="page-95-9"></span>0x02 Vehicle Package manifest is invalid

<span id="page-95-7"></span>0x04 Communication error with Vehicle State Manager

<span id="page-95-10"></span><span id="page-95-8"></span>0x05 Communication error with Vehicle Driver Interface

0x03 UCM subordinate not reachable

kUnsupportedSafetyCondition 0x07 Safety condition not supported by Vehicle Driver Interface Adaptive Application

<span id="page-95-11"></span>5

96 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Kind* TYPE\_REFERENCE

*Description* Campaign resolution

<span id="page-95-4"></span>**[SWS\_UCM\_00256]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

kInvalidVehiclePackage

kVehicleStateManager CommunicationError

kVehicleDriverInterface CommunicationError

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

<span id="page-95-1"></span>**9.1.27 UCMStepErrorVectorType**

*Name* UCMStepErrorVectorType

*Subelements* [UCMStepErrorType](#page-95-11)

*Description* Vector of UCM's errors

<span id="page-95-5"></span>**[SWS\_UCM\_00291]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

<span id="page-95-2"></span>**9.1.28 UCMStepErrorType**

<span id="page-95-3"></span>**[SWS\_UCM\_00253]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRUCTURE

*Name* UCMStepErrorType

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

kSubordinateNotAvailableOn

Manifest

<span id="page-95-6"></span>TheNetwork

Management

4

softwarePackageStep [SoftwarePackageStepType](#page-96-5)

97 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Subelements* transferId [UCMIdentifierType](#page-86-8)

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

<span id="page-96-1"></span>**9.1.30 HistoryVectorType**

<span id="page-96-2"></span>**[SWS\_UCM\_00254]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR *Subelements* [HistoryType](#page-97-12)

*Derived from* -

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

<span id="page-96-4"></span>*Name* HistoryVectorType

*Description* Vector of UCM sub histories

*Description* UCM Error

<span id="page-96-0"></span>**9.1.29 SoftwarePackageStepType**

*Name* SoftwarePackageStepType

*Range / Symbol Limit Description*

*Kind* TYPE\_REFERENCE

<span id="page-96-3"></span>**[SWS\_UCM\_00255]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-96-5"></span>returnedError uint8\_t

*Description* UCM Software Package step at which error occurred

kTransfer 0x00 Software Package transfer kProcess 0x01 Software Package processing kActivate 0x02 Software Cluster activation

Management

<span id="page-97-0"></span>**9.1.31 HistoryType**

<span id="page-97-3"></span>**[SWS\_UCM\_00290]**{DRAFT} d

*Derived from* -

<span id="page-97-1"></span>**9.1.32 CampaignStateType**

<span id="page-97-2"></span>**[SWS\_UCM\_01177]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

*Name* CampaignStateType

*Kind* TYPE\_REFERENCE

*Description* Represents the status of Campaign. *Range / Symbol Limit Description*

c*[\(RS\\_UCM\\_00034\)](#page-23-2)*

kSoftwarePackage\_ Transferring

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

*Name* HistoryType *Namespace* ara::ucm *Kind* STRUCTURE

*Description* History of an UCM

*Subelements* transferId [UCMIdentifierType](#page-86-8)

<span id="page-97-12"></span>historyVector [GetHistoryVectorType](#page-93-9)

<span id="page-97-10"></span>kIdle 0x00 UCM Master is ready to start a software update campaign.

kVehiclePackageTransferring 0x02 A vehicle package is being transferred to UCM Master.

<span id="page-97-9"></span><span id="page-97-8"></span><span id="page-97-4"></span>kActivating 0x05 The activation of SWCLs on UCM subordinates is ongoing. kVehicleChecking 0x06 UCM Master is performing post-activation checks (OEM specific). kCancelling 0x07 UCM Master is rolling-back the activated SWCLs on the UCM subordinates.

<span id="page-97-11"></span>kSyncing 0x01 UCM master is providing the list of installed SWCLs (GetSwCluster

<span id="page-97-7"></span><span id="page-97-6"></span>subordinates. kProcessing 0x04 The processing of software packages on UCM subordinates is

98 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-97-5"></span>0x03 UCM Master is transferring software packages to the UCM

<span id="page-97-13"></span>Info) or computing the list of SWCLs to install (SwPackageInventory).

ongoing. The transferring of software packages may still occur.

Management

<span id="page-98-12"></span><span id="page-98-11"></span>Info) or computing the list of SWCLs to install (SwPackageInventory).

<span id="page-98-0"></span>**9.1.33 TransferStateType**

<span id="page-98-5"></span>**[SWS\_UCM\_01178]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-98-1"></span>**9.1.34 SafetyConditionType**

<span id="page-98-3"></span>**[SWS\_UCM\_01114]**{DRAFT} d

*Namespace* ara::ucm *Kind* STRING *Derived from* -

*Name* SafetyConditionType

<span id="page-98-2"></span>**9.1.35 SafetyConditionsVectorType**

<span id="page-98-13"></span>*Name* SafetyConditionsVectorType

*Subelements* [SafetyConditionType](#page-98-11)

*Description* Represents a dynamic size array of Safety Conditions.

99 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-98-4"></span>**[SWS\_UCM\_01136]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

*Description* The type of the Safety Conditions.

c*[\(RS\\_UCM\\_00032\)](#page-23-1)*

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

*Name* TransferStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represents the state of an update from OTA Client perspective.

<span id="page-98-7"></span>kIdle 0x00 UCM Master is ready to start a software update campaign.

<span id="page-98-10"></span><span id="page-98-6"></span>kTransferring 0x02 Vehicle or Software Packages are being transferred. kUpdating 0x03 Software Clusters are being updated in the vehicle.

<span id="page-98-8"></span>kSyncing 0x01 UCM master is providing the list of installed SWCLs (GetSwCluster

<span id="page-98-9"></span>kCancelling 0x04 An error occurred, campaign is being cancelled, reverting changes.

Management

<span id="page-99-0"></span>**9.1.36 SafetyStatesType**

<span id="page-99-6"></span>**[SWS\_UCM\_01138]**{DRAFT} d

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-99-1"></span>**9.1.37 SafetyStatesVectorType**

<span id="page-99-8"></span>*Name* SafetyStatesVectorType

*Subelements* [SafetyStatesType](#page-99-7)

<span id="page-99-2"></span>**9.2 Provided Service Interfaces**

*Description* Represents a dynamic size array of Safety States.

This chapter lists all provided service interfaces of the [UCM](#page-9-2).

c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00003,](#page-17-3) [RS\\_UCM\\_00004\)](#page-17-1)*

*Kind* ProvidedPort *Interface* [PackageManagement](#page-100-0)

100 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-99-5"></span>**[SWS\_UCM\_01137]**{DRAFT} d

*Namespace* ara::ucm *Kind* VECTOR

<span id="page-99-3"></span>**9.2.1 Package Management**

<span id="page-99-4"></span>**[SWS\_UCM\_00073]**{DRAFT} d

*Name* PackageManagement

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

Port

*Description Variation*

c*[\(RS\\_UCM\\_00002\)](#page-16-1)*

<span id="page-99-7"></span>*Name* SafetyStatesType

*Kind* TYPE\_REFERENCE

*Description* Represents the vehicle safety state. *Range / Symbol Limit Description* Safe 0x00 Safe Safety State. NotSafe 0x01 Not safe Safety State. NotSupported 0x02 Unsupported Safety State. Management

Service Interface

*NameSpace* ara::ucm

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

<span id="page-100-5"></span>*Field* CurrentStatus

<span id="page-100-1"></span>**[SWS\_UCM\_00131]**{DRAFT} d

<span id="page-100-0"></span>*Name* PackageManagement

*Description* The current status of UCM.

<span id="page-100-2"></span>[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[MissingDe](#page-120-22)[pendencies](#page-120-22)

[UpdateSes](#page-120-2)[sionRejected](#page-120-2)

[PrepareUp](#page-120-23)[dateFailed](#page-120-23)

<span id="page-100-4"></span>[Verifica](#page-120-24)[tionFailed](#page-120-24)

id

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Invalid-](#page-120-5)[TransferId](#page-120-5)

*Description* Delete a transferred Software Package.

*Method* DeleteTransfer

id

*FireAndForget* false

*Direction* IN

*Type* [PackageManagementStatusType](#page-92-18)

*Description* This method activates the Software Clusters extracted from the processed Software Packages.

Error during update preparation step.

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-86-7)

*Type* [TransferIdType](#page-86-7)

State Management returned verification failure

The operation is not supported in the current context.

<span id="page-100-3"></span>The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

5

101 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

The operation is not supported in the current context.

Activation is not allowed because dependencies are missing.

Start of an update session was rejected by State Management

Management

4

The operation is not supported in the current context.

<span id="page-101-1"></span>The operation is not supported in the current context.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [GetHistoryVectorType](#page-93-9)

*Description* UCM Module Instantiation Identifier.

*Type* [UCMIdentifierType](#page-86-8)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

<span id="page-101-2"></span>*Direction* OUT

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

*Description* The history of all actions that have been performed by UCM.

5

102 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Variation*

[Invalid-](#page-120-5)[TransferId](#page-120-5)

<span id="page-101-0"></span>[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

timestampGE

*Variation*

timestampLT

*Variation*

history

*Variation*

*Description* Get the UCM Instance Identifier.

id

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Method* GetId

*FireAndForget* false

*Method* Finish

*FireAndForget* false

*Method* GetHistory

*FireAndForget* false

*Direction* IN

Management

<span id="page-102-0"></span>4

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

is extended in the course of processing Software Packages.

*Description* This method returns the general information of the Software Clusters present in the platform

*Description* List of SoftwareClusters present in the platform.

*Description* This method returns a list with information of all SoftwareClusters that are in state kPresent.

*Description* List of installed SoftwareClusters that are in state kPresent.

103 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Type* [SwClusterInfoVectorType](#page-91-12)

*Type* [SwDescVectorType](#page-90-7)

*Type* [SwClusterInfoVectorType](#page-91-12)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-89-5)

returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdating or kRemoved.

*Variation*

*Method* GetSwClusterChangeInfo

swInfo

*Variation*

*Method* GetSwClusterDescription

swCluster

*Variation*

*Method* GetSwClusterInfo

*Method* GetSwPackages

*FireAndForget* false

swInfo

*Variation*

packages

*Variation*

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Direction* OUT

<span id="page-102-3"></span>*Direction* OUT

<span id="page-102-2"></span>*Direction* OUT

<span id="page-102-1"></span>*Direction* OUT

*Direction* OUT

Management

*Method* GetSwProcessProgress

<span id="page-103-2"></span>id

*Variation*

<span id="page-103-3"></span>progress

*Variation*

[Invalid-](#page-120-5)[TransferId](#page-120-5)

stream.

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Invalid-](#page-120-5)[TransferId](#page-120-5)

[Authentica](#page-119-7)[tionFailed](#page-119-7)

[Incompati](#page-120-11)[blePackageV](#page-120-11)[ersion](#page-120-11)

[InvalidPack](#page-120-1)[ageManifest](#page-120-1)

[Incompati](#page-120-17)[bleDelta](#page-120-17)

[Insuffi](#page-120-3)[cientMemory](#page-120-3)

[Soft](#page-120-16)[wareCluster-](#page-120-16)[Missing](#page-120-16)

*Direction* IN

*Method* ProcessSwPackage

<span id="page-103-1"></span>id

*FireAndForget* false

*Direction* IN

*Type* uint8\_t

*Direction* OUT

*Type* [TransferIdType](#page-86-7)

*FireAndForget* false

*Parameter*

*Parameter*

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

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-86-7)

*Description* The Transfer ID of the Software Package.

for "No information available"

<span id="page-103-0"></span>The Transfer ID is invalid.

has to be rejected.

The Transfer ID is invalid.

Package authentication failed.

Package manifest could not be read.

Delta package dependency check failed.

Insufficient memory to perform operation.

5

104 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* Process a previously transferred Software Package or a partly transferred Software Package from a

*Description* The Transfer ID of the Software Package which should be processed.

The operation is not supported in the current context.

with the current version of UCM or UCM Master.

The Software Cluster is not present in the Machine.

[ServiceBusy](#page-120-15) Another processing is already ongoing and therefore the current processing request

The version of the Software or Vehicle Package to be processed is not compatible

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

Management

4

The processed Software Package integrity check has failed.

<span id="page-104-0"></span>The processing operation has been interrupted by a Cancel() call.

Checksum attribute not recognised.

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

RevertProcessedSwPackages failed.

The operation is not supported in the current context.

<span id="page-104-1"></span>The operation is not supported in the current context.

[OldVersion](#page-120-12) Software Package version is too old.

*Description* Rollback the system to the state before the packages were processed.

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

5

105 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-86-7)

*Type* [ByteVectorType](#page-88-12)

*Direction* IN

*Direction* IN

*Type* uint64\_t

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*FireAndForget* false

*Method* Rollback

*Method* TransferData

id

*Variation*

*Variation*

<span id="page-104-2"></span>blockCounter

*Variation*

data

*FireAndForget* false

*FireAndForget* false

[Invalid-](#page-120-18)[ChecksumDe](#page-120-18)[scription](#page-120-18)

[Processed-](#page-120-19)[Soft](#page-120-19)[warePack](#page-120-19)[ageInconsis-](#page-120-19)

[ProcessSw-](#page-120-20)[PackageCan](#page-120-20)[celled](#page-120-20)

*Method* RevertProcessedSwPackages

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

<span id="page-104-3"></span>[NotAbleToRe](#page-120-21)[vertPackages](#page-120-21)

[tent](#page-120-19)

Management

4

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

with the current version of UCM or UCM Master.

The operation is not supported in the current context.

The Software Package archiving format is not supported.

data size provided with TransferStart call.

5

106 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

The Software Package archiving format is not supported.

UCM cannot persist transferred block.

Package authentication failed.

Package integrity check failed.

<span id="page-105-0"></span>[OldVersion](#page-120-12) Software Package version is too old.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

Package authentication failed.

Package manifest could not be read.

The Transfer ID is invalid.

VehiclePackage.

Start.

The operation is not supported in the current context.

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

*Direction* IN

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Invalid-](#page-120-5)[TransferId](#page-120-5)

[Incorrect-](#page-120-6)[Block](#page-120-6)

[Incorrect-](#page-120-7)[BlockSize](#page-120-7)

[Incorrect-](#page-120-8)[Size](#page-120-8)

[Insuffi](#page-120-3)[cientMemory](#page-120-3)

[Transfer-](#page-120-9)[Failed](#page-120-9)

[BlockIncon](#page-119-6)[sistent](#page-119-6)

[Unsupported-](#page-120-10)[PackageFor-](#page-120-10)

[Authentica](#page-119-7)[tionFailed](#page-119-7)

[InvalidPack](#page-120-1)[ageManifest](#page-120-1)

[Incompati](#page-120-11)[blePackageV](#page-120-11)[ersion](#page-120-11)

[PackageIn](#page-120-14)[consistent](#page-120-14)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-86-7)

[mat](#page-120-10)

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

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* TransferExit

id

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Invalid-](#page-120-5)[TransferId](#page-120-5)

[Insuffi](#page-120-13)[cientData](#page-120-13)

[mat](#page-120-10)

[Authentica](#page-119-7)[tionFailed](#page-119-7)

[Unsupported-](#page-120-10)[PackageFor-](#page-120-10)

*Direction* IN

*FireAndForget* false

Management

The version of the Software or Vehicle Package to be processed is not compatible

4

with the current version of UCM or UCM Master.

<span id="page-106-2"></span>Software Package to be transferred to UCM must be provided. UCM will generate a Transfer ID for

Package integrity check failed.

[OldVersion](#page-120-12) Software Package version is too old.

Package manifest could not be read.

*Description* Start the transfer of a Software Package after having received a Vehicle Package. The size of the

*Description* Size (in bytes) of the Software Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-18-0) [UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00015,](#page-19-3) [RS\\_UCM\\_00018,](#page-19-1) [RS\\_UCM\\_00021,](#page-20-3) [RS\\_UCM\\_-](#page-20-2)*

This chapter lists all provided service interfaces of the [UCM Master](#page-9-12) to OTA Client

107 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

subsequent calls to TransferData, TransferExit, ProcessSwPackage, DeleteTransfer.

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Method* TransferStart

<span id="page-106-3"></span>size

<span id="page-106-1"></span>id

*Variation*

*Variation*

blockSize

*Variation*

[Insuffi](#page-120-3)[cientMemory](#page-120-3)

<span id="page-106-0"></span>**9.2.2 Vehicle Package Management**

Adaptive Application.

Port

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-86-7)

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

*[00023,](#page-20-2) [RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025,](#page-21-1) [RS\\_UCM\\_00032\)](#page-23-1)*

*FireAndForget* false

[PackageIn](#page-120-14)[consistent](#page-120-14)

[Incompati](#page-120-11)[blePackageV](#page-120-11)[ersion](#page-120-11)

[InvalidPack](#page-120-1)[ageManifest](#page-120-1)

Management

<span id="page-107-1"></span>**[SWS\_UCM\_00178]**{DRAFT} d

<span id="page-107-0"></span>**[SWS\_UCM\_00181]**{DRAFT} d

*Type* [TransferStateType](#page-98-12)

*Field* RequestedPackage

*Type* [SwNameVersionType](#page-87-7)

*Field* SafetyConditions

Application. *Type* [SafetyConditionsVectorType](#page-98-13)

*Type* [SafetyStatesVectorType](#page-99-8)

<span id="page-107-5"></span>*Name* VehiclePackageManagement

*Description* The current status of Campaign from an OTA Client perspective.

<span id="page-107-2"></span>defined in Vehicle Package.

*Description Variation*

c*[\(RS\\_UCM\\_00035\)](#page-24-0)*

*NameSpace* ara::ucm

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

<span id="page-107-4"></span>*Field* SafetyState

<span id="page-107-3"></span>*Field* TransferState

Service Interface

*Name* VehiclePackageManagement

*Kind* ProvidedPort *Interface* [VehiclePackageManagement](#page-107-5)

*Description* Software Package to be transferred to UCM Master, containing Software Package name and version as

*Description* Safety conditions from the Vehicle Package computed by the Vehicle State Manager Adaptive

108 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* Vehicle state computed by the Vehicle State Manager Adaptive Application.

Management

*Method* CancelCampaign

<span id="page-108-1"></span>disableCampaign

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

*Description* To allow a new campaign to start

*Method* AllowCampaign

*Method* DeleteTransfer

<span id="page-108-0"></span>id

*Variation*

[Invalid-](#page-120-5)[TransferId](#page-120-5)

timestampGE

*Variation*

timestampLT

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

*Method* GetCampaignHistory

*FireAndForget* false

*Direction* IN

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Type* bool

*Direction* IN

<span id="page-108-2"></span>[CancelFailed](#page-120-26) Cancel failed.

*Description* Delete a transferred Software or Vehicle Package.

*Type* [TransferIdType](#page-86-7)

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM Master.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

The operation is not supported in the current context.

<span id="page-108-3"></span>The operation is not supported in the current context.

5

109 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* To forbid new campaign

Management

4

*Description* The history of all actions that have been performed by UCM Master.

*Type* [CampaignHistoryVectorType](#page-94-8)

*Type* [SwClusterInfoVectorType](#page-91-12)

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-89-5)

*Type* [SwNameVersionVectorType](#page-87-8)

*Type* [SwNameVersionVectorType](#page-87-8)

*Description* This method returns a list with information of all SoftwareClusters that are in state kPresent.

*Description* List of installed SoftwareClusters that are in state kPresent.

*Description* This method returns the Software Packages that are part of current campaign handled by UCM Master.

*Description* List of available Software Packages in Backend corresponding to VIN.

*Description* List of Software Packages to be sent to UCM Master.

5

110 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Variation*

*Variation*

*Method* GetSwClusterInfo

*Method* GetSwPackages

*FireAndForget* false

swInfo

*Variation*

packages

*Variation*

*Variation*

*Variation*

*Method* SwPackageInventory

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Description*

*Parameter*

*Parameter*

*FireAndForget* false

*Direction* IN campaignHistory

<span id="page-109-0"></span>*Direction* OUT

<span id="page-109-2"></span>*Direction* OUT

<span id="page-109-1"></span>*Direction* OUT

availableSoftwarePackages

*Direction* IN requiredSoftwarePackages Management

4

111 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Direction* OUT

Management

*Method* TransferData

<span id="page-111-0"></span>id

*Variation*

*Variation*

blockCounter

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Invalid-](#page-120-5)[TransferId](#page-120-5)

[Incorrect-](#page-120-6)[Block](#page-120-6)

[Incorrect-](#page-120-7)[BlockSize](#page-120-7)

[Incorrect-](#page-120-8)[Size](#page-120-8)

[Insuffi](#page-120-3)[cientMemory](#page-120-3)

[Transfer-](#page-120-9)[Failed](#page-120-9)

[BlockIncon](#page-119-6)[sistent](#page-119-6)

[Unsupported-](#page-120-10)[PackageFor-](#page-120-10)

[Authentica](#page-119-7)[tionFailed](#page-119-7)

[InvalidPack](#page-120-1)[ageManifest](#page-120-1)

[Incompati](#page-120-11)[blePackageV](#page-120-11)[ersion](#page-120-11)

[PackageIn](#page-120-14)[consistent](#page-120-14)

[mat](#page-120-10)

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

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Description* Block-wise transfer of a Software or Vehicle Package to UCM Master.

*Description* Data block of the Software or Vehicle Package.

*Description* Block counter value of the current block.

The Transfer ID is invalid.

VehiclePackage.

Start.

The operation is not supported in the current context.

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The version of the Software or Vehicle Package to be processed is not compatible

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

with the current version of UCM or UCM Master.

112 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

The Software Package archiving format is not supported.

UCM cannot persist transferred block.

Package authentication failed.

Package integrity check failed.

[OldVersion](#page-120-12) Software Package version is too old.

Package manifest could not be read.

*Description* Transfer ID. *Type* [TransferIdType](#page-86-7)

*Type* [ByteVectorType](#page-88-12)

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

Management

*Method* TransferExit

<span id="page-112-1"></span>id

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

[Invalid-](#page-120-5)[TransferId](#page-120-5)

[Insuffi](#page-120-13)[cientData](#page-120-13)

[mat](#page-120-10)

[Authentica](#page-119-7)[tionFailed](#page-119-7)

[Unsupported-](#page-120-10)[PackageFor-](#page-120-10)

[PackageIn](#page-120-14)[consistent](#page-120-14)

[Incompati](#page-120-11)[blePackageV](#page-120-11)[ersion](#page-120-11)

[InvalidPack](#page-120-1)[ageManifest](#page-120-1)

softwarePackageName

*Direction* IN

*Direction* OUT

*Variation*

*Variation*

id

*Type* [SwNameType](#page-86-6)

*Description* Return TransferId. *Type* [TransferIdType](#page-86-7)

[MissingDe](#page-120-22)[pendencies](#page-120-22)

*Direction* IN

*FireAndForget* false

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

*Parameter*

*Parameter*

*Method* TransferStart

*FireAndForget* false

*Description* Finish the transfer of a Software or Vehicle Package to UCM Master.

*Type* [TransferIdType](#page-86-7)

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

Package authentication failed.

Package integrity check failed.

[OldVersion](#page-120-12) Software Package version is too old.

Package manifest could not be read.

*Description* Start the transfer of a Software Package. The name of the Software Package to be transferred to UCM

available in the Vehicle Package and its contained Software Package Manifests.

5

113 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

The operation is not supported in the current context.

The Software Package archiving format is not supported.

Activation is not allowed because dependencies are missing.

<span id="page-112-0"></span>Master must be provided. UCM Master will generate a Transfer ID for subsequent calls to TransferData, TransferExit, DeleteTransfer. Size of Software Package to be used to transfer to UCM subordinate is

*Description* Software Package Short Name of the Software Package to be transferred.

with the current version of UCM or UCM Master.

data size provided with TransferStart call.

TransferExit has been called but total transferred data size does not match expected

The version of the Software or Vehicle Package to be processed is not compatible

Management

The Software Package name does not correspond to the RequestedPackage field

New campaigns are disabled, calling AllowCampaign will enable new campaigns.

4

*Description* Size of the blocks to be received with TransferData method.

<span id="page-113-0"></span>Insufficient memory to perform operation.

*Description* Start the transfer of a Vehicle Package. The size of the Vehicle Package to be transferred to UCM Master

Exit, ProcessSwPackage, DeleteTransfer. This call starts a new campaign.

*Description* Size (in bytes) of the Vehicle Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-18-0) [UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00015,](#page-19-3) [RS\\_UCM\\_00018,](#page-19-1) [RS\\_UCM\\_00021,](#page-20-3) [RS\\_UCM\\_-](#page-20-2)*

114 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Campaign has already started.

*[00023,](#page-20-2) [RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025,](#page-21-1) [RS\\_UCM\\_00032\)](#page-23-1)*

must be provided. UCM Master will generate a Transfer ID for subsequent calls to TransferData, Transfer

blockSize

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*FireAndForget* false

*Variation*

[Unexpected-](#page-120-25)[Package](#page-120-25)

[Insuffi](#page-120-3)[cientMemory](#page-120-3)

*Method* TransferVehiclePackage

size

id

*Variation*

*Variation*

blockSize

*Variation*

[NewCam](#page-120-27)[paignDis](#page-120-27)[abled](#page-120-27)

[Insuffi](#page-120-3)[cientMemory](#page-120-3)

*Type* uint32\_t

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-86-7)

*Direction* IN

*Direction* OUT

*Direction* OUT

[BusyWithCam](#page-119-8)[paign](#page-119-8)

*Type* uint32\_t

value.

*Direction* OUT

Management

[face](#page-114-3)

<span id="page-114-0"></span>**9.2.3 Vehicle Driver Application Interface**

Driver Adaptive Application.

<span id="page-114-2"></span>**[SWS\_UCM\_00180]**{DRAFT} d

*Name* VehicleDriverApplicationInterface

c*[\(RS\\_UCM\\_00038,](#page-25-3) [RS\\_UCM\\_00043\)](#page-26-1)*

*Name* VehicleDriverApplicationInterface

*Description* The current status of Campaign.

Application. *Type* [SafetyConditionsVectorType](#page-98-13)

<span id="page-114-5"></span><span id="page-114-3"></span>Vehicle Package Manifest.

<span id="page-114-1"></span>**[SWS\_UCM\_00182]**{DRAFT} d

*Field* ApprovalRequired

*Field* CampaignState

<span id="page-114-4"></span>*Field* SafetyConditions

*Type* [CampaignStateType](#page-97-13)

Port

*Description Variation*

Service Interface

*NameSpace* ara::ucm

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

This chapter lists all provided service interfaces of the [UCM Master](#page-9-12) to the Vehicle

*Kind* ProvidedPort *Interface* [VehicleDriverApplicationInter-](#page-114-3)

*Description* Flag to inform Adaptive Application if approval from Vehicle Driver is required at current state based on

*Description* Safety conditions from the Vehicle Package computed by the Vehicle State Manager Adaptive

115 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-115-1"></span>*Field* SafetyState

*Method* CancelCampaign

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Type* [SafetyStatesVectorType](#page-99-8)

disableCampaign

*Variation*

[Opera](#page-120-4)[tionNotPer](#page-120-4)[mitted](#page-120-4)

*Description* To allow a new campaign to start

<span id="page-115-0"></span>reject)

approval

*Variation*

*Variation*

*Type* bool

<span id="page-115-2"></span>*Direction* IN

<span id="page-115-3"></span>UnsupportedSafetyConditions

*Direction* IN

*Method* ReportUnsupportedSafetyConditions

*Method* AllowCampaign

*Method* DriverApproval

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Type* bool

*Direction* IN

[CancelFailed](#page-120-26) Cancel failed.

*Description* Driver's approval or rejection

*Description* Vehicle state computed by the Vehicle State Manager Adaptive Application.

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

The operation is not supported in the current context.

*Description* Called by Adaptive Application to inform UCM Master of the driver's notification resolution (approve or

*Description* Called by Adaptive Application to inform UCM Master on all unsupported safety conditions

116 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Description* The list of all unsupported safety conditions

*Type* [SafetyConditionsVectorType](#page-98-13)

*Description* To forbid new campaign

Management

*Method* GetCampaignHistory

timestampGE

*Variation*

timestampLT

*Variation*

history

*Variation*

*Method* GetSwClusterDescription

*Variation*

*Method* GetSwPackageDescription

packages

*Variation*

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Description* Getter method to retrieve all actions that have been performed by UCM Master.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryVectorType](#page-94-8)

aggregated from UCM Subordinates or Flashing Adapters

*Description* List of SoftwareClusters general information

*Description* The history of all actions that have been performed by UCM Master.

*Description* This method returns the general information of the Software Clusters present in the Adaptive Platform,

*Description* This method returns the general information of the Software Packages that are part of current campaign

117 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

<span id="page-116-1"></span>*Direction* OUT

softwareClusterDescriptions

<span id="page-116-0"></span>*Direction* OUT

handled by UCM Master.

*Direction* OUT

*Type* [SwDescVectorType](#page-90-7)

*Description* List of Software Packages. *Type* [SwPackageDescVectorType](#page-90-8) Management

*Method* GetSwProcessProgress

progress

*Variation*

*Method* GetSwTransferToUCMProgress

progress

*Variation*

progress

*Variation*

<span id="page-117-0"></span>**9.2.4 Vehicle State Manager**

State Manager Adaptive Application.

Subordinates.

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

Port

*Parameter*

*Parameter*

Software Packages of the campaign.

*Type* uint8\_t

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

*[00023,](#page-20-2) [RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025,](#page-21-1) [RS\\_UCM\\_00032\)](#page-23-1)*

*Method* GetSwTransferToUCMMasterProgress

*Description* Get the progress (0 - 100%) of the ProcessSwPackage calls executed by UCM subordinates for every

information available"'

*Description* Get the aggregated progress (0 - 100%) of the Software Packages being transferred to UCM

*Description* Get the progress (0 - 100%) of the Software Packages being transferred to UCM Master.

*Description* The progress of the ProcessSwPackage calls executed by UCM subordinates for

*Description* The progress of the Software Packages being transferred to UCM Subordinates (0% - 100%). 0x00 ... 0x64, 0xFF for "'No information available"'

*Description* The progress of the Software Packages being transferred to UCM Master (0% - 100%). 0x00 ... 0x64, 0xFF for "'No information available"'

c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-18-0) [UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00015,](#page-19-3) [RS\\_UCM\\_00018,](#page-19-1) [RS\\_UCM\\_00021,](#page-20-3) [RS\\_UCM\\_-](#page-20-2)*

This chapter lists all provided service interfaces of the [UCM Master](#page-9-12) to the Vehicle

118 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

every Software Packages of the campaign (0% - 100%). 0x00 ... 0x64, 0xFF for "'No

Management

<span id="page-118-1"></span>**[SWS\_UCM\_00179]**{DRAFT} d

*Description Variation*

Service Interface

<span id="page-118-0"></span>**[SWS\_UCM\_00183]** d

*NameSpace* ara::ucm

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Parameter*

<span id="page-118-4"></span>*Field* CampaignState

*Field* SafetyConditions

*Method* PublishSafetyState

*Method* VehicleCheck

*FireAndForget* false

*Type* [CampaignStateType](#page-97-13)

*Name* VehicleStateManagerInterface

c*[\(RS\\_UCM\\_00037,](#page-25-4) [RS\\_UCM\\_00043\)](#page-26-1)*

<span id="page-118-5"></span>*Name* VehicleStateManagerInterface

*Description* The current status of Campaign.

*Type* [SafetyConditionsVectorType](#page-98-13)

<span id="page-118-3"></span>safetyStates

*Variation*

<span id="page-118-6"></span>*Direction* IN

vehicleCheckResolution

*Type* bool

<span id="page-118-2"></span>State Manager Adaptive Application.

*Kind* ProvidedPort *Interface* [VehicleStateManagerInterface](#page-118-5)

*Description* Safety conditions, for which values are available in the Vehicle Package, to be computed by the Vehicle

*Description* Safety conditions computed by the Vehicle State Manager Adaptive Application.

*Description* Method called by Vehicle State Manager Adaptive Application when safety state is changed

*Type* [SafetyStatesVectorType](#page-99-8)

*Description* Method for Vehicle State Manager to inform UCM Master of vehicle check resolution

*Description* Vehicle check resolution. True if check succeeded.

5

119 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

4

c*[\(RS\\_UCM\\_00001,](#page-16-2) [RS\\_UCM\\_00002,](#page-16-1) [RS\\_UCM\\_00008,](#page-17-5) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-18-0) [UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00015,](#page-19-3) [RS\\_UCM\\_00018,](#page-19-1) [RS\\_UCM\\_00021,](#page-20-3) [RS\\_UCM\\_-](#page-20-2)*

[UCM](#page-9-2) requires the UpdateRequest Service Interface [SWS\_SM\_91017] provided by

*Kind* RequiredPort *Interface* UpdateRequest

perform updates, installation and removal of SoftwareClusters.

*Description* The UpdateRequest interface is intended to be used by UCM to interact with StateManagement to

*Variation*

<span id="page-119-0"></span>**9.3 Required Interface**

<span id="page-119-9"></span>**[SWS\_UCM\_00288]**{DRAFT} d

<span id="page-119-2"></span>**9.4 Application Errors**

<span id="page-119-4"></span>**9.4.1.1 UCMErrorDomain**

<span id="page-119-5"></span>**[SWS\_UCM\_00136]**{DRAFT} d

<span id="page-119-3"></span>**9.4.1 Application Error Domain**

This section lists all application errors of the [UCM](#page-9-2).

*Name Code Description*

AuthenticationFailed 8 Package authentication failed.

BusyWithCampaign 34 Campaign has already started.

BlockInconsistent 25 Consistency check for transferred block failed.

<span id="page-119-8"></span><span id="page-119-7"></span><span id="page-119-6"></span>5

120 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Name* UpdateRequest

[State Management](#page-9-10)

Port

*Variation*

c*()*

*Direction* IN

<span id="page-119-1"></span>**9.3.1 State Management Update Request**

*[00023,](#page-20-2) [RS\\_UCM\\_00024,](#page-21-0) [RS\\_UCM\\_00025,](#page-21-1) [RS\\_UCM\\_00032\)](#page-23-1)*

Management

<span id="page-120-17"></span><span id="page-120-11"></span><span id="page-120-6"></span>not compatible with the current version of UCM or UCM Master.

<span id="page-120-27"></span><span id="page-120-22"></span><span id="page-120-21"></span><span id="page-120-18"></span><span id="page-120-5"></span><span id="page-120-3"></span><span id="page-120-1"></span>match expected data size provided with TransferStart call.

<span id="page-120-26"></span>4

IncompatiblePackageVersion 24 The version of the Software or Vehicle Package to be processed is

IncorrectBlockSize 30 The size of the block exceeds the provided block size from Transfer

IncorrectSize 3 The size of the Software or Vehicle Package exceeds the provided

InsufficientData 6 TransferExit has been called but total transferred data size does not

MissingDependencies 21 Activation is not allowed because dependencies are missing. NewCampaignDisabled 31 New campaigns are disabled, calling AllowCampaign will enable new campaigns.

ProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. ProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. ServiceBusy 12 Another processing is already ongoing and therefore the current

<span id="page-120-23"></span><span id="page-120-20"></span><span id="page-120-19"></span><span id="page-120-16"></span><span id="page-120-15"></span><span id="page-120-14"></span><span id="page-120-12"></span><span id="page-120-4"></span><span id="page-120-0"></span>processing request has to be rejected.

<span id="page-120-25"></span><span id="page-120-24"></span><span id="page-120-10"></span><span id="page-120-9"></span><span id="page-120-2"></span>RequestedPackage field value.

OperationNotPermitted 5 The operation is not supported in the current context.

SoftwareClusterMissing 37 The Software Cluster is not present in the Machine. SwclRemovalDenied 39 Attempt to remove PLATFORM\_CORE Software Cluster.

UnexpectedPackage 32 The Software Package name does not correspond to the

UnsupportedPackageFormat 40 The Software Package archiving format is not supported. UpdateSessionRejected 33 Start of an update session was rejected by State Management

c*[\(RS\\_UCM\\_00006,](#page-17-4) [RS\\_UCM\\_00007,](#page-17-2) [RS\\_UCM\\_00012,](#page-18-1) [RS\\_UCM\\_00013,](#page-19-0) [RS\\_-](#page-19-2)*

121 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

VerificationFailed 36 State Management returned verification failure

TransferFailed 38 UCM cannot persist transferred block.

*[UCM\\_00014\)](#page-19-2)*

<span id="page-120-13"></span>size in TransferStart.

<span id="page-120-8"></span><span id="page-120-7"></span>Start or TransferVehiclePackage.

CancelFailed 16 Cancel failed.

IncompatibleDelta 29 Delta package dependency check failed.

IncorrectBlock 2 The same block number is received twice.

InsufficientMemory 1 Insufficient memory to perform operation. InvalidChecksumDescription 35 Checksum attribute not recognised. InvalidPackageManifest 13 Package manifest could not be read.

NotAbleToRevertPackages 15 RevertProcessedSwPackages failed. OldVersion 9 Software Package version is too old.

PackageInconsistent 7 Package integrity check failed. PrepareUpdateFailed 19 Error during update preparation step.

InvalidTransferId 4 The Transfer ID is invalid.

Management

«ServiceProvider» :UCM

<span id="page-121-0"></span>**10 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-121-1"></span>**10.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

ing. The relevant definitions are in chapter [7](#page-27-0) only.

The following sequence charts are simplified examples and have no normative mean-

**Data transmission**

**Processing**

**Activation**

**Figure 10.1: Sequence diagram showing the update process**

122 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

«ServiceProvi... :External Reference

<span id="page-122-0"></span>**10.2 Data transmission**

**loop for each segment of a Software Package**

:TransferExitReturnType

**Figure 10.2: Sequence diagram showing the data transmission**

123 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

TransferExit(TransferId): TransferExitReturnType

:TransferDataReturnType

TransferData(TransferId, ByteVectorType, blockCounter): TransferDataReturnType

TransferStart(PackageSize)

:TransferId, BlockSize

Diagnostic Application (OEM specific)

**loop for each Software Package**

Management

AUTOSAR AP R22-11

checkTransferredPackage()

storeData (byteVector)

<span id="page-123-0"></span>**10.3 Package processing**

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

124 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

CurrentStatus= :READY

**opt continously**

Name: Processing Author: Waldemar Knorr

Created: 21/03/2018 12:54:16

Updated: 30/11/2020 12:14:52 Diagnostic Application (OEM

Version: 1.0

Management

AUTOSAR AP R22-11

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

125 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

UCM waiting for other UCM subs to get activated, coordinated by UCM Master with finish()

UpdatePersistency()

OpenXXX()

Machine reset is optional and defined in SWP Manifest

rollback.

SetState(Verify)

SetState(Off)

<span id="page-124-0"></span>**10.4 Activation**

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

SIGTERM()

FG = Verify()

:Failed

ara::core::Deinitialize should be the last call

ara::core::Deinitialize()

Close storages & Free resources()

Install and/or update persistent data()

Data backup()

Persistency manifest is rolledback along with the application

UpdatePersistency()

OpenXXX()

Normal()

Check version and replace failing persistent by backup()

<span id="page-125-0"></span>**10.5 Failing activation**

UCM master *(from Actors)*

Activate()

RollingBack

Symlinks or A/B switch()

Reparse Manifest()

Verifying

Symlinks or A/B switch()

Reparse Manifests()

Ready Activating

:ReadyForUpdate

StartUpdateSession()

DependencyCheck()

PrepareUpdate(vector<FunctionGroup>)

:Prepared

ResetMachine()

SM *(from Actors)*

UCM sub 1 *(from Actors)*

**loop for each SoftwareCluster**

**loop for each SoftwareCluster**

**alt Machine Reset** [Reset] [No Reset]

:Activate Success

**loop for each SoftwareCluster**

**alt Machine Reset** [Reset] [No Reset]

Finish()

**loop for each SoftwareCluster**

RolledBack CleaningUp

StopUpdateSession()

**Figure 10.5: Sequence diagram showing an activation failing**

126 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

ResetMachine()

VerifyUpdate(vector<FunctionGroup>)

PrepareRollBack(vector<FunctionGroup>)

VerifyUpdate(vector<FunctionGroup>)

:Failed

Management

Application

ara::core::Deinitialize()

UpdatePersistency()

OpenXXX()

Check version and replace failing persistent by backup()

Normal()

FG = Verify()

:Failed

SIGTERM()

<span id="page-126-0"></span>**10.6 Failing rollback**

UCM master *(from Actors)*

*(from Actors)*

Activating Ready

Driver Interface *(from Actors)*

Activate()

:Activate Success

Idle

Rollback\_Failed

CampaignState = kRollingBackFailed()

Call for help to fix failed SWCL()

CampaignState = kRollingBackFailed()

Rollback()

Set vehicle in degraded state()

Inform failure to driver()

CurrentStatus = kRollingBackFailed()

Finish()

CurrentStatus = kIdle()

CurrentStatus = kRolledBack()

Idle

**Figure 10.6: Sequence diagram showing a rollback failing**

127 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

RolledBack

success()

VerifyUpdate(vector<FunctionGroup>)

ReparseManifest()

CleaningUp

StopUpdateSession()

RollingBack

PrepareRollBack(vector<FunctionGroup>)

ResetMachine()

kRollingBackFailed

Failing()

VerifyUpdate(vector<FunctionGroup>)

ResetMachine()

**loop for each SoftwareCluster**

Reparse Manifest()

Symlinks or A/B switch()

Raise DTC()

**loop for each SoftwareCluster**

**alt** [Reset] [NoReset] **loop for each SoftwareCluster**

**alt Machine Reset** [Reset] [No Reset]

**loop for each SoftwareCluster**

RollingBack

:Failed

PrepareRollBack(vector<FunctionGroup>)

VerifyUpdate(vector<FunctionGroup>)

Activating

:ReadyForUpdate

StartUpdateSession()

DependencyCheck()

Vehicle State Manager EM Persistency

PrepareUpdate(vector<FunctionGroup>)

SM *(from Actors)*

UCM sub 1 *(from Actors)*

**loop for each SoftwareCluster**

**loop for each SoftwareCluster**

Reparse Manifests()

Symlinks or A/B switch()

**alt Machine Reset** [Reset] [No Reset]

Verifying

ResetMachine()

:Prepared

Management

AUTOSAR AP R22-11

Data backup()

Install and/or update persistent data()

Close storages & Free resources()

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

<span id="page-127-0"></span>**10.7 UCM Master simplified vehicle update**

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

**Figure 10.7: Sequence diagram showing vehicle update**

128 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

DriverApproval(Approval, SafetyStates)

:ApprovalRequired

:SafetyConditions

:TransferState=UPDATING

:TransferState = IDLE

GetCampaignHistory()

Driver Interface *(from Actors)*

OTA Client *(from Actors)* CampaignState = IDLE

Management

AUTOSAR AP R22-11

UCM sub 1 *(from Actors)*

<span id="page-128-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

<span id="page-128-1"></span>*Class* **ArtifactChecksum**

*Aggregated by* [SoftwareCluster](#page-131-0)[.artifactChecksum](#page-131-4)

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

> [CryptoService](#page-128-2) [Certificate](#page-128-2)

algorithmFamily CryptoCertificate

maximum Length

nextHigher Certificate

serverName Identification *Element*, *[Referrable](#page-130-1)*

AlgorithmFamilyEnum

*Attribute Type Mult. Kind Note*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class represents the ability to model a cryptographic certificate. **Tags:**atp.recommendedPackage=CryptoServiceCertificates

*Base ARObject*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *[Referrable](#page-130-1)*

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class provides the ability to associate a checksum with a given artifact identified by its URI.

checksumValue String 0..1 attr This attributes carries the serialized checksum of the

uri UriString 0..1 attr This attribute represents the URI of the artifact on which

<span id="page-128-2"></span>**Table A.1: ArtifactChecksum**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *Packageable*

PositiveInteger 0..1 attr This attribute represents the ability to define the

**Table A.2: CryptoServiceCertificate**

129 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

certificate chain.

using a different certificate.

String 0..1 attr Server Name Indication (SNI) is needed if the IP address

corresponding artifact.

the checksum shall be computed. **Stereotypes:** atpIdentityContributor

0..1 attr This attribute represents a description of the family of

0..1 attr This attribute can be used to provide information about the format used to create the certificate

0..1 ref The reference identifies the next higher certificate in the

the certificate identified by the SNI.

maximum length of the certificate in bytes.

crypto algorithm used to generate public key and signature of the cryptographic certificate.

hosts multiple servers (on the same port), each of them

If the client sends the SNI to the Server in the client hello, the server looks the SNI up in its certificate list and uses

Management

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-130-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

130 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

<span id="page-129-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, [ArtifactChecksum,](#page-128-1) ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2 EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeup SleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeature Relation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, I SignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticast Group, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, [UcmRetryStrategy,](#page-134-2) Ucm Step, VariableAccess, VariationPointProxy, [VehicleRolloutStep,](#page-135-2) ViewMap, VlanConfig, WaitPoint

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

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-130-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-130-1"></span>**Table A.3: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

131 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Referrable* (abstract)

*Base ARObject*

Management

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

contained in the enclosing SoftwareCluster.

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

**Tags:**atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=conflictsTo

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=containedARElement

considered in the context of a SoftwareCluster.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-131-0"></span>**Table A.4: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

<span id="page-131-4"></span>[ArtifactChecksum](#page-128-1) \* aggr This aggregation carries the checksums for artifacts

ARElement \* ref This reference represents the collection of model

5

132 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

FibexElement \* ref This allows for referencing FibexElements that need to be

Checksum.uri

allowed to use it

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-131-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Class Referrable* (abstract)

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

*Element*, *[Referrable](#page-130-1)*

<span id="page-131-2"></span>ModeDeclarationGroup

DependencyFormula

Prototype

<span id="page-131-3"></span>conflictsTo SoftwareCluster

*Attribute Type Mult. Kind Note*

shortName Fragment

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:**atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

Management

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=dependsOn

0..1 ref This reference identifies the applicable SoftwareCluster

0..1 attr This attribute controls the behavior of the SoftwareCluster

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:**atp.Splitkey=moduleInstantiation

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

<span id="page-132-3"></span>information for the enclosing SoftwareCluster.

the creation of multiple paragraphs of test.

**Tags:**atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

DiagnosticProps for the enclosing SoftwareCluster. Note that all SoftwareClusters that share the same DiagnosticContributionSet via the reference diagnostic Extract shall also share the same SoftwareCluster

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

4

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

**Table A.5: SoftwareCluster**

*Note* This enumeration defines possible approaches for the installation behavior of a SoftwareCluster.

5

133 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

Process \* ref This reference represent the processes contained in the

Cluster.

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

dependsOn SoftwareCluster

UploadablePackage

<span id="page-132-2"></span>DependencyFormula

SoftwareCluster DiagnosticDeployment

[SoftwareCluster](#page-132-3) [InstallationBehavior](#page-132-3)

AdaptiveModule Instantiation

[CryptoService](#page-128-2) [Certificate](#page-128-2)

*Enumeration* **SoftwareClusterInstallationBehaviorEnum**

*Aggregated by* [SoftwareCluster.](#page-131-0)[installationBehavior](#page-132-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

<span id="page-132-1"></span>version [StrongRevisionLabel](#page-134-0) [String](#page-134-0)

Props

[Enum](#page-132-3)

Element

contained Package Element

contained Process

diagnostic Deployment Props

<span id="page-132-0"></span>installation Behavior

module Instantiation

vendor Signature Management

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take.

the packager generating the SoftwarePackage.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

0..1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

has to be available on the target.

0..1 attr This attribute governs the action to be taken after the

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

packager's signature.

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

softwareCluster [SoftwareCluster](#page-131-0) 0..1 ref This reference identifies the SoftwareCluster that belongs

**Table A.7: SoftwarePackage**

134 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

4

canBeRemoved The enclosing SoftwareCluster can be removed from the target Machine or updated with a newer

cannotBeRemoved The enclosing SoftwareCluster cannot be removed from the target Machine. It can only be updated

<span id="page-133-1"></span>**Table A.6: SoftwareClusterInstallationBehaviorEnum**

*Enumeration* **SoftwareClusterInstallationBehaviorEnum**

with a newer version.

*Element*, *[Referrable](#page-130-1)*

ActivationActionEnum

[StrongRevisionLabel](#page-134-0)

[CryptoService](#page-128-2) [Certificate](#page-128-2)

*Attribute Type Mult. Kind Note*

<span id="page-133-0"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:**atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *Packageable*

version.

*Literal Description*

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

activationAction SoftwarePackage

compressed Software PackageSize

<span id="page-133-3"></span>deltaPackage Applicable Version

estimated DurationOf Operation

<span id="page-133-2"></span>minimum SupportedUcm Version

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

actionType SoftwarePackageAction TypeEnum

[String](#page-134-0)

Management

*Primitive* **StrongRevisionLabelString**

**Tags:**

<span id="page-134-5"></span>version [StrongRevisionLabel](#page-134-0) [String](#page-134-0)

*Class* **UcmRetryStrategy**

<span id="page-134-3"></span>maximum NumberOf Retries

<span id="page-134-4"></span>retryInterval Time

Implementation.

verifyUpdate

xml.xsd.type=string

*Class UcmModuleInstantiation* (abstract)

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm *Note* This meta-class represents the ability to define the deployment of a UCM instantiation.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Base ARObject*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *[Referrable](#page-130-1)*

*Attribute Type Mult. Kind Note*

*Note* This meta-class describes the configuration of the retry strategy for a sub-class of UcmModule

*Aggregated by* UcmMasterModuleInstantiation.blockInconsistent, UcmMasterModuleInstantiation.serviceBusy, Ucm

**Table A.10: UcmRetryStrategy**

135 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

MasterModuleInstantiation.updateSessionRejected, UcmSubordinateModuleInstantiation.prepare Rollback, UcmSubordinateModuleInstantiation.prepareUpdate, UcmSubordinateModuleInstantiation.

PositiveInteger 0..1 attr This attribute defines the maximum number of time the

TimeValue 0..1 attr This attribute defines the time (in seconds) between two retry attempts.

*Subclasses* UcmMasterModuleInstantiation, UcmSubordinateModuleInstantiation

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-130-1)*

identifier String 0..1 attr This represents the identification of a UCM.

<span id="page-134-1"></span>maxBlockSize PositiveInteger 0..1 attr This attribute denotes the maximum block size (unit:

<span id="page-134-2"></span>**Table A.9: UcmModuleInstantiation**

bytes) used in the UCM implementation.

0..1 attr This attribute defines the software version of the UCM on

version of the UCM is utilized.

Note that the definition of the version is required if the ability of the SoftwarePackage to require a minimum

UCM module instantiation shall attempt a retry.

this platform.

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-134-6"></span>**Table A.8: StrongRevisionLabelString**

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-129-0)*,

<span id="page-134-0"></span>pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

Management

*Class* **UcmToTimeBaseResourceMapping**

*Aggregated by* ARPackage.element

*Class* **VehiclePackage**

*Aggregated by* ARPackage.element

*Class* **VehicleRolloutStep**

<span id="page-135-0"></span>timeBase Resource

driver Notification

estimated DurationOf Campaign

minimum SupportedUcm MasterVersion

packager Signature

rollout Qualification (ordered)

ucmMaster Fallback (ordered)

vehicle Description

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

**Tags:**atp.recommendedPackage=FCInteractions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Base ARObject*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *[Referrable](#page-130-1)*

**Tags:**atp.recommendedPackage=VehiclePackages

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-130-1)*

VehicleDriver Notification

[CryptoService](#page-128-2) [Certificate](#page-128-2)

*Attribute Type Mult. Kind Note*

*Note* This meta-class maps the UCM Module Instantiation to the TimeSync Module Instantiation.

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

ucm [UcmModuleInstantiation](#page-134-6) 0..1 ref This reference identifies the relevant UcmModule

<span id="page-135-1"></span>**Table A.11: UcmToTimeBaseResourceMapping**

*Note* This meta-class represents the ability to define a vehicle package for executing an update campaign.

repository UriString 0..1 attr This attribute identifies the repository where the Vehicle

ucm UcmDescription \* aggr This aggregation represents the UcmDescriptions to be

<span id="page-135-2"></span>**Table A.12: VehiclePackage**

5

136 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Note* This meta-class represents the ability to define a rollout-condition for a vehicle update campaign.

<span id="page-135-4"></span>[VehicleRolloutStep](#page-135-2) \* aggr This represents the rollout qualification.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *Packageable*

*[Identifiable](#page-129-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-130-1)*, *UploadablePackageElement*

TimeBaseResource 0..1 ref This reference identifies the relevant TimeBaseResource.

Instantiation.

TimeValue 0..1 attr This attribute provides an estimation about how long the

<span id="page-135-3"></span>RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

UcmDescription \* ref This reference lists the fallback order of Ucms that can

Documentation 0..1 ref This reference identifies the vehicle description.

packager's signature.

Package is stored.

\* aggr This aggregation provides the ability to configure the necessary driver notifications.

the UCM Master for this VehiclePackage.

0..1 ref This reference identifies the certificate that represents the

considered in the context of the VehiclePackage.

take over the master role if the master goes down.

campaign based on the VehiclePackage is going to take.

Management

(e.g.: close the driver window) that need to be fulfilled

before the rollout step can proceed.

make up the rollout step.

4

<span id="page-136-0"></span>safetyCondition String \* attr This attribute represents a list of textual safety conditions

ucmProcessing UcmStep \* aggr This aggregation collects the UcmProcessingSteps that

**Table A.13: VehicleRolloutStep**

137 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

*Class* **VehicleRolloutStep**

*Aggregated by* [VehiclePackage.](#page-135-1)[rolloutQualification](#page-135-4)

*Attribute Type Mult. Kind Note*

Management

<span id="page-137-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

138 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-83-0) can also be used for interaction between Functional Clusters.

<span id="page-137-1"></span>**B.1 Overview**

provider.

<span id="page-137-2"></span>**B.2 Interfaces Tables**

<span id="page-137-3"></span>**B.2.1 UCM update notification**

might depend e.g. on the used Operating System.

Management

<span id="page-138-0"></span>**C Packages distribution within vehicle detailed**

UCM master *(from Actors)*

<span id="page-138-1"></span>**C.1 Collect information of present Software Clusters in vehicle**

From a regular basis, UCM master and [UCM](#page-9-2) can collect information of present [Soft](#page-9-8)[ware Clusters](#page-9-8) from the other [AUTOSAR Adaptive Platform](#page-9-1)s of the vehicle in order to be used later when communicating with [Backend](#page-9-22) and then determine if there

**Figure C.1: Collect information of Software Clusters present in vehicle from several**

In order to find out if there is a new update available from [Backend](#page-9-22) or the need to install or remove a [Software Cluster](#page-9-8), vehicle and [Backend](#page-9-22) have to share their current status and either [Backend](#page-9-22) or vehicle have to compute what [UCM Master](#page-9-12) actions are

[Backend](#page-9-22) will have the possibility to push a package into the vehicle when communi-

Communication trial between [Backend](#page-9-22) and UCM master can be done on driver's re-

139 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Adaptive platform A Adaptive platform B

:SwClusterInfoVector

GetSwClusterInfo()

**sequence examples**

are new actions (update, remove, install) required.

Diagnostic tool *(from Actors)*

**AUTOSAR Adaptive Platforms**

<span id="page-138-2"></span>**C.2 Action computation**

quest or from a scheduler.

cation is established, for instance for security purpose.

needed.

**sd** [UseCase] 1. Determine installed SWCL in vehicle [Determine installed SWCL in vehicle]

Management

AUTOSAR AP R22-11

UCM slave 1 *(from Actors)*

<span id="page-139-0"></span>**C.2.1 Pull package from Backend into vehicle**

**sd** [UseCase] 2.1 Pull package from backend [2.1 Pull package from backend]

OTA Client could regularly (scheduler or diag trigger) establish connection with backend and update whole vehicle installed SWCluters

Once connection is set with OTA Client, Backend is sending its inventory based on VIN already communicated by OTA client

transferExit(transferId)

:transferExitReturn

<span id="page-139-1"></span>**C.2.2 Push package from backend into vehicle**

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

Case where vehicle is computing the difference between [Software Cluster](#page-9-8)s ver-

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

Case where [Backend](#page-9-22) is computing the difference between [Software Cluster](#page-9-8)s ver-

140 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

sions that are present in vehicle and the ones available in [Backend](#page-9-22).

sions that are present in vehicle and the ones available in [Backend](#page-9-22).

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

141 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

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

Adaptive platform C Adpative platform B

UCM sub 2 *(from Actors)*

Counter argument for efficient resume

GetSwClusterDescription()

:SwDescV ectorType

Get Metadata from Vehicle Package Manifest()

GetSwClusterDescription()

:SwDescV ectorType

If upgrade, Check InstalledVersion < NewVersion

checkAvailableMemory()

PackageAuthentication(PackageSignature)

ConsistencyCheck(Checksum)

PackageAuthentication (PackageSignature)

CheckAvailableMemory()

CheckV ersion (V ersion, PreviousV ersion)

transferExitReturn()

TransferStart(SWCLPackageBSize)

:transferId2

transferData(transferId2, Block, BlockCounter)

transferData(transferId1, block, blockCounter)

:transferDataReturn

TransferStart(SWCLPackageASize)

:transferId1

WaitApproval()

:transferExitReturn

transferExit(transferId1)

:transferDataReturn

**Figure C.4: Stream packages blocks from backend into targeted UCM**

142 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

transferExit(TransferId2)

UCM sub 1 *(from Actors)*

V ehicle State Manager *(from Actors)*

TemporaryStoreV ehiclePackageManifest()

ManifestAuthentication(Signature)

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

<span id="page-141-0"></span>**C.3 Packages transfer from backend into targeted UCM**

**opt Vehicle Safety condition**

subcribe(SafetyConditions)

SafetyState(SafetyStatesVector)

**sd** [U seCase] 3 Distribute Software packages to UCM slaves [3 Distribute Software packages to UCM slaves]

Driver Interface *(from Actors)*

transferData(transferId, block, blockCounter)

:transferDataReturn

:transferExitReturn

transferExit(transferId)

:transferId

:TransferState = Transferring

TransferV ehiclePackage(Size)

:TransferState = IDLE

**opt Driver notification**

OTA Client *(from Actors)*

**loop transfer blocks**

**par Transfers**

**loop Streaming of package A**

**loop Streaming of package B**

**opt Progress check**

:TransferExitReturn

:transferDataReturn

:transferId2

:RequestedPackage == SWCLPackageBName

TransferStart(SWCLPackageBName)

:transferDataReturn

transferData(transferId2, Block, BlockCounter)

transferExit(transferId2)

:transferExitReturn

:TransferState=Updating

:CampaignState=Processing

transferExit(transferId1)

:Progress GetSwTransferProgress()

:SafetyState=True

TransferStart(SWCLPackageAN ame)

:transferId

transferData(transferId1, block, BlockCounter)

:RequestedPackage == SWCLPackageAName

:CampaignState = SoftwarePackage\_Transferring DriverApproval(Approval, SafetyStates)

:SwDescV ectorType

GetSwPackageDescription()

:SwDescV ectorType

subscribe(SafetyConditions) :ApprovalRequired==True

:CampaignState = V ehiclePackage\_Transferring

:CampaignState = V ehiclePackage\_Transferring

GetSwClusterDescription()

Adaptive Platform A U CM master *(from Actors)*

:CampaignState=V ehiclePackage\_Transferring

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

<span id="page-142-0"></span>**C.4 Package processing**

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

143 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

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

<span id="page-143-0"></span>**C.5 Package activation**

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

144 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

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

145 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Finish()

:CurrentStatus = kRolledBack

:CurrentStatus = kVerifying

<span id="page-144-0"></span>**C.6 Package rollback**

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

<span id="page-145-0"></span>**C.7 Campaign reporting sd** [UseCase] 6 Campaign reporting [6 Campaign reporting]

> Driver Interface *(from Actors)*

**opt Optional Action**

getCampaignHistory(timeFrom, timeTo)

:CampaignHistoryType

:CampaignHistoryType

**Figure C.8: Campaign reporting to backend**

146 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

GetCampaignHistory(timeForm, timeTo)

OTA Client *(from Actors)* Management

UCM sub 2 *(from Actors)*

<span id="page-146-0"></span>**D Security Analysis of Installation and Update**

the selected topics:

channel.

be installed.

<span id="page-146-2"></span>**D.2 Securing Calls to UCM**

tion, is additionally required.

<span id="page-146-1"></span>**D.1 Securing Software Package**

Package after the authentication is done at TransferExit.

This chapter presents a summary for the security analysis of the UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice on

UCM is responsible for applying changes of the platform and applications contained in the Software Packages it receives. Therefore, integrity and authenticity of Software Packages are critical to protect system integrity. It shall be ensured that the Software Packages are neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that Software Package resides in UCM before being activated shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Software

Information disclosure is another security threat category that might be applicable to Software Packages. Packages that contain sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and authenticity when being persisted or transmitted over a communication

Another aspect of protecting Software Update Packages is their freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Update Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can

UCM provides a very critical functionality in the platform that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to UCM, meaning only legitimate callers should be allowed to reach the UCM service interface. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the UCM interface shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of communica-

147 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

Moreover, some API methods of the UCM interface returns sensitive information about the platform. This subset (GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwPackages) shall be protected against information disclosure and should only be

A similar reasoning is applicable for securing the communication between UCM Master and its clients. Regarding protection against information disclosure, GetSwClusterInfo, SwPackageInventory and GetHistory for UCM Master shall only be called over confi-

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to UCM. The attack could block the calls to or the response from UCM. In both cases the caller of the service may assume that UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both UCM and the UCM Client consider reporting security events when same calls repeatedly received at UCM or calls repeatedly fail at the caller side. This information could potentially be picked up by Intrusion Detection Systems or Anomaly

According to the current specification, the available resources for transferring a Software Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. This scenario is also applicable to UCM Master when receiving data from its client. A similar case is possible for processing of Software Package, as the resources are only checked at the beginning but not reserved. In this regard, a solution could be to reserve the necessary resources for the Software Package transfer or processing from the beginning to prevent attacks aiming

At the same time, reserving the resources might provide opportunity to the attacker in other scenarios. The specification allows transferring multiple Software Packages in parallel. Consequently, a misbehaving or compromised client can open unlimited number of transfer sessions causing UCM to run out of resources. To cope with this

The AUTOSAR specification does not enforce any expiry time for the established transfer sessions. As a result, the resources that are hold by an ongoing session will not

148 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

scenario, a threshold for the number of parallel transfer sessions can be defined.

reachable over a channel that provides confidentiality.

<span id="page-147-0"></span>**D.3 Suppressing Call to UCM**

dential channels.

Detection Systems.

at such scenarios.

<span id="page-147-2"></span>**D.5 Zombie Sessions**

<span id="page-147-1"></span>**D.4 Resource Starvation**

Management

be released no matter how long time it takes. At the same time, in certain cases it may take a long time for larger software packages to be transferred to UCM or UCM Master, especially when they are received from external sources with weak connectivity on-the-fly. However, a timeout may be considered for such a transfer to prevent attackers from mounting denial of service attacks by long term allocation of resources.

149 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-149-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R19-11.**

<span id="page-149-2"></span>**E.1.1 Added Traceables in R19-11**

[SWS\_UCM\_00009] [UCM](#page-9-2) exposing its identifier

[\[SWS\\_UCM\\_00163\]](#page-55-5) Action in Cleaning-up state

[\[SWS\\_UCM\\_00166\]](#page-41-7) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-41-6) Cancelling streamed packages

[\[SWS\\_UCM\\_00165\]](#page-41-2) Processing from stream

[SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing [\[SWS\\_UCM\\_00173\]](#page-86-5) UCMIdentifierType table [SWS\_UCM\_00174] SwNameVectorType table

[\[SWS\\_UCM\\_00210\]](#page-75-1)

[\[SWS\\_UCM\\_00175\]](#page-87-3) StrongRevisionLabelString table [\[SWS\\_UCM\\_00176\]](#page-87-4) SwNameVersionType table

[\[SWS\\_UCM\\_00177\]](#page-87-5) SwNameVersionVectorType table

[\[SWS\\_UCM\\_00179\]](#page-118-1) RequiredPort VehicleStateManager [\[SWS\\_UCM\\_00180\]](#page-114-2) RequiredPort VehicleDriverApplication

ing state

[\[SWS\\_UCM\\_00178\]](#page-107-1) ProvidedPort VehiclePackageManagement

[\[SWS\\_UCM\\_00181\]](#page-107-0) ProvidedInterface VehiclePackageManagement [\[SWS\\_UCM\\_00182\]](#page-114-1) RequiredInterface VehicleDriverApplication [\[SWS\\_UCM\\_00183\]](#page-118-0) RequiredInterface VehicleStateManager

Transferring of software packages on kProcessApproving or kProcess-

5

150 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00164\]](#page-55-6) Cleaning up of Software Packages

[\[SWS\\_UCM\\_00168\]](#page-41-8) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-41-9) Finishing transfer while processing from stream

[SWS\_UCM\_00105] UCM confidential information handling

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-149-1"></span>**E.1 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00161\]](#page-44-2) Check Software Package version compatibility against [UCM](#page-9-2) version

[\[SWS\\_UCM\\_00162\]](#page-55-4) Entering the Cleaning-up state after a RevertProcessedSwPackages call

Management

4

[SWS\_UCM\_01007] Start transfer of a [Vehicle Package](#page-10-0) or [Software Package](#page-9-6)to [UCM Mas-](#page-9-12)

[SWS\_UCM\_01001] [UCM Master](#page-9-12) processes [Vehicle Package](#page-10-0) [SWS\_UCM\_01002] [UCM Master](#page-9-12) shall provide UCM services [\[SWS\\_UCM\\_01003\]](#page-61-1) [UCM Master](#page-9-12) checks states of [UCM](#page-9-2) subordinates

[\[SWS\\_UCM\\_01005\]](#page-62-4) [UCM Master](#page-9-12) is discovering [UCM](#page-9-2)s in vehicle [SWS\_UCM\_01006] [Vehicle Package](#page-10-0) transfer to [UCM Master](#page-9-12)

[\[SWS\\_UCM\\_01105\]](#page-66-4) Interaction of [UCM Master](#page-9-12) with Vehicle Driver

[SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

State Manager [SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

[SWS\_UCM\_01113] Switching vehicle into update mode

[SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain

[\[SWS\\_UCM\\_01201\]](#page-74-2) Sequential orchestration of campaigns

[\[SWS\\_UCM\\_01205\]](#page-60-3) [UCM Master](#page-9-12) internal state persistency [SWS\_UCM\_01206] Trigger on kTransferApproving state

[SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[\[SWS\\_UCM\\_01207\]](#page-75-3) Trigger on kTransferring state [SWS\_UCM\_01208] Trigger on kProcessApproving state

[\[SWS\\_UCM\\_01209\]](#page-75-4) Trigger on kProcessing state

[\[SWS\\_UCM\\_01212\]](#page-75-5) Trigger on kActivating state

[\[SWS\\_UCM\\_01114\]](#page-98-3) SafetyPolicyType table

[\[SWS\\_UCM\\_01177\]](#page-97-2) CampaignStateType table

[\[SWS\\_UCM\\_01203\]](#page-74-0) CampaignState field

[\[SWS\\_UCM\\_01204\]](#page-75-2) Initial state

[ter](#page-9-12)

[SWS\_UCM\_01004] Only one [UCM Master](#page-9-12) shall be active per network domain

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-10-0) to [UCM Master](#page-9-12) [SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-10-0) to [UCM Master](#page-9-12) [SWS\_UCM\_01010] Delete a [Vehicle Package](#page-10-0) transferred to [UCM Master](#page-9-12)

[\[SWS\\_UCM\\_01101\]](#page-65-1) Provide information of installed [Software Clusters](#page-9-8) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-9-8) in [Backend](#page-9-22) [\[SWS\\_UCM\\_01103\]](#page-65-2) Inform [Backend](#page-9-22) of needed [Software Clusters](#page-9-8) for an update

[SWS\_UCM\_01107] [UCM Master](#page-9-12) provides progress information to Vehicle Driver

[\[SWS\\_UCM\\_01109\]](#page-67-6) Vehicle State Manager shall provide to [UCM Master](#page-9-12) a safety state

[SWS\_UCM\_01110] [UCM Master](#page-9-12) shall be able to set the safety policy to be computed by Vehicle

5

151 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

**Number Heading**

Management

4

[\[SWS\\_UCM\\_01220\]](#page-76-3) Transition from kIdle state to kVehiclePackageTransferring state [\[SWS\\_UCM\\_01221\]](#page-76-4) Transition from kVehiclePackageTransferring state to kIdle state

[SWS\_UCM\_01223] Transition from kVehiclePackageTransferring state to kTransferAp-

[SWS\_UCM\_01224] Transition from kTransferApproving state to kTransferring state

[SWS\_UCM\_01226] Transition from kTransferring state to kTransferApproving state

[SWS\_UCM\_01230] Transition from kTransferring state to kProcessApproving state [SWS\_UCM\_01231] Transition from kProcessApproving state to kProcessing state

[SWS\_UCM\_01233] Transition from kProcessing state to kProcessApproving state

[SWS\_UCM\_01235] Transition from kProcessing state to kActivateApproving state

[SWS\_UCM\_01237] Transition from kActivateApproving state to kActivating state

5

152 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[\[SWS\\_UCM\\_01228\]](#page-76-7) Transition from kTransferring state to kProcessing state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[\[SWS\\_UCM\\_01234\]](#page-77-1) Transition from kProcessing state to kActivating state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state [\[SWS\\_UCM\\_01239\]](#page-77-3) Transition from kActivating state to kRollingBack state [\[SWS\\_UCM\\_01240\]](#page-77-4) Transition from kActivating state to kVehicleChecking state [\[SWS\\_UCM\\_01241\]](#page-77-5) Transition from kVehicleChecking state to kRollingBack state

[\[SWS\\_UCM\\_01242\]](#page-78-2) Transition from kVehicleChecking state to kIdle state [\[SWS\\_UCM\\_01243\]](#page-78-3) Transition from kRollingBack state to kIdle state [\[SWS\\_UCM\\_01244\]](#page-78-4) Cancellation of an update campaign shall be possible

[SWS\_UCM\_01245] Cancellation during activation shall be possible [\[SWS\\_UCM\\_01246\]](#page-78-5) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01247\]](#page-79-2) Method to read History Report [\[SWS\\_UCM\\_01248\]](#page-79-3) Content of History Report

[\[SWS\\_UCM\\_01301\]](#page-81-2) [Vehicle Package](#page-10-0) authentication

[\[SWS\\_UCM\\_01302\]](#page-81-3) [Vehicle Package](#page-10-0) authentication failure

[\[SWS\\_UCM\\_01236\]](#page-77-2) Transition from kProcessing state to kIdle state

[\[SWS\\_UCM\\_01227\]](#page-76-6) Transition from kTransferring state to kIdle state

Transition from kVehiclePackageTransferring state to kTransfer-

**Number Heading**

[\[SWS\\_UCM\\_01222\]](#page-76-5)

[\[SWS\\_UCM\\_01214\]](#page-75-6) Final action on kVehicleChecking state

[\[SWS\\_UCM\\_01218\]](#page-76-1) Transition from kIdle state to kSyncing state [\[SWS\\_UCM\\_01219\]](#page-76-2) Transition from kSyncing state to kIdle state

[\[SWS\\_UCM\\_01215\]](#page-75-7) Trigger on kRollingBack state [\[SWS\\_UCM\\_01216\]](#page-75-8) Final action on kRollingBack state [\[SWS\\_UCM\\_01217\]](#page-75-9) Monitoring of UCM subordinates

ring state

proving state

[\[SWS\\_UCM\\_01229\]](#page-77-0) SafetyPolicy while processing stream

Management

4

**Table E.1: Added Traceables in R19-11**

[\[SWS\\_UCM\\_01303\]](#page-81-0) Dependencies between [Software Packages](#page-9-6)

[SWS\_UCM\_01304] Confidential information protection

[\[SWS\\_UCM\\_00003\]](#page-42-4) Cancelling the package processing

[\[SWS\\_UCM\\_00018\]](#page-42-5) Providing Progress Information

[\[SWS\\_UCM\\_00111\]](#page-55-0) Entering the Rolled-back state [\[SWS\\_UCM\\_00112\]](#page-32-0) [Software Cluster](#page-9-8) and version

[\[SWS\\_UCM\\_00027\]](#page-47-1) Delta Package activation [\[SWS\\_UCM\\_00071\]](#page-86-3) SwNameType table

[\[SWS\\_UCM\\_00017\]](#page-44-0) Sequential [Software Package](#page-9-6) Processing

[\[SWS\\_UCM\\_00081\]](#page-52-1) Processing state of Package Management

[\[SWS\\_UCM\\_00104\]](#page-45-2) Consistency Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-32-1) [Software Cluster](#page-9-8) and version error

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-55-1) Entering the RollingBack state after a Rollback call

[\[SWS\\_UCM\\_00146\]](#page-55-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00149\]](#page-52-2) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00103\]](#page-58-5) Update to older [Software Cluster](#page-9-8) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-52-3) Entering the Ready state of Package Management after a Cancel call [\[SWS\\_UCM\\_00155\]](#page-55-3) Entering the RollingBack state after a failure in the Verifying state

**Table E.2: Changed Traceables in R19-11**

**Table E.3: Deleted Traceables in R19-11**

153 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

<span id="page-152-0"></span>**E.1.2 Changed Traceables in R19-11**

**Number Heading**

[SWS\_UCM\_00102] Update state

<span id="page-152-1"></span>**E.1.3 Deleted Traceables in R19-11**

[SWS\_UCM\_00012] Log message retrieving [SWS\_UCM\_00114] ActivateOptionType table

**Number Heading**

[SWS\_UCM\_00144] Log error

[\[SWS\\_UCM\\_CON-](#page-32-2)[STR\\_00001\]](#page-32-2)

Management

<span id="page-153-0"></span>**E.1.4 Added Constraints in R19-11**

<span id="page-153-1"></span>**E.1.5 Changed Constraints in R19-11**

<span id="page-153-2"></span>**E.1.6 Deleted Constraints in R19-11**

<span id="page-153-4"></span>**E.2.1 Added Traceables in R20-11**

[\[SWS\\_UCM\\_00200\]](#page-42-3) Failing authentication

[SWS\_UCM\_00201] Delta Package dependency error [\[SWS\\_UCM\\_00202\]](#page-58-2) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-38-6) [TransferData](#page-104-1) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-38-4) [TransferData](#page-104-1) IncorrectBlock [\[SWS\\_UCM\\_00205\]](#page-38-5) [TransferData](#page-104-1) IncorrectSize

**Number Heading**

[\[SWS\\_UCM\\_00186\]](#page-89-3) [\[SWS\\_UCM\\_00187\]](#page-90-3)

<span id="page-153-3"></span>**E.2 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00190\]](#page-58-4) Reinstallation of older [Software Cluster](#page-9-8) version than previously removed

[\[SWS\\_UCM\\_00192\]](#page-27-4) [Software Cluster](#page-9-8) life-cycle state transition from kAdded to kPresent [\[SWS\\_UCM\\_00193\]](#page-27-5) [Software Cluster](#page-9-8) life-cycle state transition from kUpdated to kPresent [\[SWS\\_UCM\\_00194\]](#page-28-1) [Software Cluster](#page-9-8) life-cycle state transition from kRemoved to kPresent

5

154 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**according to AUTOSAR Release R20-11.**

[\[SWS\\_UCM\\_00184\]](#page-33-3) Persistent data clean-up after Software Cluster removal [\[SWS\\_UCM\\_00185\]](#page-57-3) Provide Software Cluster general information

[\[SWS\\_UCM\\_00191\]](#page-27-3) [Software Cluster](#page-9-8) life-cycle state kAdded

[\[SWS\\_UCM\\_00195\]](#page-27-6) [Software Cluster](#page-9-8) life-cycle state kUpdated [\[SWS\\_UCM\\_00196\]](#page-28-2) [Software Cluster](#page-9-8) life-cycle state kRemoved

[\[SWS\\_UCM\\_00197\]](#page-28-3) End of [Software Cluster](#page-9-8) life-cycle state from state kAdded [\[SWS\\_UCM\\_00198\]](#page-28-4) End of [Software Cluster](#page-9-8) life-cycle state from state kRemoved

[\[SWS\\_UCM\\_00199\]](#page-28-5) Reporting of [Software Cluster](#page-9-8) reaching end of life-cycle

none

none

none

Management

4

**Number Heading**

[\[SWS\\_UCM\\_00206\]](#page-38-1) [TransferData](#page-104-1) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-38-0) [TransferData](#page-104-1) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-38-7) [TransferData](#page-104-1) OperationNotPermitted [SWS\_UCM\_00209] [TransferData](#page-104-1) PackageInconsistent [SWS\_UCM\_00211] [TransferData](#page-104-1) TransferInterrupted [\[SWS\\_UCM\\_00212\]](#page-40-4) [TransferExit](#page-105-0) InvalidTransferId

[\[SWS\\_UCM\\_00213\]](#page-40-1) [TransferExit](#page-105-0) InvalidPackageManifest [\[SWS\\_UCM\\_00214\]](#page-41-4) [DeleteTransfer](#page-100-3) InvalidTransferId

[\[SWS\\_UCM\\_00215\]](#page-41-5) [DeleteTransfer](#page-100-3) OperationNotPermitted

[\[SWS\\_UCM\\_00217\]](#page-45-4) [ProcessSwPackage](#page-103-0) InsufficientMemory [\[SWS\\_UCM\\_00218\]](#page-44-6) [ProcessSwPackage](#page-103-0) InvalidTransferId

[\[SWS\\_UCM\\_00219\]](#page-44-5) [ProcessSwPackage](#page-103-0) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-46-8) [GetSwProcessProgress](#page-103-2) InvalidTransferId [SWS\_UCM\_00230] [ProcessSwPackage](#page-103-0) AuthenticationFailed [\[SWS\\_UCM\\_00231\]](#page-45-1) [ProcessSwPackage](#page-103-0) IncompatibleDelta

[\[SWS\\_UCM\\_00236\]](#page-46-5) [RevertProcessedSwPackages](#page-104-0) NotAbleToRevertPackages [\[SWS\\_UCM\\_00237\]](#page-46-6) [RevertProcessedSwPackages](#page-104-0) OperationNotPermitted

5

155 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00216\]](#page-37-4) Validity of TransferId

[SWS\_UCM\_00232] [ProcessSwPackage](#page-103-0)

[\[SWS\\_UCM\\_00235\]](#page-46-4) [Cancel](#page-100-4) InvalidTransferId

[SWS\_UCM\_00233] [Cancel](#page-100-4) Operation CancelFailed [\[SWS\\_UCM\\_00234\]](#page-46-3) [Cancel](#page-100-4) OperationNotPermitted

[SWS\_UCM\_00238] [Rollback](#page-104-3) NotAbleToRollback [\[SWS\\_UCM\\_00239\]](#page-50-4) [Rollback](#page-104-3) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-51-2) [Finish](#page-101-0) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-48-2) [Activate](#page-100-2) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-49-1) [Activate](#page-100-2) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-38-2) Too big block size received by UCM

[\[SWS\\_UCM\\_00245\]](#page-30-1) Software Cluster category

[\[SWS\\_UCM\\_00257\]](#page-34-1) Update session

[\[SWS\\_UCM\\_00258\]](#page-34-2) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-51-4) Ending the update session

[\[SWS\\_UCM\\_00251\]](#page-94-4) [\[SWS\\_UCM\\_00252\]](#page-94-5) [\[SWS\\_UCM\\_00253\]](#page-95-3) [\[SWS\\_UCM\\_00254\]](#page-96-2) [\[SWS\\_UCM\\_00255\]](#page-96-3) [\[SWS\\_UCM\\_00256\]](#page-95-4)

[SWS\_UCM\_00250] [TransferData](#page-104-1) AuthenticationFailed

Management

4

[\[SWS\\_UCM\\_00261\]](#page-53-7) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

[\[SWS\\_UCM\\_00260\]](#page-53-1) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[SWS\_UCM\_01012] [TransferVehiclePackage](#page-113-0) InsufficientComputationPower

[\[SWS\\_UCM\\_01011\]](#page-62-2) [TransferVehiclePackage](#page-113-0) InsufficientMemory

[\[SWS\\_UCM\\_01013\]](#page-63-2) Too big block size received by [UCM Master](#page-9-12)

[\[SWS\\_UCM\\_01118\]](#page-66-5) UCM Master waiting for vehicle driver approval [\[SWS\\_UCM\\_01119\]](#page-65-3) Report information of [Software Packages](#page-9-6)

[\[SWS\\_UCM\\_01120\]](#page-66-0) Provide [Software Packages](#page-9-6) general information

[\[SWS\\_UCM\\_01124\]](#page-69-5) Supported protocols by [D-PDU API](#page-9-24) implementation

[\[SWS\\_UCM\\_01129\]](#page-70-6) SAE J2534-1 and RP 1210a compatibility

[\[SWS\\_UCM\\_01133\]](#page-71-2) PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK) [\[SWS\\_UCM\\_01134\]](#page-71-3) Not used [D-PDU API](#page-9-24) function return codes

[\[SWS\\_UCM\\_01266\]](#page-79-4) Subordinate Not Available On The Network [\[SWS\\_UCM\\_01267\]](#page-79-5) Vehicle State Manager Communication Error [\[SWS\\_UCM\\_01268\]](#page-79-6) Vehicle Driver Interface Communication Error

[\[SWS\\_UCM\\_01269\]](#page-79-7) Campaign cancellation history

[\[SWS\\_UCM\\_01270\]](#page-78-6) New campaign disabling [\[SWS\\_UCM\\_01271\]](#page-78-7) New campaign enabling

[\[SWS\\_UCM\\_01121\]](#page-69-2) Adaptive Platform interface provided for Flashing Adapter [\[SWS\\_UCM\\_01122\]](#page-69-3) Supported physical layers by [D-PDU API](#page-9-24) implementation [\[SWS\\_UCM\\_01123\]](#page-69-4) Supported application layers by [D-PDU API](#page-9-24) implementation

[\[SWS\\_UCM\\_01125\]](#page-70-2) Separation of [D-PDU API](#page-9-24)-Software with the [MVCI](#page-9-25) protocol module firmware

5

156 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_ CLEAR\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_STOP\_MSG\_FILTER)

**Number Heading**

[\[SWS\\_UCM\\_00262\]](#page-53-8) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-54-2) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-55-7) Update verification rejected

[\[SWS\\_UCM\\_01014\]](#page-63-6) Packages transferring sequence [\[SWS\\_UCM\\_01015\]](#page-63-3) Invalid Vehicle Package manifest

[\[SWS\\_UCM\\_01117\]](#page-66-2) UCM Master SafetyState field

[\[SWS\\_UCM\\_01016\]](#page-63-4) Invalid Package Manifest [\[SWS\\_UCM\\_01017\]](#page-63-5) RequestedPackage field

[\[SWS\\_UCM\\_01126\]](#page-70-3) Root description file ([RDF](#page-9-27)) [\[SWS\\_UCM\\_01127\]](#page-70-4) Module Description File ([MDF](#page-9-28)) [\[SWS\\_UCM\\_01128\]](#page-70-5) Symbolic names and IDs

[\[SWS\\_UCM\\_01130\]](#page-70-7) ComPrimitives in RawMode [\[SWS\\_UCM\\_01131\]](#page-71-0) PDUIoCtl(PDU\_IOCTL\_RESET)

[\[SWS\\_UCM\\_01265\]](#page-74-1) TransferState field

[\[SWS\\_UCM\\_01132\]](#page-71-1)

[\[SWS\\_UCM\\_01178\]](#page-98-5)

Management

4

Unsupported safety policy by Vehicle driver interface

Unsupported safety policy by Vehicle State Manager

**Table E.4: Added Traceables in R20-11**

5

157 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

UCM confidential information handling

Exclusive use of Vehicle Driver Interface

Exclusive use of Vehicle State Manager

Switching vehicle into update mode

Flashing Adapter provided interface

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-58-3)[STR\\_00002\]](#page-58-3)

[\[SWS\\_UCM\\_CON-](#page-66-1)[STR\\_00003\]](#page-66-1)

[\[SWS\\_UCM\\_CON-](#page-66-3)[STR\\_00004\]](#page-66-3)

[\[SWS\\_UCM\\_CON-](#page-67-3)[STR\\_00005\]](#page-67-3)

[\[SWS\\_UCM\\_CON-](#page-68-1)[STR\\_00006\]](#page-68-1)

[\[SWS\\_UCM\\_CON-](#page-68-4)[STR\\_00007\]](#page-68-4)

[\[SWS\\_UCM\\_CON-](#page-68-5)[STR\\_00008\]](#page-68-5)

[\[SWS\\_UCM\\_CON-](#page-67-4)[STR\\_00009\]](#page-67-4)

[SWS\_UCM\_CON-

[\[SWS\\_UCM\\_CON-](#page-68-2)[STR\\_00011\]](#page-68-2)

[\[SWS\\_UCM\\_00031\]](#page-86-4) [\[SWS\\_UCM\\_00032\]](#page-88-5) [\[SWS\\_UCM\\_00038\]](#page-88-4) [\[SWS\\_UCM\\_00039\]](#page-88-3)

[\[SWS\\_UCM\\_01305\]](#page-81-1) [Vehicle Package](#page-10-0) format

[\[SWS\\_UCM\\_01306\]](#page-82-1) [TransferExit](#page-112-1) Invalid package manifest

Safety state change

Safety policy change

STR\_00010] UCM Client update sequence

<span id="page-156-0"></span>**E.2.2 Changed Traceables in R20-11**

[\[SWS\\_UCM\\_00026\]](#page-48-0) Dependency Check [\[SWS\\_UCM\\_00027\]](#page-47-1) Delta Package activation

[\[SWS\\_UCM\\_00018\]](#page-42-5) Providing Progress Information [\[SWS\\_UCM\\_00020\]](#page-51-3) Finishing the packages activation [\[SWS\\_UCM\\_00025\]](#page-47-3) Activation of [SoftwareCluster](#page-131-0)s

[SWS\_UCM\_00028] [Software Package](#page-9-6) Authentication

[\[SWS\\_UCM\\_00029\]](#page-44-3) Consistency Check of Manifest

**Number Heading**

Management

4

[\[SWS\\_UCM\\_00069\]](#page-36-0) Report information on [Software Packages](#page-9-6)

[\[SWS\\_UCM\\_00098\]](#page-39-1) [Software Package](#page-9-6) Authentication failure

[\[SWS\\_UCM\\_00088\]](#page-36-3) Preparation of data transfer [\[SWS\\_UCM\\_00092\]](#page-40-0) Software Package integrity

[\[SWS\\_UCM\\_00110\]](#page-49-3) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-55-0) Entering the kRolled-Back state [\[SWS\\_UCM\\_00112\]](#page-32-0) [Software Cluster](#page-9-8) and version

[\[SWS\\_UCM\\_00130\]](#page-32-1) [Software Cluster](#page-9-8) and version error

[\[SWS\\_UCM\\_00145\]](#page-36-4) Sequential order of data transfer

[\[SWS\\_UCM\\_00158\]](#page-56-5) Cleanup of interrupted actions

[\[SWS\\_UCM\\_00166\]](#page-41-7) Processing from stream state

[\[SWS\\_UCM\\_00165\]](#page-41-2) Processing from stream

[\[SWS\\_UCM\\_00148\]](#page-40-3) Transfer sequence order

[\[SWS\\_UCM\\_00107\]](#page-47-2) Activated state

[\[SWS\\_UCM\\_00115\]](#page-57-5) History

[\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00132\]](#page-92-3) [\[SWS\\_UCM\\_00133\]](#page-93-3) [\[SWS\\_UCM\\_00134\]](#page-93-4) [\[SWS\\_UCM\\_00135\]](#page-93-5) [\[SWS\\_UCM\\_00136\]](#page-119-5)

[\[SWS\\_UCM\\_00084\]](#page-53-4) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-54-0) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-55-1) Entering the kRolling-Back state after a Rollback call

[\[SWS\\_UCM\\_00137\]](#page-42-2) Processing several update [Software Packages](#page-9-6)

[\[SWS\\_UCM\\_00147\]](#page-56-3) Return to the Idle state from Cleaning-up state

[\[SWS\\_UCM\\_00149\]](#page-52-2) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-53-6) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-54-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00151\]](#page-52-3) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-55-3) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-55-4) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-104-0) call

5

158 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00044\]](#page-92-2)

[\[SWS\\_UCM\\_00071\]](#page-86-3) [\[SWS\\_UCM\\_00073\]](#page-99-4) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00078\]](#page-91-4) [\[SWS\\_UCM\\_00079\]](#page-91-5) Management

4

**Number Heading**

[\[SWS\\_UCM\\_00173\]](#page-86-5) [SWS\_UCM\_00174] [\[SWS\\_UCM\\_00175\]](#page-87-3) [\[SWS\\_UCM\\_00176\]](#page-87-4) [\[SWS\\_UCM\\_00177\]](#page-87-5) [\[SWS\\_UCM\\_00178\]](#page-107-1) [\[SWS\\_UCM\\_00179\]](#page-118-1) [\[SWS\\_UCM\\_00180\]](#page-114-2) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0)

[\[SWS\\_UCM\\_01114\]](#page-98-3) [\[SWS\\_UCM\\_01177\]](#page-97-2)

[\[SWS\\_UCM\\_01222\]](#page-76-5)

[\[SWS\\_UCM\\_01228\]](#page-76-7)

[\[SWS\\_UCM\\_00167\]](#page-41-6) Cancelling streamed packages

[\[SWS\\_UCM\\_00168\]](#page-41-8) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-41-9) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00210\]](#page-75-1) Transferring of software packages on kProcessing state

[SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-10-0) to [UCM Master](#page-9-12) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-9-6) to [UCM Master](#page-9-12)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-10-0) transferred to [UCM Master](#page-9-12)

[\[SWS\\_UCM\\_01101\]](#page-65-1) Provide information of installed [Software Clusters](#page-9-8) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-9-8) in [Backend](#page-9-22) [\[SWS\\_UCM\\_01103\]](#page-65-2) Inform [Backend](#page-9-22) of needed [Software Clusters](#page-9-8) for an update

[SWS\_UCM\_01107] [UCM Master](#page-9-12) provides progress information to Vehicle Driver

[\[SWS\\_UCM\\_01207\]](#page-75-3) Trigger on kSoftwarePackage\_Transferring state

warePackage\_Transferring state

[\[SWS\\_UCM\\_01221\]](#page-76-4) Transition from kVehiclePackageTransferring state to kIdle state

[\[SWS\\_UCM\\_01227\]](#page-76-6) Transition from kSoftwarePackage\_Transferring state to kIdle state

5

159 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Transition from kVehiclePackageTransferring state to kSoft-

Transition from kSoftwarePackage\_Transferring state to kProcess-

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-10-0) or [Software Package](#page-9-6) to [UCM Mas-](#page-9-12)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-10-0) or [Software Package](#page-9-6) to [UCM](#page-9-12)

[\[SWS\\_UCM\\_01003\]](#page-61-1) [UCM Master](#page-9-12) checks states of [UCM](#page-9-2) subordinates

[\[SWS\\_UCM\\_01105\]](#page-66-4) Interaction of [UCM Master](#page-9-12) with Vehicle Driver

[\[SWS\\_UCM\\_01109\]](#page-67-6) [UCM Master](#page-9-12) provides a safety policy interface

[ter](#page-9-12)

[Master](#page-9-12)

[SWS\_UCM\_01110] [UCM Master](#page-9-12) SafetyState method

ing state

[\[SWS\\_UCM\\_01203\]](#page-74-0) CampaignState field

Management

4

**Table E.5: Changed Traceables in R20-11**

[\[SWS\\_UCM\\_01234\]](#page-77-1) Transition from kProcessing state to kActivating state

[\[SWS\\_UCM\\_01239\]](#page-77-3) Transition from kActivating state to kCancelling state

[\[SWS\\_UCM\\_01240\]](#page-77-4) Transition from kActivating state to kVehicleChecking state

[\[SWS\\_UCM\\_01236\]](#page-77-2) Transition from kProcessing state to kIdle state

[\[SWS\\_UCM\\_01244\]](#page-78-4) Cancellation of an update campaign shall be possible

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[SWS\_UCM\_00141] [UCM](#page-9-2) insufficient memory for parallel data transfer [SWS\_UCM\_00142] Prevent software from blocking the Rollback operation

5

160 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01245] Cancellation during activation shall be possible [\[SWS\\_UCM\\_01246\]](#page-78-5) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01302\]](#page-81-3) [Vehicle Package](#page-10-0) authentication failure

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-32-2)[STR\\_00001\]](#page-32-2)

[\[SWS\\_UCM\\_01229\]](#page-77-0) SafetyPolicy while processing stream

[\[SWS\\_UCM\\_01247\]](#page-79-2) Method to read History Report

<span id="page-159-0"></span>**E.2.3 Deleted Traceables in R20-11**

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

[SWS\_UCM\_00156] Procurement of Checksum [SWS\_UCM\_00170] Log message retrieving

**Number Heading**

[SWS\_UCM\_01304] Confidential information protection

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

161 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00171] Log level changing

<span id="page-160-0"></span>**E.2.4 Added Constraints in R20-11**

<span id="page-160-1"></span>**E.2.5 Changed Constraints in R20-11**

none

none

[SWS\_UCM\_00172] Log messages removing

[SWS\_UCM\_01002] [UCM Master](#page-9-12) shall provide UCM services [SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

[SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

proving state

[SWS\_UCM\_01113] Switching vehicle into update mode [SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain [SWS\_UCM\_01206] Trigger on kTransferApproving state [SWS\_UCM\_01208] Trigger on kProcessApproving state [SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

Management

<span id="page-161-0"></span>**E.2.6 Deleted Constraints in R20-11**

<span id="page-161-2"></span>**E.3.1 Added Traceables in R21-11**

**Number Heading**

[\[SWS\\_UCM\\_00268\]](#page-90-4) [\[SWS\\_UCM\\_00269\]](#page-90-5)

[\[SWS\\_UCM\\_00273\]](#page-33-4)

[\[SWS\\_UCM\\_00286\]](#page-28-6)

[\[SWS\\_UCM\\_00287\]](#page-28-7)

[\[SWS\\_UCM\\_00288\]](#page-119-9)

<span id="page-161-1"></span>**E.3 Constraint and Specification Item History of this document**

Persistent data clean-up after Software Cluster update that removes a

**according to AUTOSAR Release R21-11.**

[\[SWS\\_UCM\\_00265\]](#page-53-2) state transition due to [ProcessSwPackage](#page-103-0) error [\[SWS\\_UCM\\_00266\]](#page-53-0) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00270\]](#page-56-6) UCM internal state persistency [\[SWS\\_UCM\\_00271\]](#page-57-7) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00278\]](#page-45-5) [Cancel](#page-100-4) error handling order

[\[SWS\\_UCM\\_00280\]](#page-49-4) [Activate](#page-100-2) VerificationFailed [\[SWS\\_UCM\\_00281\]](#page-48-3) [Activate](#page-100-2) error handling order [\[SWS\\_UCM\\_00282\]](#page-50-1) [Rollback](#page-104-3) error handling order

[\[SWS\\_UCM\\_00275\]](#page-37-3) [TransferData](#page-104-1) error handling order [\[SWS\\_UCM\\_00276\]](#page-39-2) [TransferExit](#page-105-0) error handling order [\[SWS\\_UCM\\_00277\]](#page-43-2) [ProcessSwPackage](#page-103-0) error handling order

[\[SWS\\_UCM\\_00283\]](#page-41-3) [DeleteTransfer](#page-100-3) error handling order

[Finish](#page-101-0) call

[\[SWS\\_UCM\\_00289\]](#page-38-3) [TransferData](#page-104-1) TransferFailed

[\[SWS\\_UCM\\_01019\]](#page-60-4) [UCM Master](#page-9-12) initialization

[\[SWS\\_UCM\\_00272\]](#page-35-1) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-58-6) [UCM](#page-9-2) initialization

[\[SWS\\_UCM\\_00267\]](#page-45-3) Error when checksum is not recognised at processing time

[\[SWS\\_UCM\\_00279\]](#page-46-7) [RevertProcessedSwPackages](#page-104-0) error handling order

[kPresent](#page-91-7) in case of [Finish](#page-101-0) call

[\[SWS\\_UCM\\_01018\]](#page-62-3) [TransferVehiclePackage](#page-113-0) [BusyWithCampaign](#page-119-8)

[\[SWS\\_UCM\\_01135\]](#page-67-1) Get Software Clusters descriptions from a vehicle

[\[SWS\\_UCM\\_00285\]](#page-44-4) Removing or updating a [Software Cluster](#page-9-8) not existing in the [Machine](#page-9-5)

5

162 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[Software Cluster](#page-9-8) life-cycle state transition from [kRemoved](#page-91-9) to

End of [Software Cluster](#page-9-8) life-cycle state from state [kAdded](#page-91-6) in case of

none

Management

4

Software Package and Software Cluster shortNames

**Table E.7: Added Traceables in R21-11**

Entering the Ready state of Package Management after a successful

**Number Heading**

[\[SWS\\_UCM\\_01272\]](#page-67-2) VehicleCheck call not permitted

<span id="page-162-0"></span>**E.3.2 Changed Traceables in R21-11**

[\[SWS\\_UCM\\_00030\]](#page-57-4) Report changes

[\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00044\]](#page-92-2) [\[SWS\\_UCM\\_00078\]](#page-91-4)

[\[SWS\\_UCM\\_00083\]](#page-53-3)

[\[SWS\\_UCM\\_00004\]](#page-57-2) Report software information [SWS\_UCM\_00009] [UCM](#page-9-2) exposing its identifier

[\[SWS\\_UCM\\_00020\]](#page-51-3) Finishing the packages activation

[\[SWS\\_UCM\\_00080\]](#page-52-0) Idle state of Package Management

[\[SWS\\_UCM\\_00092\]](#page-40-0) Software Package integrity

[\[SWS\\_UCM\\_00107\]](#page-47-2) Activated state

[\[SWS\\_UCM\\_00104\]](#page-45-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00081\]](#page-52-1) Processing state of Package Management

processing operation

[\[SWS\\_UCM\\_00084\]](#page-53-4) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-54-0) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00103\]](#page-58-5) Update to older [Software Cluster](#page-9-8) version than currently present

5

163 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00017\]](#page-44-0) Sequential [Software Package](#page-9-6) Processing

**Number Heading**

[\[SWS\\_UCM\\_01273\]](#page-78-1) [CancelCampaign](#page-108-1) [CancelFailed](#page-120-26) error

[\[SWS\\_UCM\\_01274\]](#page-79-1) [CancelCampaign](#page-108-1) [OperationNotPermitted](#page-120-4) error

Confidential information protection

Trigger on [kVehicleChecking](#page-97-9) state

[\[SWS\\_UCM\\_01136\]](#page-98-4) [\[SWS\\_UCM\\_01137\]](#page-99-5) [\[SWS\\_UCM\\_01138\]](#page-99-6)

[\[SWS\\_UCM\\_-](#page-31-0) [CONSTR\\_00012\]](#page-31-0) [\[SWS\\_UCM\\_-](#page-82-2) [CONSTR\\_00013\]](#page-82-2)

[\[SWS\\_UCM\\_-](#page-32-3) [CONSTR\\_00014\]](#page-32-3)

[\[SWS\\_UCM\\_-](#page-67-5) [CONSTR\\_00015\]](#page-67-5) Management

4

**Number Heading**

[\[SWS\\_UCM\\_00115\]](#page-57-5) History

[\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00133\]](#page-93-3) [\[SWS\\_UCM\\_00134\]](#page-93-4) [\[SWS\\_UCM\\_00136\]](#page-119-5)

[\[SWS\\_UCM\\_00152\]](#page-53-5)

[\[SWS\\_UCM\\_00176\]](#page-87-4) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0)

[\[SWS\\_UCM\\_00186\]](#page-89-3)

[\[SWS\\_UCM\\_00190\]](#page-58-4)

[\[SWS\\_UCM\\_00193\]](#page-27-5)

[\[SWS\\_UCM\\_00194\]](#page-28-1)

[\[SWS\\_UCM\\_00110\]](#page-49-3) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-55-0) Entering the [kRollingBack](#page-92-14) state

[\[SWS\\_UCM\\_00130\]](#page-32-1) [Software Cluster](#page-9-8) and version error

dependency

[\[SWS\\_UCM\\_00163\]](#page-55-5) Action in Cleaning-up state

[\[SWS\\_UCM\\_00164\]](#page-55-6) Cleaning up of Software Packages [\[SWS\\_UCM\\_00166\]](#page-41-7) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-41-6) Cancelling streamed packages

removed

[kPresent](#page-91-7)

[\[SWS\\_UCM\\_00168\]](#page-41-8) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-41-9) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00185\]](#page-57-3) Provide [SoftwareCluster](#page-131-0) general information

[\[SWS\\_UCM\\_00191\]](#page-27-3) [Software Cluster](#page-9-8) life-cycle state [kAdded](#page-91-6)

[\[SWS\\_UCM\\_00146\]](#page-55-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00147\]](#page-56-3) Return to the Idle state from Cleaning-up state [\[SWS\\_UCM\\_00149\]](#page-52-2) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-53-6) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-54-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00151\]](#page-52-3) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-55-3) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-55-4) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-104-0) call

Entering the Ready state of Package Management after a missing

Reinstallation of older [Software Cluster](#page-9-8) version than previously

[Software Cluster](#page-9-8) life-cycle state transition from kUpdated to

[Software Cluster](#page-9-8) life-cycle state transition from [kRemoved](#page-91-9) to [kPresent](#page-91-7) in case of [RevertProcessedSwPackages](#page-104-0) call

[\[SWS\\_UCM\\_00192\]](#page-27-4) [Software Cluster](#page-9-8) life-cycle state transition from [kAdded](#page-91-6) to [kPresent](#page-91-7)

5

164 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00127\]](#page-56-2) Finishing update sequence

[\[SWS\\_UCM\\_00126\]](#page-55-1) Entering the [kRollingBack](#page-92-14) state after a Rollback call

Management

4

End of [Software Cluster](#page-9-8) life-cycle state from state [kAdded](#page-91-6) in case of

[\[SWS\\_UCM\\_00195\]](#page-27-6) [Software Cluster](#page-9-8) life-cycle state kUpdated [\[SWS\\_UCM\\_00196\]](#page-28-2) [Software Cluster](#page-9-8) life-cycle state [kRemoved](#page-91-9)

[RevertProcessedSwPackages](#page-104-0) call [\[SWS\\_UCM\\_00198\]](#page-28-4) End of [Software Cluster](#page-9-8) life-cycle state from state [kRemoved](#page-91-9)

[\[SWS\\_UCM\\_00210\]](#page-75-1) Transferring of software packages on [kProcessing](#page-97-7) state

[\[SWS\\_UCM\\_00237\]](#page-46-6) [RevertProcessedSwPackages](#page-104-0) OperationNotPermitted

[\[SWS\\_UCM\\_00260\]](#page-53-1) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[\[SWS\\_UCM\\_01003\]](#page-61-1) [UCM Master](#page-9-12) checks states of [UCM](#page-9-2) subordinates [\[SWS\\_UCM\\_01011\]](#page-62-2) [TransferVehiclePackage](#page-113-0) InsufficientMemory

[\[SWS\\_UCM\\_00261\]](#page-53-7) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

[\[SWS\\_UCM\\_01103\]](#page-65-2) Inform [Backend](#page-9-22) of needed [Software Packages](#page-9-6) for an update

5

165 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00200\]](#page-42-3) Failing authentication

[SWS\_UCM\_00209] [TransferData](#page-104-1) PackageInconsistent

[\[SWS\\_UCM\\_00214\]](#page-41-4) [DeleteTransfer](#page-100-3) InvalidTransferId

[\[SWS\\_UCM\\_00239\]](#page-50-4) [Rollback](#page-104-3) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-51-2) [Finish](#page-101-0) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-48-2) [Activate](#page-100-2) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-49-1) [Activate](#page-100-2) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-38-2) Too big block size received by UCM

[\[SWS\\_UCM\\_00213\]](#page-40-1) [TransferExit](#page-105-0) [InvalidPackageManifest](#page-120-1)

[\[SWS\\_UCM\\_00215\]](#page-41-5) [DeleteTransfer](#page-100-3) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-46-8) [GetSwProcessProgress](#page-103-2) InvalidTransferId

[\[SWS\\_UCM\\_00197\]](#page-28-3)

[\[SWS\\_UCM\\_00251\]](#page-94-4) [\[SWS\\_UCM\\_00252\]](#page-94-5) [\[SWS\\_UCM\\_00253\]](#page-95-3) [\[SWS\\_UCM\\_00254\]](#page-96-2) [\[SWS\\_UCM\\_00255\]](#page-96-3)

[\[SWS\\_UCM\\_01114\]](#page-98-3)

[\[SWS\\_UCM\\_00257\]](#page-34-1) Update session

[\[SWS\\_UCM\\_00258\]](#page-34-2) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-51-4) Ending the update session

[\[SWS\\_UCM\\_00262\]](#page-53-8) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-54-2) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-55-7) Update verification rejected

[\[SWS\\_UCM\\_01015\]](#page-63-3) Invalid Vehicle Package manifest

[\[SWS\\_UCM\\_01117\]](#page-66-2) UCM Master SafetyState field

[\[SWS\\_UCM\\_01109\]](#page-67-6) [UCM Master](#page-9-12) provides a safety interface

[\[SWS\\_UCM\\_01016\]](#page-63-4) Invalid Package Manifest

Management

4

[\[SWS\\_UCM\\_01220\]](#page-76-3) Transition from [kIdle](#page-97-10) state to [kVehiclePackageTransferring](#page-97-5) state [\[SWS\\_UCM\\_01221\]](#page-76-4) Transition from [kVehiclePackageTransferring](#page-97-5) state to [kIdle](#page-97-10) state

[kSoftwarePackage\\_Transferring](#page-97-6) state [\[SWS\\_UCM\\_01227\]](#page-76-6) Transition from [kSoftwarePackage\\_Transferring](#page-97-6) state to [kIdle](#page-97-10) state

Transition from [kVehiclePackageTransferring](#page-97-5) state to

Transition from [kSoftwarePackage\\_Transferring](#page-97-6) state to

[\[SWS\\_UCM\\_01118\]](#page-66-5) UCM Master waiting for vehicle driver approval

[\[SWS\\_UCM\\_01214\]](#page-75-6) Final action on [kVehicleChecking](#page-97-9) state

[\[SWS\\_UCM\\_01218\]](#page-76-1) Transition from [kIdle](#page-97-10) state to [kSyncing](#page-97-11) state [\[SWS\\_UCM\\_01219\]](#page-76-2) Transition from [kSyncing](#page-97-11) state to [kIdle](#page-97-10) state

[kProcessing](#page-97-7) state [\[SWS\\_UCM\\_01229\]](#page-77-0) SafetyConditions while processing stream

[\[SWS\\_UCM\\_01234\]](#page-77-1) Transition from [kProcessing](#page-97-7) state to [kActivating](#page-97-8) state [\[SWS\\_UCM\\_01236\]](#page-77-2) Transition from [kProcessing](#page-97-7) state to [kCancelling](#page-97-4) state [\[SWS\\_UCM\\_01239\]](#page-77-3) Transition from [kActivating](#page-97-8) state to [kCancelling](#page-97-4) state

[\[SWS\\_UCM\\_01242\]](#page-78-2) Transition from [kVehicleChecking](#page-97-9) state to [kIdle](#page-97-10) state

UCM confidential information handling

Exclusive use of Vehicle State Manager

Unsupported safety by Vehicle driver interface

5

166 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_01243\]](#page-78-3) Transition from [kCancelling](#page-97-4) state to [kIdle](#page-97-10) state [\[SWS\\_UCM\\_01244\]](#page-78-4) Cancellation of an update campaign shall be possible

[\[SWS\\_UCM\\_01246\]](#page-78-5) Unreachable UCM during update campaign

Safety state change

[\[SWS\\_UCM\\_01247\]](#page-79-2) Method to read History Report

[\[SWS\\_UCM\\_01265\]](#page-74-1) TransferState field

[\[SWS\\_UCM\\_01270\]](#page-78-6) New campaign disabling

[\[SWS\\_UCM\\_01240\]](#page-77-4) Transition from [kActivating](#page-97-8) state to kVehicleChecking state [\[SWS\\_UCM\\_01241\]](#page-77-5) Transition from [kVehicleChecking](#page-97-9) state to [kCancelling](#page-97-4) state

[\[SWS\\_UCM\\_01207\]](#page-75-3) Trigger on [kSoftwarePackage\\_Transferring](#page-97-6) state

**Number Heading**

[\[SWS\\_UCM\\_01204\]](#page-75-2) Initial state

[\[SWS\\_UCM\\_01222\]](#page-76-5)

[\[SWS\\_UCM\\_01228\]](#page-76-7)

[\[SWS\\_UCM\\_-](#page-58-3) [CONSTR\\_00002\]](#page-58-3)

[\[SWS\\_UCM\\_-](#page-66-3) [CONSTR\\_00004\]](#page-66-3)

[\[SWS\\_UCM\\_-](#page-67-3) [CONSTR\\_00005\]](#page-67-3)

[\[SWS\\_UCM\\_-](#page-68-1) [CONSTR\\_00006\]](#page-68-1)

[\[SWS\\_UCM\\_01203\]](#page-74-0) CampaignState field

[\[SWS\\_UCM\\_01209\]](#page-75-4) Trigger on [kProcessing](#page-97-7) state [\[SWS\\_UCM\\_01212\]](#page-75-5) Trigger on [kActivating](#page-97-8) state

[\[SWS\\_UCM\\_01215\]](#page-75-7) Trigger on [kCancelling](#page-97-4) state [\[SWS\\_UCM\\_01216\]](#page-75-8) Final action on [kCancelling](#page-97-4) state [\[SWS\\_UCM\\_01217\]](#page-75-9) Monitoring of UCM subordinates

Management

4

**Table E.8: Changed Traceables in R21-11**

Switching vehicle into update mode

Safety condition change

Unsupported safety conditions by Vehicle State Manager

**Number Heading**

<span id="page-166-0"></span>**E.3.3 Deleted Traceables in R21-11**

[SWS\_UCM\_00093] Transfer sequence

[SWS\_UCM\_00232] [ProcessSwPackage](#page-103-0)

[SWS\_UCM\_00201] Delta Package dependency error [SWS\_UCM\_00211] [TransferData](#page-104-1) TransferInterrupted

[SWS\_UCM\_00233] [Cancel](#page-100-4) Operation CancelFailed [SWS\_UCM\_00250] [TransferData](#page-104-1) AuthenticationFailed

[Master](#page-9-12)

[Master](#page-9-12)

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[SWS\_UCM\_01304] Confidential information protection

CONSTR\_00010] UCM Client update sequence

[SWS\_UCM\_01245] Cancellation during activation shall be possible

[SWS\_UCM\_00230] [ProcessSwPackage](#page-103-0) AuthenticationFailed

[SWS\_UCM\_01001] [UCM Master](#page-9-12) processes [Vehicle Package](#page-10-0)

[SWS\_UCM\_01004] Only one [UCM Master](#page-9-12) shall be active per network domain [SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-10-0) to [UCM Master](#page-9-12) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-9-6) to [UCM Master](#page-9-12)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-10-0) transferred to [UCM Master](#page-9-12) [SWS\_UCM\_01012] [TransferVehiclePackage](#page-113-0) InsufficientComputationPower [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-9-8) in [Backend](#page-9-22)

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-10-0) or [Software Package](#page-9-6) to [UCM](#page-9-12)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-10-0) or [Software Package](#page-9-6) to [UCM](#page-9-12)

**Table E.9: Deleted Traceables in R21-11**

167 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_-](#page-68-4) [CONSTR\\_00007\]](#page-68-4)

[\[SWS\\_UCM\\_-](#page-68-5) [CONSTR\\_00008\]](#page-68-5)

[\[SWS\\_UCM\\_-](#page-67-4) [CONSTR\\_00009\]](#page-67-4)

[SWS\_UCM\_-

Management

<span id="page-167-0"></span>**E.3.4 Added Constraints in R21-11**

<span id="page-167-1"></span>**E.3.5 Changed Constraints in R21-11**

<span id="page-167-2"></span>**E.3.6 Deleted Constraints in R21-11**

<span id="page-167-4"></span>**E.4.1 Added Traceables in R22-11**

[\[SWS\\_UCM\\_00292\]](#page-57-8) History elements ordering [\[SWS\\_UCM\\_00293\]](#page-47-4) VerifyUpdate method

[\[SWS\\_UCM\\_00294\]](#page-39-3) Unsupported package format for UCM

[\[SWS\\_UCM\\_00298\]](#page-49-5) Retry Strategy for UpdateSessionRejected

[\[SWS\\_UCM\\_00302\]](#page-50-3) Rollback failing is triggering production error

[\[SWS\\_UCM\\_01307\]](#page-82-3) [Vehicle Package](#page-10-0) format not supported

[\[SWS\\_UCM\\_00301\]](#page-55-9) Retry ro Rollback again when UCM is in kRollingBackFailed state

[\[SWS\\_UCM\\_01308\]](#page-82-4) Check Vehicle Package version compatibility against UCM Master version

Interaction of [UCM Master](#page-9-12) with Vehicle Driver

**Table E.10: Added Traceables in R22-11**

168 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

OTA Client use of RequestedPackage field

[\[SWS\\_UCM\\_00297\]](#page-44-1) Retry Strategy for ServiceBusy

[\[SWS\\_UCM\\_00303\]](#page-57-9) failing to record history

[\[SWS\\_UCM\\_00299\]](#page-50-2) Verify rolled back Software Clusters [\[SWS\\_UCM\\_00300\]](#page-55-8) Software Cluster failing to rollback

[\[SWS\\_UCM\\_01020\]](#page-63-1) Retry Strategy for BlockInconsistent [\[SWS\\_UCM\\_01275\]](#page-68-3) Safety conditions during activation

**Number Heading**

[\[SWS\\_UCM\\_00290\]](#page-97-3) [\[SWS\\_UCM\\_00291\]](#page-95-5)

[\[SWS\\_UCM\\_00296\]](#page-94-3)

[\[SWS\\_UCM\\_-](#page-65-4) [CONSTR\\_00016\]](#page-65-4)

[\[SWS\\_UCM\\_-](#page-66-6) [CONSTR\\_00017\]](#page-66-6)

<span id="page-167-3"></span>**E.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R22-11.**

none

none

none

Management

<span id="page-168-0"></span>**E.4.2 Changed Traceables in R22-11**

[\[SWS\\_UCM\\_00001\]](#page-42-1) Starting the package processing [\[SWS\\_UCM\\_00003\]](#page-42-4) Cancelling the package processing

[\[SWS\\_UCM\\_00005\]](#page-49-2) Rollback to the software prior to Finish the update process

[\[SWS\\_UCM\\_00004\]](#page-57-2) Report software information

[\[SWS\\_UCM\\_00008\]](#page-36-1) Executing the data transfer [\[SWS\\_UCM\\_00018\]](#page-42-5) Providing Progress Information [\[SWS\\_UCM\\_00022\]](#page-48-1) Activation of [Software Clusters](#page-9-8) [\[SWS\\_UCM\\_00025\]](#page-47-3) Activation of [SoftwareCluster](#page-131-0)s

[\[SWS\\_UCM\\_00027\]](#page-47-1) Delta Package version applicability

[\[SWS\\_UCM\\_00069\]](#page-36-0) Report information on [Software Packages](#page-9-6)

[\[SWS\\_UCM\\_00087\]](#page-40-2) Insufficient amount of data transferred

[\[SWS\\_UCM\\_00099\]](#page-33-2) Update of [Adaptive Application](#page-9-4)

[\[SWS\\_UCM\\_00104\]](#page-45-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00111\]](#page-55-0) Entering the [kRollingBack](#page-92-14) state [\[SWS\\_UCM\\_00120\]](#page-33-5) Runtime dependencies check

[\[SWS\\_UCM\\_00098\]](#page-39-1) [Software Package](#page-9-6) Authentication failure

than previously removed

[\[SWS\\_UCM\\_00092\]](#page-40-0) Software Package integrity

[\[SWS\\_UCM\\_00107\]](#page-47-2) Activated state

[\[SWS\\_UCM\\_00085\]](#page-54-0) Entering the kActivated state of Package Management

Update to older [Software Cluster](#page-9-8) version than currently present and

5

169 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00026\]](#page-48-0) Dependency Check

[\[SWS\\_UCM\\_00030\]](#page-57-4) Report changes

[\[SWS\\_UCM\\_00031\]](#page-86-4) [\[SWS\\_UCM\\_00032\]](#page-88-5) [\[SWS\\_UCM\\_00038\]](#page-88-4) [\[SWS\\_UCM\\_00039\]](#page-88-3) [\[SWS\\_UCM\\_00040\]](#page-89-2) [\[SWS\\_UCM\\_00044\]](#page-92-2)

[\[SWS\\_UCM\\_00071\]](#page-86-3) [\[SWS\\_UCM\\_00073\]](#page-99-4) [\[SWS\\_UCM\\_00077\]](#page-91-3) [\[SWS\\_UCM\\_00078\]](#page-91-4) [\[SWS\\_UCM\\_00079\]](#page-91-5)

[\[SWS\\_UCM\\_00103\]](#page-58-5)

[\[SWS\\_UCM\\_00131\]](#page-100-1) [\[SWS\\_UCM\\_00132\]](#page-92-3) [\[SWS\\_UCM\\_00133\]](#page-93-3) [\[SWS\\_UCM\\_00134\]](#page-93-4)

**Number Heading**

Management

4

[\[SWS\\_UCM\\_00151\]](#page-52-3) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-55-3) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00161\]](#page-44-2) Check Software Package version compatibility against [UCM](#page-9-2) version

[\[SWS\\_UCM\\_00137\]](#page-42-2) Processing several update [Software Packages](#page-9-6)

[\[SWS\\_UCM\\_00154\]](#page-54-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00184\]](#page-33-3) Persistent data clean-up after Software Cluster removal

[Software Cluster](#page-9-8) life-cycle state transition from [kUpdating](#page-91-8) to

5

170 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00185\]](#page-57-3) Provide [SoftwareCluster](#page-131-0) general information

[\[SWS\\_UCM\\_00195\]](#page-27-6) [Software Cluster](#page-9-8) life-cycle state [kUpdating](#page-91-8)

[kPresent](#page-91-7)

[\[SWS\\_UCM\\_00206\]](#page-38-1) [TransferData](#page-104-1) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-38-0) [TransferData](#page-104-1) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-38-7) [TransferData](#page-104-1) OperationNotPermitted [\[SWS\\_UCM\\_00219\]](#page-44-5) [ProcessSwPackage](#page-103-0) OperationNotPermitted [\[SWS\\_UCM\\_00231\]](#page-45-1) [ProcessSwPackage](#page-103-0) IncompatibleDelta

[\[SWS\\_UCM\\_00242\]](#page-49-1) [Activate](#page-100-2) PrepareUpdateFailed

[\[SWS\\_UCM\\_00245\]](#page-30-1) Software Cluster category

[\[SWS\\_UCM\\_00200\]](#page-42-3) Failing authentication

[\[SWS\\_UCM\\_00202\]](#page-58-2) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-38-6) [TransferData](#page-104-1) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-38-4) [TransferData](#page-104-1) IncorrectBlock [\[SWS\\_UCM\\_00205\]](#page-38-5) [TransferData](#page-104-1) IncorrectSize

**Number Heading**

[\[SWS\\_UCM\\_00160\]](#page-57-6) Processing results records

[\[SWS\\_UCM\\_00167\]](#page-41-6) Cancelling streamed packages

[\[SWS\\_UCM\\_00135\]](#page-93-5) [\[SWS\\_UCM\\_00136\]](#page-119-5)

[\[SWS\\_UCM\\_00173\]](#page-86-5) [\[SWS\\_UCM\\_00175\]](#page-87-3) [\[SWS\\_UCM\\_00176\]](#page-87-4) [\[SWS\\_UCM\\_00177\]](#page-87-5) [\[SWS\\_UCM\\_00178\]](#page-107-1) [\[SWS\\_UCM\\_00179\]](#page-118-1) [\[SWS\\_UCM\\_00180\]](#page-114-2) [\[SWS\\_UCM\\_00181\]](#page-107-0) [\[SWS\\_UCM\\_00182\]](#page-114-1) [\[SWS\\_UCM\\_00183\]](#page-118-0)

[\[SWS\\_UCM\\_00186\]](#page-89-3) [\[SWS\\_UCM\\_00187\]](#page-90-3)

[\[SWS\\_UCM\\_00193\]](#page-27-5)

[\[SWS\\_UCM\\_00251\]](#page-94-4)

Management

4

Persistent data clean-up after Software Cluster update that removes a

[\[SWS\\_UCM\\_00285\]](#page-44-4) Removing or updating a [Software Cluster](#page-9-8) not existing in the [Machine](#page-9-5)

[kPresent](#page-91-7) in case of [Finish](#page-101-0) call

[\[SWS\\_UCM\\_01101\]](#page-65-1) Provide information of installed [Software Clusters](#page-9-8) in vehicle

5

171 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_01018\]](#page-62-3) [TransferVehiclePackage](#page-113-0) [BusyWithCampaign](#page-119-8)

[\[SWS\\_UCM\\_01105\]](#page-66-4) Interaction of [UCM Master](#page-9-12) with Vehicle Driver [\[SWS\\_UCM\\_01109\]](#page-67-6) [UCM Master](#page-9-12) provides a safety interface

[\[SWS\\_UCM\\_01118\]](#page-66-5) UCM Master waiting for vehicle driver approval [\[SWS\\_UCM\\_01119\]](#page-65-3) Report information of [Software Packages](#page-9-6)

[Software Cluster](#page-9-8) life-cycle state transition from [kRemoved](#page-91-9) to

End of [Software Cluster](#page-9-8) life-cycle state from state [kAdded](#page-91-6) in case of

**Number Heading**

[\[SWS\\_UCM\\_00257\]](#page-34-1) Update session

[\[SWS\\_UCM\\_00258\]](#page-34-2) Update session rejected [\[SWS\\_UCM\\_00262\]](#page-53-8) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-54-2) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-55-7) Update verification rejected

[\[SWS\\_UCM\\_00270\]](#page-56-6) UCM internal state persistency

process

[\[SWS\\_UCM\\_00280\]](#page-49-4) [Activate](#page-100-2) VerificationFailed [\[SWS\\_UCM\\_00281\]](#page-48-3) [Activate](#page-100-2) error handling order [\[SWS\\_UCM\\_00282\]](#page-50-1) [Rollback](#page-104-3) error handling order

[\[SWS\\_UCM\\_00275\]](#page-37-3) [TransferData](#page-104-1) error handling order [\[SWS\\_UCM\\_00276\]](#page-39-2) [TransferExit](#page-105-0) error handling order [\[SWS\\_UCM\\_00277\]](#page-43-2) [ProcessSwPackage](#page-103-0) error handling order

[Finish](#page-101-0) call

[\[SWS\\_UCM\\_01117\]](#page-66-2) UCM Master [SafetyState](#page-115-1) field

[\[SWS\\_UCM\\_01017\]](#page-63-5) RequestedPackage field

[\[SWS\\_UCM\\_00272\]](#page-35-1) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-58-6) [UCM](#page-9-2) initialization

[\[SWS\\_UCM\\_00265\]](#page-53-2) state transition due to [ProcessSwPackage](#page-103-0) error [\[SWS\\_UCM\\_00266\]](#page-53-0) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00252\]](#page-94-5) [\[SWS\\_UCM\\_00253\]](#page-95-3) [\[SWS\\_UCM\\_00254\]](#page-96-2) [\[SWS\\_UCM\\_00255\]](#page-96-3) [\[SWS\\_UCM\\_00256\]](#page-95-4)

[\[SWS\\_UCM\\_00268\]](#page-90-4) [\[SWS\\_UCM\\_00269\]](#page-90-5)

[\[SWS\\_UCM\\_00273\]](#page-33-4)

[\[SWS\\_UCM\\_00286\]](#page-28-6)

[\[SWS\\_UCM\\_00287\]](#page-28-7)

[\[SWS\\_UCM\\_00288\]](#page-119-9)

[\[SWS\\_UCM\\_01114\]](#page-98-3)

Management

4

Transition from [kIdle](#page-97-10) state to [kVehiclePackageTransferring](#page-97-5) and

Transition from [kVehiclePackageTransferring](#page-97-5) state and

Transition from [kSoftwarePackage\\_Transferring](#page-97-6) state and

Transition from [kSoftwarePackage\\_Transferring](#page-97-6) state and [kTransferring](#page-98-6) state to [kProcessing](#page-97-7) state and [kUpdating](#page-98-10) state

Transition from [kProcessing](#page-97-7) state and [kUpdating](#page-98-10) state to [kCancelling](#page-97-4)

Transition from [kActivating](#page-97-8) state and [kUpdating](#page-98-10) state to [kCancelling](#page-97-4)

Transition from [kVehicleChecking](#page-97-9) state and [kUpdating](#page-98-10) state to [kIdle](#page-97-10)

Transition from [kVehicleChecking](#page-97-9) state and [kUpdating](#page-98-10) state to

[kTransferring](#page-98-6) state to [kCancelling](#page-97-4) state

[kTransferring](#page-98-6) state to [kCancelling](#page-97-4) state

5

172 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_01234\]](#page-77-1) Transition from [kProcessing](#page-97-7) state to [kActivating](#page-97-8) state

[\[SWS\\_UCM\\_01120\]](#page-66-0) Provide [Software Packages](#page-9-6) general information [\[SWS\\_UCM\\_01135\]](#page-67-1) Get Software Clusters descriptions from a vehicle

**Number Heading**

[\[SWS\\_UCM\\_01203\]](#page-74-0) CampaignState field

[\[SWS\\_UCM\\_01212\]](#page-75-5) Trigger on [kActivating](#page-97-8) state

[\[SWS\\_UCM\\_01215\]](#page-75-7) Trigger on [kCancelling](#page-97-4) state [\[SWS\\_UCM\\_01216\]](#page-75-8) Final action on [kCancelling](#page-97-4) state

state

state

state

[\[SWS\\_UCM\\_01248\]](#page-79-3) Content of History Report

[\[SWS\\_UCM\\_01271\]](#page-78-7) New campaign enabling

[\[SWS\\_UCM\\_01272\]](#page-67-2) [VehicleCheck](#page-118-6) call not permitted [\[SWS\\_UCM\\_01301\]](#page-81-2) [Vehicle Package](#page-10-0) authentication

[kCancelling](#page-97-4) state

[\[SWS\\_UCM\\_01246\]](#page-78-5) Unreachable UCM during update campaign

[\[SWS\\_UCM\\_01266\]](#page-79-4) Subordinate Not Available On The Network [\[SWS\\_UCM\\_01267\]](#page-79-5) Vehicle State Manager Communication Error [\[SWS\\_UCM\\_01268\]](#page-79-6) Vehicle Driver Interface Communication Error

[\[SWS\\_UCM\\_01243\]](#page-78-3) Transition from [kCancelling](#page-97-4) state to [kIdle](#page-97-10) state [\[SWS\\_UCM\\_01244\]](#page-78-4) Cancellation of an update campaign shall be possible

[\[SWS\\_UCM\\_01214\]](#page-75-6) Final action on [kVehicleChecking](#page-97-9) state

[\[SWS\\_UCM\\_01218\]](#page-76-1) Transition from [kIdle](#page-97-10) state to [kSyncing](#page-97-11) state [\[SWS\\_UCM\\_01219\]](#page-76-2) Transition from [kSyncing](#page-97-11) state to [kIdle](#page-97-10) state

[kTransferring](#page-98-6) states

[\[SWS\\_UCM\\_01136\]](#page-98-4) [\[SWS\\_UCM\\_01137\]](#page-99-5) [\[SWS\\_UCM\\_01138\]](#page-99-6) [\[SWS\\_UCM\\_01177\]](#page-97-2) [\[SWS\\_UCM\\_01178\]](#page-98-5)

[\[SWS\\_UCM\\_01220\]](#page-76-3)

[\[SWS\\_UCM\\_01221\]](#page-76-4)

[\[SWS\\_UCM\\_01227\]](#page-76-6)

[\[SWS\\_UCM\\_01228\]](#page-76-7)

[\[SWS\\_UCM\\_01236\]](#page-77-2)

[\[SWS\\_UCM\\_01239\]](#page-77-3)

[\[SWS\\_UCM\\_01241\]](#page-77-5)

[\[SWS\\_UCM\\_01242\]](#page-78-2)

Management

4

Unsupported safety by Vehicle driver interface

Unsupported safety conditions by Vehicle State Manager

**Table E.11: Changed Traceables in R22-11**

Exclusive use of Vehicle State Manager

**Number Heading**

[\[SWS\\_UCM\\_-](#page-66-3) [CONSTR\\_00004\]](#page-66-3)

[\[SWS\\_UCM\\_-](#page-67-3) [CONSTR\\_00005\]](#page-67-3)

[\[SWS\\_UCM\\_-](#page-68-1) [CONSTR\\_00006\]](#page-68-1)

[\[SWS\\_UCM\\_-](#page-68-4) [CONSTR\\_00007\]](#page-68-4)

[\[SWS\\_UCM\\_-](#page-67-4) [CONSTR\\_00009\]](#page-67-4)

[\[SWS\\_UCM\\_-](#page-82-2) [CONSTR\\_00013\]](#page-82-2)

[\[SWS\\_UCM\\_-](#page-67-5) [CONSTR\\_00015\]](#page-67-5)

[\[SWS\\_UCM\\_01305\]](#page-81-1) [Vehicle Package](#page-10-0) format

<span id="page-172-0"></span>**E.4.3 Deleted Traceables in R22-11**

<span id="page-172-1"></span>**E.4.4 Added Constraints in R22-11**

[SWS\_UCM\_00009] [UCM](#page-9-2) exposing its identifier

[SWS\_UCM\_00086] Unsupported method calls

[SWS\_UCM\_00238] [Rollback](#page-104-3) NotAbleToRollback

[SWS\_UCM\_01110] [UCM Master](#page-9-12) SafetyState method

[SWS\_UCM\_00028] [Software Package](#page-9-6) Authentication

[SWS\_UCM\_00209] [TransferData](#page-104-1) PackageInconsistent

**Number Heading**

[SWS\_UCM\_00174]

none

[\[SWS\\_UCM\\_01306\]](#page-82-1) [TransferExit](#page-112-1) Invalid package manifest

Safety state change

Safety condition change

Confidential information protection

Trigger on [kVehicleChecking](#page-97-9) state

[SWS\_UCM\_01107] [UCM Master](#page-9-12) provides progress information to Vehicle Driver

**Table E.12: Deleted Traceables in R22-11**

173 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-173-0"></span>**E.4.5 Changed Constraints in R22-11**

<span id="page-173-1"></span>**E.4.6 Deleted Constraints in R22-11**

174 of 174 Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigurationManagement

none

none

Management