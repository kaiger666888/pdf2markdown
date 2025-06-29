• Split UCM Master into SWS Vehicle Update Configuration Management

• Campaign history type consolidated

• Vehicle State Manager API detailing

• Classic Plaftorm update specification for

• Simplified UCM Master State Machine

• Detailed campaign history information

• Failing rollback clarifications

• Introduced production errors

• Refactored UCM Master API

• UCM errors ordering

UCM Master

• Renamed to SWS\_UpdateAnd-ConfigurationManagement

Configuration Management

**Document Title** Specification of Update and

**Document Change History**

5

1 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

2 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

3 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-21-0) 22

[7.1 Software Cluster lifecycle](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 Technical Overview](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 UCM Diagnostic Application](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [7.2.2 Software Package Management](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.2.2.1 Software Package](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [7.2.2.2 Content of a Software Package](#page-26-0) . . . . . . . . . . . . 27 [7.2.2.3 Applications Persisted Data](#page-27-0) . . . . . . . . . . . . . . 28 [7.2.3 Runtime dependencies](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [7.2.4 Update scope and State Management](#page-29-0) . . . . . . . . . . . . . 30 [7.3 Transferring Software Packages](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.1 Error handling in TransferStart](#page-33-0) . . . . . . . . . . . . . . . . . 34 [7.3.2 Error handling in TransferData](#page-33-1) . . . . . . . . . . . . . . . . . 34 [7.3.3 Error handling in TransferExit](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [7.3.4 Error handling in DeleteTransfer](#page-36-0) . . . . . . . . . . . . . . . . 37 [7.4 Processing of Software Packages from a stream](#page-37-0) . . . . . . . . . . . . 38 [7.5 Processing Software Packages](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.1 Error handling during Processing Software Packages](#page-39-0) . . . . 40 [7.5.2 Error handling for Cancel](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [7.5.3 Error handling for RevertProcessedSwPackages](#page-41-1) . . . . . . . 42 [7.5.4 Error handling for GetSwProcessProgress](#page-42-0) . . . . . . . . . . 43 [7.6 Activation and Rollback](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.6.1 Activation](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.6.1.1 Error handling for](#page-44-0) Activate . . . . . . . . . . . . . 45

[7.6.2 Rollback](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

4 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[4.1 Known Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Provided Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Required Interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 Interfaces to Adaptive State Management](#page-16-0) . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Further applicable specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

Management

[7.6.2.1 Error handling for](#page-45-1) Rollback . . . . . . . . . . . . . 46

[7.6.3 Boot options](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.6.4 Finishing activation](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47 [7.7 Status Reporting](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.8 Robustness against reset](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8.1 Boot monitoring](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.9 History](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.10 Version Reporting](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.11 Securing Software Updates](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.12 Functional cluster lifecycle](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.12.1 Shutdown behaviour](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . 55

[8 API specification](#page-55-0) 56

[9 Service Interfaces](#page-56-0) 57

5 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[9.1 Type definitions](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [9.1.1 UCMIdentifierType](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.2 UCMIdentifierAndVersionType](#page-58-1) . . . . . . . . . . . . . . . . . 59 [9.1.3 TransferIdType](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.4 SwNameType](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.5 StrongRevisionLabelString](#page-59-1) . . . . . . . . . . . . . . . . . . . 60 [9.1.6 SwNameVersionType](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.7 ByteVectorType](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.8 SwPackageStateType](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.9 SwPackageInfoType](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.10 SwPackageInfoVectorType](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [9.1.11 SwClusterStateType](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.12 SwClusterInfoType](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.13 SwClusterInfoVectorType](#page-62-1) . . . . . . . . . . . . . . . . . . . . 63 [9.1.14 PackageManagementStatusType](#page-62-2) . . . . . . . . . . . . . . . . 63 [9.1.15 ActionType](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.16 ResultType](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.17 HistoryType](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.18 HistoryVectorType](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.19 SwClusterManifestInfoType](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [9.1.20 DependencyType](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.1.21 DependencyVectorType](#page-65-2) . . . . . . . . . . . . . . . . . . . . . 66 [9.1.22 DependencyRoleType](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.23 LogicalOperationType](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.24 DependencyCompareConditionType](#page-67-0) . . . . . . . . . . . . . . 68 [9.1.25 DependencyOperatorType](#page-67-1) . . . . . . . . . . . . . . . . . . . 68 [9.2 Provided Service Interfaces](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . 68 [9.2.1 Package Management](#page-67-3) . . . . . . . . . . . . . . . . . . . . . . 68 [9.3 Required Interface](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.3.1 State Management Update Request](#page-74-1) . . . . . . . . . . . . . . 75 [9.4 Application Errors](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [9.4.1 Application Error Domain](#page-75-1) . . . . . . . . . . . . . . . . . . . . 76

Management

[9.4.1.1 UCMErrorDomain](#page-75-2) . . . . . . . . . . . . . . . . . . . 76

[10 Sequence diagrams](#page-77-0) 78

[A Mentioned Manifest Elements](#page-90-0) 91

[B Production Errors](#page-100-0) 101

[C Interfaces to other Functional Clusters \(informative\)](#page-103-0) 104

[D Security Analysis of Installation and Update](#page-104-0) 105

[E History of Constraints and Specification Items](#page-106-0) 107

[to AUTOSAR Release R19-11.](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . 107 [E.1.1 Added Specification Items in R19-11](#page-106-2) . . . . . . . . . . . . . . 107 [E.1.2 Changed Specification Items in R19-11](#page-109-0) . . . . . . . . . . . . 110 [E.1.3 Deleted Specification Items in R19-11](#page-109-1) . . . . . . . . . . . . . 110 [E.1.4 Added Constraints in R19-11](#page-110-0) . . . . . . . . . . . . . . . . . . 111 [E.1.5 Changed Constraints in R19-11](#page-110-1) . . . . . . . . . . . . . . . . 111 [E.1.6 Deleted Constraints in R19-11](#page-110-2) . . . . . . . . . . . . . . . . . 111

[to AUTOSAR Release R20-11.](#page-110-3) . . . . . . . . . . . . . . . . . . . . . . 111 [E.2.1 Added Specification Items in R20-11](#page-110-4) . . . . . . . . . . . . . . 111

[E.1 Constraint and Specification Item History of this document according](#page-106-1)

[E.2 Constraint and Specification Item History of this document according](#page-110-3)

6 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[D.1 Securing Software Package](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . 105 [D.2 Securing Calls to UCM](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [D.3 Suppressing Call to UCM](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [D.4 Resource Starvation](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [D.5 Zombie Sessions](#page-105-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[C.1 Overview](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [C.2 Interfaces Tables](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [C.2.1 UCM update notification](#page-103-3) . . . . . . . . . . . . . . . . . . . . . 104

[B.1 ROLLBACK FAILED](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [B.2 HISTORY RECORD FAILED](#page-100-2) . . . . . . . . . . . . . . . . . . . . . . . . 101 [B.3 CANCEL FAILED](#page-100-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [B.4 MISSING DEPENDENCIES](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102 [B.5 OLD VERSION PACKAGE](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . 102 [B.6 PREPAREUPDATE FAILED](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . . 102 [B.7 UPDATE SESSION REJECTED](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . 103 [B.8 VERIFICATION FAILED](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 103

[10.1 Update process](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2 Data transmission](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.3 Package processing](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [10.4 Activation](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.5 Failing activation](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.6 Failing rollback](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [10.7 V-UCM simplified vehicle update](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 89

Management

[E.2.2 Changed Specification Items in R20-11](#page-113-0) . . . . . . . . . . . . 114 [E.2.3 Deleted Specification Items in R20-11](#page-116-0) . . . . . . . . . . . . . 117 [E.2.4 Added Constraints in R20-11](#page-117-0) . . . . . . . . . . . . . . . . . . 118 [E.2.5 Changed Constraints in R20-11](#page-117-1) . . . . . . . . . . . . . . . . 118 [E.2.6 Deleted Constraints in R20-11](#page-118-0) . . . . . . . . . . . . . . . . . 119

[to AUTOSAR Release R21-11.](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . 119 [E.3.1 Added Specification Items in R21-11](#page-118-2) . . . . . . . . . . . . . . 119 [E.3.2 Changed Specification Items in R21-11](#page-119-0) . . . . . . . . . . . . 120 [E.3.3 Deleted Specification Items in R21-11](#page-123-0) . . . . . . . . . . . . . 124 [E.3.4 Added Constraints in R21-11](#page-124-0) . . . . . . . . . . . . . . . . . . 125 [E.3.5 Changed Constraints in R21-11](#page-124-1) . . . . . . . . . . . . . . . . 125 [E.3.6 Deleted Constraints in R21-11](#page-124-2) . . . . . . . . . . . . . . . . . 125

[to AUTOSAR Release R22-11.](#page-124-3) . . . . . . . . . . . . . . . . . . . . . . 125 [E.4.1 Added Specification Items in R22-11](#page-124-4) . . . . . . . . . . . . . . 125 [E.4.2 Changed Specification Items in R22-11](#page-125-0) . . . . . . . . . . . . 126 [E.4.3 Deleted Specification Items in R22-11](#page-129-0) . . . . . . . . . . . . . 130 [E.4.4 Added Constraints in R22-11](#page-129-1) . . . . . . . . . . . . . . . . . . 130 [E.4.5 Changed Constraints in R22-11](#page-130-0) . . . . . . . . . . . . . . . . 131 [E.4.6 Deleted Constraints in R22-11](#page-130-1) . . . . . . . . . . . . . . . . . 131

[to AUTOSAR Release R23-11.](#page-130-2) . . . . . . . . . . . . . . . . . . . . . . 131 [E.5.1 Added Specification Items in R23-11](#page-130-3) . . . . . . . . . . . . . . 131 [E.5.2 Changed Specification Items in R23-11](#page-131-0) . . . . . . . . . . . . 132 [E.5.3 Deleted Specification Items in R23-11](#page-132-0) . . . . . . . . . . . . . 133 [E.5.4 Added Constraints in R23-11](#page-135-0) . . . . . . . . . . . . . . . . . . 136 [E.5.5 Changed Constraints in R23-11](#page-135-1) . . . . . . . . . . . . . . . . 136 [E.5.6 Deleted Constraints in R23-11](#page-135-2) . . . . . . . . . . . . . . . . . 136

[E.3 Constraint and Specification Item History of this document according](#page-118-1)

[E.4 Constraint and Specification Item History of this document according](#page-124-3)

[E.5 Constraint and Specification Item History of this document according](#page-130-2)

7 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-7-0"></span>**1 Introduction and functional overview**

dynamic nature of the [AUTOSAR Adaptive Platform](#page-8-1).

• Receiving and buffering software updates

• Validating the outcome of a software update

[Management](#page-8-2) does not have to be located on the same ECU.

for:

tion

ure

above.

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-8-1) Services. [Update and Configuration Man](#page-8-2)[agement](#page-8-2) has the responsibility of installing, updating and removing software on an [AUTOSAR Adaptive Platform](#page-8-1) in a safe and secure way while not sacrificing the

The [Update and Configuration Management](#page-8-2) functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-8-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1), the [Update and Configuration Management](#page-8-2) is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined

In order to allow flexibility in how [Update and Configuration Management](#page-8-2) is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster [Update and Configuration](#page-8-2)

8 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

<span id="page-8-17"></span><span id="page-8-10"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration VCI Vehicle Communication Interface

<span id="page-8-22"></span><span id="page-8-21"></span>RDF Root Description File MDF Module Description File

technical term. And to refer to the correct document.

<span id="page-8-6"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-1"></span>Adaptive Application see [\[1\]](#page-10-3) AUTOSAR Glossary Application see [\[1\]](#page-10-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-10-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-10-3) AUTOSAR Glossary Electronic Control Unit see [\[1\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-10-3) AUTOSAR Glossary Manifest see [\[1\]](#page-10-3) AUTOSAR Glossary Executable see [\[1\]](#page-10-3) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-10-3) AUTOSAR Glossary Machine see [\[1\]](#page-10-3) AUTOSAR Glossary Service see [\[1\]](#page-10-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-10-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-10-3) AUTOSAR Glossary

<span id="page-8-13"></span><span id="page-8-11"></span><span id="page-8-8"></span><span id="page-8-7"></span><span id="page-8-5"></span>Execution Management see [\[2\]](#page-10-4) AUTOSAR Execution Management MachineFG see [\[2\]](#page-10-4) AUTOSAR Execution Management State Management see [\[3\]](#page-10-5) AUTOSAR State Management Function Group see [\[3\]](#page-10-5) AUTOSAR State Management

<span id="page-8-14"></span><span id="page-8-12"></span>Communication Management see [\[4\]](#page-10-6) AUTOSAR Communication Management

9 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Term Description**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the UCM module

<span id="page-8-9"></span>V-UCM V-UCM is distributing packages and coordinating an update cam-

OTA Client OTA Client is an Adaptive Application in communication with Backend Over The Air

Vehicle Driver Application Vehicle Driver Application is an Adaptive Application in commu-

<span id="page-8-19"></span>D-PDU API Diagnostic Protocol Data Unit Application Programming Interface

<span id="page-8-15"></span>integrity check verification method proving there has not been any alteration of

<span id="page-8-16"></span>dependency check verification method proving that all configured dependencies will

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

be fulfilled after finishing the activation.

the artefact content

nication with Vehicle Driver Human to Machine Interface

<span id="page-8-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

<span id="page-8-20"></span>MVCI Modular Vehicle Communication Interface

<span id="page-8-18"></span>paign in a vehicle Backend Backend is a server hosting Software Packages Management

<span id="page-9-2"></span>Platform Health Management see [\[5\]](#page-10-7) AUTOSAR Platform Health Management

**Table 2.1: Reference to Technical Terms**

10 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-9-3"></span><span id="page-9-1"></span><span id="page-9-0"></span>Software Cluster see [\[1\]](#page-10-3) AUTOSAR Glossary Software Package see [\[1\]](#page-10-3) AUTOSAR Glossary Vehicle Package see [\[1\]](#page-10-3) AUTOSAR Glossary Vehicle State Manager see [\[1\]](#page-10-3) AUTOSAR Glossary Management

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-5"></span>[3] Specification of State Management

AUTOSAR\_AP\_RS\_General

<span id="page-10-13"></span>[11] Specification of Manifest

<span id="page-10-14"></span>[12] Specification of Persistency

<span id="page-10-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-10-1)

<span id="page-10-4"></span>[2] Specification of Execution Management

AUTOSAR\_AP\_SWS\_ExecutionManagement

AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-10-6"></span>[4] Specification of Communication Management

<span id="page-10-7"></span>[5] Specification of Platform Health Management

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-10-11"></span>[9] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_SWS\_Persistency

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-10-9"></span>[7] Explanation of Adaptive Platform Software Architecture

<span id="page-10-10"></span>[8] Requirements on Update and Configuration Management AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

<span id="page-10-12"></span>[10] Specification of Vehicle Update and Configuration Management

AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

11 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-10-8"></span>[6] General Requirements specific to Adaptive Platform

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

Management

<span id="page-11-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-8-2).

AUTOSAR provides a general specification [\[6\]](#page-10-8) which is also applicable for [UCM](#page-8-2). The specification RS General shall be considered as additional and required specification

12 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-12-0"></span>**4 Constraints and assumptions**

[UCM](#page-8-2) is not responsible to initiate the update process. [UCM](#page-8-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR](#page-8-1)

The [UCM](#page-8-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-8-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-8-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-8-1). [UCM](#page-8-2) can update [Adaptive Applications](#page-8-4), the [AUTOSAR Adaptive Platform](#page-8-1) itself, including all functional clusters and the under-

The [UCM](#page-8-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The possibility to restart a specific application instead of a [Machine](#page-8-5) reboot depends of the kind of update and application, is therefore implementation specific and is defined

[UCM](#page-8-2) does only support updates of ARA::COM and UDS (ISO-14229) compliant [ECU](#page-8-6)s. [UCM](#page-8-2) is not controlling any action done by diagnostic tool directly updating a Classic platform. For instance [UCM](#page-8-2) cannot protect against downgrading of a [Software Cluster](#page-9-1)

13 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Adaptive Platforms](#page-8-1) or [AUTOSAR Classic Platforms](#page-8-3) within the vehicle.

have to be transferred to [UCM](#page-8-2) by using the provided ara::com interface.

<span id="page-12-1"></span>**4.1 Known Limitations**

lying OS.

tween [UCM](#page-8-2) and its user.

in the [Software Package](#page-9-0) manifest.

in a Classic platform by a diagnostic tool.

<span id="page-12-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

Management

<span id="page-13-0"></span>**5 Dependencies to other functional clusters**

Configuration Management.

<span id="page-13-1"></span>**5.1 Provided Interfaces**

provided in [\[7\]](#page-10-9).

**tional Clusters**

Adaptive Platform.

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-13-1) ["Provided Interfaces"](#page-13-1) lists the interfaces provided by Update and Configuration Management to other Functional Clusters. Section [5.2](#page-14-0) ["Required Interfaces"](#page-14-0) lists the interfaces required by Update and

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» Vehicle Update and Configuration Management

«aapAPI,aapAraComServiceInterface» Update and Configuration Management:: PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

daemon-based

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

<span id="page-13-2"></span>**Figure 5.1: Interfaces provided by Update and Configuration Management to other Func-**

Figure [5.1](#page-13-2) shows interfaces provided by UpdateAndConfigurationManagement to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-14-1) [5.1](#page-14-1) provides a complete list of interfaces provided to other Functional Clusters within the AUTOSAR

14 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

daemon-based

+ Rollback() + TransferData() + TransferExit() + TransferStart() Management

This interface is used to control different Update and Configuration Management instances and e.g., applications implementing the same interface located within the vehicle that act as an adapter to install software packages on third-party systems. Vehicle Update and Configuration Management is able to differentiate between the service instances by matching the result of GetId with an ID provided in a Software Package.

> «aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

<span id="page-14-1"></span>*Interface Functional Cluster Purpose*

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Update and Configuration Management

> + DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

**Figure 5.2: Interfaces required by Update and Configuration Management from other**

15 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

PackageManagement Vehicle Update and Configuration Management

<span id="page-14-0"></span>**5.2 Required Interfaces**

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

daemon-based

+ GetCurrentTime() + GetRateDeviation()

<span id="page-14-2"></span>daemon-based

**Functional Clusters**

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

Management

«aapAPI,aapNativeInterface» Logger

«aapFunctionalCluster» Update and Configuration Management

«use» «use»

+ Create()

daemon-based

<span id="page-15-0"></span>**Figure 5.3: Interfaces required by Update and Configuration Management from other**

«aapFunctionalCluster» Update and Configuration Management

<span id="page-15-1"></span>**Figure 5.4: Interfaces required by Update and Configuration Management from other**

Figures [5.2,](#page-14-2) [5.3,](#page-15-0) and [5.4](#page-15-1) show interfaces required by UpdateAndConfiguration-Management from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-15-2) [5.2](#page-15-2) provides a complete list of required interfaces from other Functional Clusters

Cryptography CryptoStack This interface may be used e.g., to verify the integrity and

5

16 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

«aapFunctionalClust... Cryptography daemon-based

authenticity of Software Packages.

inside Update and Configuration Management to report their execution state to Execution Management.

ExecutionClient This interface shall be used by the daemon process(es)

«aapAPI,aapNativeInterf... CryptoStack

«use»

«aapFunctionalCluster» Log and Trace

daemon-based

«aapFunctionalCluster» State Management

«aapProvidedPort»

«aapAraComServiceInterface,aapIn... UpdateRequest «aapAccessControlled, aapService...

«use» «aapRequiredPort»

daemon-based

within the AUTOSAR Adaptive Platform.

<span id="page-15-2"></span>*Functional Cluster Interface Purpose*

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

**Functional Clusters**

**Functional Clusters**

Execution Management daemon-based

Management

this interface to log standardized messages.

use this interface to store its internal state.

use this interface to store its internal state.

software packages.

software packages.

software packages.

SupervisedEntity This interface should be used to supervise the daemon

Management.

downloaded packages.

use this interface to store files, for example received

use this interface to store files, for example received

use this interface to store files, for example received

process(es) of Update and Configuration

of the Adaptive Platform during an update.

this interface to get latest timestamp.

4

Log and Trace Logger Update and Configuration Management shall use

Persistency KeyValueStorageOperations Update and Configuration Management should

Persistency FileStorageOperations Update and Configuration Management should

Persistency FileStorage Update and Configuration Management should

Persistency KeyValueStorage Update and Configuration Management should

Persistency ReadAccessor Update and Configuration Management should

Persistency ReadWriteAccessor This interface should be used to store files, for example

State Management UpdateRequest This interface is used to interact with State Management

Time Synchronization SynchronizedTimeBaseConsumer Update and Configuration Management shall use

**Table 5.2: Interfaces required from other Functional Clusters**

[UCM](#page-8-2) relies on [State Management](#page-8-7) and its provided UpdateRequest Service Interface to perform the necessary Function Group state changes needed to activate

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine state, by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The Adaptive Application accessing the [UCM](#page-8-2), should make sure that the platform is switched to this state (using interfaces from

17 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-16-0"></span>**5.3 Interfaces to Adaptive State Management**

the newly installed, updated or removed software.

[State Management](#page-8-7)), before starting the update.

*Functional Cluster Interface Purpose*

Platform Health Management

Management

<span id="page-17-0"></span>**6 Requirements Tracing**

<span id="page-17-10"></span>**[RS\_EM\_00014]** Execution Management shall

<span id="page-17-4"></span>**[RS\_UCM\_00001]** UCM shall support installing new

Platform

<span id="page-17-1"></span>**[RS\_UCM\_00002]** UCM shall support reporting version

<span id="page-17-5"></span>**[RS\_UCM\_00003]** UCM shall support updating installed

Platform

<span id="page-17-2"></span>**[RS\_UCM\_00005]** UCM shall make sure that persistent

deleted

<span id="page-17-8"></span>**[RS\_UCM\_00007]** UCM shall check that software

<span id="page-17-7"></span>**[RS\_UCM\_00008]** UCM shall support a recovery

activation

<span id="page-17-6"></span>**[RS\_UCM\_00006]** UCM shall verify Software Package

<span id="page-17-3"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling

<span id="page-17-9"></span>**[RS\_SM\_00001]** State Management shall

The following tables reference the requirements specified in [\[8\]](#page-10-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_UCM\\_00202\]](#page-54-2)

[\[SWS\\_UCM\\_00242\]](#page-44-1)

[\[SWS\\_UCM\\_00001\]](#page-38-1) [\[SWS\\_UCM\\_00017\]](#page-40-0) [\[SWS\\_UCM\\_00073\]](#page-68-0) [\[SWS\\_UCM\\_00099\]](#page-29-1) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00137\]](#page-38-2) [\[SWS\\_UCM\\_00165\]](#page-37-1) [\[SWS\\_UCM\\_00240\]](#page-46-2) [\[SWS\\_UCM\\_00266\]](#page-48-0) [\[SWS\\_UCM\\_00305\]](#page-28-1)

[\[SWS\\_UCM\\_00004\]](#page-53-2) [\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00069\]](#page-32-0) [\[SWS\\_UCM\\_00071\]](#page-59-3) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00078\]](#page-62-3) [\[SWS\\_UCM\\_00079\]](#page-62-4) [\[SWS\\_UCM\\_00112\]](#page-26-1) [\[SWS\\_UCM\\_00130\]](#page-27-1) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00175\]](#page-59-4) [\[SWS\\_UCM\\_00176\]](#page-59-5) [\[SWS\\_UCM\\_00185\]](#page-53-3) [\[SWS\\_UCM\\_00311\]](#page-53-4) [\[SWS\\_UCM\\_00312\]](#page-65-3)

[\[SWS\\_UCM\\_00017\]](#page-40-0) [\[SWS\\_UCM\\_00073\]](#page-68-0) [\[SWS\\_UCM\\_00165\]](#page-37-1) [\[SWS\\_UCM\\_00190\]](#page-53-6) [\[SWS\\_UCM\\_00257\]](#page-29-2) [\[SWS\\_UCM\\_00306\]](#page-28-2)

[\[SWS\\_UCM\\_00001\]](#page-38-1) [\[SWS\\_UCM\\_00073\]](#page-68-0) [\[SWS\\_UCM\\_00137\]](#page-38-2) [\[SWS\\_UCM\\_00165\]](#page-37-1) [\[SWS\\_UCM\\_00184\]](#page-28-3) [\[SWS\\_UCM\\_00266\]](#page-48-0)

[\[SWS\\_UCM\\_00184\]](#page-28-3) [\[SWS\\_UCM\\_00273\]](#page-28-4)

[\[SWS\\_UCM\\_00038\]](#page-60-4) [\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00079\]](#page-62-4) [\[SWS\\_UCM\\_00092\]](#page-36-1) [\[SWS\\_UCM\\_00098\]](#page-35-1) [\[SWS\\_UCM\\_00136\]](#page-75-3)

[\[SWS\\_UCM\\_00026\]](#page-44-2) [\[SWS\\_UCM\\_00027\]](#page-43-0) [\[SWS\\_UCM\\_00136\]](#page-75-3) [\[SWS\\_UCM\\_00161\]](#page-40-1) [\[SWS\\_UCM\\_00231\]](#page-40-2) [\[SWS\\_UCM\\_00260\]](#page-49-0) [\[SWS\\_UCM\\_00313\]](#page-65-4) [\[SWS\\_UCM\\_00314\]](#page-65-5) [\[SWS\\_UCM\\_00315\]](#page-67-4) [\[SWS\\_UCM\\_00316\]](#page-67-5) [\[SWS\\_UCM\\_00317\]](#page-66-2) [\[SWS\\_UCM\\_00318\]](#page-66-3)

[\[SWS\\_UCM\\_00005\]](#page-45-2) [\[SWS\\_UCM\\_00024\]](#page-38-3) [\[SWS\\_UCM\\_00107\]](#page-43-1) [\[SWS\\_UCM\\_00110\]](#page-45-3) [\[SWS\\_UCM\\_00111\]](#page-50-0) [\[SWS\\_UCM\\_00126\]](#page-50-1) [\[SWS\\_UCM\\_00127\]](#page-51-1) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00146\]](#page-51-2) [\[SWS\\_UCM\\_00155\]](#page-50-2) [\[SWS\\_UCM\\_00162\]](#page-51-3) [\[SWS\\_UCM\\_00163\]](#page-51-4) [\[SWS\\_UCM\\_00164\]](#page-51-5) [\[SWS\\_UCM\\_00264\]](#page-50-3) [\[SWS\\_UCM\\_00282\]](#page-45-4) [\[SWS\\_UCM\\_00299\]](#page-45-5)

[\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-53-5) [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-27-4)

[\[SWS\\_UCM\\_00273\]](#page-28-4)

[\[SWS\\_UCM\\_00200\]](#page-37-2)

[\[SWS\\_UCM\\_00302\]](#page-45-6)

5

18 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00319\]](#page-27-2) [\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-27-3)

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

support a Trusted Platform.

of Applications.

coordinate and control multiple sets

software on AUTOSAR Adaptive

information for an AUTOSAR Adaptive Platform

software on Adaptive Platform

software on AUTOSAR Adaptive

data owned by uninstalled software is

authenticity and integrity using strong

cryptographic techniques

dependencies are fulfilled

mechanism in case of failed

Management

[\[SWS\\_UCM\\_00038\]](#page-60-4) [\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00069\]](#page-32-0) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00079\]](#page-62-4)

[\[SWS\\_UCM\\_00030\]](#page-53-7) [\[SWS\\_UCM\\_00038\]](#page-60-4) [\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00078\]](#page-62-3) [\[SWS\\_UCM\\_00079\]](#page-62-4) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00185\]](#page-53-3) [\[SWS\\_UCM\\_00191\]](#page-21-2) [\[SWS\\_UCM\\_00192\]](#page-21-3) [\[SWS\\_UCM\\_00193\]](#page-21-4) [\[SWS\\_UCM\\_00194\]](#page-22-1) [\[SWS\\_UCM\\_00195\]](#page-21-5) [\[SWS\\_UCM\\_00196\]](#page-21-6) [\[SWS\\_UCM\\_00197\]](#page-22-2) [\[SWS\\_UCM\\_00198\]](#page-22-3) [\[SWS\\_UCM\\_00199\]](#page-22-4) [\[SWS\\_UCM\\_00286\]](#page-22-5) [\[SWS\\_UCM\\_00287\]](#page-22-6) [\[SWS\\_UCM\\_00311\]](#page-53-4) [\[SWS\\_UCM\\_00312\]](#page-65-3)

[\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-53-5)

[\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-27-3) [\[SWS\\_UCM\\_CONSTR\\_00002\]](#page-53-5) [\[SWS\\_UCM\\_CONSTR\\_00014\]](#page-27-4)

[\[SWS\\_UCM\\_CONSTR\\_00012\]](#page-25-1)

[\[SWS\\_UCM\\_00329\]](#page-28-5)

[\[SWS\\_UCM\\_00259\]](#page-46-4)

[\[SWS\\_UCM\\_00283\]](#page-36-4)

5

19 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00029\]](#page-40-3) [\[SWS\\_UCM\\_00038\]](#page-60-4) [\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00079\]](#page-62-4) [\[SWS\\_UCM\\_00092\]](#page-36-1) [\[SWS\\_UCM\\_00104\]](#page-41-2) [\[SWS\\_UCM\\_00136\]](#page-75-3) [\[SWS\\_UCM\\_00207\]](#page-34-0) [\[SWS\\_UCM\\_00213\]](#page-36-2) [\[SWS\\_UCM\\_00267\]](#page-40-4)

[\[SWS\\_UCM\\_00007\]](#page-31-0) [\[SWS\\_UCM\\_00008\]](#page-32-1) [\[SWS\\_UCM\\_00010\]](#page-32-2) [\[SWS\\_UCM\\_00087\]](#page-36-3) [\[SWS\\_UCM\\_00088\]](#page-31-1) [\[SWS\\_UCM\\_00136\]](#page-75-3) [\[SWS\\_UCM\\_00140\]](#page-33-2) [\[SWS\\_UCM\\_00145\]](#page-32-3) [\[SWS\\_UCM\\_00206\]](#page-34-1) [\[SWS\\_UCM\\_00217\]](#page-40-5) [\[SWS\\_UCM\\_00243\]](#page-34-2) [\[SWS\\_UCM\\_00275\]](#page-33-3) [\[SWS\\_UCM\\_00276\]](#page-35-2) [\[SWS\\_UCM\\_00283\]](#page-36-4) [\[SWS\\_UCM\\_00289\]](#page-34-3) [\[SWS\\_UCM\\_00305\]](#page-28-1)

[\[SWS\\_UCM\\_00136\]](#page-75-3) [\[SWS\\_UCM\\_00204\]](#page-34-4) [\[SWS\\_UCM\\_00205\]](#page-34-5) [\[SWS\\_UCM\\_00243\]](#page-34-2)

[\[SWS\\_UCM\\_00020\]](#page-46-3) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00265\]](#page-48-1) [\[SWS\\_UCM\\_00285\]](#page-40-6)

[\[SWS\\_UCM\\_00021\]](#page-32-4) [\[SWS\\_UCM\\_00131\]](#page-68-1)

[\[SWS\\_UCM\\_00007\]](#page-31-0) [\[SWS\\_UCM\\_00008\]](#page-32-1) [\[SWS\\_UCM\\_00010\]](#page-32-2) [\[SWS\\_UCM\\_00031\]](#page-58-3) [\[SWS\\_UCM\\_00075\]](#page-32-5) [\[SWS\\_UCM\\_00087\]](#page-36-3) [\[SWS\\_UCM\\_00088\]](#page-31-1) [\[SWS\\_UCM\\_00098\]](#page-35-1) [\[SWS\\_UCM\\_00140\]](#page-33-2) [\[SWS\\_UCM\\_00145\]](#page-32-3) [\[SWS\\_UCM\\_00148\]](#page-36-5) [\[SWS\\_UCM\\_00203\]](#page-34-6) [\[SWS\\_UCM\\_00204\]](#page-34-4) [\[SWS\\_UCM\\_00205\]](#page-34-5) [\[SWS\\_UCM\\_00206\]](#page-34-1) [\[SWS\\_UCM\\_00208\]](#page-34-7) [\[SWS\\_UCM\\_00212\]](#page-36-6) [\[SWS\\_UCM\\_00214\]](#page-37-3) [\[SWS\\_UCM\\_00215\]](#page-37-4) [\[SWS\\_UCM\\_00216\]](#page-33-4) [\[SWS\\_UCM\\_00275\]](#page-33-3) [\[SWS\\_UCM\\_00276\]](#page-35-2)

[\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_CONSTR\\_00001\]](#page-27-3)

4

**Requirement Description Satisfied by**

Software Packages downloaded for AUTOSAR Adaptive Platform

versions which have been installed and will be activated when new versions are activated

transferred Software Package

resources to receive, process and store the Software Package and

of data has been transferred for the

Software Package

after Software Package processing has finished

application has been installed, updated or uninstalled

transfers multiple Software

<span id="page-18-2"></span>**[RS\_UCM\_00010]** UCM shall support reporting of

<span id="page-18-0"></span>**[RS\_UCM\_00011]** UCM shall support reporting software

<span id="page-18-1"></span>**[RS\_UCM\_00012]** UCM shall check the consistency of

<span id="page-18-3"></span>**[RS\_UCM\_00013]** UCM shall check that it has enough

<span id="page-18-6"></span>**[RS\_UCM\_00014]** UCM shall check that correct amount

<span id="page-18-7"></span>**[RS\_UCM\_00015]** UCM shall remove all unneeded data

<span id="page-18-5"></span>**[RS\_UCM\_00018]** UCM shall announce when an

<span id="page-18-4"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

Packages

associated data

Management

[\[SWS\\_UCM\\_00003\]](#page-38-4) [\[SWS\\_UCM\\_00167\]](#page-37-5) [\[SWS\\_UCM\\_00234\]](#page-41-3) [\[SWS\\_UCM\\_00235\]](#page-41-4) [\[SWS\\_UCM\\_00236\]](#page-42-3) [\[SWS\\_UCM\\_00237\]](#page-42-4) [\[SWS\\_UCM\\_00239\]](#page-45-7) [\[SWS\\_UCM\\_00278\]](#page-41-5)

[\[SWS\\_UCM\\_00022\]](#page-43-2) [\[SWS\\_UCM\\_00025\]](#page-43-3) [\[SWS\\_UCM\\_00094\]](#page-46-5) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00241\]](#page-44-3) [\[SWS\\_UCM\\_00259\]](#page-46-4) [\[SWS\\_UCM\\_00260\]](#page-49-0) [\[SWS\\_UCM\\_00280\]](#page-44-4)

[\[SWS\\_UCM\\_00018\]](#page-38-5) [\[SWS\\_UCM\\_00131\]](#page-68-1)

[\[SWS\\_UCM\\_00019\]](#page-47-1) [\[SWS\\_UCM\\_00044\]](#page-62-5) [\[SWS\\_UCM\\_00080\]](#page-48-2) [\[SWS\\_UCM\\_00081\]](#page-48-3) [\[SWS\\_UCM\\_00083\]](#page-48-4) [\[SWS\\_UCM\\_00084\]](#page-48-5) [\[SWS\\_UCM\\_00085\]](#page-49-1) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00147\]](#page-51-6) [\[SWS\\_UCM\\_00149\]](#page-48-6) [\[SWS\\_UCM\\_00150\]](#page-41-7) [\[SWS\\_UCM\\_00151\]](#page-48-7) [\[SWS\\_UCM\\_00152\]](#page-48-8) [\[SWS\\_UCM\\_00153\]](#page-48-9) [\[SWS\\_UCM\\_00154\]](#page-49-2) [\[SWS\\_UCM\\_00166\]](#page-37-6) [\[SWS\\_UCM\\_00168\]](#page-37-7) [\[SWS\\_UCM\\_00169\]](#page-37-8) [\[SWS\\_UCM\\_00258\]](#page-29-3) [\[SWS\\_UCM\\_00293\]](#page-43-4) [\[SWS\\_UCM\\_00300\]](#page-50-4) [\[SWS\\_UCM\\_00301\]](#page-51-7)

[\[SWS\\_UCM\\_00007\]](#page-31-0) [\[SWS\\_UCM\\_00008\]](#page-32-1) [\[SWS\\_UCM\\_00010\]](#page-32-2) [\[SWS\\_UCM\\_00031\]](#page-58-3) [\[SWS\\_UCM\\_00032\]](#page-60-5) [\[SWS\\_UCM\\_00087\]](#page-36-3) [\[SWS\\_UCM\\_00088\]](#page-31-1) [\[SWS\\_UCM\\_00098\]](#page-35-1) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00140\]](#page-33-2) [\[SWS\\_UCM\\_00145\]](#page-32-3) [\[SWS\\_UCM\\_00165\]](#page-37-1) [\[SWS\\_UCM\\_00166\]](#page-37-6) [\[SWS\\_UCM\\_00167\]](#page-37-5) [\[SWS\\_UCM\\_00168\]](#page-37-7) [\[SWS\\_UCM\\_00169\]](#page-37-8) [\[SWS\\_UCM\\_00206\]](#page-34-1) [\[SWS\\_UCM\\_00217\]](#page-40-5) [\[SWS\\_UCM\\_00219\]](#page-39-1) [\[SWS\\_UCM\\_00243\]](#page-34-2) [\[SWS\\_UCM\\_00272\]](#page-31-2) [\[SWS\\_UCM\\_00275\]](#page-33-3) [\[SWS\\_UCM\\_00276\]](#page-35-2) [\[SWS\\_UCM\\_00283\]](#page-36-4)

[\[SWS\\_UCM\\_00017\]](#page-40-0) [\[SWS\\_UCM\\_00044\]](#page-62-5) [\[SWS\\_UCM\\_00122\]](#page-25-2) [\[SWS\\_UCM\\_00184\]](#page-28-3) [\[SWS\\_UCM\\_00218\]](#page-40-7) [\[SWS\\_UCM\\_00219\]](#page-39-1) [\[SWS\\_UCM\\_00240\]](#page-46-2) [\[SWS\\_UCM\\_00257\]](#page-29-2) [\[SWS\\_UCM\\_00258\]](#page-29-3) [\[SWS\\_UCM\\_00261\]](#page-49-3) [\[SWS\\_UCM\\_00262\]](#page-49-4) [\[SWS\\_UCM\\_00263\]](#page-49-5) [\[SWS\\_UCM\\_00265\]](#page-48-1) [\[SWS\\_UCM\\_00273\]](#page-28-4) [\[SWS\\_UCM\\_00277\]](#page-39-2) [\[SWS\\_UCM\\_00281\]](#page-44-5)

[\[SWS\\_UCM\\_00157\]](#page-51-8) [\[SWS\\_UCM\\_00158\]](#page-51-9) [\[SWS\\_UCM\\_00270\]](#page-52-2) [\[SWS\\_UCM\\_00302\]](#page-45-6)

[\[SWS\\_UCM\\_00100\]](#page-29-4) [\[SWS\\_UCM\\_00245\]](#page-25-3)

[\[SWS\\_UCM\\_00101\]](#page-29-5) [\[SWS\\_UCM\\_00245\]](#page-25-3)

[\[SWS\\_UCM\\_00107\]](#page-43-1) [\[SWS\\_UCM\\_00111\]](#page-50-0) [\[SWS\\_UCM\\_00126\]](#page-50-1) [\[SWS\\_UCM\\_00127\]](#page-51-1) [\[SWS\\_UCM\\_00146\]](#page-51-2) [\[SWS\\_UCM\\_00155\]](#page-50-2) [\[SWS\\_UCM\\_00162\]](#page-51-3) [\[SWS\\_UCM\\_00163\]](#page-51-4) [\[SWS\\_UCM\\_00164\]](#page-51-5) [\[SWS\\_UCM\\_00260\]](#page-49-0)

[\[SWS\\_UCM\\_00103\]](#page-53-8) [\[SWS\\_UCM\\_00190\]](#page-53-6)

[\[SWS\\_UCM\\_00279\]](#page-41-6)

[\[SWS\\_UCM\\_00220\]](#page-42-5)

[\[SWS\\_UCM\\_00294\]](#page-34-8)

[\[SWS\\_UCM\\_00306\]](#page-28-2)

[\[SWS\\_UCM\\_00264\]](#page-50-3)

4

**Requirement Description Satisfied by**

update or install operation

installed or updated Software

progress of the update

Software Package data

Software Packages, updates and removal of existing Software Packages sequentially

from unexpected interruption.

underlying Operating System

updated software during activation

arbitrary previous version of an Adaptive Application or the Adaptive

5

20 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Functional Clusters

<span id="page-19-5"></span>**[RS\_UCM\_00020]** UCM shall support cancellation of an

<span id="page-19-8"></span>**[RS\_UCM\_00021]** UCM shall support atomic activation of

Clusters

<span id="page-19-6"></span>**[RS\_UCM\_00023]** UCM shall provide an interface to read

<span id="page-19-3"></span>**[RS\_UCM\_00024]** UCM shall provide an interface to read the state of UCM

<span id="page-19-4"></span>**[RS\_UCM\_00025]** UCM shall support receiving of

<span id="page-19-0"></span>**[RS\_UCM\_00026]** UCM shall process installation of new

<span id="page-19-9"></span>**[RS\_UCM\_00027]** UCM shall be able to safely recover

<span id="page-19-1"></span>**[RS\_UCM\_00028]** UCM shall support updating

<span id="page-19-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-19-7"></span>**[RS\_UCM\_00030]** UCM shall be able to verify the

<span id="page-19-10"></span>**[RS\_UCM\_00031]** UCM shall prevent installation of

Platform

Management

[\[SWS\\_UCM\\_00115\]](#page-52-3) [\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00132\]](#page-63-2) [\[SWS\\_UCM\\_00133\]](#page-63-3) [\[SWS\\_UCM\\_00134\]](#page-64-2) [\[SWS\\_UCM\\_00135\]](#page-64-3) [\[SWS\\_UCM\\_00160\]](#page-52-4) [\[SWS\\_UCM\\_00271\]](#page-52-5)

[\[SWS\\_UCM\\_00320\]](#page-100-4) [\[SWS\\_UCM\\_00321\]](#page-102-2) [\[SWS\\_UCM\\_00322\]](#page-101-3) [\[SWS\\_UCM\\_00323\]](#page-100-5) [\[SWS\\_UCM\\_00324\]](#page-102-3) [\[SWS\\_UCM\\_00325\]](#page-100-6) [\[SWS\\_UCM\\_00326\]](#page-101-4) [\[SWS\\_UCM\\_00327\]](#page-101-5)

[\[SWS\\_UCM\\_00313\]](#page-65-4) [\[SWS\\_UCM\\_00314\]](#page-65-5) [\[SWS\\_UCM\\_00315\]](#page-67-4) [\[SWS\\_UCM\\_00316\]](#page-67-5) [\[SWS\\_UCM\\_00317\]](#page-66-2) [\[SWS\\_UCM\\_00318\]](#page-66-3)

[\[SWS\\_UCM\\_00292\]](#page-52-6)

[\[SWS\\_UCM\\_00309\]](#page-58-4)

[\[SWS\\_UCM\\_00173\]](#page-58-5)

[\[SWS\\_UCM\\_00200\]](#page-37-2)

4

**Table 6.1: RequirementsTracing**

21 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Requirement Description Satisfied by**

return UCM's action history

<span id="page-20-3"></span>**[RS\_UCM\_00044]** UCM Initialization [\[SWS\\_UCM\\_00274\]](#page-54-3)

update in a vehicle across multiple Electronic Control Units

communication services for interacting with UCMs

perform any modification to the

compromised Vehicle Packages

<span id="page-20-1"></span>**[RS\_UCM\_00045]** UCM shall report production errors [\[SWS\\_UCM\\_00302\]](#page-45-6) [\[SWS\\_UCM\\_00303\]](#page-52-7)

<span id="page-20-2"></span>**[RS\_UCM\_00032]** UCM shall provide an interface to

<span id="page-20-5"></span>**[RS\_VUCM\_00035]** V-UCM shall coordinate software

<span id="page-20-6"></span>**[RS\_VUCM\_00037]** V-UCM shall ensure it is safe to

vehicle

<span id="page-20-0"></span>**[RS\_VUCM\_00039]** V-UCM shall prevent processing of

<span id="page-20-4"></span>**[RS\_VUCM\_00036]** V-UCM shall use platform

Management

Finish (from kRolledBack)

RevertProcessedSwPackages

RevertProcessedSwPackages

ProcessSwPackage [actionType == remove]

<span id="page-21-0"></span>**7 Functional specification**

ADDED PRESENT

before activation is finished.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

method call.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

finished.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

activation is finished.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-21-7"></span>Finish (from kActivated)

ProcessSwPackage

UPDATING

RevertProcessedSwPackages

Finish (from kRolledBack)

Finish (from kActivated)

**Figure 7.1: State Machine for a [Software Cluster](#page-9-1)**

The state machine in Fig. [7.1](#page-21-7) describes the life-cycle states of a [Software Cluster](#page-9-1).

<span id="page-21-2"></span>**[SWS\_UCM\_00191] [Software Cluster](#page-9-1) life-cycle state [kAdded](#page-61-4)** dA [Software](#page-9-1) [Cluster](#page-9-1) state shall be [kAdded](#page-61-4) after the [Software Cluster](#page-9-1) is successfully processed with [ProcessSwPackage](#page-71-0) method call on the [AUTOSAR Adaptive Plat](#page-8-1)[form](#page-8-1) and if it was not previously present in the [AUTOSAR Adaptive Platform](#page-8-1) and

<span id="page-21-3"></span>**[SWS\_UCM\_00192] [Software Cluster](#page-9-1) life-cycle state transition from [kAdded](#page-61-4) to [kPresent](#page-61-5)** dA [Software Cluster](#page-9-1) state shall change from [kAdded](#page-61-4) to [kPre](#page-61-5)[sent](#page-61-5) after a successful activation of a newly added [Software Cluster](#page-9-1) with [Finish](#page-69-0)

<span id="page-21-5"></span>**[SWS\_UCM\_00195] [Software Cluster](#page-9-1) life-cycle state [kUpdating](#page-61-6)** dA [Software](#page-9-1) [Cluster](#page-9-1) state shall be [kUpdating](#page-61-6) after a successful processing of the updated [Software Cluster](#page-9-1) with [ProcessSwPackage](#page-71-0) method call and before activation is

<span id="page-21-4"></span>**[SWS\_UCM\_00193] [Software Cluster](#page-9-1) life-cycle state transition from [kUpdat](#page-61-6)[ing](#page-61-6) to [kPresent](#page-61-5)** dA [Software Cluster](#page-9-1) state shall change from [kUpdating](#page-61-6) to [kPresent](#page-61-5) after a successful activation of the updated [Software Cluster](#page-9-1) with [Finish](#page-69-0) method call, or after reverting the [Software Cluster](#page-9-1) update with a [Re-](#page-72-0)

<span id="page-21-6"></span>**[SWS\_UCM\_00196] [Software Cluster](#page-9-1) life-cycle state [kRemoved](#page-61-7)** dA [Software](#page-9-1) [Cluster](#page-9-1) state shall be [kRemoved](#page-61-7) after successful completion of method [ProcessS](#page-71-0)[wPackage](#page-71-0) which involves the removal of the existed [Software Cluster](#page-9-1) and before

22 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[vertProcessedSwPackages](#page-72-0) method call.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

These states are reported with [GetSwClusterChangeInfo](#page-70-0) method.

<span id="page-21-1"></span>**7.1 Software Cluster lifecycle**

Initial

ProcessSwPackage

Management

Final

REMOVED

Finish (from kActivated)

<span id="page-22-1"></span>**[SWS\_UCM\_00194] [Software Cluster](#page-9-1) life-cycle state transition from [kRe](#page-61-7)[moved](#page-61-7) to [kPresent](#page-61-5) in case of [RevertProcessedSwPackages](#page-72-0) call** dA [Software](#page-9-1) [Cluster](#page-9-1) state shall change from [kRemoved](#page-61-7) to [kPresent](#page-61-5) after a successful call to [RevertProcessedSwPackages](#page-72-0) method in case the [Software Cluster](#page-9-1) was previously requested to be removed by [ProcessSwPackage](#page-71-0) method call.c*[\(RS\\_UCM\\_-](#page-18-0)*

<span id="page-22-5"></span>**[SWS\_UCM\_00286] [Software Cluster](#page-9-1) life-cycle state transition from [kRe](#page-61-7)[moved](#page-61-7) to [kPresent](#page-61-5) in case of [Finish](#page-69-0) call** dA [Software Cluster](#page-9-1) state shall change from [kRemoved](#page-61-7) to [kPresent](#page-61-5) after a successful call to [Finish](#page-69-0) method in case a [Software Cluster](#page-9-1) being removed has to be rolled back after a failing acti-

<span id="page-22-2"></span>**[SWS\_UCM\_00197] End of [Software Cluster](#page-9-1) life-cycle state from state [kAdded](#page-61-4) in case of [RevertProcessedSwPackages](#page-72-0) call** dA [Software Cluster](#page-9-1) shall reach the end of its life-cycle from [kAdded](#page-61-4) after a successful removal of a newly added [Software Cluster](#page-9-1) with [RevertProcessedSwPackages](#page-72-0) method call in case the [Software Cluster](#page-9-1) was previously requested to be added by [ProcessSwPackage](#page-71-0)

<span id="page-22-6"></span>**[SWS\_UCM\_00287] End of [Software Cluster](#page-9-1) life-cycle state from state [kAdded](#page-61-4) in case of [Finish](#page-69-0) call** dA [Software Cluster](#page-9-1) shall reach the end of its life-cycle from [kAdded](#page-61-4) after a successful removal of a newly added [Software Cluster](#page-9-1) with [Finish](#page-69-0) method call in case the newly added [Software Cluster](#page-9-1) has to be rolled

<span id="page-22-3"></span>**[SWS\_UCM\_00198] End of [Software Cluster](#page-9-1) life-cycle state from state [kRe](#page-61-7)[moved](#page-61-7)** dA [Software Cluster](#page-9-1) shall reach the end of its life-cycle if it is successfully removed with a [Finish](#page-69-0) method call and the [Software Cluster](#page-9-1) is in state [kRe-](#page-61-7)

<span id="page-22-4"></span>**[SWS\_UCM\_00199] Reporting of [Software Cluster](#page-9-1) reaching end of life-cycle** dAny [Software Cluster](#page-9-1) reaching the end of its life-cycle shall not be reported by

One of the declared goals of [AUTOSAR Adaptive Platform](#page-8-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-8-1), [UCM](#page-8-2) is responsible to perform software

The [UCM](#page-8-2) [Functional Cluster](#page-8-8) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-8-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-8-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-8-1), but

23 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

modifications on the machine and to retain consistency of the whole system.

*[00011\)](#page-18-0)*

vation.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

method call.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

[moved](#page-61-7).c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

[UCM](#page-8-2) any more.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-22-0"></span>**7.2 Technical Overview**

also remote clients are possible.

back after a failing activation.c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

Management

«Image»

Diagnostic «Image» Client

**Diagnostic Application as V-UCM**

Update ECU/Machine as part of vehi-

cle update through V-UCM

Server «Image»

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-8-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-8-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-8-1) and how package processing is controlled. In

As shown in Figure [7.2,](#page-23-1) whether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-8-2). The UCM Client abstracts the use case from the [UCM](#page-8-2) and forwards the data stream and sequence control commands to the [UCM](#page-8-2). Later in this document, the term [UCM](#page-8-2) Client is used to describe an [Adap](#page-8-4)[tive Application](#page-8-4) that consumes [UCM](#page-8-2) [PackageManagement](#page-68-2) services through [UCM](#page-8-2) ara::com API. Diagnostic Application and [V-UCM](#page-8-9) are two examples of such [UCM](#page-8-2)

particular [UCM](#page-8-2) does not expose diagnostic services.

Vehicle

 

Client

UCM Client (Diagnostic Application) Cloud

App B OTA

Diagnostic Manager (DM)

<span id="page-23-1"></span>**Figure 7.2: Architecture overview for diagnostic use case**

24 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Diagnostic Application as UCM**

DoIP socket

«optional»

**Client**

«optional»

«device» Adaptive ECU

> 

-

<span id="page-23-0"></span>**7.2.1 UCM Diagnostic Application**

**Client**

Purpose Update standalone ECU/Machine with-

out involvement of V-UCM

App A

 

V-UCM

-

 

«ServiceProvi... UCM

Clients.

Management

->Diagnostic App -> V-UCM

One instance per vehicle

ware Packages

**Client**

etary)

**Diagnostic Application as UCM**

Adaptive only (incl. Classic Machines

• Figure [7.2,](#page-23-1) Figure [10.1,](#page-77-2) Figure [10.2,](#page-78-1) Figure [10.3](#page-79-1) in this docu-

• Figure "Vehicle Update Architecture" in AUTOSAR\_EXP\_PlatformDesign

• Figure "Interfaces of UCM" in AUTOSAR\_EXP\_SWArchitecture

**Table 7.1: The usage of UCM Diagnostic Application**

• [Software Package](#page-9-0) transfer: A phase in which, one or several [Software](#page-9-0) [Packages](#page-9-0) are transferred from the [UCM](#page-8-2)'s Client Application to the internal buffer

• [Software Package](#page-9-0) processing: A phase in which the [UCM](#page-8-2) performs the operation ([kInstall](#page-63-4), [kUpdate](#page-63-5), [kRemove](#page-63-6)) on the relevant [SoftwareCluster](#page-94-0). For

• Activation: A phase in which the [UCM](#page-8-2) checks the dependencies of the [Soft](#page-94-0)[wareCluster](#page-94-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-94-0)s can be executed properly (via [State Management](#page-8-7)) prior to finishing the update. For further information see

25 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Artifacts handled Receives Software Packages Receives Vehicle Packages and Soft-

UCM API (Service) Package Management Vehicle Package Management

**Client**

ECUs/Machines being updated

References

Flow Diagnostic Tool -> Diagnostic Manager

Instance One instance per standalone Adaptive ECU/Machine

-> Diagnostic App -> UCM

on Adaptive ECU, if needed)

Implemented by ECU Vendor and/or OEM OEM

ment

[\[9\]](#page-10-11)

[\[7\]](#page-10-9)

The [UCM](#page-8-2) update sequence consists three different phases:

of the [UCM](#page-8-2). For further information see chapter [7.3.](#page-30-0)

<span id="page-24-0"></span>**7.2.2 Software Package Management**

further information see chapter [7.5.](#page-38-0)

chapter [7.6](#page-42-1)

Management

AUTOSAR AP R23-11

**Diagnostic Application as V-UCM**

Diagnostic Tool -> Diagnostic Manager

Any ECU (Adaptive, Classic, Propri-

• Figure "Example of V-UCM architecture overview within a vehicle" and Figure "Classic platform update with V-UCM and diagnostic tool" in [\[10\]](#page-10-12) document, Figure [10.2](#page-78-1) in this document

<span id="page-25-2"></span>**[SWS\_UCM\_00122] [Software Package](#page-9-0) utilization** dThe unit for deployment that the [UCM](#page-8-2) shall take as input is called [Software Package](#page-9-0), see [\[1\]](#page-10-3). Each [Software](#page-9-0)

• 'Sub'-[SoftwareCluster](#page-94-0) : It is a [SoftwareCluster](#page-94-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-94-0) : It is a [SoftwareCluster](#page-94-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-94-0)s, which thus

A [SoftwareCluster](#page-94-0) can be of the following categories expressed by the attribute

• APPLICATION\_LAYER: the [SoftwareCluster](#page-94-0) can be removed by UCM

• PLATFORM\_CORE: the [SoftwareCluster](#page-94-0) cannot be removed as it would break

• PLATFORM: the [SoftwareCluster](#page-94-0) is part of the platform software and can be

<span id="page-25-3"></span>**[SWS\_UCM\_00245] Software Cluster category** d[UCM](#page-8-2) shall not remove a [Soft](#page-94-0)[wareCluster](#page-94-0) that has [installationBehavior](#page-95-0) set to value [cannotBeRemoved](#page-96-0). In case of such an attempt, [UCM](#page-8-2) shall raise [ApplicationError](#page-8-10) [kSwclRemovalDe-](#page-76-0)

A [Software Package](#page-9-0) has to be modelled as a so-called [SoftwareCluster](#page-94-0) which describes the content of a [Software Package](#page-9-0) that is downloaded or uploaded to the

The term [Software Package](#page-9-0) is used for the "physical", uploadable [Software](#page-9-0) [Package](#page-9-0) that is processed by [UCM](#page-8-2) whereas the term [SoftwareCluster](#page-94-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-94-0) is define by references to all required model elements. The [SoftwareCluster](#page-94-0) and the related model elements define the content of the manifest that is part of the [Software](#page-9-0) [Package](#page-9-0). The [Software Package](#page-9-0) format and the update scope are described in

<span id="page-25-1"></span>**[SWS\_UCM\_CONSTR\_00012]**{DRAFT} dThe [SoftwareCluster](#page-94-0) aggregation of [ArtifactChecksum](#page-90-1) shall not include the uri of this same [SoftwareCluster](#page-94-0) mani-

The uri attribute in [ArtifactChecksum](#page-90-1) is referring to the artifact contained in the

26 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Package](#page-9-0) shall address a single [SoftwareCluster](#page-94-0).c*[\(RS\\_UCM\\_00026\)](#page-19-0)*

address, containing processes, executables and further elements

<span id="page-25-0"></span>**7.2.2.1 Software Package**

form a logical group.

[SoftwareCluster](#page-94-0).[category](#page-92-0) :

the system.

fest.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

[SoftwareCluster](#page-94-0).

removed

A [SoftwareCluster](#page-94-0) can act in two roles:

[nied](#page-76-0).c*[\(RS\\_UCM\\_00028,](#page-19-1) [RS\\_UCM\\_00029\)](#page-19-2)*

[AUTOSAR Adaptive Platform](#page-8-1), see [\[11\]](#page-10-13).

chapter "Content of a [Software Package](#page-9-0)" as well as in [\[9\]](#page-10-11).

Management

<span id="page-26-0"></span>**7.2.2.2 Content of a Software Package**

[ter](#page-94-0)) as the example sketched in Figure [7.3.](#page-26-2)

Software Package A

Software Package Manifest

Authentication tag

[form](#page-8-1).

Signed container

SoftwareCluster Executables

Data

Manifests

Each [Software Package](#page-9-0) addresses a single [SoftwareCluster](#page-94-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-94-0)

Software Package A

SoftwareCluster A

Signed container

Executables

Data

Manifests

Software Cluster Manifest

Software Package Manifest

Authentication tag

<span id="page-26-2"></span>Authentication tag

**Figure 7.3: [Software Package](#page-9-0) content description**

A single [Software Package](#page-9-0) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-8-4), kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive Plat-](#page-8-1)

The [Software Package](#page-9-0) manifest is recommended to be sent at the beginning in order for [UCM](#page-8-2) to have early information of for instance memory usage or streaming.

An exemplary implementation of the adaptive workflow with [Software Packages](#page-9-0) can be seen in chapter Methodology and Manifest in [\[9\]](#page-10-11). For more details on the

<span id="page-26-1"></span>**[SWS\_UCM\_00112] [Software Cluster](#page-9-1) and version** d[SoftwareCluster](#page-94-0)'s manifest shall include a name and a version following description of [StrongRevisionLa-](#page-97-0)

27 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Software Package](#page-9-0) class, you can refer to [SoftwarePackage](#page-96-1)

[belString](#page-97-0).c*[\(RS\\_UCM\\_00002\)](#page-17-1)*

Signed container

Management

<span id="page-27-2"></span>**[SWS\_UCM\_00319] Semantic versionning** d[UCM](#page-8-2) shall compute [SoftwareClus](#page-94-0)[ter](#page-94-0) dependency check comparing only MajorVersion and MinorVersion.c*[\(RS\\_UCM\\_-](#page-17-1)*

<span id="page-27-3"></span>**[SWS\_UCM\_CONSTR\_00001]** dIf any content (for instance an executable or persistent data) of an already installed [SoftwareCluster](#page-94-0) is modified by an incoming [Software Package](#page-9-0), then the version number of the incoming [SoftwareCluster](#page-94-0) indicated in the [Software Package](#page-9-0) shall be higher than the version number of the already installed [SoftwareCluster](#page-94-0).c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_-](#page-18-0)*

If the constraint is violated, an error will be raised according to [\[SWS\\_UCM\\_00103\]](#page-53-8).

A higher version number is achieved by an increment of any of the MajorVersion, the

For [SoftwareCluster](#page-94-0) dependency check [\[SWS\\_UCM\\_00319\]](#page-27-2) or [Software](#page-9-0) [Package](#page-9-0) compatibility against [UCM](#page-8-2) [\[SWS\\_UCM\\_00161\]](#page-40-1), PatchVersion and additional

If there is a need to downgrade a failing [SoftwareCluster](#page-94-0) (for instance, malfunction in the field that was not detected at activation), it will therefore be needed to repackage the same old [SoftwareCluster](#page-94-0) that was properly working with an higher version

<span id="page-27-1"></span>**[SWS\_UCM\_00130] [Software Cluster](#page-9-1) and version error** dIf [SoftwareClus](#page-94-0)[ter](#page-94-0)'s manifest does not contain any [SoftwareCluster](#page-94-0).[version](#page-96-2) following description of [StrongRevisionLabelString](#page-97-0), [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-10)

<span id="page-27-4"></span>**[SWS\_UCM\_CONSTR\_00014]**{DRAFT} **Software Package and Software Cluster shortNames** d[SoftwarePackage](#page-96-1) and the referenced [SoftwareCluster](#page-94-0) shall share the same [shortName](#page-94-1) in order to be able to compare their versions.c*[\(RS\\_UCM\\_-](#page-17-1)*

The [shortName](#page-94-1) of [SoftwareCluster](#page-94-0) is by definition unique in its context as described into TPS Manifest document [\[11\]](#page-10-13). The applicable context for a [Soft](#page-94-0)[wareCluster](#page-94-0) is the complete vehicle, otherwise there would be conflicts of [Soft](#page-94-0)[wareCluster](#page-94-0) [shortName](#page-94-1)s within a dependency model for instance. It is responsibility of integrator and tooling to make sure about [shortName](#page-94-1) uniqueness within vehicle and it is typically applied by adding information to [SoftwareCluster](#page-94-0) [shortName](#page-94-1) like uri or architectural tree position (example: VirtualMachinename-SWCLshortName

Updating and rolling back of persisted data is handled completely by the application using persistency without involvement of [UCM](#page-8-2). A detailed explanation can be found in

28 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

labels of [StrongRevisionLabelString](#page-97-0) are not considered.

[kInvalidPackageManifest](#page-75-4).c*[\(RS\\_UCM\\_00002\)](#page-17-1)*

*[00002\)](#page-17-1)*

*[00011\)](#page-18-0)*

number.

*[00002,](#page-17-1) [RS\\_UCM\\_00011\)](#page-18-0)*

or filesystemUri-SWCLshortName)

<span id="page-27-0"></span>**7.2.2.3 Applications Persisted Data**

MinorVersion, or the PatchVersion.

Management

the Persistency Specification [\[12\]](#page-10-14). An exception here is the removal of persistent data

<span id="page-28-3"></span>**[SWS\_UCM\_00184] Persistent data clean-up after Software Cluster removal** d[UCM](#page-8-2) shall remove persistent data of a removed [SoftwareCluster](#page-94-0) by using the information given in the application manifest, namely [deploymentUri](#page-93-0).[uri](#page-93-1) and [persisten](#page-93-2)[cyCentralStorageURI](#page-93-2), in order to leave the [AUTOSAR Adaptive Platform](#page-8-1) and

<span id="page-28-4"></span>**[SWS\_UCM\_00273]**{DRAFT} **Persistent data clean-up after Software Cluster update that removes a process** d[UCM](#page-8-2) shall remove persistent data of a removed process by using the information given in the execution manifest, namely [deploymentUri](#page-93-0)[.](#page-93-1) [uri](#page-93-1) and [persistencyCentralStorageURI](#page-93-2) in order to leave the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1) and the file system clean.c*[\(RS\\_UCM\\_00026,](#page-19-0) [RS\\_UCM\\_00005,](#page-17-2)*

<span id="page-28-1"></span>**[SWS\_UCM\_00305]**{DRAFT} **Persistent data uri at [Software Cluster](#page-9-1) installation** dIn the case of installation of a [Software Cluster](#page-9-1), [UCM](#page-8-2) shall create the new uris following content of execution manifest, namely [deploymentUri](#page-93-0).[uri](#page-93-1) and [per-](#page-93-2)

<span id="page-28-2"></span>**[SWS\_UCM\_00306]**{DRAFT} **Persistent data uri change at update** dIn the case of uri change of persistent storages, [UCM](#page-8-2) shall move the existing folders containing the persistent storages from the old uri to the new uri following content of execution manifest, namely [deploymentUri](#page-93-0).[uri](#page-93-1) and [persistencyCentralStorageURI](#page-93-2).c

<span id="page-28-5"></span>**[SWS\_UCM\_00329]**{DRAFT} **Activate [kPersistencyAllocationFailed](#page-75-5)** dAfter [Activate](#page-68-3) method is called and if the sum of all [Software Clusters](#page-9-1) [maximu](#page-93-3)[mAllowedSize](#page-93-3) exceeds available size defined by [maxAvailablePersistencyS](#page-98-0)[torageSpace](#page-98-0) which is reserved for persistency, then [UCM](#page-8-2) shall raise [Application-](#page-8-10)

Processes within a [SoftwareCluster](#page-94-0) can have functional dependencies toward

Dependencies are described in the [SoftwareCluster](#page-94-0) metamodel, see [\[11\]](#page-10-13). This dependency model allows to confirm for instance if there are missing or conflicting services within [Machine](#page-8-5) or within the whole vehicle, or if required libraries located in another [Software Cluster](#page-9-1) would be missing or conflicting with the being updated

The rationale is, if [UCM](#page-8-2) has to process several [Software Packages](#page-9-0), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-9-0)

29 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[sistencyCentralStorageURI](#page-93-2).c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00013\)](#page-18-3)*

[Error](#page-8-10) [kPersistencyAllocationFailed](#page-75-5).c*[\(RS\\_UCM\\_00013\)](#page-18-3)*

process but must be fulfilled before changes can be activated.

the file system clean.c*[\(RS\\_UCM\\_00026,](#page-19-0) [RS\\_UCM\\_00005,](#page-17-2) [RS\\_UCM\\_00004\)](#page-17-3)*

Persistent data can include administrative and backup data.

after a [SoftwareCluster](#page-94-0) is removed.

*[\(RS\\_UCM\\_00003,](#page-17-5) [RS\\_UCM\\_00028\)](#page-19-1)*

<span id="page-28-0"></span>**7.2.3 Runtime dependencies**

other [SoftwareCluster](#page-94-0)s.

[Software Cluster](#page-9-1).

*[RS\\_UCM\\_00004\)](#page-17-3)*

Management

At activation, [UCM](#page-8-2) is starting a session with [State Management](#page-8-7) (SM) which is requesting [Execution Management](#page-8-11) (EM) to change states of FunctionGroups (Sequence diagram 10.4). [Execution Management](#page-8-11) uses Execution Manifest which contains modelled execution dependencies. If those dependencies are not met at Verify state, [Execution Management](#page-8-11) will report an error to [State Manage-](#page-8-7)

[Software Package](#page-9-0) processed by [UCM](#page-8-2) can contain [Adaptive Applications](#page-8-4), updates to [AUTOSAR Adaptive Platform](#page-8-1) itself or to the underlying OS. Update type

<span id="page-29-1"></span>**[SWS\_UCM\_00099] Update of [Adaptive Application](#page-8-4)** d[UCM](#page-8-2) shall be able to up-

<span id="page-29-4"></span>**[SWS\_UCM\_00100]**{DRAFT} **Update of [Functional Clusters](#page-8-8)** d[UCM](#page-8-2) shall be able

<span id="page-29-5"></span>**[SWS\_UCM\_00101]**{DRAFT} **Update of Host** d[UCM](#page-8-2) shall be able to update the under-

Definition of an updatable state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into a predefined state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block

<span id="page-29-2"></span>**[SWS\_UCM\_00257] Update session** dTo confirm the system is in an updatable state, [UCM](#page-8-2) shall start an update session by calling [State Management](#page-8-7) UpdateRequest Service Interface RequestUpdateSession method after its dependency check triggered by [Activate](#page-68-3) method call successfully completes.c*[\(RS\\_UCM\\_00026,](#page-19-0) [RS\\_-](#page-17-5)*

<span id="page-29-3"></span>**[SWS\_UCM\_00258] Update session rejected** dIf [State Management](#page-8-7) UpdateRequest Service Interface RequestUpdateSession method call raises error kRejected, [UCM](#page-8-2) shall transition from [kActivating](#page-63-7) to [kReady](#page-63-8) states and [Acti](#page-68-3)[vate](#page-68-3) method call shall return [ApplicationError](#page-8-10) [kUpdateSessionRejected](#page-76-1).c

If update session could be recurrently rejected, it is up to implementer to cache the dependency check result in order to avoid unnecessary computation and compute it

During the update session, the minimum applications required for the Update process should be executed. This way system is more robust, more resources are free and user is blocked from using applications, of which failure could cause safety risk to the

30 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

to update all [Functional Clusters](#page-8-8), including [UCM](#page-8-2) itself.c*[\(RS\\_UCM\\_00028\)](#page-19-1)*

lying OS hosting the [AUTOSAR Adaptive Platform](#page-8-1).c*[\(RS\\_UCM\\_00029\)](#page-19-2)*

using functionality which might be interrupted by the update sequence.

[ment](#page-8-7) forwarding this error to [UCM](#page-8-2) which will rollback.

depends on the content of the [Software Package](#page-9-0).

date [Adaptive Applications](#page-8-4)c*[\(RS\\_UCM\\_00001\)](#page-17-4)*

*[UCM\\_00003\)](#page-17-5)*

only once.

user.

*[\(RS\\_UCM\\_00026,](#page-19-0) [RS\\_UCM\\_00024\)](#page-19-3)*

<span id="page-29-0"></span>**7.2.4 Update scope and State Management**

Management

Update of some components require a Machine reset to be performed. These components should be configured to be part of [Function Group](#page-8-12) [MachineFG](#page-8-13), as the update sequence of [Function Group](#page-8-12) [MachineFG](#page-8-13) includes a [Machine](#page-8-5) reset. [Ex](#page-8-11)[ecution Management](#page-8-11), [State Management](#page-8-7), [Communication Management](#page-8-14) and [UCM](#page-8-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on [Function Group](#page-8-12)

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each [Software Package](#page-9-0) gets its own state as soon as it is being transferred to [UCM](#page-8-2). The state machines in Fig. [7.4](#page-31-3) specify the lifecycle of a [Software Package](#page-9-0) that is transferred to and processed by [UCM](#page-8-2). During this lifecycle, a [Software Package](#page-9-0) is

The [UCM](#page-8-2) has the possibility to keep the [Software Package](#page-9-0) in [kTransferred](#page-60-6) states in case it failed and retry later: transferring [Software Package](#page-9-0) can be costly, if it is authenticated, there could be no reason to delete it if the update has not been

31 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[MachineFG](#page-8-13) can be found in [State Management](#page-8-7).

<span id="page-30-0"></span>**7.3 Transferring Software Packages**

successfully finished.

uniquely identified with an [id](#page-74-2) that [UCM](#page-8-2) provides to the client.

Management

Stored transfer blocks ?

Finish,

RevertProcessedSwPackages

RevertProcessedSwPackages

kTransferring kTransferred kProcessing

DeleteTransfer

Final

[ProcessSwPackageDone]

<span id="page-31-3"></span>**Figure 7.4: State Machine representing [Software Packages](#page-9-0) lifecycle**

<span id="page-31-0"></span>**[SWS\_UCM\_00007] Data transfer at any time** d[UCM](#page-8-2) shall provide support to transfer [Software Packages](#page-9-0) at any time when [UCM](#page-8-2) is running. Transferring is decoupled from the [UCM](#page-8-2) Package Management states.c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4)*

<span id="page-31-2"></span>**[SWS\_UCM\_00272]**{DRAFT} **Transfer block size** d[TransferStart](#page-74-3) shall return [blockSize](#page-74-4) parameter to indicate the maximum block size (unit: bytes, as defined by [maxBlockSize](#page-97-1)) to be allowed to transfer in one [TransferData](#page-72-1) method call.c

The block size should be aligned to flashing capability in case of Classic Platform

<span id="page-31-1"></span>**[SWS\_UCM\_00088] Preparation of data transfer** dData transfer shall be prepared with the method [TransferStart](#page-74-3). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-8-2) assigns an [id](#page-74-2) for the [Software](#page-9-0) [Package](#page-9-0) to be transferred.c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

32 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

DeleteTransfer

[transfer blocks not stored]

[transfer blocks not stored]

ProcessSwPackage

Cancel

Initial

TransferExit

TransferStart

[TransferCompleted]

[transfer blocks stored] [transfer blocks not stored]

DeleteTransfer

kProcessingStream

*[RS\\_UCM\\_00025\)](#page-19-4)*

*[\(RS\\_UCM\\_00025\)](#page-19-4)*

capability for instance.

RevertProcessedSwPackages,

ProcessedSwPackageCancelled

TransferData, TransferExit

Stored transfer blocks ?

Transfer Completed ?

[TransferNotCompleted]

TransferData

ProcessSwPackage

Management

kProcessed

[ProcessSwPackageDone]

While a [Software Package](#page-9-0) is being transferred, if [UCM](#page-8-2) receives a subsequent [TransferStart](#page-74-3) call targeting another [Software Package](#page-9-0), [UCM](#page-8-2) should make sure that the sum of the size of both [Software Package](#page-9-0)s (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-8-2) buffer. Otherwise, the [TransferStart](#page-74-3) should raise the [ApplicationError](#page-8-10) [kInsufficient-](#page-75-6)[Memory](#page-75-6) and the newly requested transmission should be rejected as described above.

<span id="page-32-1"></span>**[SWS\_UCM\_00008] Executing the data transfer** dAfter successful call of [Trans](#page-74-3)[ferStart](#page-74-3) method, the transmission of the [Software Package](#page-9-0) block-wise shall be supported by the method [TransferData](#page-72-1).c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_-](#page-19-4)*

<span id="page-32-3"></span>**[SWS\_UCM\_00145] Sequential order of data transfer** dThe method [Transfer-](#page-72-1)[Data](#page-72-1) shall support the parameter [blockCounter](#page-72-2) that shall start with 0x01 and be incremented by one for each subsequent block.c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4)*

<span id="page-32-2"></span>**[SWS\_UCM\_00010] End of data transfer** dAfter transmission of a [Software Pack](#page-9-0)[age](#page-9-0) is completed, the transmission can be finished with method [TransferExit](#page-73-0).c

[Software Package](#page-9-0) contains authentication and integrity tags, which are used during

<span id="page-32-5"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel** dHandling of multiple data

If [UCM](#page-8-2) provide enough buffering resources for [Software Packages](#page-9-0), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1)) of [Software Packages](#page-9-0) described by the state [kProcessing](#page-63-9) is

<span id="page-32-4"></span>**[SWS\_UCM\_00021] Deleting transferred [Software Packages](#page-9-0)** d[UCM](#page-8-2) shall provide a method [DeleteTransfer](#page-69-1) that shall delete the targeted [Software Package](#page-9-0) and free the resources reserved to store that [Software Package](#page-9-0).c*[\(RS\\_UCM\\_00018\)](#page-18-5)*

<span id="page-32-0"></span>**[SWS\_UCM\_00069]**{OBSOLETE} **Report information on [Software Packages](#page-9-0)** [d](#page-8-2) [UCM](#page-8-2) shall provide a method [GetSwPackages](#page-70-1) of the interface service [PackageMan](#page-68-2)[agement](#page-68-2) to provide the [Software Packages](#page-9-0)' identifiers, names, versions, states, consecutive bytes received and consecutive blocks received.c*[\(RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-17-1)*

At the invocation of method [GetSwPackages](#page-70-1) of the service interface [PackageMan](#page-68-2)[agement](#page-68-2), [UCM](#page-8-2) returns the [Software Packages](#page-9-0)' identifiers, names, versions, states,

If [Software Package](#page-9-0) is in [kTransferring](#page-60-7) state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-70-1)[Packages](#page-70-1) should return empty values except for TransferID, ConsecutiveBytesRe-

33 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

the transfer sequence to authenticate the content of the [Software Package](#page-9-0).

transfers in parallel shall be supported by [UCM](#page-8-2).c*[\(RS\\_UCM\\_00019\)](#page-18-4)*

consecutive bytes received and consecutive blocks received.

ceived and ConsecutiveBlocksReceived at this particular state.

*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

*[UCM\\_00025\)](#page-19-4)*

*[RS\\_UCM\\_00025\)](#page-19-4)*

further detailed in Sect. [7.5.](#page-38-0)

*[UCM\\_00002\)](#page-17-1)*

Management

<span id="page-33-4"></span>**[SWS\_UCM\_00216] Validity of TransferId** dThe TransferId of a [Software Package](#page-9-0) shall be invalidated for further use when it reaches final lifecycle state.c*[\(RS\\_UCM\\_-](#page-18-4)*

<span id="page-33-2"></span>**[SWS\_UCM\_00140] [UCM](#page-8-2) insufficient memory** d[TransferStart](#page-74-3) method shall raise the [ApplicationError](#page-8-10) [kInsufficientMemory](#page-75-6) if the [UCM](#page-8-2) buffer has not enough resources to store the corresponding [Software Package](#page-9-0).c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_-](#page-18-4)*

[TransferData](#page-72-1) executes the following checks. It is recommended to follow the speci-

<span id="page-33-3"></span>**[SWS\_UCM\_00275]**{DRAFT} **[TransferData](#page-72-1) error handling order** d[Transfer-](#page-72-1)[Data](#page-72-1) method shall check the following error conditions and return the respective error

34 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*[00019\)](#page-18-4)*

fied order.

code.

<span id="page-33-0"></span>**7.3.1 Error handling in TransferStart**

<span id="page-33-1"></span>**7.3.2 Error handling in TransferData**

*[UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

1. [\[SWS\\_UCM\\_00208\]](#page-34-7)

2. [\[SWS\\_UCM\\_00203\]](#page-34-6)

3. [\[SWS\\_UCM\\_00204\]](#page-34-4)

4. [\[SWS\\_UCM\\_00243\]](#page-34-2)

5. [\[SWS\\_UCM\\_00205\]](#page-34-5)

6. [\[SWS\\_UCM\\_00206\]](#page-34-1)

7. [\[SWS\\_UCM\\_00289\]](#page-34-3)

8. [\[SWS\\_UCM\\_00207\]](#page-34-0)

9. [\[SWS\\_UCM\\_00294\]](#page-34-8)

10. [\[SWS\\_UCM\\_00098\]](#page-35-1)

11. [\[SWS\\_UCM\\_00092\]](#page-36-1)

12. [\[SWS\\_UCM\\_00245\]](#page-25-3)

13. [\[SWS\\_UCM\\_00103\]](#page-53-8)

c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

[TransferStart](#page-74-3) allocates resources for the client transfer.

Management

<span id="page-34-7"></span>**[SWS\_UCM\_00208] [TransferData](#page-72-1) OperationNotPermitted** dCalling [Transfer-](#page-72-1)[Data](#page-72-1) after calling [TransferExit](#page-73-0) for a specific TransferId shall raise the error [Ap-](#page-8-10)

<span id="page-34-6"></span>**[SWS\_UCM\_00203] [TransferData](#page-72-1) InvalidTransferId** d[TransferData](#page-72-1) shall raise the error [ApplicationError](#page-8-10) [kInvalidTransferId](#page-75-8) in case an invalid TransferId (An ID that was not initiated by [TransferStart](#page-74-3) or marked invalid by [DeleteTrans-](#page-69-1)

<span id="page-34-4"></span>**[SWS\_UCM\_00204] [TransferData](#page-72-1) IncorrectBlock** d[TransferData](#page-72-1) shall raise [ApplicationError](#page-8-10) [kIncorrectBlock](#page-75-9) upon receipt of a block counter value that is successfully transmitted to [UCM](#page-8-2) before or upon receipt of an unexpected block counter

<span id="page-34-2"></span>**[SWS\_UCM\_00243] Too big block size received by UCM** dIn the case the received block size with [TransferData](#page-72-1) exceeds the block size returned by [Trans](#page-74-3)[ferStart](#page-74-3) for the same TransferId, [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-10) [kIn-](#page-75-10)

<span id="page-34-5"></span>**[SWS\_UCM\_00205] [TransferData](#page-72-1) IncorrectSize** dIn case the transferred Software package size exceeds the provided size in [TransferStart](#page-74-3), [TransferData](#page-72-1) shall raise [ApplicationError](#page-8-10) [kIncorrectSize](#page-75-11)c*[\(RS\\_UCM\\_00014,](#page-18-6) [RS\\_UCM\\_00019\)](#page-18-4)*

<span id="page-34-1"></span>**[SWS\_UCM\_00206] [TransferData](#page-72-1) InsufficientMemory** d[TransferData](#page-72-1) shall raise the error [ApplicationError](#page-8-10) [kInsufficientMemory](#page-75-6) if resources to store the [Software Package](#page-9-0) ceased to exist during the transfer operation.c*[\(RS\\_UCM\\_-](#page-18-3)*

<span id="page-34-3"></span>**[SWS\_UCM\_00289]**{DRAFT} **[TransferData](#page-72-1) TransferFailed** d[TransferData](#page-72-1) shall raise the error [ApplicationError](#page-8-10) [kTransferFailed](#page-76-2) if [UCM](#page-8-2) cannot persist trans-

<span id="page-34-0"></span>**[SWS\_UCM\_00207]**{DRAFT}**[TransferData](#page-72-1) BlockInconsistent** dIf [UCM](#page-8-2) checks consistency of Block for each [TransferData](#page-72-1), [UCM](#page-8-2) shall raise the error [Application-](#page-8-10)[Error](#page-8-10) [kBlockInconsistent](#page-75-12) in case Consistency check for transferred block fails.c

The [kBlockInconsistent](#page-75-12) error is intended to be used by the Flashing Adapter. The Flashing Adapter can calculate additional consistency information for each block internally, e.g. a CRC32 checksum. It can then use UDS protocol to send block data and checksum to the target ECU. In case checksum verification fails, the Flashing Adapter can report the [kBlockInconsistent](#page-75-12) error to the [V-UCM](#page-8-9) or diagnostic client

As described in section [7.2.2.2](#page-26-0) and [\[11\]](#page-10-13), each [Software Package](#page-9-0) has an authentication tag [CryptoServiceCertificate](#page-90-2) which protects integrity and authenticity. Therefore additional consistency check information is not needed. If authentication

<span id="page-34-8"></span>**[SWS\_UCM\_00294]**{DRAFT} **Unsupported package format for UCM** dIn the case the [Software Package](#page-9-0) archiving format is not supported, UCM [TransferData](#page-72-1)

35 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

check fails, [kAuthenticationFailed](#page-75-13) error is intended to be used instead.

[correctBlockSize](#page-75-10).c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00014,](#page-18-6) [RS\\_UCM\\_00025\)](#page-19-4)*

[plicationError](#page-8-10) [kOperationNotPermitted](#page-75-7)c*[\(RS\\_UCM\\_00019\)](#page-18-4)*

[fer](#page-69-1)) is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-18-4)*

value.c*[\(RS\\_UCM\\_00014,](#page-18-6) [RS\\_UCM\\_00019\)](#page-18-4)*

*[00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

ferred block.c*[\(RS\\_UCM\\_00013\)](#page-18-3)*

*[\(RS\\_UCM\\_00012\)](#page-18-1)*

application.

Management

method shall return [ApplicationError](#page-8-10) [kUnsupportedPackageFormat](#page-76-3).c*[\(RS\\_-](#page-19-4)*

<span id="page-35-1"></span>**[SWS\_UCM\_00098]**{DRAFT} **[Software Package](#page-9-0) Authentication failure** d[UCM](#page-8-2) shall raise the [ApplicationError](#page-8-10) [kAuthenticationFailed](#page-75-13), if the [Software](#page-9-0) [Package](#page-9-0) authentication check fails.c*[\(RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_-](#page-19-4)*

This error can happen when [TransferData](#page-72-1), [TransferExit](#page-73-0) and [ProcessSwPack](#page-71-0)[age](#page-71-0) methods are called. When [kAuthenticationFailed](#page-75-13) error is raised, it is up to client to decide if a [DeleteTransfer](#page-69-1) will be called or not. The behaviour may vary

[TransferData](#page-72-1) checks the package version format in accordance to

[TransferData](#page-72-1) checks if the [Software Cluster](#page-9-1) to be removed has attribute [in](#page-95-0)[stallationBehavior](#page-95-0) set to [cannotBeRemoved](#page-96-0). If this is the case, [UCM](#page-8-2) shall not

[TransferData](#page-72-1) checks if the [Software Cluster](#page-9-1) version being updated is older than currently present in [Machine](#page-8-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-53-8) ([kOldVer-](#page-75-15)

<span id="page-35-2"></span>**[SWS\_UCM\_00276]**{DRAFT} **[TransferExit](#page-73-0) error handling order** d[Transfer-](#page-73-0)[Exit](#page-73-0) method shall check the following error conditions and return the respective error

36 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

depending on the life cycle, meaning R&D phase or on the field phase.

[\[SWS\\_UCM\\_00161\]](#page-40-1) ([kIncompatiblePackageVersion](#page-75-14)).

remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-25-3).

<span id="page-35-0"></span>**7.3.3 Error handling in TransferExit**

1. [\[SWS\\_UCM\\_00148\]](#page-36-5)

2. [\[SWS\\_UCM\\_00212\]](#page-36-6)

3. [\[SWS\\_UCM\\_00087\]](#page-36-3)

4. [\[SWS\\_UCM\\_00294\]](#page-34-8)

5. [\[SWS\\_UCM\\_00098\]](#page-35-1)

6. [\[SWS\\_UCM\\_00092\]](#page-36-1)

7. [\[SWS\\_UCM\\_00161\]](#page-40-1)

8. [\[SWS\\_UCM\\_00213\]](#page-36-2)

9. [\[SWS\\_UCM\\_00245\]](#page-25-3)

10. [\[SWS\\_UCM\\_00103\]](#page-53-8)

c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

*[UCM\\_00025\)](#page-19-4)*

*[00025\)](#page-19-4)*

[sion](#page-75-15)).

code.

Management

<span id="page-36-5"></span>**[SWS\_UCM\_00148] Transfer sequence order** dCalling [TransferExit](#page-73-0) without calling [TransferData](#page-72-1) at least once or after [TransferExit](#page-73-0) is called for a specific TransferID, shall raise the [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7).c*[\(RS\\_-](#page-18-4)*

<span id="page-36-6"></span>**[SWS\_UCM\_00212] [TransferExit](#page-73-0) InvalidTransferId** dTransferExit shall raise the error [ApplicationError](#page-8-10) [kInvalidTransferId](#page-75-8) in case an invalid TransferId is

<span id="page-36-3"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred** dWhen [Transfer-](#page-73-0)[Exit](#page-73-0) method is called, [UCM](#page-8-2) shall check if all blocks of the [Software Package](#page-9-0) have been transferred according to the [size](#page-74-5) parameter of [TransferStart](#page-74-3). If not [UCM](#page-8-2) shall return [ApplicationError](#page-8-10) [kInsufficientData](#page-75-16).c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_-](#page-18-4)*

[TransferExit](#page-73-0) checks if the [Software Package](#page-9-0) archiving format is supported in

[TransferExit](#page-73-0) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-35-1) ([kAu-](#page-75-13)

<span id="page-36-1"></span>**[SWS\_UCM\_00092] Software Package integrity** dWhen [TransferData](#page-72-1) or [Trans](#page-73-0)[ferExit](#page-73-0) method is called, [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-10) [kPackageIn](#page-75-17)[consistent](#page-75-17) if the [Software Package](#page-9-0) [integrity check](#page-8-15) fails. This Software Package integrity check may be realized by the [UCM](#page-8-2) via a Software Package Checksum

[TransferExit](#page-73-0) checks the package version format in accordance to

<span id="page-36-2"></span>**[SWS\_UCM\_00213] [TransferExit](#page-73-0) [kInvalidPackageManifest](#page-75-4)** d[Transfer-](#page-73-0)[Exit](#page-73-0) shall raise the error [ApplicationError](#page-8-10) [kInvalidPackageManifest](#page-75-4) upon

[TransferExit](#page-73-0) checks if the [Software Cluster](#page-9-1) to be removed has attribute [in](#page-95-0)[stallationBehavior](#page-95-0) set to [cannotBeRemoved](#page-96-0). If this is the case, [UCM](#page-8-2) shall not

[TransferExit](#page-73-0) checks if the [Software Cluster](#page-9-1) version being updated is older than currently present in [Machine](#page-8-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-53-8) ([kOldVer-](#page-75-15)

<span id="page-36-4"></span>**[SWS\_UCM\_00283]**{DRAFT} **[DeleteTransfer](#page-69-1) error handling order** d[Delete-](#page-69-1)[Transfer](#page-69-1) method shall check the following error conditions and return the respective

37 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

accordance to [\[SWS\\_UCM\\_00294\]](#page-34-8) ([kUnsupportedPackageFormat](#page-76-3)).

check or via other mechanisms.c*[\(RS\\_UCM\\_00012,](#page-18-1) [RS\\_UCM\\_00006\)](#page-17-6)*

[\[SWS\\_UCM\\_00161\]](#page-40-1) ([kIncompatiblePackageVersion](#page-75-14)).

receival of an invalid manifest.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-25-3).

<span id="page-36-0"></span>**7.3.4 Error handling in DeleteTransfer**

*[UCM\\_00019\)](#page-18-4)*

sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-18-4)*

*[00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

[thenticationFailed](#page-75-13)).

[sion](#page-75-15)).

error code.

1. [\[SWS\\_UCM\\_00214\]](#page-37-3)

Management

2. [\[SWS\\_UCM\\_00215\]](#page-37-4)

*[UCM\\_00025\)](#page-19-4)*

*[00006\)](#page-17-6)*

c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

ferId is sent by the client.c*[\(RS\\_UCM\\_00019\)](#page-18-4)*

The following requirements apply for this use case.

called.c*[\(RS\\_UCM\\_00024,](#page-19-3) [RS\\_UCM\\_00025\)](#page-19-4)*

[DeleteTransfer](#page-69-1) checks if the supplied parameter TransferId is valid.

[ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7).c*[\(RS\\_UCM\\_00019\)](#page-18-4)*

<span id="page-37-0"></span>**7.4 Processing of Software Packages from a stream**

state [kProcessingStream](#page-60-8).c*[\(RS\\_UCM\\_00024,](#page-19-3) [RS\\_UCM\\_00025\)](#page-19-4)*

[age](#page-9-0) in state [kProcessingStream](#page-60-8).c*[\(RS\\_UCM\\_00020,](#page-19-5) [RS\\_UCM\\_00025\)](#page-19-4)*

<span id="page-37-3"></span>**[SWS\_UCM\_00214] [DeleteTransfer](#page-69-1) InvalidTransferId** d[DeleteTransfer](#page-69-1) shall raise the error [ApplicationError](#page-8-10) [kInvalidTransferId](#page-75-8) in case an invalid Trans-

<span id="page-37-4"></span>**[SWS\_UCM\_00215] [DeleteTransfer](#page-69-1) OperationNotPermitted** dCalling [Delete-](#page-69-1)[Transfer](#page-69-1) during processing or during the processing stream shall raise the error

It is also possible to process a [Software Package](#page-9-0) while the transfer is still ongoing.

<span id="page-37-1"></span>**[SWS\_UCM\_00165] Processing from stream** dThe UCM may support calling [ProcessSwPackage](#page-71-0) directly from stream without waiting to receive the [Software](#page-9-0) [Package](#page-9-0) completely.c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00003,](#page-17-5) [RS\\_UCM\\_00004,](#page-17-3) [RS\\_-](#page-19-4)*

<span id="page-37-6"></span>**[SWS\_UCM\_00166] Processing from stream state** dIf UCM supports processing from stream and is in state [kIdle](#page-62-6) or [kReady](#page-63-8), the method [ProcessSwPackage](#page-71-0) for a [Software Package](#page-9-0) in state [kTransferring](#page-60-7) shall set this [Software Package](#page-9-0) to

<span id="page-37-5"></span>**[SWS\_UCM\_00167]**{DRAFT} **Cancelling streamed packages** dWhen [Cancel](#page-68-4) is called, [UCM](#page-8-2) shall remove all temporary and processed data of a [Software Pack-](#page-9-0)

<span id="page-37-7"></span>**[SWS\_UCM\_00168] Transferring while processing from stream** d[Software](#page-9-0) [Package](#page-9-0) state shall remain in [kProcessingStream](#page-60-8) when [TransferData](#page-72-1) is

<span id="page-37-8"></span>**[SWS\_UCM\_00169] Finishing transfer while processing from stream** d[Software](#page-9-0) [Package](#page-9-0) state shall be set to [kProcessed](#page-60-9) when [TransferExit](#page-73-0) is called and the [Software Package](#page-9-0) is completely processed.c*[\(RS\\_UCM\\_00024,](#page-19-3) [RS\\_UCM\\_00025\)](#page-19-4)*

<span id="page-37-2"></span>**[SWS\_UCM\_00200] Failing authentication** d[UCM](#page-8-2) shall delete the [Software Pack](#page-9-0)[age](#page-9-0) and its related data processed by [ProcessSwPackage](#page-71-0) call if authentication is failing at [TransferExit](#page-73-0) or [ProcessSwPackage](#page-71-0) call.c*[\(RS\\_VUCM\\_00039,](#page-20-0) [RS\\_UCM\\_-](#page-17-6)*

38 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-38-0"></span>**7.5 Processing Software Packages**

date (process/activate).

*[00001,](#page-17-4) [RS\\_UCM\\_00004\)](#page-17-3)*

*[UCM\\_00004\)](#page-17-3)*

*[UCM\\_00023\)](#page-19-6)*

(0x00 ... 0x64).

used for it.c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

[cessSwPackage](#page-71-0).c*[\(RS\\_UCM\\_00008\)](#page-17-7)*

In contrast to package transmission, only one [Software Package](#page-9-0) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-9-0) to describe the tasks [UCM](#page-8-2) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-8-2) is the same in any case. For an update of an existing application, the [Software Package](#page-9-0) can contain only partial data, e.g. just an updated version of the execution manifest. Any [UCM](#page-8-2) Client need to confirm that [UCM](#page-8-2) is in [kIdle](#page-62-6) [CurrentStatus](#page-68-5) state before starting any up-

<span id="page-38-1"></span>**[SWS\_UCM\_00001]**{OBSOLETE} **Starting the package processing** d[UCM](#page-8-2) shall provide a method [ProcessSwPackage](#page-71-0) to process transferred [Software Package](#page-9-0). [id](#page-71-1) corresponding to [Software Package](#page-9-0) shall be provided for this method.c*[\(RS\\_UCM\\_-](#page-17-4)*

At the invocation of method [ProcessSwPackage](#page-71-0), [UCM](#page-8-2) processes transferred [Soft-](#page-9-0)

<span id="page-38-2"></span>**[SWS\_UCM\_00137] Processing several update [Software Packages](#page-9-0)** d[UCM](#page-8-2) shall support processing of several [Software Packages](#page-9-0), not in parallel, by calling method [ProcessSwPackage](#page-71-0) several times in sequence.c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_-](#page-17-3)*

<span id="page-38-5"></span>**[SWS\_UCM\_00018]**{OBSOLETE} **Providing Progress Information** d[UCM](#page-8-2) shall provide a method [GetSwProcessProgress](#page-71-2) to query the progress of executing the [Pro](#page-71-0)[cessSwPackage](#page-71-0) method call for provided TransferId. Parameter [progress](#page-71-3) shall be set to a value representing the progress between 0% and 100% (0x00 ... 0x64).c*[\(RS\\_-](#page-19-6)*

At the invocation of method [GetSwProcessProgress](#page-71-2), [UCM](#page-8-2) returns the progress of executing the [ProcessSwPackage](#page-71-0) method call for provided TransferId. Parameter [progress](#page-71-3) will be set to a value representing the progress between 0% and 100%

<span id="page-38-4"></span>**[SWS\_UCM\_00003] Cancelling the package processing** dOn call of [Cancel](#page-68-4) method, [UCM](#page-8-2) shall abort the running package processing task, undo the changes to the [Software Cluster](#page-9-1) for which processing started and free the reserved resources

<span id="page-38-3"></span>**[SWS\_UCM\_00024] Revert all processed [Software Packages](#page-9-0)** d[UCM](#page-8-2) shall provide a method [RevertProcessedSwPackages](#page-72-0) to revert all changes done with [Pro-](#page-71-0)

39 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[ware Package](#page-9-0) with [id](#page-71-1) argument corresponding to this [Software Package](#page-9-0).

During package processing, the progress is provided.

Management

The main difference between a [RevertProcessedSwPackages](#page-72-0) and a [Rollback](#page-72-3) is that the former can only be performed before the successful activation of the targeted [Software Package](#page-9-0)(s) while the latter can only be performed after such activation.

Depending on the capabilities of [UCM](#page-8-2) and of the updated target, [RevertPro](#page-72-0)[cessedSwPackages](#page-72-0) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-71-0). [Cancel](#page-68-4) is also used to revert the changes of the [Software](#page-9-0) [Package](#page-9-0) for which processing started by [ProcessSwPackage](#page-71-0) method call and identified by TransferId. For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a [Software](#page-9-0)

<span id="page-39-2"></span>**[SWS\_UCM\_00277]**{DRAFT} **[ProcessSwPackage](#page-71-0) error handling order** d[Pro](#page-71-0)[cessSwPackage](#page-71-0) method shall check the following error conditions and return the re-

<span id="page-39-1"></span>**[SWS\_UCM\_00219] [ProcessSwPackage](#page-71-0) OperationNotPermitted** d[ProcessSw-](#page-71-0)[Package](#page-71-0) shall raise the error [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) in case the processing of the specified [Software Package](#page-9-0) is already done.c*[\(RS\\_-](#page-19-4)*

40 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Package](#page-9-0) to restore a stable version of the application.

spective error code.

1. [\[SWS\\_UCM\\_00219\]](#page-39-1)

2. [\[SWS\\_UCM\\_00017\]](#page-40-0)

3. [\[SWS\\_UCM\\_00218\]](#page-40-7)

4. [\[SWS\\_UCM\\_00098\]](#page-35-1)

5. [\[SWS\\_UCM\\_00161\]](#page-40-1)

6. [\[SWS\\_UCM\\_00029\]](#page-40-3)

7. [\[SWS\\_UCM\\_00285\]](#page-40-6)

8. [\[SWS\\_UCM\\_00231\]](#page-40-2)

9. [\[SWS\\_UCM\\_00217\]](#page-40-5)

10. [\[SWS\\_UCM\\_00267\]](#page-40-4)

11. [\[SWS\\_UCM\\_00104\]](#page-41-2)

12. [\[SWS\\_UCM\\_00245\]](#page-25-3)

13. [\[SWS\\_UCM\\_00103\]](#page-53-8)

14. [\[SWS\\_UCM\\_00150\]](#page-41-7)

*[UCM\\_00025,](#page-19-4) [RS\\_UCM\\_00026\)](#page-19-0)*

c*[\(RS\\_UCM\\_00026\)](#page-19-0)*

<span id="page-39-0"></span>**7.5.1 Error handling during Processing Software Packages**

Management

<span id="page-40-0"></span>**[SWS\_UCM\_00017] Sequential [Software Package](#page-9-0) Processing** dOnce method [ProcessSwPackage](#page-71-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-8-10) [kServiceBusy](#page-76-4) as long as [CurrentSta](#page-68-5)[tus](#page-68-5) is different than [kProcessing](#page-63-9).c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00003,](#page-17-5) [RS\\_UCM\\_-](#page-19-0)*

<span id="page-40-7"></span>**[SWS\_UCM\_00218] [ProcessSwPackage](#page-71-0) InvalidTransferId** d[ProcessSwPackage](#page-71-0) shall raise the error [ApplicationError](#page-8-10) [kInvalidTransferId](#page-75-8) in case an invalid

[ProcessSwPackage](#page-71-0) checks authentication in accordance to [\[SWS\\_UCM\\_00098\]](#page-35-1) [\(](#page-75-13)

<span id="page-40-1"></span>**[SWS\_UCM\_00161] Check Software Package version compatibility against [UCM](#page-8-2) version** dAt ProcessSwPackage, TransferData or TransferExit calls, UCM shall raise [ApplicationError](#page-8-10) [kIncompatiblePackageVersion](#page-75-14) if the MajorVersion and MinorVersion of [minimumSupportedUcmVersion](#page-96-3) attribute of the [Software Package](#page-9-0) is less than the current MajorVersion and MinorVersion of [UCM](#page-8-2) as available in [version](#page-97-2)

The [Software Package](#page-9-0) is generated by a tooling including a packager which version could not match with the [UCM](#page-8-2) version, leading to manifest interpretation issues for

<span id="page-40-3"></span>**[SWS\_UCM\_00029] Consistency Check of Manifest** d[UCM](#page-8-2) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [ApplicationError](#page-8-10) [kInvalidPackageManifest](#page-75-4) if it finds discrepancies there.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

<span id="page-40-6"></span>**[SWS\_UCM\_00285]**{DRAFT} **Removing or updating a [Software Cluster](#page-9-1) not existing in the [Machine](#page-8-5)** dIf a [Software Package](#page-9-0)'s action is to remove or update a [Software Cluster](#page-9-1) that is not at one of the states [kPresent](#page-61-5), [kRemoved](#page-61-7), [kUpdat](#page-61-6)[ing](#page-61-6) and [kAdded](#page-61-4), [UCM](#page-8-2) shall raise [ApplicationError](#page-8-10) [kSoftwareClusterMiss-](#page-76-5)

<span id="page-40-2"></span>**[SWS\_UCM\_00231]**{DRAFT} **[ProcessSwPackage](#page-71-0) IncompatibleDelta** dProcessSwPackage shall raise the error [ApplicationError](#page-8-10) [kIncompati](#page-75-18)[bleDelta](#page-75-18) if [deltaPackageApplicableVersion](#page-96-4) is different from the currently

<span id="page-40-5"></span>**[SWS\_UCM\_00217]**{DRAFT} **[ProcessSwPackage](#page-71-0) InsufficientMemory** d[Pro](#page-71-0)[cessSwPackage](#page-71-0) method shall raise the [ApplicationError](#page-8-10) [kInsufficientMem](#page-75-6)[ory](#page-75-6) if the UCM buffer has not enough resources to process the corresponding [Soft-](#page-9-0)

<span id="page-40-4"></span>**[SWS\_UCM\_00267]**{DRAFT} **Error when checksum is not recognised at processing time** dIf checksum attribute of [ArtifactChecksum](#page-90-1) or CryptoProvider are not recognised, [UCM](#page-8-2) shall raise the [ApplicationError](#page-8-10) [kInvalidChecksumDescrip-](#page-75-19)

41 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

installed [version](#page-96-2) of the referenced [SoftwareCluster](#page-94-0).c*[\(RS\\_UCM\\_00007\)](#page-17-8)*

[ing](#page-76-5) when [ProcessSwPackage](#page-71-0) is called.c*[\(RS\\_UCM\\_00015\)](#page-18-7)*

[ware Package](#page-9-0).c*[\(RS\\_UCM\\_00013,](#page-18-3) [RS\\_UCM\\_00025\)](#page-19-4)*

TransferId is sent by the client.c*[\(RS\\_UCM\\_00026\)](#page-19-0)*

[kAuthenticationFailed](#page-75-13))

attribute.c*[\(RS\\_UCM\\_00007\)](#page-17-8)*

[tion](#page-75-19).c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

*[00026\)](#page-19-0)*

instance.

Management

<span id="page-41-2"></span>**[SWS\_UCM\_00104] Integrity Check of processed Package** d[UCM](#page-8-2) shall raise the [Ap](#page-8-10)[plicationError](#page-8-10) [kProcessedSoftwarePackageInconsistent](#page-76-6) if [integrity](#page-8-15)

This operation is realized by the [UCM](#page-8-2) to verify that it did not corrupt any files during the processing. This [integrity check](#page-8-15) is vendor specific and may be realized by the

[ProcessSwPackage](#page-71-0) checks if the [Software Cluster](#page-9-1) to be removed has attribute [installationBehavior](#page-95-0) set to [cannotBeRemoved](#page-96-0). If this is the case, [UCM](#page-8-2) shall

[ProcessSwPackage](#page-71-0) checks if the [Software Cluster](#page-9-1) version being updated is older than currently present in [Machine](#page-8-5) in accordance to [\[SWS\\_UCM\\_00103\]](#page-53-8) ([kOld-](#page-75-15)

<span id="page-41-7"></span>**[SWS\_UCM\_00150] Cancellation of a Software Package processing** d[ProcessS](#page-71-0)[wPackage](#page-71-0) method shall raise the [ApplicationError](#page-8-10) [kProcessSwPackageCan](#page-76-7)[celled](#page-76-7) if the [Cancel](#page-68-4) method has been called during the processing of a [Software](#page-9-0)

<span id="page-41-5"></span>**[SWS\_UCM\_00278] [Cancel](#page-68-4) error handling order** d[Cancel](#page-68-4) method shall check the

<span id="page-41-3"></span>**[SWS\_UCM\_00234] [Cancel](#page-68-4) OperationNotPermitted** dCancel shall raise the error [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) in case the targeted [Software](#page-9-0) [Package](#page-9-0) processing has not yet started or has been already finished.c*[\(RS\\_UCM\\_-](#page-19-5)*

<span id="page-41-4"></span>**[SWS\_UCM\_00235] [Cancel](#page-68-4) InvalidTransferId** dCancel shall raise the error [Appli](#page-8-10)[cationError](#page-8-10) [kInvalidTransferId](#page-75-8) in case an invalid TransferId is sent by the

<span id="page-41-6"></span>**[SWS\_UCM\_00279] [RevertProcessedSwPackages](#page-72-0) error handling order** d[Re](#page-72-0)[vertProcessedSwPackages](#page-72-0) method shall check the following error conditions and

42 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

following error conditions and return the respective error code.

<span id="page-41-1"></span>**7.5.3 Error handling for RevertProcessedSwPackages**

[check](#page-8-15) of the processed [Software Packages](#page-9-0) fails.c*[\(RS\\_UCM\\_00012\)](#page-18-1)*

[UCM](#page-8-2) by checking the payload Checksum or by any other mechanisms.

not remove it in accordance to [\[SWS\\_UCM\\_00245\]](#page-25-3).

[Version](#page-75-15)).

[Package](#page-9-0).c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

1. [\[SWS\\_UCM\\_00234\]](#page-41-3)

2. [\[SWS\\_UCM\\_00235\]](#page-41-4)

client.c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

return the respective error code.

1. [\[SWS\\_UCM\\_00237\]](#page-42-4)

c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

*[00020\)](#page-19-5)*

<span id="page-41-0"></span>**7.5.2 Error handling for Cancel**

Management

<span id="page-42-4"></span>**[SWS\_UCM\_00237] [RevertProcessedSwPackages](#page-72-0) OperationNotPermitted** d[Re](#page-72-0)[vertProcessedSwPackages](#page-72-0) method call shall raise the error [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) in case the processed [Software Package](#page-9-0)s are successfully activated or it is called at other states than [kReady](#page-63-8) ([Software Package](#page-9-0)(s)

<span id="page-42-3"></span>**[SWS\_UCM\_00236] [RevertProcessedSwPackages](#page-72-0) NotAbleToRevertPackages** d[RevertProcessedSwPackages](#page-72-0) shall raise the error [ApplicationError](#page-8-10) [kNo](#page-75-20)[tAbleToRevertPackages](#page-75-20) in case reverting of processed [Software Package](#page-9-0)s

<span id="page-42-5"></span>**[SWS\_UCM\_00220] [GetSwProcessProgress](#page-71-2) InvalidTransferId** d[GetSwPro](#page-71-2)[cessProgress](#page-71-2) shall raise the error [ApplicationError](#page-8-10) [kInvalidTransferId](#page-75-8)

[UCM](#page-8-2) should notify the activation or rollback of [Software Packages](#page-9-0) to other [Func](#page-8-8)[tional Clusters](#page-8-8) of the [AUTOSAR Adaptive Platform](#page-8-1). Vendor specific solution dictates to which modules this information is available, in which form and if this is done

The [SoftwareCluster](#page-94-0) state [kPresent](#page-61-5) does not express whether a [Soft](#page-94-0)[wareCluster](#page-94-0) is currently executed or not. You can refer to chapter [7.1](#page-21-1) Software Cluster Lifecycle for more details about [kPresent](#page-61-5) state and sequence diagram [10.4](#page-80-0)

An activation of [SoftwareCluster](#page-94-0)s is triggered by an [Activate](#page-68-3) method call. At beginning of activation, [UCM](#page-8-2) is asking [State Management](#page-8-7) for an update session. Once granted, [UCM](#page-8-2) is requesting [State Management](#page-8-7) to stop running processes from the outdated [SoftwareCluster](#page-94-0)s. When processes stopped, [UCM](#page-8-2) makes available to the [AUTOSAR Adaptive Platform](#page-8-1) the updated or installed [SoftwareCluster](#page-94-0)s, the core action step of the activation. A verification of the activated [SoftwareCluster](#page-94-0)s is then performed by requesting [State Management](#page-8-7) changing the [SoftwareClus](#page-94-0)[ter](#page-94-0)s [Function Groups](#page-8-12) modes to kVerify. For an example of activation sequence,

43 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

are finished being processed) or [kProcessing](#page-63-9) states.c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

2. [\[SWS\\_UCM\\_00236\]](#page-42-3)

have failed.c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

<span id="page-42-1"></span>**7.6 Activation and Rollback**

for more details about activation.

you can refer to chapter [10.4](#page-80-0)

<span id="page-42-2"></span>**7.6.1 Activation**

<span id="page-42-0"></span>**7.5.4 Error handling for GetSwProcessProgress**

in case an invalid TransferId is sent by the client.c*[\(RS\\_UCM\\_00023\)](#page-19-6)*

directly when change is done or when change is executed.

c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

Management

<span id="page-43-4"></span>**[SWS\_UCM\_00293]**{DRAFT} **VerifyUpdate method** dAt [kVerifying](#page-63-10) state and before triggering to [kActivated](#page-63-11) state, [UCM](#page-8-2) shall call the [State Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate method passing the list of [Func](#page-8-12)[tion Groups](#page-8-12) defined in [SoftwareCluster](#page-94-0) [claimedFunctionGroup](#page-95-1) attribute of

<span id="page-43-1"></span>**[SWS\_UCM\_00107] Activated state** d[UCM](#page-8-2) state [kActivated](#page-63-11) shall be set after the new versions of updated [SoftwareCluster](#page-94-0)s have been verified.c*[\(RS\\_UCM\\_00008,](#page-17-7)*

The state management [\[3\]](#page-10-5) on the level of execution is handled by the [UCM](#page-8-2)'s client

[UCM](#page-8-2) has to be able to update several [SoftwareCluster](#page-94-0)s for an update campaign. However, these [SoftwareCluster](#page-94-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-8-2) splits the activation action

<span id="page-43-0"></span>**[SWS\_UCM\_00027]**{OBSOLETE} **Delta Package version applicability** dApplicable version of [SoftwareCluster](#page-94-0) on which to apply delta shall be included into related [SoftwarePackage](#page-96-1)'s [deltaPackageApplicableVersion](#page-96-4) attribute.c*[\(RS\\_UCM\\_-](#page-17-8)*

Applicable version of a [SoftwareCluster](#page-94-0) on which to apply delta is included into

<span id="page-43-3"></span>**[SWS\_UCM\_00025]**{OBSOLETE} **Activation of [SoftwareCluster](#page-94-0)s** dAt the invocation of method [Activate](#page-68-3), [UCM](#page-8-2) shall enable execution of any pending changes from

Every call to [ProcessSwPackage](#page-71-0) makes necessary preparations of possible actions on the [Software Cluster](#page-9-1) ([ActionType](#page-63-12) [\[SWS\\_UCM\\_00132\]](#page-63-2)) : [kInstall](#page-63-4), [kRe](#page-63-6)[move](#page-63-6), [kUpdate](#page-63-5). The [Activate](#page-68-3) call finalises the started actions during processing and then [UCM](#page-8-2) applies changes at activation that were still pending from processing, like for instance updating the list of processes managed by [Execution Management](#page-8-11).

After [Activate](#page-68-3), the new set of [SoftwareCluster](#page-94-0)s can be started. Activation covers

<span id="page-43-2"></span>**[SWS\_UCM\_00022] Activation of [Software Clusters](#page-9-1)** d[UCM](#page-8-2) shall activate all the [Software Clusters](#page-9-1) extracted from the [Software Packages](#page-9-0) when [Activate](#page-68-3) is

The activation method could lead to a full system reset. When [Software Package](#page-9-0) updates underlying OS, [AUTOSAR Adaptive Platform](#page-8-1) or any [Adaptive Appli](#page-8-4)[cation](#page-8-4) which is configured to be part of [Function Group](#page-8-12) [MachineFG](#page-8-13), the execution of updated software occurs through system reset by calling [State Management](#page-8-7) UpdateRequest Service Interface ResetMachine method. Meta-data of [Software](#page-9-0)

44 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

related [SoftwarePackage](#page-96-1)'s [deltaPackageApplicableVersion](#page-96-4) attribute

the previously processed [Software Packages](#page-9-0).c*[\(RS\\_UCM\\_00021\)](#page-19-8)*

all the processed [Software Packages](#page-9-0) for all the clients.

the class.c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

controlling the update process.

called.c*[\(RS\\_UCM\\_00021\)](#page-19-8)*

[Package](#page-9-0) defines the activation method.

from the general package processing.

*[RS\\_UCM\\_00030\)](#page-19-7)*

*[00007\)](#page-17-8)*

Management

In principle, it is possible to activate multiple versions of the same [SoftwareCluster](#page-94-0) in one activation step. This could be useful for example with delta package updates but does not apply to firmware updates. The specification does not prohibit to create this kind of chained updates. The decision to use chained updates should be based on safety aspects and the applicability of the underlying update technology, if the update is for a classic or an adaptive platform, if a file system is involved or if the used platform

<span id="page-44-5"></span>**[SWS\_UCM\_00281] [Activate](#page-68-3) error handling order** d[Activate](#page-68-3) method shall check

<span id="page-44-3"></span>**[SWS\_UCM\_00241] [Activate](#page-68-3) OperationNotPermitted** dActivate shall raise the error [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) in case the [UCM](#page-8-2) state is not

<span id="page-44-2"></span>**[SWS\_UCM\_00026] Dependency Check** dDuring the [UCM](#page-8-2) state [kActivating](#page-63-7), [UCM](#page-8-2) shall perform a [dependency check](#page-8-16) to ensure that all the [Software Clusters](#page-9-1) having dependencies are not missing any necessary [Software Cluster](#page-9-1) as defined by [dependsOn](#page-95-2) and do not conflict towards each other as defined by [conflictsTo](#page-95-3), otherwise return [ApplicationError](#page-8-10) [kMissingDependencies](#page-75-21).c*[\(RS\\_UCM\\_00007\)](#page-17-8)*

If [Activate](#page-68-3) method cannot establish an Update Session with [State Management](#page-8-7),

<span id="page-44-1"></span>**[SWS\_UCM\_00242] [Activate](#page-68-3) PrepareUpdateFailed** d[Activate](#page-68-3) shall raise the error [ApplicationError](#page-8-10) [kPrepareUpdateFailed](#page-76-8) in case of activation state transi-

<span id="page-44-4"></span>**[SWS\_UCM\_00280] [Activate](#page-68-3) VerificationFailed** d[Activate](#page-68-3) shall raise the error [ApplicationError](#page-8-10) [kVerificationFailed](#page-76-9) in case of verification failure returned

45 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

it returns [kUpdateSessionRejected](#page-76-1), see [\[SWS\\_UCM\\_00258\]](#page-29-3).

tion failure from [State Management](#page-8-7) side.c*[\(RS\\_SM\\_00001\)](#page-17-9)*

by [State Management](#page-8-7).c*[\(RS\\_UCM\\_00021\)](#page-19-8)*

the following error conditions and return the respective error code.

even support it.

<span id="page-44-0"></span>**7.6.1.1 Error handling for [Activate](#page-68-3)**

1. [\[SWS\\_UCM\\_00241\]](#page-44-3)

2. [\[SWS\\_UCM\\_00329\]](#page-28-5)

3. [\[SWS\\_UCM\\_00026\]](#page-44-2)

4. [\[SWS\\_UCM\\_00258\]](#page-29-3)

5. [\[SWS\\_UCM\\_00242\]](#page-44-1)

6. [\[SWS\\_UCM\\_00280\]](#page-44-4)

[kReady](#page-63-8).c*[\(RS\\_UCM\\_00021\)](#page-19-8)*

c*[\(RS\\_UCM\\_00026\)](#page-19-0)*

Management

<span id="page-45-2"></span>**[SWS\_UCM\_00005]**{OBSOLETE} **Rollback to the software prior to Finish the update process** d[UCM](#page-8-2) shall provide a method [Rollback](#page-72-3) to recover from an activation

Rollback can be called in the case of A/B partitions or [UCM](#page-8-2) uses some other solution to

<span id="page-45-3"></span>**[SWS\_UCM\_00110] Rolling-back the software update** dAt [kRollingBack](#page-63-13) state, [UCM](#page-8-2) shall disable the changes done by the software update by calling [State Manage](#page-8-7)[ment](#page-8-7) UpdateRequest Service Interface PrepareRollback method for each [Func](#page-8-12)[tion Group](#page-8-12) of the processed [Software Cluster](#page-9-1) in the update session. Then [UCM](#page-8-2) shall call [State Management](#page-8-7) UpdateRequest Service Interface ResetMachine method if any [Software Cluster](#page-9-1) requires a machine reboot to be rolled

If a reset of the [Machine](#page-8-5) is not necessary, an implementation specific way to inform [Execution Management](#page-8-11) that a [Software Cluster](#page-9-1) was updated can be per-

<span id="page-45-5"></span>**[SWS\_UCM\_00299]**{DRAFT} **Verify rolled back Software Clusters** dAfter a [UCM](#page-8-2) successful [Rollback](#page-72-3) using call [State Management](#page-8-7) UpdateRequest Service Interface PrepareRollback method and optional Machine reset or manifest reparse, [UCM](#page-8-2) shall call [State Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate method to confirm that all [Software Clusters](#page-9-1) impacted by update are still

<span id="page-45-6"></span>**[SWS\_UCM\_00302]**{DRAFT} **Rollback failing is triggering production error** dWhen a [Rollback](#page-72-3) is failing, [UCM](#page-8-2) shall report UCM\_FAILED\_ROLLBACK production error.c

<span id="page-45-4"></span>**[SWS\_UCM\_00282] [Rollback](#page-72-3) error handling order** d[Rollback](#page-72-3) method shall check

<span id="page-45-7"></span>**[SWS\_UCM\_00239] [Rollback](#page-72-3) OperationNotPermitted** dRollback shall raise the error [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) in case [UCM](#page-8-2) current state is

46 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

maintain backups of updated or removed [Software Packages](#page-9-0).

<span id="page-45-0"></span>**7.6.2 Rollback**

that went wrong.c*[\(RS\\_UCM\\_00008\)](#page-17-7)*

safe to be launched.c*[\(RS\\_UCM\\_00008\)](#page-17-7)*

<span id="page-45-1"></span>**7.6.2.1 Error handling for [Rollback](#page-72-3)**

1. [\[SWS\\_UCM\\_00239\]](#page-45-7)

c*[\(RS\\_UCM\\_00008\)](#page-17-7)*

*[\(RS\\_UCM\\_00045,](#page-20-1) [RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00027\)](#page-19-9)*

not [kActivated](#page-63-11) nor [kVerifying](#page-63-10).c*[\(RS\\_UCM\\_00020\)](#page-19-5)*

the following error conditions and return the respective error code.

back.c*[\(RS\\_UCM\\_00008\)](#page-17-7)*

formed.

Management

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-8-2) state and this is managed by the [UCM](#page-8-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[2\]](#page-10-4) might be started before [UCM](#page-8-2). In this case there can't be direct interface between [UCM](#page-8-2) and Execution Management [\[2\]](#page-10-4) to define which versions of software would be executed. Instead this would be controlled through persistent controls

<span id="page-46-5"></span>**[SWS\_UCM\_00094] Management of executable software** d[UCM](#page-8-2) shall manage which version of software is available for the Execution Management [\[2\]](#page-10-4) to launch.c*[\(RS\\_-](#page-19-8)*

During the [kActivating](#page-63-7) state, [UCM](#page-8-2) modifies the [Boot options](#page-8-17) so that in the next restart for the updated software the new versions will be executed. In the [kRolling-](#page-63-13)[Back](#page-63-13) state, [UCM](#page-8-2) modifies the [Boot options](#page-8-17) so that in the next restart of the updated

<span id="page-46-3"></span>**[SWS\_UCM\_00020] Finishing the packages activation** d[UCM](#page-8-2) shall provide a method [Finish](#page-69-0) to commit all the changes and clean up all temporary data of the processed

[UCM](#page-8-2) should also remove [Software Packages](#page-9-0), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-9-0)

<span id="page-46-4"></span>**[SWS\_UCM\_00259] Ending the update session** d[UCM](#page-8-2) shall call [State Manage](#page-8-7)[ment](#page-8-7) UpdateRequest Service Interface StopUpdateSession method when [UCM](#page-8-2) is

<span id="page-46-2"></span>**[SWS\_UCM\_00240] [Finish](#page-69-0) OperationNotPermitted** dFinish shall raise the error [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) in case there are no activated nor rolled-back [Software Packages](#page-9-0) pending finalization (i.e [UCM](#page-8-2) state is not [kActi-](#page-63-11)

For [UCM](#page-8-2) to be able to free all unneeded resources while processing the [Finish](#page-69-0) request, it is up to the vendor and platform specific implementation to make sure that

47 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

obsolete versions of changed [SoftwareCluster](#page-94-0)s aren't executed anymore.

exiting the [kCleaningUp](#page-63-14) state.c*[\(RS\\_UCM\\_00021,](#page-19-8) [RS\\_UCM\\_00018\)](#page-18-5)*

[vated](#page-63-11) nor [kRolledBack](#page-63-15).c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00026\)](#page-19-0)*

which are referred as [Boot options](#page-8-17) in this document.

software the original versions will be executed.

Software Packages.c*[\(RS\\_UCM\\_00015\)](#page-18-7)*

<span id="page-46-1"></span>**7.6.4 Finishing activation**

<span id="page-46-0"></span>**7.6.3 Boot options**

*[UCM\\_00021\)](#page-19-8)*

[Packages](#page-9-0).

Management

Once [Software Packages](#page-9-0) are transferred to [UCM](#page-8-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-8-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-8-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-8-2) can be queried using the field [CurrentStatus](#page-68-5). The state machine for [CurrentStatus](#page-68-5) is shown in Fig. [7.5.](#page-47-2) This diagram does not include behaviour after a reset. Examples can be found of how [UCM](#page-8-2) and its [CurrentStatus](#page-68-5)

<span id="page-47-1"></span>**[SWS\_UCM\_00019] Status Field of Package Management** dThe global state of [UCM](#page-8-2)

PackageManagerStatus

kVerifying do / MonitorApplicationRestart

OnSuccess

<span id="page-47-2"></span>**Figure 7.5: State Machine for the package processing using service interface: [Package-](#page-68-2)**

[UCM](#page-8-2) supported method calls for each value of field [CurrentStatus](#page-68-5) are shown in Fig.

48 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

RevertProcessedSwPackages

OnSuccess

ProcessSwPackage

[ProcessedPackages=0]

RevertProcessedSwPackages

Cancelled, PackageProcessed [ProcessedPackages>0]

Cancelled

field behave including reset management in chapter [10](#page-77-0) Sequence Diagram.

shall be provided using the field [CurrentStatus](#page-68-5)c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

Initial

do / clean up

Finish

kRollingBack kActivated

Rollback

Rollback

OnSuccess

OnFailure

kRolledBack kCleaningUp

Finish

do / roll back to old version

**[Management](#page-68-2)**

[7.5.](#page-47-2)

kRollingBackFailed

Rollback

OnFailure

kIdle

<span id="page-47-0"></span>**7.7 Status Reporting**

specified in the [7.5](#page-38-0) and [7.6.](#page-42-1)

order.

Management

AUTOSAR AP R23-11

kProcessing do / process SW package

Cancel

kReady

ProcessSwPackage

kActivating do / DependencyCheck

Activate

OnFailure

<span id="page-48-2"></span>**[SWS\_UCM\_00080] Idle state of Package Management** d[kIdle](#page-62-6) shall be the default

<span id="page-48-6"></span>**[SWS\_UCM\_00149] Return to the Idle state from Processing state** d[kIdle](#page-62-6) state shall be set when [ProcessSwPackage](#page-71-0) returns with error code [kProcessSwPack](#page-76-7)[ageCancelled](#page-76-7) and if no other [Software Packages](#page-9-0) were previously processed dur-

<span id="page-48-7"></span>**[SWS\_UCM\_00151] Entering the Ready state of Package Management after a Cancel call** dIf [ProcessSwPackage](#page-71-0) has been cancelled, [UCM](#page-8-2) shall return error code [kProcessSwPackageCancelled](#page-76-7) and set state to [kReady](#page-63-8) only if at least one other [Software Package](#page-9-0) was previously processed during this processing operation.c

<span id="page-48-3"></span>**[SWS\_UCM\_00081] Processing state of Package Management** d[kProcessing](#page-63-9) state shall be set only if [ProcessSwPackage](#page-71-0) has been called. This shall only be possible, if [CurrentStatus](#page-68-5) is reported as [kIdle](#page-62-6) or [kReady](#page-63-8).c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

<span id="page-48-0"></span>**[SWS\_UCM\_00266] OperationNotPermitted error and UCM state** d[UCM](#page-8-2) shall return [ApplicationError](#page-8-10) [kOperationNotPermitted](#page-75-7) if [ProcessSwPackage](#page-71-0) is called by a client with [UCM](#page-8-2) at [CurrentStatus](#page-68-5) state different than [kIdle](#page-62-6), [kProcessing](#page-63-9) or

<span id="page-48-4"></span>**[SWS\_UCM\_00083] Entering the Ready state of Package Management after a successful processing operation** d[kReady](#page-63-8) state shall be set after a [Software Pack-](#page-9-0)

<span id="page-48-1"></span>**[SWS\_UCM\_00265] state transition due to [ProcessSwPackage](#page-71-0) error** dIf [Pro](#page-71-0)[cessSwPackage](#page-71-0) raises an [ApplicationError](#page-8-10) other than [kProcessSwPackage-](#page-76-7)[Cancelled](#page-76-7), it shall transition from [kProcessing](#page-63-9) to [kIdle](#page-62-6) if no other Software Packages were previously processed during this processing operation, or [kReady](#page-63-8) if at least one other Software Package was previously processed before the failed processing operation, and shall perform clean-up actions.c*[\(RS\\_UCM\\_00015,](#page-18-7) [RS\\_UCM\\_00026\)](#page-19-0)*

Clean-up actions could be similar to the cancel call by for instance deleting files, folders

<span id="page-48-8"></span>**[SWS\_UCM\_00152] Entering the Ready state of Package Management after a missing dependency** d[kReady](#page-63-8) state shall be set when [Activate](#page-68-3) fails due to an

<span id="page-48-5"></span>**[SWS\_UCM\_00084] Entering the kActivating state of Package Management** d[kAc](#page-63-7)[tivating](#page-63-7) shall be set when [Activate](#page-68-3) is called. This triggers the dependency check and returns [ApplicationError](#page-8-10) [kMissingDependencies](#page-75-21) if this check fails.c*[\(RS\\_-](#page-19-3)*

<span id="page-48-9"></span>**[SWS\_UCM\_00153] Action in kActivating state of Package Management** dWhen [kActivating](#page-63-7) is set and after the [State Management](#page-8-7) UpdateRequest Service Interface RequestUpdateSession method call by [UCM](#page-8-2), the [UCM](#page-8-2) shall call the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate method for the

49 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[age](#page-9-0) processing has been completed successfully.c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

[ApplicationError](#page-8-10) [kMissingDependencies](#page-75-21).c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

state.c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

*[\(RS\\_UCM\\_00024\)](#page-19-3)*

*[UCM\\_00024\)](#page-19-3)*

ing this processing operation.c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

[kReady](#page-63-8).c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00004\)](#page-17-3)*

or artefacts of the processed [Software Cluster](#page-9-1).

Management

concerned [Software Cluster](#page-9-1) including a list of all [Function Groups](#page-8-12) belonging

<span id="page-49-0"></span>**[SWS\_UCM\_00260]**{DRAFT} **PrepareUpdate, VerifyUpdate and PrepareRollback orders** d[UCM](#page-8-2) shall compute the order of the [State Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback method calls from the dependency model included in the [Software Cluster](#page-9-1) manifests.c

<span id="page-49-3"></span>**[SWS\_UCM\_00261] PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls** dCalls to [State Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate, VerifyUpdate and PrepareRollback methods shall not be

<span id="page-49-4"></span>**[SWS\_UCM\_00262]**{DRAFT} **Update preparation rejected** dIf any call of the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface PrepareUpdate method returns error kRejected too many times ([maximumNumberOfRetries](#page-98-1)) or for too long [\(](#page-98-2) [retryIntervalTime](#page-98-2) with role [prepareUpdate](#page-98-3)), [UCM](#page-8-2) shall transition from [kActi-](#page-63-7)

<span id="page-49-5"></span>**[SWS\_UCM\_00263] Update preparation failure** dIf any one of the [State Man](#page-8-7)[agement](#page-8-7) UpdateRequest Service Interface PrepareUpdate method returns error kFailed, [UCM](#page-8-2) shall transition from [kActivating](#page-63-7) to [kReady](#page-63-8) states.c*[\(RS\\_UCM\\_-](#page-19-0)*

<span id="page-49-2"></span>**[SWS\_UCM\_00154] Entering the Verifying state of Package Management** d[kVer](#page-63-10)[ifying](#page-63-10) shall be set when the [dependency check](#page-8-16) have been performed successfully (all dependencies are satisfied) and that the preparation of the [Software Clusters](#page-9-1) by the [State Management](#page-8-7) has been successfully performed.c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

The machine could most likely be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected [Function Groups](#page-8-12) or the platform could be restarted. Immediately after the processed [Software Package](#page-9-0) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like [Functional Cluster](#page-8-8) [Platform Health Management](#page-9-2) [\[5\]](#page-10-7) is running and user can be protected from any issues caused by the update after the update has finished.

An update could most likely require to reparse the manifests after performing the atomic activation of the [Software Clusters](#page-9-1) (switching A/B partition, changing sym-

<span id="page-49-1"></span>**[SWS\_UCM\_00085] Entering the kActivated state of Package Management** d[kAc](#page-63-11)[tivated](#page-63-11) state shall be set when the VerifyUpdate method of [State Management](#page-8-7)

By a successful return of VerifyUpdate, [UCM](#page-8-2) assumes all impacted [Function](#page-8-12) [Groups](#page-8-12) (the ones related to the processed [Software Package](#page-9-0)) have been suc-

50 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

service interface UpdateRequest is returned successfully.c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

to that [Software Cluster](#page-9-1).c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

[vating](#page-63-7) to [kReady](#page-63-8) states.c*[\(RS\\_UCM\\_00026\)](#page-19-0)*

links, etc.) if a machine reset is not needed.

cessfully restarted and verified.

concurrent.c*[\(RS\\_UCM\\_00026\)](#page-19-0)*

*[00026\)](#page-19-0)*

*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_UCM\\_00021,](#page-19-8) [RS\\_UCM\\_00030\)](#page-19-7)*

Management

[kVerifying](#page-63-10) state gives the client controlling the update process a chance to perform verification test by calling [State Management](#page-8-7) UpdateRequest Service Interface [SWS\_SM\_91017] VerifyUpdate method, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive](#page-8-1)

If the system check is successful, the client can decide either to [Rollback](#page-72-3) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-69-0) so that the changes of processed software become permanent. By calling [Finish](#page-69-0) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-69-0) succeeds (including the clean-up), the current [Cur-](#page-68-5)

For [Rollback](#page-72-3) the update software needs to be deactivated and possibly reactivated from original version, e.g. self-update of [UCM](#page-8-2). For this reason [Rollback](#page-72-3) is also performed through two states, similarly as activation. Calling [Rollback](#page-72-3) sets [UCM](#page-8-2) into [kRollingBack](#page-63-13) state where original software version is made executable and where original software is activated by the [State Management](#page-8-7). This is started by calling [State Management](#page-8-7) UpdateRequest Service Interface [SWS\_SM\_91017] PrepareRollback method for each [Software Cluster](#page-9-1). On success, [UCM](#page-8-2) goes to [kRollingBack](#page-63-13) state. In this state all the changes introduced during update process

<span id="page-50-1"></span>**[SWS\_UCM\_00126] Entering the [kRollingBack](#page-63-13) state after a Rollback call** dThe state [kRollingBack](#page-63-13) shall be set when [Rollback](#page-72-3) is called.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_-](#page-19-7)*

<span id="page-50-2"></span>**[SWS\_UCM\_00155] Entering the kRolling-Back state after a failure in the kVerifying state** dThe state [kRollingBack](#page-63-13) shall be set if any of the [State Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate method calls returns the result

<span id="page-50-3"></span>**[SWS\_UCM\_00264]**{DRAFT} **Update verification rejected** dIf any call of the [State](#page-8-7) [Management](#page-8-7) UpdateRequest Service Interface VerifyUpdate returns error kRejected too many times ([maximumNumberOfRetries](#page-98-1)) or for too long ([retryInter](#page-98-2)[valTime](#page-98-2) with role [prepareUpdate](#page-98-3)), [UCM](#page-8-2) shall transition to [kRollingBack](#page-63-13) state.c

<span id="page-50-0"></span>**[SWS\_UCM\_00111] Entering the [kRollingBack](#page-63-13) state** dThe state [kRollingBack](#page-63-13) shall be set when [UCM](#page-8-2) calls [State Management](#page-8-7) UpdateRequest Service Interface

<span id="page-50-4"></span>**[SWS\_UCM\_00300]**{DRAFT} **Software Cluster failing to rollback** dIf [Rollback](#page-72-3) is failing, [UCM](#page-8-2) [CurrentStatus](#page-68-5) shall transition from [kRollingBack](#page-63-13) to [kRolling-](#page-63-16)

51 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

PrepareRollback method.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

have been deactivated and can be cleaned by calling [Finish](#page-69-0).

kFailed.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

*[\(RS\\_UCM\\_00030,](#page-19-7) [RS\\_UCM\\_00008\)](#page-17-7)*

[BackFailed](#page-63-16).c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

[Platforms](#page-8-1) and still perform a [Rollback](#page-72-3) if verification indicates the need for it.

[rentStatus](#page-68-5) changes to [kIdle](#page-62-6).

*[UCM\\_00030\)](#page-19-7)*

Management

<span id="page-51-7"></span>**[SWS\_UCM\_00301]**{DRAFT} **Retry ro Rollback again when UCM is in kRolling-BackFailed state** dIf [Rollback](#page-72-3) method is called while being at [kRollingBack-](#page-63-16)[Failed](#page-63-16), [UCM](#page-8-2) [CurrentStatus](#page-68-5) shall transition from [kRollingBackFailed](#page-63-16) to

<span id="page-51-2"></span>**[SWS\_UCM\_00146] Entering the Cleaning-up state after a Finish call** dThe state [kCleaningUp](#page-63-14) shall be set when [Finish](#page-69-0) is called and the [UCM](#page-8-2) starts to perform

<span id="page-51-3"></span>**[SWS\_UCM\_00162] Entering the Cleaning-up state after a [RevertProcessedSw-](#page-72-0)[Packages](#page-72-0) call** dThe state [kCleaningUp](#page-63-14) shall be set when [RevertProcessedSw-](#page-72-0)[Packages](#page-72-0) is called in [kProcessing](#page-63-9) or [kReady](#page-63-8) states and the [UCM](#page-8-2) starts to perform

<span id="page-51-4"></span>**[SWS\_UCM\_00163] Action in Cleaning-up state** dWhen [kCleaningUp](#page-63-14) state is set, the [UCM](#page-8-2) shall clean up all data of the processed packages that are not needed any-

<span id="page-51-5"></span>**[SWS\_UCM\_00164] Cleaning up of Software Packages** dIn [kCleaningUp](#page-63-14) state, the [UCM](#page-8-2) may remove (from the UCM buffer for instance) the "physical" Software Package (e.g. zip file) that was used to transport the the SoftwareCluster to the [UCM](#page-8-2).c*[\(RS\\_-](#page-17-7)*

<span id="page-51-1"></span>**[SWS\_UCM\_00127] Finishing update sequence** d[kIdle](#page-62-6) shall be set when [Finish](#page-69-0) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

<span id="page-51-6"></span>**[SWS\_UCM\_00147] Return to the Idle state from Cleaning-up state** d[kIdle](#page-62-6) state shall be set when the Clean-up operation has been completed successfully.c*[\(RS\\_-](#page-19-3)*

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-8-2) needs to be

<span id="page-51-8"></span>**[SWS\_UCM\_00157] Detection of reset** dAt start up [UCM](#page-8-2) shall identify if uncontrolled

The way for [UCM](#page-8-2) to detect uncontrolled reset is project specific. [UCM](#page-8-2) could use hardware platform specific registers to detect Soft/Hard reset. Or it could access PHM Functional Cluster to detect uncontrolled reset. [UCM](#page-8-2) could also check that the [Cur-](#page-68-5)

<span id="page-51-9"></span>**[SWS\_UCM\_00158] Cleanup of interrupted actions** dAfter an uncontrolled reset, [UCM](#page-8-2) shall check non volatile memory integrity, recover processed artifacts in case it is corrupted and resume interrupted actions in order to return the system into a state

52 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[kRollingBack](#page-63-13).c*[\(RS\\_UCM\\_00024\)](#page-19-3)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

cleanup actions.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

more.c*[\(RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

*[UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00030\)](#page-19-7)*

<span id="page-51-0"></span>**7.8 Robustness against reset**

reset occurred.c*[\(RS\\_UCM\\_00027\)](#page-19-9)*

robust against interruptions like power downs.

[rentStatus](#page-68-5) persistent field is not [kIdle](#page-62-6) or [kVerifying](#page-63-10).

from where [UCM](#page-8-2) can continue serving its Clients.c*[\(RS\\_UCM\\_00027\)](#page-19-9)*

*[UCM\\_00024\)](#page-19-3)*

Management

After an uncontrolled reset, it can be possible as an example for [UCM](#page-8-2) to confirm consistency of any processed artifacts based on [ArtifactChecksum](#page-90-1) class associated to [SoftwareCluster](#page-94-0). If checksum value of an artifact does not match, it can be deleted

<span id="page-52-2"></span>**[SWS\_UCM\_00270] UCM internal state persistency** d[UCM](#page-8-2) shall persist [Cur](#page-68-5)[rentStatus](#page-68-5) state field to be able to resume on-going update after an intended or

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-8-2) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset

<span id="page-52-3"></span>**[SWS\_UCM\_00115] History** d[GetHistory](#page-69-2) method shall retrieve all actions that have been performed by [UCM](#page-8-2) within a specific time window input parameter.c*[\(RS\\_UCM\\_-](#page-20-2)*

In the case the [UCM](#page-8-2) Client requests a rollback after a successful activation, [Cur](#page-68-5)[rentStatus](#page-68-5) field transitioning to [kActivated](#page-63-11), [GetHistory](#page-69-2) method will later return [HistoryType](#page-64-4), with subelement [resolution](#page-64-5) of type [ResultType](#page-63-17) equal to [kActi-](#page-64-6)

<span id="page-52-6"></span>**[SWS\_UCM\_00292] History elements ordering** d[UCM](#page-8-2) shall return from [GetHistory](#page-69-2) method a vector of [HistoryType](#page-64-4) sorted in an increasing chronological order.c*[\(RS\\_-](#page-20-2)*

<span id="page-52-4"></span>**[SWS\_UCM\_00160] Processing results records** dWhen [UCM](#page-8-2) is entering [kVeri](#page-63-10)[fying](#page-63-10), [UCM](#page-8-2) shall save activation time based on [timeBaseResource](#page-99-0) and activation

<span id="page-52-5"></span>**[SWS\_UCM\_00271]**{DRAFT} **Keeping history of failure error code** d[UCM](#page-8-2) shall keep in [HistoryType](#page-64-4) subelement [failureError](#page-64-7) the last failure error code as described in [\[SWS\\_UCM\\_00136\]](#page-75-3). If no error occurred, the stored value shall be 0.c*[\(RS\\_UCM\\_-](#page-20-2)*

<span id="page-52-7"></span>**[SWS\_UCM\_00303]**{DRAFT} **failing to record history** dIf [UCM](#page-8-2) is failing to record a new entry in history, [UCM](#page-8-2) shall report a production error: UCM\_HISTORY\_RECORD\_- FAILED. Any successful history update shall report a pass to this production error.c

53 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

result of processed [Software Packages](#page-9-0) in the history.c*[\(RS\\_UCM\\_00032\)](#page-20-2)*

and processed again.

<span id="page-52-0"></span>**7.8.1 Boot monitoring**

<span id="page-52-1"></span>**7.9 History**

[vatedAndRolledBack](#page-64-6).

*[00032\)](#page-20-2)*

*[UCM\\_00032\)](#page-20-2)*

*[00032\)](#page-20-2)*

*[\(RS\\_UCM\\_00045\)](#page-20-1)*

unintended reboot.c*[\(RS\\_UCM\\_00027\)](#page-19-9)*

or modify the boot options to trigger a rollback.

Management

<span id="page-53-2"></span>**[SWS\_UCM\_00004]**{OBSOLETE} **Report software information** d[UCM](#page-8-2) shall provide a method [GetSwClusterInfo](#page-70-2) of the interface service [PackageManagement](#page-68-2) to provide the identifiers and versions of the [SoftwareCluster](#page-94-0)s that are in state [kPre-](#page-61-5)

<span id="page-53-7"></span>**[SWS\_UCM\_00030] Report changes** d[UCM](#page-8-2) shall provide a method [GetSwCluster-](#page-70-0)[ChangeInfo](#page-70-0) of the interface service [PackageManagement](#page-68-2) to provide the identifiers and versions of the [SoftwareCluster](#page-94-0) that are in state [kAdded](#page-61-4), [kUpdating](#page-61-6) or

<span id="page-53-3"></span>**[SWS\_UCM\_00185]**{OBSOLETE} **Provide [SoftwareCluster](#page-94-0) general information** dAt the invocation of method GetSwClusterDescription, [UCM](#page-8-2) shall return the version, type approval, license and release notes of the [SoftwareCluster](#page-94-0) that are in

<span id="page-53-4"></span>**[SWS\_UCM\_00311]**{DRAFT} **Provide [SoftwareCluster](#page-94-0) general information** dIn case the [SoftwareCluster](#page-94-0) referred by its name as input parameter to [GetSwClus](#page-70-3)[terManifestInfo](#page-70-3) is not in state [kPresent](#page-61-5), [UCM](#page-8-2) shall raise [ApplicationError](#page-8-10)

[UCM](#page-8-2) provides service interface using ara::com. There is no authentication of the

<span id="page-53-8"></span>**[SWS\_UCM\_00103]**{DRAFT} **Update to [Software Cluster](#page-9-1) version which is not newer than currently present and than previously removed** dIf the [version](#page-96-2) of a [SoftwarePackage](#page-96-1) (returned by [GetSwPackages](#page-70-1)) is less than or equal to the [ver](#page-96-2)[sion](#page-96-2) of currently present [SoftwareCluster](#page-94-0) (returned by [GetSwClusterInfo](#page-70-2)), the [UCM](#page-8-2) method [TransferExit](#page-73-0) or [TransferData](#page-72-1) shall raise the [ApplicationError](#page-8-10) [kOldVersion](#page-75-15), report a production error UCM\_OLD\_VERSION\_PACKAGE and delete

<span id="page-53-6"></span>**[SWS\_UCM\_00190] Reinstallation of older [Software Cluster](#page-9-1) version than previously removed** dNew [Software Cluster](#page-9-1)s getting installed shall be compared with the history of all installed [Software Cluster](#page-9-1)s to prevent installation of a [Soft](#page-9-1)[ware Cluster](#page-9-1) with a lower or equal version than previously installed.c*[\(RS\\_UCM\\_-](#page-17-5)*

<span id="page-53-5"></span>**[SWS\_UCM\_CONSTR\_00002]**{DRAFT} **UCM confidential information handling** dThe [PackageManagement](#page-68-2) interface shall only be mapped via ara::com to a secure endpoint using secure communication channel providing confidentiality protec-

54 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[kSoftwareClusterMissing](#page-76-5).c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00011\)](#page-18-0)*

For authentication of the [Software Package](#page-9-0), you can refer to [7.3](#page-30-0)

the rejected [Software Package](#page-9-0).c*[\(RS\\_UCM\\_00031\)](#page-19-10)*

tion.c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-53-0"></span>**7.10 Version Reporting**

[sent](#page-61-5).c*[\(RS\\_UCM\\_00002\)](#page-17-1)*

[kRemoved](#page-61-7).c*[\(RS\\_UCM\\_00011\)](#page-18-0)*

state [kPresent](#page-61-5).c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-53-1"></span>**7.11 Securing Software Updates**

client in [UCM](#page-8-2)'s update sequence.

*[00003,](#page-17-5) [RS\\_UCM\\_00031\)](#page-19-10)*

Management

The GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory and GetSwPackages methods are using data that could identify vehicle user and therefore should be pro-

<span id="page-54-2"></span>**[SWS\_UCM\_00202]**{DRAFT} **Trusted Platform compliance** d[UCM](#page-8-2) shall ensure that after processing updates, all the necessary changes to comply with the Trusted Plat-

The authentication tag of the Trusted Platform corresponding to the updated/removed/added executable files should also be updated/removed/added. See also Chap-

<span id="page-54-3"></span>**[SWS\_UCM\_00274]**{DRAFT} **[UCM](#page-8-2) initialization** d[UCM](#page-8-2) shall offer its services only after its internal initialization has been completed, and then report kRunning state to

This requirement prevents calling [UCM](#page-8-2) subordinate API while internal initialization is

55 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

on-going. The concrete initialization tasks are implementation specific.

There are no requirements of shutdown behaviour from [UCM](#page-8-2) functional cluster.

ter 7.10 of the Execution Management [\[2\]](#page-10-4) for details on the Trusted Platform.

tected for confidentiality.

form are applied.c*[\(RS\\_EM\\_00014\)](#page-17-10)*

<span id="page-54-1"></span>**7.12.1 Shutdown behaviour**

<span id="page-54-0"></span>**7.12 Functional cluster lifecycle**

[Execution Management](#page-8-11).c*[\(RS\\_UCM\\_00044\)](#page-20-3)*

Management

<span id="page-55-0"></span>**8 API specification**

There are no APIs defined in this release.

56 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-56-0"></span>**9 Service Interfaces**

of UCM types and service interface.

This chapter lists all types provided by the [UCM](#page-8-2).

The following figure is informative and only meant to support reader having global view

57 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-56-1"></span>**9.1 Type definitions**

Management

«primitive» UCMIdentifierType responsibilities SWS\_UCM\_00173

«interface» PackageManagement

«dataType» SwNameType responsibilities SWS\_UCM\_00071

«primitive» ByteVectorType responsibilities SWS\_UCM\_00032

+ GetHistory(unsigned long, unsigned long): HistoryVectorType

+ TransferData(TransferIdType, ByteVectorType, uint32): void

+ TransferStart(uint64, TransferIdType\*, unsigned int\*): void

SWS\_UCM\_00135

+ GetSwClustersChangeInfo(): SwClusterInfoVectorType + GetSwPackages(): SwPackageInfoVectorType + GetSwProcessProgress(TransferIdType): char + ProcessSwPackage(TransferIdType): void + RevertProcessedSwPackages(): void

+ GetSwClusterManifestInfo(SwNameType): SwClusterManifestInfoType

responsibilities

«dataType» HistoryVectorType + history: HistoryType [1..n] responsibilities

> «enumeration» SwPackageStateType kTransferring = 0x00 kTransfered = 0x01 kProcessing = 0x02 kProcessed = 0x03 kProcessingStream = 0x04 responsibilities

«dataType» SwPackageInfoVectorType + swPackageInfo: SwPackageInfoType [1..n] responsibilities

> «dataType» DependencyType

+ compareCondition: DependencyCompareConditionType

responsibilities

«dataType» DependencyCompareConditionType

+ dependencyOperator: DependencyOperatorType + targetSwCluster: SwNameVersionType responsibilities

+ dependencyRole: DependencyRoleType + logicalOperator: LogicalOperationType

+ considerBuildNumber:: bool

**Figure 9.1: UCM composite structure**

58 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

SWS\_UCM\_00315

SWS\_UCM\_00038

SWS\_UCM\_00040

+ category: string

SWS\_UCM\_00314

+ CurrentStatus: PackageManagerStatusType

+ GetId(): UCMIdentifierAndVersionType + GetSwClusterInfo(): SwClusterInfoVectorType

+ TransferExit(TransferIdType): void

+ Activate(): void

«dataType» StrongRevisionLabelString responsibilities SWS\_UCM\_00175

«primitive» TransferIdType responsibilities SWS\_UCM\_00031

 kIdle = 0x00 kReady = 0x01 kProcessing = 0x02 kActivating = 0x03 kActivated = 0x04 kRollingBack = 0x05 kRolledBack = 0x06 kCleaningUp = 0x07 kVerifying = 0x08 responsibilities SWS\_UCM\_00044

«enumeration» PackageManagerStatusType

+ Finish(): void

+ Rollback(): void

SWS\_UCM\_00131

«enumeration» ResultType

 kActivatedAndRolledBack = 0x01 kVerificationFailed = 0x02 responsibilities

kActivated = 0x00

SWS\_UCM\_00133

«dataType» HistoryType

PackageManagement

+ version: StrongRevisionLabelString responsibilities

«dataType» DependencyVectorType + dependency: DependencyType [1..n] {ordered} responsibilities

+ version: StrongRevisionLabelString responsibilities

«dataType» SwClusterManifestInfoType + dependencyModel: DependencyVectorType

> «dataType» SwNameVersionType

+ version: StrongRevisionLabelString responsibilities

+ name: SwNameType

SWS\_VUCM\_00176

SWS\_UCM\_00313

+ action: ActionType + failureError: unsigned short + name: SwNameType + resolution: ResultType + time: uint64

«service» UCM

SWS\_UCM\_00134

«enumeration» ActionType kUpdate = 0x00 kInstall = 0x01 kRemove = 0x02 responsibilities SWS\_UCM\_00132

+ license: string + name: SwNameType + releaseNotes: string + typeApproval: string

SWS\_UCM\_00312

+ Cancel(TransferIdType): void + DeleteTransfer(TransferIdType): void Management

AUTOSAR AP R23-11

«dataType» UCMIdentifierAndVersionType

«dataType» SwClusterInfoType

«dataType» SwClusterInfoVectorType + swInfoTypes: SwClusterInfoType [1..n] responsibilities

SWS\_UCM\_00309

+ id: UCMIdentifierType + version: StrongRevisionLabelString responsibilities

«enumeration» SwClusterStateType

responsibilities

«dataType» SwPackageInfoType + consecutiveBlocksReceived: unsigned long + consecutiveBytesReceived: unsigned long

> «enumeration» DependencyOperatorType kGreaterThan = 0x00 kEqual = 0x01 kLessThan = 0x02 kGreaterThanOrEqual = 0x03 kLessThanOrEqual = 0x04 responsibilities SWS\_UCM\_00316

«enumeration» LogicalOperationType kLogicalAnd = 0x00 kLogicalOr = 0x01 responsibilities SWS\_UCM\_00317

«enumeration» DependencyRoleType dependsOn = 0x00 conflictsTo = 0x01 responsibilities SWS\_UCM\_00318

+ name: SwNameType + size: double

SWS\_UCM\_00079

SWS\_UCM\_00078

+ state: SwClusterStateType + version: StrongRevisionLabelString responsibilities

> kPresent = 0x00 kAdded = 0x01 kUpdating = 0x02 kRemoved = 0x03

SWS\_UCM\_00077

+ name: SwNameType + state: SwPackageStateType + transferId: TransferIdType + version: StrongRevisionLabelString responsibilities

SWS\_UCM\_00039

<span id="page-58-5"></span>**[SWS\_UCM\_00173]**{DRAFT} **Definition of ImplementationDataType UCMIdentifier**

<span id="page-58-4"></span>**[SWS\_UCM\_00309]**{DRAFT} **Definition of ImplementationDataType UCMIdentifier**

<span id="page-58-3"></span>**[SWS\_UCM\_00031]**{DRAFT} **Definition of ImplementationDataType TransferId**

59 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Represents a handle identifier used to reference a particular transfer request.

<span id="page-58-7"></span>version [StrongRevisionLabelString](#page-59-6)

*Description* Represents UCM Module Instantion number and version of UCM.

<span id="page-58-0"></span>**9.1.1 UCMIdentifierType**

<span id="page-58-6"></span>*Name* UCMIdentifierType

<span id="page-58-1"></span>**9.1.2 UCMIdentifierAndVersionType**

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_VUCM\\_00035\)](#page-20-5)*

<span id="page-58-2"></span>**9.1.3 TransferIdType**

*Name* TransferIdType *Namespace* ara::ucm

*Array size* 16 *Derived from* -

*Kind* ARRAY <uint8\_t>

c*[\(RS\\_UCM\\_00019,](#page-18-4) [RS\\_UCM\\_00025\)](#page-19-4)*

**Type** d

*Name* UCMIdentifierAndVersionType

*Sub-elements* id [UCMIdentifierType](#page-58-6)

*Description* UCM Module Instantiation Identifier.

*Namespace* ara::ucm *Kind* STRING *Derived from* -

c*[\(RS\\_VUCM\\_00036\)](#page-20-4)*

**AndVersionType** d

**Type** d

Management

<span id="page-59-3"></span>**[SWS\_UCM\_00071]**{DRAFT} **Definition of ImplementationDataType SwNameType**

*Description* SoftwareCluster or SoftwarePackage shortName attribute inherited from referrable meta

<span id="page-59-4"></span>**[SWS\_UCM\_00175] Definition of ImplementationDataType StrongRevisionLabel**

<span id="page-59-5"></span>**[SWS\_UCM\_00176]**{DRAFT} **Definition of ImplementationDataType SwNameVer-**

<span id="page-59-8"></span>version [StrongRevisionLabelString](#page-59-6)

*Description* Represents the information of a Software Package (Software Cluster) name and version.

60 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Primitive type representing SoftwareCluster (SoftwarePackage) version.

<span id="page-59-0"></span>**9.1.4 SwNameType**

c*[\(RS\\_UCM\\_00002\)](#page-17-1)*

c*[\(RS\\_UCM\\_00002\)](#page-17-1)*

**sionType** d

**String** d

*Name* SwNameType *Namespace* ara::ucm *Kind* STRING *Derived from* -

<span id="page-59-1"></span>**9.1.5 StrongRevisionLabelString**

*Namespace* ara::ucm *Kind* STRING *Derived from* -

<span id="page-59-2"></span>**9.1.6 SwNameVersionType**

*Namespace* ara::ucm *Kind* STRUCTURE *Sub-elements* name [SwNameType](#page-59-7)

*Derived from* -

c*[\(RS\\_UCM\\_00002\)](#page-17-1)*

*Name* SwNameVersionType

*Name* StrongRevisionLabelString

<span id="page-59-7"></span><span id="page-59-6"></span>Class.

d

Management

<span id="page-60-5"></span>**[SWS\_UCM\_00032]**{DRAFT} **Definition of ImplementationDataType ByteVector**

<span id="page-60-4"></span>**[SWS\_UCM\_00038] Definition of ImplementationDataType SwPackageStateType**

<span id="page-60-7"></span><span id="page-60-6"></span>kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

<span id="page-60-3"></span>**[SWS\_UCM\_00039] Definition of ImplementationDataType SwPackageInfoType** d

<span id="page-60-11"></span>5

61 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

<span id="page-60-8"></span>kProcessingStream 0x04 Software package is being processed from a stream.

c*[\(RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00012\)](#page-18-1)*

<span id="page-60-9"></span>kProcessed 0x03 Software package processing finished.

<span id="page-60-0"></span>**9.1.7 ByteVectorType**

*Derived from* -

<span id="page-60-1"></span>**9.1.8 SwPackageStateType**

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-60-2"></span>**9.1.9 SwPackageInfoType**

*Namespace* ara::ucm *Kind* STRUCTURE

*Name* SwPackageInfoType

c*[\(RS\\_UCM\\_00025\)](#page-19-4)*

<span id="page-60-12"></span>*Name* ByteVectorType *Namespace* ara::ucm

*Kind* VECTOR <uint8\_t>

<span id="page-60-10"></span>*Name* SwPackageStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Byte vector representing raw data.

**Type** d

d

Management

4

c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

<span id="page-61-2"></span>**[SWS\_UCM\_00040]**{DRAFT} **Definition of ImplementationDataType SwPackage**

c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

<span id="page-61-3"></span>**[SWS\_UCM\_00077] Definition of ImplementationDataType SwClusterStateType** d

<span id="page-61-5"></span>kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

62 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-61-7"></span><span id="page-61-6"></span><span id="page-61-4"></span>kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdating 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that is being updated.

<span id="page-61-8"></span>and installation has finished.

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

version [StrongRevisionLabelString](#page-59-6)

consecutiveBytesReceived uint64\_t consecutiveBlocksReceived uint64\_t

transferId [TransferIdType](#page-58-7)

<span id="page-61-9"></span>state [SwPackageStateType](#page-60-10)

*Description* Represents the information of a Software Package.

*Sub-elements* name [SwNameType](#page-59-7)

<span id="page-61-0"></span>**9.1.10 SwPackageInfoVectorType**

*Namespace* ara::ucm

<span id="page-61-1"></span>**9.1.11 SwClusterStateType**

*Namespace* ara::ucm

*Derived from* uint8\_t

*Name* SwClusterStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Derived from* -

*Name* SwPackageInfoVectorType

*Kind* VECTOR <[SwPackageInfoType](#page-60-11)>

*Description* Represents a dynamic size array of Software Packages

*Derived from* -

*[UCM\\_00012\)](#page-18-1)*

**InfoVectorType** d

*[UCM\\_00012\)](#page-18-1)*

*[UCM\\_00012\)](#page-18-1)*

Management

<span id="page-62-3"></span>**[SWS\_UCM\_00078]**{DRAFT} **Definition of ImplementationDataType SwCluster**

<span id="page-62-4"></span>**[SWS\_UCM\_00079]**{DRAFT} **Definition of ImplementationDataType SwCluster**

c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_UCM\\_00011,](#page-18-0) [RS\\_-](#page-18-1)*

<span id="page-62-5"></span>**[SWS\_UCM\_00044]**{DRAFT} **Definition of ImplementationDataType PackageMan-**

<span id="page-62-6"></span>kIdle 0x00 UCM is ready to start processing if software packages are present. 5

63 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-62-7"></span>version [StrongRevisionLabelString](#page-59-6)

state [SwClusterStateType](#page-61-8)

<span id="page-62-9"></span>size uint64\_t

*Description* Represents the information of a SoftwareCluster.

<span id="page-62-0"></span>**9.1.12 SwClusterInfoType**

*Name* SwClusterInfoType

c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00011\)](#page-18-0)*

<span id="page-62-1"></span>**9.1.13 SwClusterInfoVectorType**

*Namespace* ara::ucm

*Derived from* -

**agementStatusType** d

*Namespace* ara::ucm

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Name* SwClusterInfoVectorType

<span id="page-62-2"></span>**9.1.14 PackageManagementStatusType**

<span id="page-62-8"></span>*Name* PackageManagementStatusType

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

*Kind* VECTOR <[SwClusterInfoType](#page-62-7)>

*Description* Represents a dynamic size array of SoftwareClusters

*Namespace* ara::ucm *Kind* STRUCTURE *Sub-elements* name [SwNameType](#page-59-7)

*Derived from* -

**InfoVectorType** d

*[UCM\\_00012\)](#page-18-1)*

**InfoType** d

Management

packages, activation or reversion of processed packages.

been deactivated and original software is executed.

a client has called ProcessSwPackage.

of the processed Software packages.

<span id="page-63-12"></span>packages have been properly restarted.

been activated and executed.

<span id="page-63-8"></span>4 kReady 0x01 UCM has processed one or several packages and waits for additional

<span id="page-63-9"></span>kProcessing 0x02 UCM is currently in the middle of processing a Software Package, i.e.

<span id="page-63-7"></span>kActivating 0x03 UCM is performing the dependency check and preparing the activation

<span id="page-63-11"></span>kActivated 0x04 Software changes introduced with processed Software Packages has

<span id="page-63-15"></span><span id="page-63-13"></span>kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

<span id="page-63-10"></span>kVerifying 0x08 UCM (via State Management) is checking that the processed

<span id="page-63-2"></span>**[SWS\_UCM\_00132] Definition of ImplementationDataType ActionType** d

<span id="page-63-3"></span>**[SWS\_UCM\_00133] Definition of ImplementationDataType ResultType** d

<span id="page-63-17"></span>5

64 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-63-16"></span>kRollingBackFailed 0x09 UCM failed to revert changes introduced with processed packages.

<span id="page-63-14"></span>kCleaningUp 0x07 Making sure that the system is in a clean state.

c*[\(RS\\_UCM\\_00024,](#page-19-3) [RS\\_UCM\\_00026\)](#page-19-0)*

*Name* ActionType *Namespace* ara::ucm

*Derived from* uint8\_t

*Name* ResultType *Namespace* ara::ucm

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kActivated 0x00 Activation was successful.

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

<span id="page-63-5"></span>kUpdate 0x00 Update of a SoftwareCluster.

<span id="page-63-6"></span><span id="page-63-4"></span>kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

<span id="page-63-0"></span>**9.1.15 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-20-2)*

<span id="page-63-1"></span>**9.1.16 ResultType**

Management

4

<span id="page-64-2"></span>**[SWS\_UCM\_00134]**{DRAFT} **Definition of ImplementationDataType HistoryType** d

*Description* Time refers to the verification time of the software cluster (when UCM Subordinate enters

<span id="page-64-3"></span>**[SWS\_UCM\_00135]**{DRAFT} **Definition of ImplementationDataType HistoryVector**

65 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

kVerifying). UCM shall get time from Time Sync Functional Cluster via UcmToTimeBase

version [StrongRevisionLabelString](#page-59-6)

<span id="page-64-8"></span>ResourceMapping.timeBaseResource

<span id="page-64-6"></span>kActivatedAndRolledBack 0x01 UCM was activated but rolled back by its Client.

<span id="page-64-4"></span>name [SwNameType](#page-59-7)

<span id="page-64-7"></span><span id="page-64-5"></span>action [ActionType](#page-63-12) resolution [ResultType](#page-63-17) failureError uint64\_t

kVerificationFailed 0x02 UCM's action failed.

c*[\(RS\\_UCM\\_00032\)](#page-20-2)*

<span id="page-64-0"></span>**9.1.17 HistoryType**

*Name* HistoryType *Namespace* ara::ucm *Kind* STRUCTURE *Sub-elements* time uint64\_t

*Derived from* -

<span id="page-64-1"></span>**9.1.18 HistoryVectorType**

*Name* HistoryVectorType

*Kind* VECTOR <[HistoryType](#page-64-4)>

*Description* Represents a list of UCM actions

*Namespace* ara::ucm

*Derived from* -

c*[\(RS\\_UCM\\_00032\)](#page-20-2)*

c*[\(RS\\_UCM\\_00032\)](#page-20-2)*

**Type** d

Management

<span id="page-65-0"></span>**9.1.19 SwClusterManifestInfoType**

*Namespace* ara::ucm *Kind* STRUCTURE *Sub-elements* name [SwNameType](#page-59-7)

*Derived from* -

<span id="page-65-1"></span>**9.1.20 DependencyType**

**Type** d

c*[\(RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00011\)](#page-18-0)*

*Name* DependencyType

c*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_VUCM\\_00037\)](#page-20-6)*

*Name* DependencyVectorType

*Kind* VECTOR <[DependencyType](#page-65-7)>

<span id="page-65-2"></span>**9.1.21 DependencyVectorType**

*Namespace* ara::ucm

*Sub-elements* dependencyRole [DependencyRoleType](#page-66-4)

<span id="page-65-7"></span>category StringType

*Description* Represents dependencies between Software Clusters

logicalOperator [LogicalOperationType](#page-66-5)

compareCondition [DependencyCompareConditionType](#page-67-6)

<span id="page-65-4"></span>**[SWS\_UCM\_00313]**{DRAFT} **Definition of ImplementationDataType Dependency**

<span id="page-65-6"></span>5

66 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Namespace* ara::ucm *Kind* STRUCTURE

*Derived from* -

**VectorType** d

*Name* SwClusterManifestInfoType

**ManifestInfoType** d

<span id="page-65-3"></span>**[SWS\_UCM\_00312]**{DRAFT} **Definition of ImplementationDataType SwCluster**

<span id="page-65-8"></span>version [StrongRevisionLabelString](#page-59-6)

dependencyModel [DependencyVectorType](#page-65-6)

<span id="page-65-5"></span>**[SWS\_UCM\_00314]**{DRAFT} **Definition of ImplementationDataType Dependency**

typeApproval StringType license StringType releaseNotes StringType

*Description* Represents the manifest information of a Software Cluster.

Management

4

<span id="page-66-3"></span>**[SWS\_UCM\_00318]**{DRAFT} **Definition of ImplementationDataType Dependency**

*Description* Represents the logical operation to be applied between dependencies of Software

<span id="page-66-2"></span>**[SWS\_UCM\_00317]**{DRAFT} **Definition of ImplementationDataType LogicalOper-**

*Description* Represents the logical operation to be applied between dependencies of Software

67 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Represents a vector of dependencies between Software Clusters

*Derived from* -

c*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_VUCM\\_00037\)](#page-20-6)*

*Name* DependencyRoleType

*Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_VUCM\\_00037\)](#page-20-6)*

*Name* LogicalOperationType

*Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_VUCM\\_00037\)](#page-20-6)*

<span id="page-66-5"></span>Clusters

*Range / Symbol Limit Description* kLogicalAnd 0x00 Logical AND kLogicalOr 0x01 Logical OR

<span id="page-66-4"></span>Clusters

*Range / Symbol Limit Description* kDependOn 0x00 depends of kConflictsTo 0x01 conflicts to

<span id="page-66-0"></span>**9.1.22 DependencyRoleType**

*Namespace* ara::ucm

*Derived from* uint8\_t

<span id="page-66-1"></span>**9.1.23 LogicalOperationType**

*Namespace* ara::ucm

*Derived from* uint8\_t

**RoleType** d

**ationType** d

Management

<span id="page-67-0"></span>**9.1.24 DependencyCompareConditionType**

*Name* DependencyCompareConditionType

*Sub-elements* targetSwCluster [SwNameVersionType](#page-59-8)

**CompareConditionType** d

*Derived from* -

**OperatorType** d

*Namespace* ara::ucm *Kind* STRUCTURE

c*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_VUCM\\_00037\)](#page-20-6)*

<span id="page-67-1"></span>**9.1.25 DependencyOperatorType**

*Namespace* ara::ucm

*Derived from* uint8\_t

*Name* DependencyOperatorType

*Range / Symbol Limit Description* kGreaterThan 0x00 Greater than kEqual 0x01 Equal kLessThan 0x02 Less than

kGreaterThanOrEqual 0x03 Greater than or equal kLessThanOrEqual 0x04 Less than or equal

This chapter lists all provided service interfaces of the [UCM](#page-8-2).

*Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00007,](#page-17-8) [RS\\_VUCM\\_00037\)](#page-20-6)*

<span id="page-67-2"></span>**9.2 Provided Service Interfaces**

<span id="page-67-3"></span>**9.2.1 Package Management**

Port

<span id="page-67-4"></span>**[SWS\_UCM\_00315]**{DRAFT} **Definition of ImplementationDataType Dependency**

<span id="page-67-6"></span>dependencyOperator [DependencyOperatorType](#page-67-7)

<span id="page-67-5"></span>**[SWS\_UCM\_00316]**{DRAFT} **Definition of ImplementationDataType Dependency**

*Description* Represents the dependency operator to be applied between versions of Software Cluster

68 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-67-7"></span>considerBuildNumber bool

*Description* operator to be applied to target Software Cluster's version

Management

<span id="page-68-0"></span>**[SWS\_UCM\_00073]**{DRAFT} **Definition of Port PackageManagement provided by**

*Description* Provide services like receiving, processing and activating Software Packages. Providing history, update

<span id="page-68-1"></span>**[SWS\_UCM\_00131]**{DRAFT} **Definition of ServiceInterface PackageManagement**

*Description* This method activates the Software Clusters extracted from the processed Software Packages.

UCM failed to allocate persistent data.

Error during update preparation step.

State Management returned verification failure

5

69 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

The operation is not supported in the current context.

Activation is not allowed because dependencies are missing.

Start of an update session was rejected by State Management

*Kind* ProvidedPort *Interface* [PackageManagement](#page-68-2)

<span id="page-68-2"></span>status and Software Package and Software Cluster information.

c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00003,](#page-17-5) [RS\\_UCM\\_00004\)](#page-17-3)*

**functional cluster UCM** d

*Variation*

d

Service Interface

*Name* PackageManagement

*Name* PackageManagement

*Description* The current status of UCM.

<span id="page-68-3"></span>[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

[kMissingDe](#page-75-21)[pendencies](#page-75-21)

[kPersisten](#page-75-5)[cyAlloca](#page-75-5)[tionFailed](#page-75-5)

[kUpdateSes](#page-76-1)[sionRejected](#page-76-1)

[kPrepareUp](#page-76-8)[dateFailed](#page-76-8)

<span id="page-68-4"></span>[kVerifica](#page-76-9)[tionFailed](#page-76-9)

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-58-7)

*Type* [PackageManagementStatusType](#page-62-8)

*Namespace* ara::ucm

*HasGetter* true *HasNotifier* true *HasSetter* false

*Method* Activate

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Method* Cancel

*FireAndForget* false

id

*Variation*

*Direction* IN

<span id="page-68-5"></span>*Field* CurrentStatus

Management

4

<span id="page-69-1"></span>The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [HistoryVectorType](#page-64-8)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

*Direction* OUT

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

*Description* The history of all actions that have been performed by UCM.

70 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Type* [TransferIdType](#page-58-7)

The operation is not supported in the current context.

The operation is not supported in the current context.

<span id="page-69-2"></span>The operation is not supported in the current context.

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

[kInvalid-](#page-75-8)[TransferId](#page-75-8)

*Description* Delete a transferred Software Package.

*Direction* IN

*Method* DeleteTransfer

id

*Variation*

[kInvalid-](#page-75-8)[TransferId](#page-75-8)

<span id="page-69-0"></span>[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

timestampGE

*Variation*

*Variation*

history

*Variation*

timestampLT

*FireAndForget* false

*Method* Finish

*FireAndForget* false

*Method* GetHistory

*FireAndForget* false

Management

*Method* GetId

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Description* Get the UCM Instance Identifier.

*Variation*

*Method* GetSwClusterChangeInfo

swInfo

*Variation*

swInfo

*Variation*

*Method* GetSwClusterManifestInfo

swName

*Variation*

*Variation*

*Method* GetSwPackages

*FireAndForget* false *Parameter* packages

swInfo

*Method* GetSwClusterInfo

<span id="page-70-0"></span>*Direction* OUT

<span id="page-70-2"></span>*Direction* OUT

<span id="page-70-3"></span>*Direction* OUT

*Type* [SwNameType](#page-59-7)

*Direction* IN

<span id="page-70-1"></span>*Direction* OUT

*Description* UCM Module Instantiation Identifier.

is extended in the course of processing Software Packages.

*Description* This method returns a list with information of all SoftwareClusters that are in state kPresent.

*Description* This method returns the general information of a Software Cluster that are in state kPresent.

*Description* Name of the Software Cluster that is in state kPresent.

*Description* Manifest information of Software Cluster at state kPresent.

5

71 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* List of installed SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-62-9)

*Type* [SwClusterInfoVectorType](#page-62-9)

*Type* [SwClusterManifestInfoType](#page-65-8)

*Description* This method returns the Software Packages that available in UCM.

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdating or kRemoved.

*Type* [UCMIdentifierType](#page-58-6)

id

Management

4

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-61-9)

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-58-7)

*Type* [TransferIdType](#page-58-7)

*Description* The Transfer ID of the Software Package.

for "No information available"

<span id="page-71-0"></span>The Transfer ID is invalid.

has to be rejected.

The Transfer ID is invalid.

Package authentication failed.

Package manifest could not be read.

Delta package dependency check failed.

5

72 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* Process a previously transferred Software Package or a partly transferred Software Package from a

*Description* The Transfer ID of the Software Package which should be processed.

The operation is not supported in the current context.

with the current version of UCM or UCM Master.

The Software Cluster is not present in the Machine.

[kServiceBusy](#page-76-4) Another processing is already ongoing and therefore the current processing request

The version of the Software or Vehicle Package to be processed is not compatible

*Variation*

*Method* GetSwProcessProgress

id

*Variation*

<span id="page-71-3"></span>progress

*Variation*

[kInvalid-](#page-75-8)[TransferId](#page-75-8)

*Method* ProcessSwPackage

<span id="page-71-1"></span>id

*FireAndForget* false

stream.

*Variation*

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

[kInvalid-](#page-75-8)[TransferId](#page-75-8)

[kAuthentica](#page-75-13)[tionFailed](#page-75-13)

[kIncompati](#page-75-14)[blePackageV](#page-75-14)[ersion](#page-75-14)

[kInvalid-](#page-75-4)[PackageMani-](#page-75-4)

[kIncompati](#page-75-18)[bleDelta](#page-75-18)

[fest](#page-75-4)

[kSoft](#page-76-5)[wareCluster-](#page-76-5)[Missing](#page-76-5)

*Direction* IN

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

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

<span id="page-71-2"></span>*Direction* OUT

Management

4

The processed Software Package integrity check has failed.

Attempt to remove PLATFORM\_CORE Software Cluster.

<span id="page-72-0"></span>The processing operation has been interrupted by a Cancel() call.

Insufficient memory to perform operation.

Checksum attribute not recognised.

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

RevertProcessedSwPackages failed.

The operation is not supported in the current context.

<span id="page-72-1"></span>The operation is not supported in the current context.

[kOldVersion](#page-75-15) Software Package version is too old.

*Description* Rollback the system to the state before the packages were processed.

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

5

73 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

*Parameter*

*FireAndForget* false

*Method* Rollback

*Method* TransferData

id

*Variation*

*Variation*

*Variation*

<span id="page-72-2"></span>blockCounter

data

*FireAndForget* false

*FireAndForget* false

[kInsuffi](#page-75-6)[cientMemory](#page-75-6)

[kInvalid-](#page-75-19)[ChecksumDe](#page-75-19)[scription](#page-75-19)

[kProcessed-](#page-76-6)[Soft](#page-76-6)[warePack](#page-76-6)[ageInconsis-](#page-76-6)

[tent](#page-76-6)

[kSwclRe](#page-76-0)[movalDenied](#page-76-0)

[kProcessSw-](#page-76-7)[PackageCan](#page-76-7)[celled](#page-76-7)

*Method* RevertProcessedSwPackages

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

<span id="page-72-3"></span>[kNotAble-](#page-75-20)[ToRevert-](#page-75-20)[Packages](#page-75-20)

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-58-7)

*Type* [ByteVectorType](#page-60-12)

*Direction* IN

*Direction* IN

*Type* uint64\_t

Management

4

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

with the current version of UCM or UCM Master.

Attempt to remove PLATFORM\_CORE Software Cluster.

The operation is not supported in the current context.

data size provided with TransferStart call.

5

74 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

UCM cannot persist transferred block.

Package authentication failed.

Package integrity check failed.

<span id="page-73-0"></span>[kOldVersion](#page-75-15) Software Package version is too old.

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

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

*Direction* IN

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

[kInvalid-](#page-75-8)[TransferId](#page-75-8)

[kIncorrect-](#page-75-9)[Block](#page-75-9)

[kIncorrect-](#page-75-10)[BlockSize](#page-75-10)

[kIncorrect-](#page-75-11)[Size](#page-75-11)

[kInsuffi](#page-75-6)[cientMemory](#page-75-6)

[kTransfer-](#page-76-2)[Failed](#page-76-2)

[kBlockIncon](#page-75-12)[sistent](#page-75-12)

[kUnsupport](#page-76-3)[edPackage-](#page-76-3)[Format](#page-76-3)

[kAuthentica](#page-75-13)[tionFailed](#page-75-13)

[kInvalid-](#page-75-4)[PackageMani-](#page-75-4)

[kIncompati](#page-75-14)[blePackageV](#page-75-14)[ersion](#page-75-14)

[kPackageIn](#page-75-17)[consistent](#page-75-17)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-58-7)

[kSwclRe](#page-76-0)[movalDenied](#page-76-0)

[fest](#page-75-4)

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

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* TransferExit

id

*Variation*

[kOpera](#page-75-7)[tionNotPer](#page-75-7)[mitted](#page-75-7)

[kInvalid-](#page-75-8)[TransferId](#page-75-8)

[kInsuffi](#page-75-16)[cientData](#page-75-16)

[kAuthentica](#page-75-13)[tionFailed](#page-75-13)

*Direction* IN

*FireAndForget* false

Management

4

with the current version of UCM or UCM Master.

Attempt to remove PLATFORM\_CORE Software Cluster.

<span id="page-74-3"></span>Software Package to be transferred to UCM must be provided. UCM will generate a Transfer ID for

Package integrity check failed.

[kOldVersion](#page-75-15) Software Package version is too old.

Package manifest could not be read.

*Description* Start the transfer of a Software Package after having received a Vehicle Package. The size of the

*Description* Size (in bytes) of the Software Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_UCM\\_00001,](#page-17-4) [RS\\_UCM\\_00002,](#page-17-1) [RS\\_UCM\\_00008,](#page-17-7) [RS\\_UCM\\_00010,](#page-18-2) [RS\\_-](#page-18-0) [UCM\\_00011,](#page-18-0) [RS\\_UCM\\_00015,](#page-18-7) [RS\\_UCM\\_00018,](#page-18-5) [RS\\_UCM\\_00021,](#page-19-8) [RS\\_UCM\\_-](#page-19-6)*

[UCM](#page-8-2) requires the UpdateRequest Service Interface [SWS\_SM\_91017] provided by

75 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

subsequent calls to TransferData, TransferExit, ProcessSwPackage, DeleteTransfer.

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

[kUnsupport](#page-76-3)[edPackage-](#page-76-3)[Format](#page-76-3)

[kPackageIn](#page-75-17)[consistent](#page-75-17)

[kIncompati](#page-75-14)[blePackageV](#page-75-14)[ersion](#page-75-14)

[kInvalid-](#page-75-4)[PackageMani-](#page-75-4)

[kSwclRe](#page-76-0)[movalDenied](#page-76-0)

[fest](#page-75-4)

<span id="page-74-5"></span>size

<span id="page-74-2"></span>id

*Variation*

*Variation*

<span id="page-74-4"></span>blockSize

*Variation*

[kInsuffi](#page-75-6)[cientMemory](#page-75-6)

<span id="page-74-0"></span>**9.3 Required Interface**

[State Management](#page-8-7)

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-58-7)

*Direction* IN

*Direction* OUT

*Direction* OUT

<span id="page-74-1"></span>**9.3.1 State Management Update Request**

*Type* uint32\_t

*[00023,](#page-19-6) [RS\\_UCM\\_00024,](#page-19-3) [RS\\_UCM\\_00025,](#page-19-4) [RS\\_UCM\\_00032\)](#page-20-2)*

*Method* TransferStart

*FireAndForget* false

Management

<span id="page-75-22"></span>**[SWS\_UCM\_00288]**{DRAFT} **Definition of Port UpdateRequest required by func-**

*Description* The UpdateRequest interface is intended to be used by UCM to interact with StateManagement to

<span id="page-75-3"></span>**[SWS\_UCM\_00136]**{DRAFT} **Definition of Application Error Domain of functional**

kIncompatiblePackageVersion 24 The version of the Software or Vehicle Package to be processed is

kIncorrectBlockSize 30 The size of the block exceeds the provided block size from Transfer

kIncorrectSize 3 The size of the Software or Vehicle Package exceeds the provided

kInsufficientData 6 TransferExit has been called but total transferred data size does not

kMissingDependencies 21 Activation is not allowed because dependencies are missing.

<span id="page-75-20"></span><span id="page-75-17"></span><span id="page-75-15"></span><span id="page-75-7"></span><span id="page-75-5"></span>5

76 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

kOperationNotPermitted 5 The operation is not supported in the current context.

<span id="page-75-16"></span>size in TransferStart.

<span id="page-75-11"></span><span id="page-75-10"></span>Start or TransferVehiclePackage.

<span id="page-75-18"></span><span id="page-75-14"></span><span id="page-75-13"></span><span id="page-75-12"></span><span id="page-75-9"></span>not compatible with the current version of UCM or UCM Master.

<span id="page-75-21"></span><span id="page-75-19"></span><span id="page-75-8"></span><span id="page-75-6"></span><span id="page-75-4"></span>match expected data size provided with TransferStart call.

*Kind* RequiredPort *Interface* UpdateRequest

perform updates, installation and removal of SoftwareClusters.

Port

*Variation*

c*()*

**tional cluster UCM** d

*Name* UpdateRequest

<span id="page-75-0"></span>**9.4 Application Errors**

<span id="page-75-2"></span>**9.4.1.1 UCMErrorDomain**

**cluster UCM** d

<span id="page-75-1"></span>**9.4.1 Application Error Domain**

This section lists all application errors of the [UCM](#page-8-2).

*Name Code Description*

kAuthenticationFailed 8 Package authentication failed.

kBlockInconsistent 25 Consistency check for transferred block failed. kIncompatibleDelta 29 Delta package dependency check failed.

kIncorrectBlock 2 The same block number is received twice.

kInsufficientMemory 1 Insufficient memory to perform operation. kInvalidChecksumDescription 35 Checksum attribute not recognised. kInvalidPackageManifest 13 Package manifest could not be read.

kNotAbleToRevertPackages 15 RevertProcessedSwPackages failed. kOldVersion 9 Software Package version is too old.

kPackageInconsistent 7 Package integrity check failed. kPersistencyAllocationFailed 41 UCM failed to allocate persistent data.

kInvalidTransferId 4 The Transfer ID is invalid.

Management

<span id="page-76-8"></span><span id="page-76-7"></span>4

kProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. kProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. kServiceBusy 12 Another processing is already ongoing and therefore the current

kSoftwareClusterMissing 37 The Software Cluster is not present in the Machine. kSwclRemovalDenied 39 Attempt to remove PLATFORM\_CORE Software Cluster.

kVerificationFailed 36 State Management returned verification failure

kUnexpectedPackage 32 The Software Package name does not correspond to the

kUnsupportedPackageFormat 40 The Vehicle Package or Software Package archiving format is not supported. kUpdateSessionRejected 33 Start of an update session was rejected by State Management

c*[\(RS\\_UCM\\_00006,](#page-17-6) [RS\\_UCM\\_00007,](#page-17-8) [RS\\_UCM\\_00012,](#page-18-1) [RS\\_UCM\\_00013,](#page-18-3) [RS\\_-](#page-18-6)*

77 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-76-6"></span><span id="page-76-5"></span><span id="page-76-4"></span><span id="page-76-0"></span>processing request has to be rejected.

<span id="page-76-9"></span><span id="page-76-3"></span><span id="page-76-2"></span><span id="page-76-1"></span>RequestedPackage field value.

kPrepareUpdateFailed 19 Error during update preparation step.

kTransferFailed 38 UCM cannot persist transferred block.

*[UCM\\_00014\)](#page-18-6)*

Management

<span id="page-77-0"></span>**10 Sequence diagrams**

<span id="page-77-1"></span>**10.1 Update process**

Diagnostic Application (OEM specific)

ing. The relevant definitions are in chapter [7](#page-21-0) only.

ref Data transmission

ref Processing

ref Activation

The following sequence charts are simplified examples and have no normative mean-

<span id="page-77-2"></span>**Figure 10.1: Sequence diagram showing the update process**

78 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

AUTOSAR AP R23-11

«ServiceProvider» :PackageManagement

«ServiceProvi... :PackageManagement

<span id="page-78-0"></span>**10.2 Data transmission**

loop for each segment of a Software Package

:TransferId, BlockSize

:TransferDataReturnType

TransferData(TransferId, ByteVectorType, blockCounter): TransferDataReturnType

TransferExit(TransferId): TransferExitReturnType

<span id="page-78-1"></span>:TransferExitReturnType

**Figure 10.2: Sequence diagram showing the data transmission**

79 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

TransferStart(PackageSize)

Diagnostic Application (OEM specific)

loop for each Software Package

Management

AUTOSAR AP R23-11

storeData(byteVector)

checkTransferredPackage()

:SwPackageInfoVectorType

ProcessSwPackage(TransferId): ProcessSwPackageReturnType

CurrentStatus= : PROCESSING

GetSwPackages():

SwPackageInfoVectorType

CurrentStatus= :IDLE

Subscribe(CurrentStatus)

:progress

GetSwProcessProgress(TransferId): uint8

:ProcessSwPackageReturnType

CurrentStatus= :

**Figure 10.3: Sequence diagram showing the package processing**

80 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-79-1"></span>READY

<span id="page-79-0"></span>**10.3 Package processing**

Diagnostic Application (OEM specific)

opt

loop for each TransferId

opt continously

Management

AUTOSAR AP R23-11

«ServiceProvider» :PackageManagement

81 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-80-0"></span>Management

 

-

" - -

 --

-

- -%% %%&-

 - -

ara::core::Deinitialize()

 

 

 

 

-

 -

Normal()

#  

 \$ -

 

-

 \$

 \$" -

  --

Install and/or update persistent data()

Data backup()

UpdatePersistency()

CleanUp backup data()

 ()

OpenXXX ()

  -

   -

 

Close storages & Free resources()

'

 \$

 ! "

 

 \$-

SM Application Persistency

**10.4 Activation**

Activate()

(from V-UCM sequences)

Activating

Ready

V-UCM EM

loop for each SoftwareCluster

PrepareUpdate(vector<FunctionGroup>)

:ReadyForUpdate

RequestUpdateSession()

DependencyCheck()

ResetMachine()

:Prepared

Reparse Manifests()

Symlinks or A/B switch()

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

Finish()

:Activate success

alt ReparseManifest

[Reset]

[No Reset]

Verifying

SetState(Off)

-

-

 

- 

 -

 

SetState(Verify)

SetState()

**Figure 10.4: Sequence diagram showing the activation process** 82 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

 
--

 -

 

 -

 -

FG = Verify ()

 

:exitstatus

SIGTERM ()

Activated

Cleaning-up

StopUpdateSession()

:Verified

VerifyUpdate(vector<FunctionGroup>)

Management

 

 

-- 

ara::core::Deinitialize()

Close storages & Free resources()

Install and/or update persistent data()

Data backup()

UpdatePersistency()

Verifying

:Failed

**Figure 10.5: Sequence diagram showing an activation failing**

83 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

SIGTERM ()

FG = Verify ()

Activating

SM EM Application Persistency

<span id="page-82-0"></span>**10.5 Failing activation**

UCM 1 (from V-UCM sequences)

Activate()

loop for each SoftwareCluster

loop for each SoftwareCluster

alt Machine Reset

[Reset]

[No Reset]

:Failed activation

V-UCM (from V-UCM sequences)

Ready

PrepareUpdate(vector<FunctionGroup>)

RequestUpdateSession()

:ReadyForUpdate

DependencyCheck()

VerifyUpdate(vector<FunctionGroup>)

ResetMachine()

:Prepared

Symlinks or A/B switch()

Reparse Manifests()

:Failed

Management

 

 

RollingBack

SM EM Application Persistency

--

-

-

  
-

 

 

Check version and replace failing persistent by backup()

OpenXXX ()

V-UCM (from V-UCM sequences)

UCM 1 (from V-UCM sequences)

alt Machine Reset [Reset]

[No Reset]

Finish()

loop for each SoftwareCluster

loop for each SoftwareCluster

Reparse Manifest()

VerifyUpdate(vector<FunctionGroup>)

ResetMachine()

Symlinks or A/B switch()

PrepareRollBack(vector<FunctionGroup>)

StopUpdateSession()

RolledBack

CleaningUp

**Figure 10.6: Sequence diagram showing an activation failing**

84 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Normal()

Management

85 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-84-0"></span>Management

Activating

Verifying

SIGTERM ()

RollingBack

FG = Verify ()

:Failed

**10.6 Failing rollback**

(from V-UCM sequences)

V-UCM (from V-UCM sequences)

Cancelling

Activating Ready

Driver HMI (from V-UCM sequences)

Activate()

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

:ReadyForUpdate

ResetMachine()

:Prepared

Reparse Manifests()

DependencyCheck()

alt Machine Reset [Reset]

[No Reset]

loop for each SoftwareCluster

Symlinks or A/B switch()

VerifyUpdate(vector<FunctionGroup>)

PrepareRollBack(vector<FunctionGroup>)

Symlinks or A/B switch()

loop for each SoftwareCluster

:Failed

ResetMachine()

**Figure 10.7: Sequence diagram showing a rollback failing** 86 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

alt [Reset]

:Failed activation

[NoReset]

Vehicle State Manager SM EM Application Persistency

RequestUpdateSession()

PrepareUpdate(vector<FunctionGroup>)

Management

AUTOSAR AP R23-11

Close storages & Free resources()

ara::core::Deinitialize()

Install and/or update persistent data()

UpdatePersistency()

Data backup()

Idle

RolledBack

CleaningUp

Normal()

OpenXXX ()

Check version and replace failing persistent by backup()

RollingBack

kRollingBackFailed

RollingBack

UCM 1 (from V-UCM sequences)

loop for each SoftwareCluster

loop for each SoftwareCluster

loop for each SoftwareCluster

ResetMachine()

success()

VerifyUpdate(vector<FunctionGroup>)

ReparseManifest()

PrepareRollBack(vector<FunctionGroup>)

StopUpdateSession()

**Figure 10.8: Sequence diagram showing a rollback failing**

87 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

alt Machine Reset [Reset]

Inform failure to driver()

[No Reset]

Finish()

CurrentStatus = kIdle()

CurrentStatus = kRolledBack()

Driver HMI (from V-UCM sequences)

CurrentStatus = kRollingBackFailed()

Rollback()

Set vehicle in degraded state()

CampaignState = kRollingBackFailed

CampaignState = kRollingBackFailed

Call for help to fix failed SWCL

Vehicle State Manager SM EM Application Persistency

VerifyUpdate(vector<FunctionGroup>)

Reparse Manifest()

Failing()

Raise DTC ()

Cancelling

V-UCM (from V-UCM sequences)

(from V-UCM sequences)

Rollback\_Failed

()

()

()

Idle

Management

88 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-87-0"></span>Management

:CurrentStatus=ACTIVATED|

()

:

()

ProcessSwPackage()

DriverOK and VehicleSafe

transferExit()

transferData()

transferStart()

DriverOK and VehicleSafe

Wait for Safe Vehicle ()

()

CurrentStatus=READY

DriverOK and VehicleSafe

Activate()

Wait for Safe Vehicle ()

> Dependency check and Verifying()

Processing()

Finish()

clean-up and vehicle checks()

ROLLINBACK

**10.7 V-UCM simplified vehicle update**

 

:

TransferState=TRANSFERRING

transferExit()

:TransferState=IDLE

TransferVehiclePackage()

Syncing()

:TransferState = SYNCING

:

:RequestedPackage=SWPName

transferStart()

:

:

transferData()

transferExit()

GetCampaignHistory()

:CampaignState = VEHICLE\_CHECKING

:

TransferState=UPDATING

:TransferState = IDLE

-- - 

OTA Client Driver HMI Vehicle State Manager V-UCM UCM 1

DriverApproval(Approval)

:CampaignState = PROCESSING

DriverApproval(Approval)

:ApprovalRequired

CampaignState=ACTIVATING

**Figure 10.9: Sequence diagram showing vehicle update**

89 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

:VehicleConditions

:VehicleConditions

:ApprovalRequired

:VehicleConditions

DriverApproval(Approval)

:ApprovalRequired

CampaignState=VEHICLEPACKAGE\_TRANSFERRING

CampaignState=SOFTWAREPACKAGE\_TRANSFERRING

:VehicleConditions

PublishSafetyState(All states safe)

PublishSafetyState(All states safe)

:VehicleConditions

PublishSafetyState(All states safe)

:VehicleConditions

Management

90 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-90-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

<span id="page-90-1"></span>*Class* **ArtifactChecksum**

*Aggregated by* [SoftwareCluster](#page-94-0)[.artifactChecksum](#page-94-3)

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

> [CryptoService](#page-90-2) [Certificate](#page-90-2)

algorithmFamily CryptoCertificate

maximum Length

nextHigher Certificate

serverName Identification

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class represents the ability to model a cryptographic certificate. **Tags:** atp.recommendedPackage=CryptoServiceCertificates

*Base ARObject*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *[Referrable](#page-94-2)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

AlgorithmFamilyEnum

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class provides the ability to associate a checksum with a given artifact identified by its URI.

checksumValue String 0..1 attr This attributes carries the serialized checksum of the

uri UriString 0..1 attr This attribute represents the URI of the artifact on which

<span id="page-90-2"></span>**Table A.1: ArtifactChecksum**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-94-2)*, *UploadableDesignElement*, *UploadablePackageElement*

PositiveInteger 0..1 attr This attribute represents the ability to define the

**Table A.2: CryptoServiceCertificate**

91 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-94-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

92 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

<span id="page-91-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, AppliedStandard, [ArtifactChecksum,](#page-90-1) ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariable Instance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, Crypto Certificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp RoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtection Props, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722Tp AcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignal Triggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, Mac MulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ProcessTo](#page-93-4) [MachineMapping,](#page-93-4) Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, [UcmRetryStrategy,](#page-98-4) Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

Management

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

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

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-92-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-92-1"></span>**Table A.3: Identifiable**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

5

93 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Element*, *[Referrable](#page-94-2)*, *UploadableDeploymentElement*, *UploadableExclusivePackageElement*,

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class PersistencyDeployment* (abstract)

persistency.

*Aggregated by* ARPackage.element

*UploadablePackageElement Subclasses* PersistencyFileStorage, PersistencyKeyValueStorage Management

\* aggr This aggregation represents the collection of URIs

enclosing PersistencyDeployment.

\* aggr This aggregation represents the chosen approaches to

0..1 attr This attribute shall be used to specify the update strategy

PersistencyDeployment.

handle redundancy.

0..1 attr The attribute represents the version of the PersistencyFileStorage or PersistencyKeyValueStorage.

relevant for the enclosing PersistencyDeployment.

(unit: bytes) guaranteed at deployment time for the

of the respective PersistencyDeployment as a whole.

subclass of PersistencyDeployment, e.g. file on the file

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

(unit: bytes) allowed at deployment time for the enclosing

4

<span id="page-93-5"></span>**Table A.4: PersistencyDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This meta-class represents the ability to contain URIs relevant for the persistency deployment.

<span id="page-93-1"></span>uri UriString 0..1 attr This attribute holds the storage location for the concrete

<span id="page-93-4"></span>**Table A.5: PersistencyDeploymentUri**

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

machine Machine 0..1 ref This reference identifies the Machine in the context of the

process Process 0..1 ref This reference identifies the Process in the context of the

5

94 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

system.

0..1 ref This reference represents the identification of the

ProcessToMachineMapping.

ProcessToMachineMapping.

0..1 ref This supports the optional case that the process represents a platform module.

Mapping that owns the reference.

<span id="page-93-3"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

PositiveInteger 0..1 attr The value of this attribute represents the minimum size

*Class PersistencyDeployment* (abstract)

[Uri](#page-93-5)

Handling

updateStrategy PersistencyCollection

version [StrongRevisionLabel](#page-97-0) [String](#page-97-0)

Enum

*Class* **PersistencyDeploymentUri**

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

nonOsModule Instantiation

persistency CentralStorage

<span id="page-93-2"></span>URI

*Aggregated by [PersistencyDeployment](#page-92-1)*[.deploymentUri](#page-93-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest

of further properties, e.g. timeouts. *Base ARObject*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *[Referrable](#page-94-2) Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

MachineDesignMapping

NonOsModule Instantiation

*Base ARObject*

deploymentUri (ordered)

maximum AllowedSize

minimum SustainedSize

redundancy Handling

*Attribute Type Mult. Kind Note*

<span id="page-93-0"></span>[PersistencyDeployment](#page-93-5)

PersistencyRedundancy

LevelUpdateStrategy

Management

the mapped process shall not be executing.

needs to be unique within its context and is intended for humans but even more for technical reference.

contained in the enclosing SoftwareCluster. Please note that the value of these checksums is only applicable at

**Tags:** atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

the mapped process shall be executing.

4

shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-94-2"></span>**Table A.6: ProcessToMachineMapping**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-94-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-94-0"></span>**Table A.7: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

5

95 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-94-3"></span>[ArtifactChecksum](#page-90-1) \* aggr This aggregation carries the checksums for artifacts

the time of configuration. **Stereotypes:** atpSplitable

Checksum.uri

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-94-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

*Class* **ProcessToMachineMapping**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

artifact Checksum

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

Management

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

the creation of multiple paragraphs of test.

may be specific for a given country.

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

DiagnosticDeploymentProps that are applicable for the

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

allowed to use it

ARElement \* ref This reference represents the collection of model

FibexElement \* ref This allows for referencing FibexElements that need to be

Process \* ref This reference represent the processes contained in the

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

5

96 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

enclosing SoftwareCluster.

**Stereotypes:** atpUriDef

in terms of installation.

respective license.

the SoftwareCluster. **Stereotypes:** atpSplitable

AUTOSAR vendor list.

referencing SoftwareCluster.

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

4

*Class* **SoftwareCluster**

<span id="page-95-3"></span>conflictsTo SoftwareCluster

<span id="page-95-1"></span>ModeDeclarationGroup

DependencyFormula

UploadablePackage

<span id="page-95-2"></span>DependencyFormula

SoftwareCluster DiagnosticDeployment

[SoftwareCluster](#page-96-5) [InstallationBehavior](#page-96-5)

AdaptiveModule Instantiation

Props

[Enum](#page-96-5)

Element

dependsOn SoftwareCluster

Prototype

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Deployment Props

<span id="page-95-0"></span>installation Behavior

module Instantiation Management

0..1 ref This reference identifies the certificate that represents the

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take for its transfer, processing and activation when updated standalone (not within an update campaign)

0..1 attr This attribute governs the action to be taken after the

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

0..1 ref This reference identifies the certificate that represents the

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

packager's signature.

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

5

97 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-96-5"></span>information for the enclosing SoftwareCluster.

vendor's signature.

0..1 attr This attribute can be used to describe a version

4

**Table A.8: SoftwareCluster**

*Note* This enumeration defines possible approaches for the installation behavior of a SoftwareCluster.

canBeRemoved The enclosing SoftwareCluster can be removed from the target Machine or updated with a newer

cannotBeRemoved The enclosing SoftwareCluster cannot be removed from the target Machine. It can only be updated

<span id="page-96-1"></span>**Table A.9: SoftwareClusterInstallationBehaviorEnum**

*Class* **SoftwareCluster**

<span id="page-96-2"></span>version [StrongRevisionLabel](#page-97-0) [String](#page-97-0)

*Literal Description*

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

activationAction SoftwarePackage

compressed Software PackageSize

<span id="page-96-4"></span>deltaPackage Applicable Version

estimated DurationOf Operation

<span id="page-96-3"></span>minimum SupportedUcm Version

packager Signature

actionType SoftwarePackageAction TypeEnum

[String](#page-97-0)

[CryptoService](#page-90-2) [Certificate](#page-90-2)

*Enumeration* **SoftwareClusterInstallationBehaviorEnum**

with a newer version.

*Attribute Type Mult. Kind Note*

ActivationActionEnum

[StrongRevisionLabel](#page-97-0)

[CryptoService](#page-90-2) [Certificate](#page-90-2)

*Aggregated by* [SoftwareCluster.](#page-94-0)[installationBehavior](#page-95-0)

version.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

<span id="page-96-0"></span>**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:** atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-94-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

vendor Signature Management

description of the purpose of the update.

ARElements cannot aggregate each other.

bytes) used in the UCM implementation.

0..1 attr This attribute defines the software version of the UCM on

version of the UCM is utilized.

Note that the definition of the version is required if the ability of the SoftwarePackage to require a minimum

this platform.

has to be available on the target.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

4

softwareCluster [SoftwareCluster](#page-94-0) 0..1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-97-0"></span>**Table A.10: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-97-3"></span>**Table A.11: StrongRevisionLabelString**

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-91-0)*,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm *Note* This meta-class represents the ability to define the deployment of a UCM instantiation.

*Subclasses* UcmMasterModuleInstantiation, [UcmSubordinateModuleInstantiation](#page-98-5)

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-94-2)*

identifier String 0..1 attr This represents the identification of a UCM.

<span id="page-97-1"></span>maxBlockSize PositiveInteger 0..1 attr This attribute denotes the maximum block size (unit:

**Table A.12: UcmModuleInstantiation**

98 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

*Class* **SoftwarePackage**

*Primitive* **StrongRevisionLabelString**

**Tags:**

<span id="page-97-2"></span>version [StrongRevisionLabel](#page-97-0) [String](#page-97-0)

xml.xsd.type=string

*Class UcmModuleInstantiation* (abstract)

purposeOf Update

uncompressed SoftwareCluster

Size

Management

UCM module instantiation shall attempt a retry.

available for persistent data handled by the Persistency of installed packages. The UCM needs to figure out from traversing the minimum storage requirement from existing PersistencyDeployments whether specific packages can be installed from the perspective of available storage

Note that the minimum storage requirement of PersistencyDeployment needs to include space for the handling of the storage, which shall be calculated by the tooling that creates the manifest information inside the

rollback retries initiated by the Ucm Subordinate.

update retries initiated by the Ucm Subordinate.

retries initiated by the Ucm Subordinate.

*Class* **UcmRetryStrategy**

<span id="page-98-1"></span>maximum NumberOf Retries

<span id="page-98-2"></span>retryInterval Time

maxAvailable Persistency StorageSpace <span id="page-98-4"></span>Implementation.

[verifyUpdate](#page-98-7)

*Class* **UcmSubordinateModuleInstantiation**

*Class* **UcmToTimeBaseResourceMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Base ARObject*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *[Referrable](#page-94-2)*

*Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*Note* This meta-class describes the configuration of the retry strategy for a sub-class of UcmModule

*Aggregated by* UcmMasterModuleInstantiation.blockInconsistent, UcmMasterModuleInstantiation.serviceBusy, Ucm

<span id="page-98-5"></span>**Table A.13: UcmRetryStrategy**

*Note* This meta-class represents the ability to define the deployment of a UCM Subordinate instantiation. *Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-94-2)*, *[UcmModuleInstantiation](#page-97-3)*

<span id="page-98-6"></span>prepareRollback [UcmRetryStrategy](#page-98-4) 0..1 aggr This attribute identifies the configuration of prepare

<span id="page-98-3"></span>prepareUpdate [UcmRetryStrategy](#page-98-4) 0..1 aggr This attribute identifies the configuration of prepare

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

**Tags:** atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Note* This meta-class maps the UCM Module Instantiation to the TimeSync Module Instantiation.

<span id="page-98-7"></span>verifyUpdate [UcmRetryStrategy](#page-98-4) 0..1 aggr This attribute identifies the configuration of verify update

**Table A.14: UcmSubordinateModuleInstantiation**

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

5

99 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*[Identifiable](#page-91-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-94-2)*, *UploadableDeployment*

MasterModuleInstantiation.updateSessionRejected, [UcmSubordinateModuleInstantiation](#page-98-5)[.prepare](#page-98-6) [Rollback,](#page-98-6) [UcmSubordinateModuleInstantiation](#page-98-5)[.prepareUpdate,](#page-98-3) [UcmSubordinateModuleInstantiation](#page-98-5)[.](#page-98-7)

PositiveInteger 0..1 attr This attribute defines the maximum number of time the

TimeValue 0..1 attr This attribute defines the time (in seconds) between two retry attempts.

<span id="page-98-0"></span>PositiveInteger 0..1 attr This attribute names the maximum amount of space

space.

package.

Management

4

ucm [UcmModuleInstantiation](#page-97-3) 0..1 ref This reference identifies the relevant UcmModule

**Table A.15: UcmToTimeBaseResourceMapping**

100 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

TimeBaseResource 0..1 ref This reference identifies the relevant TimeBaseResource.

Instantiation.

*Class* **UcmToTimeBaseResourceMapping**

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

<span id="page-99-0"></span>timeBase Resource Management

<span id="page-100-0"></span>**B Production Errors**

<span id="page-100-1"></span>**B.1 ROLLBACK FAILED**

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

<span id="page-100-3"></span>**B.3 CANCEL FAILED**

This chapter lists all production errors of the [UCM](#page-8-2).

*Diagnostic Event (Error Name)* UCM\_ROLLBACK\_FAILED

<span id="page-100-2"></span>**B.2 HISTORY RECORD FAILED**

<span id="page-100-5"></span>**[SWS\_UCM\_00323] Diagnostic Event: RollBack failed** d

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* UCM succeeds in retrying Rollback

*Diagnostic Event (Error Name)* UCM\_HISTORY\_RECORD\_FAILED *Description* UCM failed to record history entry

*Failed condition* UCM fails to record history

*Diagnostic Event (Error Name)* UCM\_CANCEL\_FAILED

*Monitoring condition* This DTC is set during an Updating context

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Update sequence is completed with Finish()

*Description* UCM failed to rollback one or several Software Clusters.

*Failed condition* UCM fails to rollback one or several Software Clusters

<span id="page-100-4"></span>**[SWS\_UCM\_00320] Diagnostic Event: History recording failed** d

<span id="page-100-6"></span>**[SWS\_UCM\_00325] Diagnostic Event: Campaign cancelling failed** d

*Failed condition* UCM fails to stop the processing of a software package on call of Cancel

*Description* UCM failed to stop the ongoing Processing after a call of Cancel method was received

101 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-101-0"></span>**B.4 MISSING DEPENDENCIES**

<span id="page-101-1"></span>**B.5 OLD VERSION PACKAGE**

<span id="page-101-2"></span>**B.6 PREPAREUPDATE FAILED**

*Diagnostic Event (Error Name)* UCM\_PREPAREUPDATE\_FAILED

*Failed condition* UCM fails to call PrepareUpdate

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Subsequent call of PrepareUpdate succeeds

*Diagnostic Event (Error Name)* UCM\_MISSING\_DEPENDENCIES

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* UCM detects all dependencies are fulfilled

*Diagnostic Event (Error Name)* UCM\_OLD\_VERSION\_PACKAGE

Software Clusters

previously removed

diagnostic error

**ing dependencies** d

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

<span id="page-101-4"></span>**[SWS\_UCM\_00326] Diagnostic Event: Activation not possible because of miss-**

*Description* Software Cluster dependencies are not fulfilled with the set of currently processed

<span id="page-101-5"></span>**[SWS\_UCM\_00327] Diagnostic Event: Installing old software is not allowed** d

*Description* Attempt to update to older Software Cluster version than currently present and than

currently present and than previously removed, UCM shall report this failure as

*Failed condition* If there has been an attempt to update a Software Cluster to older version than

*Passed condition* If UCM succeeded to update, UCM shall report the Prepassed status

<span id="page-101-3"></span>**[SWS\_UCM\_00322] Diagnostic Event: PrepareUpdate call to SM failed** d

102 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

*Description* SM returned a negative result on call of PrepareUpdate()

*Failed condition* UCM detects an unmet dependency among the new Software Cluster set

Management

<span id="page-102-0"></span>**B.7 UPDATE SESSION REJECTED**

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

c*[\(RS\\_UCM\\_00045\)](#page-20-1)*

<span id="page-102-1"></span>**B.8 VERIFICATION FAILED**

*Diagnostic Event (Error Name)* UCM\_VERIFICATION\_FAILED

*Description* SM returned a negative result on the VerifyUpdate call

*Failed condition* UCM receives a negative result on calling VerifyUpdate

*Monitoring condition* This DTC is set during an Updating context

*Passed condition* Update sequence is completed with Finish()

*Diagnostic Event (Error Name)* UCM\_UPDATE\_SESSION\_REJECTED *Description* UCM failed to start an update session *Monitoring condition* This DTC is set during an Updating context *Failed condition* SM returns kRejected on RequestUpdateSession *Passed condition* Subsequent call of RequestUpdateSession succeeds

<span id="page-102-2"></span>**[SWS\_UCM\_00321] Diagnostic Event: Update session with SM rejected** d

<span id="page-102-3"></span>**[SWS\_UCM\_00324] Diagnostic Event: Verification with SM at activation failed** d

103 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

<span id="page-103-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

104 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-55-0) can also be used for interaction between Functional Clusters.

<span id="page-103-1"></span>**C.1 Overview**

provider.

<span id="page-103-2"></span>**C.2 Interfaces Tables**

<span id="page-103-3"></span>**C.2.1 UCM update notification**

might depend e.g. on the used Operating System.

Management

<span id="page-104-0"></span>**D Security Analysis of Installation and Update**

the selected topics:

channel.

be installed.

<span id="page-104-2"></span>**D.2 Securing Calls to UCM**

tion, is additionally required.

<span id="page-104-1"></span>**D.1 Securing Software Package**

Package after the authentication is done at TransferExit.

This chapter presents a summary for the security analysis of the UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice on

UCM is responsible for applying changes of the platform and applications contained in the Software Packages it receives. Therefore, integrity and authenticity of Software Packages are critical to protect system integrity. It shall be ensured that the Software Packages are neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that Software Package resides in UCM before being activated shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Software

Information disclosure is another security threat category that might be applicable to Software Packages. Packages that contain sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and authenticity when being persisted or transmitted over a communication

Another aspect of protecting Software Update Packages is their freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Update Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can

UCM provides a very critical functionality in the platform that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to UCM, meaning only legitimate callers should be allowed to reach the UCM service interface. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the UCM interface shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of communica-

105 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Management

Moreover, some API methods of the UCM interface returns sensitive information about the platform. This subset (GetSwClusterInfo, GetSwClusterChangeInfo, GetHistory, GetSwPackages) shall be protected against information disclosure and should only be

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to UCM. The attack could block the calls to or the response from UCM. In both cases the caller of the service may assume that UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both UCM and the UCM Client consider reporting security events when same calls repeatedly received at UCM or calls repeatedly fail at the caller side. This information could potentially be picked up by Intrusion Detection Systems or Anomaly

According to the current specification, the available resources for transferring a Software Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. A similar case is possible for processing of Software Package, as the resources are only checked at the beginning but not reserved. In this regard, a solution could be to reserve the necessary resources for the Software Package transfer or processing from the beginning to prevent attacks aiming

At the same time, reserving the resources might provide opportunity to the attacker in other scenarios. The specification allows transferring multiple Software Packages in parallel. Consequently, a misbehaving or compromised client can open unlimited number of transfer sessions causing UCM to run out of resources. To cope with this

The AUTOSAR specification does not enforce any expiry time for the established transfer sessions. As a result, the resources that are hold by an ongoing session will not be released no matter how long time it takes. At the same time, in certain cases it may take a long time for larger software packages to be transferred to UCM, especially when they are received from external sources with weak connectivity on-the-fly. However, a timeout may be considered for such a transfer to prevent attackers from

106 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

mounting denial of service attacks by long term allocation of resources.

scenario, a threshold for the number of parallel transfer sessions can be defined.

reachable over a channel that provides confidentiality.

<span id="page-105-0"></span>**D.3 Suppressing Call to UCM**

Detection Systems.

at such scenarios.

<span id="page-105-2"></span>**D.5 Zombie Sessions**

<span id="page-105-1"></span>**D.4 Resource Starvation**

Management

<span id="page-106-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R19-11.**

<span id="page-106-2"></span>**E.1.1 Added Specification Items in R19-11**

[SWS\_UCM\_00009] [UCM](#page-8-2) exposing its identifier

[\[SWS\\_UCM\\_00163\]](#page-51-4) Action in Cleaning-up state

[\[SWS\\_UCM\\_00166\]](#page-37-6) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-37-5) Cancelling streamed packages

[\[SWS\\_UCM\\_00165\]](#page-37-1) Processing from stream

[SWS\_UCM\_00170] Log message retrieving [SWS\_UCM\_00171] Log level changing

[SWS\_UCM\_00172] Log messages removing [\[SWS\\_UCM\\_00173\]](#page-58-5) UCMIdentifierType table [SWS\_UCM\_00174] SwNameVectorType table

[\[SWS\\_UCM\\_00175\]](#page-59-4) StrongRevisionLabelString table [\[SWS\\_UCM\\_00176\]](#page-59-5) SwNameVersionType table

[SWS\_UCM\_00177] SwNameVersionVectorType table

[SWS\_UCM\_00179] RequiredPort VehicleStateManager [SWS\_UCM\_00180] RequiredPort VehicleDriverApplication

ing state

[SWS\_UCM\_00178] ProvidedPort VehiclePackageManagement

[SWS\_UCM\_00181] ProvidedInterface VehiclePackageManagement [SWS\_UCM\_00182] RequiredInterface VehicleDriverApplication [SWS\_UCM\_00183] RequiredInterface VehicleStateManager

[SWS\_UCM\_00210] Transferring of software packages on kProcessApproving or kProcess-

5

107 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00164\]](#page-51-5) Cleaning up of Software Packages

[\[SWS\\_UCM\\_00168\]](#page-37-7) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-37-8) Finishing transfer while processing from stream

[SWS\_UCM\_00105] UCM confidential information handling

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-106-1"></span>**E.1 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00161\]](#page-40-1) Check Software Package version compatibility against [UCM](#page-8-2) version

[\[SWS\\_UCM\\_00162\]](#page-51-3) Entering the Cleaning-up state after a RevertProcessedSwPackages call

Management

4

[SWS\_UCM\_01007] Start transfer of a [Vehicle Package](#page-9-3) or [Software Package](#page-9-0)to [UCM Mas-](#page-8-9)

[SWS\_UCM\_01001] [UCM Master](#page-8-9) processes [Vehicle Package](#page-9-3) [SWS\_UCM\_01002] [UCM Master](#page-8-9) shall provide UCM services [SWS\_UCM\_01003] [UCM Master](#page-8-9) checks states of [UCM](#page-8-2) subordinates

[SWS\_UCM\_01005] [UCM Master](#page-8-9) is discovering [UCM](#page-8-2)s in vehicle [SWS\_UCM\_01006] [Vehicle Package](#page-9-3) transfer to [UCM Master](#page-8-9)

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-8-9) with Vehicle Driver

[SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

State Manager [SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

[SWS\_UCM\_01113] Switching vehicle into update mode

[SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain

[SWS\_UCM\_01201] Sequential orchestration of campaigns

[SWS\_UCM\_01205] [UCM Master](#page-8-9) internal state persistency [SWS\_UCM\_01206] Trigger on kTransferApproving state

[SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[SWS\_UCM\_01207] Trigger on kTransferring state [SWS\_UCM\_01208] Trigger on kProcessApproving state

[SWS\_UCM\_01209] Trigger on kProcessing state

[SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01114] SafetyPolicyType table

[SWS\_UCM\_01177] CampaignStateType table

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01204] Initial state

[ter](#page-8-9)

[SWS\_UCM\_01004] Only one [UCM Master](#page-8-9) shall be active per network domain

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-9-3) to [UCM Master](#page-8-9) [SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-9-3) to [UCM Master](#page-8-9) [SWS\_UCM\_01010] Delete a [Vehicle Package](#page-9-3) transferred to [UCM Master](#page-8-9)

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-9-1) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-9-1) in [Backend](#page-8-18) [SWS\_UCM\_01103] Inform [Backend](#page-8-18) of needed [Software Clusters](#page-9-1) for an update

[SWS\_UCM\_01107] [UCM Master](#page-8-9) provides progress information to Vehicle Driver

[SWS\_UCM\_01109] Vehicle State Manager shall provide to [UCM Master](#page-8-9) a safety state

[SWS\_UCM\_01110] [UCM Master](#page-8-9) shall be able to set the safety policy to be computed by Vehicle

5

108 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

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

109 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01225] Transition from kTransferApproving state to kIdle state

[SWS\_UCM\_01228] Transition from kTransferring state to kProcessing state

[SWS\_UCM\_01232] Transition from kProcessApproving state to kIdle state

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01238] Transition from kActivateApproving state to kIdle state [SWS\_UCM\_01239] Transition from kActivating state to kRollingBack state [SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state [SWS\_UCM\_01241] Transition from kVehicleChecking state to kRollingBack state

[SWS\_UCM\_01242] Transition from kVehicleChecking state to kIdle state [SWS\_UCM\_01243] Transition from kRollingBack state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_01245] Cancellation during activation shall be possible [SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01247] Method to read History Report [SWS\_UCM\_01248] Content of History Report

[SWS\_UCM\_01301] [Vehicle Package](#page-9-3) authentication

[SWS\_UCM\_01302] [Vehicle Package](#page-9-3) authentication failure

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

[SWS\_UCM\_01303] Dependencies between [Software Packages](#page-9-0)

[SWS\_UCM\_01304] Confidential information protection

<span id="page-109-0"></span>**E.1.2 Changed Specification Items in R19-11**

[\[SWS\\_UCM\\_00003\]](#page-38-4) Cancelling the package processing

[\[SWS\\_UCM\\_00018\]](#page-38-5) Providing Progress Information

[\[SWS\\_UCM\\_00111\]](#page-50-0) Entering the Rolled-back state [\[SWS\\_UCM\\_00112\]](#page-26-1) [Software Cluster](#page-9-1) and version

<span id="page-109-1"></span>**E.1.3 Deleted Specification Items in R19-11**

[SWS\_UCM\_00012] Log message retrieving [SWS\_UCM\_00114] ActivateOptionType table

**Number Heading**

[SWS\_UCM\_00144] Log error

[\[SWS\\_UCM\\_00027\]](#page-43-0) Delta Package activation [\[SWS\\_UCM\\_00071\]](#page-59-3) SwNameType table

[\[SWS\\_UCM\\_00017\]](#page-40-0) Sequential [Software Package](#page-9-0) Processing

[\[SWS\\_UCM\\_00081\]](#page-48-3) Processing state of Package Management

[\[SWS\\_UCM\\_00104\]](#page-41-2) Consistency Check of processed Package

[\[SWS\\_UCM\\_00130\]](#page-27-1) [Software Cluster](#page-9-1) and version error

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-50-1) Entering the RollingBack state after a Rollback call

[\[SWS\\_UCM\\_00146\]](#page-51-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00149\]](#page-48-6) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00103\]](#page-53-8) Update to older [Software Cluster](#page-9-1) version than currently present

[\[SWS\\_UCM\\_00151\]](#page-48-7) Entering the Ready state of Package Management after a Cancel call [\[SWS\\_UCM\\_00155\]](#page-50-2) Entering the RollingBack state after a failure in the Verifying state

**Table E.2: Changed Specification Items in R19-11**

**Table E.3: Deleted Specification Items in R19-11**

110 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

**Number Heading**

[SWS\_UCM\_00102] Update state

[\[SWS\\_UCM\\_CON-](#page-27-3)[STR\\_00001\]](#page-27-3)

Management

<span id="page-110-0"></span>**E.1.4 Added Constraints in R19-11**

<span id="page-110-1"></span>**E.1.5 Changed Constraints in R19-11**

<span id="page-110-2"></span>**E.1.6 Deleted Constraints in R19-11**

<span id="page-110-4"></span>**E.2.1 Added Specification Items in R20-11**

[\[SWS\\_UCM\\_00200\]](#page-37-2) Failing authentication

[SWS\_UCM\_00201] Delta Package dependency error [\[SWS\\_UCM\\_00202\]](#page-54-2) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-34-6) [TransferData](#page-72-1) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-34-4) [TransferData](#page-72-1) IncorrectBlock [\[SWS\\_UCM\\_00205\]](#page-34-5) [TransferData](#page-72-1) IncorrectSize

**Number Heading**

[SWS\_UCM\_00186] [SWS\_UCM\_00187]

<span id="page-110-3"></span>**E.2 Constraint and Specification Item History of this document**

[\[SWS\\_UCM\\_00190\]](#page-53-6) Reinstallation of older [Software Cluster](#page-9-1) version than previously removed

[\[SWS\\_UCM\\_00192\]](#page-21-3) [Software Cluster](#page-9-1) life-cycle state transition from kAdded to kPresent [\[SWS\\_UCM\\_00193\]](#page-21-4) [Software Cluster](#page-9-1) life-cycle state transition from kUpdated to kPresent [\[SWS\\_UCM\\_00194\]](#page-22-1) [Software Cluster](#page-9-1) life-cycle state transition from kRemoved to kPresent

5

111 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**according to AUTOSAR Release R20-11.**

[\[SWS\\_UCM\\_00184\]](#page-28-3) Persistent data clean-up after Software Cluster removal [\[SWS\\_UCM\\_00185\]](#page-53-3) Provide Software Cluster general information

[\[SWS\\_UCM\\_00191\]](#page-21-2) [Software Cluster](#page-9-1) life-cycle state kAdded

[\[SWS\\_UCM\\_00195\]](#page-21-5) [Software Cluster](#page-9-1) life-cycle state kUpdated [\[SWS\\_UCM\\_00196\]](#page-21-6) [Software Cluster](#page-9-1) life-cycle state kRemoved

[\[SWS\\_UCM\\_00197\]](#page-22-2) End of [Software Cluster](#page-9-1) life-cycle state from state kAdded [\[SWS\\_UCM\\_00198\]](#page-22-3) End of [Software Cluster](#page-9-1) life-cycle state from state kRemoved

[\[SWS\\_UCM\\_00199\]](#page-22-4) Reporting of [Software Cluster](#page-9-1) reaching end of life-cycle

none

none

none

Management

4

**Number Heading**

[\[SWS\\_UCM\\_00206\]](#page-34-1) [TransferData](#page-72-1) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-34-0) [TransferData](#page-72-1) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-34-7) [TransferData](#page-72-1) OperationNotPermitted [SWS\_UCM\_00209] [TransferData](#page-72-1) PackageInconsistent [SWS\_UCM\_00211] [TransferData](#page-72-1) TransferInterrupted [\[SWS\\_UCM\\_00212\]](#page-36-6) [TransferExit](#page-73-0) InvalidTransferId

[\[SWS\\_UCM\\_00213\]](#page-36-2) [TransferExit](#page-73-0) InvalidPackageManifest [\[SWS\\_UCM\\_00214\]](#page-37-3) [DeleteTransfer](#page-69-1) InvalidTransferId

[\[SWS\\_UCM\\_00215\]](#page-37-4) [DeleteTransfer](#page-69-1) OperationNotPermitted

[\[SWS\\_UCM\\_00217\]](#page-40-5) [ProcessSwPackage](#page-71-0) InsufficientMemory [\[SWS\\_UCM\\_00218\]](#page-40-7) [ProcessSwPackage](#page-71-0) InvalidTransferId

[\[SWS\\_UCM\\_00219\]](#page-39-1) [ProcessSwPackage](#page-71-0) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-42-5) [GetSwProcessProgress](#page-71-2) InvalidTransferId [SWS\_UCM\_00230] [ProcessSwPackage](#page-71-0) AuthenticationFailed [\[SWS\\_UCM\\_00231\]](#page-40-2) [ProcessSwPackage](#page-71-0) IncompatibleDelta

[\[SWS\\_UCM\\_00236\]](#page-42-3) [RevertProcessedSwPackages](#page-72-0) NotAbleToRevertPackages [\[SWS\\_UCM\\_00237\]](#page-42-4) [RevertProcessedSwPackages](#page-72-0) OperationNotPermitted

5

112 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00216\]](#page-33-4) Validity of TransferId

[SWS\_UCM\_00232] [ProcessSwPackage](#page-71-0)

[\[SWS\\_UCM\\_00235\]](#page-41-4) [Cancel](#page-68-4) InvalidTransferId

[SWS\_UCM\_00233] [Cancel](#page-68-4) Operation CancelFailed [\[SWS\\_UCM\\_00234\]](#page-41-3) [Cancel](#page-68-4) OperationNotPermitted

[SWS\_UCM\_00238] [Rollback](#page-72-3) NotAbleToRollback [\[SWS\\_UCM\\_00239\]](#page-45-7) [Rollback](#page-72-3) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-46-2) [Finish](#page-69-0) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-44-3) [Activate](#page-68-3) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-44-1) [Activate](#page-68-3) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-34-2) Too big block size received by UCM

[\[SWS\\_UCM\\_00245\]](#page-25-3) Software Cluster category

[\[SWS\\_UCM\\_00257\]](#page-29-2) Update session

[\[SWS\\_UCM\\_00258\]](#page-29-3) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-46-4) Ending the update session

[SWS\_UCM\_00251] [SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255] [SWS\_UCM\_00256]

[SWS\_UCM\_00250] [TransferData](#page-72-1) AuthenticationFailed

Management

4

[\[SWS\\_UCM\\_00261\]](#page-49-3) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

[\[SWS\\_UCM\\_00260\]](#page-49-0) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[SWS\_UCM\_01012] TransferVehiclePackage InsufficientComputationPower

[SWS\_UCM\_01011] TransferVehiclePackage InsufficientMemory

[SWS\_UCM\_01013] Too big block size received by [UCM Master](#page-8-9)

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval [SWS\_UCM\_01119] Report information of [Software Packages](#page-9-0)

[SWS\_UCM\_01120] Provide [Software Packages](#page-9-0) general information

[SWS\_UCM\_01124] Supported protocols by [D-PDU API](#page-8-19) implementation

[SWS\_UCM\_01129] SAE J2534-1 and RP 1210a compatibility

[SWS\_UCM\_01133] PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK) [SWS\_UCM\_01134] Not used [D-PDU API](#page-8-19) function return codes

[SWS\_UCM\_01266] Subordinate Not Available On The Network [SWS\_UCM\_01267] Vehicle State Manager Communication Error [SWS\_UCM\_01268] Vehicle Driver Interface Communication Error

[SWS\_UCM\_01269] Campaign cancellation history

[SWS\_UCM\_01270] New campaign disabling [SWS\_UCM\_01271] New campaign enabling

[SWS\_UCM\_01121] Adaptive Platform interface provided for Flashing Adapter [SWS\_UCM\_01122] Supported physical layers by [D-PDU API](#page-8-19) implementation [SWS\_UCM\_01123] Supported application layers by [D-PDU API](#page-8-19) implementation

[SWS\_UCM\_01125] Separation of [D-PDU API](#page-8-19)-Software with the [MVCI](#page-8-20) protocol module firmware

[SWS\_UCM\_01132] PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_

5

113 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

CLEAR\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_STOP\_MSG\_FILTER)

**Number Heading**

[\[SWS\\_UCM\\_00262\]](#page-49-4) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-49-5) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-50-3) Update verification rejected

[SWS\_UCM\_01014] Packages transferring sequence [SWS\_UCM\_01015] Invalid Vehicle Package manifest

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01016] Invalid Package Manifest [SWS\_UCM\_01017] RequestedPackage field

[SWS\_UCM\_01126] Root description file ([RDF](#page-8-21)) [SWS\_UCM\_01127] Module Description File ([MDF](#page-8-22)) [SWS\_UCM\_01128] Symbolic names and IDs

[SWS\_UCM\_01130] ComPrimitives in RawMode [SWS\_UCM\_01131] PDUIoCtl(PDU\_IOCTL\_RESET)

[SWS\_UCM\_01265] TransferState field

[SWS\_UCM\_01178]

Management

4

**Table E.4: Added Specification Items in R20-11**

5

114 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

UCM confidential information handling

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-53-5)[STR\\_00002\]](#page-53-5)

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[SWS\_UCM\_CON-

[\[SWS\\_UCM\\_00031\]](#page-58-3) [\[SWS\\_UCM\\_00032\]](#page-60-5) [\[SWS\\_UCM\\_00038\]](#page-60-4) [\[SWS\\_UCM\\_00039\]](#page-60-3)

[SWS\_UCM\_01305] [Vehicle Package](#page-9-3) format

STR\_00005] Safety state change

STR\_00009] Safety policy change

[SWS\_UCM\_01306] TransferExit Invalid package manifest

STR\_00003] Exclusive use of Vehicle Driver Interface

STR\_00006] Exclusive use of Vehicle State Manager

STR\_00008] Switching vehicle into update mode

STR\_00011] Flashing Adapter provided interface

STR\_00010] UCM Client update sequence

<span id="page-113-0"></span>**E.2.2 Changed Specification Items in R20-11**

[\[SWS\\_UCM\\_00018\]](#page-38-5) Providing Progress Information [\[SWS\\_UCM\\_00020\]](#page-46-3) Finishing the packages activation [\[SWS\\_UCM\\_00025\]](#page-43-3) Activation of [SoftwareCluster](#page-94-0)s

[SWS\_UCM\_00028] [Software Package](#page-9-0) Authentication

[\[SWS\\_UCM\\_00029\]](#page-40-3) Consistency Check of Manifest

[\[SWS\\_UCM\\_00026\]](#page-44-2) Dependency Check [\[SWS\\_UCM\\_00027\]](#page-43-0) Delta Package activation

**Number Heading**

STR\_00004] Unsupported safety policy by Vehicle driver interface

STR\_00007] Unsupported safety policy by Vehicle State Manager

Management

4

[\[SWS\\_UCM\\_00069\]](#page-32-0) Report information on [Software Packages](#page-9-0)

[\[SWS\\_UCM\\_00098\]](#page-35-1) [Software Package](#page-9-0) Authentication failure

[\[SWS\\_UCM\\_00088\]](#page-31-1) Preparation of data transfer [\[SWS\\_UCM\\_00092\]](#page-36-1) Software Package integrity

[\[SWS\\_UCM\\_00110\]](#page-45-3) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-50-0) Entering the kRolled-Back state [\[SWS\\_UCM\\_00112\]](#page-26-1) [Software Cluster](#page-9-1) and version

[\[SWS\\_UCM\\_00130\]](#page-27-1) [Software Cluster](#page-9-1) and version error

[\[SWS\\_UCM\\_00145\]](#page-32-3) Sequential order of data transfer

[\[SWS\\_UCM\\_00158\]](#page-51-9) Cleanup of interrupted actions

[\[SWS\\_UCM\\_00166\]](#page-37-6) Processing from stream state

[\[SWS\\_UCM\\_00165\]](#page-37-1) Processing from stream

[\[SWS\\_UCM\\_00148\]](#page-36-5) Transfer sequence order

[\[SWS\\_UCM\\_00107\]](#page-43-1) Activated state

[\[SWS\\_UCM\\_00115\]](#page-52-3) History

[\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00132\]](#page-63-2) [\[SWS\\_UCM\\_00133\]](#page-63-3) [\[SWS\\_UCM\\_00134\]](#page-64-2) [\[SWS\\_UCM\\_00135\]](#page-64-3) [\[SWS\\_UCM\\_00136\]](#page-75-3)

[\[SWS\\_UCM\\_00084\]](#page-48-5) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-49-1) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00126\]](#page-50-1) Entering the kRolling-Back state after a Rollback call

[\[SWS\\_UCM\\_00137\]](#page-38-2) Processing several update [Software Packages](#page-9-0)

[\[SWS\\_UCM\\_00147\]](#page-51-6) Return to the Idle state from Cleaning-up state

[\[SWS\\_UCM\\_00149\]](#page-48-6) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-48-9) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-49-2) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00151\]](#page-48-7) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-50-2) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-51-3) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-72-0) call

5

115 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00044\]](#page-62-5)

[\[SWS\\_UCM\\_00071\]](#page-59-3) [\[SWS\\_UCM\\_00073\]](#page-68-0) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00078\]](#page-62-3) [\[SWS\\_UCM\\_00079\]](#page-62-4) Management

4

**Number Heading**

[\[SWS\\_UCM\\_00173\]](#page-58-5) [SWS\_UCM\_00174] [\[SWS\\_UCM\\_00175\]](#page-59-4) [\[SWS\\_UCM\\_00176\]](#page-59-5) [SWS\_UCM\_00177] [SWS\_UCM\_00178] [SWS\_UCM\_00179] [SWS\_UCM\_00180] [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183]

[SWS\_UCM\_01114] [SWS\_UCM\_01177]

[\[SWS\\_UCM\\_00167\]](#page-37-5) Cancelling streamed packages

[\[SWS\\_UCM\\_00168\]](#page-37-7) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-37-8) Finishing transfer while processing from stream

[SWS\_UCM\_00210] Transferring of software packages on kProcessing state

[SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-9-3) to [UCM Master](#page-8-9) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-9-0) to [UCM Master](#page-8-9)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-9-3) transferred to [UCM Master](#page-8-9)

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-9-1) in vehicle [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-9-1) in [Backend](#page-8-18) [SWS\_UCM\_01103] Inform [Backend](#page-8-18) of needed [Software Clusters](#page-9-1) for an update

[SWS\_UCM\_01107] [UCM Master](#page-8-9) provides progress information to Vehicle Driver

[SWS\_UCM\_01207] Trigger on kSoftwarePackage\_Transferring state

warePackage\_Transferring state

[SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state to kIdle state [SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to kSoft-

[SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state to kIdle state [SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state to kProcess-

5

116 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-9-3) or [Software Package](#page-9-0) to [UCM Mas-](#page-8-9)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-9-3) or [Software Package](#page-9-0) to [UCM](#page-8-9)

[SWS\_UCM\_01003] [UCM Master](#page-8-9) checks states of [UCM](#page-8-2) subordinates

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-8-9) with Vehicle Driver

[SWS\_UCM\_01109] [UCM Master](#page-8-9) provides a safety policy interface

[ter](#page-8-9)

[Master](#page-8-9)

[SWS\_UCM\_01110] [UCM Master](#page-8-9) SafetyState method

ing state

[SWS\_UCM\_01203] CampaignState field

Management

4

**Table E.5: Changed Specification Items in R20-11**

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01239] Transition from kActivating state to kCancelling state

[SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state

[SWS\_UCM\_01236] Transition from kProcessing state to kIdle state

[SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_00082] Exit from Processing state of Package Management

[SWS\_UCM\_00141] [UCM](#page-8-2) insufficient memory for parallel data transfer [SWS\_UCM\_00142] Prevent software from blocking the Rollback operation

5

117 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01245] Cancellation during activation shall be possible [SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01302] [Vehicle Package](#page-9-3) authentication failure

**Number Heading**

[\[SWS\\_UCM\\_CON-](#page-27-3)[STR\\_00001\]](#page-27-3)

[SWS\_UCM\_01229] SafetyPolicy while processing stream

[SWS\_UCM\_01247] Method to read History Report

<span id="page-116-0"></span>**E.2.3 Deleted Specification Items in R20-11**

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

**Table E.6: Deleted Specification Items in R20-11**

118 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00171] Log level changing

<span id="page-117-0"></span>**E.2.4 Added Constraints in R20-11**

<span id="page-117-1"></span>**E.2.5 Changed Constraints in R20-11**

none

none

[SWS\_UCM\_00172] Log messages removing

[SWS\_UCM\_01002] [UCM Master](#page-8-9) shall provide UCM services [SWS\_UCM\_01106] Exclusive use of Vehicle Driver Interface

[SWS\_UCM\_01111] Exclusive use of Vehicle State Manager

proving state

[SWS\_UCM\_01113] Switching vehicle into update mode [SWS\_UCM\_01115] VehicleStateManagerErrorDomain [SWS\_UCM\_01116] VehicleDriverApplicationErrorDomain [SWS\_UCM\_01206] Trigger on kTransferApproving state [SWS\_UCM\_01208] Trigger on kProcessApproving state [SWS\_UCM\_01211] Trigger on kActivateApproving state

[SWS\_UCM\_01108] Unsupported safety policy by Vehicle driver interface

[SWS\_UCM\_01112] Unsupported safety policy by Vehicle State Manager

Management

<span id="page-118-0"></span>**E.2.6 Deleted Constraints in R20-11**

<span id="page-118-2"></span>**E.3.1 Added Specification Items in R21-11**

[\[SWS\\_UCM\\_00270\]](#page-52-2) UCM internal state persistency [\[SWS\\_UCM\\_00271\]](#page-52-5) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00278\]](#page-41-5) [Cancel](#page-68-4) error handling order

[\[SWS\\_UCM\\_00280\]](#page-44-4) [Activate](#page-68-3) VerificationFailed [\[SWS\\_UCM\\_00281\]](#page-44-5) [Activate](#page-68-3) error handling order [\[SWS\\_UCM\\_00282\]](#page-45-4) [Rollback](#page-72-3) error handling order

[\[SWS\\_UCM\\_00275\]](#page-33-3) [TransferData](#page-72-1) error handling order [\[SWS\\_UCM\\_00276\]](#page-35-2) [TransferExit](#page-73-0) error handling order [\[SWS\\_UCM\\_00277\]](#page-39-2) [ProcessSwPackage](#page-71-0) error handling order

[\[SWS\\_UCM\\_00283\]](#page-36-4) [DeleteTransfer](#page-69-1) error handling order

[Finish](#page-69-0) call

[\[SWS\\_UCM\\_00289\]](#page-34-3) [TransferData](#page-72-1) TransferFailed

[SWS\_UCM\_01019] [UCM Master](#page-8-9) initialization

[\[SWS\\_UCM\\_00272\]](#page-31-2) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-54-3) [UCM](#page-8-2) initialization

**Number Heading**

[SWS\_UCM\_00268] [SWS\_UCM\_00269]

[\[SWS\\_UCM\\_00273\]](#page-28-4)

[\[SWS\\_UCM\\_00286\]](#page-22-5)

[\[SWS\\_UCM\\_00287\]](#page-22-6)

[\[SWS\\_UCM\\_00288\]](#page-75-22)

<span id="page-118-1"></span>**E.3 Constraint and Specification Item History of this document**

Persistent data clean-up after Software Cluster update that removes a

**according to AUTOSAR Release R21-11.**

[\[SWS\\_UCM\\_00265\]](#page-48-1) state transition due to [ProcessSwPackage](#page-71-0) error [\[SWS\\_UCM\\_00266\]](#page-48-0) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00267\]](#page-40-4) Error when checksum is not recognised at processing time

[\[SWS\\_UCM\\_00279\]](#page-41-6) [RevertProcessedSwPackages](#page-72-0) error handling order

[kPresent](#page-61-5) in case of [Finish](#page-69-0) call

[SWS\_UCM\_01018] TransferVehiclePackage BusyWithCampaign

[SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle

[\[SWS\\_UCM\\_00285\]](#page-40-6) Removing or updating a [Software Cluster](#page-9-1) not existing in the [Machine](#page-8-5)

5

119 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[Software Cluster](#page-9-1) life-cycle state transition from [kRemoved](#page-61-7) to

End of [Software Cluster](#page-9-1) life-cycle state from state [kAdded](#page-61-4) in case of

none

Management

4

Software Package and Software Cluster shortNames

**Table E.7: Added Specification Items in R21-11**

Entering the Ready state of Package Management after a successful

**Number Heading**

[SWS\_UCM\_01272] VehicleCheck call not permitted

CONSTR\_00013] Confidential information protection

CONSTR\_00015] Trigger on kVehicleChecking state

<span id="page-119-0"></span>**E.3.2 Changed Specification Items in R21-11**

[\[SWS\\_UCM\\_00004\]](#page-53-2) Report software information [SWS\_UCM\_00009] [UCM](#page-8-2) exposing its identifier

[\[SWS\\_UCM\\_00020\]](#page-46-3) Finishing the packages activation

[\[SWS\\_UCM\\_00080\]](#page-48-2) Idle state of Package Management

[\[SWS\\_UCM\\_00092\]](#page-36-1) Software Package integrity

[\[SWS\\_UCM\\_00107\]](#page-43-1) Activated state

[\[SWS\\_UCM\\_00104\]](#page-41-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00081\]](#page-48-3) Processing state of Package Management

processing operation

[\[SWS\\_UCM\\_00084\]](#page-48-5) Entering the kActivating state of Package Management [\[SWS\\_UCM\\_00085\]](#page-49-1) Entering the kActivated state of Package Management

[\[SWS\\_UCM\\_00103\]](#page-53-8) Update to older [Software Cluster](#page-9-1) version than currently present

5

120 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00017\]](#page-40-0) Sequential [Software Package](#page-9-0) Processing

**Number Heading**

[\[SWS\\_UCM\\_00030\]](#page-53-7) Report changes

[\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00044\]](#page-62-5) [\[SWS\\_UCM\\_00078\]](#page-62-3)

[\[SWS\\_UCM\\_00083\]](#page-48-4)

[SWS\_UCM\_01273] CancelCampaign CancelFailed error

[SWS\_UCM\_01274] CancelCampaign OperationNotPermitted error

[SWS\_UCM\_01136] [SWS\_UCM\_01137] [SWS\_UCM\_01138]

[\[SWS\\_UCM\\_-](#page-25-1) [CONSTR\\_00012\]](#page-25-1) [SWS\_UCM\_-

[\[SWS\\_UCM\\_-](#page-27-4) [CONSTR\\_00014\]](#page-27-4)

[SWS\_UCM\_-

Management

4

**Number Heading**

[\[SWS\\_UCM\\_00115\]](#page-52-3) History

[\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00133\]](#page-63-3) [\[SWS\\_UCM\\_00134\]](#page-64-2) [\[SWS\\_UCM\\_00136\]](#page-75-3)

[\[SWS\\_UCM\\_00152\]](#page-48-8)

[\[SWS\\_UCM\\_00176\]](#page-59-5) [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183]

[SWS\_UCM\_00186]

[\[SWS\\_UCM\\_00190\]](#page-53-6)

[\[SWS\\_UCM\\_00193\]](#page-21-4)

[\[SWS\\_UCM\\_00194\]](#page-22-1)

[\[SWS\\_UCM\\_00110\]](#page-45-3) Rolling-back the software update [\[SWS\\_UCM\\_00111\]](#page-50-0) Entering the [kRollingBack](#page-63-13) state

[\[SWS\\_UCM\\_00130\]](#page-27-1) [Software Cluster](#page-9-1) and version error

dependency

[\[SWS\\_UCM\\_00163\]](#page-51-4) Action in Cleaning-up state

[\[SWS\\_UCM\\_00164\]](#page-51-5) Cleaning up of Software Packages [\[SWS\\_UCM\\_00166\]](#page-37-6) Processing from stream state [\[SWS\\_UCM\\_00167\]](#page-37-5) Cancelling streamed packages

removed

[kPresent](#page-61-5)

[\[SWS\\_UCM\\_00168\]](#page-37-7) Transferring while processing from stream

[\[SWS\\_UCM\\_00169\]](#page-37-8) Finishing transfer while processing from stream

[\[SWS\\_UCM\\_00185\]](#page-53-3) Provide [SoftwareCluster](#page-94-0) general information

[\[SWS\\_UCM\\_00191\]](#page-21-2) [Software Cluster](#page-9-1) life-cycle state [kAdded](#page-61-4)

[\[SWS\\_UCM\\_00146\]](#page-51-2) Entering the Cleaning-up state after a Finish call [\[SWS\\_UCM\\_00147\]](#page-51-6) Return to the Idle state from Cleaning-up state [\[SWS\\_UCM\\_00149\]](#page-48-6) Return to the Idle state from Processing state

[\[SWS\\_UCM\\_00153\]](#page-48-9) Action in kActivating state of Package Management [\[SWS\\_UCM\\_00154\]](#page-49-2) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00151\]](#page-48-7) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-50-2) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00162\]](#page-51-3) Entering the Cleaning-up state after a [RevertProcessedSwPackages](#page-72-0) call

Entering the Ready state of Package Management after a missing

Reinstallation of older [Software Cluster](#page-9-1) version than previously

[Software Cluster](#page-9-1) life-cycle state transition from kUpdated to

[Software Cluster](#page-9-1) life-cycle state transition from [kRemoved](#page-61-7) to [kPresent](#page-61-5) in case of [RevertProcessedSwPackages](#page-72-0) call

[\[SWS\\_UCM\\_00192\]](#page-21-3) [Software Cluster](#page-9-1) life-cycle state transition from [kAdded](#page-61-4) to [kPresent](#page-61-5)

5

121 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00127\]](#page-51-1) Finishing update sequence

[\[SWS\\_UCM\\_00126\]](#page-50-1) Entering the [kRollingBack](#page-63-13) state after a Rollback call

Management

4

End of [Software Cluster](#page-9-1) life-cycle state from state [kAdded](#page-61-4) in case of

[\[SWS\\_UCM\\_00195\]](#page-21-5) [Software Cluster](#page-9-1) life-cycle state kUpdated [\[SWS\\_UCM\\_00196\]](#page-21-6) [Software Cluster](#page-9-1) life-cycle state [kRemoved](#page-61-7)

[RevertProcessedSwPackages](#page-72-0) call [\[SWS\\_UCM\\_00198\]](#page-22-3) End of [Software Cluster](#page-9-1) life-cycle state from state [kRemoved](#page-61-7)

[SWS\_UCM\_00210] Transferring of software packages on kProcessing state

[\[SWS\\_UCM\\_00237\]](#page-42-4) [RevertProcessedSwPackages](#page-72-0) OperationNotPermitted

[\[SWS\\_UCM\\_00260\]](#page-49-0) PrepareUpdate, VerifyUpdate and PrepareRollback orders

[SWS\_UCM\_01003] [UCM Master](#page-8-9) checks states of [UCM](#page-8-2) subordinates [SWS\_UCM\_01011] TransferVehiclePackage InsufficientMemory

[\[SWS\\_UCM\\_00261\]](#page-49-3) PrepareUpdate, VerifyUpdate and PrepareRollback synchronous calls

[SWS\_UCM\_01103] Inform [Backend](#page-8-18) of needed [Software Packages](#page-9-0) for an update

5

122 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_UCM\\_00200\]](#page-37-2) Failing authentication

[SWS\_UCM\_00209] [TransferData](#page-72-1) PackageInconsistent

[\[SWS\\_UCM\\_00214\]](#page-37-3) [DeleteTransfer](#page-69-1) InvalidTransferId

[\[SWS\\_UCM\\_00239\]](#page-45-7) [Rollback](#page-72-3) OperationNotPermitted [\[SWS\\_UCM\\_00240\]](#page-46-2) [Finish](#page-69-0) OperationNotPermitted [\[SWS\\_UCM\\_00241\]](#page-44-3) [Activate](#page-68-3) OperationNotPermitted [\[SWS\\_UCM\\_00242\]](#page-44-1) [Activate](#page-68-3) PreActivationFailed [\[SWS\\_UCM\\_00243\]](#page-34-2) Too big block size received by UCM

[\[SWS\\_UCM\\_00213\]](#page-36-2) [TransferExit](#page-73-0) InvalidPackageManifest

[\[SWS\\_UCM\\_00215\]](#page-37-4) [DeleteTransfer](#page-69-1) OperationNotPermitted [\[SWS\\_UCM\\_00220\]](#page-42-5) [GetSwProcessProgress](#page-71-2) InvalidTransferId

[\[SWS\\_UCM\\_00197\]](#page-22-2)

[SWS\_UCM\_00251] [SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255]

[SWS\_UCM\_01114]

[\[SWS\\_UCM\\_00257\]](#page-29-2) Update session

[\[SWS\\_UCM\\_00258\]](#page-29-3) Update session rejected [\[SWS\\_UCM\\_00259\]](#page-46-4) Ending the update session

[\[SWS\\_UCM\\_00262\]](#page-49-4) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-49-5) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-50-3) Update verification rejected

[SWS\_UCM\_01015] Invalid Vehicle Package manifest

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01109] [UCM Master](#page-8-9) provides a safety interface

[SWS\_UCM\_01016] Invalid Package Manifest

Management

4

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring state [SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state to kIdle state

kSoftwarePackage\_Transferring state [SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state to kIdle state

[SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to

[SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state to

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state [SWS\_UCM\_01236] Transition from kProcessing state to kCancelling state [SWS\_UCM\_01239] Transition from kActivating state to kCancelling state

[SWS\_UCM\_01242] Transition from kVehicleChecking state to kIdle state

UCM confidential information handling

5

123 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01243] Transition from kCancelling state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_01246] Unreachable UCM during update campaign

CONSTR\_00004] Unsupported safety by Vehicle driver interface

CONSTR\_00006] Exclusive use of Vehicle State Manager

[SWS\_UCM\_01247] Method to read History Report

[SWS\_UCM\_01265] TransferState field

CONSTR\_00005] Safety state change

[\[SWS\\_UCM\\_-](#page-53-5) [CONSTR\\_00002\]](#page-53-5)

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_01270] New campaign disabling

[SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state [SWS\_UCM\_01241] Transition from kVehicleChecking state to kCancelling state

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

kProcessing state [SWS\_UCM\_01229] SafetyConditions while processing stream

[SWS\_UCM\_01207] Trigger on kSoftwarePackage\_Transferring state

**Number Heading**

[SWS\_UCM\_01204] Initial state

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01209] Trigger on kProcessing state [SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01215] Trigger on kCancelling state [SWS\_UCM\_01216] Final action on kCancelling state [SWS\_UCM\_01217] Monitoring of UCM subordinates

Management

4

**Table E.8: Changed Specification Items in R21-11**

CONSTR\_00007] Unsupported safety conditions by Vehicle State Manager

CONSTR\_00008] Switching vehicle into update mode

CONSTR\_00009] Safety condition change

<span id="page-123-0"></span>**E.3.3 Deleted Specification Items in R21-11**

[SWS\_UCM\_00201] Delta Package dependency error [SWS\_UCM\_00211] [TransferData](#page-72-1) TransferInterrupted

[SWS\_UCM\_00233] [Cancel](#page-68-4) Operation CancelFailed [SWS\_UCM\_00250] [TransferData](#page-72-1) AuthenticationFailed

[Master](#page-8-9)

[Master](#page-8-9)

[SWS\_UCM\_01213] Trigger on kVehicleChecking state

[SWS\_UCM\_01304] Confidential information protection

CONSTR\_00010] UCM Client update sequence

[SWS\_UCM\_01245] Cancellation during activation shall be possible

[SWS\_UCM\_00230] [ProcessSwPackage](#page-71-0) AuthenticationFailed

[SWS\_UCM\_01001] [UCM Master](#page-8-9) processes [Vehicle Package](#page-9-3)

[SWS\_UCM\_01004] Only one [UCM Master](#page-8-9) shall be active per network domain [SWS\_UCM\_01006] Start transfer of a [Vehicle Package](#page-9-3) to [UCM Master](#page-8-9) [SWS\_UCM\_01007] Start transfer of a [Software Package](#page-9-0) to [UCM Master](#page-8-9)

[SWS\_UCM\_01010] Delete a [Vehicle Package](#page-9-3) transferred to [UCM Master](#page-8-9) [SWS\_UCM\_01012] TransferVehiclePackage InsufficientComputationPower [SWS\_UCM\_01102] Get information of available [Software Clusters](#page-9-1) in [Backend](#page-8-18)

[SWS\_UCM\_01008] Transfer data of a [Vehicle Package](#page-9-3) or [Software Package](#page-9-0) to [UCM](#page-8-9)

[SWS\_UCM\_01009] Exit the transfer of a [Vehicle Package](#page-9-3) or [Software Package](#page-9-0) to [UCM](#page-8-9)

**Table E.9: Deleted Specification Items in R21-11**

124 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

**Number Heading**

[SWS\_UCM\_00093] Transfer sequence

[SWS\_UCM\_00232] [ProcessSwPackage](#page-71-0)

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

Management

<span id="page-124-0"></span>**E.3.4 Added Constraints in R21-11**

<span id="page-124-1"></span>**E.3.5 Changed Constraints in R21-11**

<span id="page-124-2"></span>**E.3.6 Deleted Constraints in R21-11**

<span id="page-124-4"></span>**E.4.1 Added Specification Items in R22-11**

[\[SWS\\_UCM\\_00292\]](#page-52-6) History elements ordering [\[SWS\\_UCM\\_00293\]](#page-43-4) VerifyUpdate method

[\[SWS\\_UCM\\_00294\]](#page-34-8) Unsupported package format for UCM

[SWS\_UCM\_00298] Retry Strategy for UpdateSessionRejected

[\[SWS\\_UCM\\_00302\]](#page-45-6) Rollback failing is triggering production error

[SWS\_UCM\_01307] [Vehicle Package](#page-9-3) format not supported

CONSTR\_00016] OTA Client use of RequestedPackage field

CONSTR\_00017] Interaction of [UCM Master](#page-8-9) with Vehicle Driver

[\[SWS\\_UCM\\_00301\]](#page-51-7) Retry ro Rollback again when UCM is in kRollingBackFailed state

[SWS\_UCM\_01308] Check Vehicle Package version compatibility against UCM Master version

**Table E.10: Added Specification Items in R22-11**

125 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_00297] Retry Strategy for ServiceBusy

[\[SWS\\_UCM\\_00303\]](#page-52-7) failing to record history

[\[SWS\\_UCM\\_00299\]](#page-45-5) Verify rolled back Software Clusters [\[SWS\\_UCM\\_00300\]](#page-50-4) Software Cluster failing to rollback

[SWS\_UCM\_01020] Retry Strategy for BlockInconsistent [SWS\_UCM\_01275] Safety conditions during activation

**Number Heading**

[SWS\_UCM\_00290] [SWS\_UCM\_00291]

[SWS\_UCM\_00296]

[SWS\_UCM\_-

[SWS\_UCM\_-

<span id="page-124-3"></span>**E.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R22-11.**

none

none

none

Management

<span id="page-125-0"></span>**E.4.2 Changed Specification Items in R22-11**

[\[SWS\\_UCM\\_00001\]](#page-38-1) Starting the package processing [\[SWS\\_UCM\\_00003\]](#page-38-4) Cancelling the package processing

[\[SWS\\_UCM\\_00005\]](#page-45-2) Rollback to the software prior to Finish the update process

[\[SWS\\_UCM\\_00004\]](#page-53-2) Report software information

[\[SWS\\_UCM\\_00008\]](#page-32-1) Executing the data transfer [\[SWS\\_UCM\\_00018\]](#page-38-5) Providing Progress Information [\[SWS\\_UCM\\_00022\]](#page-43-2) Activation of [Software Clusters](#page-9-1) [\[SWS\\_UCM\\_00025\]](#page-43-3) Activation of [SoftwareCluster](#page-94-0)s

[\[SWS\\_UCM\\_00027\]](#page-43-0) Delta Package version applicability

[\[SWS\\_UCM\\_00069\]](#page-32-0) Report information on [Software Packages](#page-9-0)

[\[SWS\\_UCM\\_00087\]](#page-36-3) Insufficient amount of data transferred

[\[SWS\\_UCM\\_00099\]](#page-29-1) Update of [Adaptive Application](#page-8-4)

[\[SWS\\_UCM\\_00104\]](#page-41-2) Integrity Check of processed Package

[\[SWS\\_UCM\\_00111\]](#page-50-0) Entering the [kRollingBack](#page-63-13) state [SWS\_UCM\_00120] Runtime dependencies check

[\[SWS\\_UCM\\_00098\]](#page-35-1) [Software Package](#page-9-0) Authentication failure

than previously removed

[\[SWS\\_UCM\\_00092\]](#page-36-1) Software Package integrity

[\[SWS\\_UCM\\_00107\]](#page-43-1) Activated state

[\[SWS\\_UCM\\_00085\]](#page-49-1) Entering the kActivated state of Package Management

Update to older [Software Cluster](#page-9-1) version than currently present and

5

126 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00026\]](#page-44-2) Dependency Check

[\[SWS\\_UCM\\_00030\]](#page-53-7) Report changes

[\[SWS\\_UCM\\_00031\]](#page-58-3) [\[SWS\\_UCM\\_00032\]](#page-60-5) [\[SWS\\_UCM\\_00038\]](#page-60-4) [\[SWS\\_UCM\\_00039\]](#page-60-3) [\[SWS\\_UCM\\_00040\]](#page-61-2) [\[SWS\\_UCM\\_00044\]](#page-62-5)

[\[SWS\\_UCM\\_00071\]](#page-59-3) [\[SWS\\_UCM\\_00073\]](#page-68-0) [\[SWS\\_UCM\\_00077\]](#page-61-3) [\[SWS\\_UCM\\_00078\]](#page-62-3) [\[SWS\\_UCM\\_00079\]](#page-62-4)

[\[SWS\\_UCM\\_00103\]](#page-53-8)

[\[SWS\\_UCM\\_00131\]](#page-68-1) [\[SWS\\_UCM\\_00132\]](#page-63-2) [\[SWS\\_UCM\\_00133\]](#page-63-3) [\[SWS\\_UCM\\_00134\]](#page-64-2)

**Number Heading**

Management

4

[\[SWS\\_UCM\\_00151\]](#page-48-7) Entering the Ready state of Package Management after a Cancel call

[\[SWS\\_UCM\\_00155\]](#page-50-2) Entering the kRolling-Back state after a failure in the kVerifying state

[\[SWS\\_UCM\\_00161\]](#page-40-1) Check Software Package version compatibility against [UCM](#page-8-2) version

[\[SWS\\_UCM\\_00137\]](#page-38-2) Processing several update [Software Packages](#page-9-0)

[\[SWS\\_UCM\\_00154\]](#page-49-2) Entering the Verifying state of Package Management

[\[SWS\\_UCM\\_00184\]](#page-28-3) Persistent data clean-up after Software Cluster removal

[Software Cluster](#page-9-1) life-cycle state transition from [kUpdating](#page-61-6) to

5

127 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00185\]](#page-53-3) Provide [SoftwareCluster](#page-94-0) general information

[\[SWS\\_UCM\\_00195\]](#page-21-5) [Software Cluster](#page-9-1) life-cycle state [kUpdating](#page-61-6)

[kPresent](#page-61-5)

[\[SWS\\_UCM\\_00206\]](#page-34-1) [TransferData](#page-72-1) InsufficientMemory [\[SWS\\_UCM\\_00207\]](#page-34-0) [TransferData](#page-72-1) BlockInconsistent [\[SWS\\_UCM\\_00208\]](#page-34-7) [TransferData](#page-72-1) OperationNotPermitted [\[SWS\\_UCM\\_00219\]](#page-39-1) [ProcessSwPackage](#page-71-0) OperationNotPermitted [\[SWS\\_UCM\\_00231\]](#page-40-2) [ProcessSwPackage](#page-71-0) IncompatibleDelta

[\[SWS\\_UCM\\_00242\]](#page-44-1) [Activate](#page-68-3) PrepareUpdateFailed

[\[SWS\\_UCM\\_00245\]](#page-25-3) Software Cluster category

[\[SWS\\_UCM\\_00200\]](#page-37-2) Failing authentication

[\[SWS\\_UCM\\_00202\]](#page-54-2) Trusted Platform compliance [\[SWS\\_UCM\\_00203\]](#page-34-6) [TransferData](#page-72-1) InvalidTransferId [\[SWS\\_UCM\\_00204\]](#page-34-4) [TransferData](#page-72-1) IncorrectBlock [\[SWS\\_UCM\\_00205\]](#page-34-5) [TransferData](#page-72-1) IncorrectSize

**Number Heading**

[\[SWS\\_UCM\\_00160\]](#page-52-4) Processing results records

[\[SWS\\_UCM\\_00167\]](#page-37-5) Cancelling streamed packages

[\[SWS\\_UCM\\_00135\]](#page-64-3) [\[SWS\\_UCM\\_00136\]](#page-75-3)

[\[SWS\\_UCM\\_00173\]](#page-58-5) [\[SWS\\_UCM\\_00175\]](#page-59-4) [\[SWS\\_UCM\\_00176\]](#page-59-5) [SWS\_UCM\_00177] [SWS\_UCM\_00178] [SWS\_UCM\_00179] [SWS\_UCM\_00180] [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183]

[SWS\_UCM\_00186] [SWS\_UCM\_00187]

[\[SWS\\_UCM\\_00193\]](#page-21-4)

[SWS\_UCM\_00251]

Management

4

Persistent data clean-up after Software Cluster update that removes a

[\[SWS\\_UCM\\_00285\]](#page-40-6) Removing or updating a [Software Cluster](#page-9-1) not existing in the [Machine](#page-8-5)

[kPresent](#page-61-5) in case of [Finish](#page-69-0) call

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-9-1) in vehicle

5

128 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01018] TransferVehiclePackage BusyWithCampaign

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-8-9) with Vehicle Driver [SWS\_UCM\_01109] [UCM Master](#page-8-9) provides a safety interface

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval [SWS\_UCM\_01119] Report information of [Software Packages](#page-9-0)

[Software Cluster](#page-9-1) life-cycle state transition from [kRemoved](#page-61-7) to

End of [Software Cluster](#page-9-1) life-cycle state from state [kAdded](#page-61-4) in case of

**Number Heading**

[\[SWS\\_UCM\\_00257\]](#page-29-2) Update session

[\[SWS\\_UCM\\_00258\]](#page-29-3) Update session rejected [\[SWS\\_UCM\\_00262\]](#page-49-4) Update preparation rejected [\[SWS\\_UCM\\_00263\]](#page-49-5) Update preparation failure [\[SWS\\_UCM\\_00264\]](#page-50-3) Update verification rejected

[\[SWS\\_UCM\\_00270\]](#page-52-2) UCM internal state persistency

process

[\[SWS\\_UCM\\_00280\]](#page-44-4) [Activate](#page-68-3) VerificationFailed [\[SWS\\_UCM\\_00281\]](#page-44-5) [Activate](#page-68-3) error handling order [\[SWS\\_UCM\\_00282\]](#page-45-4) [Rollback](#page-72-3) error handling order

[\[SWS\\_UCM\\_00275\]](#page-33-3) [TransferData](#page-72-1) error handling order [\[SWS\\_UCM\\_00276\]](#page-35-2) [TransferExit](#page-73-0) error handling order [\[SWS\\_UCM\\_00277\]](#page-39-2) [ProcessSwPackage](#page-71-0) error handling order

[Finish](#page-69-0) call

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01017] RequestedPackage field

[\[SWS\\_UCM\\_00272\]](#page-31-2) Transfer block size

[\[SWS\\_UCM\\_00274\]](#page-54-3) [UCM](#page-8-2) initialization

[\[SWS\\_UCM\\_00265\]](#page-48-1) state transition due to [ProcessSwPackage](#page-71-0) error [\[SWS\\_UCM\\_00266\]](#page-48-0) OperationNotPermitted error and UCM state

[SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255] [SWS\_UCM\_00256]

[SWS\_UCM\_00268] [SWS\_UCM\_00269]

[\[SWS\\_UCM\\_00273\]](#page-28-4)

[\[SWS\\_UCM\\_00286\]](#page-22-5)

[\[SWS\\_UCM\\_00287\]](#page-22-6)

[\[SWS\\_UCM\\_00288\]](#page-75-22)

[SWS\_UCM\_01114]

Management

4

[SWS\_UCM\_01120] Provide [Software Packages](#page-9-0) general information [SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle

**Number Heading**

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01215] Trigger on kCancelling state [SWS\_UCM\_01216] Final action on kCancelling state

state

state

state

[SWS\_UCM\_01248] Content of History Report

[SWS\_UCM\_01271] New campaign enabling

[SWS\_UCM\_01272] VehicleCheck call not permitted [SWS\_UCM\_01301] [Vehicle Package](#page-9-3) authentication

kCancelling state

[SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01266] Subordinate Not Available On The Network [SWS\_UCM\_01267] Vehicle State Manager Communication Error [SWS\_UCM\_01268] Vehicle Driver Interface Communication Error

[SWS\_UCM\_01243] Transition from kCancelling state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

kTransferring states

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring and

kTransferring state to kCancelling state

[SWS\_UCM\_01236] Transition from kProcessing state and kUpdating state to kCancelling

[SWS\_UCM\_01239] Transition from kActivating state and kUpdating state to kCancelling

[SWS\_UCM\_01242] Transition from kVehicleChecking state and kUpdating state to kIdle

5

129 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01241] Transition from kVehicleChecking state and kUpdating state to

kTransferring state to kProcessing state and kUpdating state

[SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state and

[SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state and kTransferring state to kCancelling state

[SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state and

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

[SWS\_UCM\_01136] [SWS\_UCM\_01137] [SWS\_UCM\_01138] [SWS\_UCM\_01177] [SWS\_UCM\_01178] Management

4

**Table E.11: Changed Specification Items in R22-11**

**Number Heading**

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_-

[SWS\_UCM\_01305] [Vehicle Package](#page-9-3) format

CONSTR\_00005] Safety state change

CONSTR\_00009] Safety condition change

CONSTR\_00013] Confidential information protection

<span id="page-129-0"></span>**E.4.3 Deleted Specification Items in R22-11**

[SWS\_UCM\_00009] [UCM](#page-8-2) exposing its identifier

[SWS\_UCM\_00086] Unsupported method calls

[SWS\_UCM\_00238] [Rollback](#page-72-3) NotAbleToRollback

<span id="page-129-1"></span>**E.4.4 Added Constraints in R22-11**

[SWS\_UCM\_01110] [UCM Master](#page-8-9) SafetyState method

[SWS\_UCM\_00028] [Software Package](#page-9-0) Authentication

[SWS\_UCM\_00209] [TransferData](#page-72-1) PackageInconsistent

[SWS\_UCM\_01107] [UCM Master](#page-8-9) provides progress information to Vehicle Driver

**Table E.12: Deleted Specification Items in R22-11**

130 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

**Number Heading**

[SWS\_UCM\_00174]

none

CONSTR\_00015] Trigger on kVehicleChecking state

[SWS\_UCM\_01306] TransferExit Invalid package manifest

CONSTR\_00006] Exclusive use of Vehicle State Manager

CONSTR\_00004] Unsupported safety by Vehicle driver interface

CONSTR\_00007] Unsupported safety conditions by Vehicle State Manager

Management

<span id="page-130-0"></span>**E.4.5 Changed Constraints in R22-11**

<span id="page-130-1"></span>**E.4.6 Deleted Constraints in R22-11**

<span id="page-130-3"></span>**E.5.1 Added Specification Items in R23-11**

[\[SWS\\_UCM\\_00319\]](#page-27-2) Semantic versionning

[\[SWS\\_UCM\\_00306\]](#page-28-2) Persistent data uri change at update

**Number Heading**

<span id="page-130-2"></span>**E.5 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R23-11.**

[\[SWS\\_UCM\\_00305\]](#page-28-1) Persistent data uri at [Software Cluster](#page-9-1) installation

[\[SWS\\_UCM\\_00314\]](#page-65-5) Definition of ImplementationDataType DependencyType

[\[SWS\\_UCM\\_00311\]](#page-53-4) Provide [SoftwareCluster](#page-94-0) general information

[\[SWS\\_UCM\\_00320\]](#page-100-4) Diagnostic Event: History recording failed

[\[SWS\\_UCM\\_00325\]](#page-100-6) Diagnostic Event: Campaign cancelling failed

[\[SWS\\_UCM\\_00329\]](#page-28-5) Activate [kPersistencyAllocationFailed](#page-75-5)

[\[SWS\\_UCM\\_00323\]](#page-100-5) Diagnostic Event: RollBack failed

[\[SWS\\_UCM\\_00321\]](#page-102-2) Diagnostic Event: Update session with SM rejected [\[SWS\\_UCM\\_00322\]](#page-101-3) Diagnostic Event: PrepareUpdate call to SM failed

[\[SWS\\_UCM\\_00324\]](#page-102-3) Diagnostic Event: Verification with SM at activation failed

[\[SWS\\_UCM\\_00327\]](#page-101-5) Diagnostic Event: Installing old software is not allowed

[\[SWS\\_UCM\\_00309\]](#page-58-4) Definition of ImplementationDataType UCMIdentifierAndVersionType

[\[SWS\\_UCM\\_00312\]](#page-65-3) Definition of ImplementationDataType SwClusterManifestInfoType [\[SWS\\_UCM\\_00313\]](#page-65-4) Definition of ImplementationDataType DependencyVectorType

[\[SWS\\_UCM\\_00316\]](#page-67-5) Definition of ImplementationDataType DependencyOperatorType [\[SWS\\_UCM\\_00317\]](#page-66-2) Definition of ImplementationDataType LogicalOperationType [\[SWS\\_UCM\\_00318\]](#page-66-3) Definition of ImplementationDataType DependencyRoleType

[\[SWS\\_UCM\\_00315\]](#page-67-4) Definition of ImplementationDataType DependencyCompareConditionType

[\[SWS\\_UCM\\_00326\]](#page-101-4) Diagnostic Event: Activation not possible because of missing dependencies

**Table E.13: Added Specification Items in R23-11**

131 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

none

none

Management

<span id="page-131-0"></span>**E.5.2 Changed Specification Items in R23-11**

[\[SWS\\_UCM\\_00038\]](#page-60-4) Definition of ImplementationDataType SwPackageStateType [\[SWS\\_UCM\\_00039\]](#page-60-3) Definition of ImplementationDataType SwPackageInfoType [\[SWS\\_UCM\\_00077\]](#page-61-3) Definition of ImplementationDataType SwClusterStateType [\[SWS\\_UCM\\_00078\]](#page-62-3) Definition of ImplementationDataType SwClusterInfoType

[\[SWS\\_UCM\\_00131\]](#page-68-1) Definition of ServiceInterface PackageManagement [\[SWS\\_UCM\\_00132\]](#page-63-2) Definition of ImplementationDataType ActionType [\[SWS\\_UCM\\_00133\]](#page-63-3) Definition of ImplementationDataType ResultType [\[SWS\\_UCM\\_00134\]](#page-64-2) Definition of ImplementationDataType HistoryType

[\[SWS\\_UCM\\_00135\]](#page-64-3) Definition of ImplementationDataType HistoryVectorType

[\[SWS\\_UCM\\_00184\]](#page-28-3) Persistent data clean-up after Software Cluster removal

[\[SWS\\_UCM\\_00236\]](#page-42-3) [RevertProcessedSwPackages](#page-72-0) NotAbleToRevertPackages

Persistent data clean-up after Software Cluster update that removes a

[\[SWS\\_UCM\\_00185\]](#page-53-3) Provide [SoftwareCluster](#page-94-0) general information

[\[SWS\\_UCM\\_00266\]](#page-48-0) OperationNotPermitted error and UCM state

[\[SWS\\_UCM\\_00279\]](#page-41-6) [RevertProcessedSwPackages](#page-72-0) error handling order

**Table E.14: Changed Specification Items in R23-11**

132 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[\[SWS\\_UCM\\_00271\]](#page-52-5) Keeping history of failure error code

process

[\[SWS\\_UCM\\_00278\]](#page-41-5) [Cancel](#page-68-4) error handling order

[\[SWS\\_UCM\\_00281\]](#page-44-5) [Activate](#page-68-3) error handling order

[\[SWS\\_UCM\\_00292\]](#page-52-6) History elements ordering

[\[SWS\\_UCM\\_00274\]](#page-54-3) [UCM](#page-8-2) initialization

[\[SWS\\_UCM\\_00203\]](#page-34-6) [TransferData](#page-72-1) InvalidTransferId

[\[SWS\\_UCM\\_00245\]](#page-25-3) Software Cluster category [\[SWS\\_UCM\\_00262\]](#page-49-4) Update preparation rejected [\[SWS\\_UCM\\_00264\]](#page-50-3) Update verification rejected

[\[SWS\\_UCM\\_00273\]](#page-28-4)

[\[SWS\\_UCM\\_00136\]](#page-75-3) Definition of Application Error Domain of functional cluster UCM [\[SWS\\_UCM\\_00161\]](#page-40-1) Check Software Package version compatibility against [UCM](#page-8-2) version [\[SWS\\_UCM\\_00175\]](#page-59-4) Definition of ImplementationDataType StrongRevisionLabelString

**Number Heading**

[\[SWS\\_UCM\\_00026\]](#page-44-2) Dependency Check

Management

<span id="page-132-0"></span>**E.5.3 Deleted Specification Items in R23-11**

[SWS\_UCM\_00120] Runtime dependencies check

[SWS\_UCM\_00297] Retry Strategy for ServiceBusy

[SWS\_UCM\_01014] Packages transferring sequence [SWS\_UCM\_01015] Invalid Vehicle Package manifest

[SWS\_UCM\_01016] Invalid Package Manifest [SWS\_UCM\_01017] RequestedPackage field

[SWS\_UCM\_01019] [UCM Master](#page-8-9) initialization

[SWS\_UCM\_01020] Retry Strategy for BlockInconsistent

[SWS\_UCM\_00298] Retry Strategy for UpdateSessionRejected

[SWS\_UCM\_01003] [UCM Master](#page-8-9) checks states of [UCM](#page-8-2) subordinates [SWS\_UCM\_01005] [UCM Master](#page-8-9) is discovering [UCM](#page-8-2)s in vehicle

[SWS\_UCM\_01011] TransferVehiclePackage InsufficientMemory

[SWS\_UCM\_01018] TransferVehiclePackage BusyWithCampaign

[SWS\_UCM\_01101] Provide information of installed [Software Clusters](#page-9-1) in vehicle

5

133 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01013] Too big block size received by [UCM Master](#page-8-9)

[SWS\_UCM\_00210] Transferring of software packages on kProcessing state

**Number Heading**

[SWS\_UCM\_00177] [SWS\_UCM\_00178] [SWS\_UCM\_00179] [SWS\_UCM\_00180] [SWS\_UCM\_00181] [SWS\_UCM\_00182] [SWS\_UCM\_00183] [SWS\_UCM\_00186] [SWS\_UCM\_00187]

[SWS\_UCM\_00251] [SWS\_UCM\_00252] [SWS\_UCM\_00253] [SWS\_UCM\_00254] [SWS\_UCM\_00255] [SWS\_UCM\_00256] [SWS\_UCM\_00268] [SWS\_UCM\_00269] [SWS\_UCM\_00290] [SWS\_UCM\_00291] [SWS\_UCM\_00296] Management

4

[SWS\_UCM\_01125] Separation of [D-PDU API](#page-8-19)-Software with the [MVCI](#page-8-20) protocol module firmware

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(

PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(

PDU\_IOCTL\_STOP\_MSG\_FILTER)

[SWS\_UCM\_01103] Inform [Backend](#page-8-18) of needed [Software Packages](#page-9-0) for an update

[SWS\_UCM\_01105] Interaction of [UCM Master](#page-8-9) with Vehicle Driver [SWS\_UCM\_01109] [UCM Master](#page-8-9) provides a safety interface

[SWS\_UCM\_01118] UCM Master waiting for vehicle driver approval [SWS\_UCM\_01119] Report information of [Software Packages](#page-9-0)

[SWS\_UCM\_01120] Provide [Software Packages](#page-9-0) general information

[SWS\_UCM\_01124] Supported protocols by [D-PDU API](#page-8-19) implementation

[SWS\_UCM\_01129] SAE J2534-1 and RP 1210a compatibility

[SWS\_UCM\_01133] PDUIoCtl(PDU\_IOCTL\_SEND\_BREAK) [SWS\_UCM\_01134] Not used [D-PDU API](#page-8-19) function return codes [SWS\_UCM\_01135] Get Software Clusters descriptions from a vehicle

[SWS\_UCM\_01201] Sequential orchestration of campaigns

[SWS\_UCM\_01205] [UCM Master](#page-8-9) internal state persistency

[SWS\_UCM\_01214] Final action on kVehicleChecking state

[SWS\_UCM\_01209] Trigger on kProcessing state [SWS\_UCM\_01212] Trigger on kActivating state

[SWS\_UCM\_01215] Trigger on kCancelling state

[SWS\_UCM\_01207] Trigger on kSoftwarePackage\_Transferring state

5

134 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01203] CampaignState field

[SWS\_UCM\_01204] Initial state

[SWS\_UCM\_01121] Adaptive Platform interface provided for Flashing Adapter [SWS\_UCM\_01122] Supported physical layers by [D-PDU API](#page-8-19) implementation [SWS\_UCM\_01123] Supported application layers by [D-PDU API](#page-8-19) implementation

[SWS\_UCM\_01117] UCM Master SafetyState field

[SWS\_UCM\_01126] Root description file ([RDF](#page-8-21)) [SWS\_UCM\_01127] Module Description File ([MDF](#page-8-22)) [SWS\_UCM\_01128] Symbolic names and IDs

[SWS\_UCM\_01130] ComPrimitives in RawMode [SWS\_UCM\_01131] PDUIoCtl(PDU\_IOCTL\_RESET)

**Number Heading**

[SWS\_UCM\_01114]

[SWS\_UCM\_01132]

[SWS\_UCM\_01136] [SWS\_UCM\_01137] [SWS\_UCM\_01138] [SWS\_UCM\_01177] [SWS\_UCM\_01178] Management

4

[SWS\_UCM\_01220] Transition from kIdle state to kVehiclePackageTransferring and

kTransferring state to kCancelling state

kSoftwarePackage\_Transferring state

[SWS\_UCM\_01236] Transition from kProcessing state and kUpdating state to kCancelling

[SWS\_UCM\_01239] Transition from kActivating state and kUpdating state to kCancelling

[SWS\_UCM\_01242] Transition from kVehicleChecking state and kUpdating state to kIdle

kTransferring state to kProcessing state and kUpdating state

[SWS\_UCM\_01221] Transition from kVehiclePackageTransferring state and

[SWS\_UCM\_01222] Transition from kVehiclePackageTransferring state to

[SWS\_UCM\_01227] Transition from kSoftwarePackage\_Transferring state and kTransferring state to kCancelling state

[SWS\_UCM\_01228] Transition from kSoftwarePackage\_Transferring state and

[SWS\_UCM\_01240] Transition from kActivating state to kVehicleChecking state [SWS\_UCM\_01241] Transition from kVehicleChecking state and kUpdating state to

[SWS\_UCM\_01234] Transition from kProcessing state to kActivating state

**Number Heading**

[SWS\_UCM\_01216] Final action on kCancelling state [SWS\_UCM\_01217] Monitoring of UCM subordinates

[SWS\_UCM\_01218] Transition from kIdle state to kSyncing state [SWS\_UCM\_01219] Transition from kSyncing state to kIdle state

kTransferring states

[SWS\_UCM\_01229] SafetyConditions while processing stream

kCancelling state

[SWS\_UCM\_01246] Unreachable UCM during update campaign

[SWS\_UCM\_01266] Subordinate Not Available On The Network [SWS\_UCM\_01267] Vehicle State Manager Communication Error [SWS\_UCM\_01268] Vehicle Driver Interface Communication Error

[SWS\_UCM\_01243] Transition from kCancelling state to kIdle state [SWS\_UCM\_01244] Cancellation of an update campaign shall be possible

state

state

state

[SWS\_UCM\_01247] Method to read History Report [SWS\_UCM\_01248] Content of History Report

[SWS\_UCM\_01269] Campaign cancellation history

[SWS\_UCM\_01272] VehicleCheck call not permitted

[SWS\_UCM\_01275] Safety conditions during activation

[SWS\_UCM\_01273] CancelCampaign CancelFailed error

[SWS\_UCM\_01274] CancelCampaign OperationNotPermitted error

5

135 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

[SWS\_UCM\_01270] New campaign disabling [SWS\_UCM\_01271] New campaign enabling

[SWS\_UCM\_01265] TransferState field

Management

4

[SWS\_UCM\_01308] Check Vehicle Package version compatibility against UCM Master version **Table E.15: Deleted Specification Items in R23-11**

**Number Heading**

[SWS\_UCM\_01301] [Vehicle Package](#page-9-3) authentication

[SWS\_UCM\_01305] [Vehicle Package](#page-9-3) format

<span id="page-135-0"></span>**E.5.4 Added Constraints in R23-11**

<span id="page-135-1"></span>**E.5.5 Changed Constraints in R23-11**

<span id="page-135-2"></span>**E.5.6 Deleted Constraints in R23-11**

Safety state change

Exclusive use of Vehicle Driver Interface

Exclusive use of Vehicle State Manager

Unsupported safety conditions by Vehicle State Manager

5

136 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Unsupported safety by Vehicle driver interface

**Number Heading**

[SWS\_UCM\_- CONSTR\_- 00003]

[SWS\_UCM\_- CONSTR\_- 00004]

[SWS\_UCM\_- CONSTR\_- 00005]

[SWS\_UCM\_- CONSTR\_- 00006]

[SWS\_UCM\_- CONSTR\_- 00007]

none

none

[SWS\_UCM\_01302] [Vehicle Package](#page-9-3) authentication failure [SWS\_UCM\_01303] Dependencies between [Software Packages](#page-9-0)

[SWS\_UCM\_01306] TransferExit Invalid package manifest [SWS\_UCM\_01307] [Vehicle Package](#page-9-3) format not supported Management

4

Switching vehicle into update mode

Flashing Adapter provided interface

Confidential information protection

Trigger on kVehicleChecking state

OTA Client use of RequestedPackage field

Interaction of [UCM Master](#page-8-9) with Vehicle Driver

**Table E.16: Deleted Constraints in R23-11**

137 of 137 Document ID 888: AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

Safety condition change

**Number Heading**

[SWS\_UCM\_- CONSTR\_- 00008]

[SWS\_UCM\_- CONSTR\_- 00009]

[SWS\_UCM\_- CONSTR\_- 00011]

[SWS\_UCM\_- CONSTR\_- 00013]

[SWS\_UCM\_- CONSTR\_- 00015]

[SWS\_UCM\_- CONSTR\_- 00016]

[SWS\_UCM\_- CONSTR\_- 00017]

Management