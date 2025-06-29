• New suspend and resume requirements

• Progress monitoring refactoring

• Failing rollback clarifications

• Introduced production errors

• Refactored UCM Master API

• UCM errors ordering

UCM Master

5

1 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

• Renamed to SWS\_UpdateAnd-ConfigurationManagement

• Split UCM Master into SWS Vehicle Update Configuration Management

• Campaign history type consolidated

• Vehicle State Manager API detailing

• Classic Plaftorm update specification for

• Simplified UCM Master State Machine

• Detailed campaign history information

Configuration Management

introduction

<span id="page-0-0"></span>**Document Title** Specification of Update and

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

Management

• Introduced UCM Master concept

• Software Package state machine

• Reviewed UCM State Machine

published

machine

against reset

Interfaces

distribution

• Initial release

2 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

updated for processing while streaming

• Added new security analysis appendix

• Updating Package Management state

• Improving specification item atomicity

• Updated interaction other functional clusters like PER and EMO/SM

• Extended and updated service interface

• Introduction to securing update process

• New requirements for robustness

• Fixing errors in chapter Service

• Introduction of vehicle package

• Introduction of Software Package

• Changed Document Status from Final to

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-23-0) 24

[7.1 Software Cluster lifecycle](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Technical Overview](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 UCM Diagnostic Application](#page-26-0) . . . . . . . . . . . . . . . . . . 27 [7.2.2 Software Package Management](#page-27-0) . . . . . . . . . . . . . . . . 28 [7.2.2.1 Software Package](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [7.2.2.2 Content of a Software Package](#page-29-0) . . . . . . . . . . . . 30 [7.2.2.3 Applications Persisted Data](#page-31-0) . . . . . . . . . . . . . . 32 [7.2.3 Runtime dependencies](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.2.4 Update scope and State Management](#page-33-0) . . . . . . . . . . . . . 34 [7.3 Preparation Phase](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.1 Transferring Software Packages](#page-34-1) . . . . . . . . . . . . . . . . 35 [7.3.1.1 Error handling in TransferStart](#page-37-0) . . . . . . . . . . . . . 38 [7.3.1.2 Error handling in TransferData](#page-38-0) . . . . . . . . . . . . . 39 [7.3.1.3 Error handling in TransferExit](#page-41-0) . . . . . . . . . . . . . 42 [7.3.1.4 Error handling in DeleteTransfer](#page-42-0) . . . . . . . . . . . . 43 [7.3.2 Processing of Software Packages from a stream](#page-43-0) . . . . . . . 44 [7.3.3 Processing Software Packages](#page-44-0) . . . . . . . . . . . . . . . . . 45 [7.3.3.1 Error handling during Processing Software Packages](#page-46-0) 47 [7.3.3.2 Error handling for Cancel](#page-49-0) . . . . . . . . . . . . . . . 50 [7.3.3.3 Error handling for RevertProcessedSwPackages](#page-50-0) . . 51 [7.3.3.4 Error handling for GetSwProcessProgress](#page-51-0) . . . . . . 52

[7.4 Activation Phase](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.4.1 Activation](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.4.1.1 Error handling for](#page-54-0) Activate . . . . . . . . . . . . . 55

4 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[4.1 Known Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 Provided Interfaces](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 Required Interfaces](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 Interfaces to Adaptive State Management](#page-17-0) . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Further applicable specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

Management

[7.4.2 Rollback](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.4.2.1 Error handling for](#page-56-0) Rollback . . . . . . . . . . . . . 57

[7.4.3 Boot options](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.5 Cleanup Phase](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.5.1 Cleanup](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.6 Status Reporting](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.6.1 Preparation phase of Package Management](#page-60-0) . . . . . . . . . 61 [7.6.2 Activation phase of Package Management](#page-61-0) . . . . . . . . . . 62 [7.6.3 Cleaning up phase of Package Management](#page-65-0) . . . . . . . . . 66 [7.6.4 Suspend and resume](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [7.7 Robustness against reset](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.7.1 Boot monitoring](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.8 History](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.9 Version Reporting](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.10 Securing Software Updates](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.11 Functional cluster lifecycle](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.11.1 Startup](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.11.2 Shutdown](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.12 Reporting](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.12.1 Security Events](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.12.2 Log Messages](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.12.2.1 Standardized Logging](#page-74-1) . . . . . . . . . . . . . . . . . 75 [7.12.3 Violation Messages](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [7.12.4 Production Errors](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.12.4.1 UCM ROLLBACK FAILED](#page-81-0) . . . . . . . . . . . . . . . 82 [7.12.4.2 HISTORY RECORD FAILED](#page-81-1) . . . . . . . . . . . . . 82 [7.12.4.3 CANCEL FAILED](#page-81-2) . . . . . . . . . . . . . . . . . . . . 82 [7.12.4.4 MISSING DEPENDENCIES](#page-82-0) . . . . . . . . . . . . . . 83 [7.12.4.5 OLD VERSION PACKAGE](#page-82-1) . . . . . . . . . . . . . . . 83 [7.12.4.6 PREPAREUPDATE FAILED](#page-83-0) . . . . . . . . . . . . . . 84 [7.12.4.7 PREPAREUPDATE Rejected](#page-83-1) . . . . . . . . . . . . . 84 [7.12.4.8 UPDATE SESSION FAILED](#page-83-2) . . . . . . . . . . . . . . 84 [7.12.4.9 UPDATE SESSION REJECTED](#page-84-0) . . . . . . . . . . . 85 [7.12.4.10 VERIFICATION FAILED](#page-84-1) . . . . . . . . . . . . . . . . 85 [7.12.4.11 VERIFICATION REJECTED](#page-85-0) . . . . . . . . . . . . . . 86 [7.12.4.12 PREPAREROLLBACK FAILED](#page-85-1) . . . . . . . . . . . . 86 [7.12.4.13 PREPAREROLLBACK REJECTED](#page-85-2) . . . . . . . . . . 86

[8 API specification](#page-87-0) 88

[9 Service Interfaces](#page-88-0) 89

5 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[9.1 Type definitions](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.1 UCMIdentifierType](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.1.2 UCMIdentifierAndVersionType](#page-90-1) . . . . . . . . . . . . . . . . . 91 [9.1.3 TransferIdType](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [9.1.4 SwPackageNameType](#page-91-1) . . . . . . . . . . . . . . . . . . . . . 92 [9.1.5 ProcessingStateType](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . 92

Management

[9.1.6 TransferStateType](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.7 SwClusterNameType](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.8 StrongRevisionLabelString](#page-93-0) . . . . . . . . . . . . . . . . . . . 94 [9.1.9 SwNameVersionType](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94 [9.1.10 ProgressInformationType](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [9.1.11 ByteVectorType](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . 95 [9.1.12 SwPackageStateType](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [9.1.13 SwPackageInfoType](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . 96 [9.1.14 SwPackageInfoVectorType](#page-96-0) . . . . . . . . . . . . . . . . . . . 97 [9.1.15 SwClusterStateType](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . 97 [9.1.16 SwClusterInfoType](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . 98 [9.1.17 SwClusterInfoVectorType](#page-97-1) . . . . . . . . . . . . . . . . . . . . 98 [9.1.18 CurrentStatusType](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [9.1.19 UpdateStateType](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . 99 [9.1.20 RunningStateType](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.1.21 ActionType](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.1.22 ResultType](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.1.23 HistoryType](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.1.24 HistoryVectorType](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102 [9.1.25 SwClusterManifestInfoType](#page-101-1) . . . . . . . . . . . . . . . . . . . 102 [9.1.26 DependencyType](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [9.1.27 DependencyVectorType](#page-102-1) . . . . . . . . . . . . . . . . . . . . . 103 [9.1.28 DependencyRoleType](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . 104 [9.1.29 LogicalOperationType](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . 104 [9.1.30 DependencyCompareConditionType](#page-104-0) . . . . . . . . . . . . . . 105 [9.1.31 DependencyOperatorType](#page-104-1) . . . . . . . . . . . . . . . . . . . 105 [9.2 Provided Service Interfaces](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.2.1 Package Management](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 [9.3 Required Interface](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.3.1 State Management Update Request](#page-118-1) . . . . . . . . . . . . . . 119 [9.4 Application Errors](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.4.1 Application Error Domain](#page-118-3) . . . . . . . . . . . . . . . . . . . . 119 [9.4.1.1 UCMErrorDomain](#page-118-4) . . . . . . . . . . . . . . . . . . . 119

[10 Configuration](#page-120-0) 121

[11 Sequence diagrams](#page-121-0) 122

6 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[10.1 Default Values](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2 Semantic Constraints](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121

[11.1 Update process](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [11.2 Data transmission](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [11.3 Package processing](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [11.4 Activation](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [11.5 Failing activation](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [11.6 Failing rollback](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [11.7 V-UCM simplified vehicle update](#page-128-0) . . . . . . . . . . . . . . . . . . . . . 129

Management

[A Mentioned Manifest Elements](#page-129-0) 130

[B Demands and constraints on Base Software](#page-139-0) 140

[C Interfaces to other Functional Clusters \(informative\)](#page-140-0) 141

[D Security Analysis of Installation and Update](#page-141-0) 142

[E History of Constraints and Specification Items](#page-143-0) 144

[to AUTOSAR Release R19-11.](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . 144 [E.1.1 Added Specification Items in R19-11](#page-143-2) . . . . . . . . . . . . . . 144 [E.1.2 Changed Specification Items in R19-11](#page-146-0) . . . . . . . . . . . . 147 [E.1.3 Deleted Specification Items in R19-11](#page-146-1) . . . . . . . . . . . . . 147 [E.1.4 Added Constraints in R19-11](#page-147-0) . . . . . . . . . . . . . . . . . . 148 [E.1.5 Changed Constraints in R19-11](#page-147-1) . . . . . . . . . . . . . . . . 148 [E.1.6 Deleted Constraints in R19-11](#page-147-2) . . . . . . . . . . . . . . . . . 148

[to AUTOSAR Release R20-11.](#page-147-3) . . . . . . . . . . . . . . . . . . . . . . 148 [E.2.1 Added Specification Items in R20-11](#page-147-4) . . . . . . . . . . . . . . 148 [E.2.2 Changed Specification Items in R20-11](#page-150-0) . . . . . . . . . . . . 151 [E.2.3 Deleted Specification Items in R20-11](#page-153-0) . . . . . . . . . . . . . 154 [E.2.4 Added Constraints in R20-11](#page-154-0) . . . . . . . . . . . . . . . . . . 155 [E.2.5 Changed Constraints in R20-11](#page-155-0) . . . . . . . . . . . . . . . . 156 [E.2.6 Deleted Constraints in R20-11](#page-155-1) . . . . . . . . . . . . . . . . . 156

[to AUTOSAR Release R21-11.](#page-155-2) . . . . . . . . . . . . . . . . . . . . . . 156 [E.3.1 Added Specification Items in R21-11](#page-155-3) . . . . . . . . . . . . . . 156 [E.3.2 Changed Specification Items in R21-11](#page-156-0) . . . . . . . . . . . . 157 [E.3.3 Deleted Specification Items in R21-11](#page-160-0) . . . . . . . . . . . . . 161 [E.3.4 Added Constraints in R21-11](#page-161-0) . . . . . . . . . . . . . . . . . . 162 [E.3.5 Changed Constraints in R21-11](#page-161-1) . . . . . . . . . . . . . . . . 162 [E.3.6 Deleted Constraints in R21-11](#page-161-2) . . . . . . . . . . . . . . . . . 162

[to AUTOSAR Release R22-11.](#page-161-3) . . . . . . . . . . . . . . . . . . . . . . 162 [E.4.1 Added Specification Items in R22-11](#page-161-4) . . . . . . . . . . . . . . 162 [E.4.2 Changed Specification Items in R22-11](#page-162-0) . . . . . . . . . . . . 163 [E.4.3 Deleted Specification Items in R22-11](#page-167-0) . . . . . . . . . . . . . 168

[E.1 Constraint and Specification Item History of this document according](#page-143-1)

[E.2 Constraint and Specification Item History of this document according](#page-147-3)

[E.3 Constraint and Specification Item History of this document according](#page-155-2)

[E.4 Constraint and Specification Item History of this document according](#page-161-3)

7 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[D.1 Securing Software Package](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . 142 [D.2 Securing Calls to UCM](#page-141-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [D.3 Suppressing Call to UCM](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . 143 [D.4 Resource Starvation](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [D.5 Zombie Sessions](#page-142-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143

[C.1 Overview](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [C.2 Interfaces Tables](#page-140-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [C.2.1 UCM update notification](#page-140-3) . . . . . . . . . . . . . . . . . . . . . 141

Management

[E.4.4 Added Constraints in R22-11](#page-167-1) . . . . . . . . . . . . . . . . . . 168 [E.4.5 Changed Constraints in R22-11](#page-167-2) . . . . . . . . . . . . . . . . 168 [E.4.6 Deleted Constraints in R22-11](#page-167-3) . . . . . . . . . . . . . . . . . 168

[to AUTOSAR Release R23-11.](#page-167-4) . . . . . . . . . . . . . . . . . . . . . . 168 [E.5.1 Added Specification Items in R23-11](#page-167-5) . . . . . . . . . . . . . . 168 [E.5.2 Changed Specification Items in R23-11](#page-168-0) . . . . . . . . . . . . 169 [E.5.3 Deleted Specification Items in R23-11](#page-169-0) . . . . . . . . . . . . . 170 [E.5.4 Added Constraints in R23-11](#page-172-0) . . . . . . . . . . . . . . . . . . 173 [E.5.5 Changed Constraints in R23-11](#page-172-1) . . . . . . . . . . . . . . . . 173 [E.5.6 Deleted Constraints in R23-11](#page-173-0) . . . . . . . . . . . . . . . . . 174

[to AUTOSAR Release R24-11.](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . 175 [E.6.1 Added Specification Items in R24-11](#page-174-1) . . . . . . . . . . . . . . 175 [E.6.2 Changed Specification Items in R24-11](#page-176-0) . . . . . . . . . . . . 177 [E.6.3 Deleted Specification Items in R24-11](#page-179-0) . . . . . . . . . . . . . 180 [E.6.4 Added Constraints in R24-11](#page-179-1) . . . . . . . . . . . . . . . . . . 180 [E.6.5 Changed Constraints in R24-11](#page-179-2) . . . . . . . . . . . . . . . . 180 [E.6.6 Deleted Constraints in R24-11](#page-179-3) . . . . . . . . . . . . . . . . . 180

[E.5 Constraint and Specification Item History of this document according](#page-167-4)

[E.6 Constraint and Specification Item History of this document according](#page-174-0)

8 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**1 Introduction and functional overview**

dynamic nature of the [AUTOSAR Adaptive Platform](#page-9-1).

• Receiving and buffering software updates

• Validating the outcome of a software update

[Management](#page-9-2) does not have to be located on the same ECU.

for:

tion

ure

above.

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-9-1) Services. [Update and Configuration Man](#page-9-2)[agement](#page-9-2) has the responsibility of installing, updating and removing software on an [AUTOSAR Adaptive Platform](#page-9-1) in a safe and secure way while not sacrificing the

The [Update and Configuration Management](#page-9-2) functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-9-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-9-1)[form](#page-9-1), the [Update and Configuration Management](#page-9-2) is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-9-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined

In order to allow flexibility in how [Update and Configuration Management](#page-9-2) is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster [Update and Configuration](#page-9-2)

9 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

<span id="page-9-10"></span>Application Error Errors returned by UCM

<span id="page-9-23"></span>MDF Module Description File

<span id="page-9-22"></span>RDF Root Description File

technical term. And to refer to the correct document.

<span id="page-9-3"></span><span id="page-9-1"></span>Adaptive Application see [\[1\]](#page-11-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-11-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-11-3) AUTOSAR Glossary

Electronic Control Unit see [\[1\]](#page-11-3) AUTOSAR Glossary Executable see [\[1\]](#page-11-3) AUTOSAR Glossary

<span id="page-9-6"></span><span id="page-9-5"></span>Functional Cluster see [\[1\]](#page-11-3) AUTOSAR Glossary Machine see [\[1\]](#page-11-3) AUTOSAR Glossary

Manifest see [\[1\]](#page-11-3) AUTOSAR Glossary

<span id="page-9-14"></span><span id="page-9-4"></span>Communication Management see [\[2\]](#page-11-4) AUTOSAR Communication Management

<span id="page-9-13"></span><span id="page-9-11"></span>Execution Management see [\[3\]](#page-11-5) AUTOSAR Execution Management Function Group see [\[4\]](#page-11-6) AUTOSAR State Management

<span id="page-9-12"></span>MachineFG see [\[3\]](#page-11-5) AUTOSAR Execution Management

<span id="page-9-18"></span>Platform Health Management see [\[5\]](#page-11-7) AUTOSAR Platform Health Management

10 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Term Description**

<span id="page-9-17"></span>Boot options Boot Manager Configuration

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the UCM module

<span id="page-9-16"></span>Dependency check Verification method proving that all configured dependencies will

<span id="page-9-20"></span><span id="page-9-15"></span>D-PDU API Diagnostic Protocol Data Unit Application Programming Interface Integrity check Verification method proving there has not been any alteration of

OTA Client OTA Client is an[Adaptive Application](#page-9-3) in communication with Backend Over The Air

Vehicle Driver Application Vehicle Driver Application is an [Adaptive Application](#page-9-3) in

<span id="page-9-7"></span>V-UCM V-UCM is distributing packages and coordinating an update cam-

<span id="page-9-8"></span>update cycle Refers to the recurring traversal of the Preparation, Activation

<span id="page-9-9"></span>UCM Client The application using the provided Service Interface of UCM e.g.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

OTA Client or V-UCM.

ters) update as specified in this document.

paign in a vehicle

communication with Vehicle Driver Human to Machine Interface

and Cleanup Phases of a software (one or more Software Clus-

the artefact content

be fulfilled after finishing the activation.

<span id="page-9-19"></span>Backend Backend is a server hosting Software Packages

DM AUTOSAR Adaptive Diagnostic Management

<span id="page-9-21"></span>MVCI Modular Vehicle Communication Interface

<span id="page-9-2"></span>UCM Update and Configuration Management VCI Vehicle Communication Interface

Management

Service see [\[1\]](#page-11-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-11-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-11-3) AUTOSAR Glossary Software Cluster see [\[1\]](#page-11-3) AUTOSAR Glossary Software Package see [\[1\]](#page-11-3) AUTOSAR Glossary

<span id="page-10-3"></span>Vehicle Package see [\[1\]](#page-11-3) AUTOSAR Glossary Vehicle State Manager see [\[1\]](#page-11-3) AUTOSAR Glossary

<span id="page-10-2"></span><span id="page-10-1"></span><span id="page-10-0"></span>State Management see [\[4\]](#page-11-6) AUTOSAR State Management

**Table 2.2: Reference to Technical Terms**

11 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-4"></span>[2] Specification of Communication Management

AUTOSAR\_AP\_SWS\_ExecutionManagement

AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-11-7"></span>[5] Specification of Platform Health Management

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-11-11"></span>[9] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_SWS\_Persistency

<span id="page-11-5"></span>[3] Specification of Execution Management

<span id="page-11-6"></span>[4] Specification of State Management

AUTOSAR\_AP\_RS\_General

<span id="page-11-13"></span>[11] Specification of Manifest

<span id="page-11-14"></span>[12] Specification of Persistency

<span id="page-11-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-11-1)

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-11-9"></span>[7] Explanation of Adaptive Platform Software Architecture

<span id="page-11-10"></span>[8] Requirements on Update and Configuration Management AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

<span id="page-11-12"></span>[10] Specification of Vehicle Update and Configuration Management

AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

12 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-11-8"></span>[6] General Requirements specific to Adaptive Platform

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

Management

<span id="page-12-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-9-2).

AUTOSAR provides a general specification [\[6\]](#page-11-8) which is also applicable for [UCM](#page-9-2). The specification RS General shall be considered as additional and required specification

13 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-13-0"></span>**4 Constraints and assumptions**

[UCM](#page-9-2) is not responsible to initiate the update process. [UCM](#page-9-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR](#page-9-1)

The [UCM](#page-9-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-9-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-9-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-9-1). [UCM](#page-9-2) can update [Adaptive Applications](#page-9-3), the [AUTOSAR Adaptive Platform](#page-9-1) itself, including all functional clusters and the under-

The [UCM](#page-9-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The possibility to restart a specific application instead of a [Machine](#page-9-5) reboot depends of the kind of update and application, is therefore implementation specific and is defined

The [Software Cluster](#page-10-1) metadata (like versions, etc.) managed by [UCM](#page-9-2) can get out of sync if [Software Cluster](#page-10-1)s are updated without involvement of [UCM](#page-9-2), the information reported by [UCM](#page-9-2) is then inconsistent. Moreover, [UCM](#page-9-2) cannot protect against downgrading of a [Software Cluster](#page-10-1) if there are alternative ways to update this

14 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Adaptive Platforms](#page-9-1) or [AUTOSAR Classic Platforms](#page-9-4) within the vehicle.

have to be transferred to [UCM](#page-9-2) by using the provided ara::com interface.

[UCM](#page-9-2) does only support updates through its ARA::COM service interface.

<span id="page-13-1"></span>**4.1 Known Limitations**

lying OS.

tween [UCM](#page-9-2) and its user.

[Software Cluster](#page-10-1).

No restrictions to applicability.

in the [Software Package](#page-10-0) manifest.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

Management

<span id="page-14-0"></span>**5 Dependencies to other functional clusters**

and Configuration Management.

[form](#page-9-1) is provided in [\[7\]](#page-11-9).

**tional Clusters**

the [AUTOSAR Adaptive Platform](#page-9-1).

<span id="page-14-1"></span>**5.1 Provided Interfaces**

This chapter provides an overview of the dependencies to other Functional Clusters in the [AUTOSAR Adaptive Platform](#page-9-1). Section [5.1](#page-14-1) ["Provided Interfaces"](#page-14-1) lists the interfaces provided by Update and Configuration Management to other Functional Clusters. Section [5.2](#page-15-0) ["Required Interfaces"](#page-15-0) lists the interfaces required by Update

A detailed technical architecture documentation of the [AUTOSAR Adaptive Plat-](#page-9-1)

«aapFunctionalCluster» Vehicle Update and Configuration Management

«aapAPI,aapAraComServiceInterface» Update and Configuration Management:: PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

daemon-based

+ CurrentStatus

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId() + GetProgress() + GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + ProcessSwPackage() + RegisterSoftwarePackage() + RevertProcessedSwPackages()

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

<span id="page-14-2"></span>**Figure 5.1: Interfaces provided by Update and Configuration Management to other Func-**

Figure [5.1](#page-14-2) shows interfaces provided by Update and Configuration Management to other Functional Clusters within the [AUTOSAR Adaptive Platform](#page-9-1). [Table](#page-0-0) [5.1](#page-0-0) provides a complete list of interfaces provided to other Functional Clusters within

15 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

daemon-based

+ Rollback() + TransferData() + TransferExit() + TransferStart() Management

This interface is used to control different Update and Configuration Management instances and e.g., applications implementing the same interface located within the vehicle that act as an adapter to install software packages on third-party systems. Vehicle Update and Configuration Management is able to differentiate between the service instances by matching the result of GetId with an ID provided in a Software Package.

> «aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

*Interface Functional Cluster Purpose*

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Update and Configuration Management

> + DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

**Figure 5.2: Interfaces required by Update and Configuration Management from other**

16 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

PackageManagement Vehicle Update and Configuration Management

<span id="page-15-0"></span>**5.2 Required Interfaces**

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

daemon-based

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

<span id="page-15-1"></span>daemon-based

**Functional Clusters**

Management

«aapAPI,aapNativeInterface» Logger

«aapFunctionalCluster» Update and Configuration Management

«use» «use»

+ Create()

daemon-based

<span id="page-16-0"></span>**Figure 5.3: Interfaces required by Update and Configuration Management from other**

«aapFunctionalCluster» Update and Configuration Management

«aapRequiredPort» «use»

<span id="page-16-1"></span>**Figure 5.4: Interfaces required by Update and Configuration Management from other**

Figures [5.2,](#page-15-1) [5.3,](#page-16-0) and [5.4](#page-16-1) show interfaces required by Update and Configuration Management from other Functional Clusters within the [AUTOSAR Adaptive Plat](#page-9-1)[form](#page-9-1). [Table](#page-0-0) [5.2](#page-0-0) provides a complete list of required interfaces from other Functional

17 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

«aapFunctionalClust... Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalCluster» Log and Trace

daemon-based

«aapFunctionalCluster» State Management

«aapProvidedPort»

«aapAraComServiceInterface,aapIn... UpdateRequest «aapAccessControlled, aapServiceF...

«use»

«aapAccessControlled, aapService...

+ ResetMachineNotifier

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

Clusters within the [AUTOSAR Adaptive Platform](#page-9-1).

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

**Functional Clusters**

**Functional Clusters**

daemon-based

Management

inside Update and Configuration Management to report their execution state to Execution Management.

authenticity of Software Packages.

this interface to log standardized messages.

process(es) of Update and Configuration

of the Adaptive Platform during an update.

this interface to get latest timestamp.

Configuration Management.

ExecutionClient This interface shall be used by the daemon process(es)

SupervisedEntity This interface should be used to supervise the daemon

Management.

*Functional Cluster Interface Purpose*

<span id="page-17-0"></span>**5.3 Interfaces to Adaptive State Management**

the newly installed, updated or removed software.

from [State Management](#page-10-2)), before starting the update.

Execution Management

Platform Health Management

Cryptography CryptoStack This interface may be used e.g., to verify the integrity and

Log and Trace Logger Update and Configuration Management shall use

State Management UpdateRequest This interface is used to interact with State Management

Time Synchronization SynchronizedTimeBaseConsumer Update and Configuration Management shall use

**Table 5.2: Interfaces required from other Functional Clusters**

[UCM](#page-9-2) relies on [State Management](#page-10-2) and its provided UpdateRequest Service Interface to perform the necessary Function Group state changes needed to activate

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine state, by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The [Adaptive Application](#page-9-3) accessing the [UCM](#page-9-2), should make sure that the platform is switched to this state (using interfaces

18 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Persistency FileStorage Used to store files of received software packages. Persistency KeyValueStorage Used to store the internal state of Update and

Management

<span id="page-18-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[8\]](#page-11-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_UCM\\_00202\]](#page-71-3)

[\[SWS\\_UCM\\_00408\]](#page-73-2)

[\[SWS\\_UCM\\_00242\]](#page-55-1)

[\[SWS\\_UCM\\_00392\]](#page-45-1)

[\[SWS\\_UCM\\_00401\]](#page-74-2) [\[SWS\\_UCM\\_00402\]](#page-74-3) [\[SWS\\_UCM\\_00403\]](#page-72-3) [\[SWS\\_UCM\\_00404\]](#page-73-1) [\[SWS\\_UCM\\_00405\]](#page-74-4) [\[SWS\\_UCM\\_00407\]](#page-72-4)

[\[SWS\\_UCM\\_00001\]](#page-44-1) [\[SWS\\_UCM\\_00017\]](#page-47-0) [\[SWS\\_UCM\\_00073\]](#page-105-2) [\[SWS\\_UCM\\_00099\]](#page-33-1) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00137\]](#page-45-0) [\[SWS\\_UCM\\_00165\]](#page-43-1) [\[SWS\\_UCM\\_00240\]](#page-58-2) [\[SWS\\_UCM\\_00266\]](#page-60-1) [\[SWS\\_UCM\\_00305\]](#page-32-1) [\[SWS\\_UCM\\_00343\]](#page-106-0) [\[SWS\\_UCM\\_00391\]](#page-44-2)

[\[SWS\\_UCM\\_00004\]](#page-69-1) [\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00069\]](#page-37-1) [\[SWS\\_UCM\\_00071\]](#page-92-2) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00078\]](#page-97-2) [\[SWS\\_UCM\\_00079\]](#page-97-3) [\[SWS\\_UCM\\_00112\]](#page-30-0) [\[SWS\\_UCM\\_00130\]](#page-30-1) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00175\]](#page-93-2) [\[SWS\\_UCM\\_00176\]](#page-93-3) [\[SWS\\_UCM\\_00185\]](#page-70-1) [\[SWS\\_UCM\\_00311\]](#page-70-2) [\[SWS\\_UCM\\_00312\]](#page-101-2) [\[SWS\\_UCM\\_00319\]](#page-30-2) [\[SWS\\_UCM\\_00330\]](#page-37-2) [\[SWS\\_UCM\\_00343\]](#page-106-0) [\[SWS\\_UCM\\_00357\]](#page-115-0) [\[SWS\\_UCM\\_00358\]](#page-116-0) [\[SWS\\_UCM\\_00362\]](#page-91-3)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-30-3) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-139-1) [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-31-1)

[\[SWS\\_UCM\\_00342\]](#page-53-0)

[\[SWS\\_UCM\\_00349\]](#page-111-0)

[\[SWS\\_UCM\\_00017\]](#page-47-0) [\[SWS\\_UCM\\_00073\]](#page-105-2) [\[SWS\\_UCM\\_00165\]](#page-43-1) [\[SWS\\_UCM\\_00190\]](#page-71-4) [\[SWS\\_UCM\\_00257\]](#page-33-2) [\[SWS\\_UCM\\_00306\]](#page-32-2)

[\[SWS\\_UCM\\_00001\]](#page-44-1) [\[SWS\\_UCM\\_00073\]](#page-105-2) [\[SWS\\_UCM\\_00137\]](#page-45-0) [\[SWS\\_UCM\\_00165\]](#page-43-1) [\[SWS\\_UCM\\_00184\]](#page-31-2) [\[SWS\\_UCM\\_00266\]](#page-60-1) [\[SWS\\_UCM\\_00273\]](#page-31-3) [\[SWS\\_UCM\\_00343\]](#page-106-0) [\[SWS\\_UCM\\_00391\]](#page-44-2) [\[SWS\\_UCM\\_00392\]](#page-45-1)

[\[SWS\\_UCM\\_00184\]](#page-31-2) [\[SWS\\_UCM\\_00273\]](#page-31-3)

[\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00079\]](#page-97-3) [\[SWS\\_UCM\\_00092\]](#page-42-1) [\[SWS\\_UCM\\_00098\]](#page-40-0) [\[SWS\\_UCM\\_00136\]](#page-119-0) [\[SWS\\_UCM\\_00200\]](#page-44-3) [\[SWS\\_UCM\\_00393\]](#page-92-3) [\[SWS\\_UCM\\_00394\]](#page-91-4)

ment this means that this requirement is not fulfilled by this document.

<span id="page-18-9"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_UCM\\_00399\]](#page-72-2) [\[SWS\\_UCM\\_00400\]](#page-73-0)

**Requirement Description Satisfied by**

and control multiple sets of

information for an AUTOSAR Adaptive Platform

software on Adaptive Platform

software on AUTOSAR Adaptive

data owned by uninstalled software is

authenticity and integrity using strong

5

19 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

cryptographic techniques

software on AUTOSAR Adaptive

a Trusted Platform.

<span id="page-18-8"></span>**[RS\_EM\_00014]** Execution Management shall support

<span id="page-18-7"></span>**[RS\_SM\_00001]** State Management shall coordinate

<span id="page-18-4"></span>**[RS\_UCM\_00001]** UCM shall support installing new

Applications.

Platform

<span id="page-18-1"></span>**[RS\_UCM\_00002]** UCM shall support reporting version

<span id="page-18-5"></span>**[RS\_UCM\_00003]** UCM shall support updating installed

Platform

<span id="page-18-2"></span>**[RS\_UCM\_00005]** UCM shall make sure that persistent

deleted

<span id="page-18-6"></span>**[RS\_UCM\_00006]** UCM shall verify Software Package

<span id="page-18-3"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling

Management

[\[SWS\\_UCM\\_00026\]](#page-54-1) [\[SWS\\_UCM\\_00027\]](#page-52-0) [\[SWS\\_UCM\\_00136\]](#page-119-0) [\[SWS\\_UCM\\_00161\]](#page-47-1) [\[SWS\\_UCM\\_00231\]](#page-48-0) [\[SWS\\_UCM\\_00260\]](#page-62-0) [\[SWS\\_UCM\\_00313\]](#page-102-2) [\[SWS\\_UCM\\_00314\]](#page-102-3) [\[SWS\\_UCM\\_00315\]](#page-104-2) [\[SWS\\_UCM\\_00316\]](#page-104-3) [\[SWS\\_UCM\\_00317\]](#page-103-2) [\[SWS\\_UCM\\_00318\]](#page-103-3)

[\[SWS\\_UCM\\_00005\]](#page-55-2) [\[SWS\\_UCM\\_00024\]](#page-46-1) [\[SWS\\_UCM\\_00107\]](#page-52-1) [\[SWS\\_UCM\\_00110\]](#page-55-3) [\[SWS\\_UCM\\_00111\]](#page-64-0) [\[SWS\\_UCM\\_00126\]](#page-63-0) [\[SWS\\_UCM\\_00127\]](#page-65-1) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00146\]](#page-65-2) [\[SWS\\_UCM\\_00155\]](#page-64-1) [\[SWS\\_UCM\\_00162\]](#page-65-3) [\[SWS\\_UCM\\_00163\]](#page-65-4) [\[SWS\\_UCM\\_00164\]](#page-65-5) [\[SWS\\_UCM\\_00264\]](#page-64-2) [\[SWS\\_UCM\\_00282\]](#page-56-1) [\[SWS\\_UCM\\_00299\]](#page-55-4) [\[SWS\\_UCM\\_00302\]](#page-56-2) [\[SWS\\_UCM\\_00353\]](#page-113-0) [\[SWS\\_UCM\\_00371\]](#page-53-1) [\[SWS\\_UCM\\_00374\]](#page-85-3)

[\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00069\]](#page-37-1) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00079\]](#page-97-3) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00330\]](#page-37-2) [\[SWS\\_UCM\\_00343\]](#page-106-0) [\[SWS\\_UCM\\_00393\]](#page-92-3) [\[SWS\\_UCM\\_00394\]](#page-91-4)

[\[SWS\\_UCM\\_00030\]](#page-70-3) [\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00078\]](#page-97-2) [\[SWS\\_UCM\\_00079\]](#page-97-3) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00185\]](#page-70-1) [\[SWS\\_UCM\\_00191\]](#page-23-2) [\[SWS\\_UCM\\_00192\]](#page-23-3) [\[SWS\\_UCM\\_00193\]](#page-24-0) [\[SWS\\_UCM\\_00194\]](#page-24-1) [\[SWS\\_UCM\\_00195\]](#page-23-4) [\[SWS\\_UCM\\_00196\]](#page-24-2) [\[SWS\\_UCM\\_00197\]](#page-24-3) [\[SWS\\_UCM\\_00198\]](#page-25-1) [\[SWS\\_UCM\\_00199\]](#page-25-2) [\[SWS\\_UCM\\_00286\]](#page-24-4) [\[SWS\\_UCM\\_00287\]](#page-25-3) [\[SWS\\_UCM\\_00311\]](#page-70-2) [\[SWS\\_UCM\\_00312\]](#page-101-2) [\[SWS\\_UCM\\_00356\]](#page-115-1) [\[SWS\\_UCM\\_00359\]](#page-116-1) [\[SWS\\_UCM\\_00360\]](#page-117-0) [\[SWS\\_UCM\\_00393\]](#page-92-3) [\[SWS\\_UCM\\_00394\]](#page-91-4)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-30-3) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-139-1)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-30-3) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-139-1) [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-31-1)

[\[SWS\\_UCM\\_00029\]](#page-48-1) [\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00079\]](#page-97-3) [\[SWS\\_UCM\\_00092\]](#page-42-1) [\[SWS\\_UCM\\_00104\]](#page-48-2) [\[SWS\\_UCM\\_00136\]](#page-119-0) [\[SWS\\_UCM\\_00207\]](#page-39-0) [\[SWS\\_UCM\\_00213\]](#page-42-2) [\[SWS\\_UCM\\_00267\]](#page-48-3) [\[SWS\\_UCM\\_00393\]](#page-92-3)

[\[SWS\\_UCM\\_00007\]](#page-35-0) [\[SWS\\_UCM\\_00008\]](#page-36-0) [\[SWS\\_UCM\\_00010\]](#page-36-1) [\[SWS\\_UCM\\_00087\]](#page-41-1) [\[SWS\\_UCM\\_00088\]](#page-35-1) [\[SWS\\_UCM\\_00136\]](#page-119-0) [\[SWS\\_UCM\\_00140\]](#page-38-1) [\[SWS\\_UCM\\_00145\]](#page-36-2) [\[SWS\\_UCM\\_00206\]](#page-39-1) [\[SWS\\_UCM\\_00217\]](#page-48-4) [\[SWS\\_UCM\\_00243\]](#page-39-2) [\[SWS\\_UCM\\_00275\]](#page-38-2) [\[SWS\\_UCM\\_00276\]](#page-41-2) [\[SWS\\_UCM\\_00283\]](#page-42-3) [\[SWS\\_UCM\\_00289\]](#page-39-3) [\[SWS\\_UCM\\_00305\]](#page-32-1)

[\[SWS\\_UCM\\_00136\]](#page-119-0) [\[SWS\\_UCM\\_00204\]](#page-39-4) [\[SWS\\_UCM\\_00205\]](#page-39-5) [\[SWS\\_UCM\\_00243\]](#page-39-2)

[\[SWS\\_UCM\\_00329\]](#page-32-3)

[\[SWS\\_UCM\\_00394\]](#page-91-4) [\[SWS\\_UCM\\_CONSTR\\_00012\]](#page-29-1)

[\[SWS\\_UCM\\_00363\]](#page-54-2)

4

**Requirement Description Satisfied by**

dependencies are fulfilled

mechanism in case of failed

Software Packages downloaded for AUTOSAR Adaptive Platform

versions which have been installed and will be activated when new versions are activated

transferred Software Package

resources to receive, process and store the Software Package and

of data has been transferred for the

5

20 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Software Package

<span id="page-19-6"></span>**[RS\_UCM\_00007]** UCM shall check that software

<span id="page-19-5"></span>**[RS\_UCM\_00008]** UCM shall support a recovery

<span id="page-19-2"></span>**[RS\_UCM\_00010]** UCM shall support reporting of

<span id="page-19-0"></span>**[RS\_UCM\_00011]** UCM shall support reporting software

<span id="page-19-1"></span>**[RS\_UCM\_00012]** UCM shall check the consistency of

<span id="page-19-3"></span>**[RS\_UCM\_00013]** UCM shall check that it has enough

<span id="page-19-4"></span>**[RS\_UCM\_00014]** UCM shall check that correct amount

associated data

activation

Management

[\[SWS\\_UCM\\_00020\]](#page-58-3) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00265\]](#page-61-1) [\[SWS\\_UCM\\_00285\]](#page-48-5) [\[SWS\\_UCM\\_00331\]](#page-65-6) [\[SWS\\_UCM\\_00349\]](#page-111-0)

[\[SWS\\_UCM\\_00021\]](#page-37-3) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00259\]](#page-58-4) [\[SWS\\_UCM\\_00356\]](#page-115-1) [\[SWS\\_UCM\\_00359\]](#page-116-1) [\[SWS\\_UCM\\_00360\]](#page-117-0)

[\[SWS\\_UCM\\_00007\]](#page-35-0) [\[SWS\\_UCM\\_00008\]](#page-36-0) [\[SWS\\_UCM\\_00010\]](#page-36-1) [\[SWS\\_UCM\\_00031\]](#page-91-5) [\[SWS\\_UCM\\_00075\]](#page-36-3) [\[SWS\\_UCM\\_00087\]](#page-41-1) [\[SWS\\_UCM\\_00088\]](#page-35-1) [\[SWS\\_UCM\\_00098\]](#page-40-0) [\[SWS\\_UCM\\_00140\]](#page-38-1) [\[SWS\\_UCM\\_00145\]](#page-36-2) [\[SWS\\_UCM\\_00148\]](#page-41-3) [\[SWS\\_UCM\\_00203\]](#page-39-6) [\[SWS\\_UCM\\_00204\]](#page-39-4) [\[SWS\\_UCM\\_00205\]](#page-39-5) [\[SWS\\_UCM\\_00206\]](#page-39-1) [\[SWS\\_UCM\\_00208\]](#page-38-3) [\[SWS\\_UCM\\_00212\]](#page-41-4) [\[SWS\\_UCM\\_00214\]](#page-43-2) [\[SWS\\_UCM\\_00215\]](#page-43-3) [\[SWS\\_UCM\\_00216\]](#page-37-4) [\[SWS\\_UCM\\_00275\]](#page-38-2) [\[SWS\\_UCM\\_00276\]](#page-41-2) [\[SWS\\_UCM\\_00283\]](#page-42-3) [\[SWS\\_UCM\\_00344\]](#page-107-0) [\[SWS\\_UCM\\_00345\]](#page-107-1) [\[SWS\\_UCM\\_00346\]](#page-108-0) [\[SWS\\_UCM\\_00347\]](#page-109-0) [\[SWS\\_UCM\\_00348\]](#page-110-0)

[\[SWS\\_UCM\\_00003\]](#page-45-2) [\[SWS\\_UCM\\_00167\]](#page-43-4) [\[SWS\\_UCM\\_00234\]](#page-50-1) [\[SWS\\_UCM\\_00235\]](#page-50-2) [\[SWS\\_UCM\\_00236\]](#page-51-3) [\[SWS\\_UCM\\_00237\]](#page-50-3) [\[SWS\\_UCM\\_00239\]](#page-57-2) [\[SWS\\_UCM\\_00278\]](#page-49-1) [\[SWS\\_UCM\\_00279\]](#page-50-4) [\[SWS\\_UCM\\_00351\]](#page-112-0)

[\[SWS\\_UCM\\_00022\]](#page-53-2) [\[SWS\\_UCM\\_00025\]](#page-52-2) [\[SWS\\_UCM\\_00094\]](#page-57-3) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00241\]](#page-54-3) [\[SWS\\_UCM\\_00259\]](#page-58-4) [\[SWS\\_UCM\\_00260\]](#page-62-0) [\[SWS\\_UCM\\_00280\]](#page-55-5)

[\[SWS\\_UCM\\_00018\]](#page-45-3) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00220\]](#page-51-4) [\[SWS\\_UCM\\_00341\]](#page-94-2)

[\[SWS\\_UCM\\_00019\]](#page-59-0) [\[SWS\\_UCM\\_00044\]](#page-98-2) [\[SWS\\_UCM\\_00080\]](#page-60-2) [\[SWS\\_UCM\\_00081\]](#page-60-3) [\[SWS\\_UCM\\_00083\]](#page-60-4) [\[SWS\\_UCM\\_00084\]](#page-61-2) [\[SWS\\_UCM\\_00085\]](#page-63-1) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00147\]](#page-66-1) [\[SWS\\_UCM\\_00149\]](#page-60-5) [\[SWS\\_UCM\\_00150\]](#page-49-2) [\[SWS\\_UCM\\_00151\]](#page-60-6) [\[SWS\\_UCM\\_00152\]](#page-61-3) [\[SWS\\_UCM\\_00153\]](#page-61-4) [\[SWS\\_UCM\\_00154\]](#page-62-1) [\[SWS\\_UCM\\_00166\]](#page-43-5) [\[SWS\\_UCM\\_00168\]](#page-43-6) [\[SWS\\_UCM\\_00169\]](#page-44-4) [\[SWS\\_UCM\\_00258\]](#page-33-3) [\[SWS\\_UCM\\_00293\]](#page-52-3) [\[SWS\\_UCM\\_00300\]](#page-64-3) [\[SWS\\_UCM\\_00301\]](#page-64-4) [\[SWS\\_UCM\\_00341\]](#page-94-2) [\[SWS\\_UCM\\_00361\]](#page-106-1) [\[SWS\\_UCM\\_00364\]](#page-49-3) [\[SWS\\_UCM\\_00396\]](#page-98-3)

[\[SWS\\_UCM\\_00354\]](#page-114-0)

[\[SWS\\_UCM\\_00361\]](#page-106-1)

[\[SWS\\_UCM\\_00372\]](#page-50-5)

[\[SWS\\_UCM\\_00352\]](#page-113-1)

5

21 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

4

**Requirement Description Satisfied by**

after Software Package processing has finished

application has been installed, updated or uninstalled

transfers multiple Software

update or install operation

installed or updated Software

progress of the update

<span id="page-20-5"></span>**[RS\_UCM\_00015]** UCM shall remove all unneeded data

<span id="page-20-2"></span>**[RS\_UCM\_00018]** UCM shall announce when an

<span id="page-20-1"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

Packages

<span id="page-20-3"></span>**[RS\_UCM\_00020]** UCM shall support cancellation of an

<span id="page-20-6"></span>**[RS\_UCM\_00021]** UCM shall support atomic activation of

Clusters

<span id="page-20-4"></span>**[RS\_UCM\_00023]** UCM shall provide an interface to read

<span id="page-20-0"></span>**[RS\_UCM\_00024]** UCM shall provide an interface to read the state of UCM

Management

[\[SWS\\_UCM\\_00007\]](#page-35-0) [\[SWS\\_UCM\\_00008\]](#page-36-0) [\[SWS\\_UCM\\_00010\]](#page-36-1) [\[SWS\\_UCM\\_00031\]](#page-91-5) [\[SWS\\_UCM\\_00032\]](#page-94-3) [\[SWS\\_UCM\\_00087\]](#page-41-1) [\[SWS\\_UCM\\_00088\]](#page-35-1) [\[SWS\\_UCM\\_00098\]](#page-40-0) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00140\]](#page-38-1) [\[SWS\\_UCM\\_00145\]](#page-36-2) [\[SWS\\_UCM\\_00165\]](#page-43-1) [\[SWS\\_UCM\\_00166\]](#page-43-5) [\[SWS\\_UCM\\_00167\]](#page-43-4) [\[SWS\\_UCM\\_00168\]](#page-43-6) [\[SWS\\_UCM\\_00169\]](#page-44-4) [\[SWS\\_UCM\\_00206\]](#page-39-1) [\[SWS\\_UCM\\_00217\]](#page-48-4) [\[SWS\\_UCM\\_00219\]](#page-47-2) [\[SWS\\_UCM\\_00243\]](#page-39-2) [\[SWS\\_UCM\\_00272\]](#page-35-2) [\[SWS\\_UCM\\_00275\]](#page-38-2) [\[SWS\\_UCM\\_00276\]](#page-41-2) [\[SWS\\_UCM\\_00283\]](#page-42-3) [\[SWS\\_UCM\\_00294\]](#page-40-1) [\[SWS\\_UCM\\_00344\]](#page-107-0) [\[SWS\\_UCM\\_00345\]](#page-107-1) [\[SWS\\_UCM\\_00346\]](#page-108-0) [\[SWS\\_UCM\\_00347\]](#page-109-0) [\[SWS\\_UCM\\_00348\]](#page-110-0)

[\[SWS\\_UCM\\_00017\]](#page-47-0) [\[SWS\\_UCM\\_00044\]](#page-98-2) [\[SWS\\_UCM\\_00122\]](#page-28-1) [\[SWS\\_UCM\\_00184\]](#page-31-2) [\[SWS\\_UCM\\_00218\]](#page-47-3) [\[SWS\\_UCM\\_00219\]](#page-47-2) [\[SWS\\_UCM\\_00240\]](#page-58-2) [\[SWS\\_UCM\\_00257\]](#page-33-2) [\[SWS\\_UCM\\_00258\]](#page-33-3) [\[SWS\\_UCM\\_00261\]](#page-62-2) [\[SWS\\_UCM\\_00262\]](#page-83-3) [\[SWS\\_UCM\\_00263\]](#page-62-3) [\[SWS\\_UCM\\_00265\]](#page-61-1) [\[SWS\\_UCM\\_00273\]](#page-31-3) [\[SWS\\_UCM\\_00277\]](#page-46-2) [\[SWS\\_UCM\\_00281\]](#page-54-4) [\[SWS\\_UCM\\_00349\]](#page-111-0) [\[SWS\\_UCM\\_00350\]](#page-112-1) [\[SWS\\_UCM\\_00364\]](#page-49-3) [\[SWS\\_UCM\\_00373\]](#page-62-4)

[\[SWS\\_UCM\\_00157\]](#page-67-1) [\[SWS\\_UCM\\_00158\]](#page-68-2) [\[SWS\\_UCM\\_00270\]](#page-68-3) [\[SWS\\_UCM\\_00302\]](#page-56-2)

[\[SWS\\_UCM\\_00100\]](#page-33-4) [\[SWS\\_UCM\\_00245\]](#page-28-2) [\[SWS\\_UCM\\_00306\]](#page-32-2) [\[SWS\\_UCM\\_00342\]](#page-53-0)

[\[SWS\\_UCM\\_00101\]](#page-33-5) [\[SWS\\_UCM\\_00245\]](#page-28-2)

[\[SWS\\_UCM\\_00107\]](#page-52-1) [\[SWS\\_UCM\\_00111\]](#page-64-0) [\[SWS\\_UCM\\_00126\]](#page-63-0) [\[SWS\\_UCM\\_00127\]](#page-65-1) [\[SWS\\_UCM\\_00146\]](#page-65-2) [\[SWS\\_UCM\\_00155\]](#page-64-1) [\[SWS\\_UCM\\_00162\]](#page-65-3) [\[SWS\\_UCM\\_00163\]](#page-65-4) [\[SWS\\_UCM\\_00164\]](#page-65-5) [\[SWS\\_UCM\\_00260\]](#page-62-0) [\[SWS\\_UCM\\_00264\]](#page-64-2) [\[SWS\\_UCM\\_00352\]](#page-113-1) [\[SWS\\_UCM\\_00370\]](#page-64-5) [\[SWS\\_UCM\\_00374\]](#page-85-3)

[\[SWS\\_UCM\\_00103\]](#page-70-4) [\[SWS\\_UCM\\_00190\]](#page-71-4)

[\[SWS\\_UCM\\_00115\]](#page-68-4) [\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00132\]](#page-99-2) [\[SWS\\_UCM\\_00133\]](#page-100-2) [\[SWS\\_UCM\\_00134\]](#page-100-3) [\[SWS\\_UCM\\_00135\]](#page-101-3) [\[SWS\\_UCM\\_00160\]](#page-69-2) [\[SWS\\_UCM\\_00271\]](#page-69-3) [\[SWS\\_UCM\\_00292\]](#page-69-4) [\[SWS\\_UCM\\_00355\]](#page-114-1)

[\[SWS\\_UCM\\_00320\]](#page-81-3) [\[SWS\\_UCM\\_00321\]](#page-83-4) [\[SWS\\_UCM\\_00322\]](#page-83-5) [\[SWS\\_UCM\\_00323\]](#page-81-4) [\[SWS\\_UCM\\_00324\]](#page-84-2) [\[SWS\\_UCM\\_00325\]](#page-81-5) [\[SWS\\_UCM\\_00326\]](#page-82-2) [\[SWS\\_UCM\\_00327\]](#page-82-3) [\[SWS\\_UCM\\_00366\]](#page-85-4) [\[SWS\\_UCM\\_00367\]](#page-85-5) [\[SWS\\_UCM\\_00368\]](#page-56-3) [\[SWS\\_UCM\\_00369\]](#page-56-4)

[\[SWS\\_UCM\\_00375\]](#page-84-3)

[\[SWS\\_UCM\\_00396\]](#page-98-3)

[\[SWS\\_UCM\\_00342\]](#page-53-0)

4

**Requirement Description Satisfied by**

Software Package data

Software Packages, updates and removal of existing Software Packages sequentially

from unexpected interruption.

underlying Operating System

updated software during activation

arbitrary previous version of an Adaptive Application or the Adaptive

<span id="page-21-9"></span>**[RS\_UCM\_00044]** UCM Initialization [\[SWS\\_UCM\\_00274\]](#page-71-5)

<span id="page-21-5"></span>**[RS\_UCM\_00045]** UCM shall report production errors [\[SWS\\_UCM\\_00302\]](#page-56-2) [\[SWS\\_UCM\\_00303\]](#page-69-5)

5

22 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

return UCM's action history

Functional Clusters

<span id="page-21-3"></span>**[RS\_UCM\_00025]** UCM shall support receiving of

<span id="page-21-0"></span>**[RS\_UCM\_00026]** UCM shall process installation of new

<span id="page-21-6"></span>**[RS\_UCM\_00027]** UCM shall be able to safely recover

<span id="page-21-1"></span>**[RS\_UCM\_00028]** UCM shall support updating

<span id="page-21-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-21-4"></span>**[RS\_UCM\_00030]** UCM shall be able to verify the

<span id="page-21-8"></span>**[RS\_UCM\_00031]** UCM shall prevent installation of

<span id="page-21-7"></span>**[RS\_UCM\_00032]** UCM shall provide an interface to

Platform

Management

[\[SWS\\_UCM\\_00332\]](#page-75-0) [\[SWS\\_UCM\\_00333\]](#page-75-1) [\[SWS\\_UCM\\_00334\]](#page-75-2) [\[SWS\\_UCM\\_00335\]](#page-75-3) [\[SWS\\_UCM\\_00336\]](#page-75-4) [\[SWS\\_UCM\\_00337\]](#page-75-5) [\[SWS\\_UCM\\_00338\]](#page-76-0) [\[SWS\\_UCM\\_00339\]](#page-76-1) [\[SWS\\_UCM\\_00340\]](#page-76-2) [\[SWS\\_UCM\\_00376\]](#page-76-3) [\[SWS\\_UCM\\_00377\]](#page-77-0) [\[SWS\\_UCM\\_00378\]](#page-77-1) [\[SWS\\_UCM\\_00379\]](#page-78-0) [\[SWS\\_UCM\\_00380\]](#page-78-1) [\[SWS\\_UCM\\_00381\]](#page-79-0) [\[SWS\\_UCM\\_00382\]](#page-79-1) [\[SWS\\_UCM\\_00383\]](#page-79-2) [\[SWS\\_UCM\\_00384\]](#page-80-2)

[\[SWS\\_UCM\\_00385\]](#page-66-2) [\[SWS\\_UCM\\_00386\]](#page-66-3) [\[SWS\\_UCM\\_00387\]](#page-66-4) [\[SWS\\_UCM\\_00388\]](#page-66-5) [\[SWS\\_UCM\\_00389\]](#page-67-2) [\[SWS\\_UCM\\_00390\]](#page-67-3) [\[SWS\\_UCM\\_00397\]](#page-117-1) [\[SWS\\_UCM\\_00398\]](#page-117-2)

[\[SWS\\_UCM\\_00313\]](#page-102-2) [\[SWS\\_UCM\\_00314\]](#page-102-3) [\[SWS\\_UCM\\_00315\]](#page-104-2) [\[SWS\\_UCM\\_00316\]](#page-104-3) [\[SWS\\_UCM\\_00317\]](#page-103-2) [\[SWS\\_UCM\\_00318\]](#page-103-3)

[\[SWS\\_UCM\\_00309\]](#page-90-2)

[\[SWS\\_UCM\\_00173\]](#page-90-3)

[\[SWS\\_UCM\\_00200\]](#page-44-3)

4

**Table 6.1: Requirements Tracing**

23 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Requirement Description Satisfied by**

update in a vehicle across multiple Electronic Control Units

communication services for interacting with UCMs

perform any modification to the

compromised Vehicle Packages

<span id="page-22-2"></span>**[RS\_UCM\_00046]** UCM shall support standardized trace points

<span id="page-22-1"></span>**[RS\_UCM\_00047]** UCM Support for Update Suspend and Resume.

<span id="page-22-4"></span>**[RS\_VUCM\_00035]** V-UCM shall coordinate software

<span id="page-22-5"></span>**[RS\_VUCM\_00037]** V-UCM shall ensure it is safe to

vehicle

<span id="page-22-0"></span>**[RS\_VUCM\_00039]** V-UCM shall prevent processing of

<span id="page-22-3"></span>**[RS\_VUCM\_00036]** V-UCM shall use platform

Management

RevertProcessedSwPackages

kRolledBack)

ProcessSwPackage

<span id="page-23-0"></span>**7 Functional specification**

ADDED PRESENT

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

[Platform](#page-9-1) and before activation is finished.c

UPDATING

Finish (from kRolledBack)

ProcessSwPackage Finish RevertProcessedSwPackages

<span id="page-23-5"></span>Finish Finish (from

**Figure 7.1: State Machine for a [Software Cluster](#page-10-1)**

The state machine in Fig. [7.1](#page-23-5) describes the life-cycle states of a [Software Cluster](#page-10-1).

dA [Software Cluster](#page-10-1) state shall be [kAdded](#page-96-4) after the [Software Cluster](#page-10-1) is successfully processed with [ProcessSwPackage](#page-111-1) method call on the [AUTOSAR Adap](#page-9-1)[tive Platform](#page-9-1) and if it was not previously present in the [AUTOSAR Adaptive](#page-9-1)

<span id="page-23-3"></span>**[SWS\_UCM\_00192] [Software Cluster](#page-10-1) life-cycle state transition from [kAdded](#page-96-4)**

dA [Software Cluster](#page-10-1) state shall change from [kAdded](#page-96-4) to [kPresent](#page-96-5) after a successful activation of a newly added [Software Cluster](#page-10-1) with [Finish](#page-114-2) method call.c

dA [Software Cluster](#page-10-1) state shall be [kUpdating](#page-96-6) after a successful processing of the updated [Software Cluster](#page-10-1) with [ProcessSwPackage](#page-111-1) method call and before

24 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-23-4"></span>**[SWS\_UCM\_00195] [Software Cluster](#page-10-1) life-cycle state [kUpdating](#page-96-6)**

These states are reported with [GetSwClusterChangeInfo](#page-115-2) method.

<span id="page-23-2"></span>**[SWS\_UCM\_00191] [Software Cluster](#page-10-1) life-cycle state [kAdded](#page-96-4)**

RevertProcessedSwPackages

<span id="page-23-1"></span>**7.1 Software Cluster lifecycle**

Initial

ProcessSwPackage

**to [kPresent](#page-96-5)**

activation is finished.c

Management

Final

REMOVED

Finish

<span id="page-24-0"></span>**[SWS\_UCM\_00193] [Software Cluster](#page-10-1) life-cycle state transition from [kUpdat-](#page-96-6)**

dA [Software Cluster](#page-10-1) state shall change from [kUpdating](#page-96-6) to [kPresent](#page-96-5) after a successful activation of the updated [Software Cluster](#page-10-1) with [Finish](#page-114-2) method call, or after reverting the [Software Cluster](#page-10-1) update with a [RevertProcessedSwPack-](#page-112-2)

dA [Software Cluster](#page-10-1) state shall be [kRemoved](#page-96-7) after successful completion of method [ProcessSwPackage](#page-111-1) which involves the removal of the existed [Software](#page-10-1)

<span id="page-24-1"></span>**[SWS\_UCM\_00194] [Software Cluster](#page-10-1) life-cycle state transition from [kRe-](#page-96-7)**

dA [Software Cluster](#page-10-1) state shall change from [kRemoved](#page-96-7) to [kPresent](#page-96-5) after a successful call to [RevertProcessedSwPackages](#page-112-2) method in case the [Software](#page-10-1) [Cluster](#page-10-1) was previously requested to be removed by [ProcessSwPackage](#page-111-1) method

<span id="page-24-4"></span>**[SWS\_UCM\_00286] [Software Cluster](#page-10-1) life-cycle state transition from [kRe-](#page-96-7)**

dA [Software Cluster](#page-10-1) state shall change from [kRemoved](#page-96-7) to [kPresent](#page-96-5) after a successful call to [Finish](#page-114-2) method in case a [Software Cluster](#page-10-1) being removed has to

<span id="page-24-3"></span>**[SWS\_UCM\_00197] End of [Software Cluster](#page-10-1) life-cycle state from state [kAdded](#page-96-4)**

dA [Software Cluster](#page-10-1) shall reach the end of its life-cycle from [kAdded](#page-96-4) after a successful removal of a newly added [Software Cluster](#page-10-1) with [RevertProcessedSw-](#page-112-2)[Packages](#page-112-2) method call in case the [Software Cluster](#page-10-1) was previously requested to

25 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-24-2"></span>**[SWS\_UCM\_00196] [Software Cluster](#page-10-1) life-cycle state [kRemoved](#page-96-7)**

**[moved](#page-96-7) to [kPresent](#page-96-5) in case of [RevertProcessedSwPackages](#page-112-2) call**

**[ing](#page-96-6) to [kPresent](#page-96-5)**

[ages](#page-112-2) method call.c

call.c

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

**[moved](#page-96-7) to [kPresent](#page-96-5) in case of [Finish](#page-114-2) call**

**in case of [RevertProcessedSwPackages](#page-112-2) call**

be added by [ProcessSwPackage](#page-111-1) method call.c

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

be rolled back after a failing activation.c

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

[Cluster](#page-10-1) and before activation is finished.c

Management

<span id="page-25-3"></span>**[SWS\_UCM\_00287] End of [Software Cluster](#page-10-1) life-cycle state from state [kAdded](#page-96-4)**

dA [Software Cluster](#page-10-1) shall reach the end of its life-cycle from [kAdded](#page-96-4) after a successful removal of a newly added [Software Cluster](#page-10-1) with [Finish](#page-114-2) method call in case the newly added [Software Cluster](#page-10-1) has to be rolled back after a failing activa-

<span id="page-25-1"></span>**[SWS\_UCM\_00198] End of [Software Cluster](#page-10-1) life-cycle state from state [kRe-](#page-96-7)**

dA [Software Cluster](#page-10-1) shall reach the end of its life-cycle if it is successfully removed with a [Finish](#page-114-2) method call and the [Software Cluster](#page-10-1) is in state [kRemoved](#page-96-7).c

<span id="page-25-2"></span>**[SWS\_UCM\_00199] Reporting of [Software Cluster](#page-10-1) reaching end of life-cycle**

dAny [Software Cluster](#page-10-1) reaching the end of its life-cycle shall not be reported by

One of the declared goals of [AUTOSAR Adaptive Platform](#page-9-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-9-1), [UCM](#page-9-2) is responsible to perform software

The [UCM](#page-9-2) [Functional Cluster](#page-9-6) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-9-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-9-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-9-1), but

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-9-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any [Adaptive Application](#page-9-3). [UCM](#page-9-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-9-1) and how package processing is

It is not possible for [UCM](#page-9-2) to identify its clients and there could be several clients involved in one update. Therefore, clients have the responsibility to avoid conflicting interaction

26 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

modifications on the machine and to retain consistency of the whole system.

controlled. In particular [UCM](#page-9-2) does not expose diagnostic services.

**in case of [Finish](#page-114-2) call**

tion.c

**[moved](#page-96-7)**

[UCM](#page-9-2) any more.c

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

<span id="page-25-0"></span>**7.2 Technical Overview**

also remote clients are possible.

Management

on the same [UCM](#page-9-2) service interface. There might be a list of clients (handled by IAM)

As shown in Figure [7.2,](#page-26-1) whether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-9-2). The UCM Client abstracts the use case from the [UCM](#page-9-2) and forwards the data stream and sequence control commands to the [UCM](#page-9-2). Later in this document, the term [UCM](#page-9-2) Client is used to describe an [Adap](#page-9-3)[tive Application](#page-9-3) that consumes [UCM](#page-9-2) [PackageManagement](#page-105-4) services through [UCM](#page-9-2) ara::com API. Diagnostic Application and [V-UCM](#page-9-7) are two examples of such [UCM](#page-9-2)

Vehicle

 

Client

UCM Client (Diagnostic Application) Cloud

App B OTA

Diagnostic Manager (DM)

<span id="page-26-1"></span>**Figure 7.2: Architecture overview for diagnostic use case**

Artifacts handled Receives Software Packages Receives Vehicle Packages and Soft-

27 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Diagnostic Application as UCM**

DoIP socket

«optional»

**Client**

«optional»

«device» Adaptive ECU

> 

which are allowed to access the server.

-

<span id="page-26-0"></span>**7.2.1 UCM Diagnostic Application**

**Client**

Purpose Update standalone ECU/Machine with-

Flow Diagnostic Tool -> Diagnostic Manager

Instance One instance per standalone Adaptive ECU/Machine

out involvement of V-UCM

-> Diagnostic App -> UCM

App A

 

V-UCM

-

 

«ServiceProvi... UCM

Clients.

Management

AUTOSAR AP R24-11

Server

Diagnostic Client

**Diagnostic Application as V-UCM**

Update ECU/Machine as part of vehi-

Diagnostic Tool -> Diagnostic Manager

cle update through V-UCM

->Diagnostic App -> V-UCM

One instance per vehicle

ware Packages

**Client**

etary)

**Diagnostic Application as UCM**

Adaptive only (incl. Classic Machines

• Figure [7.2,](#page-26-1) Figure [11.1,](#page-121-3) Figure [11.2,](#page-121-4) Figure [11.4](#page-122-1) in this docu-

• Figure "Vehicle Update Architecture" in AUTOSAR\_EXP\_PlatformDesign

• Figure "Interfaces of UCM" in AUTOSAR\_EXP\_SWArchitecture

**Table 7.1: The usage of UCM Diagnostic Application**

As Software Packages are the starting point of any update performed by [UCM](#page-9-2) the management of these is a essential part of the specification. Getting from transferred Software Packages to activated Software Clusters in an [update cycle](#page-9-8) is done in three

• Preparation phase: The phase in which [Software Packages](#page-10-0) can be transferred from the [UCM Client](#page-9-9) to the [UCM](#page-9-2) and processed to alter (Install, Update or Remove) each relevant [Software Cluster](#page-10-1) included in the actual update.

• Activation phase: The critical phase of an [update cycle](#page-9-8) in which the UCM performs dependency checks of the involved [Software Clusters](#page-10-1) (compare chapter [7.2.3\)](#page-32-0) then the activation of [Software Clusters](#page-10-1) and finally the verification of the installation, with the help of [State Management](#page-10-2), prior to finishing

• Cleanup phase: The phase in which the system is restored into a clean state with all unnecessary artifacts, like [Software Packages](#page-10-0), removed and prepared to be ready for the next update cycle. More information can be found in chapter [7.5.](#page-57-1)

28 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

on Adaptive ECU, if needed)

Implemented by ECU Vendor and/or OEM OEM

ment

[\[9\]](#page-11-11)

[\[7\]](#page-11-9)

For detailed informations see chapter [7.3.](#page-34-0)

the update. For further informations see chapter [7.4.](#page-51-1)

<span id="page-27-0"></span>**7.2.2 Software Package Management**

UCM API (Service) Package Management Vehicle Package Management

**Client**

ECUs/Machines being updated

References

phases:

Management

AUTOSAR AP R24-11

**Diagnostic Application as V-UCM**

Any ECU (Adaptive, Classic, Propri-

• Figure "Example of V-UCM architecture overview within a vehicle" and Figure "Classic platform update with V-UCM and diagnostic tool" in [\[10\]](#page-11-12) document, Figure [11.2](#page-121-4) in this document

<span id="page-28-0"></span>**7.2.2.1 Software Package**

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

A [SoftwareCluster](#page-133-0) can act in two roles:

<span id="page-28-2"></span>**[SWS\_UCM\_00245] Software Cluster category**

[tionError](#page-9-10) [kSwclRemovalDenied](#page-119-1).c

[AUTOSAR Adaptive Platform](#page-9-1), see [\[11\]](#page-11-13).

*Upstream requirements:* [RS\\_UCM\\_00028,](#page-21-1) [RS\\_UCM\\_00029](#page-21-2)

chapter "Content of a [Software Package](#page-10-0)" as well as in [\[9\]](#page-11-11).

form a logical group.

[SoftwareCluster](#page-133-0).[category](#page-131-0) :

the system.

removed

<span id="page-28-1"></span>**[SWS\_UCM\_00122] [Software Package](#page-10-0) utilization**

dThe unit for deployment that the [UCM](#page-9-2) shall take as input is called [Software Pack](#page-10-0)[age](#page-10-0), see [\[1\]](#page-11-3). Each [Software Package](#page-10-0) shall address a single [SoftwareCluster](#page-133-0).c

• 'Sub'-[SoftwareCluster](#page-133-0) : It is a [SoftwareCluster](#page-133-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-133-0) : It is a [SoftwareCluster](#page-133-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-133-0)s, which thus

A [SoftwareCluster](#page-133-0) can be of the following categories expressed by the attribute

• APPLICATION\_LAYER: the [SoftwareCluster](#page-133-0) can be removed by UCM

• PLATFORM\_CORE: the [SoftwareCluster](#page-133-0) cannot be removed as it would break

• PLATFORM: the [SoftwareCluster](#page-133-0) is part of the platform software and can be

d[UCM](#page-9-2) shall not remove a [SoftwareCluster](#page-133-0) that has [installationBehavior](#page-134-0) set to value [cannotBeRemoved](#page-135-0). In case of such an attempt, [UCM](#page-9-2) shall raise [Applica-](#page-9-10)

A [Software Package](#page-10-0) has to be modelled as a so-called [SoftwareCluster](#page-133-0) which describes the content of a [Software Package](#page-10-0) that is downloaded or uploaded to the

The term [Software Package](#page-10-0) is used for the "physical", uploadable [Software](#page-10-0) [Package](#page-10-0) that is processed by [UCM](#page-9-2) whereas the term [SoftwareCluster](#page-133-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-133-0) is define by references to all required model elements. The [SoftwareCluster](#page-133-0) and the related model elements define the content of the manifest that is part of the [Software](#page-10-0) [Package](#page-10-0). The [Software Package](#page-10-0) format and the update scope are described in

29 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

address, containing processes, executables and further elements

Management

<span id="page-29-1"></span>**[SWS\_UCM\_CONSTR\_00012]**

[SoftwareCluster](#page-133-0).

Software Package A

Software Package Manifest

Authentication tag

[form](#page-9-1).

Signed container

SoftwareCluster Executables

Data

Manifests

*Upstream requirements:* [RS\\_UCM\\_00012](#page-19-1)

uri of this same [SoftwareCluster](#page-133-0) manifest.c

<span id="page-29-0"></span>**7.2.2.2 Content of a Software Package**

[ter](#page-133-0)) as the example sketched in Figure [7.3.](#page-29-2)

dThe [SoftwareCluster](#page-133-0) aggregation of [ArtifactChecksum](#page-129-1) shall not include the

The uri attribute in [ArtifactChecksum](#page-129-1) is referring to the artifact contained in the

Each [Software Package](#page-10-0) addresses a single [SoftwareCluster](#page-133-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-133-0)

Software Package A

SoftwareCluster A

Signed container

Executables

Data

Manifests

Software Cluster Manifest

Software Package Manifest

Authentication tag

<span id="page-29-2"></span>Authentication tag

**Figure 7.3: [Software Package](#page-10-0) content description**

A single [Software Package](#page-10-0) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-9-3), kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive Plat-](#page-9-1)

30 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Signed container

Management

The [Software Package](#page-10-0) manifest is recommended to be sent at the beginning in order for [UCM](#page-9-2) to have early information of for instance memory usage or streaming.

An exemplary implementation of the adaptive workflow with [Software Packages](#page-10-0) can be seen in chapter Methodology and Manifest in [\[9\]](#page-11-11). For more details on the

d[SoftwareCluster](#page-133-0)'s manifest shall include a name and a version following descrip-

d[UCM](#page-9-2) shall compute [SoftwareCluster](#page-133-0) dependency check comparing only MajorVer-

dIf any content (for instance an executable or persistent data) of an already installed [SoftwareCluster](#page-133-0) is modified by an incoming [Software Package](#page-10-0), then the version number of the incoming [SoftwareCluster](#page-133-0) indicated in the [Software Pack](#page-10-0)[age](#page-10-0) shall be higher than the version number of the already installed [SoftwareClus-](#page-133-0)

If the constraint is violated, an error will be raised according to [\[SWS\\_UCM\\_00103\]](#page-70-4).

A higher version number is achieved by an increment of any of the MajorVersion, the

For [SoftwareCluster](#page-133-0) dependency check [\[SWS\\_UCM\\_00319\]](#page-30-2) or [Software](#page-10-0) [Package](#page-10-0) compatibility against [UCM](#page-9-2) [\[SWS\\_UCM\\_00161\]](#page-47-1), PatchVersion and additional

If there is a need to downgrade a failing [SoftwareCluster](#page-133-0) (for instance, malfunction in the field that was not detected at activation), it will therefore be needed to repackage the same old [SoftwareCluster](#page-133-0) that was properly working with an higher version

dIf [SoftwareCluster](#page-133-0)'s manifest does not contain any [SoftwareCluster](#page-133-0).[version](#page-135-2) following description of [StrongRevisionLabelString](#page-136-0), [UCM](#page-9-2) shall raise the [Appli-](#page-9-10)

31 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011](#page-19-0)

labels of [StrongRevisionLabelString](#page-136-0) are not considered.

<span id="page-30-1"></span>**[SWS\_UCM\_00130] [Software Cluster](#page-10-1) and version error**

[Software Package](#page-10-0) class, you can refer to [SoftwarePackage](#page-135-1)

<span id="page-30-0"></span>**[SWS\_UCM\_00112] [Software Cluster](#page-10-1) and version**

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

sion and MinorVersion.c

[ter](#page-133-0).c

number.

<span id="page-30-3"></span>**[SWS\_UCM\_CONSTR\_00001]**

MinorVersion, or the PatchVersion.

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

[cationError](#page-9-10) [kPackageManifestInvalid](#page-119-2).c

tion of [StrongRevisionLabelString](#page-136-0).c

<span id="page-30-2"></span>**[SWS\_UCM\_00319] Semantic versionning**

Management

<span id="page-31-1"></span>**[SWS\_UCM\_CONSTR\_00014] Software Package and Software Cluster short-**

d[SoftwarePackage](#page-135-1) and the referenced [SoftwareCluster](#page-133-0) shall share the same

The [shortName](#page-133-1) of [SoftwareCluster](#page-133-0) is by definition unique in its context as described into TPS Manifest document [\[11\]](#page-11-13). The applicable context for a [Soft](#page-133-0)[wareCluster](#page-133-0) is the complete vehicle, otherwise there would be conflicts of [Soft](#page-133-0)[wareCluster](#page-133-0) [shortName](#page-133-1)s within a dependency model for instance. It is responsibility of integrator and tooling to make sure about [shortName](#page-133-1) uniqueness within vehicle and it is typically applied by adding information to [SoftwareCluster](#page-133-0) [shortName](#page-133-1) like uri or architectural tree position (example: VirtualMachinename-SWCLshortName

Updating and rolling back of persisted data is handled completely by the application using persistency without involvement of [UCM](#page-9-2). A detailed explanation can be found in the Persistency Specification [\[12\]](#page-11-14). An exception here is the removal of persistent data

<span id="page-31-2"></span>**[SWS\_UCM\_00184] Persistent data clean-up after Software Cluster removal**

d[UCM](#page-9-2) shall remove persistent data of a removed [SoftwareCluster](#page-133-0) by using the information given in the application manifest, namely [deploymentUri](#page-132-0).[uri](#page-132-1) and [persis](#page-133-2)[tencyCentralStorageURI](#page-133-2), in order to leave the [AUTOSAR Adaptive Platform](#page-9-1)

<span id="page-31-3"></span>**[SWS\_UCM\_00273] Persistent data clean-up after Software Cluster update that**

d[UCM](#page-9-2) shall remove persistent data of a removed process by using the information given in the execution manifest, namely [deploymentUri](#page-132-0).[uri](#page-132-1) and [persistency-](#page-133-2)[CentralStorageURI](#page-133-2) in order to leave the [AUTOSAR Adaptive Platform](#page-9-1) and the

32 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00005,](#page-18-2) [RS\\_UCM\\_00004](#page-18-3)

*Upstream requirements:* [RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00005,](#page-18-2) [RS\\_UCM\\_00004](#page-18-3)

Persistent data can include administrative and backup data.

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00011](#page-19-0)

or filesystemUri-SWCLshortName)

<span id="page-31-0"></span>**7.2.2.3 Applications Persisted Data**

after a [SoftwareCluster](#page-133-0) is removed.

and the file system clean.c

**removes a process**

file system clean.c

[shortName](#page-133-1) in order to be able to compare their versions.c

**Names**

Management

<span id="page-32-1"></span>**[SWS\_UCM\_00305] Persistent data uri at [Software Cluster](#page-10-1) installation**

dIn the case of installation of a [Software Cluster](#page-10-1), [UCM](#page-9-2) shall create the new uris following content of execution manifest, namely [deploymentUri](#page-132-0).[uri](#page-132-1) and [persis-](#page-133-2)

dIn the case of uri change of persistent storages, [UCM](#page-9-2) shall move the existing folders containing the persistent storages from the old uri to the new uri following content of execution manifest, namely [deploymentUri](#page-132-0).[uri](#page-132-1) and [persistencyCentral-](#page-133-2)

dAfter [Activate](#page-113-2) method is called and if the sum of all [Software Clusters](#page-10-1) [max](#page-132-2)[imumAllowedSize](#page-132-2) exceeds available size defined by [maxAvailablePersisten](#page-137-0)[cyStorageSpace](#page-137-0) which is reserved for persistency, then [UCM](#page-9-2) shall raise [Applica-](#page-9-10)

Processes within a [SoftwareCluster](#page-133-0) can have functional dependencies toward

Dependencies are described in the [SoftwareCluster](#page-133-0) metamodel, see [\[11\]](#page-11-13). This dependency model allows to confirm for instance if there are missing or conflicting services within [Machine](#page-9-5) or within the whole vehicle, or if required libraries located in another [Software Cluster](#page-10-1) would be missing or conflicting with the being updated

The rationale is, if [UCM](#page-9-2) has to process several [Software Packages](#page-10-0), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-10-0)

At activation, [UCM](#page-9-2) is starting a session with [State Management](#page-10-2) (SM) which is requesting Execution Management (EM) to change states of FunctionGroups (Sequence diagram 10.4). Execution Management uses Execution Manifest which contains modelled execution dependencies. If those dependencies are not met at **Verify** state, Execution Management will report an error to State Management

33 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

process but must be fulfilled before changes can be activated.

forwarding this error to [UCM](#page-9-2) which will rollback.

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00013](#page-19-3)

<span id="page-32-2"></span>**[SWS\_UCM\_00306] Persistent data uri change at update**

<span id="page-32-3"></span>**[SWS\_UCM\_00329] Activate [kPersistencyAllocationFailed](#page-119-3)**

*Upstream requirements:* [RS\\_UCM\\_00003,](#page-18-5) [RS\\_UCM\\_00028](#page-21-1)

[tionError](#page-9-10) [kPersistencyAllocationFailed](#page-119-3).c

[tencyCentralStorageURI](#page-133-2).c

*Upstream requirements:* [RS\\_UCM\\_00013](#page-19-3)

<span id="page-32-0"></span>**7.2.3 Runtime dependencies**

other [SoftwareCluster](#page-133-0)s.

[Software Cluster](#page-10-1).

[StorageURI](#page-133-2).c

Management

<span id="page-33-0"></span>**7.2.4 Update scope and State Management**

*Upstream requirements:* [RS\\_UCM\\_00001](#page-18-4)

*Upstream requirements:* [RS\\_UCM\\_00028](#page-21-1)

<span id="page-33-5"></span>**[SWS\_UCM\_00101] Update of Host** *Upstream requirements:* [RS\\_UCM\\_00029](#page-21-2)

<span id="page-33-2"></span>**[SWS\_UCM\_00257] Update session**

cessfully completes.c

alternatively.c

*Upstream requirements:* [RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00003](#page-18-5)

<span id="page-33-3"></span>**[SWS\_UCM\_00258] Update session rejected**

*Upstream requirements:* [RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00024](#page-20-0)

[Platform](#page-9-1).c

depends on the content of the [Software Package](#page-10-0).

<span id="page-33-1"></span>**[SWS\_UCM\_00099] Update of [Adaptive Application](#page-9-3)**

d[UCM](#page-9-2) shall be able to update [Adaptive Applications](#page-9-3)c

<span id="page-33-4"></span>**[SWS\_UCM\_00100] Update of [Functional Clusters](#page-9-6)**

[Software Package](#page-10-0) processed by [UCM](#page-9-2) can contain [Adaptive Applications](#page-9-3), updates to [AUTOSAR Adaptive Platform](#page-9-1) itself or to the underlying OS. Update type

d[UCM](#page-9-2) shall be able to update all [Functional Clusters](#page-9-6), including [UCM](#page-9-2) itself.c

d[UCM](#page-9-2) shall be able to update the underlying OS hosting the [AUTOSAR Adaptive](#page-9-1)

Definition of an updatable state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into a predefined state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block

dTo confirm the system is in an updatable state, [UCM](#page-9-2) shall start an update session by calling [State Management](#page-10-2) UpdateRequest Service Interface RequestUpdate-Session method after its dependency check triggered by [Activate](#page-113-2) method call suc-

dIf [State Management](#page-10-2) UpdateRequest Service Interface RequestUpdateSession method call raises error kRejected, [UCM](#page-9-2) shall transition from [kActivating](#page-98-4) to [kPreparing](#page-98-5) state, report FAILED to the [UCM\\_UPDATE\\_SESSION\\_REJECTED](#page-84-4) production error and [Activate](#page-113-2) method call shall return [ApplicationError](#page-9-10) [kUpdate-](#page-119-4)[SessionRejected](#page-119-4). When the update session accepted, a PASSED shall be reported

34 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

using functionality which might be interrupted by the update sequence.

Management

If update session could be recurrently rejected, it is up to implementer to cache the dependency check result in order to avoid unnecessary computation and compute it

During the update session, the minimum applications required for the Update process should be executed. This way system is more robust, more resources are free and user is blocked from using applications, of which failure could cause safety risk to the

Update of some components require a Machine reset to be performed. These components should be configured to be part of [Function Group](#page-9-11) [MachineFG](#page-9-12), as the update sequence of [Function Group](#page-9-11) [MachineFG](#page-9-12) includes a [Machine](#page-9-5) reset. [Ex](#page-9-13)[ecution Management](#page-9-13), [State Management](#page-10-2), [Communication Management](#page-9-14) and [UCM](#page-9-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on [Function Group](#page-9-11)

The Preparation phase includes transferring and processing of [Software Packages](#page-10-0). It is possible to only transfer (see chapter [7.3.1\)](#page-34-1) and perform the processing of a Software Package (see chapter [7.3.3\)](#page-44-0) in a later point of time, or combine both steps and

In the Preparation phase, it is possible to transfer [Software Packages](#page-10-0) decoupled from the processing. This section describes requirements for initiation of a data trans-

Each [Software Package](#page-10-0) gets two states assigned as soon as the transfer has been started. The two states are defined by the [TransferStateType](#page-92-4) and the [Process](#page-91-6)[ingStateType](#page-91-6). With the combination of both and the information returned from the method [GetSwPackages](#page-116-2) a client of [UCM](#page-9-2) has access to the current progress and status of a [Software Package](#page-10-0). The state machines in Fig. [7.4](#page-35-3) are showing the lifecycle of a [Software Package](#page-10-0) that is transferred to and processed by [UCM](#page-9-2). During this lifecycle, a [Software Package](#page-10-0) is uniquely identified with an [id](#page-108-1) that [UCM](#page-9-2) provides to the

The [UCM](#page-9-2) has the possibility to keep the [Software Package](#page-10-0) in [kTransferred](#page-92-5) state in case it failed the processing of the [Software Package](#page-10-0) and retry later: transferring [Software Package](#page-10-0) can be costly, for instance if it is authenticated, there could be

35 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[MachineFG](#page-9-12) can be found in [State Management](#page-10-2).

process directly from a stream, as described in chapter [7.3.2.](#page-43-0)

fer, the data transmission and ending of the data transmission.

<span id="page-34-0"></span>**7.3 Preparation Phase**

<span id="page-34-1"></span>**7.3.1 Transferring Software Packages**

no reason to delete it if the update has failed.

only once.

user.

client.

Management

[AuthenticationFailed]

RevertProcessedSwPackages

DeleteTransfer, Finish, RevertProcessedSwPackages

[ProcessingError]

Cancel

ProcessSwPackage

TransferState ProcessingState

Initial

kProcessed

[ProcessSwPackageDone]

ProcessSwPackage

TransferStart, RegisterSoftwarePackage

kProcessing

**life cycle without storing a Software Package (usually referred to as** *streaming***).**

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

<span id="page-35-3"></span>**Figure 7.4: State machines for transferring and processing state which, in combination, are representing the lifecycle of [Software Packages](#page-10-0). This diagram only represents the**

A [Software Package](#page-10-0) can be processed again if it is stored and reachable to [UCM](#page-9-2), and if it does not break the Old Version protection [\[SWS\\_UCM\\_00103\]](#page-70-4) (it did not have

d[UCM](#page-9-2) shall provide support to transfer [Software Packages](#page-10-0) at any time when [UCM](#page-9-2) is

d[TransferStart](#page-107-2) shall return [blockSize](#page-108-2) parameter to indicate the maximum block size (unit: bytes, as defined by [maxBlockSize](#page-136-1)) to be allowed to transfer in one

The block size should be aligned to flashing capability in case of Classic Platform

dData transfer shall be prepared with the method [TransferStart](#page-107-2) or [Register-](#page-107-3)[SoftwarePackage](#page-107-3). In the preparation step the number of bytes to be transferred is

36 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

running. Transferring is decoupled from the [UCM](#page-9-2) Package Management states.c

kTransferring

Initial

TransferStart, RegisterSoftwarePackage

Final

<span id="page-35-0"></span>**[SWS\_UCM\_00007] Data transfer at any time**

<span id="page-35-2"></span>**[SWS\_UCM\_00272] Transfer block size** *Upstream requirements:* [RS\\_UCM\\_00025](#page-21-3)

<span id="page-35-1"></span>**[SWS\_UCM\_00088] Preparation of data transfer**

[TransferData](#page-108-3) method call.c

capability for instance.

TransferData

DeleteTransfer, AuthenticationFailed

DeleteTransfer, Finish

kTransferred

successful activation).

TransferExit

Management

Final

AUTOSAR AP R24-11

kReady

kProcessingFailed

RevertProcessedSwPackages, DeleteTransfer

DeleteTransfer

provided by the client and [UCM](#page-9-2) assigns an [id](#page-108-1) for the [Software Package](#page-10-0) to be transferred. The Transfer State of a [Software Package](#page-10-0) ([transferState](#page-95-3)) shall be set

While a [Software Package](#page-10-0) is being transferred, if [UCM](#page-9-2) receives a subsequent [TransferStart](#page-107-2) call targeting another [Software Package](#page-10-0), [UCM](#page-9-2) should make sure that the sum of the size of both [Software Package](#page-10-0)s (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-9-2) buffer. Otherwise, the [TransferStart](#page-107-2) should raise the [ApplicationError](#page-9-10) [kMemoryIn](#page-119-5)[sufficient](#page-119-5) and the newly requested transmission should be rejected as described

dAfter successful call of [TransferStart](#page-107-2) method, the transmission of the [Software](#page-10-0) [Package](#page-10-0) block-wise shall be supported by the method [TransferData](#page-108-3). The Transfer State of a [Software Package](#page-10-0) ([transferState](#page-95-3)) shall stay in [kTransferring](#page-92-6).c

dThe method [TransferData](#page-108-3) shall support the parameter [blockCounter](#page-108-4) that shall

dAfter transmission of a [Software Package](#page-10-0) is completed, the transmission can be finished with method [TransferExit](#page-109-1). The Transfer State of a [Software Package](#page-10-0)[\(](#page-95-3)

[Software Package](#page-10-0) contains authentication and integrity tags, which are used during

If [UCM](#page-9-2) provide enough buffering resources for [Software Packages](#page-10-0), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-9-1)[tive Platform](#page-9-1)) of [Software Packages](#page-10-0) described by the state [kPreparing](#page-98-5) is

37 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

the transfer sequence to authenticate the content of the [Software Package](#page-10-0).

dHandling of multiple data transfers in parallel shall be supported by [UCM](#page-9-2).c

to [kTransferring](#page-92-6).c

<span id="page-36-0"></span>**[SWS\_UCM\_00008] Executing the data transfer**

<span id="page-36-2"></span>**[SWS\_UCM\_00145] Sequential order of data transfer**

<span id="page-36-1"></span>**[SWS\_UCM\_00010] End of data transfer**

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

further detailed in Sect. [7.3.3.](#page-44-0)

[transferState](#page-95-3)) shall be set to [kTransferred](#page-92-5).c

<span id="page-36-3"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel**

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

start with 0x01 and be incremented by one for each subsequent block.c

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

above.

Management

<span id="page-37-3"></span>**[SWS\_UCM\_00021] Deleting transferred [Software Packages](#page-10-0)**

<span id="page-37-1"></span>**[SWS\_UCM\_00069] Report information on [Software Packages](#page-10-0)**

*Upstream requirements:* [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00002](#page-18-1)

consecutive bytes received and consecutive blocks received.c

consecutive bytes received and consecutive blocks received.

sions or names as manifest could not be complete or accessible.

[TransferStart](#page-107-2) allocates resources for the client transfer.

*Upstream requirements:* [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00002](#page-18-1)

<span id="page-37-4"></span>**[SWS\_UCM\_00216] Validity of TransferId**

<span id="page-37-0"></span>**7.3.1.1 Error handling in TransferStart**

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

reaches final lifecycle state.c

d[UCM](#page-9-2) shall provide a method [DeleteTransfer](#page-110-1) that shall delete the targeted [Soft](#page-10-0)[ware Package](#page-10-0) and free the resources reserved to store that [Software Package](#page-10-0).c

d[UCM](#page-9-2) shall provide a method [GetSwPackages](#page-116-2) of the interface service [PackageMan](#page-105-4)[agement](#page-105-4) to provide the [Software Packages](#page-10-0)' identifiers, names, versions, states,

Returned value of [GetSwPackages](#page-116-2) can be used to monitor changes in the [consec](#page-95-4)[utiveBytesReceived](#page-95-4) to determine any progress the transferring of a [Software](#page-10-0)

At the invocation of method [GetSwPackages](#page-116-2) of the service interface [PackageMan](#page-105-4)[agement](#page-105-4), [UCM](#page-9-2) returns the [Software Packages](#page-10-0)' identifiers, names, versions, states,

<span id="page-37-2"></span>**[SWS\_UCM\_00330] [GetSwPackages](#page-116-2) method at [Software Packages](#page-10-0) [kTrans-](#page-92-6)**

dWhen [Software Package](#page-10-0) is in [kTransferring](#page-92-6) state, [GetSwPackages](#page-116-2) should return empty values except for TransferID, ConsecutiveBytesReceived and Consecu-

When [Software Package](#page-10-0) is in [kTransferring](#page-92-6) state, it is not possible to get ver-

dThe TransferId of a [Software Package](#page-10-0) shall be invalidated for further use when it

38 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00018](#page-20-2)

*Status:* OBSOLETE

[Package](#page-10-0) is making.

**[ferring](#page-92-6) state**

tiveBlocksReceived.c

Management

<span id="page-38-1"></span>**[SWS\_UCM\_00140] [UCM](#page-9-2) insufficient memory**

<span id="page-38-0"></span>**7.3.1.2 Error handling in TransferData**

<span id="page-38-2"></span>**[SWS\_UCM\_00275] [TransferData](#page-108-3) error handling order**

<span id="page-38-3"></span>**[SWS\_UCM\_00208] [TransferData](#page-108-3) OperationNotPermitted**

raise the error [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6)c

dCalling [TransferData](#page-108-3) after calling [TransferExit](#page-109-1) for a specific TransferId shall

39 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

[ware Package](#page-10-0).c

spective error code.

1. [\[SWS\\_UCM\\_00208\]](#page-38-3)

2. [\[SWS\\_UCM\\_00203\]](#page-39-6)

3. [\[SWS\\_UCM\\_00204\]](#page-39-4)

4. [\[SWS\\_UCM\\_00243\]](#page-39-2)

5. [\[SWS\\_UCM\\_00205\]](#page-39-5)

6. [\[SWS\\_UCM\\_00206\]](#page-39-1)

7. [\[SWS\\_UCM\\_00289\]](#page-39-3)

8. [\[SWS\\_UCM\\_00207\]](#page-39-0)

9. [\[SWS\\_UCM\\_00294\]](#page-40-1)

10. [\[SWS\\_UCM\\_00098\]](#page-40-0)

11. [\[SWS\\_UCM\\_00092\]](#page-42-1)

12. [\[SWS\\_UCM\\_00245\]](#page-28-2)

13. [\[SWS\\_UCM\\_00103\]](#page-70-4)

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

c

fied order.

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

d[TransferStart](#page-107-2) method shall raise the [ApplicationError](#page-9-10) [kMemoryInsuffi](#page-119-5)[cient](#page-119-5) if the [UCM](#page-9-2) buffer has not enough resources to store the corresponding [Soft-](#page-10-0)

[TransferData](#page-108-3) executes the following checks. It is recommended to follow the speci-

d[TransferData](#page-108-3) method shall check the following error conditions and return the re-

Management

<span id="page-39-6"></span>**[SWS\_UCM\_00203] [TransferData](#page-108-3) InvalidTransferId**

marked invalid by [DeleteTransfer](#page-110-1)) is sent by the client.c

<span id="page-39-2"></span>**[SWS\_UCM\_00243] Too big block size received by UCM**

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00014,](#page-19-4) [RS\\_UCM\\_00025](#page-21-3)

<span id="page-39-4"></span>**[SWS\_UCM\_00204] [TransferData](#page-108-3) IncorrectBlock** *Upstream requirements:* [RS\\_UCM\\_00014,](#page-19-4) [RS\\_UCM\\_00019](#page-20-1)

d[TransferData](#page-108-3) shall raise the error [ApplicationError](#page-9-10) [kTransferIdInvalid](#page-119-7) in case an invalid TransferId (An ID that was not initiated by [TransferStart](#page-107-2) or

d[TransferData](#page-108-3) shall raise [ApplicationError](#page-9-10) [kBlockIncorrect](#page-119-8) upon receipt of a block counter value that is successfully transmitted to [UCM](#page-9-2) before or upon receipt

dIn the case the received block size with [TransferData](#page-108-3) exceeds the block size returned by [TransferStart](#page-107-2) for the same TransferId, [UCM](#page-9-2) shall raise the [Applica-](#page-9-10)

dIn case the transferred Software package size exceeds the provided size in [Trans](#page-107-2)[ferStart](#page-107-2), [TransferData](#page-108-3) shall raise [ApplicationError](#page-9-10) [kSizeIncorrect](#page-119-10)c

d[TransferData](#page-108-3) shall raise the error [ApplicationError](#page-9-10) [kMemoryInsufficient](#page-119-5) if resources to store the [Software Package](#page-10-0) ceased to exist during the transfer op-

d[TransferData](#page-108-3) shall raise the error [ApplicationError](#page-9-10) [kTransferFailed](#page-119-11) if

dIf [UCM](#page-9-2) checks consistency of Block for each [TransferData](#page-108-3), [UCM](#page-9-2) shall raise the error [ApplicationError](#page-9-10) [kBlockInconsistent](#page-119-12) in case Consistency check for trans-

40 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

of an unexpected block counter value.c

[tionError](#page-9-10) [kBlockSizeIncorrect](#page-119-9).c

eration.c

ferred block fails.c

<span id="page-39-5"></span>**[SWS\_UCM\_00205] [TransferData](#page-108-3) IncorrectSize** *Upstream requirements:* [RS\\_UCM\\_00014,](#page-19-4) [RS\\_UCM\\_00019](#page-20-1)

<span id="page-39-1"></span>**[SWS\_UCM\_00206] [TransferData](#page-108-3) InsufficientMemory**

<span id="page-39-3"></span>**[SWS\_UCM\_00289] [TransferData](#page-108-3) TransferFailed**

<span id="page-39-0"></span>**[SWS\_UCM\_00207] [TransferData](#page-108-3) BlockInconsistent**

*Upstream requirements:* [RS\\_UCM\\_00013](#page-19-3)

[UCM](#page-9-2) cannot persist transferred block.c

*Upstream requirements:* [RS\\_UCM\\_00012](#page-19-1)

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

Management

The [kBlockInconsistent](#page-119-12) error is intended to be used by the Flashing Adapter. The Flashing Adapter can calculate additional consistency information for each block internally, e.g. a CRC32 checksum. It can then use UDS protocol to send block data and checksum to the target ECU. In case checksum verification fails, the Flashing Adapter can report the [kBlockInconsistent](#page-119-12) error to the [V-UCM](#page-9-7) or diagnostic client

As described in section [7.2.2.2](#page-29-0) and [\[11\]](#page-11-13), each [Software Package](#page-10-0) has an authentication tag [CryptoServiceCertificate](#page-129-2) which protects integrity and authenticity. Therefore additional consistency check information is not needed. If authentication

dIn the case the [Software Package](#page-10-0) archiving format is not supported, UCM [TransferData](#page-108-3) method shall return [ApplicationError](#page-9-10) [kPackageFormatUnsup-](#page-119-14)

d[UCM](#page-9-2) shall raise the [ApplicationError](#page-9-10) [kAuthenticationFailed](#page-119-13), if the [Soft-](#page-10-0)

This error can happen when [TransferData](#page-108-3), [TransferExit](#page-109-1) and [ProcessSwPack](#page-111-1)[age](#page-111-1) methods are called. When [kAuthenticationFailed](#page-119-13) error is raised, it is up to client to decide if a [DeleteTransfer](#page-110-1) will be called or not. The behaviour may vary

[TransferData](#page-108-3) checks the package version format in accordance to

[TransferData](#page-108-3) checks if the [Software Cluster](#page-10-1) to be removed has attribute [in](#page-134-0)[stallationBehavior](#page-134-0) set to [cannotBeRemoved](#page-135-0). If this is the case, [UCM](#page-9-2) shall not

[TransferData](#page-108-3) checks if the [Software Cluster](#page-10-1) version being updated is older than currently present in [Machine](#page-9-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-70-4) ([kOldVer-](#page-119-16)

41 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

check fails, [kAuthenticationFailed](#page-119-13) error is intended to be used instead.

<span id="page-40-1"></span>**[SWS\_UCM\_00294] Unsupported package format for UCM**

<span id="page-40-0"></span>**[SWS\_UCM\_00098] [Software Package](#page-10-0) Authentication failure** *Upstream requirements:* [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

depending on the life cycle, meaning R&D phase or on the field phase.

[\[SWS\\_UCM\\_00161\]](#page-47-1) ([kPackageVersionIncompatible](#page-119-15)).

remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-28-2).

*Upstream requirements:* [RS\\_UCM\\_00025](#page-21-3)

[ware Package](#page-10-0) authentication check fails.c

application.

[ported](#page-119-14).c

[sion](#page-119-16)).

Management

<span id="page-41-0"></span>**7.3.1.3 Error handling in TransferExit**

spective error code.

1. [\[SWS\\_UCM\\_00148\]](#page-41-3)

2. [\[SWS\\_UCM\\_00212\]](#page-41-4)

3. [\[SWS\\_UCM\\_00087\]](#page-41-1)

4. [\[SWS\\_UCM\\_00294\]](#page-40-1)

5. [\[SWS\\_UCM\\_00098\]](#page-40-0)

6. [\[SWS\\_UCM\\_00092\]](#page-42-1)

7. [\[SWS\\_UCM\\_00161\]](#page-47-1)

8. [\[SWS\\_UCM\\_00213\]](#page-42-2)

9. [\[SWS\\_UCM\\_00245\]](#page-28-2)

10. [\[SWS\\_UCM\\_00103\]](#page-70-4)

[erationNotPermitted](#page-119-6).c

<span id="page-41-3"></span>**[SWS\_UCM\_00148] Transfer sequence order**

<span id="page-41-4"></span>**[SWS\_UCM\_00212] [TransferExit](#page-109-1) InvalidTransferId**

<span id="page-41-1"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred**

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

If not [UCM](#page-9-2) shall return [ApplicationError](#page-9-10) [kDataInsufficient](#page-119-17).c

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

case an invalid TransferId is sent by the client.c

c

<span id="page-41-2"></span>**[SWS\_UCM\_00276] [TransferExit](#page-109-1) error handling order**

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

d[TransferExit](#page-109-1) method shall check the following error conditions and return the re-

dCalling [TransferExit](#page-109-1) without calling [TransferData](#page-108-3) at least once or after [Trans](#page-109-1)[ferExit](#page-109-1) is called for a specific TransferID, shall raise the [ApplicationError](#page-9-10) [kOp-](#page-119-6)

dTransferExit shall raise the error [ApplicationError](#page-9-10) [kTransferIdInvalid](#page-119-7) in

dWhen [TransferExit](#page-109-1) method is called, [UCM](#page-9-2) shall check if all blocks of the [Software](#page-10-0) [Package](#page-10-0) have been transferred according to the [size](#page-107-4) parameter of [TransferStart](#page-107-2).

42 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

[TransferExit](#page-109-1) checks if the [Software Package](#page-10-0) archiving format is supported in

[TransferExit](#page-109-1) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-40-0) ([kAu-](#page-119-13)

dWhen [TransferData](#page-108-3) or [TransferExit](#page-109-1) method is called, [UCM](#page-9-2) shall raise the [ApplicationError](#page-9-10) [kPackageInconsistent](#page-119-18) if the [Software Package](#page-10-0) [in](#page-9-15)[tegrity check](#page-9-15) fails. This Software Package integrity check may be realized by the

[TransferExit](#page-109-1) checks the package version format in accordance to

d[TransferExit](#page-109-1) shall raise the error [ApplicationError](#page-9-10) [kPackageManifestIn-](#page-119-2)

[TransferExit](#page-109-1) checks if the [Software Cluster](#page-10-1) to be removed has attribute [in](#page-134-0)[stallationBehavior](#page-134-0) set to [cannotBeRemoved](#page-135-0). If this is the case, [UCM](#page-9-2) shall not

[TransferExit](#page-109-1) checks if the [Software Cluster](#page-10-1) version being updated is older than currently present in [Machine](#page-9-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-70-4) ([kOldVer-](#page-119-16)

d[DeleteTransfer](#page-110-1) method shall check the following error conditions and return the

43 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

accordance to [\[SWS\\_UCM\\_00294\]](#page-40-1) ([kPackageFormatUnsupported](#page-119-14)).

[UCM](#page-9-2) via a Software Package Checksum check or via other mechanisms.c

<span id="page-42-2"></span>**[SWS\_UCM\_00213] [TransferExit](#page-109-1) [kPackageManifestInvalid](#page-119-2)**

[thenticationFailed](#page-119-13)).

<span id="page-42-1"></span>**[SWS\_UCM\_00092] Software Package integrity**

*Upstream requirements:* [RS\\_UCM\\_00012,](#page-19-1) [RS\\_UCM\\_00006](#page-18-6)

[\[SWS\\_UCM\\_00161\]](#page-47-1) ([kPackageVersionIncompatible](#page-119-15)).

*Upstream requirements:* [RS\\_UCM\\_00012](#page-19-1)

[sion](#page-119-16)).

c

respective error code.

1. [\[SWS\\_UCM\\_00214\]](#page-43-2)

2. [\[SWS\\_UCM\\_00215\]](#page-43-3)

[valid](#page-119-2) upon receival of an invalid manifest.c

remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-28-2).

<span id="page-42-0"></span>**7.3.1.4 Error handling in DeleteTransfer**

<span id="page-42-3"></span>**[SWS\_UCM\_00283] [DeleteTransfer](#page-110-1) error handling order**

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

[DeleteTransfer](#page-110-1) checks if the supplied parameter TransferId is valid.

Management

<span id="page-43-2"></span>**[SWS\_UCM\_00214] [DeleteTransfer](#page-110-1) InvalidTransferId**

[valid](#page-119-7) in case an invalid TransferId is sent by the client.c

<span id="page-43-0"></span>**7.3.2 Processing of Software Packages from a stream**

The following requirements apply for this use case.

ing to receive the [Software Package](#page-10-0) completely.c

<span id="page-43-5"></span>**[SWS\_UCM\_00166] Processing from stream states** *Upstream requirements:* [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025](#page-21-3)

<span id="page-43-4"></span>**[SWS\_UCM\_00167] Cancelling streamed packages** *Upstream requirements:* [RS\\_UCM\\_00020,](#page-20-3) [RS\\_UCM\\_00025](#page-21-3)

*Upstream requirements:* [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025](#page-21-3)

remain in [kProcessing](#page-92-7) when [TransferData](#page-108-3) is called.c

[ware Package](#page-10-0).c

State to [kProcessing](#page-92-7) if a [Software Package](#page-10-0) is streamed.c

<span id="page-43-6"></span>**[SWS\_UCM\_00168] Transferring while processing from stream**

<span id="page-43-1"></span>**[SWS\_UCM\_00165] Processing from stream**

<span id="page-43-3"></span>**[SWS\_UCM\_00215] [DeleteTransfer](#page-110-1) OperationNotPermitted**

raise the error [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6).c

d[DeleteTransfer](#page-110-1) shall raise the error [ApplicationError](#page-9-10) [kTransferIdIn-](#page-119-7)

dCalling [DeleteTransfer](#page-110-1) during processing or during the processing stream shall

It is also possible to process a [Software Package](#page-10-0) while the transfer is still ongoing.

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00003,](#page-18-5) [RS\\_UCM\\_00004,](#page-18-3) [RS\\_UCM\\_00025](#page-21-3) dThe UCM may support calling [ProcessSwPackage](#page-111-1) directly from stream without wait-

dThe UCM shall set the Transferring State to [kTransferring](#page-92-6) and the Processing

dWhen [Cancel](#page-112-3) is called, [UCM](#page-9-2) shall remove all temporary data of a streamed [Soft-](#page-10-0)

dThe Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5)) state shall

44 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

*Upstream requirements:* [RS\\_UCM\\_00019](#page-20-1)

Management

<span id="page-44-4"></span>**[SWS\_UCM\_00169] Finishing transfer while processing from stream**

is called and the [Software Package](#page-10-0) is completely processed.c

dThe streamed [Software Package](#page-10-0) [TransferStateType](#page-92-4) shall be set to [kTrans](#page-92-5)[ferred](#page-92-5) and the Processing State shall be set to [kProcessed](#page-92-8) when [TransferExit](#page-109-1)

d[UCM](#page-9-2) shall delete the [Software Package](#page-10-0) and its related data processed by [Pro](#page-111-1)[cessSwPackage](#page-111-1) call if authentication is failing at [TransferExit](#page-109-1) or [ProcessSw-](#page-111-1)

In contrast to package transmission, only one [Software Package](#page-10-0) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-10-0) to describe the tasks [UCM](#page-9-2) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-9-2) is the same in any case. For an update of an existing application, the [Software Package](#page-10-0) can contain only partial data, e.g. just an updated version of the execution manifest. Any [UCM](#page-9-2) Client need to confirm that the [UCM](#page-9-2) has its [CurrentStatus](#page-106-2) [UpdateStateType](#page-98-6) set to

d[UCM](#page-9-2) shall provide a method [ProcessSwPackage](#page-111-1) to process transferred [Soft](#page-10-0)[ware Package](#page-10-0). [id](#page-111-2) corresponding to [Software Package](#page-10-0) shall be provided for this

dCalling [ProcessSwPackage](#page-111-1) shall set the Processing State ([processingState](#page-95-5)) to [kProcessing](#page-92-7) until the processing is finished, which shall transition to [kProcessed](#page-92-8)

45 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025](#page-21-3)

*Upstream requirements:* [RS\\_VUCM\\_00039,](#page-22-0) [RS\\_UCM\\_00006](#page-18-6)

[kPreparing](#page-98-5) state before starting an [update cycle](#page-9-8).

<span id="page-44-1"></span>**[SWS\_UCM\_00001] Starting the package processing**

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00004](#page-18-3)

<span id="page-44-2"></span>**[SWS\_UCM\_00391] Processing a Software Package** *Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00004](#page-18-3)

*Status:* OBSOLETE

method.c

state.c

<span id="page-44-3"></span>**[SWS\_UCM\_00200] Failing authentication**

<span id="page-44-0"></span>**7.3.3 Processing Software Packages**

[Package](#page-111-1) call.c

Management

<span id="page-45-1"></span>**[SWS\_UCM\_00392] Failed processing a Software Package**

dIf the processing of a [Software Package](#page-10-0) failed, the Processing State ([process-](#page-95-5)

At the invocation of method [ProcessSwPackage](#page-111-1), [UCM](#page-9-2) processes transferred [Soft-](#page-10-0)

d[UCM](#page-9-2) shall support processing of several [Software Packages](#page-10-0), not in parallel, by

d[UCM](#page-9-2) shall provide a method GetSwProcessProgress to query the progress of executing the [ProcessSwPackage](#page-111-1) method call for provided TransferId. Parameter progress shall be set to a value representing the progress between 0% and 100%

The [UCM](#page-9-2) state machine provides some states where no progress (returned by [Get-](#page-117-3)[Progress](#page-117-3)) is to be made by the UCM, namingly [kActivated](#page-98-7), [kRolledBack](#page-98-8), [kRollingBackFailed](#page-98-9). In these states the progress information should be set to values which are indicating that no progress is to be expected (for instance 100%), but fundamentally the values are meaningless for those states. When processing a [Software Package](#page-10-0), the returned progress value and estimated duration correspond

dOn call of [Cancel](#page-112-3) method, [UCM](#page-9-2) shall abort the running package processing task, undo the changes to the [Software Cluster](#page-10-1) for which processing started and free the reserved resources used for it. The Processing State of a [Software Package](#page-10-0) [\(](#page-95-5)

Cancelling the processing of a Software Package should be treated as an error, because an error is returned, and therefore set the [kProcessingFailed](#page-92-9) Processing State ([processingState](#page-95-5)), from where a new start of the processing is possible.

46 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[ware Package](#page-10-0) with [id](#page-111-2) argument corresponding to this [Software Package](#page-10-0).

<span id="page-45-0"></span>**[SWS\_UCM\_00137] Processing several update [Software Packages](#page-10-0)**

calling method [ProcessSwPackage](#page-111-1) several times in one [update cycle](#page-9-8).c

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00004](#page-18-3)

[ingState](#page-95-5)) shall transistion to [kProcessingFailed](#page-92-9).c

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00004](#page-18-3)

<span id="page-45-3"></span>**[SWS\_UCM\_00018] Providing Progress Information**

<span id="page-45-2"></span>**[SWS\_UCM\_00003] Cancelling the package processing**

[processingState](#page-95-5)) shall transition to [kProcessingFailed](#page-92-9).c

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00023](#page-20-4)

to currently active processing.

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

(0x00 ... 0x64).c

Management

<span id="page-46-1"></span>**[SWS\_UCM\_00024] Revert all processed [Software Packages](#page-10-0)**

[Package](#page-10-0) to restore a stable version of the application.

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

respective error code.

1. [\[SWS\\_UCM\\_00219\]](#page-47-2)

2. [\[SWS\\_UCM\\_00017\]](#page-47-0)

3. [\[SWS\\_UCM\\_00218\]](#page-47-3)

4. [\[SWS\\_UCM\\_00098\]](#page-40-0)

5. [\[SWS\\_UCM\\_00161\]](#page-47-1)

6. [\[SWS\\_UCM\\_00029\]](#page-48-1)

7. [\[SWS\\_UCM\\_00285\]](#page-48-5)

8. [\[SWS\\_UCM\\_00231\]](#page-48-0)

9. [\[SWS\\_UCM\\_00217\]](#page-48-4)

10. [\[SWS\\_UCM\\_00267\]](#page-48-3)

11. [\[SWS\\_UCM\\_00104\]](#page-48-2)

12. [\[SWS\\_UCM\\_00245\]](#page-28-2)

<span id="page-46-0"></span>**7.3.3.1 Error handling during Processing Software Packages**

<span id="page-46-2"></span>**[SWS\_UCM\_00277] [ProcessSwPackage](#page-111-1) error handling order**

d[UCM](#page-9-2) shall provide a method [RevertProcessedSwPackages](#page-112-2) to revert all changes

The main difference between a [RevertProcessedSwPackages](#page-112-2) and a [Rollback](#page-113-3) is that the former can only be performed before the successful activation of the targeted [Software Package](#page-10-0)(s) while the latter can only be performed after such activation.

Depending on the capabilities of [UCM](#page-9-2) and of the updated target, [RevertPro](#page-112-2)[cessedSwPackages](#page-112-2) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-111-1). [Cancel](#page-112-3) is also used to revert the changes of the [Software](#page-10-0) [Package](#page-10-0) for which processing started by [ProcessSwPackage](#page-111-1) method call and identified by TransferId. For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a [Software](#page-10-0)

d[ProcessSwPackage](#page-111-1) method shall check the following error conditions and return the

47 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

done with [ProcessSwPackage](#page-111-1).c

Management

13. [\[SWS\\_UCM\\_00103\]](#page-70-4)

14. [\[SWS\\_UCM\\_00150\]](#page-49-2)

the processing is still ongoing.c

[kAuthenticationFailed](#page-119-13))

[Failed](#page-92-9).c

**version**

instance.

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

*Upstream requirements:* [RS\\_UCM\\_00007](#page-19-6)

be transition back to [kProcessingFailed](#page-92-9).c

<span id="page-47-2"></span>**[SWS\_UCM\_00219] [ProcessSwPackage](#page-111-1) OperationNotPermitted**

<span id="page-47-0"></span>**[SWS\_UCM\_00017] Sequential [Software Package](#page-10-0) Processing** *Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00003,](#page-18-5) [RS\\_UCM\\_00026](#page-21-0)

<span id="page-47-3"></span>**[SWS\_UCM\_00218] [ProcessSwPackage](#page-111-1) InvalidTransferId**

d[ProcessSwPackage](#page-111-1) shall raise the error [ApplicationError](#page-9-10) [kOperationNot-](#page-119-6)

dOnce method [ProcessSwPackage](#page-111-1) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-9-10) [kServiceBusy](#page-119-19) as long as

d[ProcessSwPackage](#page-111-1) shall raise the error [ApplicationError](#page-9-10) [kTransferIdIn](#page-119-7)[valid](#page-119-7) in case an invalid TransferId is sent by the client. The Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5)) shall transition to [kProcessing-](#page-92-9)

[ProcessSwPackage](#page-111-1) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-40-0) [\(](#page-119-13)

<span id="page-47-1"></span>**[SWS\_UCM\_00161] Check Software Package version compatibility against [UCM](#page-9-2)**

dAt ProcessSwPackage, TransferData or TransferExit calls, UCM shall raise [Appli](#page-9-10)[cationError](#page-9-10) [kPackageVersionIncompatible](#page-119-15) if the MajorVersion and MinorVersion of [minimumSupportedUcmVersion](#page-136-2) attribute of the [Software Package](#page-10-0) is less than the current MajorVersion and MinorVersion of [UCM](#page-9-2) as available in [version](#page-137-1) attribute. The Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5)) shall

The [Software Package](#page-10-0) is generated by a tooling including a packager which version could not match with the [UCM](#page-9-2) version, leading to manifest interpretation issues for

48 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Permitted](#page-119-6) in case the Update State ([updateState](#page-98-10)) is not [kPreparing](#page-98-5).c

*Upstream requirements:* [RS\\_UCM\\_00025,](#page-21-3) [RS\\_UCM\\_00026](#page-21-0)

c

Management

<span id="page-48-1"></span>**[SWS\_UCM\_00029] Consistency Check of Manifest**

d[UCM](#page-9-2) shall validate the content of the manifest against the schema defined for the metadata(eg: for missing parameter or for value out of range of the parameter) and shall raise the [ApplicationError](#page-9-10) [kPackageManifestInvalid](#page-119-2) if it finds discrepancies there. The Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5)) shall

<span id="page-48-5"></span>**[SWS\_UCM\_00285] Removing or updating a [Software Cluster](#page-10-1) not existing in**

dIf a [Software Package](#page-10-0)'s action is to remove or update a [Software Cluster](#page-10-1) that is not at one of the states [kPresent](#page-96-5), [kRemoved](#page-96-7), [kUpdating](#page-96-6) and [kAdded](#page-96-4), [UCM](#page-9-2) shall raise [ApplicationError](#page-9-10) [kSoftwareClusterMissing](#page-119-20) when [ProcessSwPack](#page-111-1)[age](#page-111-1) is called. The Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5))

dProcessSwPackage shall raise the error [ApplicationError](#page-9-10) [kDeltaIncompati](#page-119-21)[ble](#page-119-21) if [deltaPackageApplicableVersion](#page-135-3) is different from the currently installed

d[ProcessSwPackage](#page-111-1) method shall raise the [ApplicationError](#page-9-10) [kMemoryInsuf](#page-119-5)[ficient](#page-119-5) if the UCM buffer has not enough resources to process the corresponding [Software Package](#page-10-0). The Processing State of a [Software Package](#page-10-0) ([process-](#page-95-5)

<span id="page-48-3"></span>**[SWS\_UCM\_00267] Error when checksum is not recognised at processing time**

dIf checksum attribute of [ArtifactChecksum](#page-129-1) or CryptoProvider are not recognised, [UCM](#page-9-2) shall raise the [ApplicationError](#page-9-10) [kChecksumDescriptionInvalid](#page-119-22). The Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5)) shall transition to

d[UCM](#page-9-2) shall raise the [ApplicationError](#page-9-10) [kProcessedSoftwarePackageIncon](#page-119-23)[sistent](#page-119-23) if [integrity check](#page-9-15) of the processed [Software Packages](#page-10-0) fails. The

49 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00012](#page-19-1)

transition to [kProcessingFailed](#page-92-9).c

*Upstream requirements:* [RS\\_UCM\\_00015](#page-20-5)

shall transition to [kProcessingFailed](#page-92-9).c

*Upstream requirements:* [RS\\_UCM\\_00007](#page-19-6)

[ingState](#page-95-5)) shall transition to [kReady](#page-92-10).c

*Upstream requirements:* [RS\\_UCM\\_00012](#page-19-1)

*Upstream requirements:* [RS\\_UCM\\_00012](#page-19-1)

[kProcessingFailed](#page-92-9).c

[version](#page-135-2) of the referenced [SoftwareCluster](#page-133-0).c

*Upstream requirements:* [RS\\_UCM\\_00013,](#page-19-3) [RS\\_UCM\\_00025](#page-21-3)

<span id="page-48-0"></span>**[SWS\_UCM\_00231] [ProcessSwPackage](#page-111-1) IncompatibleDelta**

<span id="page-48-4"></span>**[SWS\_UCM\_00217] [ProcessSwPackage](#page-111-1) InsufficientMemory**

<span id="page-48-2"></span>**[SWS\_UCM\_00104] Integrity Check of processed Package**

**the [Machine](#page-9-5)**

Management

Processing State of a [Software Package](#page-10-0) ([processingState](#page-95-5)) shall transition to

This operation is realized by the [UCM](#page-9-2) to verify that it did not corrupt any files during the processing. This [integrity check](#page-9-15) is vendor specific and may be realized by the

[ProcessSwPackage](#page-111-1) checks if the [Software Cluster](#page-10-1) to be removed has attribute [installationBehavior](#page-134-0) set to [cannotBeRemoved](#page-135-0). If this is the case, [UCM](#page-9-2) shall

[ProcessSwPackage](#page-111-1) checks if the [Software Cluster](#page-10-1) version being updated is older than currently present in [Machine](#page-9-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-70-4) ([kOld-](#page-119-16)

d[ProcessSwPackage](#page-111-1) method shall raise the [ApplicationError](#page-9-10) [kProcessSw-](#page-119-24)[PackageCanceled](#page-119-24) if the [Cancel](#page-112-3) method has been called during the processing of a [Software Package](#page-10-0). The Processing State of a [Software Package](#page-10-0) ([process-](#page-95-5)

dIf UpdateRequest State Management PrepareUpdate method returns Application-Error kFailed, UCM shall report FAILED to the [UCM\\_UPDATE\\_SESSION\\_FAILED](#page-83-6).

d[Cancel](#page-112-3) method shall check the following error conditions and return the respective

50 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[UCM](#page-9-2) by checking the payload Checksum or by any other mechanisms.

<span id="page-49-2"></span>**[SWS\_UCM\_00150] Cancellation of a Software Package processing**

<span id="page-49-3"></span>**[SWS\_UCM\_00364] Update session failure is triggering production error**

When the update session succeeds, a PASSED shall be reported alternatively.c

not remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-28-2).

[ingState](#page-95-5)) shall transition to [kProcessingFailed](#page-92-9).c

*Upstream requirements:* [RS\\_UCM\\_00026,](#page-21-0) [RS\\_UCM\\_00024](#page-20-0)

<span id="page-49-1"></span>**[SWS\_UCM\_00278] [Cancel](#page-112-3) error handling order**

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

<span id="page-49-0"></span>**7.3.3.2 Error handling for Cancel**

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

1. [\[SWS\\_UCM\\_00234\]](#page-50-1)

2. [\[SWS\\_UCM\\_00235\]](#page-50-2)

[kProcessingFailed](#page-92-9).c

[Version](#page-119-16)).

error code.

c

Management

<span id="page-50-1"></span>**[SWS\_UCM\_00234] [Cancel](#page-112-3) OperationNotPermitted**

<span id="page-50-2"></span>**[SWS\_UCM\_00235] [Cancel](#page-112-3) InvalidTransferId**

dCancel shall raise the error [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6) in case the targeted [Software Package](#page-10-0) processing has not yet started or has been

dCancel shall raise the error [ApplicationError](#page-9-10) [kTransferIdInvalid](#page-119-7) in case an

dWhen [Cancel](#page-112-3) is failing, [UCM](#page-9-2) shall report FAILED to the [UCM\\_CANCEL\\_FAILED](#page-81-6) production error. When the [Cancel](#page-112-3) succeeds, a PASSED shall be reported alternatively.c

<span id="page-50-4"></span>**[SWS\_UCM\_00279] [RevertProcessedSwPackages](#page-112-2) error handling order**

d[RevertProcessedSwPackages](#page-112-2) method shall check the following error conditions

<span id="page-50-3"></span>**[SWS\_UCM\_00237] [RevertProcessedSwPackages](#page-112-2) OperationNotPermitted**

[Package](#page-10-0)(s) are finished being processed) or [kProcessing](#page-92-7) states.c

d[RevertProcessedSwPackages](#page-112-2) method call shall raise the error [Application-](#page-9-10)[Error](#page-9-10) [kOperationNotPermitted](#page-119-6) in case the processed [Software Package](#page-10-0)s are successfully activated or it is called at other states than [kReady](#page-92-10) ([Software](#page-10-0)

51 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-50-5"></span>**[SWS\_UCM\_00372] Cancel Failing is triggering production error**

<span id="page-50-0"></span>**7.3.3.3 Error handling for RevertProcessedSwPackages**

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

invalid TransferId is sent by the client.c

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

and return the respective error code.

1. [\[SWS\\_UCM\\_00237\]](#page-50-3)

2. [\[SWS\\_UCM\\_00236\]](#page-51-3)

c

already finished.c

Management

<span id="page-51-3"></span>**[SWS\_UCM\_00236] [RevertProcessedSwPackages](#page-112-2) NotAbleToRevertPackages**

d[RevertProcessedSwPackages](#page-112-2) shall raise the error [ApplicationError](#page-9-10) [kNo](#page-119-25)[tAbleToRevertPackages](#page-119-25) in case reverting of processed [Software Package](#page-10-0)s

dGetSwProcessProgress shall raise the error [ApplicationError](#page-9-10) [kTrans-](#page-119-7)

The Activation Phase is the critical part of an [update cycle](#page-9-8) in which the processed software is started and verified. If something does not work as expected the only way out is a rollback of all involved [Software Clusters](#page-10-1) to previous versions and ending

[UCM](#page-9-2) should notify the activation or rollback of [Software Packages](#page-10-0) to other [Func](#page-9-6)[tional Clusters](#page-9-6) of the [AUTOSAR Adaptive Platform](#page-9-1). Vendor specific solution dictates to which modules this information is available, in which form and if this is done

The [SoftwareCluster](#page-133-0) state [kPresent](#page-96-5) does not express whether a [Soft](#page-133-0)[wareCluster](#page-133-0) is currently executed or not. You can refer to chapter [7.1](#page-23-1) Software Cluster Lifecycle for more details about [kPresent](#page-96-5) state and sequence diagram [11.4](#page-123-0)

An activation of [SoftwareCluster](#page-133-0)s is triggered by an [Activate](#page-113-2) method call. At beginning of activation, [UCM](#page-9-2) is asking [State Management](#page-10-2) for an update session. Once granted, [UCM](#page-9-2) is requesting [State Management](#page-10-2) to stop running processes from the outdated [SoftwareCluster](#page-133-0)s. When processes stopped, [UCM](#page-9-2) makes available to the [AUTOSAR Adaptive Platform](#page-9-1) the updated or installed [SoftwareCluster](#page-133-0)s, the core action step of the activation. A verification of the activated [SoftwareCluster](#page-133-0)s

52 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00023](#page-20-4)

<span id="page-51-1"></span>**7.4 Activation Phase**

the [update cycle](#page-9-8).

<span id="page-51-2"></span>**7.4.1 Activation**

for more details about activation.

<span id="page-51-0"></span>**7.3.3.4 Error handling for GetSwProcessProgress**

<span id="page-51-4"></span>**[SWS\_UCM\_00220] GetSwProcessProgress InvalidTransferId**

[ferIdInvalid](#page-119-7) in case an invalid TransferId is sent by the client.c

directly when change is done or when change is executed.

have failed.c

Management

is then performed by requesting [State Management](#page-10-2) changing the [SoftwareClus](#page-133-0)[ter](#page-133-0)s [Function Groups](#page-9-11) modes to **Verify**. For an example of activation sequence,

dAt [kVerifying](#page-98-11) state and before triggering to [kActivated](#page-98-7) state, [UCM](#page-9-2) shall call the [State Management](#page-10-2) UpdateRequest Service Interface VerifyUpdate method passing the list of [Function Groups](#page-9-11) defined in [SoftwareCluster](#page-133-0) [claimedFunc-](#page-134-1)

In the case a removal of a [Software Cluster](#page-10-1), the ClaimedFunctionGroups are removed in the [Machine](#page-9-5) configuration. Therefore, [UCM](#page-9-2) will call VerifyUpdate method

d[UCM](#page-9-2) state [kActivated](#page-98-7) shall be set after the new versions of updated [Soft-](#page-133-0)

The state management [\[4\]](#page-11-6) on the level of execution is handled by the [UCM](#page-9-2)'s client

[UCM](#page-9-2) has to be able to update several [SoftwareCluster](#page-133-0)s for an update campaign. However, these [SoftwareCluster](#page-133-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-9-2) splits the activation action

dApplicable version of [SoftwareCluster](#page-133-0) on which to apply delta shall be included into related [SoftwarePackage](#page-135-1)'s [deltaPackageApplicableVersion](#page-135-3) attribute.c

Applicable version of a [SoftwareCluster](#page-133-0) on which to apply delta is included into

dAt the invocation of method [Activate](#page-113-2), [UCM](#page-9-2) shall enable execution of any pending

53 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

related [SoftwarePackage](#page-135-1)'s [deltaPackageApplicableVersion](#page-135-3) attribute

you can refer to chapter [11.4](#page-123-0)

<span id="page-52-3"></span>**[SWS\_UCM\_00293] VerifyUpdate method**

passing an empty vector of [Function Groups](#page-9-11).

*Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

<span id="page-52-0"></span>**[SWS\_UCM\_00027] Delta Package version applicability**

<span id="page-52-2"></span>**[SWS\_UCM\_00025] Activation of [SoftwareCluster](#page-133-0)s**

changes from the previously processed [Software Packages](#page-10-0).c

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

[tionGroup](#page-134-1) attribute of the class.c

<span id="page-52-1"></span>**[SWS\_UCM\_00107] Activated state**

[wareCluster](#page-133-0)s have been verified.c

from the general package processing.

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00007](#page-19-6)

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00021](#page-20-6)

controlling the update process.

Management

Every call to [ProcessSwPackage](#page-111-1) makes necessary preparations of possible actions on the [Software Cluster](#page-10-1) ([ActionType](#page-99-3) [\[SWS\\_UCM\\_00132\]](#page-99-2)) : [kInstall](#page-99-4), [kRe](#page-99-5)[move](#page-99-5), [kUpdate](#page-99-6), [kUpdateConfiguration](#page-99-7). The [Activate](#page-113-2) call finalises the started actions during processing and then [UCM](#page-9-2) applies changes at activation that were still pending from processing, like for instance updating the list of processes managed by

After [Activate](#page-113-2), the new set of [SoftwareCluster](#page-133-0)s can be started. Activation covers

d[UCM](#page-9-2) shall activate all the [Software Clusters](#page-10-1) extracted from the [Software](#page-10-0)

The activation method could lead to a full system reset. When [Software Package](#page-10-0) updates underlying OS, [AUTOSAR Adaptive Platform](#page-9-1) or any [Adaptive Appli](#page-9-3)[cation](#page-9-3) which is configured to be part of [Function Group](#page-9-11) [MachineFG](#page-9-12), the execution of updated software occurs through system reset by calling [State Management](#page-10-2) UpdateRequest Service Interface ResetMachine method. Meta-data of [Software](#page-10-0)

dAfter the Machine Reset, update sequence is continued by [UCM](#page-9-2) if UpdateRequest ResetMachineNotifier field equal kSuccessful otherwise if the ResetMachineNotifier equals kFailed, update verification failed which triggers a rollback.c

In principle, it is possible to activate multiple versions of the same [SoftwareCluster](#page-133-0) in one activation step. This could be useful for example with delta package updates but does not apply to firmware updates. The specification does not prohibit to create this kind of chained updates. The decision to use chained updates should be based on safety aspects and the applicability of the underlying update technology, if the update is for a classic or an adaptive platform, if a file system is involved or if the used platform

dIf [SoftwarePackage](#page-135-1).[ActionType](#page-99-3) is set to updateConfiguration, then [UCM](#page-9-2) shall use

54 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

all the processed [Software Packages](#page-10-0) for all the clients.

<span id="page-53-2"></span>**[SWS\_UCM\_00022] Activation of [Software Clusters](#page-10-1)**

<span id="page-53-1"></span>**[SWS\_UCM\_00371] [UCM](#page-9-2) rollback after failed Machine restart**

[Execution Management](#page-9-13).

*Upstream requirements:* [RS\\_UCM\\_00021](#page-20-6)

[Packages](#page-10-0) when [Activate](#page-113-2) is called.c

[Package](#page-10-0) defines the activation method.

*Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

<span id="page-53-0"></span>**[SWS\_UCM\_00342] Update configuration only**

empty vector with UpdateRequest interface.c

*Upstream requirements:* [RS\\_UCM\\_00028,](#page-21-1) [RS\\_UCM\\_00029,](#page-21-2) [RS\\_UCM\\_00003](#page-18-5)

even support it.

Management

<span id="page-54-0"></span>**7.4.1.1 Error handling for [Activate](#page-113-2)**

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

1. [\[SWS\\_UCM\\_00241\]](#page-54-3)

2. [\[SWS\\_UCM\\_00329\]](#page-32-3)

3. [\[SWS\\_UCM\\_00026\]](#page-54-1)

4. [\[SWS\\_UCM\\_00258\]](#page-33-3)

5. [\[SWS\\_UCM\\_00242\]](#page-55-1)

6. [\[SWS\\_UCM\\_00280\]](#page-55-5)

*Upstream requirements:* [RS\\_UCM\\_00021](#page-20-6)

<span id="page-54-1"></span>**[SWS\_UCM\_00026] Dependency Check** *Upstream requirements:* [RS\\_UCM\\_00007](#page-19-6)

[plicationError](#page-9-10) [kDependencyMissing](#page-119-26).c

cies, a PASSED shall be reported alternatively.c

*Upstream requirements:* [RS\\_UCM\\_00007](#page-19-6)

error code.

c

<span id="page-54-4"></span>**[SWS\_UCM\_00281] [Activate](#page-113-2) error handling order**

<span id="page-54-3"></span>**[SWS\_UCM\_00241] [Activate](#page-113-2) OperationNotPermitted**

or there are no processed Software Packages.c

d[Activate](#page-113-2) method shall check the following error conditions and return the respective

dActivate shall raise the error [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6) in case the [UCM](#page-9-2) Update State ([updateState](#page-98-10)) of [CurrentStatus](#page-106-2) is not [kPreparing](#page-98-5)

dDuring the Update State ([updateState](#page-98-10)) [kActivating](#page-98-4), [UCM](#page-9-2) shall perform a [de](#page-9-16)[pendency check](#page-9-16) to ensure that all the [Software Clusters](#page-10-1) having dependencies are not missing any necessary [Software Cluster](#page-10-1) as defined by [dependsOn](#page-134-2) and do not conflict towards each other as defined by [conflictsTo](#page-134-3), otherwise return [Ap-](#page-9-10)

dWhen at least one or several dependencies are missing, [UCM](#page-9-2) shall report FAILED to the [UCM\\_MISSING\\_DEPENDENCIES](#page-82-4) production error. When no missing dependen-

If [Activate](#page-113-2) method cannot establish an Update Session with [State Management](#page-10-2),

55 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-54-2"></span>**[SWS\_UCM\_00363] Missing dependencies is triggering production error**

it returns [kUpdateSessionRejected](#page-119-4), see [\[SWS\\_UCM\\_00258\]](#page-33-3).

Management

<span id="page-55-1"></span>**[SWS\_UCM\_00242] [Activate](#page-113-2) PrepareUpdateFailed**

<span id="page-55-5"></span>**[SWS\_UCM\_00280] [Activate](#page-113-2) VerificationFailed**

case of verification failure returned by [State Management](#page-10-2).c

maintain backups of updated or removed [Software Packages](#page-10-0).

<span id="page-55-3"></span>**[SWS\_UCM\_00110] Rolling-back the software update**

<span id="page-55-4"></span>**[SWS\_UCM\_00299] Verify rolled back Software Clusters**

d[Activate](#page-113-2) shall raise the error [ApplicationError](#page-9-10) [kPrepareUpdateFailed](#page-119-27) in

d[Activate](#page-113-2) shall raise the error [ApplicationError](#page-9-10) [kVerificationFailed](#page-119-28) in

<span id="page-55-2"></span>**[SWS\_UCM\_00005] Rollback to the software prior to Finish the update process**

d[UCM](#page-9-2) shall provide a method [Rollback](#page-113-3) to recover from an activation that went wrong.c

Rollback can be called in the case of A/B partitions or [UCM](#page-9-2) uses some other solution to

dAt Update State [kRollingBack](#page-98-12), [UCM](#page-9-2) shall disable the changes done by the software update by calling [State Management](#page-10-2) UpdateRequest Service Interface PrepareRollback method for each [Function Group](#page-9-11) of the processed [Software](#page-10-1) [Cluster](#page-10-1) in the [update cycle](#page-9-8). Then [UCM](#page-9-2) shall call [State Management](#page-10-2) UpdateRequest Service Interface ResetMachine method if any [Software Cluster](#page-10-1)

If a reset of the [Machine](#page-9-5) is not necessary, an implementation specific way to inform [Execution Management](#page-9-13) that a [Software Cluster](#page-10-1) was updated can be per-

dAfter a [UCM](#page-9-2) successful [Rollback](#page-113-3) using call [State Management](#page-10-2) UpdateRequest Service Interface PrepareRollback method and optional Machine reset or manifest

56 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

case of activation state transition failure from [State Management](#page-10-2) side.c

*Upstream requirements:* [RS\\_SM\\_00001](#page-18-7)

*Upstream requirements:* [RS\\_UCM\\_00021](#page-20-6)

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

*Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

requires a machine reboot to be rolled back.c

*Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

<span id="page-55-0"></span>**7.4.2 Rollback**

formed.

Management

reparse, [UCM](#page-9-2) shall call [State Management](#page-10-2) UpdateRequest Service Interface VerifyUpdate method to confirm that all [Software Clusters](#page-10-1) impacted by update are

dWhen a [Rollback](#page-113-3) is failing, [UCM](#page-9-2) shall report FAILED to the [UCM\\_ROLLBACK\\_-](#page-81-7) [FAILED](#page-81-7) production error. When the [Rollback](#page-113-3) succeeds, a PASSED shall be reported

<span id="page-56-3"></span>**[SWS\_UCM\_00368] UCM FAILED PREPAREROLLBACK is triggering production**

dIf any call of the [State Management](#page-10-2) UpdateRequest Service Interface PrepareRollback returns error kFailed too many times (maximumNumberOfRetries) or for too long (retryIntervalTime with role prepareUpdate), [UCM](#page-9-2) shall report FAILED to the [UCM\\_PREPAREROLLBACK\\_FAILED](#page-85-6) production error. When the Prepare Rollback

<span id="page-56-4"></span>**[SWS\_UCM\_00369] UCM REJECTED PREPAREROLLBACK is triggering produc-**

dIf any call of the [State Management](#page-10-2) UpdateRequest Service Interface PrepareRollback returns error kRejected too many times (maximumNumberOfRetries) or for too long (retryIntervalTime with role prepareUpdate), [UCM](#page-9-2) shall report FAILED to the [UCM\\_PREPAREROLLBACK\\_REJECTED](#page-85-7) production error. When the Prepare Roll-

d[Rollback](#page-113-3) method shall check the following error conditions and return the respective

57 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-56-2"></span>**[SWS\_UCM\_00302] Rollback failing is triggering production error** *Upstream requirements:* [RS\\_UCM\\_00045,](#page-21-5) [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00027](#page-21-6)

still safe to be launched.c

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-56-0"></span>**7.4.2.1 Error handling for [Rollback](#page-113-3)**

*Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

1. [\[SWS\\_UCM\\_00239\]](#page-57-2)

succeeds, a PASSED shall be reported alternativelyc

back accepted, a PASSED shall be reported alternatively.c

<span id="page-56-1"></span>**[SWS\_UCM\_00282] [Rollback](#page-113-3) error handling order**

alternatively.c

**error**

**tion error**

error code.

c

Management

<span id="page-57-2"></span>**[SWS\_UCM\_00239] [Rollback](#page-113-3) OperationNotPermitted**

which are referred as [Boot options](#page-9-17) in this document.

*Upstream requirements:* [RS\\_UCM\\_00021](#page-20-6)

<span id="page-57-3"></span>**[SWS\_UCM\_00094] Management of executable software**

dRollback shall raise the error [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6) in case [UCM](#page-9-2) current Update State ([updateState](#page-98-10)) is not [kActivated](#page-98-7), [kVerifying](#page-98-11)

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-9-2) state and this is managed by the [UCM](#page-9-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[3\]](#page-11-5) might be started before [UCM](#page-9-2). In this case there can't be direct interface between [UCM](#page-9-2) and Execution Management [\[3\]](#page-11-5) to define which versions of software would be executed. Instead this would be controlled through persistent controls

d[UCM](#page-9-2) shall manage which version of software is available for the Execution Manage-

During the [kActivating](#page-98-4) Update State ([updateState](#page-98-10)), [UCM](#page-9-2) modifies the [Boot op](#page-9-17)[tions](#page-9-17) so that in the next restart for the updated software the new versions will be executed. In the [kRollingBack](#page-98-12) state, [UCM](#page-9-2) modifies the [Boot options](#page-9-17) so that in the

In the last step of an update cycle the UCM removes every artifact of the performed update which is not of use anymore and leaves the system in a state in which a new

58 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

next restart of the updated software the original versions will be executed.

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

nor [kRollingBackFailed](#page-98-9).c

<span id="page-57-0"></span>**7.4.3 Boot options**

ment [\[3\]](#page-11-5) to launch.c

<span id="page-57-1"></span>**7.5 Cleanup Phase**

update cycle can be performed.

Management

<span id="page-58-0"></span>**7.5.1 Cleanup**

[Packages](#page-10-0).

<span id="page-58-1"></span>**7.6 Status Reporting**

specified in the [7.3.3](#page-44-0) and [7.4.1.](#page-51-2)

order.

<span id="page-58-3"></span>**[SWS\_UCM\_00020] Finishing the packages activation**

porary data of the processed Software Packages.c

<span id="page-58-4"></span>**[SWS\_UCM\_00259] Ending the update session**

*Upstream requirements:* [RS\\_UCM\\_00021,](#page-20-6) [RS\\_UCM\\_00018](#page-20-2)

<span id="page-58-2"></span>**[SWS\_UCM\_00240] [Finish](#page-114-2) OperationNotPermitted** *Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00026](#page-21-0)

d[UCM](#page-9-2) shall provide a method [Finish](#page-114-2) to commit all the changes and clean up all tem-

[UCM](#page-9-2) should also remove [Software Packages](#page-10-0), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-10-0)

d[UCM](#page-9-2) shall call [State Management](#page-10-2) UpdateRequest Service Interface StopUp-

dFinish shall raise the error [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6) in case there are no activated nor rolled-back [Software Packages](#page-10-0) pending finalization (i.e [UCM](#page-9-2) Update State ([updateState](#page-98-10)) is not [kActivated](#page-98-7) nor [kRolledBack](#page-98-8).c

For [UCM](#page-9-2) to be able to free all unneeded resources while processing the [Finish](#page-114-2) request, it is up to the vendor and platform specific implementation to make sure that

Once [Software Packages](#page-10-0) are transferred to [UCM](#page-9-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-9-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-9-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-9-2) can be queried using the field [CurrentStatus](#page-106-2). The field consists of a tuple of states, an Update State which indicates the state of the state machine, shown in Fig. [7.5,](#page-59-1) and the Running State which describes if the current Update state is running or suspended. This diagram does not include behaviour after a reset.

59 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

obsolete versions of changed [SoftwareCluster](#page-133-0)s aren't executed anymore.

dateSession method when [UCM](#page-9-2) is exiting the [kCleaningUp](#page-98-13) state.c

*Upstream requirements:* [RS\\_UCM\\_00015](#page-20-5)

Management

Preparation phase

ProcessSwPackage, Cancel

Reverting Activating Activation

Activate

kPreparing

Finishing Activating Failure

Finish OnFailure

RevertProcessedSwPackages

kVerifying do / MonitorApplicationRestart

OnSuccess

kActivating do / DependencyCheck failure

TransferStart, TransferData, TransferExit

Examples can be found of how [UCM](#page-9-2) and its [CurrentStatus](#page-106-2) field behave including

PackageManagerStatus

Activation Phase

Preparation

kActivated

Rollback

OnFailure

<span id="page-59-1"></span>**Figure 7.5: State Machine for an update cycle with the [PackageManagement](#page-105-4) service**

[UCM](#page-9-2) supported method calls for each value of the Update State ([updateState](#page-98-10)) of the

60 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Rollback OnSuccess

dThe global state of [UCM](#page-9-2) shall be provided using the field [CurrentStatus](#page-106-2)c

Initial

Preparation

reset management in chapter [11](#page-121-0) Sequence Diagram.

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

CleaningUp phase

kCleaningUp

do / clean up

kRollingBack do / roll back to old version

**interface including the update phases.**

field [CurrentStatus](#page-106-2) are shown in Fig. [7.5.](#page-59-1)

Rollback

kRollingBackFailed

OnFailure

kRolledBack

Finish

OnSuccess

CleaningUp

<span id="page-59-0"></span>**[SWS\_UCM\_00019] Status Field of Package Management**

Management

<span id="page-60-0"></span>**7.6.1 Preparation phase of Package Management**

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

**Cancel call**

[kPreparing](#page-98-5).c

d[kPreparing](#page-98-5) shall be the default state.c

<span id="page-60-5"></span>**[SWS\_UCM\_00149] Stay in Preparing state**

with error code [kProcessSwPackageCanceled](#page-119-24).c

<span id="page-60-2"></span>**[SWS\_UCM\_00080] Default state of Package Management**

d[kPreparing](#page-98-5) shall be kept as [CurrentStatus](#page-106-2) when [ProcessSwPackage](#page-111-1) returns

<span id="page-60-6"></span>**[SWS\_UCM\_00151] Entering the Ready state of Package Management after a**

dIf [ProcessSwPackage](#page-111-1) has been cancelled, [UCM](#page-9-2) shall return error code [kProcessS](#page-119-24)[wPackageCanceled](#page-119-24) and set state to kReady only if at least one other [Software](#page-10-0)

dCalling [ProcessSwPackage](#page-111-1) shall preserve the Update State ([updateState](#page-98-10)) [kPreparing](#page-98-5). Processing shall only be possible in the Update State ([updateState](#page-98-10)[\)](#page-98-5)

d[UCM](#page-9-2) shall return [ApplicationError](#page-9-10) [kOperationNotPermitted](#page-119-6) if [ProcessS](#page-111-1)[wPackage](#page-111-1) is called by a client with [UCM](#page-9-2) at Update State ([updateState](#page-98-10)) of [Cur-](#page-106-2)

<span id="page-60-4"></span>**[SWS\_UCM\_00083] Entering the Ready state of Package Management after a**

dkReady state shall be set after a [Software Package](#page-10-0) processing has been com-

61 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Package](#page-10-0) was previously processed during this processing operation.c

<span id="page-60-1"></span>**[SWS\_UCM\_00266] OperationNotPermitted error and UCM state**

<span id="page-60-3"></span>**[SWS\_UCM\_00081] Processing of Software Packages.**

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00004](#page-18-3)

[rentStatus](#page-106-2) different than [kPreparing](#page-98-5).c

**successful processing operation** *Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

pleted successfully.c

Management

<span id="page-61-1"></span>**[SWS\_UCM\_00265] state transition due to [ProcessSwPackage](#page-111-1) error**

dIf [ProcessSwPackage](#page-111-1) raises an [ApplicationError](#page-9-10) other than [kProcessS](#page-119-24)[wPackageCanceled](#page-119-24), it shall transition from kProcessing to kIdle if no other Software Packages were previously processed during this processing operation, or kReady if at least one other Software Package was previously processed before the

<span id="page-61-3"></span>**[SWS\_UCM\_00152] Entering the Preparing state of Package Management after a**

d[kPreparing](#page-98-5) state shall be set when [Activate](#page-113-2) fails due to an [ApplicationError](#page-9-10)

<span id="page-61-2"></span>**[SWS\_UCM\_00084] Entering the kActivating Update State ([updateState](#page-98-10)) of**

d[kActivating](#page-98-4) shall be set as Update State ([updateState](#page-98-10)) when [Activate](#page-113-2) is called. This triggers the dependency check and returns [ApplicationError](#page-9-10) [kDe-](#page-119-26)

<span id="page-61-4"></span>**[SWS\_UCM\_00153] Action in kActivating Update State ([updateState](#page-98-10)) of Pack-**

dWhen [kActivating](#page-98-4) is set as Update State ([updateState](#page-98-10)) and after the [State](#page-10-2) [Management](#page-10-2) UpdateRequest Service Interface RequestUpdateSession method call by [UCM](#page-9-2), the [UCM](#page-9-2) shall call the [State Management](#page-10-2) UpdateRequest Service Interface PrepareUpdate method for the concerned [Software Cluster](#page-10-1) including

In the case of installation of a new [Software Cluster](#page-10-1), the ClaimedFunctionGroups of this new [Software Cluster](#page-10-1) are not yet configured in the [Machine](#page-9-5). Therefore, UCM will call PrepareUpdate method passing an empty vector of [Function](#page-9-11)

62 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

a list of all [Function Groups](#page-9-11) belonging to that [Software Cluster](#page-10-1).c

*Status:* OBSOLETE

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

[pendencyMissing](#page-119-26) if this check fails.c

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

**missing dependency**

[kDependencyMissing](#page-119-26).c

**Package Management**

**age Management**

[Groups](#page-9-11).

*Upstream requirements:* [RS\\_UCM\\_00015,](#page-20-5) [RS\\_UCM\\_00026](#page-21-0)

<span id="page-61-0"></span>**7.6.2 Activation phase of Package Management**

failed processing operation, and shall perform clean-up actions.c

Management

<span id="page-62-0"></span>**[SWS\_UCM\_00260] PrepareUpdate, VerifyUpdate and PrepareRollback orders**

d[UCM](#page-9-2) shall compute the order of the [State Management](#page-10-2) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback method calls

<span id="page-62-2"></span>**[SWS\_UCM\_00261] PrepareUpdate, VerifyUpdate and PrepareRollback syn-**

dCalls to [State Management](#page-10-2) UpdateRequest Service Interface PrepareUpdate,

dIf any call of the [State Management](#page-10-2) UpdateRequest Service Interface Prepare-Update method returns error kRejected too many times ([maximumNumberOfRe](#page-137-2)[tries](#page-137-2)) or for too long ([retryIntervalTime](#page-137-3) with role [prepareUpdate](#page-137-4)), [UCM](#page-9-2) shall transition from [kActivating](#page-98-4) to [kPreparing](#page-98-5) state and report FAILED to the [UCM\\_-](#page-83-7) [PREPAREUPDATE\\_REJECTED](#page-83-7). When the update preparation of the update accepted,

dIf any one of the [State Management](#page-10-2) UpdateRequest Service Interface Prepare-Update method returns error kFailed, [UCM](#page-9-2) shall transition from [kActivating](#page-98-4) to [kPreparing](#page-98-5) states and report FAILED to the [UCM\\_PREPAREUPDATE\\_FAILED](#page-83-8). When the update preparation of the update succeeds, a PASSED shall be reported alterna-

d[kVerifying](#page-98-11) shall be set as Update State ([updateState](#page-98-10)) when the [dependency](#page-9-16) [check](#page-9-16) have been performed successfully (all dependencies are satisfied) and that the preparation of the [Software Clusters](#page-10-1) by the [State Management](#page-10-2) has been

The machine could most likely be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected [Function Groups](#page-9-11) or the platform could be restarted. Immediately after the processed [Software Package](#page-10-0) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like

63 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-62-1"></span>**[SWS\_UCM\_00154] Entering the Verifying state of Package Management**

from the dependency model included in the [Software Cluster](#page-10-1) manifests.c

VerifyUpdate and PrepareRollback methods shall not be concurrent.c

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_UCM\\_00021,](#page-20-6) [RS\\_UCM\\_00030](#page-21-4)

**chronous calls**

tively.c

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

a PASSED shall be reported alternatively.c

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

successfully performed.c

<span id="page-62-3"></span>**[SWS\_UCM\_00263] Update preparation failure**

<span id="page-62-4"></span>**[SWS\_UCM\_00373] Update preparation rejected**

Management

[Functional Cluster](#page-9-6) [Platform Health Management](#page-9-18) [\[5\]](#page-11-7) is running and user can be protected from any issues caused by the update after the update has finished.

An update could most likely require to reparse the manifests after performing the atomic activation of the [Software Clusters](#page-10-1) (switching A/B partition, changing sym-

<span id="page-63-1"></span>**[SWS\_UCM\_00085] Entering the kActivated Update State ([updateState](#page-98-10)) of**

d[kActivated](#page-98-7) Update State ([updateState](#page-98-10)) shall be set when the VerifyUpdate method of [State Management](#page-10-2) service interface UpdateRequest is returned suc-

By a successful return of VerifyUpdate, [UCM](#page-9-2) assumes all impacted [Function](#page-9-11) [Groups](#page-9-11) (the ones related to the processed [Software Package](#page-10-0)) have been suc-

[kVerifying](#page-98-11) state gives the client controlling the update process a chance to perform verification test by calling [State Management](#page-10-2) UpdateRequest Service Interface [SWS\_SM\_91017] VerifyUpdate method, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive](#page-9-1)

If the system check is successful, the client can decide either to [Rollback](#page-113-3) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-114-2) so that the changes of processed software become permanent. By calling [Finish](#page-114-2) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-114-2) succeeds (including the clean-up), the current [Cur-](#page-106-2)

For [Rollback](#page-113-3) the update software needs to be deactivated and possibly reactivated from original version, e.g. self-update of [UCM](#page-9-2). For this reason [Rollback](#page-113-3) is also performed through two states, similarly as activation. Calling [Rollback](#page-113-3) sets [UCM](#page-9-2) into [kRollingBack](#page-98-12) state where original software version is made executable and where original software is activated by the [State Management](#page-10-2). This is started by calling [State Management](#page-10-2) UpdateRequest Service Interface [SWS\_SM\_91017] PrepareRollback method for each [Software Cluster](#page-10-1). On success, [UCM](#page-9-2) goes to [kRollingBack](#page-98-12) state. In this state all the changes introduced during update process

<span id="page-63-0"></span>**[SWS\_UCM\_00126] Entering the [kRollingBack](#page-98-12) state after a Rollback call**

64 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

have been deactivated and can be cleaned by calling [Finish](#page-114-2).

dThe state [kRollingBack](#page-98-12) shall be set when [Rollback](#page-113-3) is called.c

*Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

[Platforms](#page-9-1) and still perform a [Rollback](#page-113-3) if verification indicates the need for it.

links, etc.) if a machine reset is not needed.

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

cessfully restarted and verified.

[rentStatus](#page-106-2) changes to [kPreparing](#page-98-5).

**Package Management**

cessfully.c

Management

<span id="page-64-1"></span>**[SWS\_UCM\_00155] Entering the kRolling-Back state after a failure in the kVerify-**

dThe state [kRollingBack](#page-98-12) shall be set if any of the [State Management](#page-10-2) UpdateRequest Service Interface VerifyUpdate method calls returns the result

dIf any call of the [State Management](#page-10-2) UpdateRequest Service Interface VerifyUpdate returns error kRejected too many times ([maximumNumberOfRetries](#page-137-2)) or for too long ([retryIntervalTime](#page-137-3) with role [prepareUpdate](#page-137-4)), [UCM](#page-9-2) shall transition to [kRollingBack](#page-98-12) state and report FAILED to the [UCM\\_UPDATE\\_VERIFICATION\\_-](#page-85-8) [REJECTED](#page-85-8) production error. When the update verification accepted, a PASSED shall

<span id="page-64-5"></span>**[SWS\_UCM\_00370] UCM FAILED Verification is triggering production error**

dIf any call of the [State Management](#page-10-2) UpdateRequest Service Interface VerifyUpdate returns error kFailed too many times ([maximumNumberOfRetries](#page-137-2)) or for too long ([retryIntervalTime](#page-137-3) with role [prepareUpdate](#page-137-4)), [UCM](#page-9-2) shall transition to [kRollingBack](#page-98-12) state and report FAILED to the [UCM\\_VERIFICATION\\_FAILED](#page-84-5) production error. When the update verification accepted, a PASSED shall be reported

dThe state [kRollingBack](#page-98-12) shall be set when [UCM](#page-9-2) calls [State Management](#page-10-2) Up-

dIf [Rollback](#page-113-3) is failing, [UCM](#page-9-2) [CurrentStatus](#page-106-2) shall transition from [kRollingBack](#page-98-12) to

<span id="page-64-4"></span>**[SWS\_UCM\_00301] Retry ro Rollback again when UCM is in kRollingBackFailed**

dIf [Rollback](#page-113-3) method is called while being at [kRollingBackFailed](#page-98-9), [UCM](#page-9-2) [Cur-](#page-106-2)

65 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[rentStatus](#page-106-2) shall transition from [kRollingBackFailed](#page-98-9) to [kRollingBack](#page-98-12).c

*Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

<span id="page-64-2"></span>**[SWS\_UCM\_00264] Update verification rejected** *Upstream requirements:* [RS\\_UCM\\_00030,](#page-21-4) [RS\\_UCM\\_00008](#page-19-5)

**ing state**

kFailed.c

be reported alternatively.c

alternatively.c

*Upstream requirements:* [RS\\_UCM\\_00030](#page-21-4)

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

[kRollingBackFailed](#page-98-9).c

**state**

<span id="page-64-0"></span>**[SWS\_UCM\_00111] Entering the [kRollingBack](#page-98-12) state** *Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

dateRequest Service Interface PrepareRollback method.c

<span id="page-64-3"></span>**[SWS\_UCM\_00300] Software Cluster failing to rollback**

Management

<span id="page-65-0"></span>**7.6.3 Cleaning up phase of Package Management**

*Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

[ware Packages](#page-10-0) cannot be used anymore by [UCM](#page-9-2).

*Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

<span id="page-65-4"></span>**[SWS\_UCM\_00163] Action in Cleaning-up state** *Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

<span id="page-65-1"></span>**[SWS\_UCM\_00127] Finishing update sequence** *Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

<span id="page-65-5"></span>**[SWS\_UCM\_00164] Cleaning up of Software Packages** *Upstream requirements:* [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00030](#page-21-4)

packages that are not needed anymore.c

perform cleanup actions.c

**[Packages](#page-112-2) call**

cleanup actions.c

wareCluster to the [UCM](#page-9-2).c

started.c

*Upstream requirements:* [RS\\_UCM\\_00015](#page-20-5)

activated [Software Packages](#page-10-0).c

<span id="page-65-2"></span>**[SWS\_UCM\_00146] Entering the Cleaning-up state after a Finish call**

<span id="page-65-6"></span>**[SWS\_UCM\_00331] Delete Software Package at kCleaningUp**

dThe state [kCleaningUp](#page-98-13) shall be set when [Finish](#page-114-2) is called and the [UCM](#page-9-2) starts to

dWhen [UCM](#page-9-2) is entering [kCleaningUp](#page-98-13) from [kActivated](#page-98-7) then [UCM](#page-9-2) shall delete the

Due to downgrade protection of [\[SWS\\_UCM\\_00103\]](#page-70-4), the successfully activated [Soft-](#page-10-0)

<span id="page-65-3"></span>**[SWS\_UCM\_00162] Entering the Cleaning-up state after a [RevertProcessedSw-](#page-112-2)**

dThe state [kCleaningUp](#page-98-13) shall be set when [RevertProcessedSwPackages](#page-112-2) is called in [kPreparing](#page-98-5) Update State ([updateState](#page-98-10)) and the [UCM](#page-9-2) starts to perform

dWhen [kCleaningUp](#page-98-13) state is set, the [UCM](#page-9-2) shall clean up all data of the processed

dIn [kCleaningUp](#page-98-13) state, the [UCM](#page-9-2) may remove (from the UCM buffer for instance) the "physical" Software Package (e.g. zip file) that was used to transport the the Soft-

d[kPreparing](#page-98-5) shall be set when [Finish](#page-114-2) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be

66 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-66-1"></span>**[SWS\_UCM\_00147] Return to the Prpearing state from Cleaning-up state**

d[kPreparing](#page-98-5) state shall be set when the Clean-up operation has been completed

Some steps in the [UCM](#page-9-2) state machine are able to take up valuable time and resources which have to be released in some scenarios, e.g. shutting down the ECU. To handle such situations in uncritical states, [UCM](#page-9-2) provides the methods [Suspend](#page-117-4) and [Resume](#page-117-5)

d[UCM](#page-9-2) may be able to pause and save any long lasting work currently done and resume

dIf suspend and resume is not supported by [UCM](#page-9-2) implementation the methods [Sus-](#page-117-4)

<span id="page-66-4"></span>**[SWS\_UCM\_00387] [Suspend](#page-117-4) the execution of potentially long running Update**

dIf suspend and resume is supported the Running State ([runningState](#page-98-14)) of the [Cur](#page-106-2)[rentStatus](#page-106-2) shall be set to [kSuspended](#page-99-8) if [Suspend](#page-117-4) has been called and any work shall be saved. This shall at least be supported for the Update States ([updateState](#page-98-10))

<span id="page-66-5"></span>**[SWS\_UCM\_00388] Resume the execution of potentially long running Update**

dThe Running State of the [CurrentStatus](#page-106-2) shall be set to [kRunning](#page-99-9) if [Resume](#page-117-5) has

67 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[pend](#page-117-4) and [Resume](#page-117-5) shall always return the error [kOperationNotPermitted](#page-119-6).c

*Upstream requirements:* [RS\\_UCM\\_00024](#page-20-0)

to be able to pause and continue the execution.

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

been called. Any work previously saved shall be resumed.c

[kPreparing](#page-98-5) or [kCleaningUp](#page-98-13)c

<span id="page-66-2"></span>**[SWS\_UCM\_00385] Suspend and resume support**

<span id="page-66-3"></span>**[SWS\_UCM\_00386] Suspend and resume not support**

<span id="page-66-0"></span>**7.6.4 Suspend and resume**

successfully.c

it later.c

**States**

**States**

Management

<span id="page-67-2"></span>**[SWS\_UCM\_00389] Error behaviour for resume**

shall return the error [kOperationNotPermitted](#page-119-6).c

dIf [Resume](#page-117-5) has been called and the Running State is not set to [kSuspended](#page-99-8), UCM

Even while being suspended, the [UCM](#page-9-2) still returns information about the currently available [Software Packages](#page-10-0) and the [Software Clusters](#page-10-1) which are handled in the current [update cycle](#page-9-8), as well as the history and the progress of a possible process-

<span id="page-67-3"></span>**[SWS\_UCM\_00390] Error behaviour of service interface during suspension**

dIf the Running State is set to [kSuspended](#page-99-8) all methods of the [PackageManagement](#page-105-4) service interface shall return the error [kOperationNotPermitted](#page-119-6) with exception of:

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-9-2) needs to be

The way for [UCM](#page-9-2) to detect uncontrolled reset is project specific. [UCM](#page-9-2) could use hardware platform specific registers to detect Soft/Hard reset. Or it could access PHM

68 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

• [GetSwClusterChangeInfo](#page-115-2)

• [GetSwClusterManifestInfo](#page-116-3)

<span id="page-67-0"></span>**7.7 Robustness against reset**

<span id="page-67-1"></span>**[SWS\_UCM\_00157] Detection of reset** *Upstream requirements:* [RS\\_UCM\\_00027](#page-21-6)

robust against interruptions like power downs.

dAt start up [UCM](#page-9-2) shall identify if uncontrolled reset occurred.c

• [GetSwClusterInfo](#page-115-3)

• [GetSwPackages](#page-116-2)

• [GetProgress](#page-117-3)

c

ing of a [Software Package](#page-10-0).

• [GetHistory](#page-114-3)

• [GetId](#page-106-3)

Management

Functional Cluster to detect uncontrolled reset. [UCM](#page-9-2) could also check that the [Cur](#page-106-2)[rentStatus](#page-106-2) persistent field does not contain the expected Update State ([updateS](#page-98-10)[tate](#page-98-10)) e.g. expecting the Update State to be [kVerifying](#page-98-11) if the reset occured during

dAfter an uncontrolled reset, [UCM](#page-9-2) shall check non volatile memory integrity, recover processed artifacts in case it is corrupted and resume interrupted actions in order to

After an uncontrolled reset, it can be possible as an example for [UCM](#page-9-2) to confirm consistency of any processed artifacts based on [ArtifactChecksum](#page-129-1) class associated to [SoftwareCluster](#page-133-0). If checksum value of an artifact does not match, it can be deleted

d[UCM](#page-9-2) shall persist [CurrentStatus](#page-106-2) state field to be able to resume on-going update

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-9-2) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset

d[GetHistory](#page-114-3) method shall retrieve all actions that have been performed by [UCM](#page-9-2) within

In the case the [UCM](#page-9-2) Client requests a rollback after a successful activation, [Cur](#page-106-2)[rentStatus](#page-106-2) field transitioning to [kActivated](#page-98-7), [GetHistory](#page-114-3) method will later return

69 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

return the system into a state from where [UCM](#page-9-2) can continue serving its Clients.c

the critical phase of an [update cycle](#page-9-8).

*Upstream requirements:* [RS\\_UCM\\_00027](#page-21-6)

*Upstream requirements:* [RS\\_UCM\\_00027](#page-21-6)

after an intended or unintended reboot.c

or modify the boot options to trigger a rollback.

and processed again.

<span id="page-68-0"></span>**7.7.1 Boot monitoring**

<span id="page-68-1"></span>**7.8 History**

<span id="page-68-4"></span>**[SWS\_UCM\_00115] History**

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

a specific time window input parameter.c

<span id="page-68-2"></span>**[SWS\_UCM\_00158] Cleanup of interrupted actions**

<span id="page-68-3"></span>**[SWS\_UCM\_00270] UCM internal state persistency**

Management

[HistoryType](#page-100-4), with subelement [resolution](#page-100-5) of type [ResultType](#page-100-6) equal to [kActi-](#page-100-7)

d[UCM](#page-9-2) shall return from [GetHistory](#page-114-3) method a vector of [HistoryType](#page-100-4) sorted in an

dWhen [UCM](#page-9-2) is entering [kVerifying](#page-98-11), [UCM](#page-9-2) shall save activation time based on [time-](#page-138-0)[BaseResource](#page-138-0) and activation result of processed [Software Packages](#page-10-0) in the his-

d[UCM](#page-9-2) shall keep in [HistoryType](#page-100-4) subelement [failureError](#page-100-8) the last failure error code as described in [\[SWS\\_UCM\\_00136\]](#page-119-0). If no error occurred, the stored value shall

dIf [UCM](#page-9-2) is failing to record a new entry in history, [UCM](#page-9-2) shall report a production error: [UCM\\_HISTORY\\_RECORD\\_FAILED](#page-81-8). Any successful history update shall report a pass

d[UCM](#page-9-2) shall provide a method [GetSwClusterInfo](#page-115-3) of the interface service [Package-](#page-105-4)[Management](#page-105-4) to provide the identifiers and versions of the [SoftwareCluster](#page-133-0)s that

70 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[vatedAndRolledBack](#page-100-7).

tory.c

be 0.c

<span id="page-69-4"></span>**[SWS\_UCM\_00292] History elements ordering**

<span id="page-69-2"></span>**[SWS\_UCM\_00160] Processing results records**

<span id="page-69-3"></span>**[SWS\_UCM\_00271] Keeping history of failure error code**

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

to this production error.c

are in state [kPresent](#page-96-5).c

<span id="page-69-0"></span>**7.9 Version Reporting**

*Status:* OBSOLETE *Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

<span id="page-69-5"></span>**[SWS\_UCM\_00303] failing to record history**

<span id="page-69-1"></span>**[SWS\_UCM\_00004] Report software information**

increasing chronological order.c

Management

<span id="page-70-3"></span>**[SWS\_UCM\_00030] Report changes** *Upstream requirements:* [RS\\_UCM\\_00011](#page-19-0)

*Status:* OBSOLETE

state [kPresent](#page-96-5).c

[ter](#page-133-0) that are in state [kAdded](#page-96-4), [kUpdating](#page-96-6) or [kRemoved](#page-96-7).c

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00011](#page-19-0)

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00011](#page-19-0)

[cationError](#page-9-10) [kSoftwareClusterMissing](#page-119-20).c

<span id="page-70-0"></span>**7.10 Securing Software Updates**

client in [UCM](#page-9-2)'s update sequence.

*Upstream requirements:* [RS\\_UCM\\_00031](#page-21-8)

<span id="page-70-1"></span>**[SWS\_UCM\_00185] Provide [SoftwareCluster](#page-133-0) general information**

<span id="page-70-2"></span>**[SWS\_UCM\_00311] Provide [SoftwareCluster](#page-133-0) general information**

For authentication of the [Software Package](#page-10-0), you can refer to [7.3.1](#page-34-1)

[OLD\\_VERSION\\_PACKAGE](#page-82-5) and delete the rejected [Software Package](#page-10-0).c

**than currently present and than previously removed**

d[UCM](#page-9-2) shall provide a method [GetSwClusterChangeInfo](#page-115-2) of the interface service [PackageManagement](#page-105-4) to provide the identifiers and versions of the [SoftwareClus-](#page-133-0)

dAt the invocation of method GetSwClusterDescription, [UCM](#page-9-2) shall return the version, type approval, license and release notes of the [SoftwareCluster](#page-133-0) that are in

dIn case the [SoftwareCluster](#page-133-0) referred by its name as input parameter to [GetSwClusterManifestInfo](#page-116-3) is not in state [kPresent](#page-96-5), [UCM](#page-9-2) shall raise [Appli-](#page-9-10)

[UCM](#page-9-2) provides service interface using ara::com. There is no authentication of the

<span id="page-70-4"></span>**[SWS\_UCM\_00103] Update to [Software Cluster](#page-10-1) version which is not newer**

dIf the [version](#page-135-2) of a [SoftwarePackage](#page-135-1) (returned by [GetSwPackages](#page-116-2)) is less than or equal to the [version](#page-135-2) of [SoftwareCluster](#page-133-0) (currently present returned by [GetSwClusterInfo](#page-115-3) or currently processed returned by [GetSwClusterChange-](#page-115-2)[Info](#page-115-2)), the [UCM](#page-9-2) methods [TransferExit](#page-109-1), [TransferData](#page-108-3) or [ProcessSwPackage](#page-111-1) shall raise the [ApplicationError](#page-9-10) [kOldVersion](#page-119-16), report a production error [UCM\\_-](#page-82-5)

71 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-71-4"></span>**[SWS\_UCM\_00190] Reinstallation of older [Software Cluster](#page-10-1) version than pre-**

dNew [Software Cluster](#page-10-1)s getting installed shall be compared with the history of all installed [Software Cluster](#page-10-1)s to prevent installation of a [Software Cluster](#page-10-1) with

d[UCM](#page-9-2) shall ensure that after processing updates, all the necessary changes to comply

The authentication tag of the Trusted Platform corresponding to the updated/removed/added executable files should also be updated/removed/added. See also Chapter "Trusted Platform" of the Execution Management [\[3\]](#page-11-5) for details on the Trusted Plat-

d[UCM](#page-9-2) shall offer its services only after its internal initialization has been completed, and

This requirement prevents calling [UCM](#page-9-2) subordinate API while internal initialization is

72 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00003,](#page-18-5) [RS\\_UCM\\_00031](#page-21-8)

a lower or equal version than previously installed.c

<span id="page-71-3"></span>**[SWS\_UCM\_00202] Trusted Platform compliance**

*Upstream requirements:* [RS\\_EM\\_00014](#page-18-8)

with the Trusted Platform are applied.c

<span id="page-71-0"></span>**7.11 Functional cluster lifecycle**

<span id="page-71-5"></span>**[SWS\_UCM\_00274] [UCM](#page-9-2) initialization** *Upstream requirements:* [RS\\_UCM\\_00044](#page-21-9)

then report **Running** state to [Execution Management](#page-9-13).c

on-going. The concrete initialization tasks are implementation specific.

There are no requirements of shutdown behaviour from [UCM](#page-9-2) functional cluster.

**viously removed**

form.

<span id="page-71-1"></span>**7.11.1 Startup**

<span id="page-71-2"></span>**7.11.2 Shutdown**

Management

<span id="page-72-0"></span>**7.12 Reporting**

d

c

**FAILED**

c

<span id="page-72-1"></span>**7.12.1 Security Events**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

• Action: ActionType

• Resolution: ResultType

• SW Name: SwNameType

<span id="page-72-3"></span>**[SWS\_UCM\_00403] Security events for UCM**

<span id="page-72-2"></span>**[SWS\_UCM\_00399] SEV SW UPDATE FAILED**

tion, see [\[SWS\\_UCM\\_00136\]](#page-119-0), failureError

• SW Version: StrongRevisionLabelString

*Name Description ID*

<span id="page-72-6"></span><span id="page-72-5"></span>successful.

SEV\_SW\_UPDATE\_SUCCESS A SW update operation was executed successfully. 94

dUpon failure to execute a SW update operation (ResultType kActivatedAndRolled-

<span id="page-72-4"></span>**[SWS\_UCM\_00407] Mapping of context data elements for SEV SW UPDATE**

• Error Code: Error Code with the application error that was raised during opera-

73 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Back, or kVerificationFailed), UCM Shall raise [SEV\\_SW\\_UPDATE\\_FAILED](#page-72-5).c

dUCM shall construct the SEv context data using the following mappings:

SEV\_SW\_UPDATE\_FAILED A SW update operation was requested, but it was not

Management

93

<span id="page-73-1"></span>**[SWS\_UCM\_00404] Security event context data definition: SEV\_SW\_UPDATE\_**

dUpon successful execution of a SW update operation (ResultType kActivated), UCM

<span id="page-73-2"></span>**[SWS\_UCM\_00408] Mapping of context data elements for SEV SW UPDATE SUC-**

74 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

dUCM shall construct the SEv context data using the following mappings:

• Received SW Version: StrongRevisionLabelString

**FAILED**

d

c

**CESS**

c

*Status:* DRAFT

*ID* 93

*Context Data Version* 1

Action uint8 ErrorCode uint8 Resolution uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*SEV Name SEV\_SW\_UPDATE\_FAILED*

SwName uint16 [128, encoding UTF-8] ReceivedSwVersion uint16 [32, encoding UTF-8]

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

• SW Name: SwNameType

• Action: ActionType

Shall raise [SEV\\_SW\\_UPDATE\\_SUCCESS](#page-72-6).c

<span id="page-73-0"></span>**[SWS\_UCM\_00400] SEV SW UPDATE SUCCESS**

*Description* A SW update operation was requested, but it was not successful.

*Context Data Data Type Allowed Values*

Management

<span id="page-74-4"></span>**[SWS\_UCM\_00405] Security event context data definition: SEV\_SW\_UPDATE\_**

<span id="page-74-2"></span>**[SWS\_UCM\_00401] string in the context data is shorter than SecurityEventCon-**

dIf a string in the context data is shorter than SecurityEventContextDataElement.maxLength, UCM shall construct the context data so that the string is terminated with a termination character and the following context data element is directly

<span id="page-74-3"></span>**[SWS\_UCM\_00402] string in the context data is longer than SecurityEventCon-**

dIf a string in the context data is longer than SecurityEventContextDataElement.maxLength, UCM shall truncate the string to SecurityEventContextDataEle-

During the update process [UCM](#page-9-2) interacts with [V-UCM](#page-9-7) and other function clusters. There are multiple events based on the response during the interaction as part of the update process. Therefore, it is important to provide a way to trace update process events within the [UCM](#page-9-2). The following trace points are introduced to be able to do analysis of

75 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**SUCCESS**

d

c

*Status:* DRAFT

*ID* 94

*Context Data Version* 1

Action uint8

**textDataElement.maxLength**

appended without any padding.c

**textDataElement.maxLength**

ment.maxLength.c

<span id="page-74-0"></span>**7.12.2 Log Messages**

<span id="page-74-1"></span>**7.12.2.1 Standardized Logging**

important events during an update process.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-18-9)

*SEV Name SEV\_SW\_UPDATE\_SUCCESS*

SwName uint16 [128, encoding UTF-8] ReceivedSwVersion uint16 [32, encoding UTF-8]

*Description* A SW update operation was executed successfully.

*Context Data Data Type Allowed Values*

Management

<span id="page-75-0"></span>**[SWS\_UCM\_00332] [Software Package](#page-10-0) transfer - Log successful [Software](#page-10-0)**

dWhenever [UCM](#page-9-2) successfully receives a [Software Package](#page-10-0) (see [\[SWS\\_UCM\\_00010\]](#page-36-1) ), [UCM](#page-9-2) shall log a DltMessage of type SoftwarePackageRe-

<span id="page-75-1"></span>**[SWS\_UCM\_00333] [Software Package](#page-10-0) transfer - Log failure of [Software](#page-10-0)**

dWhenever there is failure during [TransferData](#page-108-3)/[TransferExit](#page-109-1) in [UCM](#page-9-2) (see [\[SWS\\_UCM\\_00275\]](#page-38-2) and [\[SWS\\_UCM\\_00276\]](#page-41-2) ), [UCM](#page-9-2) shall log a DltMessage of type

<span id="page-75-2"></span>**[SWS\_UCM\_00334] [Software Package](#page-10-0) processing - Log successful [Software](#page-10-0)**

dWhenever [UCM](#page-9-2) is able to process the [Software Package](#page-10-0) successfully (see [\[SWS\\_UCM\\_00131\]](#page-105-3) ), [UCM](#page-9-2) shall log a DltMessage of type SoftwarePackagePro-

<span id="page-75-3"></span>**[SWS\_UCM\_00335] [Software Package](#page-10-0) processing - Log failure of [Software](#page-10-0)**

dWhenever there is failure during [Software Package](#page-10-0) processing (see [\[SWS\\_UCM\\_00277\]](#page-46-2) ), [UCM](#page-9-2) shall log a DltMessage of type SoftwarePackagePro-

<span id="page-75-4"></span>**[SWS\_UCM\_00336] [Software Cluster](#page-10-1) activation - Log installation of new**

dWhenever [UCM](#page-9-2) has successfully activated new [Software Cluster](#page-10-1) (see [\[SWS\\_UCM\\_00022\]](#page-53-2) ), [UCM](#page-9-2) shall log a DltMessage of type SoftwareClusterInstalled.c

<span id="page-75-5"></span>**[SWS\_UCM\_00337] [Software Cluster](#page-10-1) activation - Log update of existing**

dWhenever [UCM](#page-9-2) has successfully updated [Software Cluster](#page-10-1) to a newer version (see [\[SWS\\_UCM\\_00022\]](#page-53-2) ), [UCM](#page-9-2) shall log a DltMessage of type SoftwareClusterUp-

76 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**[Package](#page-10-0) transfer**

**[Package](#page-10-0) transfer**

**[Package](#page-10-0) processing**

**[Package](#page-10-0) processing**

**[Software Cluster](#page-10-1)**

**[Software Cluster](#page-10-1)**

dated.c

cessingFailed.c

ceived.c

cessed.c

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

SoftwarePackageTransferFailed.c

Management

<span id="page-76-0"></span>**[SWS\_UCM\_00338] [Software Cluster](#page-10-1) activation - Log removal of existing**

dWhenever [UCM](#page-9-2) has successfully removed a [Software Cluster](#page-10-1) (see [\[SWS\\_UCM\\_00022\]](#page-53-2) ), [UCM](#page-9-2) shall log a DltMessage of type SoftwareClusterRemoved.c

<span id="page-76-1"></span>**[SWS\_UCM\_00339] [Software Cluster](#page-10-1) activation failure - Log failure of [Soft-](#page-10-1)**

dWhenever [UCM](#page-9-2) fails to activate [Software Cluster](#page-10-1) (see [\[SWS\\_UCM\\_00281\]](#page-54-4) ), [UCM](#page-9-2)

<span id="page-76-2"></span>**[SWS\_UCM\_00340] [Software Cluster](#page-10-1) rollback - Log rollback of [Software](#page-10-1)**

dWhenever [UCM](#page-9-2) performs rollback of [Software Cluster](#page-10-1) (see [\[SWS\\_UCM\\_00110\]](#page-55-3)

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

77 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Software package with transferid predefined text

TransferId TransferId uint8 [16] NoUnit

shall log a DltMessage of type SoftwareClusterActivationFailed.c

), [UCM](#page-9-2) shall log a DltMessage of type SoftwareClusterRolledback.c

<span id="page-76-3"></span>**[SWS\_UCM\_00376] LogMessage SoftwarePackageReceived**

*Description* Message that is sent by UCM after receiving software package.

Received received predefined text

**[Software Cluster](#page-10-1)**

**[ware Cluster](#page-10-1) activation**

**[Cluster](#page-10-1)**

d

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

DLT\_LOG\_INFO

*Status:* DRAFT

*Dlt-Message* SoftwarePackageReceived

*MessageId* 0x8000c000

*MessageType*

SoftwarePackage WithTransferId

*Info*

c

Management

<span id="page-77-0"></span>**[SWS\_UCM\_00377] LogMessage SoftwarePackageTransferFailed**

*Description* Message that is sent by UCM after failure in TransferData/TransferExit.

<span id="page-77-1"></span>**[SWS\_UCM\_00378] LogMessage SoftwarePackageProcessed**

*Description* Message that is sent by UCM after processing software package.

IsProcessed is processed predefined text

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Transfer of software package with transferid predefined text

TransferId TransferId uint8 [16] NoUnit

failed with application error code predefined text

ErrorCode ErrorCode uint8 [encoding UTF-8] NoUnit

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

78 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Software package with transferid predefined text

TransferId TransferId uint8 [16] NoUnit

*Status:* DRAFT

*MessageId* 0x8000c001

*Status:* DRAFT

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

DLT\_LOG\_INFO

*Dlt-Message* SoftwarePackageProcessed

*MessageId* 0x8000c002

*MessageType*

SoftwarePackage WithTransferId

*Info*

c

*MessageType*

TransferOf SoftwarePackage WithTransferId

FailedWith ApplicationError

Code

c

d

*Info*

d

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Dlt-Message* SoftwarePackageTransferFailed

DLT\_LOG\_ERROR

Management

<span id="page-78-0"></span>**[SWS\_UCM\_00379] LogMessage SoftwarePackageProcessingFailed**

*Description* Message that is sent by UCM after failure in processing of software package.

<span id="page-78-1"></span>**[SWS\_UCM\_00380] LogMessage SoftwareClusterInstalled**

*Description* Message that is sent by UCM after successful installation of new software cluster.

Installed installed predefined text

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

79 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Version Version uint8 [encoding UTF-8] NoUnit

Software cluster shortname uint8 [encoding UTF-8] NoUnit

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Processing of software package with transferid predefined text

TransferId TransferId uint8 [16] NoUnit

failed with application error code predefined text

ErrorCode ErrorCode uint8 [encoding UTF-8] NoUnit

*Status:* DRAFT

*MessageId* 0x8000c003

*Status:* DRAFT

*Dlt-Message* SoftwareClusterInstalled

*MessageId* 0x8000c004

*MessageType*

SoftwareCluster ShortName

*Info*

c

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

DLT\_LOG\_INFO

*MessageType*

ProcessingOf SoftwarePackage WithTransferId

FailedWith ApplicationError

Code

c

d

*Info*

d

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Dlt-Message* SoftwarePackageProcessingFailed

DLT\_LOG\_ERROR

Management

<span id="page-79-0"></span>**[SWS\_UCM\_00381] LogMessage SoftwareClusterUpdated**

*Description* Message that is sent by UCM after successful update of existing software cluster.

Updated updated predefined text

<span id="page-79-1"></span>**[SWS\_UCM\_00382] LogMessage SoftwareClusterRemoved**

*Description* Message that is sent by UCM after successful removal of existing software cluster.

Removed removed predefined text

<span id="page-79-2"></span>**[SWS\_UCM\_00383] LogMessage SoftwareClusterActivationFailed**

*Description* Message that is sent by UCM after failure during software cluster activation.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

80 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Version Version uint8 [encoding UTF-8] NoUnit

Software cluster shortname uint8 [encoding UTF-8] NoUnit

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Version Version uint8 [encoding UTF-8] NoUnit

Software cluster shortname uint8 [encoding UTF-8] NoUnit

*Status:* DRAFT

*Dlt-Message* SoftwareClusterUpdated

*Status:* DRAFT

*Dlt-Message* SoftwareClusterRemoved

*Status:* DRAFT

*MessageId* 0x8000c007

*MessageType*

*Info*

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

*Dlt-Message* SoftwareClusterActivationFailed

DLT\_LOG\_ERROR

*MessageId* 0x8000c006

*MessageType*

SoftwareCluster ShortName

*Info*

c

d

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

DLT\_LOG\_INFO

*MessageId* 0x8000c005

*MessageType*

SoftwareCluster ShortName

*Info*

c

d

d

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

DLT\_LOG\_INFO

Management

4 *Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Software cluster shortname uint8 [encoding UTF-8] NoUnit

Activation of software cluster predefined text

Version Version uint8 [encoding UTF-8] NoUnit

failed with application error code predefined text

ErrorCode ErrorCode uint8 [encoding UTF-8] NoUnit

*Description* Message that is sent by UCM after successful implicit/explicit rollback of software cluster.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

This functional cluster does not define any violation messages (i.e., DLT messages

81 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Version Version uint8 [encoding UTF-8] NoUnit

Software cluster shortname uint8 [encoding UTF-8] NoUnit

<span id="page-80-2"></span>**[SWS\_UCM\_00384] LogMessage SoftwareClusterRolledback**

Rolledback rolledback predefined text

logged for Violations according to [SWS\_CORE\_00021]).

This chapter lists all production errors of the [UCM](#page-9-2).

ActivationOf SoftwareCluster

FailedWith ApplicationError

Code

c

d

SoftwareCluster ShortName

*Status:* DRAFT

*Upstream requirements:* [RS\\_UCM\\_00046](#page-22-2)

DLT\_LOG\_INFO

*Dlt-Message* SoftwareClusterRolledback

*MessageId* 0x8000c008

<span id="page-80-0"></span>**7.12.3 Violation Messages**

<span id="page-80-1"></span>**7.12.4 Production Errors**

*MessageType*

SoftwareCluster ShortName

*Info*

c

Management

<span id="page-81-0"></span>**7.12.4.1 UCM ROLLBACK FAILED**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-81-1"></span>**7.12.4.2 HISTORY RECORD FAILED**

<span id="page-81-8"></span>*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-81-2"></span>**7.12.4.3 CANCEL FAILED**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

*Diagnostic Event (Error Name)* UCM\_CANCEL\_FAILED

*Monitoring condition* This DTC is set during an Updating context

*Diagnostic Event (Error Name)* UCM\_ROLLBACK\_FAILED

d

c

d

c

d

<span id="page-81-4"></span>**[SWS\_UCM\_00323] Diagnostic Event: RollBack failed**

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* UCM succeeds in retrying Rollback

*Diagnostic Event (Error Name)* UCM\_HISTORY\_RECORD\_FAILED *Description* UCM failed to record history entry

*Failed condition* UCM fails to record history

*Monitoring condition* This DTC is set during an Updating context

*Description* UCM failed to rollback one or several Software Clusters

*Failed condition* UCM fails to rollback one or several Software Clusters

<span id="page-81-3"></span>**[SWS\_UCM\_00320] Diagnostic Event: History recording failed**

<span id="page-81-5"></span>**[SWS\_UCM\_00325] Diagnostic Event: Campaign cancelling failed**

*Description* UCM failed to stop the ongoing Processing after a call of Cancel method was received

<span id="page-81-6"></span>5

82 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Failed condition* UCM fails to stop the processing of a software package on call of Cancel

<span id="page-81-7"></span>Management

4

<span id="page-82-2"></span>**[SWS\_UCM\_00326] Diagnostic Event: Activation not possible because of miss-**

*Description* Software Cluster dependencies are not fulfilled with the set of currently processed

*Failed condition* UCM detects an unmet dependency among the new Software Cluster set

<span id="page-82-3"></span>**[SWS\_UCM\_00327] Diagnostic Event: Installing old software is not allowed**

*Description* Attempt to update to older Software Cluster version than currently present and than

83 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

currently present and than previously removed, UCM shall report this failure as

*Failed condition* If there has been an attempt to update a Software Cluster to older version than

*Passed condition* If UCM succeeded to update, UCM shall report the Prepassed status

<span id="page-82-5"></span>previously removed

diagnostic error

*Passed condition* Update sequence is completed with Finish()

<span id="page-82-0"></span>**7.12.4.4 MISSING DEPENDENCIES**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-82-1"></span>**7.12.4.5 OLD VERSION PACKAGE**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

*Diagnostic Event (Error Name)* UCM\_OLD\_VERSION\_PACKAGE

*Diagnostic Event (Error Name)* UCM\_MISSING\_DEPENDENCIES

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* UCM detects all dependencies are fulfilled

<span id="page-82-4"></span>Software Clusters

**ing dependencies**

c

d

c

d

c

Management

<span id="page-83-0"></span>**7.12.4.6 PREPAREUPDATE FAILED**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-83-1"></span>**7.12.4.7 PREPAREUPDATE Rejected**

<span id="page-83-7"></span>*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

<span id="page-83-2"></span>**7.12.4.8 UPDATE SESSION FAILED**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

*Diagnostic Event (Error Name)* UCM\_UPDATE\_SESSION\_FAILED *Description* UCM failed to start an update session *Monitoring condition* This DTC is set during an Updating context

*Diagnostic Event (Error Name)* UCM\_PREPAREUPDATE\_FAILED

*Failed condition* UCM fails to call PrepareUpdate

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Subsequent call of PrepareUpdate succeeds

*Diagnostic Event (Error Name)* UCM\_PREPAREUPDATE\_REJECTED

*Failed condition* UCM fails to call PrepareUpdate

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Subsequent call of PrepareUpdate succeeds

d

c

d

c

d

<span id="page-83-5"></span>**[SWS\_UCM\_00322] Diagnostic Event: PrepareUpdate call to SM failed**

*Description* SM returned a negative result on call of PrepareUpdate()

<span id="page-83-3"></span>**[SWS\_UCM\_00262] Diagnostic Event: Update preparation rejected**

*Description* SM returned a negative result on call of PrepareUpdate()

<span id="page-83-4"></span>**[SWS\_UCM\_00321] Diagnostic Event: Update session with SM rejected**

<span id="page-83-6"></span>5

84 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-83-8"></span>Management

<span id="page-84-4"></span>4

<span id="page-84-3"></span>**[SWS\_UCM\_00375] Diagnostic Event: Update session with SM rejected**

<span id="page-84-2"></span>**[SWS\_UCM\_00324] Diagnostic Event: Verification with SM at activation failed**

85 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Failed condition* SM returns kFailed on RequestUpdateSession *Passed condition* Subsequent call of RequestUpdateSession succeeds

<span id="page-84-0"></span>**7.12.4.9 UPDATE SESSION REJECTED**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-84-1"></span>**7.12.4.10 VERIFICATION FAILED**

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-84-5"></span>*Diagnostic Event (Error Name)* UCM\_VERIFICATION\_FAILED

*Description* SM returned a negative result on the VerifyUpdate call

*Failed condition* UCM receives a negative result on calling VerifyUpdate

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Update sequence is completed with Finish()

*Diagnostic Event (Error Name)* UCM\_UPDATE\_SESSION\_REJECTED *Description* UCM failed to start an update session *Monitoring condition* This DTC is set during an Updating context *Failed condition* SM returns kRejected on RequestUpdateSession *Passed condition* Subsequent call of RequestUpdateSession succeeds

c

d

c

d

c

Management

<span id="page-85-0"></span>**7.12.4.11 VERIFICATION REJECTED**

d

c

d

c

d

<span id="page-85-3"></span>**[SWS\_UCM\_00374] Diagnostic Event: Update verification rejected**

*Upstream requirements:* [RS\\_UCM\\_00030,](#page-21-4) [RS\\_UCM\\_00008](#page-19-5)

*Diagnostic Event (Error Name)* UCM\_UPDATE\_VERIFICATION\_REJECTED

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Update sequence is completed with Finish()

<span id="page-85-1"></span>**7.12.4.12 PREPAREROLLBACK FAILED**

<span id="page-85-6"></span>*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

<span id="page-85-4"></span>**[SWS\_UCM\_00366] Diagnostic Event: for UCM**

*Diagnostic Event (Error Name)* UCM\_PREPAREROLLBACK\_FAILED

<span id="page-85-2"></span>**7.12.4.13 PREPAREROLLBACK REJECTED**

<span id="page-85-5"></span>**[SWS\_UCM\_00367] Diagnostic Event: for UCM**

*Diagnostic Event (Error Name)* UCM\_PREPAREROLLBACK\_REJECTED

*Monitoring condition* This DTC is set during an Updating context

*Description* SM returned a negative result on the PrepareRollback call

<span id="page-85-7"></span>5

86 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00045](#page-21-5)

*Monitoring condition* This DTC is set during an Updating context

*Description* SM returned a negative result on the PrepareRollback call

*Failed condition* UCM receives a negative result on calling PrepareRollback *Passed condition* Prepare rollback sequence is completed with Finish()

*Description* SM returned a negative result on the VerifyUpdate call

*Failed condition* UCM receives a negative result on calling VerifyUpdate

<span id="page-85-8"></span>Management

4

87 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Failed condition* UCM receives a negative result on calling PrepareRollback *Passed condition* Prepare rollback sequence is completed with Finish()

c

Management

<span id="page-87-0"></span>**8 API specification**

There are no APIs defined in this release.

88 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-88-0"></span>**9 Service Interfaces**

of UCM types and service interface.

This chapter lists all types provided by the [UCM](#page-9-2).

The following figure is informative and only meant to support reader having global view

89 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-88-1"></span>**9.1 Type definitions**

Management

«dataType» SwClusterInfoType + name: SwClusterNameType

«dataType» SwClusterInfoVectorType + swInfoTypes: SwClusterInfoType [1..n] requirements

> «enumeration» SwClusterStateType literals kPresent = 0x00 kAdded = 0x01 kUpdating = 0x02 kRemoved = 0x03 requirements SWS\_UCM\_00077

+ state: SwClusterStateType + version: StrongRevisionLabelString requirements

+ size: uint64

«dataType» SwClusterNameType requirements SWS\_UCM\_00071

«dataType» SwPackageNameType requirements SWS\_UCM\_00362

> «service» UCM

SWS\_UCM\_00079

«dataType» UCMIdentifierAndVersionType

+ id: UCMIdentifierType + version: StrongRevisionLabelString requirements

SWS\_UCM\_00309

SWS\_UCM\_00078

«enumeration» SwPackageStateType literals kTransferring = 0x00 kTransfered = 0x01 kProcessing = 0x02 kProcessed = 0x03 kProcessingStream = 0x04 requirements SWS\_UCM\_00038

PackageManagement

«dataType» ProgressInformationType + currentStatus: UpdateStateType + estimatedDuration: uint32 + progress: uint8

requirements

SWS\_UCM\_00341

«dataType» SWS\_UCM\_00039

«interface» PackageManagement

«dataType» StrongRevisionLabelString requirements SWS\_UCM\_00175

«primitive» ByteVectorType requirements SWS\_UCM\_00032

«primitive» UCMIdentifierType requirements SWS\_UCM\_00173

SwPackageInfoVectorType + swPackageInfo: SwPackageInfoType [1..n] requirements

+ category: string

SWS\_UCM\_00314

«dataType» SwNameVersionType + name: SwClusterNameType + version: StrongRevisionLabelString requirements

«dataType» DependencyType

+ compareCondition: DependencyCompareConditionType

requirements

+ dependencyRole: DependencyRoleType + logicalOperator: LogicalOperationType

SWS\_UCM\_00176

«dataType» HistoryVectorType + history: HistoryType [1..n] requirements SWS\_UCM\_00135

«enumeration» ActionType literals kUpdate = 0x00 kInstall = 0x01 kRemove = 0x02 kUpdateConfiguration = 0x03 requirements SWS\_UCM\_00132

SWS\_UCM\_00040

+ GetHistory(unsigned long, unsigned long): HistoryVectorType

+ GetSwClustersChangeInfo(): SwClusterInfoVectorType + GetSwPackages(): SwPackageInfoVectorType + ProcessSwPackage(TransferIdType): void + RegisterSoftwarePackage(UriString): TransferIdType

+ TransferData(TransferIdType, ByteVectorType, uint32): void

+ TransferStart(uint64, TransferIdType\*, unsigned int\*): void requirements

+ GetSwClusterManifestInfo(SwNameType): SwClusterManifestInfoType

+ CurrentStatus: CurrentStateType

+ GetId(): UCMIdentifierAndVersionType + GetProgress(TransferIdType): char + GetSwClusterInfo(): SwClusterInfoVectorType

+ RevertProcessedSwPackages(): void

+ TransferExit(TransferIdType): void

«dataType» HistoryType

+ version: StrongRevisionLabelString requirements

> «enumeration» ResultType literals

 kActivatedAndRolledBack = 0x01 kVerificationFailed = 0x02 requirements

«dataType» DependencyVectorType + dependency: DependencyType [1..n] {ordered} requirements

«dataType» SwClusterManifestInfoType + dependencyModel: DependencyVectorType

+ Activate(): void + Cancel(TransferIdType): void + DeleteTransfer(TransferIdType): void

«primitive» TransferIdType requirements SWS\_UCM\_00031

+ Finish(): void

+ Resume(): void

+ Rollback(): void + Suspend(): void

SWS\_UCM\_00131

+ action: ActionType + failureError: uint64 + name: SwClusterNameType + resolution: ResultType + time: uint64

SWS\_UCM\_00134

kActivated = 0x00

SWS\_UCM\_00133

+ license: string

SWS\_UCM\_00312

+ name: SwClusterNameType + releaseNotes: string + typeApproval: string

+ version: StrongRevisionLabelString requirements

SWS\_UCM\_00313

Management

AUTOSAR AP R24-11

«dataType» CurrentStateType + runningState: RunningStateType + updateState: UpdateStateType requirements

SWS\_UCM\_00044

«enumeration» UpdateStateType literals kPreparing = 0x02 kActivating = 0x03 kActivated = 0x04 kRollingBack = 0x05 kRolledBack = 0x06 kVerifying = 0x08 kCleaningUp = 0x07 kRollingBackFailed = 0x09 requirements SWS\_UCM\_00396

«enumeration» RunningStateType literals kRunning = 0x00 kSuspended = 0x01 requirements SWS\_UCM\_00395

«dataType» SwPackageInfoType + consecutiveBlocksReceived: uint64 + consecutiveBytesReceived: uint64 + state: SwPackageStateType + swClusterName: SwClusterNameType + swPackageName: SwPackageNameType

> «enumeration» DependencyOperatorType literals kGreaterThan = 0x00 kEqual = 0x01 kLessThan = 0x02 kGreaterThanOrEqual = 0x03 kLessThanOrEqual = 0x04 requirements SWS\_UCM\_00316

«enumeration» LogicalOperationType literals kLogicalAnd = 0x00 kLogicalOr = 0x01 requirements SWS\_UCM\_00317

+ transferId: TransferIdType + version: StrongRevisionLabelString requirements

«enumeration» DependencyRoleType literals dependsOn = 0x00 conflictsTo = 0x01 requirements SWS\_UCM\_00318

«dataType» DependencyCompareConditionType

+ dependencyOperator: DependencyOperatorType + targetSwCluster: SwNameVersionType requirements

+ considerBuildNumber:: bool

SWS\_UCM\_00315

**Figure 9.1: UCM composite structure**

90 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-90-3"></span>**[SWS\_UCM\_00173] Definition of ImplementationDataType UCMIdentifierType**

<span id="page-90-2"></span>**[SWS\_UCM\_00309] Definition of ImplementationDataType UCMIdentifierAndVer-**

version [StrongRevisionLabelString](#page-93-4)

91 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Represents UCM Module Instantion number and version of UCM.

<span id="page-90-0"></span>**9.1.1 UCMIdentifierType**

d

c

d

c

**sionType**

*Upstream requirements:* [RS\\_VUCM\\_00036](#page-22-3)

<span id="page-90-4"></span>*Name* UCMIdentifierType

<span id="page-90-1"></span>**9.1.2 UCMIdentifierAndVersionType**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-22-4)

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

*Name* UCMIdentifierAndVersionType

*Sub-elements* id [UCMIdentifierType](#page-90-4)

*Description* UCM Module Instantiation Identifier.

*Namespace* ara::ucm *Kind* STRING *Derived from* -

Management

<span id="page-91-0"></span>**9.1.3 TransferIdType**

<span id="page-91-8"></span>*Name* TransferIdType *Namespace* ara::ucm

*Array size* 16 *Derived from* -

<span id="page-91-1"></span>**9.1.4 SwPackageNameType**

*Namespace* ara::ucm *Kind* STRING *Derived from* -

<span id="page-91-2"></span>**9.1.5 ProcessingStateType**

*Name* ProcessingStateType

*Kind* TYPE\_REFERENCE

*Namespace* ara::ucm

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

<span id="page-91-7"></span>*Name* SwPackageNameType

*Kind* ARRAY <uint8\_t>

d

c

d

c

d

<span id="page-91-5"></span>**[SWS\_UCM\_00031] Definition of ImplementationDataType TransferIdType**

*Description* Represents a handle identifier used to reference a particular transfer request.

<span id="page-91-3"></span>**[SWS\_UCM\_00362] Definition of ImplementationDataType SwPackageNameType**

<span id="page-91-4"></span>**[SWS\_UCM\_00394] Definition of ImplementationDataType ProcessingStateType** *Upstream requirements:* [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011,](#page-19-0) [RS\\_UCM\\_00012](#page-19-1)

<span id="page-91-6"></span>5

92 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* SoftwarePackage shortName attribute inherited from referrable metaClass.

*Upstream requirements:* [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

Management

4

<span id="page-92-3"></span>**[SWS\_UCM\_00393] Definition of ImplementationDataType TransferStateType** *Upstream requirements:* [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011,](#page-19-0) [RS\\_UCM\\_00012](#page-19-1)

<span id="page-92-6"></span><span id="page-92-5"></span>kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

<span id="page-92-2"></span>**[SWS\_UCM\_00071] Definition of ImplementationDataType SwClusterNameType**

<span id="page-92-11"></span>5

93 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Represents the transfer state of a Software Package on the Platform.

*Description* Represents the processing state of a Software Package on the Platform.

<span id="page-92-7"></span>kProcessing 0x02 Software package is currently being processed.

<span id="page-92-10"></span>kReady 0x00 Software package is being transferred.

<span id="page-92-9"></span><span id="page-92-8"></span>kProcessed 0x03 Software package processing finished. kProcessingFailed 0x05 Processing of the software package failed.

*Derived from* uint8\_t

<span id="page-92-0"></span>**9.1.6 TransferStateType**

<span id="page-92-4"></span>*Name* TransferStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-92-1"></span>**9.1.7 SwClusterNameType**

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

*Name* SwClusterNameType

*Namespace* ara::ucm *Kind* STRING *Derived from* -

c

d

c

d

*Range / Symbol Limit Description*

Management

<span id="page-93-4"></span>4

<span id="page-93-2"></span>**[SWS\_UCM\_00175] Definition of ImplementationDataType StrongRevisionLabel**

<span id="page-93-3"></span>**[SWS\_UCM\_00176] Definition of ImplementationDataType SwNameVersionType**

<span id="page-93-5"></span>version [StrongRevisionLabelString](#page-93-4)

*Description* Represents the information of a Software Package (Software Cluster) name and version.

94 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* SoftwareCluster shortName attribute inherited from referrable metaClass.

*Description* Primitive type representing SoftwareCluster (SoftwarePackage) version.

c

**String**

d

c

d

c

<span id="page-93-0"></span>**9.1.8 StrongRevisionLabelString**

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

*Namespace* ara::ucm *Kind* STRING *Derived from* -

<span id="page-93-1"></span>**9.1.9 SwNameVersionType**

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

*Name* SwNameVersionType

*Sub-elements* swClusterName [SwClusterNameType](#page-92-11)

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

*Name* StrongRevisionLabelString

Management

<span id="page-94-2"></span>**[SWS\_UCM\_00341] Definition of ImplementationDataType ProgressInformation**

*Description* Provides progress information of the work done in current Package Management global

<span id="page-94-3"></span>**[SWS\_UCM\_00032] Definition of ImplementationDataType ByteVectorType**

95 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

state. The progress will be set to a value representing the progress between 0% and 100% (0x00 ... 0x64). The estimatedDuration will be set in seconds, where 0 determines that no estimation is available if the progress is not equal to 100%. The currentStatus will

be set to the current state of the Package Management state machine.

<span id="page-94-0"></span>**9.1.10 ProgressInformationType**

*Upstream requirements:* [RS\\_UCM\\_00023,](#page-20-4) [RS\\_UCM\\_00024](#page-20-0)

*Name* ProgressInformationType

*Sub-elements* currentStatus [UpdateStateType](#page-98-6)

<span id="page-94-5"></span>progress uint8\_t

estimatedDuration uint32\_t

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

<span id="page-94-1"></span>**9.1.11 ByteVectorType**

*Derived from* -

*Upstream requirements:* [RS\\_UCM\\_00025](#page-21-3)

<span id="page-94-4"></span>*Name* ByteVectorType *Namespace* ara::ucm

*Kind* VECTOR <uint8\_t>

*Description* Byte vector representing raw data.

**Type**

d

c

d

c

Management

<span id="page-95-8"></span>**[SWS\_UCM\_00038] Definition of ImplementationDataType SwPackageStateType**

<span id="page-95-6"></span><span id="page-95-5"></span><span id="page-95-3"></span>processingState [ProcessingStateType](#page-91-6)

<span id="page-95-2"></span>**[SWS\_UCM\_00039] Definition of ImplementationDataType SwPackageInfoType** *Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011,](#page-19-0)

> swPackageName [SwPackageNameType](#page-91-7) version [StrongRevisionLabelString](#page-93-4)

<span id="page-95-4"></span>consecutiveBytesReceived uint64\_t consecutiveBlocksReceived uint64\_t

96 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

transferId [TransferIdType](#page-91-8)

state [SwPackageStateType](#page-95-6)

*Description* Represents the information of a Software Package.

*Description* Represents the current status of a software package on the platform.

<span id="page-95-7"></span>[RS\\_UCM\\_00012](#page-19-1)

*Sub-elements* swClusterName [SwClusterNameType](#page-92-11)

<span id="page-95-0"></span>**9.1.12 SwPackageStateType**

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

<span id="page-95-1"></span>**9.1.13 SwPackageInfoType**

*Name* SwPackageInfoType

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

*Name* SwPackageStateType

*Sub-elements* transferState [TransferStateType](#page-92-4)

d

c

d

c

Management

<span id="page-96-0"></span>**9.1.14 SwPackageInfoVectorType**

*Name* SwPackageInfoVectorType

*Kind* VECTOR <[SwPackageInfoType](#page-95-7)>

*Namespace* ara::ucm

<span id="page-96-1"></span>**9.1.15 SwClusterStateType**

*Name* SwClusterStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Namespace* ara::ucm

*Derived from* uint8\_t

*Derived from* -

**Type**

d

c

d

c

<span id="page-96-2"></span>**[SWS\_UCM\_00040] Definition of ImplementationDataType SwPackageInfoVector**

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011,](#page-19-0)

<span id="page-96-3"></span>**[SWS\_UCM\_00077] Definition of ImplementationDataType SwClusterStateType** *Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011,](#page-19-0)

<span id="page-96-5"></span>kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

97 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-96-7"></span><span id="page-96-6"></span><span id="page-96-4"></span>kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdating 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that is being updated.

and installation has finished.

<span id="page-96-9"></span>[RS\\_UCM\\_00012](#page-19-1)

*Description* Represents a dynamic size array of Software Packages

<span id="page-96-8"></span>[RS\\_UCM\\_00012](#page-19-1)

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

Management

<span id="page-97-2"></span>**[SWS\_UCM\_00078] Definition of ImplementationDataType SwClusterInfoType**

<span id="page-97-4"></span>version [StrongRevisionLabelString](#page-93-4)

<span id="page-97-3"></span>**[SWS\_UCM\_00079] Definition of ImplementationDataType SwClusterInfoVector**

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011,](#page-19-0)

98 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

state [SwClusterStateType](#page-96-8)

size uint64\_t

*Description* Represents the information of a SoftwareCluster.

<span id="page-97-5"></span>[RS\\_UCM\\_00012](#page-19-1)

*Description* Represents a dynamic size array of SoftwareClusters

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00011](#page-19-0)

<span id="page-97-0"></span>**9.1.16 SwClusterInfoType**

*Name* SwClusterInfoType

*Sub-elements* name [SwClusterNameType](#page-92-11)

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

<span id="page-97-1"></span>**9.1.17 SwClusterInfoVectorType**

*Name* SwClusterInfoVectorType

*Kind* VECTOR <[SwClusterInfoType](#page-97-4)>

*Namespace* ara::ucm

*Derived from* -

d

c

**Type**

d

c

Management

<span id="page-98-2"></span>**[SWS\_UCM\_00044] Definition of ImplementationDataType CurrentStatusType**

*Description* Represents the current status as a combination of the update state and the associated

<span id="page-98-3"></span>**[SWS\_UCM\_00396] Definition of ImplementationDataType UpdateStateType**

<span id="page-98-5"></span>kPreparing 0x02 UCM is ready to prepare an update cycle by getting software

<span id="page-98-4"></span>kActivating 0x03 UCM is performing the dependency check and preparing the activation

<span id="page-98-7"></span>kActivated 0x04 Software changes introduced with processed Software Packages has

<span id="page-98-12"></span><span id="page-98-8"></span>kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

<span id="page-98-11"></span>kVerifying 0x08 UCM (via State Management) is checking that the processed

<span id="page-98-9"></span>kRollingBackFailed 0x09 UCM failed to revert changes introduced with processed packages.

99 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-98-13"></span>kCleaningUp 0x07 Making sure that the system is in a clean state.

<span id="page-98-6"></span>packages transferred or processing them.

been deactivated and original software is executed.

of the processed Software packages.

packages have been properly restarted.

been activated and executed.

<span id="page-98-15"></span><span id="page-98-14"></span><span id="page-98-10"></span>runningState [RunningStateType](#page-99-10)

*Upstream requirements:* [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00026](#page-21-0)

<span id="page-98-0"></span>**9.1.18 CurrentStatusType**

*Name* CurrentStatusType

*Sub-elements* updateState [UpdateStateType](#page-98-6)

running state.

*Upstream requirements:* [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00026](#page-21-0)

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

<span id="page-98-1"></span>**9.1.19 UpdateStateType**

*Name* UpdateStateType

*Kind* TYPE\_REFERENCE

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

*Namespace* ara::ucm

*Derived from* uint8\_t

d

c

d

c

Management

<span id="page-99-11"></span>**[SWS\_UCM\_00395] Definition of ImplementationDataType RunningStateType** d

<span id="page-99-0"></span>**9.1.20 RunningStateType**

<span id="page-99-10"></span>*Name* RunningStateType

*Kind* TYPE\_REFERENCE

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

<span id="page-99-6"></span>kUpdate 0x00 Update of a SoftwareCluster.

<span id="page-99-5"></span><span id="page-99-4"></span>kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

<span id="page-99-7"></span>kUpdateConfiguration 0x03 Update the configuration of a SoftwareCluster.

100 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-99-3"></span>*Name* ActionType *Namespace* ara::ucm

*Derived from* uint8\_t

*Range / Symbol Limit Description*

*Description* Represents the running status of a update state.

<span id="page-99-9"></span><span id="page-99-8"></span>kRunning 0x00 The current update state is running. kSuspended 0x01 The current update state is suspended.

<span id="page-99-2"></span>**[SWS\_UCM\_00132] Definition of ImplementationDataType ActionType**

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-99-1"></span>**9.1.21 ActionType**

c

d

c

Management

<span id="page-100-0"></span>**9.1.22 ResultType**

d

c

d

c

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

*Kind* TYPE\_REFERENCE

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

*Name* HistoryType *Namespace* ara::ucm *Kind* STRUCTURE *Sub-elements* time uint64\_t

*Derived from* -

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kVerificationFailed 0x02 UCM's action failed.

kActivated 0x00 Activation was successful.

<span id="page-100-7"></span>kActivatedAndRolledBack 0x01 UCM was activated but rolled back by its Client.

<span id="page-100-3"></span>**[SWS\_UCM\_00134] Definition of ImplementationDataType HistoryType**

<span id="page-100-4"></span>swClusterName [SwClusterNameType](#page-92-11) version [StrongRevisionLabelString](#page-93-4)

ResourceMapping.timeBaseResource

*Description* Time refers to the verification time of the software cluster (when UCM Subordinate enters

101 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

kVerifying). UCM shall get time from Time Sync Functional Cluster via UcmToTimeBase

<span id="page-100-8"></span><span id="page-100-5"></span>action [ActionType](#page-99-3) resolution [ResultType](#page-100-6) failureError uint64\_t

<span id="page-100-6"></span>*Name* ResultType *Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-100-1"></span>**9.1.23 HistoryType**

<span id="page-100-2"></span>**[SWS\_UCM\_00133] Definition of ImplementationDataType ResultType**

Management

<span id="page-101-3"></span>**[SWS\_UCM\_00135] Definition of ImplementationDataType HistoryVectorType**

<span id="page-101-2"></span>**[SWS\_UCM\_00312] Definition of ImplementationDataType SwClusterManifest**

<span id="page-101-5"></span>version [StrongRevisionLabelString](#page-93-4)

dependencyModel [DependencyVectorType](#page-102-4)

102 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

typeApproval StringType license StringType releaseNotes StringType

*Description* Represents the manifest information of a Software Cluster.

<span id="page-101-0"></span>**9.1.24 HistoryVectorType**

d

c

**InfoType**

d

c

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

<span id="page-101-4"></span>*Name* HistoryVectorType

<span id="page-101-1"></span>**9.1.25 SwClusterManifestInfoType**

*Kind* VECTOR <[HistoryType](#page-100-4)>

*Description* Represents a list of UCM actions

*Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00011](#page-19-0)

*Sub-elements* swClusterName [SwClusterNameType](#page-92-11)

*Name* SwClusterManifestInfoType

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

*Namespace* ara::ucm

*Derived from* -

Management

<span id="page-102-3"></span>**[SWS\_UCM\_00314] Definition of ImplementationDataType DependencyType**

logicalOperator [LogicalOperationType](#page-103-5)

compareCondition [DependencyCompareConditionType](#page-104-4)

<span id="page-102-2"></span>**[SWS\_UCM\_00313] Definition of ImplementationDataType DependencyVector**

103 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_VUCM\\_00037](#page-22-5)

*Sub-elements* dependencyRole [DependencyRoleType](#page-103-4)

<span id="page-102-5"></span>category StringType

*Description* Represents dependencies between Software Clusters

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_VUCM\\_00037](#page-22-5)

*Description* Represents a vector of dependencies between Software Clusters

<span id="page-102-0"></span>**9.1.26 DependencyType**

*Name* DependencyType

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

<span id="page-102-1"></span>**9.1.27 DependencyVectorType**

<span id="page-102-4"></span>*Name* DependencyVectorType

*Kind* VECTOR <[DependencyType](#page-102-5)>

*Namespace* ara::ucm

*Derived from* -

d

c

**Type**

d

c

Management

<span id="page-103-3"></span>**[SWS\_UCM\_00318] Definition of ImplementationDataType DependencyRoleType**

*Description* Represents the logical operation to be applied between dependencies of Software

<span id="page-103-2"></span>**[SWS\_UCM\_00317] Definition of ImplementationDataType LogicalOperationType**

*Description* Represents the logical operation to be applied between dependencies of Software

104 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-103-0"></span>**9.1.28 DependencyRoleType**

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-103-1"></span>**9.1.29 LogicalOperationType**

*Namespace* ara::ucm

*Derived from* uint8\_t

*Name* LogicalOperationType

*Kind* TYPE\_REFERENCE

*Name* DependencyRoleType

*Kind* TYPE\_REFERENCE

d

c

d

c

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_VUCM\\_00037](#page-22-5)

<span id="page-103-4"></span>Clusters

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_VUCM\\_00037](#page-22-5)

<span id="page-103-5"></span>Clusters

*Range / Symbol Limit Description* kLogicalAnd 0x00 Logical AND kLogicalOr 0x01 Logical OR

*Range / Symbol Limit Description* kDependOn 0x00 depends of kConflictsTo 0x01 conflicts to

Management

<span id="page-104-0"></span>**9.1.30 DependencyCompareConditionType**

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_VUCM\\_00037](#page-22-5)

*Name* DependencyCompareConditionType

*Sub-elements* targetSwCluster [SwNameVersionType](#page-93-5)

*Upstream requirements:* [RS\\_UCM\\_00007,](#page-19-6) [RS\\_VUCM\\_00037](#page-22-5)

<span id="page-104-5"></span>*Name* DependencyOperatorType

*Range / Symbol Limit Description* kGreaterThan 0x00 Greater than kEqual 0x01 Equal kLessThan 0x02 Less than

kGreaterThanOrEqual 0x03 Greater than or equal kLessThanOrEqual 0x04 Less than or equal

*Kind* TYPE\_REFERENCE

*Namespace* ara::ucm

*Derived from* uint8\_t

*Namespace* ara::ucm *Kind* STRUCTURE

<span id="page-104-1"></span>**9.1.31 DependencyOperatorType**

*Derived from* -

**ConditionType**

d

c

**Type**

d

c

<span id="page-104-2"></span>**[SWS\_UCM\_00315] Definition of ImplementationDataType DependencyCompare**

<span id="page-104-4"></span>dependencyOperator [DependencyOperatorType](#page-104-5)

<span id="page-104-3"></span>**[SWS\_UCM\_00316] Definition of ImplementationDataType DependencyOperator**

*Description* Represents the dependency operator to be applied between versions of Software Cluster

105 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

considerBuildNumber bool

*Description* operator to be applied to target Software Cluster's version

Management

<span id="page-105-0"></span>**9.2 Provided Service Interfaces**

This chapter lists all provided service interfaces of the [UCM](#page-9-2).

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00003,](#page-18-5) [RS\\_UCM\\_00004](#page-18-3)

*Kind* ProvidedPort *Interface* [PackageManagement](#page-105-4)

<span id="page-105-3"></span>**[SWS\_UCM\_00131] Definition of ServiceInterface PackageManagement**

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00008,](#page-19-5) [RS\\_UCM\\_00010,](#page-19-2)

<span id="page-105-4"></span>[RS\\_UCM\\_00011,](#page-19-0) [RS\\_UCM\\_00015,](#page-20-5) [RS\\_UCM\\_00018,](#page-20-2) [RS\\_UCM\\_00021,](#page-20-6) [RS\\_UCM\\_00023,](#page-20-4) [RS\\_UCM\\_00024,](#page-20-0) [RS\\_UCM\\_00025,](#page-21-3) [RS\\_UCM\\_00032](#page-21-7)

5

5

106 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

status and Software Package and Software Cluster information.

<span id="page-105-2"></span>**[SWS\_UCM\_00073] Definition of Port PackageManagement provided by func-**

*Description* Provide services like receiving, processing and activating Software Packages. Providing history, update

<span id="page-105-1"></span>**9.2.1 Package Management**

*Name* PackageManagement

*Name* PackageManagement

*Fields* [CurrentStatus](#page-106-2) *Methods* • [GetId](#page-106-3)

• [RegisterSoftwarePackage](#page-107-3)

• [RevertProcessedSwPackages](#page-112-2)

• [TransferStart](#page-107-2) • [TransferData](#page-108-3) • [TransferExit](#page-109-1) • [DeleteTransfer](#page-110-1) • [ProcessSwPackage](#page-111-1)

• [Cancel](#page-112-3) • [Activate](#page-113-2) • [Rollback](#page-113-3)

*Namespace* ara::ucm *Version* 1.0

**tional cluster UCM**

Port

d

c

d

*Variation*

Service Interface

Management

4

<span id="page-106-1"></span>**[SWS\_UCM\_00361] Definition of Field PackageManagement.CurrentStatus**

<span id="page-106-0"></span>**[SWS\_UCM\_00343] Definition of Method PackageManagement.GetId**

*Description* UCM Module Instantiation Identifier.

*Type* [UCMIdentifierType](#page-90-4)

*Upstream requirements:* [RS\\_UCM\\_00001,](#page-18-4) [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00004,](#page-18-3) [RS\\_UCM\\_00010](#page-19-2)

5

107 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

• [Finish](#page-114-2) • [GetHistory](#page-114-3)

c

d

*Field* CurrentStatus

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Method* GetId

*Version* 1.0 *FireAndForget* false

*Parameter*

*Description* Get the UCM Instance Identifier.

*Variation*

*Direction* OUT

<span id="page-106-3"></span>id

*Enclosing Service Interface*

c

d

*Description* The current status of UCM.

<span id="page-106-2"></span>[PackageManagement](#page-105-4)

*Type* [CurrentStatusType](#page-98-15)

• [GetSwClusterChangeInfo](#page-115-2)

• [GetSwClusterManifestInfo](#page-116-3)

*Upstream requirements:* [RS\\_UCM\\_00018,](#page-20-2) [RS\\_UCM\\_00024](#page-20-0)

• [GetSwClusterInfo](#page-115-3)

• [GetSwPackages](#page-116-2) • [GetProgress](#page-117-3) • [Suspend](#page-117-4) • [Resume](#page-117-5)

4

Management

4

<span id="page-107-0"></span>**[SWS\_UCM\_00344] Definition of Method PackageManagement.RegisterSoftware**

*Description* registers a package that could already be in Machine's file system or to be downloaded.

<span id="page-107-1"></span>**[SWS\_UCM\_00345] Definition of Method PackageManagement.TransferStart**

*Description* Start the transfer of a Software Package after having received a Vehicle Package. The size of the

*Description* Size (in bytes) of the Software Package to be transferred.

subsequent calls to TransferData, TransferExit, ProcessSwPackage, DeleteTransfer.

5

108 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-107-2"></span>Software Package to be transferred to UCM must be provided. UCM will generate a Transfer ID for

*Description* uri pointing to software package.

*Enclosing Service Interface*

**Package**

*Parameter*

*Parameter*

*Application Errors*

*Enclosing Service Interface*

c

d

*Method* TransferStart

<span id="page-107-4"></span>size

*Version* 1.0 *FireAndForget* false

*Parameter*

*Version* 1.0 *FireAndForget* false

c

d

[PackageManagement](#page-105-4)

*Method* RegisterSoftwarePackage

<span id="page-107-3"></span>uri

*Variation*

transferId

*Variation*

*Upstream requirements:* [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Type* UriString

*Description* transfer identifier. *Type* [TransferIdType](#page-91-8)

*Upstream requirements:* [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Type* uint64\_t

[kInvalidUri](#page-119-29) Provided URI is not valid.

*Direction* IN

*Direction* OUT

[PackageManagement](#page-105-4)

Management

4

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

<span id="page-108-0"></span>**[SWS\_UCM\_00346] Definition of Method PackageManagement.TransferData**

*Variation*

*Variation*

<span id="page-108-2"></span>blockSize

*Variation*

[kMemoryIn](#page-119-5)[sufficient](#page-119-5)

<span id="page-108-1"></span>id

*Parameter*

*Parameter*

*Application Errors*

*Enclosing Service Interface*

c

d

*Method* TransferData

<span id="page-108-3"></span>id

*Variation*

*Variation*

*Variation*

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[kTransferId-](#page-119-7)[Invalid](#page-119-7)

<span id="page-108-4"></span>blockCounter

data

*Version* 1.0 *FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Direction* IN

*Direction* OUT

*Direction* OUT

[PackageManagement](#page-105-4)

*Type* uint32\_t

*Upstream requirements:* [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-91-8)

*Type* [ByteVectorType](#page-94-4)

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

The Transfer ID is invalid.

The operation is not supported in the current context.

5

109 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-91-8) Management

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

4

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

UCM cannot persist transferred block.

Package authentication failed.

Package integrity check failed.

<span id="page-109-0"></span>**[SWS\_UCM\_00347] Definition of Method PackageManagement.TransferExit**

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

The operation is not supported in the current context.

5

110 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[kOldVersion](#page-119-16) Software Package version is too old.

Package manifest could not be read.

with the current version of UCM or V-UCM.

Attempt to remove PLATFORM\_CORE Software Cluster.

VehiclePackage.

Start.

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

*Enclosing Service Interface*

c

d

*Method* TransferExit

<span id="page-109-1"></span>id

*Variation*

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[kTransferId-](#page-119-7)[Invalid](#page-119-7)

*Direction* IN

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

[kBlockIncor-](#page-119-8)

[kSizeIncor](#page-119-10)[rect](#page-119-10)

[kMemoryIn](#page-119-5)[sufficient](#page-119-5)

[kTransfer-](#page-119-11)[Failed](#page-119-11)

[kBlockIncon](#page-119-12)[sistent](#page-119-12)

[kPackageFor](#page-119-14)[matUnsup](#page-119-14)[ported](#page-119-14)

[kAuthentica](#page-119-13)[tionFailed](#page-119-13)

[kPackageMan](#page-119-2)[ifestInvalid](#page-119-2)

[kPackageVer](#page-119-15)[sionIncom](#page-119-15)[patible](#page-119-15)

[kPackageIn](#page-119-18)[consistent](#page-119-18)

[PackageManagement](#page-105-4)

*Upstream requirements:* [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Type* [TransferIdType](#page-91-8)

*Description* Finish the transfer of a Software Package to UCM.

[kSwclRe](#page-119-1)[movalDenied](#page-119-1)

[rect](#page-119-8)

[kBlock-](#page-119-9)[SizeIncor](#page-119-9)[rect](#page-119-9)

Management

TransferExit has been called but total transferred data size does not match expected

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

4

data size provided with TransferStart call.

with the current version of UCM or V-UCM.

Attempt to remove PLATFORM\_CORE Software Cluster.

Package manifest could not be read.

<span id="page-110-0"></span>**[SWS\_UCM\_00348] Definition of Method PackageManagement.DeleteTransfer**

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

The operation is not supported in the current context.

111 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Package authentication failed.

Package integrity check failed.

[kOldVersion](#page-119-16) Software Package version is too old.

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

d

[kDataInsuf](#page-119-17)[ficient](#page-119-17)

[kAuthentica](#page-119-13)[tionFailed](#page-119-13)

[kPackageFor](#page-119-14)[matUnsup](#page-119-14)[ported](#page-119-14)

[kPackageIn](#page-119-18)[consistent](#page-119-18)

[kPackageVer](#page-119-15)[sionIncom](#page-119-15)[patible](#page-119-15)

[kPackageMan](#page-119-2)[ifestInvalid](#page-119-2)

[PackageManagement](#page-105-4)

*Description* Delete a transferred Software Package.

*Direction* IN

[PackageManagement](#page-105-4)

[kTransferId-](#page-119-7)[Invalid](#page-119-7)

*Upstream requirements:* [RS\\_UCM\\_00019,](#page-20-1) [RS\\_UCM\\_00025](#page-21-3)

*Type* [TransferIdType](#page-91-8)

[kSwclRe](#page-119-1)[movalDenied](#page-119-1)

*Method* DeleteTransfer

<span id="page-110-1"></span>id

*Variation*

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

Management

<span id="page-111-0"></span>**[SWS\_UCM\_00349] Definition of Method PackageManagement.ProcessSwPack-**

*Description* Process a previously transferred Software Package or a partly transferred Software Package from a

*Description* The Transfer ID of the Software Package which should be processed.

The operation is not supported in the current context.

[kServiceBusy](#page-119-19) Another processing is already ongoing and therefore the current processing request

The version of the Software or Vehicle Package to be processed is not compatible

*Upstream requirements:* [RS\\_UCM\\_00005,](#page-18-2) [RS\\_UCM\\_00015,](#page-20-5) [RS\\_UCM\\_00026](#page-21-0)

has to be rejected.

The Transfer ID is invalid.

Package authentication failed.

with the current version of UCM or V-UCM.

The Software Cluster is not present in the Machine.

The processed Software Package integrity check has failed.

Attempt to remove PLATFORM\_CORE Software Cluster.

112 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

The processing operation has been interrupted by a Cancel() call.

Package manifest could not be read.

Delta package dependency check failed.

Insufficient memory to perform operation.

Checksum attribute not recognised.

[kOldVersion](#page-119-16) Software Package version is too old.

*Type* [TransferIdType](#page-91-8)

**age**

d

*Method* ProcessSwPackage

<span id="page-111-2"></span>id

*Version* 1.0 *FireAndForget* false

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

*Enclosing Service Interface*

c

<span id="page-111-1"></span>stream.

*Variation*

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[kTransferId-](#page-119-7)[Invalid](#page-119-7)

[kAuthentica](#page-119-13)[tionFailed](#page-119-13)

[kPackageVer](#page-119-15)[sionIncom](#page-119-15)[patible](#page-119-15)

[kPackageMan](#page-119-2)[ifestInvalid](#page-119-2)

[kDeltaIncom](#page-119-21)[patible](#page-119-21)

[kChecksumDe](#page-119-22)[scriptionIn](#page-119-22)[valid](#page-119-22)

[kProcessed-](#page-119-23)[Soft](#page-119-23)[warePack](#page-119-23)[ageInconsis-](#page-119-23)

[tent](#page-119-23)

[kSwclRe](#page-119-1)[movalDenied](#page-119-1)

[kProcessSw-](#page-119-24)[PackageCan](#page-119-24)[celed](#page-119-24)

[PackageManagement](#page-105-4)

[kMemoryIn](#page-119-5)[sufficient](#page-119-5)

[kSoft](#page-119-20)[wareCluster-](#page-119-20)[Missing](#page-119-20)

*Direction* IN

Management

<span id="page-112-1"></span>**[SWS\_UCM\_00350] Definition of Method PackageManagement.RevertProcessed**

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

RevertProcessedSwPackages failed.

<span id="page-112-0"></span>**[SWS\_UCM\_00351] Definition of Method PackageManagement.Cancel**

The Transfer ID is invalid.

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-91-8)

<span id="page-112-2"></span>The operation is not supported in the current context.

The operation is not supported in the current context.

113 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**SwPackages**

*Version* 1.0 *FireAndForget* false

*Method* Cancel

<span id="page-112-3"></span>id

*Variation*

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[kTransferId-](#page-119-7)[Invalid](#page-119-7)

*Direction* IN

[PackageManagement](#page-105-4)

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

d

d

*Upstream requirements:* [RS\\_UCM\\_00026](#page-21-0)

*Method* RevertProcessedSwPackages

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[kNotAble-](#page-119-25)[ToRevert-](#page-119-25)[Packages](#page-119-25)

*Upstream requirements:* [RS\\_UCM\\_00020](#page-20-3)

[PackageManagement](#page-105-4)

Management

<span id="page-113-1"></span>**[SWS\_UCM\_00352] Definition of Method PackageManagement.Activate**

*Description* This method activates the Software Clusters extracted from the processed Software Packages.

UCM failed to allocate persistent data.

Error during update preparation step.

<span id="page-113-0"></span>**[SWS\_UCM\_00353] Definition of Method PackageManagement.Rollback**

*Description* Rollback the system to the state before the packages were processed.

State Management returned verification failure

The operation is not supported in the current context.

114 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

The operation is not supported in the current context.

Activation is not allowed because dependencies are missing.

Start of an update session was rejected by State Management

*Upstream requirements:* [RS\\_UCM\\_00021,](#page-20-6) [RS\\_UCM\\_00030](#page-21-4)

d

*Method* Activate

<span id="page-113-2"></span>[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[kDependen](#page-119-26)[cyMissing](#page-119-26)

[kPersisten](#page-119-3)[cyAlloca](#page-119-3)[tionFailed](#page-119-3)

[kUpdateSes](#page-119-4)[sionRejected](#page-119-4)

[kPrepareUp](#page-119-27)[dateFailed](#page-119-27)

[kVerifica](#page-119-28)[tionFailed](#page-119-28)

*Upstream requirements:* [RS\\_UCM\\_00008](#page-19-5)

<span id="page-113-3"></span>[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

[PackageManagement](#page-105-4)

*Method* Rollback

*Version* 1.0 *FireAndForget* false

*Application Errors*

*Enclosing Service Interface*

[PackageManagement](#page-105-4)

*Version* 1.0 *FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

d

c

Management

<span id="page-114-0"></span>**[SWS\_UCM\_00354] Definition of Method PackageManagement.Finish**

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

<span id="page-114-1"></span>**[SWS\_UCM\_00355] Definition of Method PackageManagement.GetHistory**

*Description* The history of all actions that have been performed by UCM.

115 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [HistoryVectorType](#page-101-4)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

*Direction* OUT

[PackageManagement](#page-105-4)

The operation is not supported in the current context.

*Upstream requirements:* [RS\\_UCM\\_00015](#page-20-5)

<span id="page-114-2"></span>[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

*Upstream requirements:* [RS\\_UCM\\_00032](#page-21-7)

<span id="page-114-3"></span>timestampGE

*Variation*

*Variation*

history

*Variation*

timestampLT

*Method* GetHistory

*Version* 1.0 *FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Enclosing Service Interface*

c

[PackageManagement](#page-105-4)

d

*Method* Finish

*Version* 1.0 *FireAndForget* false

*Application Errors*

*Enclosing Service Interface*

c

d

Management

<span id="page-115-1"></span>**[SWS\_UCM\_00356] Definition of Method PackageManagement.GetSwCluster**

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

<span id="page-115-0"></span>**[SWS\_UCM\_00357] Definition of Method PackageManagement.GetSwClusterInfo**

*Description* This method returns a list with information of all SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-97-5)

*Description* List of installed SoftwareClusters that are in state kPresent.

116 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

is extended in the course of processing Software Packages.

*Type* [SwClusterInfoVectorType](#page-97-5)

<span id="page-115-2"></span>returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdating or kRemoved.

*Upstream requirements:* [RS\\_UCM\\_00011,](#page-19-0) [RS\\_UCM\\_00018](#page-20-2)

*Method* GetSwClusterChangeInfo

swInfo

*Variation*

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

*Method* GetSwClusterInfo

<span id="page-115-3"></span>swInfo

*Variation*

*Direction* OUT

[PackageManagement](#page-105-4)

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

*Direction* OUT

[PackageManagement](#page-105-4)

**ChangeInfo**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

d

d

Management

<span id="page-116-0"></span>**[SWS\_UCM\_00358] Definition of Method PackageManagement.GetSwCluster**

*Description* This method returns the general information of a Software Cluster that are in state kPresent.

*Description* Name of the Software Cluster that is in state kPresent.

*Description* Manifest information of Software Cluster at state kPresent.

<span id="page-116-1"></span>**[SWS\_UCM\_00359] Definition of Method PackageManagement.GetSwPackages**

117 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**ManifestInfo**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Parameter*

*Enclosing Service Interface*

c

d

d

*Upstream requirements:* [RS\\_UCM\\_00002](#page-18-1)

<span id="page-116-3"></span>swClusterName

*Direction* IN

*Direction* OUT

*Upstream requirements:* [RS\\_UCM\\_00011,](#page-19-0) [RS\\_UCM\\_00018](#page-20-2)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-96-9)

[PackageManagement](#page-105-4)

*Variation*

*Variation*

*Method* GetSwPackages

<span id="page-116-2"></span>packages

*Variation*

*Direction* OUT

[PackageManagement](#page-105-4)

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

swInfo

*Type* [SwClusterNameType](#page-92-11)

*Type* [SwClusterManifestInfoType](#page-101-5)

*Method* GetSwClusterManifestInfo

Management

<span id="page-117-0"></span>**[SWS\_UCM\_00360] Definition of Method PackageManagement.GetProgress**

*Description* Get the progress information of the currently active state in the Package Management state machine.

*Description* The progress information of the current active state in the Package Management

*Upstream requirements:* [RS\\_UCM\\_00011,](#page-19-0) [RS\\_UCM\\_00018](#page-20-2)

state machine. *Type* [ProgressInformationType](#page-94-5)

<span id="page-117-1"></span>**[SWS\_UCM\_00397] Definition of Method PackageManagement.Suspend**

*Description* This method suspends ongoing time consuming actions or actions related to specific states.

<span id="page-117-2"></span>**[SWS\_UCM\_00398] Definition of Method PackageManagement.Resume**

*Description* This method resumes ongoing time consuming actions or actions related to specific states.

5

118 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

The operation is not supported in the current context.

<span id="page-117-3"></span>progressInformation

*Direction* OUT

[PackageManagement](#page-105-4)

*Variation*

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

<span id="page-117-4"></span>[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

*Upstream requirements:* [RS\\_UCM\\_00047](#page-22-1)

[PackageManagement](#page-105-4)

*Method* Suspend

<span id="page-117-5"></span>*Method* Resume

*Version* 1.0 *FireAndForget* false

*Version* 1.0 *FireAndForget* false

*Application Errors*

*Enclosing Service Interface*

d

*Method* GetProgress

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

d

c

d

Management

4

[UCM](#page-9-2) requires the UpdateRequest Service Interface [SWS\_SM\_91017] provided by

<span id="page-118-5"></span>**[SWS\_UCM\_00288] Definition of Port UpdateRequest required by functional clus-**

*Description* The UpdateRequest interface is intended to be used by UCM to interact with StateManagement to

119 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Kind* RequiredPort *Interface* UpdateRequest

perform updates, installation and removal of SoftwareClusters.

The operation is not supported in the current context.

*Application Errors*

*Enclosing Service Interface*

c

Port

**ter UCM** d

*Variation*

c

[kOpera](#page-119-6)[tionNotPer](#page-119-6)[mitted](#page-119-6)

<span id="page-118-0"></span>**9.3 Required Interface**

[State Management](#page-10-2)

*Name* UpdateRequest

<span id="page-118-2"></span>**9.4 Application Errors**

<span id="page-118-4"></span>**9.4.1.1 UCMErrorDomain**

<span id="page-118-3"></span>**9.4.1 Application Error Domain**

This section lists all application errors of the [UCM](#page-9-2).

[PackageManagement](#page-105-4)

<span id="page-118-1"></span>**9.3.1 State Management Update Request**

Management

<span id="page-119-0"></span>**[SWS\_UCM\_00136] Definition of Application Error Domain of functional cluster**

*Upstream requirements:* [RS\\_UCM\\_00006,](#page-18-6) [RS\\_UCM\\_00007,](#page-19-6) [RS\\_UCM\\_00012,](#page-19-1) [RS\\_UCM\\_00013,](#page-19-3)

kBlockSizeIncorrect 30 The size of the block exceeds the provided block size from Transfer

kDataInsufficient 6 TransferExit has been called but total transferred data size does not

kDependencyMissing 21 Activation is not allowed because dependencies are missing.

kOperationNotPermitted 5 The operation is not supported in the current context.

kPackageUnexpected 32 The Software Package name does not correspond to the

kPackageFormatUnsupported 40 The Vehicle Package or Software Package archiving format is not supported.

kPackageVersionIncompatible 24 The version of the Software or Vehicle Package to be processed is

kProcessSwPackageCanceled 22 The processing operation has been interrupted by a Cancel() call. kProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. kServiceBusy 12 Another processing is already ongoing and therefore the current

kSizeIncorrect 3 The size of the Software or Vehicle Package exceeds the provided

kUpdateSessionRejected 33 Start of an update session was rejected by State Management

120 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

kSoftwareClusterMissing 37 The Software Cluster is not present in the Machine. kSwclRemovalDenied 39 Attempt to remove PLATFORM\_CORE Software Cluster.

kVerificationFailed 36 State Management returned verification failure

<span id="page-119-28"></span><span id="page-119-20"></span><span id="page-119-11"></span><span id="page-119-7"></span><span id="page-119-4"></span><span id="page-119-1"></span>size in TransferStart.

<span id="page-119-22"></span><span id="page-119-13"></span><span id="page-119-12"></span><span id="page-119-9"></span><span id="page-119-8"></span>Start or TransferVehiclePackage.

<span id="page-119-18"></span><span id="page-119-15"></span><span id="page-119-14"></span><span id="page-119-6"></span><span id="page-119-2"></span>RequestedPackage field value.

<span id="page-119-23"></span><span id="page-119-19"></span><span id="page-119-10"></span>processing request has to be rejected.

<span id="page-119-29"></span><span id="page-119-26"></span><span id="page-119-25"></span><span id="page-119-21"></span><span id="page-119-17"></span><span id="page-119-16"></span><span id="page-119-5"></span>match expected data size provided with TransferStart call.

<span id="page-119-27"></span><span id="page-119-24"></span><span id="page-119-3"></span>not compatible with the current version of UCM or V-UCM.

[RS\\_UCM\\_00014](#page-19-4)

kAuthenticationFailed 8 Package authentication failed.

kChecksumDescriptionInvalid 35 Checksum attribute not recognised.

kInvalidUri 43 Provided URI is not valid.

kPackageInconsistent 7 Package integrity check failed. kPackageManifestInvalid 13 Package manifest could not be read.

kPersistencyAllocationFailed 41 UCM failed to allocate persistent data. kPrepareUpdateFailed 19 Error during update preparation step.

kTransferFailed 38 UCM cannot persist transferred block.

kTransferIdInvalid 4 The Transfer ID is invalid.

kDeltaIncompatible 29 Delta package dependency check failed.

kMemoryInsufficient 1 Insufficient memory to perform operation. kNotAbleToRevertPackages 15 RevertProcessedSwPackages failed. kOldVersion 9 Software Package version is too old.

kBlockInconsistent 25 Consistency check for transferred block failed. kBlockIncorrect 2 The same block number is received twice.

*Name Code Description*

**UCM**

d

c

Management

The configuration model of this functional cluster is defined in [\[7\]](#page-11-9). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[7\]](#page-11-9)

This functional cluster does not define any default values for attributes specified in [\[7\]](#page-11-9).

This functional cluster does not define any semantic constraints for elements specified

121 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

that are part of the configuration model of this functional cluster.

<span id="page-120-0"></span>**10 Configuration**

<span id="page-120-1"></span>**10.1 Default Values**

in [\[7\]](#page-11-9).

<span id="page-120-2"></span>**10.2 Semantic Constraints**

Management

<span id="page-121-0"></span>**11 Sequence diagrams**

<span id="page-121-1"></span>**11.1 Update process**

<span id="page-121-2"></span>**11.2 Data transmission**

UCM Client

loop for each Software Package

loop for each segment of a Software Package

ing. The relevant definitions are in chapter [7](#page-23-0) only.

UCM Client

ref Data transmission

ref Processing

<span id="page-121-3"></span>ref Activation

TransferStart(PackageSize)

:TransferId, BlockSize

:TransferExitReturnType

**Figure 11.2: Sequence diagram showing the data transmission**

122 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-121-4"></span>TransferExit(TransferId): TransferExitReturnType

:TransferDataReturnType TransferData(TransferId, ByteVectorType, blockCounter): TransferDataReturnType

The following sequence charts are simplified examples and have no normative mean-

**Figure 11.1: Sequence diagram showing the update process**

«ServiceProvider» :PackageManagement

> «ServiceProvi... :PackageManagement

> > checkTransferredPackage()

storeData(byteVector)

Management

checkTransferredPackage

«ServiceProvi... :PackageManagement

()

«ServiceProvider» :PackageManagement

UCM Client

<span id="page-122-0"></span>**11.3 Package processing**

UCM Client

opt

loop for each TransferId

opt continously

: TransferId

TransferExitReturnType

**Figure 11.3: Sequence diagram showing Software Package registration**

Subscribe(CurrentStatus)

CurrentStatus= :IDLE

GetSwPackages(): SwPackageInfoVectorType

:SwPackageInfoVectorType

:ProcessSwPackageReturnType

CurrentStatus= :READY

<span id="page-122-1"></span>**Figure 11.4: Sequence diagram showing the package processing**

123 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

GetProgress(TransferIdType): char

CurrentStatus= :PROCESSING ProcessSwPackage(TransferId): ProcessSwPackageReturnType

:progressInformation

RegisterSoftwarePackage(UriString):

TransferExit(TransferId): TransferExitReturnType

:

TransferIdType

Management

Application Persistency

##-##\$-%-

 &'(  
-

 -- - --

 

Close storages & Free resources()

-

ara::core:: Deinitialize()

  
--

-

--

-

<span id="page-123-0"></span>**11.4 Activation**

(from V-UCM sequences)

Activate ()

Activating

Ready

SM

V-UCM EM

loop for each SoftwareCluster

ReadyForUpdate

RequestUpdateSession

DependencyCheck

:

()

PrepareUpdate (vector<FunctionGroup>)

()

: Prepared

ResetMachineNotifier(): kSucessful

Symlinks or A/B switch()

VerifyUpdate (vector<FunctionGroup>)

Reparse Manifests()

ResetMachine ()

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

Finish ()

:Activate success

alt ReparseManifest [Reset]

[No Reset]

Verifying

SetState (Off)

-

-

-

)
- --

Machine restarts ()

--

-

SetState (Verify)

-

 --

 --

: exitstatus

SIGTERM ()

 -

-

 -

FG = Verify ()

 -

 -

-

Normal ()

-

 --

 -

   --

-

-

UpdatePersistency

 - - - - 

 -

data()

()

 --

Data backup ()

 

 -  -

Install and/or update persistent

!"

CleanUp backup data()

OpenXXX ()

 -

Activated

Cleaning-up

SetState ()

**Figure 11.5: Sequence diagram showing the activation process**

124 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

StopUpdateSession

: Verified

()

Management

AUTOSAR AP R24-11

 

-

-- 

ara::core:: Deinitialize()

 

Close storages & Free resources()

EM Application Persistency

Verifying

Machine restarts()

(vector<FunctionGroup>) UpdatePersistency

: Failed

**Figure 11.6: Sequence diagram showing an activation failing**

125 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

SIGTERM ()

FG = Verify ()

()

data()

Activating

Ready

SM

<span id="page-124-0"></span>**11.5 Failing activation**

Activate ()

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

()

PrepareUpdate (vector<FunctionGroup>)

DependencyCheck

:

()

RequestUpdateSession

ReadyForUpdate

Symlinks or A/B switch()

Reparse Manifests()

VerifyUpdate

: Failed

ResetMachineNotifier(): kSucessful

: Prepared

ResetMachine ()

loop for each SoftwareCluster

alt Machine Reset [Reset]

[No Reset]

:Failed activation

V-UCM (from V-UCM sequences)

Management

AUTOSAR AP R24-11

 

Data backup ()

Install and/or update persistent

EM Application Persistency

RollingBack

Machine restarts ()

SM

V-UCM (from V-UCM sequences)

UCM 1 (from V-UCM sequences)

alt Machine Reset [Reset]

[No Reset]

Finish ()

loop for each SoftwareCluster

PrepareRollBack (vector<FunctionGroup>)

loop for each SoftwareCluster

Reparse Manifest()

> VerifyUpdate (vector<FunctionGroup>)

Symlinks or A/B switch()

ResetMachineNotifier(): kSucessful

ResetMachine ()

StopUpdateSession

()

RolledBack

--

-

-

backup()

  
-

 

 

Check version and replace failing persistent by

OpenXXX ()

CleaningUp

**Figure 11.7: Sequence diagram showing an activation failing**

126 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Normal ()

Management

Application

RollingBack

: Failed

> Machine restarts ()

UpdatePersistency

Install and/or update persistent

Data backup ()

()

data()

FG = Verify ()

Activating

Verifying

Machine restarts ()

SIGTERM ()

ara::core:: Deinitialize()

Close storages & Free resources()

<span id="page-126-0"></span>**11.6 Failing rollback**

(from V-UCM sequences)

V-UCM (from V-UCM sequences)

Cancelling

:Failed activation

Activating Ready

Driver HMI (from V-UCM sequences)

Activate ()

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

()

()

:

PrepareUpdate (vector<FunctionGroup>)

alt Machine Reset [Reset]

[No Reset]

loop for each SoftwareCluster

Reparse Manifests()

VerifyUpdate (vector<FunctionGroup>)

> : Failed

ResetMachineNotifier(): kSucessful

: Prepared

ResetMachine ()

> Symlinks or A/B switch()

loop for each SoftwareCluster

ResetMachineNotifier(): kSucessful

ResetMachine ()

PrepareRollBack (vector<FunctionGroup>)

> Symlinks or A/B switch()

**Figure 11.8: Sequence diagram showing a rollback failing**

127 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

alt [Reset]

[NoReset]

SM

Vehicle State Manager EM Persistency

RequestUpdateSession

DependencyCheck

ReadyForUpdate

Management

Idle

RolledBack

CleaningUp

backup()

Normal ()

Check version and replace failing persistent by

OpenXXX ()

RollingBack

Machine restart ()

kRollingBackFailed

RollingBack

SM Application

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

Reparse Manifest()

Raise DTC()

Failing ()

VerifyUpdate (vector<FunctionGroup>)

Driver HMI (from V-UCM sequences)

Rollback ()

Set vehicle in degraded

state()

CurrentStatus = kRolledBack()

> Finish ()

CurrentStatus = kIdle()

CurrentStatus = kRollingBackFailed()

Call for help to fix failed

CampaignState = kRollingBackFailed()

CampaignState = kRollingBackFailed()

SWCL()

Vehicle State Manager EM Persistency

loop for each SoftwareCluster

loop for each SoftwareCluster

ResetMachineNotifier(): kSucessful

ResetMachine ()

PrepareRollBack (vector<FunctionGroup>)

StopUpdateSession

**Figure 11.9: Sequence diagram showing a rollback failing**

128 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

VerifyUpdate (vector<FunctionGroup>)

success()

ReparseManifest ()

()

alt Machine Reset [Reset]

Inform failure to driver()

[No Reset]

Cancelling

(from V-UCM sequences)

V-UCM (from V-UCM sequences)

Rollback\_Failed

Idle

Management

clean-up and vehicle checks()

DriverOK and VehicleSafe()

:CurrentStatus=ACTIVATED| ROLLINBACK

> Finish ()

Activate ()

transferExit ()

transferData ()

ProcessSwPackage

Wait for Safe Vehicle ()

ProcessingState=kReady

()

DriverOK and VehicleSafe()

:All

transferStart ()

Wait for Safe Vehicle ()

DriverOK and VehicleSafe()

> Dependency check and Verifying()

Processing ()

<span id="page-128-0"></span>**11.7 V-UCM simplified vehicle update**

 

-- - 

OTA Client Driver HMI Vehicle State Manager V-UCM UCM 1

CampaignState=SOFTWAREPACKAGE\_TRANSFERRING

VehicleConditions

ApprovalRequired

CampaignState=VEHICLEPACKAGE\_TRANSFERRING

safe)

:

PublishSafetyState(All states

VehicleConditions

Approve ()

:

:

transferData ()

transferExit ()

> :CampaignState = VEHICLE\_CHECKING

:

GetCampaignHistory

:TransferState = IDLE

()

Approve ()

CampaignState=ACTIVATING

**Figure 11.10: Sequence diagram showing vehicle update**

129 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

ApprovalRequired

safe)

Approve ()

ApprovalRequired

safe)

VehicleConditions

VehicleConditions

:

PublishSafetyState(All states

VehicleConditions

:

PublishSafetyState(All states

VehicleConditions

:

:CampaignState = PROCESSING

:

:

:

TransferState=UPDATING

transferStart ()

RequestedPackage=SWPName

TransferVehiclePackage

TransferState=IDLE

TransferState=TRANSFERRING

transferExit ()

Syncing ()

:TransferState = SYNCING

()

:

:

:

:

:

:

Management

<span id="page-129-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

<span id="page-129-1"></span>*Class* **ArtifactChecksum**

*Aggregated by* [SoftwareCluster](#page-133-0)[.artifactChecksum](#page-134-4)

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

> [CryptoService](#page-129-2) [Certificate](#page-129-2)

algorithmFamily CryptoCertificate

maximum Length

nextHigher Certificate

serverName Identification

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class represents the ability to model a cryptographic certificate. **Tags:** atp.recommendedPackage=CryptoServiceCertificates

*Base ARObject*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *[Referrable](#page-133-3)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

AlgorithmFamilyEnum

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class provides the ability to associate a checksum with a given artifact identified by its URI.

checksumValue String 0..1 attr This attributes carries the serialized checksum of the

uri UriString 0..1 attr This attribute represents the URI of the artifact on which

<span id="page-129-2"></span>**Table A.1: ArtifactChecksum**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-133-3)*, *UploadableDesignElement*, *UploadablePackageElement*

PositiveInteger 0..1 attr This attribute represents the ability to define the

**Table A.2: CryptoServiceCertificate**

130 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-133-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

<span id="page-130-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, [ArtifactChecksum,](#page-129-1) ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, [ProcessToMachineMapping,](#page-132-3) Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, [UcmRetryStrategy,](#page-137-5) UcmStep, VariableAccess,

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

5

131 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Attribute Type Mult. Kind Note*

Management

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-131-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.3: Identifiable**

132 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

Management

*Class PersistencyDeployment* (abstract)

<span id="page-132-5"></span>persistency.

*Aggregated by* ARPackage.element

[Uri](#page-132-4)

Handling

updateStrategy PersistencyCollection

version [StrongRevisionLabel](#page-136-0) [String](#page-136-0)

Enum

*Class* **PersistencyDeploymentUri**

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

*Aggregated by [PersistencyDeployment](#page-132-5)*[.deploymentUri](#page-132-0)

*Attribute Type Mult. Kind Note*

of further properties, e.g. timeouts. *Base ARObject*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *[Referrable](#page-133-3) Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

MachineDesignMapping

*Base ARObject*

deploymentUri (ordered)

maximum AllowedSize

minimum SustainedSize

redundancy Handling

*UploadablePackageElement Subclasses* PersistencyFileStorage, PersistencyKeyValueStorage

*Attribute Type Mult. Kind Note*

<span id="page-132-0"></span>[PersistencyDeployment](#page-132-4)

PersistencyRedundancy

LevelUpdateStrategy

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

*Element*, *[Referrable](#page-133-3)*, *UploadableDeploymentElement*, *UploadableExclusivePackageElement*,

<span id="page-132-2"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

PositiveInteger 0..1 attr The value of this attribute represents the minimum size

<span id="page-132-4"></span>**Table A.4: PersistencyDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

*Note* This meta-class represents the ability to contain URIs relevant for the persistency deployment.

<span id="page-132-1"></span>uri UriString 0..1 attr This attribute holds the storage location for the concrete

<span id="page-132-3"></span>**Table A.5: PersistencyDeploymentUri**

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

5

133 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

system.

0..1 ref This reference represents the identification of the

Mapping that owns the reference.

handle redundancy.

0..1 attr The attribute represents the version of the PersistencyFileStorage or PersistencyKeyValueStorage.

\* aggr This aggregation represents the collection of URIs

enclosing PersistencyDeployment.

enclosing PersistencyDeployment.

\* aggr This aggregation represents the chosen approaches to

0..1 attr This attribute shall be used to specify the update strategy

relevant for the enclosing PersistencyDeployment.

(unit: bytes) guaranteed at deployment time for the

of the respective PersistencyDeployment as a whole.

subclass of PersistencyDeployment, e.g. file on the file

design-time representation for the ProcessToMachine

(unit: bytes) allowed at target-configuration time for the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *Packageable*

Management

Process to store the list of available storages and version

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

machine Machine 0..1 ref This reference identifies the Machine in the context of the

process Process 0..1 ref This reference identifies the Process in the context of the

shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-133-3"></span>**Table A.6: ProcessToMachineMapping**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-133-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-133-0"></span>**Table A.7: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

5

134 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-133-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

ProcessToMachineMapping.

ProcessToMachineMapping.

the mapped process shall not be executing.

the mapped process shall be executing.

0..1 ref This supports the optional case that the process represents a platform module.

*Class* **ProcessToMachineMapping**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

NonOsModule Instantiation

nonOsModule Instantiation

persistency CentralStorage

<span id="page-133-2"></span>URI

Management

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

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

DiagnosticDeploymentProps that are applicable for the

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

4

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

<span id="page-134-4"></span>[ArtifactChecksum](#page-129-1) \* aggr This aggregation carries the checksums for artifacts

the time of configuration. **Stereotypes:** atpSplitable

Checksum.uri

allowed to use it

ARElement \* ref This reference represents the collection of model

FibexElement \* ref This allows for referencing FibexElements that need to be

Process \* ref This reference represent the processes contained in the

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

5

135 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

enclosing SoftwareCluster.

**Stereotypes:** atpUriDef

in terms of installation.

respective license.

the SoftwareCluster. **Stereotypes:** atpSplitable

referencing SoftwareCluster.

*Class* **SoftwareCluster**

ModeDeclarationGroup

DependencyFormula

UploadablePackage

<span id="page-134-2"></span>DependencyFormula

SoftwareCluster DiagnosticDeployment

[SoftwareCluster](#page-135-4) [InstallationBehavior](#page-135-4)

AdaptiveModule Instantiation

Props

[Enum](#page-135-4)

Element

dependsOn SoftwareCluster

<span id="page-134-1"></span>Prototype

<span id="page-134-3"></span>conflictsTo SoftwareCluster

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Deployment Props

<span id="page-134-0"></span>installation Behavior

module Instantiation Management

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

configuration time, out of the context of an AUTOSAR

SoftwareCluster for which the enclosing SoftwarePackage

0..1 attr This attribute governs the action to be taken after the

0..1 attr This attribute identifies the version of the included

can be used as a delta update

<span id="page-135-4"></span>information for the enclosing SoftwareCluster.

AUTOSAR vendor list.

0..1 attr This attribute can be used to describe a version

vendor's signature.

4

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

**Table A.8: SoftwareCluster**

*Note* This enumeration defines possible approaches for the installation behavior of a SoftwareCluster.

canBeRemoved The enclosing SoftwareCluster can be removed from the target Machine or updated with a newer

cannotBeRemoved The enclosing SoftwareCluster cannot be removed from the target Machine. It can only be updated

<span id="page-135-1"></span>**Table A.9: SoftwareClusterInstallationBehaviorEnum**

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Class* **SoftwareCluster**

[CryptoService](#page-129-2) [Certificate](#page-129-2)

*Enumeration* **SoftwareClusterInstallationBehaviorEnum**

with a newer version.

*Attribute Type Mult. Kind Note*

ActivationActionEnum

[StrongRevisionLabel](#page-136-0)

*Aggregated by* [SoftwareCluster.](#page-133-0)[installationBehavior](#page-134-0)

version.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

<span id="page-135-0"></span>**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:** atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-133-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

artifactLocator ArtifactLocator 0..1 aggr This attribute identifies the software package at

5

136 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

model.

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

<span id="page-135-2"></span>version [StrongRevisionLabel](#page-136-0) [String](#page-136-0)

*Literal Description*

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

activationAction SoftwarePackage

compressed Software PackageSize

<span id="page-135-3"></span>deltaPackage Applicable Version

actionType SoftwarePackageAction TypeEnum

[String](#page-136-0)

vendor Signature Management

operation of the SoftwarePackage is going to take for its transfer, processing and activation when updated standalone (not within an update campaign)

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

0..1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

bytes) used in the UCM implementation.

has to be available on the target.

4

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

softwareCluster [SoftwareCluster](#page-133-0) 0..1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-136-0"></span>**Table A.10: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-136-3"></span>**Table A.11: StrongRevisionLabelString**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Subclasses* UcmMasterModuleInstantiation, [UcmSubordinateModuleInstantiation](#page-137-6)

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-133-3)*

identifier String 0..1 attr This represents the identification of a UCM.

<span id="page-136-1"></span>maxBlockSize PositiveInteger 0..1 attr This attribute denotes the maximum block size (unit:

5

137 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Note* This meta-class represents the ability to define the target-configuration of a UCM instantiation. *Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-130-0)*,

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

packager's signature.

*Class* **SoftwarePackage**

[CryptoService](#page-129-2) [Certificate](#page-129-2)

*Primitive* **StrongRevisionLabelString**

**Tags:**

xml.xsd.type=string

*Class UcmModuleInstantiation* (abstract)

estimated DurationOf Operation

<span id="page-136-2"></span>minimum SupportedUcm Version

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

Management

Note that the definition of the version is required if the ability of the SoftwarePackage to require a minimum

UCM module instantiation shall attempt a retry.

available for persistent data handled by the Persistency of installed packages. The UCM needs to figure out from traversing the minimum storage requirement from existing PersistencyDeployments whether specific packages can be installed from the perspective of available storage

Note that the minimum storage requirement of PersistencyDeployment needs to include space for the handling of the storage, which shall be calculated by the tooling that creates the manifest information inside the

rollback retries initiated by the Ucm Subordinate.

update retries initiated by the Ucm Subordinate.

retries initiated by the Ucm Subordinate.

0..1 attr This attribute defines the software version of the UCM on

version of the UCM is utilized.

4

<span id="page-137-5"></span>**Table A.12: UcmModuleInstantiation**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Note* This meta-class represents the ability to define the target-configuration of a UCM Subordinate

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-133-3)*, *[UcmModuleInstantiation](#page-136-3)*

<span id="page-137-7"></span>prepareRollback [UcmRetryStrategy](#page-137-5) 0..1 aggr This attribute identifies the configuration of prepare

<span id="page-137-4"></span>prepareUpdate [UcmRetryStrategy](#page-137-5) 0..1 aggr This attribute identifies the configuration of prepare

<span id="page-137-8"></span>verifyUpdate [UcmRetryStrategy](#page-137-5) 0..1 aggr This attribute identifies the configuration of verify update

**Table A.14: UcmSubordinateModuleInstantiation**

138 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Base ARObject*, *[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *[Referrable](#page-133-3)*

*Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*Note* This meta-class describes the configuration of the retry strategy for a sub-class of UcmModule

*Aggregated by* UcmMasterModuleInstantiation.blockInconsistent, UcmMasterModuleInstantiation.serviceBusy, Ucm

[Instantiation.](#page-137-6)[prepareUpdate,](#page-137-4) [UcmSubordinateModuleInstantiation](#page-137-6)[.verifyUpdate](#page-137-8)

<span id="page-137-6"></span>**Table A.13: UcmRetryStrategy**

MasterModuleInstantiation.ucmNotAvailableOnTheNetwork, UcmMasterModuleInstantiation.update SessionRejected, [UcmSubordinateModuleInstantiation.](#page-137-6)[prepareRollback,](#page-137-7) [UcmSubordinateModule](#page-137-6)

PositiveInteger 0..1 attr This attribute defines the maximum number of time the

TimeValue 0..1 attr This attribute defines the time (in seconds) between two retry attempts.

<span id="page-137-0"></span>PositiveInteger 0..1 attr This attribute names the maximum amount of space

space.

package.

this platform.

*Class UcmModuleInstantiation* (abstract)

Implementation.

*Class* **UcmSubordinateModuleInstantiation**

instantiation.

<span id="page-137-1"></span>version [StrongRevisionLabel](#page-136-0) [String](#page-136-0)

*Class* **UcmRetryStrategy**

<span id="page-137-2"></span>maximum NumberOf Retries

<span id="page-137-3"></span>retryInterval Time

maxAvailable Persistency StorageSpace Management

*Class* **UcmToTimeBaseResourceMapping**

*Aggregated by* ARPackage.element

<span id="page-138-0"></span>timeBase Resource

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

**Tags:** atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* This meta-class maps the UCM Module Instantiation to the TimeSync Module Instantiation.

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

ucm [UcmModuleInstantiation](#page-136-3) 0..1 ref This reference identifies the relevant UcmModule

**Table A.15: UcmToTimeBaseResourceMapping**

139 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*[Identifiable](#page-130-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-133-3)*, *UploadableDeployment*

TimeBaseResource 0..1 ref This reference identifies the relevant TimeBaseResource.

Instantiation.

Management

<span id="page-139-0"></span>**B Demands and constraints on Base Software**

<span id="page-139-1"></span>**[SWS\_UCM\_CONSTR\_00002] UCM confidential information handling** *Upstream requirements:* [RS\\_UCM\\_00002,](#page-18-1) [RS\\_UCM\\_00010,](#page-19-2) [RS\\_UCM\\_00011](#page-19-0)

be protected for confidentiality.

dThe [PackageManagement](#page-105-4) interface shall only be mapped via ara::com to a secure endpoint using secure communication channel providing confidentiality protection.c

The [GetSwClusterInfo](#page-115-3), [GetSwClusterChangeInfo](#page-115-2), [GetHistory](#page-114-3) and [GetSw-](#page-116-2)[Packages](#page-116-2) methods are using data that could identify vehicle user and therefore should

140 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-140-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

141 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-87-0) can also be used for interaction between Functional Clusters.

<span id="page-140-1"></span>**C.1 Overview**

provider.

<span id="page-140-2"></span>**C.2 Interfaces Tables**

<span id="page-140-3"></span>**C.2.1 UCM update notification**

might depend e.g. on the used Operating System.

Management

<span id="page-141-0"></span>**D Security Analysis of Installation and Update**

the selected topics:

channel.

be installed.

<span id="page-141-2"></span>**D.2 Securing Calls to UCM**

tion, is additionally required.

<span id="page-141-1"></span>**D.1 Securing Software Package**

Package after the authentication is done at TransferExit.

This chapter presents a summary for the security analysis of the UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice on

UCM is responsible for applying changes of the platform and applications contained in the Software Packages it receives. Therefore, integrity and authenticity of Software Packages are critical to protect system integrity. It shall be ensured that the Software Packages are neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that Software Package resides in UCM before being activated shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Software

Information disclosure is another security threat category that might be applicable to Software Packages. Packages that contain sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and authenticity when being persisted or transmitted over a communication

Another aspect of protecting Software Update Packages is their freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Update Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can

UCM provides a very critical functionality in the platform that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to UCM, meaning only legitimate callers should be allowed to reach the UCM service interface. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the UCM interface shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of communica-

142 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

Moreover, some API methods of the UCM interface returns sensitive information about the platform. This subset (GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwPackages) shall be protected against information disclosure and should only be

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to UCM. The attack could block the calls to or the response from UCM. In both cases the caller of the service may assume that UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both UCM and the UCM Client consider reporting security events when same calls repeatedly received at UCM or calls repeatedly fail at the caller side. This information could potentially be picked up by Intrusion Detection Systems or Anomaly

According to the current specification, the available resources for transferring a Software Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. A similar case is possible for processing of Software Package, as the resources are only checked at the beginning but not reserved. In this regard, a solution could be to reserve the necessary resources for the Software Package transfer or processing from the beginning to prevent attacks aiming

At the same time, reserving the resources might provide opportunity to the attacker in other scenarios. The specification allows transferring multiple Software Packages in parallel. Consequently, a misbehaving or compromised client can open unlimited number of transfer sessions causing UCM to run out of resources. To cope with this

The AUTOSAR specification does not enforce any expiry time for the established transfer sessions. As a result, the resources that are hold by an ongoing session will not be released no matter how long time it takes. At the same time, in certain cases it may take a long time for larger software packages to be transferred to UCM, especially when they are received from external sources with weak connectivity on-the-fly. However, a timeout may be considered for such a transfer to prevent attackers from

143 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

mounting denial of service attacks by long term allocation of resources.

scenario, a threshold for the number of parallel transfer sessions can be defined.

reachable over a channel that provides confidentiality.

<span id="page-142-0"></span>**D.3 Suppressing Call to UCM**

Detection Systems.

at such scenarios.

<span id="page-142-2"></span>**D.5 Zombie Sessions**

<span id="page-142-1"></span>**D.4 Resource Starvation**

Management

<span id="page-143-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R19-11.**

<span id="page-143-2"></span>**E.1.1 Added Specification Items in R19-11**

[SWS\_UCM\_00009] [UCM](#page-9-2) exposing its identifier

[\[SWS\\_UCM\\_00163\]](#page-65-4) Action in Cleaning-up state

[\[SWS\\_UCM\\_00166\]](#page-43-5) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-43-4) Cancelling streamed packages

[\[SWS\\_UCM\\_00165\]](#page-43-1) Processing from stream

[SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing [\[SWS\\_UCM\\_00173\]](#page-90-3) UCMIdentifierType table [SWS\_UCM\_00174] SwNameVectorType table

[\[SWS\\_UCM\\_00175\]](#page-93-2) StrongRevisionLabelString table [\[SWS\\_UCM\\_00176\]](#page-93-3) SwNameVersionType table

[SWS\_UCM\_00177] SwNameVersionVectorType table

[SWS\_UCM\_00179] RequiredPort VehicleStateManager [SWS\_UCM\_00180] RequiredPort VehicleDriverApplication

ing state

[SWS\_UCM\_00178] ProvidedPort VehiclePackageManagement

[SWS\_UCM\_00181] ProvidedInterface VehiclePackageManagement [SWS\_UCM\_00182] RequiredInterface VehicleDriverApplication [SWS\_UCM\_00183] RequiredInterface VehicleStateManager

[SWS\_UCM\_00210] Transferring of software packages on kProcessApproving or kProcess-

5

144 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00164\]](#page-65-5) Cleaning up of Software Packages

[\[SWS\\_UCM\\_00168\]](#page-43-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-44-4) Finishing transfer while processing from stream

[SWS\_UCM\_00105] UCM confidential information handling

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-143-1"></span>**E.1 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00161\]](#page-47-1) Check Software Package version compatibility against [UCM](#page-9-2) version

[\[SWS\\_UCM\\_00162\]](#page-65-3) Entering the Cleaning-up state after a RevertProcessedSwPackages call

Management

4

[SWS\_UCM\_01007] Start transfer of a [Vehicle Package](#page-10-3) or [Software Package](#page-10-0)to [UCM Mas-](#page-9-7)

[SWS\_UCM\_01001] [UCM Master](#page-9-7) processes [Vehicle Package](#page-10-3) [SWS\_UCM\_01002] [UCM Master](#page-9-7) shall provide UCM services [SWS\_UCM\_01003] [UCM Master](#page-9-7) checks states of [UCM](#page-9-2) subordinates

[SWS\_UCM\_01005] [UCM Master](#page-9-7) is discovering [UCM](#page-9-2)s in vehicle [SWS\_UCM\_01006] [Vehicle Package](#page-10-3) transfer to [UCM Master](#page-9-7)

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-9-7) with Vehicle Driver

[SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

State Manager [SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

[SWS\_UCM\_01113] Switching vehicle into update mode

[SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain

[SWS\_UCM\_01201] Sequential orchestration of campaigns

[SWS\_UCM\_01205] [UCM Master](#page-9-7) internal state persistency [SWS\_UCM\_01206] Trigger on kTransferApproving state

[SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[SWS\_UCM\_01207] Trigger on kTransferring state [SWS\_UCM\_01208] Trigger on kProcessApproving state

[SWS\_UCM\_01209] Trigger on kProcessing state

[SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01114] SafetyPolicyType table

[SWS\_UCM\_01177] CampaignStateType table

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01204] Initial state

[ter](#page-9-7)

[SWS\_UCM\_01004] Only one [UCM Master](#page-9-7) shall be active per network domain

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-10-3) to [UCM Master](#page-9-7) [SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-10-3) to [UCM Master](#page-9-7) [SWS\_UCM\_01010] Delete a [Vehicle Package](#page-10-3) transferred to [UCM Master](#page-9-7)

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-10-1) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-10-1) in [Backend](#page-9-19) [SWS\_UCM\_01103] Inform [Backend](#page-9-19) of needed [Software Clusters](#page-10-1) for an update

[SWS\_UCM\_01107] [UCM Master](#page-9-7) provides progress information to Vehicle Driver

[SWS\_UCM\_01109] Vehicle State Manager shall provide to [UCM Master](#page-9-7) a safety state

[SWS\_UCM\_01110] [UCM Master](#page-9-7) shall be able to set the safety policy to be computed by Vehicle

5

145 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

**Number Heading**

Management

4

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring state [SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state to kIdle state

[SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to kTransfer-

[SWS\_UCM\_01223] Transition from kVehiclePackageTransferring state to kTransferAp-

[SWS\_UCM\_01224] Transition from kTransferApproving state to kTransferring state

[SWS\_UCM\_01226] Transition from kTransferring state to kTransferApproving state

[SWS\_UCM\_01230] Transition from kTransferring state to kProcessApproving state [SWS\_UCM\_01231] Transition from kProcessApproving state to kProcessing state

[SWS\_UCM\_01233] Transition from kProcessing state to kProcessApproving state

[SWS\_UCM\_01235] Transition from kProcessing state to kActivateApproving state

[SWS\_UCM\_01237] Transition from kActivateApproving state to kActivating state

5

146 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[SWS\_UCM\_01228] Transition from kTransferring state to kProcessing state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state [SWS\_UCM\_01239] Transition from kActivating state to kRollingBack state [SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state [SWS\_UCM\_01241] Transition from kVehicleChecking state to kRollingBack state

[SWS\_UCM\_01242] Transition from kVehicleChecking state to kIdle state [SWS\_UCM\_01243] Transition from kRollingBack state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_01245] Cancellation during activation shall be possible [SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01247] Method to read History Report [SWS\_UCM\_01248] Content of History Report

[SWS\_UCM\_01301] [Vehicle Package](#page-10-3) authentication

[SWS\_UCM\_01302] [Vehicle Package](#page-10-3) authentication failure

[SWS\_UCM\_01236] Transition from kProcessing state to kIdle state

[SWS\_UCM\_01227] Transition from kTransferring state to kIdle state

**Number Heading**

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

[SWS\_UCM\_01215] Trigger on kRollingBack state [SWS\_UCM\_01216] Final action on kRollingBack state [SWS\_UCM\_01217] Monitoring of UCM subordinates

ring state

proving state

[SWS\_UCM\_01229] SafetyPolicy while processing stream

Management

4

**Table E.1: Added Specification Items in R19-11**

[SWS\_UCM\_01303] Dependencies between [Software Packages](#page-10-0)

[SWS\_UCM\_01304] Confidential information protection

<span id="page-146-0"></span>**E.1.2 Changed Specification Items in R19-11**

[\[SWS\\_UCM\\_00003\]](#page-45-2) Cancelling the package processing

[\[SWS\\_UCM\\_00018\]](#page-45-3) Providing Progress Information

[\[SWS\\_UCM\\_00111\]](#page-64-0) Entering the Rolled-back state [\[SWS\\_UCM\\_00112\]](#page-30-0) [Software Cluster](#page-10-1) and version

<span id="page-146-1"></span>**E.1.3 Deleted Specification Items in R19-11**

[SWS\_UCM\_00012] Log message retrieving [SWS\_UCM\_00114] ActivateOptionType table

**Number Heading**

[\[SWS\\_UCM\\_00027\]](#page-52-0) Delta Package activation [\[SWS\\_UCM\\_00071\]](#page-92-2) SwNameType table

[\[SWS\\_UCM\\_00017\]](#page-47-0) Sequential [Software Package](#page-10-0) Processing

[\[SWS\\_UCM\\_00081\]](#page-60-3) Processing state of Package Management

[\[SWS\\_UCM\\_00104\]](#page-48-2) Consistency Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-30-1) [Software Cluster](#page-10-1) and version error

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-63-0) Entering the RollingBack state after a Rollback call

[\[SWS\\_UCM\\_00146\]](#page-65-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00149\]](#page-60-5) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00103\]](#page-70-4) Update to older [Software Cluster](#page-10-1) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-60-6) Entering the Ready state of Package Management after a Cancel call [\[SWS\\_UCM\\_00155\]](#page-64-1) Entering the RollingBack state after a failure in the Verifying state

**Table E.2: Changed Specification Items in R19-11**

5

147 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

**Number Heading**

[SWS\_UCM\_00102] Update state

[\[SWS\\_UCM\\_CON-](#page-30-3)[STR\\_00001\]](#page-30-3)

Management

4

**Table E.3: Deleted Specification Items in R19-11**

<span id="page-147-3"></span>**E.2 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00190\]](#page-71-4) Reinstallation of older [Software Cluster](#page-10-1) version than previously removed

[\[SWS\\_UCM\\_00192\]](#page-23-3) [Software Cluster](#page-10-1) life-cycle state transition from [kAdded](#page-96-4) to [kPresent](#page-96-5)

[\[SWS\\_UCM\\_00194\]](#page-24-1) [Software Cluster](#page-10-1) life-cycle state transition from [kRemoved](#page-96-7) to [kPresent](#page-96-5)

5

148 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Software Cluster](#page-10-1) life-cycle state transition from [kUpdating](#page-96-6) to [kPre-](#page-96-5)

**according to AUTOSAR Release R20-11.**

[\[SWS\\_UCM\\_00184\]](#page-31-2) Persistent data clean-up after Software Cluster removal

[\[SWS\\_UCM\\_00185\]](#page-70-1) Provide [SoftwareCluster](#page-133-0) general information

[\[SWS\\_UCM\\_00191\]](#page-23-2) [Software Cluster](#page-10-1) life-cycle state [kAdded](#page-96-4)

[\[SWS\\_UCM\\_00195\]](#page-23-4) [Software Cluster](#page-10-1) life-cycle state [kUpdating](#page-96-6) [\[SWS\\_UCM\\_00196\]](#page-24-2) [Software Cluster](#page-10-1) life-cycle state [kRemoved](#page-96-7)

[\[SWS\\_UCM\\_00197\]](#page-24-3) End of [Software Cluster](#page-10-1) life-cycle state from state [kAdded](#page-96-4)

[sent](#page-96-5)

**Number Heading** [SWS\_UCM\_00144] Log error

none

none

none

<span id="page-147-0"></span>**E.1.4 Added Constraints in R19-11**

<span id="page-147-1"></span>**E.1.5 Changed Constraints in R19-11**

<span id="page-147-2"></span>**E.1.6 Deleted Constraints in R19-11**

<span id="page-147-4"></span>**E.2.1 Added Specification Items in R20-11**

**Number Heading**

[SWS\_UCM\_00186] [SWS\_UCM\_00187]

[\[SWS\\_UCM\\_00193\]](#page-24-0)

Management

4

[\[SWS\\_UCM\\_00198\]](#page-25-1) End of [Software Cluster](#page-10-1) life-cycle state from state [kRemoved](#page-96-7)

[\[SWS\\_UCM\\_00199\]](#page-25-2) Reporting of [Software Cluster](#page-10-1) reaching end of life-cycle

**Number Heading**

[\[SWS\\_UCM\\_00200\]](#page-44-3) Failing authentication

[\[SWS\\_UCM\\_00216\]](#page-37-4) Validity of TransferId

[SWS\_UCM\_00232] [ProcessSwPackage](#page-111-1)

[\[SWS\\_UCM\\_00235\]](#page-50-2) [Cancel](#page-112-3) InvalidTransferId

[SWS\_UCM\_00233] [Cancel](#page-112-3) Operation CancelFailed [\[SWS\\_UCM\\_00234\]](#page-50-1) [Cancel](#page-112-3) OperationNotPermitted

[SWS\_UCM\_00238] [Rollback](#page-113-3) NotAbleToRollback [\[SWS\\_UCM\\_00239\]](#page-57-2) [Rollback](#page-113-3) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-58-2) [Finish](#page-114-2) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-54-3) [Activate](#page-113-2) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-55-1) [Activate](#page-113-2) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-39-2) Too big block size received by UCM

[\[SWS\\_UCM\\_00245\]](#page-28-2) Software Cluster category

[SWS\_UCM\_00251]

[SWS\_UCM\_00250] [TransferData](#page-108-3) AuthenticationFailed

[SWS\_UCM\_00201] Delta Package dependency error [\[SWS\\_UCM\\_00202\]](#page-71-3) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-39-6) [TransferData](#page-108-3) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-39-4) [TransferData](#page-108-3) IncorrectBlock [\[SWS\\_UCM\\_00205\]](#page-39-5) [TransferData](#page-108-3) IncorrectSize

[\[SWS\\_UCM\\_00206\]](#page-39-1) [TransferData](#page-108-3) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-39-0) [TransferData](#page-108-3) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-38-3) [TransferData](#page-108-3) OperationNotPermitted [SWS\_UCM\_00209] [TransferData](#page-108-3) PackageInconsistent [SWS\_UCM\_00211] [TransferData](#page-108-3) TransferInterrupted [\[SWS\\_UCM\\_00212\]](#page-41-4) [TransferExit](#page-109-1) InvalidTransferId

[\[SWS\\_UCM\\_00213\]](#page-42-2) [TransferExit](#page-109-1) InvalidPackageManifest [\[SWS\\_UCM\\_00214\]](#page-43-2) [DeleteTransfer](#page-110-1) InvalidTransferId

[\[SWS\\_UCM\\_00215\]](#page-43-3) [DeleteTransfer](#page-110-1) OperationNotPermitted

[\[SWS\\_UCM\\_00217\]](#page-48-4) [ProcessSwPackage](#page-111-1) InsufficientMemory [\[SWS\\_UCM\\_00218\]](#page-47-3) [ProcessSwPackage](#page-111-1) InvalidTransferId

[\[SWS\\_UCM\\_00219\]](#page-47-2) [ProcessSwPackage](#page-111-1) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-51-4) GetSwProcessProgress InvalidTransferId [SWS\_UCM\_00230] [ProcessSwPackage](#page-111-1) AuthenticationFailed [\[SWS\\_UCM\\_00231\]](#page-48-0) [ProcessSwPackage](#page-111-1) IncompatibleDelta

[\[SWS\\_UCM\\_00236\]](#page-51-3) [RevertProcessedSwPackages](#page-112-2) NotAbleToRevertPackages [\[SWS\\_UCM\\_00237\]](#page-50-3) [RevertProcessedSwPackages](#page-112-2) OperationNotPermitted

5

149 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

4

[\[SWS\\_UCM\\_00260\]](#page-62-0) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[SWS\_UCM\_01012] TransferVehiclePackage InsufficientComputationPower

[SWS\_UCM\_01011] TransferVehiclePackage InsufficientMemory

[SWS\_UCM\_01013] Too big block size received by [UCM Master](#page-9-7)

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval [SWS\_UCM\_01119] Report information of [Software Packages](#page-10-0)

[SWS\_UCM\_01120] Provide [Software Packages](#page-10-0) general information

[SWS\_UCM\_01124] Supported protocols by [D-PDU API](#page-9-20) implementation

[SWS\_UCM\_01129] SAE J2534-1 and RP 1210a compatibility

[SWS\_UCM\_01133] PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK) [SWS\_UCM\_01134] Not used [D-PDU API](#page-9-20) function return codes

[SWS\_UCM\_01121] Adaptive Platform interface provided for Flashing Adapter [SWS\_UCM\_01122] Supported physical layers by [D-PDU API](#page-9-20) implementation [SWS\_UCM\_01123] Supported application layers by [D-PDU API](#page-9-20) implementation

[SWS\_UCM\_01125] Separation of [D-PDU API](#page-9-20)-Software with the [MVCI](#page-9-21) protocol module firmware

[SWS\_UCM\_01132] PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_

5

150 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

CLEAR\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_STOP\_MSG\_FILTER)

[\[SWS\\_UCM\\_00261\]](#page-62-2) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

**Number Heading**

[\[SWS\\_UCM\\_00257\]](#page-33-2) Update session

[\[SWS\\_UCM\\_00258\]](#page-33-3) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-58-4) Ending the update session

[\[SWS\\_UCM\\_00262\]](#page-83-3) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-62-3) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-64-2) Update verification rejected

[SWS\_UCM\_01014] Packages transferring sequence [SWS\_UCM\_01015] Invalid Vehicle Package manifest

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01016] Invalid Package Manifest [SWS\_UCM\_01017] RequestedPackage field

[SWS\_UCM\_01126] Root description file ([RDF](#page-9-22)) [SWS\_UCM\_01127] Module Description File ([MDF](#page-9-23)) [SWS\_UCM\_01128] Symbolic names and IDs

[SWS\_UCM\_01130] ComPrimitives in RawMode [SWS\_UCM\_01131] PDUIoCtl(PDU\_IOCTL\_RESET)

[SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255] [SWS\_UCM\_00256] Management

4

**Number Heading**

[SWS\_UCM\_01265] TransferState field

[SWS\_UCM\_01266] Subordinate Not Available On The Network [SWS\_UCM\_01267] Vehicle State Manager Communication Error [SWS\_UCM\_01268] Vehicle Driver Interface Communication Error

[SWS\_UCM\_01306] TransferExit Invalid package manifest

STR\_00003] Exclusive use of Vehicle Driver Interface

STR\_00006] Exclusive use of Vehicle State Manager

STR\_00008] Switching vehicle into update mode

STR\_00011] Flashing Adapter provided interface

STR\_00010] UCM Client update sequence

<span id="page-150-0"></span>**E.2.2 Changed Specification Items in R20-11**

[\[SWS\\_UCM\\_00018\]](#page-45-3) Providing Progress Information [\[SWS\\_UCM\\_00020\]](#page-58-3) Finishing the packages activation [\[SWS\\_UCM\\_00025\]](#page-52-2) Activation of [SoftwareCluster](#page-133-0)s

**Number Heading**

STR\_00004] Unsupported safety policy by Vehicle driver interface

STR\_00007] Unsupported safety policy by Vehicle State Manager

**Table E.4: Added Specification Items in R20-11**

5

151 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

UCM confidential information handling

[SWS\_UCM\_01269] Campaign cancellation history

[SWS\_UCM\_01270] New campaign disabling [SWS\_UCM\_01271] New campaign enabling [SWS\_UCM\_01305] [Vehicle Package](#page-10-3) format

STR\_00005] Safety state change

STR\_00009] Safety policy change

[SWS\_UCM\_01178]

[\[SWS\\_UCM\\_CON-](#page-139-1)[STR\\_00002\]](#page-139-1)

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

Management

4

**Number Heading**

[\[SWS\\_UCM\\_00031\]](#page-91-5) [\[SWS\\_UCM\\_00032\]](#page-94-3) [\[SWS\\_UCM\\_00038\]](#page-95-8) [\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00044\]](#page-98-2)

[\[SWS\\_UCM\\_00071\]](#page-92-2) [\[SWS\\_UCM\\_00073\]](#page-105-2) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00078\]](#page-97-2) [\[SWS\\_UCM\\_00079\]](#page-97-3)

[\[SWS\\_UCM\\_00026\]](#page-54-1) Dependency Check [\[SWS\\_UCM\\_00027\]](#page-52-0) Delta Package activation

[SWS\_UCM\_00028] [Software Package](#page-10-0) Authentication

[\[SWS\\_UCM\\_00069\]](#page-37-1) Report information on [Software Packages](#page-10-0)

[\[SWS\\_UCM\\_00098\]](#page-40-0) [Software Package](#page-10-0) Authentication failure

[\[SWS\\_UCM\\_00084\]](#page-61-2) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-63-1) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-63-0) Entering the kRolling-Back state after a Rollback call

[\[SWS\\_UCM\\_00137\]](#page-45-0) Processing several update [Software Packages](#page-10-0)

[\[SWS\\_UCM\\_00147\]](#page-66-1) Return to the Idle state from Cleaning-up state

[\[SWS\\_UCM\\_00149\]](#page-60-5) Return to the Idle state from Processing state

5

152 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00029\]](#page-48-1) Consistency Check of Manifest

[\[SWS\\_UCM\\_00088\]](#page-35-1) Preparation of data transfer [\[SWS\\_UCM\\_00092\]](#page-42-1) Software Package integrity

[\[SWS\\_UCM\\_00110\]](#page-55-3) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-64-0) Entering the kRolled-Back state [\[SWS\\_UCM\\_00112\]](#page-30-0) [Software Cluster](#page-10-1) and version

[\[SWS\\_UCM\\_00130\]](#page-30-1) [Software Cluster](#page-10-1) and version error

[\[SWS\\_UCM\\_00145\]](#page-36-2) Sequential order of data transfer

[\[SWS\\_UCM\\_00148\]](#page-41-3) Transfer sequence order

[\[SWS\\_UCM\\_00107\]](#page-52-1) Activated state

[\[SWS\\_UCM\\_00115\]](#page-68-4) History

[\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00132\]](#page-99-2) [\[SWS\\_UCM\\_00133\]](#page-100-2) [\[SWS\\_UCM\\_00134\]](#page-100-3) [\[SWS\\_UCM\\_00135\]](#page-101-3) [\[SWS\\_UCM\\_00136\]](#page-119-0) Management

4

[\[SWS\\_UCM\\_00162\]](#page-65-3) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-112-2) call

[\[SWS\\_UCM\\_00151\]](#page-60-6) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-64-1) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00153\]](#page-61-4) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-62-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00158\]](#page-68-2) Cleanup of interrupted actions

[\[SWS\\_UCM\\_00166\]](#page-43-5) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-43-4) Cancelling streamed packages

[\[SWS\\_UCM\\_00168\]](#page-43-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-44-4) Finishing transfer while processing from stream

[SWS\_UCM\_00210] Transferring of software packages on kProcessing state

[SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-10-3) to [UCM Master](#page-9-7) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-10-0) to [UCM Master](#page-9-7)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-10-3) transferred to [UCM Master](#page-9-7)

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-10-1) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-10-1) in [Backend](#page-9-19) [SWS\_UCM\_01103] Inform [Backend](#page-9-19) of needed [Software Clusters](#page-10-1) for an update

[SWS\_UCM\_01107] [UCM Master](#page-9-7) provides progress information to Vehicle Driver

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-10-3) or [Software Package](#page-10-0) to [UCM Mas-](#page-9-7)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-10-3) or [Software Package](#page-10-0) to [UCM](#page-9-7)

5

153 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01003] [UCM Master](#page-9-7) checks states of [UCM](#page-9-2) subordinates

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-9-7) with Vehicle Driver

[SWS\_UCM\_01109] [UCM Master](#page-9-7) provides a safety policy interface

[ter](#page-9-7)

[Master](#page-9-7)

[SWS\_UCM\_01110] [UCM Master](#page-9-7) SafetyState method

[\[SWS\\_UCM\\_00165\]](#page-43-1) Processing from stream

**Number Heading**

[\[SWS\\_UCM\\_00173\]](#page-90-3) [SWS\_UCM\_00174] [\[SWS\\_UCM\\_00175\]](#page-93-2) [\[SWS\\_UCM\\_00176\]](#page-93-3) [SWS\_UCM\_00177] [SWS\_UCM\_00178] [SWS\_UCM\_00179] [SWS\_UCM\_00180] [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183]

[SWS\_UCM\_01114]

Management

4

[SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state to kIdle state [SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to kSoft-

[SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state to kIdle state [SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state to kProcess-

[SWS\_UCM\_01207] Trigger on kSoftwarePackage\_Transferring state

warePackage\_Transferring state

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01239] Transition from kActivating state to kCancelling state

[SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state

**Table E.5: Changed Specification Items in R20-11**

5

154 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01236] Transition from kProcessing state to kIdle state

[SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[SWS\_UCM\_01245] Cancellation during activation shall be possible [SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01302] [Vehicle Package](#page-10-3) authentication failure

**Number Heading**

[SWS\_UCM\_01203] CampaignState field

ing state [SWS\_UCM\_01229] SafetyPolicy while processing stream

[SWS\_UCM\_01247] Method to read History Report

<span id="page-153-0"></span>**E.2.3 Deleted Specification Items in R20-11**

[SWS\_UCM\_00011] Updating persisted data [SWS\_UCM\_00041] LogLevelType table [SWS\_UCM\_00042] LogEntryType table [SWS\_UCM\_00043] LogVectorType table

[SWS\_UCM\_00091] Successful data transfer

[SWS\_UCM\_00102] Update state

[SWS\_UCM\_00096] Entering the Rolled-back state

[SWS\_UCM\_00105] UCM confidential information handling

[SWS\_UCM\_00108] Execution of the update software

**Number Heading**

[SWS\_UCM\_01304] Confidential information protection

[SWS\_UCM\_01177]

[\[SWS\\_UCM\\_CON-](#page-30-3)[STR\\_00001\]](#page-30-3)

Management

4

[SWS\_UCM\_01223] Transition from kVehiclePackageTransferring state to kTransferAp-

[SWS\_UCM\_01224] Transition from kTransferApproving state to kTransferring state

[SWS\_UCM\_01226] Transition from kTransferring state to kTransferApproving state [SWS\_UCM\_01230] Transition from kTransferring state to kProcessApproving state [SWS\_UCM\_01231] Transition from kProcessApproving state to kProcessing state

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state

[SWS\_UCM\_01233] Transition from kProcessing state to kProcessApproving state [SWS\_UCM\_01235] Transition from kProcessing state to kActivateApproving state [SWS\_UCM\_01237] Transition from kActivateApproving state to kActivating state

**Table E.6: Deleted Specification Items in R20-11**

155 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00124] Verify State

[SWS\_UCM\_00143] Log level setting

[SWS\_UCM\_00128]

[SWS\_UCM\_00113] Rollback of persisted data

[SWS\_UCM\_00156] Procurement of Checksum [SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing

[SWS\_UCM\_00141] [UCM](#page-9-2) insufficient memory for parallel data transfer [SWS\_UCM\_00142] Prevent software from blocking the Rollback operation

[SWS\_UCM\_01002] [UCM Master](#page-9-7) shall provide UCM services [SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

[SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

proving state

<span id="page-154-0"></span>**E.2.4 Added Constraints in R20-11**

none

[SWS\_UCM\_01113] Switching vehicle into update mode [SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain [SWS\_UCM\_01206] Trigger on kTransferApproving state [SWS\_UCM\_01208] Trigger on kProcessApproving state [SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

Management

<span id="page-155-0"></span>**E.2.5 Changed Constraints in R20-11**

<span id="page-155-1"></span>**E.2.6 Deleted Constraints in R20-11**

<span id="page-155-3"></span>**E.3.1 Added Specification Items in R21-11**

[\[SWS\\_UCM\\_00270\]](#page-68-3) UCM internal state persistency [\[SWS\\_UCM\\_00271\]](#page-69-3) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00278\]](#page-49-1) [Cancel](#page-112-3) error handling order

[\[SWS\\_UCM\\_00280\]](#page-55-5) [Activate](#page-113-2) VerificationFailed [\[SWS\\_UCM\\_00281\]](#page-54-4) [Activate](#page-113-2) error handling order [\[SWS\\_UCM\\_00282\]](#page-56-1) [Rollback](#page-113-3) error handling order

[\[SWS\\_UCM\\_00275\]](#page-38-2) [TransferData](#page-108-3) error handling order [\[SWS\\_UCM\\_00276\]](#page-41-2) [TransferExit](#page-109-1) error handling order [\[SWS\\_UCM\\_00277\]](#page-46-2) [ProcessSwPackage](#page-111-1) error handling order

[\[SWS\\_UCM\\_00283\]](#page-42-3) [DeleteTransfer](#page-110-1) error handling order

[Finish](#page-114-2) call

[\[SWS\\_UCM\\_00272\]](#page-35-2) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-71-5) [UCM](#page-9-2) initialization

**Number Heading**

[SWS\_UCM\_00268] [SWS\_UCM\_00269]

[\[SWS\\_UCM\\_00273\]](#page-31-3)

[\[SWS\\_UCM\\_00286\]](#page-24-4)

[\[SWS\\_UCM\\_00287\]](#page-25-3)

<span id="page-155-2"></span>**E.3 Constraint and Specification Item History of this document**

Persistent data clean-up after Software Cluster update that removes a

**according to AUTOSAR Release R21-11.**

[\[SWS\\_UCM\\_00265\]](#page-61-1) state transition due to [ProcessSwPackage](#page-111-1) error [\[SWS\\_UCM\\_00266\]](#page-60-1) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00267\]](#page-48-3) Error when checksum is not recognised at processing time

[\[SWS\\_UCM\\_00279\]](#page-50-4) [RevertProcessedSwPackages](#page-112-2) error handling order

[kPresent](#page-96-5) in case of [Finish](#page-114-2) call

[\[SWS\\_UCM\\_00285\]](#page-48-5) Removing or updating a [Software Cluster](#page-10-1) not existing in the [Machine](#page-9-5)

5

156 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Software Cluster](#page-10-1) life-cycle state transition from [kRemoved](#page-96-7) to

End of [Software Cluster](#page-10-1) life-cycle state from state [kAdded](#page-96-4) in case of

none

none

Management

4

Software Package and Software Cluster shortNames

**Table E.7: Added Specification Items in R21-11**

Entering the Ready state of Package Management after a successful

5

157 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00289\]](#page-39-3) [TransferData](#page-108-3) TransferFailed

[SWS\_UCM\_01272] VehicleCheck call not permitted

CONSTR\_00013] Confidential information protection

CONSTR\_00015] Trigger on kVehicleChecking state

<span id="page-156-0"></span>**E.3.2 Changed Specification Items in R21-11**

[\[SWS\\_UCM\\_00004\]](#page-69-1) Report software information [SWS\_UCM\_00009] [UCM](#page-9-2) exposing its identifier

[\[SWS\\_UCM\\_00020\]](#page-58-3) Finishing the packages activation

[\[SWS\\_UCM\\_00080\]](#page-60-2) Idle state of Package Management

[\[SWS\\_UCM\\_00081\]](#page-60-3) Processing state of Package Management

processing operation

[\[SWS\\_UCM\\_00084\]](#page-61-2) Entering the kActivating state of Package Management

[\[SWS\\_UCM\\_00017\]](#page-47-0) Sequential [Software Package](#page-10-0) Processing

**Number Heading**

[\[SWS\\_UCM\\_00030\]](#page-70-3) Report changes

[\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00044\]](#page-98-2) [\[SWS\\_UCM\\_00078\]](#page-97-2)

[\[SWS\\_UCM\\_00083\]](#page-60-4)

[SWS\_UCM\_01273] CancelCampaign CancelFailed error

[SWS\_UCM\_01019] [UCM Master](#page-9-7) initialization

[SWS\_UCM\_01018] TransferVehiclePackage BusyWithCampaign

[SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle

[SWS\_UCM\_01274] CancelCampaign OperationNotPermitted error

[\[SWS\\_UCM\\_00288\]](#page-118-5)

[SWS\_UCM\_01136] [SWS\_UCM\_01137] [SWS\_UCM\_01138]

[\[SWS\\_UCM\\_-](#page-29-1) [CONSTR\\_00012\]](#page-29-1) [SWS\_UCM\_-

[\[SWS\\_UCM\\_-](#page-31-1) [CONSTR\\_00014\]](#page-31-1)

[SWS\_UCM\_-

Management

4

[\[SWS\\_UCM\\_00103\]](#page-70-4) Update to older [Software Cluster](#page-10-1) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-60-6) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-64-1) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-65-3) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-112-2) call

Entering the Ready state of Package Management after a missing

Reinstallation of older [Software Cluster](#page-10-1) version than previously

5

158 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00085\]](#page-63-1) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-63-0) Entering the [kRollingBack](#page-98-12) state after a Rollback call

**Number Heading**

[\[SWS\\_UCM\\_00107\]](#page-52-1) Activated state

[\[SWS\\_UCM\\_00115\]](#page-68-4) History

[\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00133\]](#page-100-2) [\[SWS\\_UCM\\_00134\]](#page-100-3) [\[SWS\\_UCM\\_00136\]](#page-119-0)

[\[SWS\\_UCM\\_00152\]](#page-61-3)

[\[SWS\\_UCM\\_00176\]](#page-93-3) [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183]

[SWS\_UCM\_00186]

[\[SWS\\_UCM\\_00190\]](#page-71-4)

[\[SWS\\_UCM\\_00092\]](#page-42-1) Software Package integrity

[\[SWS\\_UCM\\_00104\]](#page-48-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-30-1) [Software Cluster](#page-10-1) and version error

dependency

[\[SWS\\_UCM\\_00163\]](#page-65-4) Action in Cleaning-up state

[\[SWS\\_UCM\\_00164\]](#page-65-5) Cleaning up of Software Packages [\[SWS\\_UCM\\_00166\]](#page-43-5) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-43-4) Cancelling streamed packages

removed

[\[SWS\\_UCM\\_00168\]](#page-43-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-44-4) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00185\]](#page-70-1) Provide [SoftwareCluster](#page-133-0) general information

[\[SWS\\_UCM\\_00146\]](#page-65-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00147\]](#page-66-1) Return to the Idle state from Cleaning-up state [\[SWS\\_UCM\\_00149\]](#page-60-5) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-61-4) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-62-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00110\]](#page-55-3) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-64-0) Entering the [kRollingBack](#page-98-12) state

[\[SWS\\_UCM\\_00127\]](#page-65-1) Finishing update sequence

Management

4

[\[SWS\\_UCM\\_00192\]](#page-23-3) [Software Cluster](#page-10-1) life-cycle state transition from [kAdded](#page-96-4) to [kPresent](#page-96-5)

[Software Cluster](#page-10-1) life-cycle state transition from [kUpdating](#page-96-6) to

[Software Cluster](#page-10-1) life-cycle state transition from [kRemoved](#page-96-7) to [kPresent](#page-96-5) in case of [RevertProcessedSwPackages](#page-112-2) call

End of [Software Cluster](#page-10-1) life-cycle state from state [kAdded](#page-96-4) in case of

[\[SWS\\_UCM\\_00191\]](#page-23-2) [Software Cluster](#page-10-1) life-cycle state [kAdded](#page-96-4)

[\[SWS\\_UCM\\_00195\]](#page-23-4) [Software Cluster](#page-10-1) life-cycle state [kUpdating](#page-96-6) [\[SWS\\_UCM\\_00196\]](#page-24-2) [Software Cluster](#page-10-1) life-cycle state [kRemoved](#page-96-7)

[RevertProcessedSwPackages](#page-112-2) call [\[SWS\\_UCM\\_00198\]](#page-25-1) End of [Software Cluster](#page-10-1) life-cycle state from state [kRemoved](#page-96-7)

[SWS\_UCM\_00210] Transferring of software packages on kProcessing state

[\[SWS\\_UCM\\_00237\]](#page-50-3) [RevertProcessedSwPackages](#page-112-2) OperationNotPermitted

[\[SWS\\_UCM\\_00260\]](#page-62-0) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[SWS\_UCM\_01003] [UCM Master](#page-9-7) checks states of [UCM](#page-9-2) subordinates [SWS\_UCM\_01011] TransferVehiclePackage InsufficientMemory

[\[SWS\\_UCM\\_00261\]](#page-62-2) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

5

159 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[kPresent](#page-96-5)

[SWS\_UCM\_00209] [TransferData](#page-108-3) PackageInconsistent

[\[SWS\\_UCM\\_00214\]](#page-43-2) [DeleteTransfer](#page-110-1) InvalidTransferId

[\[SWS\\_UCM\\_00239\]](#page-57-2) [Rollback](#page-113-3) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-58-2) [Finish](#page-114-2) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-54-3) [Activate](#page-113-2) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-55-1) [Activate](#page-113-2) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-39-2) Too big block size received by UCM

[\[SWS\\_UCM\\_00213\]](#page-42-2) [TransferExit](#page-109-1) InvalidPackageManifest

[\[SWS\\_UCM\\_00215\]](#page-43-3) [DeleteTransfer](#page-110-1) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-51-4) GetSwProcessProgress InvalidTransferId

[\[SWS\\_UCM\\_00200\]](#page-44-3) Failing authentication

**Number Heading**

[\[SWS\\_UCM\\_00193\]](#page-24-0)

[\[SWS\\_UCM\\_00194\]](#page-24-1)

[\[SWS\\_UCM\\_00197\]](#page-24-3)

[SWS\_UCM\_00251] [SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255]

[\[SWS\\_UCM\\_00257\]](#page-33-2) Update session

[\[SWS\\_UCM\\_00258\]](#page-33-3) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-58-4) Ending the update session

[\[SWS\\_UCM\\_00262\]](#page-83-3) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-62-3) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-64-2) Update verification rejected

Management

4

[SWS\_UCM\_01103] Inform [Backend](#page-9-19) of needed [Software Packages](#page-10-0) for an update

**Number Heading**

[SWS\_UCM\_01114]

[SWS\_UCM\_01015] Invalid Vehicle Package manifest

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01209] Trigger on kProcessing state [SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01215] Trigger on kCancelling state [SWS\_UCM\_01216] Final action on kCancelling state [SWS\_UCM\_01217] Monitoring of UCM subordinates

[SWS\_UCM\_01109] [UCM Master](#page-9-7) provides a safety interface

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

kProcessing state [SWS\_UCM\_01229] SafetyConditions while processing stream

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring state [SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state to kIdle state

kSoftwarePackage\_Transferring state [SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state to kIdle state

[SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to

[SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state to

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state [SWS\_UCM\_01236] Transition from kProcessing state to kCancelling state [SWS\_UCM\_01239] Transition from kActivating state to kCancelling state

[SWS\_UCM\_01242] Transition from kVehicleChecking state to kIdle state

UCM confidential information handling

5

160 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01243] Transition from kCancelling state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01247] Method to read History Report

[SWS\_UCM\_01265] TransferState field

[\[SWS\\_UCM\\_-](#page-139-1) [CONSTR\\_00002\]](#page-139-1)

[SWS\_UCM\_01270] New campaign disabling

[SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state [SWS\_UCM\_01241] Transition from kVehicleChecking state to kCancelling state

[SWS\_UCM\_01207] Trigger on kSoftwarePackage\_Transferring state

[SWS\_UCM\_01016] Invalid Package Manifest

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01204] Initial state

Management

4

**Table E.8: Changed Specification Items in R21-11**

CONSTR\_00004] Unsupported safety by Vehicle driver interface

CONSTR\_00007] Unsupported safety conditions by Vehicle State Manager

CONSTR\_00006] Exclusive use of Vehicle State Manager

CONSTR\_00008] Switching vehicle into update mode

CONSTR\_00009] Safety condition change

<span id="page-160-0"></span>**E.3.3 Deleted Specification Items in R21-11**

[SWS\_UCM\_00201] Delta Package dependency error [SWS\_UCM\_00211] [TransferData](#page-108-3) TransferInterrupted

[SWS\_UCM\_00233] [Cancel](#page-112-3) Operation CancelFailed [SWS\_UCM\_00250] [TransferData](#page-108-3) AuthenticationFailed

[Master](#page-9-7)

[Master](#page-9-7)

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[SWS\_UCM\_01304] Confidential information protection

[SWS\_UCM\_01245] Cancellation during activation shall be possible

[SWS\_UCM\_00230] [ProcessSwPackage](#page-111-1) AuthenticationFailed

[SWS\_UCM\_01001] [UCM Master](#page-9-7) processes [Vehicle Package](#page-10-3)

[SWS\_UCM\_01004] Only one [UCM Master](#page-9-7) shall be active per network domain [SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-10-3) to [UCM Master](#page-9-7) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-10-0) to [UCM Master](#page-9-7)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-10-3) transferred to [UCM Master](#page-9-7) [SWS\_UCM\_01012] TransferVehiclePackage InsufficientComputationPower [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-10-1) in [Backend](#page-9-19)

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-10-3) or [Software Package](#page-10-0) to [UCM](#page-9-7)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-10-3) or [Software Package](#page-10-0) to [UCM](#page-9-7)

5

161 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00093] Transfer sequence

[SWS\_UCM\_00232] [ProcessSwPackage](#page-111-1)

**Number Heading**

CONSTR\_00005] Safety state change

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

Management

4

**Table E.9: Deleted Specification Items in R21-11**

<span id="page-161-3"></span>**E.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R22-11.**

**Number Heading**

<span id="page-161-0"></span>**E.3.4 Added Constraints in R21-11**

<span id="page-161-1"></span>**E.3.5 Changed Constraints in R21-11**

<span id="page-161-2"></span>**E.3.6 Deleted Constraints in R21-11**

<span id="page-161-4"></span>**E.4.1 Added Specification Items in R22-11**

[\[SWS\\_UCM\\_00292\]](#page-69-4) History elements ordering [\[SWS\\_UCM\\_00293\]](#page-52-3) VerifyUpdate method

[\[SWS\\_UCM\\_00294\]](#page-40-1) Unsupported package format for UCM

[SWS\_UCM\_00298] Retry Strategy for UpdateSessionRejected

[\[SWS\\_UCM\\_00302\]](#page-56-2) Rollback failing is triggering production error

[\[SWS\\_UCM\\_00301\]](#page-64-4) Retry ro Rollback again when UCM is in kRollingBackFailed state

5

162 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_00297] Retry Strategy for ServiceBusy

[\[SWS\\_UCM\\_00299\]](#page-55-4) Verify rolled back Software Clusters [\[SWS\\_UCM\\_00300\]](#page-64-3) Software Cluster failing to rollback

**Number Heading**

[SWS\_UCM\_00290] [SWS\_UCM\_00291]

[SWS\_UCM\_00296]

CONSTR\_00010] UCM Client update sequence

[SWS\_UCM\_-

none

none

none

Management

4

[SWS\_UCM\_01308] Check Vehicle Package version compatibility against UCM Master version

**Table E.10: Added Specification Items in R22-11**

**Number Heading**

**Number Heading**

[SWS\_UCM\_-

[SWS\_UCM\_-

[\[SWS\\_UCM\\_00303\]](#page-69-5) failing to record history

[SWS\_UCM\_01020] Retry Strategy for BlockInconsistent [SWS\_UCM\_01275] Safety conditions during activation

[SWS\_UCM\_01307] [Vehicle Package](#page-10-3) format not supported

CONSTR\_00016] OTA Client use of RequestedPackage field

<span id="page-162-0"></span>**E.4.2 Changed Specification Items in R22-11**

[\[SWS\\_UCM\\_00001\]](#page-44-1) Starting the package processing [\[SWS\\_UCM\\_00003\]](#page-45-2) Cancelling the package processing

[\[SWS\\_UCM\\_00004\]](#page-69-1) Report software information

[\[SWS\\_UCM\\_00008\]](#page-36-0) Executing the data transfer [\[SWS\\_UCM\\_00018\]](#page-45-3) Providing Progress Information [\[SWS\\_UCM\\_00022\]](#page-53-2) Activation of [Software Clusters](#page-10-1) [\[SWS\\_UCM\\_00025\]](#page-52-2) Activation of [SoftwareCluster](#page-133-0)s

[\[SWS\\_UCM\\_00027\]](#page-52-0) Delta Package version applicability

[\[SWS\\_UCM\\_00069\]](#page-37-1) Report information on [Software Packages](#page-10-0)

5

163 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00026\]](#page-54-1) Dependency Check

[\[SWS\\_UCM\\_00030\]](#page-70-3) Report changes

[\[SWS\\_UCM\\_00031\]](#page-91-5) [\[SWS\\_UCM\\_00032\]](#page-94-3) [\[SWS\\_UCM\\_00038\]](#page-95-8) [\[SWS\\_UCM\\_00039\]](#page-95-2) [\[SWS\\_UCM\\_00040\]](#page-96-2) [\[SWS\\_UCM\\_00044\]](#page-98-2)

[\[SWS\\_UCM\\_00071\]](#page-92-2) [\[SWS\\_UCM\\_00073\]](#page-105-2) [\[SWS\\_UCM\\_00077\]](#page-96-3) [\[SWS\\_UCM\\_00078\]](#page-97-2) [\[SWS\\_UCM\\_00079\]](#page-97-3)

CONSTR\_00017] Interaction of [UCM Master](#page-9-7) with Vehicle Driver

[\[SWS\\_UCM\\_00005\]](#page-55-2) Rollback to the software prior to Finish the update process

Management

4

Update to older [Software Cluster](#page-10-1) version than currently present and

[\[SWS\\_UCM\\_00085\]](#page-63-1) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00087\]](#page-41-1) Insufficient amount of data transferred

[\[SWS\\_UCM\\_00099\]](#page-33-1) Update of [Adaptive Application](#page-9-3)

[\[SWS\\_UCM\\_00104\]](#page-48-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00111\]](#page-64-0) Entering the kRollingBack state [SWS\_UCM\_00120] Runtime dependencies check

[\[SWS\\_UCM\\_00160\]](#page-69-2) Processing results records

[\[SWS\\_UCM\\_00167\]](#page-43-4) Cancelling streamed packages

[\[SWS\\_UCM\\_00098\]](#page-40-0) [Software Package](#page-10-0) Authentication failure

than previously removed

[\[SWS\\_UCM\\_00137\]](#page-45-0) Processing several update [Software Packages](#page-10-0)

[\[SWS\\_UCM\\_00154\]](#page-62-1) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00184\]](#page-31-2) Persistent data clean-up after Software Cluster removal

5

164 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00185\]](#page-70-1) Provide [SoftwareCluster](#page-133-0) general information

[\[SWS\\_UCM\\_00151\]](#page-60-6) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-64-1) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00161\]](#page-47-1) Check Software Package version compatibility against [UCM](#page-9-2) version

[\[SWS\\_UCM\\_00092\]](#page-42-1) Software Package integrity

**Number Heading**

[\[SWS\\_UCM\\_00107\]](#page-52-1) Activated state

[\[SWS\\_UCM\\_00103\]](#page-70-4)

[\[SWS\\_UCM\\_00131\]](#page-105-3) [\[SWS\\_UCM\\_00132\]](#page-99-2) [\[SWS\\_UCM\\_00133\]](#page-100-2) [\[SWS\\_UCM\\_00134\]](#page-100-3) [\[SWS\\_UCM\\_00135\]](#page-101-3) [\[SWS\\_UCM\\_00136\]](#page-119-0)

[\[SWS\\_UCM\\_00173\]](#page-90-3) [\[SWS\\_UCM\\_00175\]](#page-93-2) [\[SWS\\_UCM\\_00176\]](#page-93-3) [SWS\_UCM\_00177] [SWS\_UCM\_00178] [SWS\_UCM\_00179] [SWS\_UCM\_00180] [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183]

[SWS\_UCM\_00186] [SWS\_UCM\_00187] Management

4

[Software Cluster](#page-10-1) life-cycle state transition from [kUpdating](#page-96-6) to

Persistent data clean-up after Software Cluster update that removes a

5

165 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00200\]](#page-44-3) Failing authentication

[\[SWS\\_UCM\\_00202\]](#page-71-3) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-39-6) [TransferData](#page-108-3) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-39-4) [TransferData](#page-108-3) IncorrectBlock [\[SWS\\_UCM\\_00205\]](#page-39-5) [TransferData](#page-108-3) IncorrectSize

[kPresent](#page-96-5)

[\[SWS\\_UCM\\_00206\]](#page-39-1) [TransferData](#page-108-3) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-39-0) [TransferData](#page-108-3) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-38-3) [TransferData](#page-108-3) OperationNotPermitted [\[SWS\\_UCM\\_00219\]](#page-47-2) [ProcessSwPackage](#page-111-1) OperationNotPermitted [\[SWS\\_UCM\\_00231\]](#page-48-0) [ProcessSwPackage](#page-111-1) IncompatibleDelta

[\[SWS\\_UCM\\_00242\]](#page-55-1) [Activate](#page-113-2) PrepareUpdateFailed

[\[SWS\\_UCM\\_00245\]](#page-28-2) Software Cluster category

[\[SWS\\_UCM\\_00257\]](#page-33-2) Update session

[\[SWS\\_UCM\\_00258\]](#page-33-3) Update session rejected [\[SWS\\_UCM\\_00262\]](#page-83-3) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-62-3) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-64-2) Update verification rejected

[\[SWS\\_UCM\\_00270\]](#page-68-3) UCM internal state persistency

process

[\[SWS\\_UCM\\_00280\]](#page-55-5) [Activate](#page-113-2) VerificationFailed

[\[SWS\\_UCM\\_00275\]](#page-38-2) [TransferData](#page-108-3) error handling order [\[SWS\\_UCM\\_00276\]](#page-41-2) [TransferExit](#page-109-1) error handling order [\[SWS\\_UCM\\_00277\]](#page-46-2) [ProcessSwPackage](#page-111-1) error handling order

[\[SWS\\_UCM\\_00272\]](#page-35-2) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-71-5) [UCM](#page-9-2) initialization

[\[SWS\\_UCM\\_00265\]](#page-61-1) state transition due to [ProcessSwPackage](#page-111-1) error [\[SWS\\_UCM\\_00266\]](#page-60-1) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00195\]](#page-23-4) [Software Cluster](#page-10-1) life-cycle state [kUpdating](#page-96-6)

[\[SWS\\_UCM\\_00193\]](#page-24-0)

[SWS\_UCM\_00251] [SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255] [SWS\_UCM\_00256]

[SWS\_UCM\_00268] [SWS\_UCM\_00269]

[\[SWS\\_UCM\\_00273\]](#page-31-3)

Management

4

[\[SWS\\_UCM\\_00285\]](#page-48-5) Removing or updating a [Software Cluster](#page-10-1) not existing in the [Machine](#page-9-5)

[kPresent](#page-96-5) in case of [Finish](#page-114-2) call

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-10-1) in vehicle

[SWS\_UCM\_01018] TransferVehiclePackage BusyWithCampaign

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-9-7) with Vehicle Driver [SWS\_UCM\_01109] [UCM Master](#page-9-7) provides a safety interface

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval [SWS\_UCM\_01119] Report information of [Software Packages](#page-10-0)

[SWS\_UCM\_01120] Provide [Software Packages](#page-10-0) general information [SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle

[Software Cluster](#page-10-1) life-cycle state transition from [kRemoved](#page-96-7) to

End of [Software Cluster](#page-10-1) life-cycle state from state [kAdded](#page-96-4) in case of

**Number Heading**

[\[SWS\\_UCM\\_00286\]](#page-24-4)

[\[SWS\\_UCM\\_00287\]](#page-25-3)

[\[SWS\\_UCM\\_00288\]](#page-118-5)

[SWS\_UCM\_01114]

[SWS\_UCM\_01136] [SWS\_UCM\_01137] [SWS\_UCM\_01138] [SWS\_UCM\_01177] [SWS\_UCM\_01178]

[\[SWS\\_UCM\\_00281\]](#page-54-4) [Activate](#page-113-2) error handling order [\[SWS\\_UCM\\_00282\]](#page-56-1) [Rollback](#page-113-3) error handling order

[Finish](#page-114-2) call

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01215] Trigger on kCancelling state [SWS\_UCM\_01216] Final action on kCancelling state

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

kTransferring states

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring and

kTransferring state to kCancelling state

5

166 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

kTransferring state to kProcessing state and kUpdating state

[SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state and

[SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state and kTransferring state to kCancelling state

[SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state and

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01017] RequestedPackage field

Management

4

[SWS\_UCM\_01236] Transition from kProcessing state and kUpdating state to kCancelling

[SWS\_UCM\_01239] Transition from kActivating state and kUpdating state to kCancelling

[SWS\_UCM\_01242] Transition from kVehicleChecking state and kUpdating state to kIdle

[SWS\_UCM\_01241] Transition from kVehicleChecking state and kUpdating state to

**Number Heading**

state

state

state

[SWS\_UCM\_01248] Content of History Report

[SWS\_UCM\_01271] New campaign enabling

[SWS\_UCM\_01305] [Vehicle Package](#page-10-3) format

CONSTR\_00005] Safety state change

CONSTR\_00009] Safety condition change

CONSTR\_00013] Confidential information protection

CONSTR\_00015] Trigger on kVehicleChecking state

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_01272] VehicleCheck call not permitted [SWS\_UCM\_01301] [Vehicle Package](#page-10-3) authentication

kCancelling state

[SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01266] Subordinate Not Available On The Network [SWS\_UCM\_01267] Vehicle State Manager Communication Error [SWS\_UCM\_01268] Vehicle Driver Interface Communication Error

[SWS\_UCM\_01306] TransferExit Invalid package manifest

CONSTR\_00006] Exclusive use of Vehicle State Manager

CONSTR\_00004] Unsupported safety by Vehicle driver interface

CONSTR\_00007] Unsupported safety conditions by Vehicle State Manager

**Table E.11: Changed Specification Items in R22-11**

167 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01243] Transition from kCancelling state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible Management

<span id="page-167-0"></span>**E.4.3 Deleted Specification Items in R22-11**

[SWS\_UCM\_00009] [UCM](#page-9-2) exposing its identifier

[SWS\_UCM\_00086] Unsupported method calls

[SWS\_UCM\_00238] [Rollback](#page-113-3) NotAbleToRollback

<span id="page-167-1"></span>**E.4.4 Added Constraints in R22-11**

<span id="page-167-2"></span>**E.4.5 Changed Constraints in R22-11**

<span id="page-167-3"></span>**E.4.6 Deleted Constraints in R22-11**

<span id="page-167-5"></span>**E.5.1 Added Specification Items in R23-11**

[\[SWS\\_UCM\\_00306\]](#page-32-2) Persistent data uri change at update

**Number Heading**

[SWS\_UCM\_01110] [UCM Master](#page-9-7) SafetyState method

[SWS\_UCM\_00028] [Software Package](#page-10-0) Authentication

[SWS\_UCM\_00209] [TransferData](#page-108-3) PackageInconsistent

[SWS\_UCM\_01107] [UCM Master](#page-9-7) provides progress information to Vehicle Driver

**Table E.12: Deleted Specification Items in R22-11**

<span id="page-167-4"></span>**E.5 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R23-11.**

[\[SWS\\_UCM\\_00305\]](#page-32-1) Persistent data uri at [Software Cluster](#page-10-1) installation

[\[SWS\\_UCM\\_00311\]](#page-70-2) Provide [SoftwareCluster](#page-133-0) general information

[\[SWS\\_UCM\\_00309\]](#page-90-2) Definition of ImplementationDataType UCMIdentifierAndVersionType

5

168 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00174]

none

none

none

Management

4

[\[SWS\\_UCM\\_00315\]](#page-104-2) Definition of ImplementationDataType DependencyCompareConditionType

[\[SWS\\_UCM\\_00326\]](#page-82-2) Diagnostic Event: Activation not possible because of missing dependencies

**Table E.13: Added Specification Items in R23-11**

[\[SWS\\_UCM\\_00312\]](#page-101-2) Definition of ImplementationDataType SwClusterManifestInfoType [\[SWS\\_UCM\\_00313\]](#page-102-2) Definition of ImplementationDataType DependencyVectorType

[\[SWS\\_UCM\\_00316\]](#page-104-3) Definition of ImplementationDataType DependencyOperatorType [\[SWS\\_UCM\\_00317\]](#page-103-2) Definition of ImplementationDataType LogicalOperationType [\[SWS\\_UCM\\_00318\]](#page-103-3) Definition of ImplementationDataType DependencyRoleType

[\[SWS\\_UCM\\_00314\]](#page-102-3) Definition of ImplementationDataType DependencyType

**Number Heading**

[\[SWS\\_UCM\\_00319\]](#page-30-2) Semantic versionning

[\[SWS\\_UCM\\_00320\]](#page-81-3) Diagnostic Event: History recording failed

[\[SWS\\_UCM\\_00325\]](#page-81-5) Diagnostic Event: Campaign cancelling failed

[\[SWS\\_UCM\\_00329\]](#page-32-3) Activate [kPersistencyAllocationFailed](#page-119-3)

[\[SWS\\_UCM\\_00323\]](#page-81-4) Diagnostic Event: RollBack failed

<span id="page-168-0"></span>**E.5.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_UCM\\_00026\]](#page-54-1) Dependency Check

[\[SWS\\_UCM\\_00321\]](#page-83-4) Diagnostic Event: Update session with SM rejected [\[SWS\\_UCM\\_00322\]](#page-83-5) Diagnostic Event: PrepareUpdate call to SM failed

[\[SWS\\_UCM\\_00324\]](#page-84-2) Diagnostic Event: Verification with SM at activation failed

[\[SWS\\_UCM\\_00327\]](#page-82-3) Diagnostic Event: Installing old software is not allowed

[\[SWS\\_UCM\\_00038\]](#page-95-8) Definition of ImplementationDataType SwPackageStateType [\[SWS\\_UCM\\_00039\]](#page-95-2) Definition of ImplementationDataType SwPackageInfoType [\[SWS\\_UCM\\_00077\]](#page-96-3) Definition of ImplementationDataType SwClusterStateType [\[SWS\\_UCM\\_00078\]](#page-97-2) Definition of ImplementationDataType SwClusterInfoType

[\[SWS\\_UCM\\_00131\]](#page-105-3) Definition of ServiceInterface PackageManagement [\[SWS\\_UCM\\_00132\]](#page-99-2) Definition of ImplementationDataType ActionType [\[SWS\\_UCM\\_00133\]](#page-100-2) Definition of ImplementationDataType ResultType [\[SWS\\_UCM\\_00134\]](#page-100-3) Definition of ImplementationDataType HistoryType

[\[SWS\\_UCM\\_00135\]](#page-101-3) Definition of ImplementationDataType HistoryVectorType

[\[SWS\\_UCM\\_00184\]](#page-31-2) Persistent data clean-up after Software Cluster removal

[\[SWS\\_UCM\\_00136\]](#page-119-0) Definition of Application Error Domain of functional cluster UCM [\[SWS\\_UCM\\_00161\]](#page-47-1) Check Software Package version compatibility against [UCM](#page-9-2) version [\[SWS\\_UCM\\_00175\]](#page-93-2) Definition of ImplementationDataType StrongRevisionLabelString

5

169 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

4

**Table E.14: Changed Specification Items in R23-11**

Persistent data clean-up after Software Cluster update that removes a

[\[SWS\\_UCM\\_00185\]](#page-70-1) Provide [SoftwareCluster](#page-133-0) general information

[\[SWS\\_UCM\\_00266\]](#page-60-1) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00279\]](#page-50-4) [RevertProcessedSwPackages](#page-112-2) error handling order

[SWS\_UCM\_00210] Transferring of software packages on kProcessing state

5

170 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00271\]](#page-69-3) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00278\]](#page-49-1) [Cancel](#page-112-3) error handling order

[\[SWS\\_UCM\\_00281\]](#page-54-4) [Activate](#page-113-2) error handling order

[\[SWS\\_UCM\\_00292\]](#page-69-4) History elements ordering

<span id="page-169-0"></span>**E.5.3 Deleted Specification Items in R23-11**

[SWS\_UCM\_00120] Runtime dependencies check

**Number Heading**

[SWS\_UCM\_00177] [SWS\_UCM\_00178] [SWS\_UCM\_00179] [SWS\_UCM\_00180] [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183] [SWS\_UCM\_00186] [SWS\_UCM\_00187]

[SWS\_UCM\_00251] [SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255]

[\[SWS\\_UCM\\_00274\]](#page-71-5) [UCM](#page-9-2) initialization

[\[SWS\\_UCM\\_00236\]](#page-51-3) [RevertProcessedSwPackages](#page-112-2) NotAbleToRevertPackages

[\[SWS\\_UCM\\_00203\]](#page-39-6) [TransferData](#page-108-3) InvalidTransferId

[\[SWS\\_UCM\\_00245\]](#page-28-2) Software Cluster category [\[SWS\\_UCM\\_00262\]](#page-83-3) Update preparation rejected [\[SWS\\_UCM\\_00264\]](#page-64-2) Update verification rejected

**Number Heading**

[\[SWS\\_UCM\\_00273\]](#page-31-3)

Management

4

**Number Heading**

[SWS\_UCM\_00297] Retry Strategy for ServiceBusy

[SWS\_UCM\_01014] Packages transferring sequence [SWS\_UCM\_01015] Invalid Vehicle Package manifest

[SWS\_UCM\_01016] Invalid Package Manifest [SWS\_UCM\_01017] RequestedPackage field

[SWS\_UCM\_01019] [UCM Master](#page-9-7) initialization

[SWS\_UCM\_01020] Retry Strategy for BlockInconsistent

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01126] Root description file ([RDF](#page-9-22)) [SWS\_UCM\_01127] Module Description File ([MDF](#page-9-23)) [SWS\_UCM\_01128] Symbolic names and IDs

[SWS\_UCM\_01130] ComPrimitives in RawMode [SWS\_UCM\_01131] PDUIoCtl(PDU\_IOCTL\_RESET)

[SWS\_UCM\_00298] Retry Strategy for UpdateSessionRejected

[SWS\_UCM\_01003] [UCM Master](#page-9-7) checks states of [UCM](#page-9-2) subordinates [SWS\_UCM\_01005] [UCM Master](#page-9-7) is discovering [UCM](#page-9-2)s in vehicle

[SWS\_UCM\_01011] TransferVehiclePackage InsufficientMemory

[SWS\_UCM\_01018] TransferVehiclePackage BusyWithCampaign

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-9-7) with Vehicle Driver [SWS\_UCM\_01109] [UCM Master](#page-9-7) provides a safety interface

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval [SWS\_UCM\_01119] Report information of [Software Packages](#page-10-0)

[SWS\_UCM\_01120] Provide [Software Packages](#page-10-0) general information

[SWS\_UCM\_01124] Supported protocols by [D-PDU API](#page-9-20) implementation

[SWS\_UCM\_01129] SAE J2534-1 and RP 1210a compatibility

[SWS\_UCM\_01121] Adaptive Platform interface provided for Flashing Adapter [SWS\_UCM\_01122] Supported physical layers by [D-PDU API](#page-9-20) implementation [SWS\_UCM\_01123] Supported application layers by [D-PDU API](#page-9-20) implementation

[SWS\_UCM\_01125] Separation of [D-PDU API](#page-9-20)-Software with the [MVCI](#page-9-21) protocol module firmware

5

171 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-10-1) in vehicle [SWS\_UCM\_01103] Inform [Backend](#page-9-19) of needed [Software Packages](#page-10-0) for an update

[SWS\_UCM\_01013] Too big block size received by [UCM Master](#page-9-7)

[SWS\_UCM\_00256] [SWS\_UCM\_00268] [SWS\_UCM\_00269] [SWS\_UCM\_00290] [SWS\_UCM\_00291] [SWS\_UCM\_00296]

[SWS\_UCM\_01114]

Management

4

PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(

PDU\_IOCTL\_STOP\_MSG\_FILTER)

[SWS\_UCM\_01133] PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK) [SWS\_UCM\_01134] Not used [D-PDU API](#page-9-20) function return codes [SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle

[SWS\_UCM\_01201] Sequential orchestration of campaigns

[SWS\_UCM\_01205] [UCM Master](#page-9-7) internal state persistency

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

kTransferring states

[SWS\_UCM\_01229] SafetyConditions while processing stream

state

state

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring and

kTransferring state to kCancelling state

kSoftwarePackage\_Transferring state

[SWS\_UCM\_01236] Transition from kProcessing state and kUpdating state to kCancelling

[SWS\_UCM\_01239] Transition from kActivating state and kUpdating state to kCancelling

5

172 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

kTransferring state to kProcessing state and kUpdating state

[SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state and

[SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to

[SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state and kTransferring state to kCancelling state

[SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state and

[SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01209] Trigger on kProcessing state [SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01215] Trigger on kCancelling state [SWS\_UCM\_01216] Final action on kCancelling state [SWS\_UCM\_01217] Monitoring of UCM subordinates

[SWS\_UCM\_01207] Trigger on kSoftwarePackage\_Transferring state

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01204] Initial state

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(

**Number Heading**

[SWS\_UCM\_01132]

[SWS\_UCM\_01136] [SWS\_UCM\_01137] [SWS\_UCM\_01138] [SWS\_UCM\_01177] [SWS\_UCM\_01178] Management

4

[SWS\_UCM\_01242] Transition from kVehicleChecking state and kUpdating state to kIdle

[SWS\_UCM\_01241] Transition from kVehicleChecking state and kUpdating state to

kCancelling state

[SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01266] Subordinate Not Available On The Network [SWS\_UCM\_01267] Vehicle State Manager Communication Error [SWS\_UCM\_01268] Vehicle Driver Interface Communication Error

[SWS\_UCM\_01243] Transition from kCancelling state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

state

[SWS\_UCM\_01247] Method to read History Report [SWS\_UCM\_01248] Content of History Report

[SWS\_UCM\_01269] Campaign cancellation history

[SWS\_UCM\_01272] VehicleCheck call not permitted

[SWS\_UCM\_01275] Safety conditions during activation [SWS\_UCM\_01301] [Vehicle Package](#page-10-3) authentication

[SWS\_UCM\_01305] [Vehicle Package](#page-10-3) format

<span id="page-172-0"></span>**E.5.4 Added Constraints in R23-11**

<span id="page-172-1"></span>**E.5.5 Changed Constraints in R23-11**

none

none

[SWS\_UCM\_01273] CancelCampaign CancelFailed error

[SWS\_UCM\_01302] [Vehicle Package](#page-10-3) authentication failure [SWS\_UCM\_01303] Dependencies between [Software Packages](#page-10-0)

[SWS\_UCM\_01306] TransferExit Invalid package manifest [SWS\_UCM\_01307] [Vehicle Package](#page-10-3) format not supported

[SWS\_UCM\_01274] CancelCampaign OperationNotPermitted error

[SWS\_UCM\_01308] Check Vehicle Package version compatibility against UCM Master version **Table E.15: Deleted Specification Items in R23-11**

173 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01270] New campaign disabling [SWS\_UCM\_01271] New campaign enabling

[SWS\_UCM\_01265] TransferState field

**Number Heading**

Management

<span id="page-173-0"></span>**E.5.6 Deleted Constraints in R23-11**

Safety state change

Exclusive use of Vehicle Driver Interface

Exclusive use of Vehicle State Manager

Switching vehicle into update mode

Flashing Adapter provided interface

Confidential information protection

Trigger on kVehicleChecking state

OTA Client use of RequestedPackage field

Interaction of [UCM Master](#page-9-7) with Vehicle Driver

**Table E.16: Deleted Constraints in R23-11**

174 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Safety condition change

Unsupported safety conditions by Vehicle State Manager

Unsupported safety by Vehicle driver interface

**Number Heading**

[SWS\_UCM\_- CONSTR\_- 00003]

[SWS\_UCM\_- CONSTR\_- 00004]

[SWS\_UCM\_- CONSTR\_- 00005]

[SWS\_UCM\_- CONSTR\_- 00006]

[SWS\_UCM\_- CONSTR\_- 00007]

[SWS\_UCM\_- CONSTR\_- 00008]

[SWS\_UCM\_- CONSTR\_- 00009]

[SWS\_UCM\_- CONSTR\_- 00011]

[SWS\_UCM\_- CONSTR\_- 00013]

[SWS\_UCM\_- CONSTR\_- 00015]

[SWS\_UCM\_- CONSTR\_- 00016]

[SWS\_UCM\_- CONSTR\_- 00017]

Management

<span id="page-174-0"></span>**E.6 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00330\]](#page-37-2) [GetSwPackages](#page-116-2) method at [Software Packages](#page-10-0) [kTransferring](#page-92-6) state

[\[SWS\\_UCM\\_00333\]](#page-75-1) [Software Package](#page-10-0) transfer - Log failure of [Software Package](#page-10-0) transfer

[\[SWS\\_UCM\\_00340\]](#page-76-2) [Software Cluster](#page-10-1) rollback - Log rollback of [Software Cluster](#page-10-1)

[\[SWS\\_UCM\\_00344\]](#page-107-0) Definition of Method PackageManagement.RegisterSoftwarePackage

[\[SWS\\_UCM\\_00350\]](#page-112-1) Definition of Method PackageManagement.RevertProcessedSwPackages

[\[SWS\\_UCM\\_00356\]](#page-115-1) Definition of Method PackageManagement.GetSwClusterChangeInfo

5

175 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00357\]](#page-115-0) Definition of Method PackageManagement.GetSwClusterInfo

[\[SWS\\_UCM\\_00341\]](#page-94-2) Definition of ImplementationDataType ProgressInformationType

[\[SWS\\_UCM\\_00343\]](#page-106-0) Definition of Method PackageManagement.GetId

[\[SWS\\_UCM\\_00351\]](#page-112-0) Definition of Method PackageManagement.Cancel [\[SWS\\_UCM\\_00352\]](#page-113-1) Definition of Method PackageManagement.Activate [\[SWS\\_UCM\\_00353\]](#page-113-0) Definition of Method PackageManagement.Rollback [\[SWS\\_UCM\\_00354\]](#page-114-0) Definition of Method PackageManagement.Finish [\[SWS\\_UCM\\_00355\]](#page-114-1) Definition of Method PackageManagement.GetHistory

[\[SWS\\_UCM\\_00345\]](#page-107-1) Definition of Method PackageManagement.TransferStart [\[SWS\\_UCM\\_00346\]](#page-108-0) Definition of Method PackageManagement.TransferData [\[SWS\\_UCM\\_00347\]](#page-109-0) Definition of Method PackageManagement.TransferExit [\[SWS\\_UCM\\_00348\]](#page-110-0) Definition of Method PackageManagement.DeleteTransfer [\[SWS\\_UCM\\_00349\]](#page-111-0) Definition of Method PackageManagement.ProcessSwPackage

[Software Package](#page-10-0) transfer - Log successful [Software Package](#page-10-0)

[Software Package](#page-10-0) processing - Log successful [Software Package](#page-10-0)

[Software Package](#page-10-0) processing - Log failure of [Software Package](#page-10-0)

[Software Cluster](#page-10-1) activation - Log installation of new [Software](#page-10-1)

[Software Cluster](#page-10-1) activation - Log update of existing [Software](#page-10-1)

[Software Cluster](#page-10-1) activation - Log removal of existing [Software](#page-10-1)

[Software Cluster](#page-10-1) activation failure - Log failure of [Software Cluster](#page-10-1)

**according to AUTOSAR Release R24-11.**

[\[SWS\\_UCM\\_00331\]](#page-65-6) Delete Software Package at kCleaningUp

transfer

processing

processing

[Cluster](#page-10-1)

[Cluster](#page-10-1)

[Cluster](#page-10-1)

activation

[\[SWS\\_UCM\\_00342\]](#page-53-0) Update configuration only

<span id="page-174-1"></span>**E.6.1 Added Specification Items in R24-11**

**Number Heading**

[\[SWS\\_UCM\\_00332\]](#page-75-0)

[\[SWS\\_UCM\\_00334\]](#page-75-2)

[\[SWS\\_UCM\\_00335\]](#page-75-3)

[\[SWS\\_UCM\\_00336\]](#page-75-4)

[\[SWS\\_UCM\\_00337\]](#page-75-5)

[\[SWS\\_UCM\\_00338\]](#page-76-0)

[\[SWS\\_UCM\\_00339\]](#page-76-1)

Management

4

[\[SWS\\_UCM\\_00358\]](#page-116-0) Definition of Method PackageManagement.GetSwClusterManifestInfo

[\[SWS\\_UCM\\_00359\]](#page-116-1) Definition of Method PackageManagement.GetSwPackages [\[SWS\\_UCM\\_00360\]](#page-117-0) Definition of Method PackageManagement.GetProgress [\[SWS\\_UCM\\_00361\]](#page-106-1) Definition of Field PackageManagement.CurrentStatus

[\[SWS\\_UCM\\_00362\]](#page-91-3) Definition of ImplementationDataType SwPackageNameType

[\[SWS\\_UCM\\_00368\]](#page-56-3) UCM FAILED PREPAREROLLBACK is triggering production error [\[SWS\\_UCM\\_00369\]](#page-56-4) UCM REJECTED PREPAREROLLBACK is triggering production error

[\[SWS\\_UCM\\_00363\]](#page-54-2) Missing dependencies is triggering production error [\[SWS\\_UCM\\_00364\]](#page-49-3) Update session failure is triggering production error

[\[SWS\\_UCM\\_00370\]](#page-64-5) UCM FAILED Verification is triggering production error

[\[SWS\\_UCM\\_00371\]](#page-53-1) [UCM](#page-9-2) rollback after failed Machine restart [\[SWS\\_UCM\\_00372\]](#page-50-5) Cancel Failing is triggering production error

[\[SWS\\_UCM\\_00376\]](#page-76-3) LogMessage SoftwarePackageReceived [\[SWS\\_UCM\\_00377\]](#page-77-0) LogMessage SoftwarePackageTransferFailed [\[SWS\\_UCM\\_00378\]](#page-77-1) LogMessage SoftwarePackageProcessed

[\[SWS\\_UCM\\_00380\]](#page-78-1) LogMessage SoftwareClusterInstalled [\[SWS\\_UCM\\_00381\]](#page-79-0) LogMessage SoftwareClusterUpdated [\[SWS\\_UCM\\_00382\]](#page-79-1) LogMessage SoftwareClusterRemoved

[\[SWS\\_UCM\\_00385\]](#page-66-2) Suspend and resume support [\[SWS\\_UCM\\_00386\]](#page-66-3) Suspend and resume not support

[\[SWS\\_UCM\\_00389\]](#page-67-2) Error behaviour for resume

[\[SWS\\_UCM\\_00391\]](#page-44-2) Processing a Software Package

[\[SWS\\_UCM\\_00392\]](#page-45-1) Failed processing a Software Package

[\[SWS\\_UCM\\_00374\]](#page-85-3) Diagnostic Event: Update verification rejected

[\[SWS\\_UCM\\_00375\]](#page-84-3) Diagnostic Event: Update session with SM rejected

[\[SWS\\_UCM\\_00379\]](#page-78-0) LogMessage SoftwarePackageProcessingFailed

[\[SWS\\_UCM\\_00383\]](#page-79-2) LogMessage SoftwareClusterActivationFailed [\[SWS\\_UCM\\_00384\]](#page-80-2) LogMessage SoftwareClusterRolledback

[\[SWS\\_UCM\\_00387\]](#page-66-4) [Suspend](#page-117-4) the execution of potentially long running Update States [\[SWS\\_UCM\\_00388\]](#page-66-5) Resume the execution of potentially long running Update States

[\[SWS\\_UCM\\_00390\]](#page-67-3) Error behaviour of service interface during suspension

[\[SWS\\_UCM\\_00393\]](#page-92-3) Definition of ImplementationDataType TransferStateType [\[SWS\\_UCM\\_00394\]](#page-91-4) Definition of ImplementationDataType ProcessingStateType [\[SWS\\_UCM\\_00395\]](#page-99-11) Definition of ImplementationDataType RunningStateType [\[SWS\\_UCM\\_00396\]](#page-98-3) Definition of ImplementationDataType UpdateStateType

5

176 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00366\]](#page-85-4) Diagnostic Event: for UCM [\[SWS\\_UCM\\_00367\]](#page-85-5) Diagnostic Event: for UCM

[\[SWS\\_UCM\\_00373\]](#page-62-4) Update preparation rejected

**Number Heading**

Management

4

string in the context data is shorter than SecurityEventContextData

string in the context data is longer than SecurityEventContextData

[\[SWS\\_UCM\\_00397\]](#page-117-1) Definition of Method PackageManagement.Suspend [\[SWS\\_UCM\\_00398\]](#page-117-2) Definition of Method PackageManagement.Resume

Element.maxLength

Element.maxLength

[\[SWS\\_UCM\\_00404\]](#page-73-1) Security event context data definition: SEV\_SW\_UPDATE\_FAILED [\[SWS\\_UCM\\_00405\]](#page-74-4) Security event context data definition: SEV\_SW\_UPDATE\_SUCCESS

[\[SWS\\_UCM\\_00407\]](#page-72-4) Mapping of context data elements for SEV SW UPDATE FAILED [\[SWS\\_UCM\\_00408\]](#page-73-2) Mapping of context data elements for SEV SW UPDATE SUCCESS

**Table E.17: Added Specification Items in R24-11**

**Number Heading**

[\[SWS\\_UCM\\_00401\]](#page-74-2)

[\[SWS\\_UCM\\_00402\]](#page-74-3)

[\[SWS\\_UCM\\_00399\]](#page-72-2) SEV SW UPDATE FAILED [\[SWS\\_UCM\\_00400\]](#page-73-0) SEV SW UPDATE SUCCESS

[\[SWS\\_UCM\\_00403\]](#page-72-3) Security events for UCM

<span id="page-176-0"></span>**E.6.2 Changed Specification Items in R24-11**

[\[SWS\\_UCM\\_00003\]](#page-45-2) Cancelling the package processing

[\[SWS\\_UCM\\_00017\]](#page-47-0) Sequential [Software Package](#page-10-0) Processing

[\[SWS\\_UCM\\_00031\]](#page-91-5) Definition of ImplementationDataType TransferIdType [\[SWS\\_UCM\\_00032\]](#page-94-3) Definition of ImplementationDataType ByteVectorType

[\[SWS\\_UCM\\_00038\]](#page-95-8) Definition of ImplementationDataType SwPackageStateType [\[SWS\\_UCM\\_00039\]](#page-95-2) Definition of ImplementationDataType SwPackageInfoType

[\[SWS\\_UCM\\_00044\]](#page-98-2) Definition of ImplementationDataType CurrentStatusType [\[SWS\\_UCM\\_00071\]](#page-92-2) Definition of ImplementationDataType SwClusterNameType

[\[SWS\\_UCM\\_00078\]](#page-97-2) Definition of ImplementationDataType SwClusterInfoType

[\[SWS\\_UCM\\_00080\]](#page-60-2) Default state of Package Management [\[SWS\\_UCM\\_00081\]](#page-60-3) Processing of Software Packages.

[\[SWS\\_UCM\\_00079\]](#page-97-3) Definition of ImplementationDataType SwClusterInfoVectorType

[\[SWS\\_UCM\\_00040\]](#page-96-2) Definition of ImplementationDataType SwPackageInfoVectorType

[\[SWS\\_UCM\\_00073\]](#page-105-2) Definition of Port PackageManagement provided by functional cluster UCM

5

177 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00008\]](#page-36-0) Executing the data transfer

[\[SWS\\_UCM\\_00029\]](#page-48-1) Consistency Check of Manifest

[\[SWS\\_UCM\\_00010\]](#page-36-1) End of data transfer

[\[SWS\\_UCM\\_00026\]](#page-54-1) Dependency Check

**Number Heading**

Management

4

processing operation

Management

[\[SWS\\_UCM\\_00100\]](#page-33-4) Update of [Functional Clusters](#page-9-6)

[\[SWS\\_UCM\\_00104\]](#page-48-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00098\]](#page-40-0) [Software Package](#page-10-0) Authentication failure

present and than previously removed

[\[SWS\\_UCM\\_00131\]](#page-105-3) Definition of ServiceInterface PackageManagement [\[SWS\\_UCM\\_00132\]](#page-99-2) Definition of ImplementationDataType ActionType [\[SWS\\_UCM\\_00134\]](#page-100-3) Definition of ImplementationDataType HistoryType

[\[SWS\\_UCM\\_00135\]](#page-101-3) Definition of ImplementationDataType HistoryVectorType

[\[SWS\\_UCM\\_00147\]](#page-66-1) Return to the Prpearing state from Cleaning-up state

[\[SWS\\_UCM\\_00150\]](#page-49-2) Cancellation of a Software Package processing

dependency

[\[SWS\\_UCM\\_00168\]](#page-43-6) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-44-4) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00173\]](#page-90-3) Definition of ImplementationDataType UCMIdentifierType [\[SWS\\_UCM\\_00176\]](#page-93-3) Definition of ImplementationDataType SwNameVersionType

[\[SWS\\_UCM\\_00166\]](#page-43-5) Processing from stream states [\[SWS\\_UCM\\_00167\]](#page-43-4) Cancelling streamed packages

[\[SWS\\_UCM\\_00202\]](#page-71-3) Trusted Platform compliance

[\[SWS\\_UCM\\_00207\]](#page-39-0) [TransferData](#page-108-3) BlockInconsistent

[\[SWS\\_UCM\\_00239\]](#page-57-2) [Rollback](#page-113-3) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-54-3) [Activate](#page-113-2) OperationNotPermitted

[\[SWS\\_UCM\\_00217\]](#page-48-4) [ProcessSwPackage](#page-111-1) InsufficientMemory [\[SWS\\_UCM\\_00218\]](#page-47-3) [ProcessSwPackage](#page-111-1) InvalidTransferId

[\[SWS\\_UCM\\_00219\]](#page-47-2) [ProcessSwPackage](#page-111-1) OperationNotPermitted [\[SWS\\_UCM\\_00231\]](#page-48-0) [ProcessSwPackage](#page-111-1) IncompatibleDelta

[\[SWS\\_UCM\\_00136\]](#page-119-0) Definition of Application Error Domain of functional cluster UCM

[\[SWS\\_UCM\\_00151\]](#page-60-6) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00161\]](#page-47-1) Check Software Package version compatibility against [UCM](#page-9-2) version

[\[SWS\\_UCM\\_00162\]](#page-65-3) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-112-2) call

5

178 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00088\]](#page-35-1) Preparation of data transfer

[\[SWS\\_UCM\\_00127\]](#page-65-1) Finishing update sequence

[\[SWS\\_UCM\\_00149\]](#page-60-5) Stay in Preparing state

[\[SWS\\_UCM\\_00101\]](#page-33-5) Update of Host

Entering the Ready state of Package Management after a successful

Update to [Software Cluster](#page-10-1) version which is not newer than currently

Entering the Preparing state of Package Management after a missing

Entering the kActivated Update State ([updateState](#page-98-10)) of Package

**Number Heading**

[\[SWS\\_UCM\\_00083\]](#page-60-4)

[\[SWS\\_UCM\\_00085\]](#page-63-1)

[\[SWS\\_UCM\\_00103\]](#page-70-4)

[\[SWS\\_UCM\\_00152\]](#page-61-3)

Management

4

[\[SWS\\_UCM\\_00285\]](#page-48-5) Removing or updating a [Software Cluster](#page-10-1) not existing in the [Machine](#page-9-5)

[\[SWS\\_UCM\\_00288\]](#page-118-5) Definition of Port UpdateRequest required by functional cluster UCM

[\[SWS\\_UCM\\_00301\]](#page-64-4) Retry ro Rollback again when UCM is in kRollingBackFailed state

[\[SWS\\_UCM\\_00309\]](#page-90-2) Definition of ImplementationDataType UCMIdentifierAndVersionType

[\[SWS\\_UCM\\_00312\]](#page-101-2) Definition of ImplementationDataType SwClusterManifestInfoType [\[SWS\\_UCM\\_00313\]](#page-102-2) Definition of ImplementationDataType DependencyVectorType

[\[SWS\\_UCM\\_00316\]](#page-104-3) Definition of ImplementationDataType DependencyOperatorType [\[SWS\\_UCM\\_00317\]](#page-103-2) Definition of ImplementationDataType LogicalOperationType [\[SWS\\_UCM\\_00318\]](#page-103-3) Definition of ImplementationDataType DependencyRoleType

[\[SWS\\_UCM\\_00315\]](#page-104-2) Definition of ImplementationDataType DependencyCompareConditionType

5

179 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Persistent data clean-up after Software Cluster update that removes a

[\[SWS\\_UCM\\_00260\]](#page-62-0) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[\[SWS\\_UCM\\_00267\]](#page-48-3) Error when checksum is not recognised at processing time

[\[SWS\\_UCM\\_00262\]](#page-83-3) Diagnostic Event: Update preparation rejected

[\[SWS\\_UCM\\_00265\]](#page-61-1) state transition due to [ProcessSwPackage](#page-111-1) error [\[SWS\\_UCM\\_00266\]](#page-60-1) OperationNotPermitted error and UCM state

**Number Heading**

[\[SWS\\_UCM\\_00258\]](#page-33-3) Update session rejected

[\[SWS\\_UCM\\_00263\]](#page-62-3) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-64-2) Update verification rejected

[\[SWS\\_UCM\\_00272\]](#page-35-2) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-71-5) [UCM](#page-9-2) initialization

[\[SWS\\_UCM\\_00273\]](#page-31-3)

[\[SWS\\_UCM\\_00271\]](#page-69-3) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00289\]](#page-39-3) [TransferData](#page-108-3) TransferFailed

[\[SWS\\_UCM\\_00294\]](#page-40-1) Unsupported package format for UCM [\[SWS\\_UCM\\_00299\]](#page-55-4) Verify rolled back Software Clusters [\[SWS\\_UCM\\_00300\]](#page-64-3) Software Cluster failing to rollback

[\[SWS\\_UCM\\_00302\]](#page-56-2) Rollback failing is triggering production error

[\[SWS\\_UCM\\_00306\]](#page-32-2) Persistent data uri change at update

[\[SWS\\_UCM\\_00305\]](#page-32-1) Persistent data uri at [Software Cluster](#page-10-1) installation

[\[SWS\\_UCM\\_00314\]](#page-102-3) Definition of ImplementationDataType DependencyType

[\[SWS\\_UCM\\_00321\]](#page-83-4) Diagnostic Event: Update session with SM rejected

[\[SWS\\_UCM\\_00311\]](#page-70-2) Provide [SoftwareCluster](#page-133-0) general information

[\[SWS\\_UCM\\_00293\]](#page-52-3) VerifyUpdate method

[\[SWS\\_UCM\\_00303\]](#page-69-5) failing to record history

[\[SWS\\_UCM\\_00275\]](#page-38-2) [TransferData](#page-108-3) error handling order [\[SWS\\_UCM\\_00276\]](#page-41-2) [TransferExit](#page-109-1) error handling order [\[SWS\\_UCM\\_00277\]](#page-46-2) [ProcessSwPackage](#page-111-1) error handling order [\[SWS\\_UCM\\_00283\]](#page-42-3) [DeleteTransfer](#page-110-1) error handling order

Management

4

**Table E.18: Changed Specification Items in R24-11**

[\[SWS\\_UCM\\_00329\]](#page-32-3) Activate [kPersistencyAllocationFailed](#page-119-3)

UCM confidential information handling

Software Package and Software Cluster shortNames

**Table E.19: Changed Constraints in R24-11**

180 of 180 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-179-0"></span>**E.6.3 Deleted Specification Items in R24-11**

<span id="page-179-1"></span>**E.6.4 Added Constraints in R24-11**

<span id="page-179-2"></span>**E.6.5 Changed Constraints in R24-11**

<span id="page-179-3"></span>**E.6.6 Deleted Constraints in R24-11**

**Number Heading**

[\[SWS\\_UCM\\_-](#page-139-1) [CONSTR\\_-](#page-139-1) [00002\]](#page-139-1)

[\[SWS\\_UCM\\_-](#page-29-1) [CONSTR\\_-](#page-29-1) [00012\]](#page-29-1)

[\[SWS\\_UCM\\_-](#page-31-1) [CONSTR\\_-](#page-31-1) [00014\]](#page-31-1)

none

**Number Heading**

none

none

Management